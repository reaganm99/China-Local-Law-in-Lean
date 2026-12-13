import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《延边朝鲜族自治州城市管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190d810d3fd346d
原文节选
第二条（节选）　市人民政府所在地城市建成区和县人民政府所在地镇建成区内的城市管理活动，适用本条例。
直接适用与事项核对
-/
def check_ee8032f9c823_2 : Rule :=
  ⟨none, "市人民政府所在地城市建成区和县人民政府所在地镇建成区内的城市管理活动", .direct, "本条例", false⟩
theorem rule_ee8032f9c823_2 (e : Evidence) :
    review check_ee8032f9c823_2 e = expected check_ee8032f9c823_2 ↔ applies check_ee8032f9c823_2 e :=
  conclusion_iff check_ee8032f9c823_2 e
example : tests check_ee8032f9c823_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
