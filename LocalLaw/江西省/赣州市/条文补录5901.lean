import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《赣州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018538ff6c994235
原文节选
第三条（节选）　农村住房建设管理应当坚持依法管理和村民自治相结合，遵循保护耕地、规划先行、一户一宅、先批后建的原则，
多项原则分项复核
-/
def check_714b3f54f059_3 : Rule :=
  ⟨"农村住房建设管理应当坚持依法管理和村民自治相结合，", "遵循", "保护耕地", "规划先行", ["一户一宅", "先批后建"]⟩
theorem rule_714b3f54f059_3 (e : Evidence) :
    review check_714b3f54f059_3 e = .met ↔ confirmed check_714b3f54f059_3 e :=
  met_iff check_714b3f54f059_3 e
example : tests check_714b3f54f059_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《赣州市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0fcf48f73afa
原文节选
第三条（节选）　水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针，坚持谁开发利用水土资源谁负责保护、谁造成水土流失谁负责治理的原则。
并列原则分项复核
-/
def check_184970c0b804_3 : Rule :=
  ⟨"水土保持工作实行预防为主、保护优先、全面规划、综合治理、因地制宜、突出重点、科学管理、注重效益的方针，", "坚持", "谁开发利用水土资源谁负责保护", "谁造成水土流失谁负责治理", []⟩
theorem rule_184970c0b804_3 (e : Evidence) :
    review check_184970c0b804_3 e = .met ↔ confirmed check_184970c0b804_3 e :=
  met_iff check_184970c0b804_3 e
example : tests check_184970c0b804_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

/- 《赣州市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4f9a632e4fb1
原文节选
第三十四条（节选）　调解服务费由商事调解组织按照公平合理、诚实信用的原则，
并列原则分项复核
-/
def check_12aaa2da370d_34 : Rule :=
  ⟨"调解服务费由商事调解组织", "按照", "公平合理", "诚实信用", []⟩
theorem rule_12aaa2da370d_34 (e : Evidence) :
    review check_12aaa2da370d_34 e = .met ↔ confirmed check_12aaa2da370d_34 e :=
  met_iff check_12aaa2da370d_34 e
example : tests check_12aaa2da370d_34 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .met, .met,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
