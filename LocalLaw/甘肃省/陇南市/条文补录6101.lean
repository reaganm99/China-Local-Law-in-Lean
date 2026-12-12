import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《陇南市人民代表大会及其常务委员会立法程序规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c226605b295f
原文节选
第六十六条（节选）　评估报告包括以下内容：（一）地方性法规实施的基本情况；（二）地方性法规对经济、社会、环境等产生的影响；
列举前两项归类核对
-/
def check_344d81a25f43_66 : Rule :=
  ⟨"评估报告包括以下内容", .member, "地方性法规实施的基本情况", "地方性法规对经济、社会、环境等产生的影响"⟩
theorem rule_344d81a25f43_66 (e : Evidence) (i : Position) :
    review check_344d81a25f43_66 e i = .listed ↔
    e.applies check_344d81a25f43_66 i (words check_344d81a25f43_66 i) = .yes ∧
    e.fact check_344d81a25f43_66 i (words check_344d81a25f43_66 i) = .yes :=
  positive_iff check_344d81a25f43_66 e i
example : tests check_344d81a25f43_66 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《陇南市武都城区南北两山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dcc8a44643a89
原文节选
第七条（节选）　南北两山绿化资金以政府投入为主，社会筹措为辅，来源包括：（一）市、武都区人民政府拨付的专项资金；（二）社会投资、捐赠；
列举前两项归类核对
-/
def check_2147d27e730c_7 : Rule :=
  ⟨"南北两山绿化资金以政府投入为主，社会筹措为辅，来源包括", .member, "市、武都区人民政府拨付的专项资金", "社会投资、捐赠"⟩
theorem rule_2147d27e730c_7 (e : Evidence) (i : Position) :
    review check_2147d27e730c_7 e i = .listed ↔
    e.applies check_2147d27e730c_7 i (words check_2147d27e730c_7 i) = .yes ∧
    e.fact check_2147d27e730c_7 i (words check_2147d27e730c_7 i) = .yes :=
  positive_iff check_2147d27e730c_7 e i
example : tests check_2147d27e730c_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
