"""Build the hand-designed 3D pixel-art character collection. Blender 4.3."""
from math import cos, sin, pi
from pathlib import Path
import base64
import sys
import zlib
import bpy
from mathutils import Vector

UNIT=0.043
RACES=('Human','Elf','Dwarf','Half_Orc','Veilborn')
CLASSES=('Fighter','Rogue','Wizard','Cleric','Ranger')
PLAYABLE=('Wanderer','Breakwater_Shade','Bronze_Guardian')
PREVIEWS=(('Dwarf_Mage','Wizard','Dwarf'),)
SKIN={
 'Human': ('bb8d6a','835d4e','d4a778','503f38'),
 'Elf':('d7b69a','9a786e','ead0ae','d3ccb1'),
 'Dwarf':('b77b64','825747','cf9b75','9e593b'),
 'Half_Orc':('7e9668','556d53','a7ae77','333c36'),
 'Veilborn':('83849a','52566c','a9a9bb','454557'),
}
PALETTES={
 'Human':('72484b','553743','a96452','425458'),
 'Elf':('3a6664','29494d','79917e','38394b'),
 'Dwarf':('45586b','343d55','7894a2','704936'),
 'Half_Orc':('686742','454839','98905b','423c32'),
 'Veilborn':('565371','39374f','817297','3d4d62'),
 'Fighter':('914d44','5a343b','b87754','44454e'),
 'Rogue':('405969','283b4b','78888c','444258'),
 'Wizard':('465478','323c5a','778dab','3f314d'),
 'Cleric':('777d64','505846','abb092','4a574d'),
 'Ranger':('436354','304c42','739176','4e4c3a'),
 'Wanderer':('984b3c','673930','c07550','3d5556'),
 'Breakwater_Shade':('54445b','332b3e','7b6575','393646'),
 'Bronze_Guardian':('9f7a4d','50695e','c6a674','3c4947'),
}
IRON=('7c8790','485862','a3adb0')
BRASS=('a68757','6e5d47','d0ad70')
LEATHER=('5d4338','3e302e','88604a')
INK='242731'
LEGS=('left_leg','right_leg')
BOOTS=('left_boot','right_boot')
ARMS=('left_arm','right_arm')
HANDS=('left_forearm','right_forearm')
FACES=(
 ((-1,0,0), ((0,0,0),(0,0,1),(0,1,1),(0,1,0)), .76),
 ((1,0,0), ((1,0,0),(1,1,0),(1,1,1),(1,0,1)), .94),
 ((0,-1,0), ((0,0,0),(1,0,0),(1,0,1),(0,0,1)), .78),
 ((0,1,0), ((0,1,0),(0,1,1),(1,1,1),(1,1,0)), 1.0),
 ((0,0,-1), ((0,0,0),(0,1,0),(1,1,0),(1,0,0)), .67),
 ((0,0,1), ((0,0,1),(1,0,1),(1,1,1),(0,1,1)), 1.06),
)


def linear(c):
    return c/12.92 if c<=.04045 else ((c+.055)/1.055)**2.4


def rgb(code,mul):
    return tuple(linear(min(1,int(code[i:i+2],16)/255*mul)) for i in (0,2,4))+(1,)


class Sculpt:
    def __init__(self):
        self.parts={}

    def dot(self,part,x,y,z,color):
        self.parts.setdefault(part,{})[x,y,z]=color

    def box(self,part,x0,x1,y0,y1,z0,z1,color):
        for z in range(z0,z1+1):
            for y in range(y0,y1+1):
                for x in range(x0,x1+1):
                    self.dot(part,x,y,z,color)

    def form(self,part,cx,cy,cz,rx,ry,rz,color,exponent=2):
        for z in range(int(cz-rz),int(cz+rz)+2):
            for y in range(int(cy-ry),int(cy+ry)+2):
                for x in range(int(cx-rx),int(cx+rx)+2):
                    if (abs((x+.5-cx)/rx)**exponent+abs((y+.5-cy)/ry)**exponent+abs((z+.5-cz)/rz)**exponent)<=1:
                        self.dot(part,x,y,z,color)

    def stroke(self,part,a,b,width,color):
        count=max(abs(b[i]-a[i]) for i in range(3))
        for index in range(count+1):
            pos=[round(a[i]+(b[i]-a[i])*index/max(count,1)) for i in range(3)]
            self.box(part,pos[0]-width,pos[0]+width,pos[1]-width,pos[1]+width,pos[2]-width,pos[2]+width,color)


    def remove_overlaps(self):
        # Keep equipment and accessories on top, then give remaining cells to one joint.
        priority=['weapon','sheath','cape','head',*HANDS,*ARMS,*BOOTS,*LEGS,'torso']
        occupied=set()
        for part in priority:
            if part not in self.parts:
                continue
            voxels=self.parts[part]
            self.parts[part]={point:col for point,col in voxels.items() if point not in occupied}
            occupied.update(self.parts[part])


def front_pixel(s,part,x,z,color,extra=0):
    edge=max((y for vx,y,vz in s.parts[part] if vx==x and vz==z),default=2)
    s.dot(part,x,edge+extra,z,color)


def face(s,race,h,hood=False,mask=False,helmet=False):
    skin,shadow,light,hair=SKIN[race]
    if helmet:
        s.form('head',0,0,h-4.5,4.6,4.0,5.1,'677568',3)
        s.form('head',0,1,h-5,4.6,3.8,4.7,BRASS[0],3)
        for x in range(-4,4):
            front_pixel(s,'head',x,h-4,INK,1)
            if -3<=x<3: front_pixel(s,'head',x,h-4,'99dac1' if x%3 else 'd1e8c9',1)
        s.stroke('head',(0,4,h-5),(0,4,h-8),0,BRASS[1])
        for sign in (-1,1):
            s.stroke('head',(sign*3,-1,h-4),(sign*5,-1,h+1),1,BRASS[0])
            s.stroke('head',(sign*5,-1,h+1),(sign*4,-1,h+3),0,BRASS[2])
        return
    if mask:
        skin,shadow,light,hair=('a9aa93','6a746b','d2cdb0','443747')
    jaw=4.2 if race=='Half_Orc' else 3.9 if race=='Dwarf' else 3.35
    s.form('head',0,0,h-4.4,jaw,3.2,4.4,skin,2.2)
    s.form('head',0,.28,h-6.5,jaw*.91,2.52,2.55,skin,2.1)
    if not mask and not hood:
        s.form('head',0,-.52,h-1.6,jaw*1.05,3.18,1.9,hair,2.7)
        for x in range(-3,4):
            front_pixel(s,'head',x,h-2 if abs(x)<2 else h-3,hair)
            front_pixel(s,'head',x,h-1,'a96343' if race=='Dwarf' and x%3==0 else hair)
        for sign in (-1,1):
            s.box('head',sign*3-(sign<0),sign*3+(sign>0),-2,0,h-4,h-3,hair)
    for sign in (-1,1):
        cx=round(jaw-.5)*sign
        if race in ('Elf','Veilborn'):
            s.stroke('head',(cx,0,h-5),(cx+sign*3,0,h-2),0,skin)
            s.stroke('head',(cx,0,h-5),(cx+sign*2,0,h-3),1,skin)
            s.dot('head',cx+sign*2,1,h-4,shadow)
        elif not hood:
            s.form('head',cx,.2,h-5.0,1.22,1.1,1.4,skin)
        front_pixel(s,'head',sign,h-4,INK)
        front_pixel(s,'head',2*sign,h-4,'add7d9' if race=='Veilborn' else ('292936' if mask else 'bcb4a2'))
        front_pixel(s,'head',2*sign,h-3,hair if race=='Dwarf' else shadow)
        front_pixel(s,'head',2*sign,h-5,skin)
        front_pixel(s,'head',3*sign,h-5,shadow)
        if race=='Half_Orc': s.box('head',sign*2,sign*2,3,3,h-8,h-7,'dfcba2')
    s.form('head',0,3.08,h-5.0,1.12,1.21,1.69,skin)
    front_pixel(s,'head',0,h-5,light)
    front_pixel(s,'head',0,h-6,shadow)
    if race=='Dwarf':
        s.form('head',0,2.6,h-8.5,3.42,2.31,2.5,hair,2.2)
        s.form('head',0,2.9,h-10.0,2.27,1.85,2.07,'884b38',2.2)
        for sign in (-1,1):
            s.stroke('head',(sign,4,h-7),(sign*2,3,h-6),0,'bd774c')
            s.stroke('head',(sign*2,4,h-8),(sign,4,h-10),0,'ab6342')
            s.dot('head',sign,4,h-11,BRASS[1])
        front_pixel(s,'head',0,h-8,'593b32')
    elif not mask:
        front_pixel(s,'head',-1,h-7,shadow)
        front_pixel(s,'head',0,h-7,shadow)
    if race=='Veilborn':
        for x,z in [(-3,h-4),(-2,h-5),(-2,h-6),(2,h-2)]:
            front_pixel(s,'head',x,z,'91b7c0',1)
    if hood:
        cloth,dark,trim,_=hood
        for z in range(h-9,h+1):
            width=3 if z==h else 4 if z in (h-1,h-9) else 5
            for x in range(-width,width+1):
                for y in range(-4,4):
                    if (z>=h-1 or y<=-2 or abs(x)>=width-1) and not (abs(x)==width and y<=-4):
                        s.dot('head',x,y,z,trim if abs(x)==width-1 and y==3 and z<h-1 else cloth if y>-3 else dark)


def base(s,race,kit):
    c,d,t,p=PALETTES[kit]
    shade=kit=='Breakwater_Shade'
    guard=kit=='Bronze_Guardian'
    h={'Human':42,'Elf':46,'Dwarf':35,'Half_Orc':44,'Veilborn':44}[race]+(2 if shade or guard else 0)
    broad={'Human':1.,'Elf':.91,'Dwarf':1.32,'Half_Orc':1.30,'Veilborn':1.0}[race]*(1.15 if guard else 1)
    waist=round(h*.51)
    shoulder=h-11
    knee=round(waist*.51)
    limb=round(broad*3.1)
    for index,sign in enumerate((-1,1)):
        lx=limb*sign
        s.form(LEGS[index],lx,0,(waist+knee)/2,2.8*broad,2.7,(waist-knee)*.62,p,3.3)
        s.form(BOOTS[index],lx,.08,knee*.57,2.32*broad,2.3,knee*.55,LEATHER[0] if not shade else d,3.2)
        s.box(BOOTS[index],lx-2,lx+1,-2,3,0,1,INK)
        s.form(BOOTS[index],lx,1.0,2.3,2.65*broad,3.67,2.2,LEATHER[0] if not shade else d,3.1)
        s.box(BOOTS[index],lx-2,lx+1,2,2,knee-3,knee-2,LEATHER[2] if not guard else BRASS[1])
        ax=sign*round(6*broad)
        elbow=shoulder-5
        s.form(ARMS[index],ax,.05,shoulder-2.6,2.48*broad,2.9,4.5,c,2.15)
        s.form(HANDS[index],ax+sign,1,elbow-3.1,2.05*broad,2.3,4.1,LEATHER[0] if not shade else d,2.3)
        hand=SKIN[race][0] if kit in ('Wizard','Dwarf','Elf','Human','Half_Orc','Veilborn') else LEATHER[1]
        s.form(HANDS[index],ax+sign,1.4,elbow-6.3,1.86*broad,2.1,2.18,hand if not shade else '5d5a58',2.2)
        for x in range(ax+sign-1,ax+sign+2):
            front_pixel(s,HANDS[index],x,elbow-3,t if not shade else '807267')
    s.form('torso',0,0,(shoulder+waist)/2,5.5*broad,3.45,(shoulder-waist)*.59,c,2.36)
    s.form('torso',0,-.3,waist,4.35*broad,3.23,3.8,c,2.45)
    s.box('torso',-4,3,-3,3,waist-1,waist,LEATHER[1])
    s.box('torso',0,1,4,4,waist-1,waist,BRASS[2])
    s.box('torso',-2,1,-1,1,h-12,h-8,SKIN[race][1] if not guard else BRASS[1])
    for z in range(waist+2,shoulder-1):
        x=-4+(z-waist)//2
        if -4<=x<=4: front_pixel(s,'torso',x,z,LEATHER[0])
        if z%3==0: front_pixel(s,'torso',x+2,z,t)
    face(s,race,h,hood=(c,d,t,p) if kit in ('Rogue','Ranger','Wanderer','Breakwater_Shade') else False,
         mask=shade,helmet=guard)
    return h,waist,shoulder,round(6*broad),knee


def cape(s,height,waist,color,dark,ragged=False):
    for z in range((5 if ragged else waist-7),height+1):
        for x in range(-7,8):
            taper=7-(z-height+4)*.37
            if abs(x)>taper or (ragged and z<11 and (x+7)%4==0 and z<8+abs(x)%3):
                continue
            y=round(-4.3-.85*cos(x*pi/3)-(height-z)*.085)
            s.dot('cape',x,y,z,color if abs(x)<6 and x%4!=0 else dark)
            if abs(x)<taper-1.0:
                s.dot('cape',x,y+1,z,color)


def plates(s,shoulder,waist,wide,palette=IRON):
    color,dark,light=palette
    for z in range(waist+1,shoulder):
        width=5 if z>waist+3 else 4
        for x in range(-width,width+1):
            front_pixel(s,'torso',x,z, dark if z%3==1 else color if abs(x)>1 else light,1)
            if z in (waist+2,shoulder-2) and abs(x)==width-1: front_pixel(s,'torso',x,z,BRASS[2],1)
    for side,sign in enumerate((-1,1)):
        s.form(ARMS[side],sign*wide,.1,shoulder,3.1,3.15,2.75,color,3)
        s.box(ARMS[side],sign*wide-2,sign*wide+1,3,3,shoulder-1,shoulder-1,light)


def sword(s,x,y,z,part):
    s.stroke(part,(x,y,z-4),(x,y,z+1),0,LEATHER[0])
    s.box(part,x-2,x+2,y,y,z+1,z+1,BRASS[0])
    s.box(part,x-1,x,y,y,z+2,z+14,IRON[0])
    s.box(part,x,x,y,y,z+3,z+13,IRON[2])
    s.dot(part,x,y,z+15,IRON[2])


def gear(s,kit,h,waist,shoulder,wide,knee):
    cloth,dark,trim,_=PALETTES[kit]
    if kit in ('Fighter','Cleric','Wanderer','Bronze_Guardian'):
        if kit=='Wanderer':
            s.form('right_arm',wide,0,shoulder-.5,3.2,3.05,2.9,IRON[0],3)
        else:
            plates(s,shoulder,waist,wide,BRASS if kit in ('Cleric','Bronze_Guardian') else IRON)
    if kit in ('Rogue','Ranger','Wizard','Cleric','Wanderer','Breakwater_Shade'):
        cape(s,shoulder,waist,cloth,dark,kit=='Breakwater_Shade')
    if kit in ('Wizard','Cleric','Breakwater_Shade'):
        end=4 if kit=='Breakwater_Shade' else 7
        for z in range(end,waist):
            width=round(4+(waist-z)*.12)
            for x in range(-width,width+1):
                if kit=='Breakwater_Shade' and z<10 and (x%5==1 or abs(x)>=width): continue
                y=round(3.43+.58*cos(x*pi/3)+(waist-z)*.044)
                if kit=='Wizard':
                    color=trim if (abs(x)==width-1 or z==end+1) else dark if abs(x)==width or x%4==0 else cloth
                else:
                    color=dark if abs(x)>width-2 else (trim if x==0 and kit=='Cleric' else cloth)
                for depth in range(2,y):
                    s.dot('torso',x,depth,z,dark)
                s.dot('torso',x,y,z,color)
    if kit=='Wizard':
        for z in range(waist+1,shoulder):
            for side in (-1,1):
                front_pixel(s,'torso',side*(1+(z-waist)//4),z,trim if z%4==0 else dark)
        for index,side in enumerate((-1,1)):
            for di in (-1,0,1):
                front_pixel(s,ARMS[index],side*wide+di,shoulder-4,trim)
        front_pixel(s,'torso',0,shoulder-2,BRASS[2])
        front_pixel(s,'torso',0,shoulder-3,'8acbc0')
    if kit=='Fighter':
        sx=-wide-2
        for x in range(-5,6):
            for z in range(-7,7):
                if abs(x)*1.1+abs(z)*.56<7:
                    color=BRASS[2] if abs(x)*1.1+abs(z)*.56>5.7 else cloth
                    s.dot('left_forearm',sx+x,5,waist-2+z,color)
        s.form('left_forearm',sx,6,waist-2,2.0,1.3,2.0,IRON[0])
        sword(s,wide+2,4,waist-7,'weapon')
    if kit=='Rogue':
        for index,sign in enumerate((-1,1)):
            blade=wide*sign+sign
            s.box(HANDS[index],blade-1,blade,4,4,waist-10,waist-5,IRON[0])
            s.box(HANDS[index],blade-2,blade+1,4,4,waist-4,waist-4,BRASS[0])
    if kit in ('Wizard','Cleric','Bronze_Guardian','Breakwater_Shade'):
        x=wide+2
        top=h-3 if kit=='Wizard' else h-9
        shaft=BRASS[1] if kit=='Bronze_Guardian' else LEATHER[2]
        for z in range(6,top+1):
            s.box('weapon',x,x+1,3,4,z,z,shaft)
            if z in (8,waist-5,waist-4,top-5):
                s.box('weapon',x,x+1,3,4,z,z,BRASS[1])
        if kit=='Cleric':
            s.form('weapon',x,4,top,2.65,2.1,3,BRASS[0],3)
            for z in (top-1,top+1): s.box('weapon',x-3,x+2,4,4,z,z,BRASS[2])
            s.box('left_forearm',-wide-4,-wide,4,6,waist-7,waist-3,BRASS[1])
            s.box('left_forearm',-wide-3,-wide-1,7,7,waist-6,waist-4,'f5cb83')
        elif kit=='Breakwater_Shade':
            s.stroke('weapon',(x,4,top),(x+3,4,top+4),1,IRON[1])
            s.stroke('weapon',(x+3,4,top+4),(x+6,4,top+2),0,IRON[2])
            s.dot('weapon',x+6,4,top+1,IRON[2])
        else:
            ring=BRASS[0]
            for dx in range(-4,5):
                for dz in range(-4,5):
                    if 7<=dx*dx+dz*dz<=17:
                        s.dot('weapon',x+dx,4,top+dz,BRASS[2] if dz>1 else ring)
            s.form('weapon',x,4,top,1.7,1.45,2.6,'8acbc0',1.65)
            s.dot('weapon',x,5,top+1,'d7f0cc')
        if kit=='Wizard':
            s.form('left_forearm',-wide-1.25,4.8,waist-4,3.05,1.76,3.2,LEATHER[0],3.4)
            s.box('left_forearm',-wide-3,-wide,6,6,waist-5,waist-2,'b8a685')
            s.stroke('left_forearm',(-wide-2,6,waist-5),(-wide-2,6,waist-2),0,'7da6a6')
            for x in (-wide-3,-wide):
                for z in (waist-5,waist-2):
                    s.dot('left_forearm',x,6,z,BRASS[2])
    if kit=='Ranger':
        for z in range(waist-9,h-4):
            x=-wide-1-round(5*sin((z-(waist-9))*pi/(h-4-waist+9)))
            s.dot('weapon',x,4,z,'ad794c')
            s.dot('weapon',-wide-1,4,z,'b8ad86')
        s.box('torso',2,5,-6,-5,waist-1,shoulder,LEATHER[0])
        for x in (2,4,5): s.stroke('torso',(x,-5,shoulder),(x,-5,shoulder+5),0,BRASS[1])
    if kit in ('Ranger','Wanderer'):
        s.form('torso',0,-5,shoulder-5,3.6,2,4.8,LEATHER[0],3)
        s.form('torso',0,-5,shoulder+1,4.2,1.8,1.8,'78918a',3)
        for x in (-2,2): s.box('torso',x,x,-7,-7,shoulder,shoulder+2,LEATHER[1])
    if kit=='Wanderer':
        sword(s,wide+2,3,waist-9,'weapon')
        s.stroke('sheath',(-4,-2,waist+1),(-7,-3,3),1,LEATHER[0])
        s.box('sheath',-5,-3,-3,-2,waist+1,waist+2,BRASS[0])
    if kit=='Bronze_Guardian':
        for index,sign in enumerate((-1,1)):
            lx=3*sign
            s.box(BOOTS[index],lx-1,lx+1,2,3,2,knee-1,BRASS[0])
            s.box(BOOTS[index],lx,lx,4,4,3,knee-2,BRASS[2])
        z=shoulder-4
        for x in range(-2,3):
            for dz in range(-2,3):
                if abs(x)+abs(dz)<4: front_pixel(s,'torso',x,z+dz,BRASS[1] if abs(x)+abs(dz)>1 else 'a7dfca',1)


def rounded_surface(voxels,rounding):
    quads=[]
    neighbors={}
    normal_sums={}
    for (x,y,z),code in voxels.items():
        grain=(x*131+y*193+z*227) % 29
        texture=.93 if grain in (2,4,13) else 1.055 if grain in (9,17) else 1.
        for normal,corners,shade in FACES:
            if (x+normal[0],y+normal[1],z+normal[2]) in voxels:
                continue
            quad=tuple((x+a,y+b,z+c) for a,b,c in corners)
            for index,point in enumerate(quad):
                neighbors.setdefault(point,set()).update((quad[index-1],quad[(index+1)%4]))
                normal_sums.setdefault(point,Vector((0,0,0)))
                normal_sums[point]+=Vector(normal)
            quads.append((quad,normal,rgb(code,texture*(1+(shade-1)*.52))))
    positions={point: Vector(point) for point in neighbors}
    for weight in (.68,.35):
        rounded={}
        for point,adjacent in neighbors.items():
            center=sum((positions[other] for other in sorted(adjacent)),Vector((0,0,0)))/len(adjacent)
            position=positions[point].lerp(center,weight*rounding)
            if point[2]==0:
                position.z=0
            rounded[point]=position
        positions=rounded
    return positions,normal_sums,quads


def surface_obj(name,part,voxels,collection,material):
    rounding=.56 if part in ('weapon','sheath') else .84 if part=='cape' else 1.
    positions,normal_sums,quads=rounded_surface(voxels,rounding)
    indexed={point:index for index,point in enumerate(positions)}
    verts=[position*UNIT for position in positions.values()]
    faces=[[indexed[point] for point in quad] for quad,_,_ in quads]
    normals=[]
    for quad,normal,_ in quads:
        facing=Vector(normal)
        for point in quad:
            normals.append(facing.lerp(normal_sums[point].normalized(),.66*rounding).normalized())
    mesh=bpy.data.meshes.new(f'{name}__{part}')
    mesh.from_pydata(verts,[],faces)
    mesh.update()
    attribute=mesh.color_attributes.new(name='Palette',type='BYTE_COLOR',domain='CORNER')
    for poly,(_,_,tone) in zip(mesh.polygons,quads):
        poly.use_smooth=True
        for loop_index in poly.loop_indices:
            attribute.data[loop_index].color=tone
    mesh.normals_split_custom_set(normals)
    obj=bpy.data.objects.new(f'{name}__{part}',mesh)
    collection.objects.link(obj)
    mesh.materials.append(material)
    return obj


def simple_material(name,color,roughness=.91):
    mat=bpy.data.materials.new(name)
    mat.diffuse_color=rgb(color,1)
    mat.use_nodes=True
    node=mat.node_tree.nodes.get('Principled BSDF')
    node.inputs['Base Color'].default_value=mat.diffuse_color
    node.inputs['Roughness'].default_value=roughness
    return mat


def lineup(name,category,arrangement):
    scene=bpy.data.scenes.new(name)
    scene.collection.children.link(category)
    for index,(collection,title) in enumerate(arrangement):
        model=bpy.data.objects.new(title,None)
        scene.collection.objects.link(model)
        model.instance_type='COLLECTION'
        model.instance_collection=collection
        model.location=((len(arrangement)-1)/2*1.52-index*1.52,0,0)
        model.rotation_euler.z=(index-(len(arrangement)-1)/2)*.052
        text=bpy.data.curves.new(title,'FONT')
        text.body=title
        text.size=.139
        text.align_x='CENTER'
        text_obj=bpy.data.objects.new(title+' label',text)
        scene.collection.objects.link(text_obj)
        text_obj.location=(model.location.x,.38,.015)
        text_obj.rotation_euler=(0,0,pi)
        text.materials.append(label_material)
    scene.collection.children.unlink(category)
    bpy.context.window.scene=scene
    bpy.ops.mesh.primitive_plane_add(size=200)
    floor=bpy.context.object
    floor.name='Slate floor'
    floor.location.z=-.014
    floor.data.materials.append(floor_material)
    camera_data=bpy.data.cameras.new(name)
    camera=bpy.data.objects.new(name+' Camera',camera_data)
    scene.collection.objects.link(camera)
    camera.location=(.69,9.3,4.52)
    camera.rotation_euler=(Vector((0,0,.98))-camera.location).to_track_quat('-Z','Y').to_euler()
    camera_data.type='ORTHO'
    camera_data.ortho_scale=8.12 if len(arrangement)==5 else 5.34
    scene.camera=camera
    scene.render.engine='CYCLES'
    scene.cycles.samples=96
    scene.cycles.use_denoising=False
    scene.render.resolution_x=1440 if len(arrangement)==5 else 1240
    scene.render.resolution_y=480 if len(arrangement)==5 else 640
    scene.render.resolution_percentage=100
    scene.render.threads_mode='FIXED'
    scene.render.threads=6
    scene.world=bpy.data.worlds.new(name+' Background')
    scene.world.use_nodes=True
    world=scene.world.node_tree.nodes.get('Background')
    world.inputs[0].default_value=(.24,.32,.37,1)
    world.inputs[1].default_value=.31
    for light_name,location,color,strength,size in [
        ('Amber key',(-4.3,3.8,6.6),(1,.87,.74),1025,4.0),
        ('Slate fill',(4.5,4.3,3.9),(.66,.83,1),700,4.8),
        ('Rim',(1,-3,5.2),(.58,.78,1),1050,5.2),
    ]:
        data=bpy.data.lights.new(light_name,'AREA')
        data.energy=strength
        data.color=color
        data.shape='DISK'
        data.size=size
        light=bpy.data.objects.new(light_name,data)
        scene.collection.objects.link(light)
        light.location=location
        light.rotation_euler=(Vector((0,0,1))-light.location).to_track_quat('-Z','Y').to_euler()
    scene.view_settings.view_transform='AgX'
    return scene


def godot_palette_record(kit,race):
    data=Sculpt()
    rig=base(data,race,kit)
    gear(data,kit,*rig)
    data.remove_overlaps()
    parts={}
    palette=sorted({color for voxels in data.parts.values() for color in voxels.values()})
    palette_ids={color:index for index,color in enumerate(palette)}
    for part,voxels in data.parts.items():
        raw=bytearray()
        for (x,y,z),color in sorted(voxels.items()):
            raw.extend((x+64,y+64,z+64,palette_ids[color]))
        packed=base64.b64encode(zlib.compress(raw,9)).decode('ascii')
        parts[part]=(len(raw),packed)
    return palette,parts,rig


def write_godot_data(output,kits=PLAYABLE,race='Human'):
    lines=['extends RefCounted','','# Generated from build_meridian_pixels.py. Each part stores x, y, z and palette index.','const MODELS := {']
    for kit in kits:
        palette,parts,rig=godot_palette_record(kit,race)
        lines.append(f'\t&"{kit}": {{')
        if kits==CLASSES:
            leg_width=4 if race in ('Dwarf','Half_Orc') else 3
            lines.append(f'\t\t"rig": Vector3i({rig[0]}, {rig[3]}, {leg_width}),')
        lines.append('\t\t"palette": ['+', '.join('"'+c+'"' for c in palette)+'],')
        lines.append('\t\t"parts": {')
        for name,(size,encoded) in parts.items():
            lines.append(f'\t\t\t&"{name}": [{size},')
            for offset in range(0,len(encoded),104):
                suffix=' +' if offset+104<len(encoded) else '],'
                lines.append('\t\t\t\t"'+encoded[offset:offset+104]+'"'+suffix)
        lines.extend(['\t\t},','\t},'])
    lines.append('}')
    output.write_text('\n'.join(lines)+'\n',encoding='utf-8')


def export_model(name,kit,race,stage,output,asset_material):
    bpy.context.window.scene=stage
    category=bpy.data.collections.new(name)
    stage.collection.children.link(category)
    data=Sculpt()
    coords=base(data,race,kit)
    gear(data,kit,*coords)
    data.remove_overlaps()
    bpy.ops.object.select_all(action='DESELECT')
    for part,voxels in data.parts.items():
        if voxels:
            obj=surface_obj(name,part,voxels,category,asset_material)
            obj.select_set(True)
    bpy.ops.export_scene.gltf(filepath=str(output/(name+'.glb')),export_format='GLB',use_selection=True,
                              export_cameras=False,export_lights=False,export_animations=False)
    return category


def main(output, flags):
    global floor_material,label_material
    output.mkdir(parents=True,exist_ok=True)
    if '--creator-data' in flags:
        for race in RACES:
            write_godot_data(output/f'{race.lower()}.gd',CLASSES,race)
        return
    write_godot_data(output/'pixel_cast_data.gd')
    if '--data-only' in flags:
        return
    bpy.ops.object.select_all(action='SELECT')
    bpy.ops.object.delete(use_global=False)
    stage=bpy.context.scene
    stage.name='Model Library'
    asset_mat=simple_material('Meridian vertex palette','ffffff')
    nodes=asset_mat.node_tree.nodes
    vertex=nodes.new('ShaderNodeVertexColor')
    vertex.layer_name='Palette'
    asset_mat.node_tree.links.new(vertex.outputs['Color'],nodes.get('Principled BSDF').inputs['Base Color'])
    floor_material=simple_material('Neutral slate','353c49')
    label_material=simple_material('Warm lettering','d8c6a5')
    placeholder=bpy.data.collections.new('Display')
    scenes=[]
    for name,kit,race in PREVIEWS:
        model=export_model(name,kit,race,stage,output,asset_mat)
        scene=lineup('Meridian_Pixel_'+name,placeholder,[(model,'Front'),(model,'Back')])
        for label in ('Front label','Back label'):
            bpy.data.objects.remove(scene.objects[label],do_unlink=True)
        scene.objects['Front'].location.x=.86
        scene.objects['Front'].rotation_euler.z=-pi/10
        scene.objects['Back'].location.x=-.87
        scene.objects['Back'].rotation_euler.z=pi*152/180
        scene.camera.location=(0,7.5,3.42)
        scene.camera.rotation_euler=(Vector((0,0,.75))-scene.camera.location).to_track_quat('-Z','Y').to_euler()
        scene.camera.data.ortho_scale=3.58
        scene.render.resolution_x=1280
        scene.render.resolution_y=760
        scenes.append(scene)
    if '--preview-only' not in flags:
        for title,families in [('Meridian_Pixel_Races',RACES),('Meridian_Pixel_Classes',CLASSES),('Meridian_Pixel_Cast',PLAYABLE)]:
            variants=[]
            for name in families:
                race=name if name in RACES else 'Human'
                group=export_model(name,name,race,stage,output,asset_mat)
                variants.append((group,name.replace('_',' ')))
            scenes.append(lineup(title,placeholder,variants))
    bpy.context.window.scene=scenes[0]
    bpy.ops.wm.save_as_mainfile(filepath=str(output/'Meridian_Pixel_Characters.blend'))
    for scene in scenes:
        bpy.context.window.scene=scene
        scene.cycles.adaptive_threshold=.035
        scene.render.filepath=str(output/(scene.name+'.png'))
        bpy.ops.render.render(write_still=True)
    print('MERIDIAN_PIXEL_BUILD_PASS',flush=True)


if __name__=='__main__':
    output_dir,*options=sys.argv[sys.argv.index('--')+1:]
    main(Path(output_dir).resolve(),options)
