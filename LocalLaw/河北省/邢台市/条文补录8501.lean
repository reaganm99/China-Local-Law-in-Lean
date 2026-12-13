import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《邢台市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f405b3a117f
原文节选
第四十条（节选）　实行城市化管理地区以外的供热用热及相关管理活动，参照本条例的规定执行。
参照执行与事项核对
-/
def check_80c65d310abd_40 : Rule :=
  ⟨none, "实行城市化管理地区以外的供热用热及相关管理活动", .byReference, "本条例的规定执行", false⟩
theorem rule_80c65d310abd_40 (e : Evidence) :
    review check_80c65d310abd_40 e = expected check_80c65d310abd_40 ↔ applies check_80c65d310abd_40 e :=
  conclusion_iff check_80c65d310abd_40 e
example : tests check_80c65d310abd_40 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第四十四条（节选）　县级工业遗产的普查、认定、保护和利用，参照本条例的规定执行。
参照执行与事项核对
-/
def check_fe9b8ebaac3c_44 : Rule :=
  ⟨none, "县级工业遗产的普查、认定、保护和利用", .byReference, "本条例的规定执行", false⟩
theorem rule_fe9b8ebaac3c_44 (e : Evidence) :
    review check_fe9b8ebaac3c_44 e = expected check_fe9b8ebaac3c_44 ↔ applies check_fe9b8ebaac3c_44 e :=
  conclusion_iff check_fe9b8ebaac3c_44 e
example : tests check_fe9b8ebaac3c_44 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第二条（节选）　外卖配送等点到点直接送达物品的活动不适用本条例。
排除适用与事项核对
-/
def check_34e1cbc683f0_2 : Rule :=
  ⟨none, "外卖配送等点到点直接送达物品的活动", .exclude, "本条例", false⟩
theorem rule_34e1cbc683f0_2 (e : Evidence) :
    review check_34e1cbc683f0_2 e = expected check_34e1cbc683f0_2 ↔ applies check_34e1cbc683f0_2 e :=
  conclusion_iff check_34e1cbc683f0_2 e
example : tests check_34e1cbc683f0_2 =
    [.excluded, .outside, .pending, .notMatched, .pending, .excluded, .excluded, .excluded, .excluded, .excluded, .excluded] := by rfl

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文节选
第二条（节选）　本市行政区内百泉泉域（主要包括百泉、达活泉等泉群）范围内水资源的保护、利用、管理和监督等活动，适用本条例。
直接适用与事项核对
-/
def check_256c269c871b_2 : Rule :=
  ⟨none, "本市行政区内百泉泉域（主要包括百泉、达活泉等泉群）范围内水资源的保护、利用、管理和监督等活动", .direct, "本条例", false⟩
theorem rule_256c269c871b_2 (e : Evidence) :
    review check_256c269c871b_2 e = expected check_256c269c871b_2 ↔ applies check_256c269c871b_2 e :=
  conclusion_iff check_256c269c871b_2 e
example : tests check_256c269c871b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
