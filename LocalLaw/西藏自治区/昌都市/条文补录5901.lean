import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《昌都市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c84f56b4741d3
原文节选
第三条（节选）　文明行为促进工作坚持党委统一领导、政府组织实施、部门分工负责、各方协同配合、公众参与践行的工作机制，坚持以人为本、德法兼治、正面引导、奖惩结合的工作原则，
多项原则分项复核
-/
def check_e4ea37d0610d_3 : Rule :=
  ⟨"文明行为促进工作坚持党委统一领导、政府组织实施、部门分工负责、各方协同配合、公众参与践行的工作机制，", "坚持", "以人为本", "德法兼治", ["正面引导", "奖惩结合的工作"]⟩
theorem rule_e4ea37d0610d_3 (e : Evidence) :
    review check_e4ea37d0610d_3 e = .met ↔ confirmed check_e4ea37d0610d_3 e :=
  met_iff check_e4ea37d0610d_3 e
example : tests check_e4ea37d0610d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第三条（节选）　河道采砂管理应当坚持以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，坚持生态优先、科学规划、总量控制、规范开采、确保安全的原则，
多项原则分项复核
-/
def check_0bb8b763f17f_3 : Rule :=
  ⟨"河道采砂管理应当坚持以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，", "坚持", "生态优先", "科学规划", ["总量控制", "规范开采", "确保安全"]⟩
theorem rule_0bb8b763f17f_3 (e : Evidence) :
    review check_0bb8b763f17f_3 e = .met ↔ confirmed check_0bb8b763f17f_3 e :=
  met_iff check_0bb8b763f17f_3 e
example : tests check_0bb8b763f17f_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第四条（节选）　红色资源保护传承应当坚持中国共产党的领导，坚持以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，坚持尊重史实、科学认定、依法保护、合理利用、永续传承的原则，
多项原则分项复核
-/
def check_4524668c2df9_4 : Rule :=
  ⟨"红色资源保护传承应当坚持中国共产党的领导，坚持以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，", "坚持", "尊重史实", "科学认定", ["依法保护", "合理利用", "永续传承"]⟩
theorem rule_4524668c2df9_4 (e : Evidence) :
    review check_4524668c2df9_4 e = .met ↔ confirmed check_4524668c2df9_4 e :=
  met_iff check_4524668c2df9_4 e
example : tests check_4524668c2df9_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《昌都市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7bcc51c027f
原文节选
第四条（节选）　饮用水水源地保护应当坚持以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，坚持科学规划、保护优先、防治结合、强化监管、确保安全的原则。
多项原则分项复核
-/
def check_a12d7e6b2700_4 : Rule :=
  ⟨"饮用水水源地保护应当坚持以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，", "坚持", "科学规划", "保护优先", ["防治结合", "强化监管", "确保安全"]⟩
theorem rule_a12d7e6b2700_4 (e : Evidence) :
    review check_a12d7e6b2700_4 e = .met ↔ confirmed check_a12d7e6b2700_4 e :=
  met_iff check_a12d7e6b2700_4 e
example : tests check_a12d7e6b2700_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
