import Std

/- 《江苏省水资源管理条例》
江苏省人民代表大会常务委员会 · 索引公布日 2025-01-14，施行日 2025-01-14
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c1bdca547ef
-/

namespace LocalLaw.«江苏省».«本级».«江苏省水资源管理条例»

/- 原文
第三十四条　直接从江河、湖泊、水库或者地下取用水资源的单位和个人，应当向水行政主管部门申领取水许可证，按照取水许可规定条件取水，并缴纳水资源费，取得取水权。
下列取水不需要办理取水许可：
（一）农村集体经济组织及其成员使用本集体经济组织的水塘、水库中的水的；
（二）家庭生活和零星散养、圈养畜禽饮用等少量取水的；
（三）法律、行政法规规定的其他情形。
农业灌溉用水、农村改水可以按照省人民政府的规定暂缓征收或者减征水资源费。
-/

/- 取水许可及豁免。直接从法定水源取水一般须办理许可，符合列举情形之一的除外。 -/
def permitRequired (directFromListedSource collectiveUsesOwnPondOrReservoir smallListedUse otherStatutoryException : Bool) : Bool :=
  directFromListedSource && !(collectiveUsesOwnPondOrReservoir || smallListedUse || otherStatutoryException)

theorem permitRequired_iff (direct collective small other : Bool) :
    permitRequired direct collective small other = true ↔
      direct = true ∧ collective = false ∧ small = false ∧ other = false := by
  cases direct <;> cases collective <;> cases small <;> cases other <;> decide

example : permitRequired true false false false = true := by decide
example : permitRequired true true false false = false := by decide
example : permitRequired true false true false = false := by decide

/- 原文
第三十五条　新建、改建、扩建的建设项目，需要申请取水许可的，建设单位应当向有审批权限的水行政主管部门提出取水许可申请。取水许可申请经水行政主管部门批准后，建设单位方可兴建取水工程或者设施。
-/

/- 建设项目取水工程的许可前置要求。新建、改建、扩建且须申领取水许可的项目，应先取得水行政主管部门的取水许可申请批准再兴建取水工程或者设施。 -/
def constructionBarred (isNewAlteredOrExpanded requiresPermit applicationApproved : Bool) : Bool :=
  isNewAlteredOrExpanded && requiresPermit && !applicationApproved

theorem constructionBarred_iff (project required approved : Bool) :
    constructionBarred project required approved = true ↔
      project = true ∧ required = true ∧ approved = false := by
  cases project <;> cases required <;> cases approved <;> decide

example : constructionBarred true true false = true := by decide
example : constructionBarred true true true = false := by decide
example : constructionBarred true false false = false := by decide

end LocalLaw.«江苏省».«本级».«江苏省水资源管理条例»
