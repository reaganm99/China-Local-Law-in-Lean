import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第二条（节选）　本市行政区域内农村道路上车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，都应当遵守本条例。
遵守执行核对
-/
def check_909a72c6ec99_2 : Rule := ⟨"本市行政区域内农村道路上车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，都", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_909a72c6ec99_2 (e : Evidence) :
    review check_909a72c6ec99_2 e = .unmet ↔ gap check_909a72c6ec99_2 e :=
  gap_iff check_909a72c6ec99_2 e
example : tests check_909a72c6ec99_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《白城市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175def2ee5505
原文节选
第三条（节选）　城市绿化应当遵循政府主导、社会参与、科学规划、生态优先、因地制宜和建管并重的原则。
原则适用核对
-/
def check_4759872cec30_3 : Rule := ⟨"城市绿化", none, .principle, "政府主导、社会参与、科学规划、生态优先、因地制宜和建管并重的原则",
    "政府主导、社会参与、科学规划、生态优先、因地制宜和建管并重的原则", [], none⟩
theorem rule_4759872cec30_3 (e : Evidence) :
    review check_4759872cec30_3 e = .unmet ↔ gap check_4759872cec30_3 e :=
  gap_iff check_4759872cec30_3 e
example : tests check_4759872cec30_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《白城市大安嫩江湾旅游区管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966a887c4a1c1b
原文节选
第二条（节选）　旅游区的规划、建设、保护、利用和管理，应当遵守本条例。
遵守执行核对
-/
def check_84e558ed9ea2_2 : Rule := ⟨"旅游区的规划、建设、保护、利用和管理，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_84e558ed9ea2_2 (e : Evidence) :
    review check_84e558ed9ea2_2 e = .unmet ↔ gap check_84e558ed9ea2_2 e :=
  gap_iff check_84e558ed9ea2_2 e
example : tests check_84e558ed9ea2_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第四条（节选）　居家养老服务应当遵循政府主导、家庭尽责、社会参与、市场运作、保障基本、适度普惠的原则。
原则适用核对
-/
def check_9cdedb8abc3d_4 : Rule := ⟨"居家养老服务", none, .principle, "政府主导、家庭尽责、社会参与、市场运作、保障基本、适度普惠的原则",
    "政府主导、家庭尽责、社会参与、市场运作、保障基本、适度普惠的原则", [], none⟩
theorem rule_9cdedb8abc3d_4 (e : Evidence) :
    review check_9cdedb8abc3d_4 e = .unmet ↔ gap check_9cdedb8abc3d_4 e :=
  gap_iff check_9cdedb8abc3d_4 e
example : tests check_9cdedb8abc3d_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
