import Std

/- 《眉山市农村人居环境治理条例》
眉山市人民代表大会常务委员会 · 索引公布日 2026-07-31，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
-/

namespace LocalLaw.«四川省».«眉山市».«眉山市农村人居环境治理条例»

/- 原文
第三条　农村人居环境治理坚持政府引导、村（居）民主体、多元投入、因地制宜、建管并重的原则。
-/

/- 治理原则。将五项原则作为治理安排的共同要求 -/
def followsRuralPrinciples (guidance residents multipleFunding locallyAdapted buildAndManage : Bool) :
    Bool := guidance && residents && multipleFunding && locallyAdapted && buildAndManage

theorem residentsRequired (guidance funding adapted both : Bool) :
    followsRuralPrinciples guidance false funding adapted both = false := by
  cases guidance <;> rfl

example : followsRuralPrinciples true true true true true = true := by decide
example : followsRuralPrinciples true true true true false = false := by decide

/- 原文
第三十四条　农村生活垃圾分为以下四类：
（一）可回收物，指可以循环使用或者再生利用的废弃物；
（二）有害垃圾，指列入《国家危险废物名录》的对人体健康、生态环境造成直接危害或者潜在危害的生活废弃物；
（三）厨余垃圾，指家庭生活和生活性服务业等产生的可以生物降解的有机废弃物，包括家庭生活产生的餐厨垃圾、集中供餐单位产生的餐厨垃圾、农产品经营场所产生的有机垃圾；
（四）其他垃圾，除前三项规定以外的生活废弃物。
市人民政府环境卫生主管部门应当结合生活垃圾的种类特点，按照前款规定公布农村生活垃圾分类目录和指南。
-/

/- 生活垃圾分类与目录。以已核实的类别事实判别前三项以外的其他垃圾，并检查主管部门依法公布目录和指南 -/
def otherRuralHouseholdWaste (recyclable hazardous kitchen : Bool) : Bool :=
  !(recyclable || hazardous || kitchen)

def ruralGuidancePublished (catalog guide followsStatutoryClassification : Bool) : Bool :=
  catalog && guide && followsStatutoryClassification

theorem guidePublicationRequired (catalog classification : Bool) :
    ruralGuidancePublished catalog false classification = false := by cases catalog <;> rfl

example : ruralGuidancePublished true true true = true := by decide
example : ruralGuidancePublished true false true = false := by decide
example : otherRuralHouseholdWaste false false false = true := by decide
example : otherRuralHouseholdWaste true false false = false := by decide

/- 原文
第三十六条　工业固体废物、医疗废物、危险废物及放射性污染物等应当按照国家规定分类处置。
村（居）民应当将需要拆分再处理的家具、电器等大件垃圾投放至指定的垃圾堆放站点。清运员应当定期将堆放站点的大件垃圾清运至拆解中心，未经拆解的大件垃圾不得进入生活垃圾收运处置系统。
-/

/- 大件生活垃圾收运。仅建模指定堆放、定期运至拆解中心与进入生活垃圾收运处置系统的条件 -/
def bulkyWasteRouting (designatedDeposit periodicTransportToDismantling : Bool) : Bool :=
  designatedDeposit && periodicTransportToDismantling

def bulkyWasteEntryAllowed (requiresDismantling dismantled : Bool) : Bool :=
  !requiresDismantling || dismantled

theorem undismantledBulkyWasteBarred : bulkyWasteEntryAllowed true false = false := by decide

example : bulkyWasteEntryAllowed true true = true := by decide
example : bulkyWasteEntryAllowed true false = false := by decide
example : bulkyWasteRouting true true = true := by decide
example : bulkyWasteRouting true false = false := by decide

/- 原文
第六十四条　本条例规定的行政处罚，按照相对集中行政处罚权的规定应当由其他执法主体实施的，依照其规定执行。
-/

/- 处罚实施主体。相对集中行政处罚权规则指定其他实施主体时从其规定 -/
def ruralEnforcer (ordinary : Nat) (concentrated : Option Nat) : Nat :=
  match concentrated with
  | some designated => designated
  | none => ordinary

theorem designatedRuralEnforcerControls (ordinary designated : Nat) :
    ruralEnforcer ordinary (some designated) = designated := by rfl

example : ruralEnforcer 1 (some 3) = 3 := by decide
example : ruralEnforcer 1 none ≠ 3 := by decide

end LocalLaw.«四川省».«眉山市».«眉山市农村人居环境治理条例»
