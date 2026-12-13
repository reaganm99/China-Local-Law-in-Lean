import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《漳州市建筑垃圾管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047d0c7fd021f
原文节选
第三十六条（节选）　市属各开发区（投资区）参照适用本办法。
文内指定范围与参照适用
-/
def check_06ea1a0f2454_36 : Rule :=
  ⟨none, "市属各开发区（投资区）", .byReference, "本办法", false⟩
theorem rule_06ea1a0f2454_36 (e : Evidence) :
    review check_06ea1a0f2454_36 e = expected check_06ea1a0f2454_36 ↔ applies check_06ea1a0f2454_36 e :=
  conclusion_iff check_06ea1a0f2454_36 e
example : tests check_06ea1a0f2454_36 =
    [.refer, .outside, .pending, .notMatched, .pending, .refer, .refer, .refer, .refer, .refer, .refer] := by rfl

/- 《漳州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b7157e942754
原文节选
第二条（节选）　本市城市规划区内和县人民政府所在地的镇（街道）规划区内海绵城市的规划建设、运行维护和监督管理等活动，适用本条例。
文内指定范围与直接适用
-/
def check_643663e2c9d1_2 : Rule :=
  ⟨none, "本市城市规划区内和县人民政府所在地的镇（街道）规划区内海绵城市的规划建设、运行维护和监督管理等活动", .direct, "本条例", false⟩
theorem rule_643663e2c9d1_2 (e : Evidence) :
    review check_643663e2c9d1_2 e = expected check_643663e2c9d1_2 ↔ applies check_643663e2c9d1_2 e :=
  conclusion_iff check_643663e2c9d1_2 e
example : tests check_643663e2c9d1_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
