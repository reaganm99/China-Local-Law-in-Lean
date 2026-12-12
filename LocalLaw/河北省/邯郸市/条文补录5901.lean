import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《邯郸市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f0de2ec0fd3
原文节选
第五条（节选）　市、县（市、区）人民政府按照全面覆盖、属地管理、分级负责、责权分明的原则，
多项原则分项复核
-/
def check_fe6e45bc579f_5 : Rule :=
  ⟨"市、县（市、区）人民政府", "按照", "全面覆盖", "属地管理", ["分级负责", "责权分明"]⟩
theorem rule_fe6e45bc579f_5 (e : Evidence) :
    review check_fe6e45bc579f_5 e = .met ↔ confirmed check_fe6e45bc579f_5 e :=
  met_iff check_fe6e45bc579f_5 e
example : tests check_fe6e45bc579f_5 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d9080f4854bcc
原文节选
第三条（节选）　气象灾害防御工作坚持以人为本、科学防御、预防为主、防治结合、分工合作、分级负责的原则，
多项原则分项复核
-/
def check_f1b305a135e4_3 : Rule :=
  ⟨"气象灾害防御工作", "坚持", "以人为本", "科学防御", ["预防为主", "防治结合", "分工合作", "分级负责"]⟩
theorem rule_f1b305a135e4_3 (e : Evidence) :
    review check_f1b305a135e4_3 e = .met ↔ confirmed check_f1b305a135e4_3 e :=
  met_iff check_f1b305a135e4_3 e
example : tests check_f1b305a135e4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《邯郸市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d907fab204bbc
原文节选
第四条（节选）　燃气工作坚持统筹规划、保障安全、确保供应、规范服务、节能高效的原则。
多项原则分项复核
-/
def check_d2e797ab5d2c_4 : Rule :=
  ⟨"燃气工作", "坚持", "统筹规划", "保障安全", ["确保供应", "规范服务", "节能高效"]⟩
theorem rule_d2e797ab5d2c_4 (e : Evidence) :
    review check_d2e797ab5d2c_4 e = .met ↔ confirmed check_d2e797ab5d2c_4 e :=
  met_iff check_d2e797ab5d2c_4 e
example : tests check_d2e797ab5d2c_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
