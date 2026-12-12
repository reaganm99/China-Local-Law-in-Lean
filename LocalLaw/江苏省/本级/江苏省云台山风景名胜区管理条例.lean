import Std

/- 《江苏省云台山风景名胜区管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2007-01-16，施行日 2007-03-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5ee8606be
-/

namespace LocalLaw.«江苏省».«本级».«江苏省云台山风景名胜区管理条例»

/- 原文
第十一条　风景区规划一经批准，任何单位和个人不得擅自改变。确需对风景区总体规划中的风景区范围、性质、保护目标、生态资源保护措施、重大建设项目布局、开发利用强度以及风景区的功能结构、空间布局、游客容量进行修改，或者对风景区详细规划进行修改的，应当依法报经原审批机关批准。
-/

/- 经批准的风景区规划修改。确需修改且涉及总体规划列举事项或详细规划时依法报经原审批机关批准 -/
def needsOriginalApproval (necessary listedGeneralChange detailedChange : Bool) : Bool :=
  necessary && (listedGeneralChange || detailedChange)

theorem necessary_detailed_revision_requires_original_approval (generalChange : Bool) :
    needsOriginalApproval true generalChange true = true := by
  cases generalChange <;> rfl

example : needsOriginalApproval true true false = true := by decide
example : needsOriginalApproval true false false = false := by decide

/- 原文
第二十二条　风景区内经批准新建、改建、扩建的建筑物、构筑物和其他设施，不得超出批准的规划用地范围，其布局、高度、体量、造型、色调等应当符合批准文件的要求，并与周围景观和环境相协调。
-/

/- 获批设施的建设要求。须在批准用地范围内、符合批准文件要求且与周围景观环境协调 -/
def meetsConstructionRequirements (withinApprovedLand matchesApproval fitsSurroundings : Bool) : Bool :=
  withinApprovedLand && matchesApproval && fitsSurroundings

theorem outside_approved_land_fails_construction_requirements (conforms fits : Bool) :
    meetsConstructionRequirements false conforms fits = false := by
  rfl

example : meetsConstructionRequirements true true true = true := by decide
example : meetsConstructionRequirements true true false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省云台山风景名胜区管理条例»
