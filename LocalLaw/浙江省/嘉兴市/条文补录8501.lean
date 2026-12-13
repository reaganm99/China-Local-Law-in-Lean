import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《嘉兴市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce048a1937d9
原文节选
第四十二条（节选）　业主自行管理的住宅物业和非住宅物业的管理及其监督活动，参照本条例执行。
参照执行与事项核对
-/
def check_1a4ffbbdf7ea_42 : Rule :=
  ⟨none, "业主自行管理的住宅物业和非住宅物业的管理及其监督活动", .byReference, "本条例执行", false⟩
theorem rule_1a4ffbbdf7ea_42 (e : Evidence) :
    review check_1a4ffbbdf7ea_42 e = expected check_1a4ffbbdf7ea_42 ↔ applies check_1a4ffbbdf7ea_42 e :=
  conclusion_iff check_1a4ffbbdf7ea_42 e
example : tests check_1a4ffbbdf7ea_42 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《嘉兴市南湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e064ea35ba1
原文节选
第二条（节选）　南湖的规划、建设、管理和利用等活动，适用本条例。
直接适用与事项核对
-/
def check_44e3c0022ed4_2 : Rule :=
  ⟨none, "南湖的规划、建设、管理和利用等活动", .direct, "本条例", false⟩
theorem rule_44e3c0022ed4_2 (e : Evidence) :
    review check_44e3c0022ed4_2 e = expected check_44e3c0022ed4_2 ↔ applies check_44e3c0022ed4_2 e :=
  conclusion_iff check_44e3c0022ed4_2 e
example : tests check_44e3c0022ed4_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《嘉兴市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018575b157775b16
原文节选
第二条（节选）　本市城市、镇开发边界内绿化的规划、建设、保护及其监督管理，适用本条例。
直接适用与事项核对
-/
def check_410af4dcbffe_2 : Rule :=
  ⟨none, "本市城市、镇开发边界内绿化的规划、建设、保护及其监督管理", .direct, "本条例", false⟩
theorem rule_410af4dcbffe_2 (e : Evidence) :
    review check_410af4dcbffe_2 e = expected check_410af4dcbffe_2 ↔ applies check_410af4dcbffe_2 e :=
  conclusion_iff check_410af4dcbffe_2 e
example : tests check_410af4dcbffe_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
