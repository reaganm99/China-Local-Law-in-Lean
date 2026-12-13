import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第二条（节选）　本条例适用于本市实行城市化管理区域的户外广告和牌匾标识的规划、设置、维护及其相关管理活动。
直接适用与事项核对
-/
def check_5ccb4ed885ae_2 : Rule :=
  ⟨none, "本市实行城市化管理区域的户外广告和牌匾标识的规划、设置、维护及其相关管理活动", .direct, "本条例", false⟩
theorem rule_5ccb4ed885ae_2 (e : Evidence) :
    review check_5ccb4ed885ae_2 e = expected check_5ccb4ed885ae_2 ↔ applies check_5ccb4ed885ae_2 e :=
  conclusion_iff check_5ccb4ed885ae_2 e
example : tests check_5ccb4ed885ae_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第四十三条（节选）　其他红色资源的保护管理、传承弘扬、保障监督等活动，参照本条例有关规定执行。
参照执行与事项核对
-/
def check_d47625cdd606_43 : Rule :=
  ⟨none, "其他红色资源的保护管理、传承弘扬、保障监督等活动", .byReference, "本条例有关规定执行", true⟩
theorem rule_d47625cdd606_43 (e : Evidence) :
    review check_d47625cdd606_43 e = expected check_d47625cdd606_43 ↔ applies check_d47625cdd606_43 e :=
  conclusion_iff check_d47625cdd606_43 e
example : tests check_d47625cdd606_43 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .notMatched, .pending, .refer, .refer] := by rfl

end LocalLaw.Supplement
