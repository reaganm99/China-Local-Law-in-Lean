import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《吕梁市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a42995561c8
原文节选
第三条（节选）　住宅物业管理坚持党建引领、政府监管、属地管理、业主自治、专业服务的原则。
多项原则分项复核
-/
def check_704841aea4cf_3 : Rule :=
  ⟨"住宅物业管理", "坚持", "党建引领", "政府监管", ["属地管理", "业主自治", "专业服务"]⟩
theorem rule_704841aea4cf_3 (e : Evidence) :
    review check_704841aea4cf_3 e = .met ↔ confirmed check_704841aea4cf_3 e :=
  met_iff check_704841aea4cf_3 e
example : tests check_704841aea4cf_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第三条（节选）　文明行为促进工作应当坚持法治和德治相结合，遵循以人为本、统筹推进、奖惩并举的原则，
多项原则分项复核
-/
def check_bc072e6bf9dd_3 : Rule :=
  ⟨"文明行为促进工作应当坚持法治和德治相结合，", "遵循", "以人为本", "统筹推进", ["奖惩并举"]⟩
theorem rule_bc072e6bf9dd_3 (e : Evidence) :
    review check_bc072e6bf9dd_3 e = .met ↔ confirmed check_bc072e6bf9dd_3 e :=
  met_iff check_bc072e6bf9dd_3 e
example : tests check_bc072e6bf9dd_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吕梁市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e03cdda116d7
原文节选
第三条（节选）　水污染防治应当坚持预防为主、防治结合、综合治理的原则，
多项原则分项复核
-/
def check_f9920f949fbf_3 : Rule :=
  ⟨"水污染防治应当", "坚持", "预防为主", "防治结合", ["综合治理"]⟩
theorem rule_f9920f949fbf_3 (e : Evidence) :
    review check_f9920f949fbf_3 e = .met ↔ confirmed check_f9920f949fbf_3 e :=
  met_iff check_f9920f949fbf_3 e
example : tests check_f9920f949fbf_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《吕梁市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ecc78a21143
原文节选
第三条（节选）　河道的管理、保护和利用，应当服从防洪总体安排，遵循全面规划、综合治理、严格保护、合理利用的原则。
多项原则分项复核
-/
def check_18b4a453138b_3 : Rule :=
  ⟨"河道的管理、保护和利用，应当服从防洪总体安排，", "遵循", "全面规划", "综合治理", ["严格保护", "合理利用"]⟩
theorem rule_18b4a453138b_3 (e : Evidence) :
    review check_18b4a453138b_3 e = .met ↔ confirmed check_18b4a453138b_3 e :=
  met_iff check_18b4a453138b_3 e
example : tests check_18b4a453138b_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
