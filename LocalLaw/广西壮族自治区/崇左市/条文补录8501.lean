import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《崇左市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b6843bd4b2a73
原文节选
第二十三条（节选）　县级人民政府依法设置的食用农产品临时经营场所以及经依法登记注册的经营食用农产品的超市、社区菜店、便利店的管理，参照本条例的有关规定执行。
参照执行与事项核对
-/
def check_c26643a69b90_23 : Rule :=
  ⟨none, "县级人民政府依法设置的食用农产品临时经营场所以及经依法登记注册的经营食用农产品的超市、社区菜店、便利店的管理", .byReference, "本条例的有关规定执行", true⟩
theorem rule_c26643a69b90_23 (e : Evidence) :
    review check_c26643a69b90_23 e = expected check_c26643a69b90_23 ↔ applies check_c26643a69b90_23 e :=
  conclusion_iff check_c26643a69b90_23 e
example : tests check_c26643a69b90_23 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

/- 《崇左市龙峡山保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176f9e688340681
原文节选
第二条（节选）　本条例适用于龙峡山的保护、管理和利用活动。
直接适用与事项核对
-/
def check_775a4520fdea_2 : Rule :=
  ⟨none, "龙峡山的保护、管理和利用活动", .direct, "本条例", false⟩
theorem rule_775a4520fdea_2 (e : Evidence) :
    review check_775a4520fdea_2 e = expected check_775a4520fdea_2 ↔ applies check_775a4520fdea_2 e :=
  conclusion_iff check_775a4520fdea_2 e
example : tests check_775a4520fdea_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
