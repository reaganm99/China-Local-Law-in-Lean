import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宿迁市洋河双沟酒产区地下水保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08508c9761103
原文节选
第二十六条（节选）　在酒产区地下水保护区内，禁止实施下列污染或者可能污染地下水的行为：（一）向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物；（二）将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下；
按共同前提逐项核对前两项归属
-/
def check_ec398fad8ef5_26 : Rule :=
  ⟨"在酒产区地下水保护区内，禁止实施下列污染或者可能污染地下水的行为", .member, "向水体排放、倾倒工业废渣、城镇垃圾和其他废弃物", "将含有汞、镉、砷、铬、铅、氰化物、黄磷等的可溶性剧毒废渣向水体排放、倾倒或者直接埋入地下"⟩
theorem rule_ec398fad8ef5_26 (e : Evidence) (i : Position) :
    review check_ec398fad8ef5_26 e i = .listed ↔
    e.applies check_ec398fad8ef5_26 i (words check_ec398fad8ef5_26 i) = .yes ∧
    e.fact check_ec398fad8ef5_26 i (words check_ec398fad8ef5_26 i) = .yes :=
  positive_iff check_ec398fad8ef5_26 e i
example : tests check_ec398fad8ef5_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《宿迁市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b739ad4d70456
原文节选
第二十四条（节选）　下列场所不得用于人员居住：（一）生产、经营、储存易燃易爆危险品的场所；（二）具有火灾危险的厂房、仓库等场所；
按共同前提逐项核对前两项归属
-/
def check_f98c956b8467_24 : Rule :=
  ⟨"下列场所不得用于人员居住", .member, "生产、经营、储存易燃易爆危险品的场所", "具有火灾危险的厂房、仓库等场所"⟩
theorem rule_f98c956b8467_24 (e : Evidence) (i : Position) :
    review check_f98c956b8467_24 e i = .listed ↔
    e.applies check_f98c956b8467_24 i (words check_f98c956b8467_24 i) = .yes ∧
    e.fact check_f98c956b8467_24 i (words check_f98c956b8467_24 i) = .yes :=
  positive_iff check_f98c956b8467_24 e i
example : tests check_f98c956b8467_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
