import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《淮南市产品质量促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba07605d44c7b
原文节选
第三条（节选）　产品质量促进坚持质量第一、效益优先、安全可靠、绿色发展的原则，
多项原则分项复核
-/
def check_59c390957df4_3 : Rule :=
  ⟨"产品质量促进", "坚持", "质量第一", "效益优先", ["安全可靠", "绿色发展"]⟩
theorem rule_59c390957df4_3 (e : Evidence) :
    review check_59c390957df4_3 e = .met ↔ confirmed check_59c390957df4_3 e :=
  met_iff check_59c390957df4_3 e
example : tests check_59c390957df4_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第四条（节选）　地名管理坚持尊重历史和现状、维护地名相对稳定、确保地名规范使用的原则。
多项原则分项复核
-/
def check_d817c29c4d9b_4 : Rule :=
  ⟨"地名管理", "坚持", "尊重历史和现状", "维护地名相对稳定", ["确保地名规范使用"]⟩
theorem rule_d817c29c4d9b_4 (e : Evidence) :
    review check_d817c29c4d9b_4 e = .met ↔ confirmed check_d817c29c4d9b_4 e :=
  met_iff check_d817c29c4d9b_4 e
example : tests check_d817c29c4d9b_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
