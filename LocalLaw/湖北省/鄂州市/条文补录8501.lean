import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第二条（节选）　本条例适用于长港河的保护、利用和管理。
直接适用与事项核对
-/
def check_749cfb72197b_2 : Rule :=
  ⟨none, "长港河的保护、利用和管理", .direct, "本条例", false⟩
theorem rule_749cfb72197b_2 (e : Evidence) :
    review check_749cfb72197b_2 e = expected check_749cfb72197b_2 ↔ applies check_749cfb72197b_2 e :=
  conclusion_iff check_749cfb72197b_2 e
example : tests check_749cfb72197b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《鄂州市长港河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
原文节选
第四十四条（节选）　长港河流域的新港、薛家沟以及鄂州市域内的高桥河河道保护，参照本条例执行。
参照执行与事项核对
-/
def check_749cfb72197b_44 : Rule :=
  ⟨none, "长港河流域的新港、薛家沟以及鄂州市域内的高桥河河道保护", .byReference, "本条例执行", false⟩
theorem rule_749cfb72197b_44 (e : Evidence) :
    review check_749cfb72197b_44 e = expected check_749cfb72197b_44 ↔ applies check_749cfb72197b_44 e :=
  conclusion_iff check_749cfb72197b_44 e
example : tests check_749cfb72197b_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《鄂州市餐饮服务业油烟污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08df547be6ae0
原文节选
第二十九条（节选）　机关团体、企事业单位、学校、幼儿园等单位食堂和其他提供餐饮服务场所的油烟污染防治，参照本条例执行。
参照执行与事项核对
-/
def check_641d34ee6e63_29 : Rule :=
  ⟨none, "机关团体、企事业单位、学校、幼儿园等单位食堂和其他提供餐饮服务场所的油烟污染防治", .byReference, "本条例执行", false⟩
theorem rule_641d34ee6e63_29 (e : Evidence) :
    review check_641d34ee6e63_29 e = expected check_641d34ee6e63_29 ↔ applies check_641d34ee6e63_29 e :=
  conclusion_iff check_641d34ee6e63_29 e
example : tests check_641d34ee6e63_29 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
