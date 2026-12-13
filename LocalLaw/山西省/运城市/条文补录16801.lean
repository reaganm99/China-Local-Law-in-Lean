import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《运城市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019305b2a8ac1604
原文节选
第三十八条（节选）　列入工业和信息化部公布的《道路机动车辆生产企业及产品公告》的电动摩托车、低速电动车等车辆的停放、充电和消防安全，参照本条例执行。
独立分句的参照执行与事项核对
-/
def check_d2a646298fb4_38 : Rule :=
  ⟨none, "列入工业和信息化部公布的《道路机动车辆生产企业及产品公告》的电动摩托车、低速电动车等车辆的停放、充电和消防安全", .byReference, "本条例执行", false⟩
theorem rule_d2a646298fb4_38 (e : Evidence) :
    review check_d2a646298fb4_38 e = expected check_d2a646298fb4_38 ↔ applies check_d2a646298fb4_38 e :=
  conclusion_iff check_d2a646298fb4_38 e
example : tests check_d2a646298fb4_38 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

end LocalLaw.Supplement
