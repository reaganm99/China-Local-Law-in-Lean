import Std

/- 《莆田市城乡环境卫生管理条例》
莆田市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
-/

namespace LocalLaw.«福建省».«莆田市».«莆田市城乡环境卫生管理条例»

/- 原文
第九条　生活垃圾实行分类制度，遵循减量化、资源化、无害化的要求，按照下列分类实行分类投放、分类收集、分类运输、分类处理：
（一）可回收物，指适宜回收和可循环再利用的生活废弃物，主要包括废纸、废塑料、废金属、废玻璃、废织物、废弃家具、废弃电器电子产品等。
（二）厨余垃圾，指从事餐饮服务、食品生产加工、集体供餐、市场经营等活动产生的易腐性生活废弃物（餐厨垃圾），居民家庭产生的易腐性生活废弃物（家庭厨余垃圾），以及其他厨余垃圾等，主要包括废弃的食材、剩菜剩饭、蔬菜瓜果、肉类、水产品等。
（三）有害垃圾，指对人体健康、自然环境造成直接或者潜在危害的生活废弃物，主要包括废电池、灯管、废药品、温度计、血压计和废油漆、杀虫剂、消毒剂及其包装物等。
（四）其他垃圾，指除可回收物、厨余垃圾和有害垃圾之外的其他生活废弃物。
农村生活垃圾暂时无法按照前款规定分类的，可以先按照厨余垃圾与其他类型生活垃圾两类进行分类，健全农村生活垃圾“户分类、村（居）收集、乡（镇）转运、县（区）处理”城乡一体化处理体系。
-/

/- 第二款关于农村生活垃圾的临时分类方式。农村暂时无法按四类分类时，可先按厨余垃圾和其他类生活垃圾两类分类 -/
def temporaryTwoWayAllowed (rural canSortFourWays : Bool) : Bool :=
  rural && !canSortFourWays

theorem temporaryTwoWayRequiresInability (rural : Bool) :
    temporaryTwoWayAllowed rural true = false := by
  cases rural <;> rfl

example : temporaryTwoWayAllowed true false = true := rfl
example : temporaryTwoWayAllowed false false = false := rfl

end LocalLaw.«福建省».«莆田市».«莆田市城乡环境卫生管理条例»


/- 《莆田市城乡环境卫生管理条例》
莆田市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05583652f349e
-/

namespace LocalLaw.«福建省».«莆田市».«莆田市城乡环境卫生管理条例».Extra3

/- 原文
第三条　城乡环境卫生管理工作坚持统一领导、城乡统筹、分级负责、属地管理、部门配合、公众参与、社会监督相结合的原则。
-/

/- 城乡环境卫生管理工作的原则。将统一领导、城乡统筹、分级负责、属地管理、部门配合、公众参与和社会监督作为须合并体现的原则。 -/
def environmentalSanitationPrinciples
    (unifiedLeadership urbanRuralCoordination tieredResponsibility territorialManagement
      departmentalCooperation publicParticipation socialOversight : Bool) : Bool :=
  unifiedLeadership && urbanRuralCoordination && tieredResponsibility &&
    territorialManagement && departmentalCooperation && publicParticipation && socialOversight

theorem environmentalSanitationPrinciples_requireEveryPrinciple
    (leadership coordination responsibility territory departments participation oversight : Bool) :
    environmentalSanitationPrinciples leadership coordination responsibility territory
      departments participation oversight = true ↔
    leadership = true ∧ coordination = true ∧ responsibility = true ∧ territory = true ∧
      departments = true ∧ participation = true ∧ oversight = true := by
  simp [environmentalSanitationPrinciples, Bool.and_eq_true, and_assoc]

example : environmentalSanitationPrinciples true true true true true true true = true := by decide
example : environmentalSanitationPrinciples true true true true true false true = false := by decide

end LocalLaw.«福建省».«莆田市».«莆田市城乡环境卫生管理条例».Extra3
