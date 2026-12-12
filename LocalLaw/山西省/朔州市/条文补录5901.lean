import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第三条（节选）　本市固体废物污染环境防治，坚持减量化、资源化、无害化和污染担责的原则。
多项原则分项复核
-/
def check_ed87aab0dcb2_3 : Rule :=
  ⟨"本市固体废物污染环境防治，", "坚持", "减量化", "资源化", ["无害化和污染担责"]⟩
theorem rule_ed87aab0dcb2_3 (e : Evidence) :
    review check_ed87aab0dcb2_3 e = .met ↔ confirmed check_ed87aab0dcb2_3 e :=
  met_iff check_ed87aab0dcb2_3 e
example : tests check_ed87aab0dcb2_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市应县佛宫寺释迦塔保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01747209e8660e9c
原文节选
第十九条（节选）　佛宫寺释迦塔的利用遵循正面导向、注重公益、促进保护、服务公众的原则，
多项原则分项复核
-/
def check_f3dfb5f6dd55_19 : Rule :=
  ⟨"佛宫寺释迦塔的利用", "遵循", "正面导向", "注重公益", ["促进保护", "服务公众"]⟩
theorem rule_f3dfb5f6dd55_19 (e : Evidence) :
    review check_f3dfb5f6dd55_19 e = .met ↔ confirmed check_f3dfb5f6dd55_19 e :=
  met_iff check_f3dfb5f6dd55_19 e
example : tests check_f3dfb5f6dd55_19 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第三条（节选）　桑干河流域生态修复与保护坚持科学规划、保护优先、流域统筹、综合治理、合理利用和损害担责的原则。
多项原则分项复核
-/
def check_adbd0f335c7d_3 : Rule :=
  ⟨"桑干河流域生态修复与保护", "坚持", "科学规划", "保护优先", ["流域统筹", "综合治理", "合理利用和损害担责"]⟩
theorem rule_adbd0f335c7d_3 (e : Evidence) :
    review check_adbd0f335c7d_3 e = .met ↔ confirmed check_adbd0f335c7d_3 e :=
  met_iff check_adbd0f335c7d_3 e
example : tests check_adbd0f335c7d_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《朔州市桑干河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ca856da3bc5
原文节选
第三十二条（节选）　桑干河流域范围内煤炭、火电、冶金、化工、焦化等建设项目及工业集聚区的布局，应当坚持以水定城、以水定地、以水定人、以水定产的原则，
多项原则分项复核
-/
def check_adbd0f335c7d_32 : Rule :=
  ⟨"桑干河流域范围内煤炭、火电、冶金、化工、焦化等建设项目及工业集聚区的布局，应当", "坚持", "以水定城", "以水定地", ["以水定人", "以水定产"]⟩
theorem rule_adbd0f335c7d_32 (e : Evidence) :
    review check_adbd0f335c7d_32 e = .met ↔ confirmed check_adbd0f335c7d_32 e :=
  met_iff check_adbd0f335c7d_32 e
example : tests check_adbd0f335c7d_32 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
