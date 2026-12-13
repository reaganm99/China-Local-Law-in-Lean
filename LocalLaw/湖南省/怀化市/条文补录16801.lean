import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《怀化市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165188ad14a0073
原文节选
第三条（节选）　市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规，对市人民政府规章的备案审查，适用本条例。
独立分句的直接适用与事项核对
-/
def check_11f709295a9f_3 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会制定、修改、废止、解释地方性法规，对市人民政府规章的备案审查", .direct, "本条例", false⟩
theorem rule_11f709295a9f_3 (e : Evidence) :
    review check_11f709295a9f_3 e = expected check_11f709295a9f_3 ↔ applies check_11f709295a9f_3 e :=
  conclusion_iff check_11f709295a9f_3 e
example : tests check_11f709295a9f_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《怀化市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d30d260a615e6
原文节选
第二条（节选）　市、县（市）人民政府所在地城市建成区以及市、县（市、区）人民政府确定的其他区域内停车设施规划、建设、管理和机动车停车行为，适用本条例。
独立分句的直接适用与事项核对
-/
def check_30470bf9a6cb_2 : Rule :=
  ⟨none, "市、县（市）人民政府所在地城市建成区以及市、县（市、区）人民政府确定的其他区域内停车设施规划、建设、管理和机动车停车行为", .direct, "本条例", false⟩
theorem rule_30470bf9a6cb_2 (e : Evidence) :
    review check_30470bf9a6cb_2 e = expected check_30470bf9a6cb_2 ↔ applies check_30470bf9a6cb_2 e :=
  conclusion_iff check_30470bf9a6cb_2 e
example : tests check_30470bf9a6cb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
