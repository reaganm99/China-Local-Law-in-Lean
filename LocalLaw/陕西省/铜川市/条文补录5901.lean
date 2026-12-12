import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《铜川市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd656c2a13830
原文节选
第八条（节选）　市、县（区）人民政府按照属地管理、分级负责、全面覆盖、责任到人的原则，
多项原则分项复核
-/
def check_4b13ea9cd0e2_8 : Rule :=
  ⟨"市、县（区）人民政府", "按照", "属地管理", "分级负责", ["全面覆盖", "责任到人"]⟩
theorem rule_4b13ea9cd0e2_8 (e : Evidence) :
    review check_4b13ea9cd0e2_8 e = .met ↔ confirmed check_4b13ea9cd0e2_8 e :=
  met_iff check_4b13ea9cd0e2_8 e
example : tests check_4b13ea9cd0e2_8 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《铜川市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176095bb87d3266
原文节选
第三条（节选）　文明行为促进工作应当坚持以人为本、社会共治、奖惩结合、系统推进的原则。
多项原则分项复核
-/
def check_f20c5e627f87_3 : Rule :=
  ⟨"文明行为促进工作应当", "坚持", "以人为本", "社会共治", ["奖惩结合", "系统推进"]⟩
theorem rule_f20c5e627f87_3 (e : Evidence) :
    review check_f20c5e627f87_3 e = .met ↔ confirmed check_f20c5e627f87_3 e :=
  met_iff check_f20c5e627f87_3 e
example : tests check_f20c5e627f87_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
