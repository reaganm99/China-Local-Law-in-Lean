import Std

/- 《宝鸡市大气污染防治条例》
宝鸡市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd64601ef33fe
-/

namespace LocalLaw.«陕西省».«宝鸡市».«宝鸡市大气污染防治条例»

/- 原文
第十二条　向大气排放工业废气、含有毒有害物质的大气污染物的企业事业单位和其他生产经营者，集中供热设施的燃煤热源生产运营单位，以及其他依法应当取得排污许可证方可排放大气污染物的单位，应当依法向市级以上生态环境主管部门申请排污许可证。
-/

/- 排污许可申请。三类主体向市级以上生态环境主管部门申请。 -/
def permitApplication (industrialOrToxic coalHeating otherwiseRequired cityOrHigher : Bool) : Bool :=
  (industrialOrToxic || coalHeating || otherwiseRequired) && cityOrHigher

theorem permit_requires_city_level (industrialOrToxic coalHeating otherwiseRequired : Bool) :
    permitApplication industrialOrToxic coalHeating otherwiseRequired false = false := by
  simp [permitApplication]

example : permitApplication true false false true = true := by decide
example : permitApplication false true false false = false := by decide

/- 原文
第三十五条　城市道路园林绿化作业应当采取下列措施，防治扬尘污染：
（一）种植土、弃土不得在道路路面直接堆放。产生的弃土和垃圾及时清运，不能及时清运的，进行覆盖、洒水降尘；
（二）道路中心隔离带、分车带及路边绿化管控时，回填土边缘低于道沿；
（三）绿化带、行道树下的裸露土地进行绿化或者铺装透水材料。
-/

/- 道路园林绿化扬尘防治。弃土和垃圾不能及时清运时，应覆盖并洒水。 -/
def debrisControl (timelyRemoval covered watered : Bool) : Bool :=
  timelyRemoval || (covered && watered)

theorem cover_alone_insufficient : debrisControl false true false = false := by decide

example : debrisControl false true true = true := by decide
example : debrisControl false false true = false := by decide

/- 原文
第四十六条　禁止在人口集中地区和其他依法需要特殊保护的区域内焚烧沥青、油毡、橡胶、塑料、皮革、垃圾以及其他产生有毒有害烟尘和恶臭气体的物质。
禁止生产、销售和燃放不符合质量标准的烟花爆竹。任何单位和个人不得在市、县（区）人民政府禁止的时段和区域内燃放烟花爆竹。
-/

/- 集中地区及特殊保护区域的垃圾焚烧。在人口集中地区或依法需要特殊保护的区域，禁止焚烧垃圾。 -/
def wasteBurningProhibited (populated speciallyProtected burnsWaste : Bool) : Bool :=
  (populated || speciallyProtected) && burnsWaste

theorem protected_area_waste_burning (populated : Bool) :
    wasteBurningProhibited populated true true = true := by
  simp [wasteBurningProhibited]

example : wasteBurningProhibited true false true = true := by decide
example : wasteBurningProhibited true true false = false := by decide

end LocalLaw.«陕西省».«宝鸡市».«宝鸡市大气污染防治条例»
