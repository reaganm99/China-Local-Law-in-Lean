import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《晋城市农村自建房管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fc0f0f0017fd39125e55385
原文节选
第三条（节选）　农村自建房建设管理遵循规划先行、先批后建、一户一宅、安全适用、风貌协调的原则，
多项原则分项复核
-/
def check_f22978287496_3 : Rule :=
  ⟨"农村自建房建设管理", "遵循", "规划先行", "先批后建", ["一户一宅", "安全适用", "风貌协调"]⟩
theorem rule_f22978287496_3 (e : Evidence) :
    review check_f22978287496_3 e = .met ↔ confirmed check_f22978287496_3 e :=
  met_iff check_f22978287496_3 e
example : tests check_f22978287496_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169465f94401a8f
原文节选
第四条（节选）　文明行为促进工作应当坚持以人为本、社会共治、奖惩结合、系统推进的原则，
多项原则分项复核
-/
def check_e810d1c5a589_4 : Rule :=
  ⟨"文明行为促进工作应当", "坚持", "以人为本", "社会共治", ["奖惩结合", "系统推进"]⟩
theorem rule_e810d1c5a589_4 (e : Evidence) :
    review check_e810d1c5a589_4 e = .met ↔ confirmed check_e810d1c5a589_4 e :=
  met_iff check_e810d1c5a589_4 e
example : tests check_e810d1c5a589_4 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018518dffcb355c4
原文节选
第三十一条（节选）　停车场出入口因行车对人行道造成损坏的，按照谁经营、谁养护的原则，
并列原则分项复核
-/
def check_75f9b2eea2da_31 : Rule :=
  ⟨"停车场出入口因行车对人行道造成损坏的，", "按照", "谁经营", "谁养护", []⟩
theorem rule_75f9b2eea2da_31 (e : Evidence) :
    review check_75f9b2eea2da_31 e = .met ↔ confirmed check_75f9b2eea2da_31 e :=
  met_iff check_75f9b2eea2da_31 e
example : tests check_75f9b2eea2da_31 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《晋城市村庄规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017106674e6377f9
原文节选
第三条（节选）　村庄规划建设应当尊重村庄发展的多样化和差异性，坚持生态优先、城乡统筹、集约利用、布局安全、因地制宜、历史传承的原则，
多项原则分项复核
-/
def check_f1fafba5e8d3_3 : Rule :=
  ⟨"村庄规划建设应当尊重村庄发展的多样化和差异性，", "坚持", "生态优先", "城乡统筹", ["集约利用", "布局安全", "因地制宜", "历史传承"]⟩
theorem rule_f1fafba5e8d3_3 (e : Evidence) :
    review check_f1fafba5e8d3_3 e = .met ↔ confirmed check_f1fafba5e8d3_3 e :=
  met_iff check_f1fafba5e8d3_3 e
example : tests check_f1fafba5e8d3_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
