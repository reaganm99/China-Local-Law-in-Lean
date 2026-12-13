import Std

/- 《运城市盐湖保护条例》
运城市人民代表大会常务委员会 · 索引公布日 2020-12-10，施行日 2021-01-01
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801780182dce11e26
-/

namespace LocalLaw.«山西省».«运城市».«运城市盐湖保护条例»

/- 原文
第七条　任何单位和个人都有依法保护盐湖的义务，有权劝阻、制止和举报破坏盐湖的行为。
市、盐湖所在地的县（区）人民政府以及有关部门应当公布举报电话，及时受理举报，依法调查处理，反馈结果，并为举报人保密。
-/

/- 举报处理程序。有关政府和部门应当公布举报电话、及时受理、依法调查处理、反馈结果并为举报人保密。 -/
def reportProcessComplete
    (phonePublished timelyAcceptance lawfulHandling feedback confidentiality : Prop) : Prop :=
  phonePublished ∧ timelyAcceptance ∧ lawfulHandling ∧ feedback ∧ confidentiality

theorem reportProcessIncludesFeedbackAndConfidentiality
    {phonePublished timelyAcceptance lawfulHandling feedback confidentiality : Prop}
    (h : reportProcessComplete
      phonePublished timelyAcceptance lawfulHandling feedback confidentiality) :
    feedback ∧ confidentiality := h.2.2.2

example : reportProcessComplete True True True True True :=
  ⟨trivial, trivial, trivial, trivial, trivial⟩

example : ¬ reportProcessComplete True True True True False :=
  fun h => (reportProcessIncludesFeedbackAndConfidentiality h).2

/- 原文
第十一条　在核心保护区内，除国家、省、市重点建设项目外，禁止新建、改建、扩建住宅、宾馆、饭店、培训中心、疗养院等与盐湖生态保护无关的建筑和设施。
在一般保护区内进行建设活动的，应当依法经市人民政府有关部门批准。
在盐湖保护范围内进行建设活动的，工程建设单位应当制定生态修复方案，做好生态修复以及相应补偿工作。
在盐湖保护范围内进行各类活动，涉及文物保护内容的，应当执行文物保护法律、法规的规定。
-/

/- 核心保护区建设禁止及重点建设项目例外。在核心保护区内，新建、改建、扩建与盐湖生态保护无关的建筑和设施原则上禁止，国家、省、市重点建设项目除外。 -/
def coreConstructionProhibited (inCore coveredWork unrelatedToEcology
    nationalKey provincialKey municipalKey : Bool) : Bool :=
  inCore && coveredWork && unrelatedToEcology &&
    !(nationalKey || provincialKey || municipalKey)

theorem provincialKeyProjectExempt (nationalKey municipalKey : Bool) :
    coreConstructionProhibited true true true nationalKey true municipalKey = false := by
  cases nationalKey <;> rfl

example : coreConstructionProhibited true true true false false false = true := rfl
example : coreConstructionProhibited true true true false false true = false := rfl

end LocalLaw.«山西省».«运城市».«运城市盐湖保护条例»
