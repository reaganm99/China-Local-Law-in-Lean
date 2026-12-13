import Std

/- 《廊坊市市容和环境卫生条例》
廊坊市人民代表大会常务委员会 · 索引公布日 2018-09-20，施行日 2018-12-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
-/

namespace LocalLaw.«河北省».«廊坊市».«廊坊市市容和环境卫生条例»

/- 原文
第十二条　市容和环境卫生责任人按照下列规定确定：
（一）道路、桥梁、地下通道、广场、绿地等城市公共区域，由市容和环境卫生行政主管部门负责，已明确由相关单位或者部门负责的除外；
（二）街巷、住宅小区、城中村，由镇（乡）人民政府、街道办事处负责，清扫保洁实行环卫一体化作业的，由市容和环境卫生行政主管部门负责，实行物业管理的，由物业服务单位负责；
（三）铁路、机场、轨道交通、车站、公交站点及其管理范围，由管理单位负责；
（四）机关、团体、部队、学校、医院等单位以及厂矿企业的管理区域，由本单位负责；
（五）商店、超市、集贸市场、展览展销场馆、宾馆、饭店、停车场等场所以及各类摊点，由经营或者管理单位负责；
（六）报刊（信息）亭、电话亭、岗亭、候车亭、邮政信箱、箱式变电间、通信交接箱、井（箱）盖等设施和户外广告、管、杆、线，由经营或者管理单位负责；
（七）文化、体育、娱乐、游览等公共场地，由经营或者管理单位负责；
（八）建设工程施工现场由施工单位负责，尚未开工的建设工程用地由建设单位负责；
（九）城市范围内的河道、湖泊等水域及岸线，由管理单位负责；
（十）公共厕所、垃圾转运站以及其他环境卫生设施由管理单位负责。
前款规定以外的其他公共区域，由市容和环境卫生行政主管部门或者镇（乡）人民政府、街道办事处负责。
-/

/- 第一款第一项。已明确由相关单位或者部门负责时，适用城市公共区域的例外 -/
def usesPublicAreaDefault (publicArea assignedElsewhere : Bool) : Bool :=
  publicArea && !assignedElsewhere

theorem publicAreaDefaultIff (publicArea assignedElsewhere : Bool) :
    usesPublicAreaDefault publicArea assignedElsewhere = true ↔
      publicArea = true ∧ assignedElsewhere = false := by
  cases publicArea <;> cases assignedElsewhere <;> decide

example : usesPublicAreaDefault true false = true := by decide
example : usesPublicAreaDefault true true = false := by decide

/- 原文
第三十四条　违反本条例第十八条规定，擅自在城市道路两侧和公共场地堆放物料、搭建非永久性建（构）筑物或者其他设施的，责令改正；拒不改正的，按占地面积每平方米处五十元罚款。
-/

/- 拒不改正后的按面积罚款。模型以整数平方米表示已核定的占地面积 -/
def encroachmentFine (violation refusedCorrection : Bool) (area : Nat) : Option Nat :=
  if violation && refusedCorrection then some (area * 50) else none

theorem encroachmentFineOnRefusal (area : Nat) :
    encroachmentFine true true area = some (area * 50) ∧
      encroachmentFine true false area = none ∧
      encroachmentFine false true area = none := by
  simp [encroachmentFine]

example : encroachmentFine true true 7 = some 350 := by decide
example : encroachmentFine true false 7 = none := by decide

end LocalLaw.«河北省».«廊坊市».«廊坊市市容和环境卫生条例»
