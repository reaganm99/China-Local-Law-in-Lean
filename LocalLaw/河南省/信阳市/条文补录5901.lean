import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第四条（节选）　停车场的建设和管理遵循规划引导、政府主导、共建共享、依法治理、便民高效的原则。
多项原则分项复核
-/
def check_878f8b2750ab_4 : Rule :=
  ⟨"停车场的建设和管理", "遵循", "规划引导", "政府主导", ["共建共享", "依法治理", "便民高效"]⟩
theorem rule_878f8b2750ab_4 (e : Evidence) :
    review check_878f8b2750ab_4 e = .met ↔ confirmed check_878f8b2750ab_4 e :=
  met_iff check_878f8b2750ab_4 e
example : tests check_878f8b2750ab_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第三条（节选）　城乡人居环境综合治理应当构建党委领导、政府主导、部门协作、社会参与的工作格局，遵循生态优先、绿色发展、宜居宜业、共建共享的原则。
多项原则分项复核
-/
def check_37343e54f7f2_3 : Rule :=
  ⟨"城乡人居环境综合治理应当构建党委领导、政府主导、部门协作、社会参与的工作格局，", "遵循", "生态优先", "绿色发展", ["宜居宜业", "共建共享"]⟩
theorem rule_37343e54f7f2_3 (e : Evidence) :
    review check_37343e54f7f2_3 e = .met ↔ confirmed check_37343e54f7f2_3 e :=
  met_iff check_37343e54f7f2_3 e
example : tests check_37343e54f7f2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第四条（节选）　民宿发展应当贯彻新发展理念，突出地方特色，坚持政府引导、市场运作、全域统筹、生态优先、融合发展、规范有序的原则。
多项原则分项复核
-/
def check_ab519164291f_4 : Rule :=
  ⟨"民宿发展应当贯彻新发展理念，突出地方特色，", "坚持", "政府引导", "市场运作", ["全域统筹", "生态优先", "融合发展", "规范有序"]⟩
theorem rule_ab519164291f_4 (e : Evidence) :
    review check_ab519164291f_4 e = .met ↔ confirmed check_ab519164291f_4 e :=
  met_iff check_ab519164291f_4 e
example : tests check_ab519164291f_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
