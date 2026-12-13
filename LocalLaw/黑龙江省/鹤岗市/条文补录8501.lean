import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《鹤岗市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a361a0684b2a
原文节选
第八十二条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定或者决议，适用本条例的有关规定。
直接适用与事项核对
-/
def check_b2cfa1cf6481_82 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定或者决议", .direct, "本条例的有关规定", true⟩
theorem rule_b2cfa1cf6481_82 (e : Evidence) :
    review check_b2cfa1cf6481_82 e = expected check_b2cfa1cf6481_82 ↔ applies check_b2cfa1cf6481_82 e :=
  conclusion_iff check_b2cfa1cf6481_82 e
example : tests check_b2cfa1cf6481_82 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《鹤岗市农村人居环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a143c8a1166cda
原文节选
第二条（节选）　本条例适用于本市行政区内农村地区。
直接适用与事项核对
-/
def check_82cd2ca53bbc_2 : Rule :=
  ⟨none, "本市行政区内农村地区", .direct, "本条例", false⟩
theorem rule_82cd2ca53bbc_2 (e : Evidence) :
    review check_82cd2ca53bbc_2 e = expected check_82cd2ca53bbc_2 ↔ applies check_82cd2ca53bbc_2 e :=
  conclusion_iff check_82cd2ca53bbc_2 e
example : tests check_82cd2ca53bbc_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《鹤岗市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a143c72a5c6467
原文节选
第二条（节选）　本条例适用于本市的五号水库、细鳞河水库集中式地表水饮用水水源的保护。
直接适用与事项核对
-/
def check_3fd96715f185_2 : Rule :=
  ⟨none, "本市的五号水库、细鳞河水库集中式地表水饮用水水源的保护", .direct, "本条例", false⟩
theorem rule_3fd96715f185_2 (e : Evidence) :
    review check_3fd96715f185_2 e = expected check_3fd96715f185_2 ↔ applies check_3fd96715f185_2 e :=
  conclusion_iff check_3fd96715f185_2 e
example : tests check_3fd96715f185_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
