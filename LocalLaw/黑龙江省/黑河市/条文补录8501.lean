import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《黑河市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196a368e63308b8
原文节选
第七十九条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定或者决议，适用本条例的有关规定。
直接适用与事项核对
-/
def check_d1e809aaf680_79 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定或者决议", .direct, "本条例的有关规定", true⟩
theorem rule_d1e809aaf680_79 (e : Evidence) :
    review check_d1e809aaf680_79 e = expected check_d1e809aaf680_79 ↔ applies check_d1e809aaf680_79 e :=
  conclusion_iff check_d1e809aaf680_79 e
example : tests check_d1e809aaf680_79 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《黑河市城市供热用热办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a33047c5253d
原文节选
第二条（节选）　市、县（市、区）城市建成区供热用热以及相关活动，适用本办法。
直接适用与事项核对
-/
def check_1ea02266a5bf_2 : Rule :=
  ⟨none, "市、县（市、区）城市建成区供热用热以及相关活动", .direct, "本办法", false⟩
theorem rule_1ea02266a5bf_2 (e : Evidence) :
    review check_1ea02266a5bf_2 e = expected check_1ea02266a5bf_2 ↔ applies check_1ea02266a5bf_2 e :=
  conclusion_iff check_1ea02266a5bf_2 e
example : tests check_1ea02266a5bf_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《黑河市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161d0bb8a3908ad
原文节选
第二条（节选）　本条例适用于市、县（市、区）城市建成区和其他实行城市化管理的区域。
直接适用与事项核对
-/
def check_0667f4dd3dec_2 : Rule :=
  ⟨none, "市、县（市、区）城市建成区和其他实行城市化管理的区域", .direct, "本条例", false⟩
theorem rule_0667f4dd3dec_2 (e : Evidence) :
    review check_0667f4dd3dec_2 e = expected check_0667f4dd3dec_2 ↔ applies check_0667f4dd3dec_2 e :=
  conclusion_iff check_0667f4dd3dec_2 e
example : tests check_0667f4dd3dec_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
