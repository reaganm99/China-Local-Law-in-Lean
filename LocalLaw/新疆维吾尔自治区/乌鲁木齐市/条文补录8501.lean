import LocalLaw.ApplicationRoutes

/- 仅核对该分句指定的适用方式。先核实主体、事项、完整地域、版本、其他前提及例外。
“有关规定”等限定须另核所涉部分。可选择参照时，未采用不等于违反义务。
未命中本分句不能推出整部法规不适用。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ApplicationRoutes

/- 《乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2bd86095
原文节选
第二条（节选）　在公共场所穿戴其他宣扬宗教极端思想的服饰、佩戴或者使用徽章、器物、纪念品和标识、标志的，适用本规定。
直接适用与事项核对
-/
def check_cb2b2b2597cb_2 : Rule :=
  ⟨none, "在公共场所穿戴其他宣扬宗教极端思想的服饰、佩戴或者使用徽章、器物、纪念品和标识、标志的", .direct, "本规定", false⟩
theorem rule_cb2b2b2597cb_2 (e : Evidence) :
    review check_cb2b2b2597cb_2 e = expected check_cb2b2b2597cb_2 ↔ applies check_cb2b2b2597cb_2 e :=
  conclusion_iff check_cb2b2b2597cb_2 e
example : tests check_cb2b2b2597cb_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第六十五条（节选）　市人民代表大会及其常务委员会作出有关地方性法规问题的决定，适用本条例的有关规定。
直接适用与事项核对
-/
def check_4fb05441b184_65 : Rule :=
  ⟨none, "市人民代表大会及其常务委员会作出有关地方性法规问题的决定", .direct, "本条例的有关规定", true⟩
theorem rule_4fb05441b184_65 (e : Evidence) :
    review check_4fb05441b184_65 e = expected check_4fb05441b184_65 ↔ applies check_4fb05441b184_65 e :=
  conclusion_iff check_4fb05441b184_65 e
example : tests check_4fb05441b184_65 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .notMatched, .pending, .apply, .apply] := by rfl

/- 《乌鲁木齐市国民经济和社会发展计划、预算的审批监督规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fb4246131
原文节选
第二条（节选）　本规定适用于本市的五年规划、年度计划、预算、决算的审查、批准和监督。
直接适用与事项核对
-/
def check_55f0e797b17b_2 : Rule :=
  ⟨none, "本市的五年规划、年度计划、预算、决算的审查、批准和监督", .direct, "本规定", false⟩
theorem rule_55f0e797b17b_2 (e : Evidence) :
    review check_55f0e797b17b_2 e = expected check_55f0e797b17b_2 ↔ applies check_55f0e797b17b_2 e :=
  conclusion_iff check_55f0e797b17b_2 e
example : tests check_55f0e797b17b_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《乌鲁木齐市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daaa9f59931a5
原文节选
第三条（节选）　本条例适用于本市规划区内城市排水规划、建设、管理和排水设施的养护、使用、保护。
直接适用与事项核对
-/
def check_50a753d7c8bd_3 : Rule :=
  ⟨none, "本市规划区内城市排水规划、建设、管理和排水设施的养护、使用、保护", .direct, "本条例", false⟩
theorem rule_50a753d7c8bd_3 (e : Evidence) :
    review check_50a753d7c8bd_3 e = expected check_50a753d7c8bd_3 ↔ applies check_50a753d7c8bd_3 e :=
  conclusion_iff check_50a753d7c8bd_3 e
example : tests check_50a753d7c8bd_3 =
    [.apply, .outside, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply, .apply, .apply] := by rfl

/- 《乌鲁木齐市城市道路照明设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288213443b2f
原文节选
第二条（节选）　本条例适用于本市城市规划区内城市道路照明设施的建设、管理和保护。
直接适用与事项核对
-/
def check_8486c41c8afe_2 : Rule :=
  ⟨some "本市城市规划区内", "城市道路照明设施的建设、管理和保护", .direct, "本条例", false⟩
theorem rule_8486c41c8afe_2 (e : Evidence) :
    review check_8486c41c8afe_2 e = expected check_8486c41c8afe_2 ↔ applies check_8486c41c8afe_2 e :=
  conclusion_iff check_8486c41c8afe_2 e
example : tests check_8486c41c8afe_2 =
    [.apply, .outside, .pending, .notMatched, .pending, .notMatched, .pending, .apply, .apply, .apply, .apply] := by rfl

end LocalLaw.Supplement
