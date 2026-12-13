import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《十堰市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e36087c7166
原文节选
第二条（节选）　在本市中心城区内开展山体保护和资源利用活动，适用本条例。
直接适用与事项核对
-/
def check_7adbee12c46d_2 : Rule :=
  ⟨some "在本市中心城区内", "开展山体保护和资源利用活动", .direct, "本条例", false⟩
theorem rule_7adbee12c46d_2 (e : Evidence) :
    review check_7adbee12c46d_2 e = expected check_7adbee12c46d_2 ↔ applies check_7adbee12c46d_2 e :=
  conclusion_iff check_7adbee12c46d_2 e
example : tests check_7adbee12c46d_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

/- 《十堰市武当山古建筑群保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ccc156ff3
原文节选
第二条（节选）　本条例适用于武当山古建筑群的保护、管理和利用等活动。
直接适用与事项核对
-/
def check_9e6c0abf6ecb_2 : Rule :=
  ⟨none, "武当山古建筑群的保护、管理和利用等活动", .direct, "本条例", false⟩
theorem rule_9e6c0abf6ecb_2 (e : Evidence) :
    review check_9e6c0abf6ecb_2 e = expected check_9e6c0abf6ecb_2 ↔ applies check_9e6c0abf6ecb_2 e :=
  conclusion_iff check_9e6c0abf6ecb_2 e
example : tests check_9e6c0abf6ecb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
