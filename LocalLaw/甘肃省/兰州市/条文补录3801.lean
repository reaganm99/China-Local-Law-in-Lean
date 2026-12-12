import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《兰州市南北两山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0a1801e061d
原文节选
第四条（节选）　南北两山绿化应当遵循政府主导、市场参与、分步推进、建管并重的原则。
原则适用核对
-/
def check_c7b9dc5af577_4 : Rule := ⟨"南北两山绿化", none, .principle, "政府主导、市场参与、分步推进、建管并重的原则",
    "政府主导、市场参与、分步推进、建管并重的原则", [], none⟩
theorem rule_c7b9dc5af577_4 (e : Evidence) :
    review check_c7b9dc5af577_4 e = .unmet ↔ gap check_c7b9dc5af577_4 e :=
  gap_iff check_c7b9dc5af577_4 e
example : tests check_c7b9dc5af577_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《兰州市城市节约用水管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1135451b19a0
原文节选
第二条（节选）　在本市行政区域内经营、使用城市公共供水和自建设施供水的单位和个人，应当遵守本办法。
遵守执行核对
-/
def check_56c3efcd5cb8_2 : Rule := ⟨"在本市行政区域内经营、使用城市公共供水和自建设施供水的单位和个人，", some "本市行政区域内", .observe, "本办法",
    "本办法", [], none⟩
theorem rule_56c3efcd5cb8_2 (e : Evidence) :
    review check_56c3efcd5cb8_2 e = .unmet ↔ gap check_56c3efcd5cb8_2 e :=
  gap_iff check_56c3efcd5cb8_2 e
example : tests check_56c3efcd5cb8_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《兰州市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d113af81b19f8
原文节选
第三条（节选）　本市航道管理工作应当遵循统筹规划、建管并重、保障畅通的原则。
原则适用核对
-/
def check_4f5ac9f18c67_3 : Rule := ⟨"本市航道管理工作", none, .principle, "统筹规划、建管并重、保障畅通的原则",
    "统筹规划、建管并重、保障畅通的原则", [], none⟩
theorem rule_4f5ac9f18c67_3 (e : Evidence) :
    review check_4f5ac9f18c67_3 e = .unmet ↔ gap check_4f5ac9f18c67_3 e :=
  gap_iff check_4f5ac9f18c67_3 e
example : tests check_4f5ac9f18c67_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《兰州市道路交通安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190baa6da875710
原文节选
第二条（节选）　本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本规定。
遵守执行核对
-/
def check_8e6dd975685d_2 : Rule := ⟨"本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本市行政区域内", .observe, "本规定",
    "本规定", [], none⟩
theorem rule_8e6dd975685d_2 (e : Evidence) :
    review check_8e6dd975685d_2 e = .unmet ↔ gap check_8e6dd975685d_2 e :=
  gap_iff check_8e6dd975685d_2 e
example : tests check_8e6dd975685d_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第三条（节选）　开发区内从事投资、生产、经营、管理、服务等活动的公民、法人和其他组织，应当遵守本条例。
遵守执行核对
-/
def check_b0d80e4bd7f5_3 : Rule := ⟨"开发区内从事投资、生产、经营、管理、服务等活动的公民、法人和其他组织，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b0d80e4bd7f5_3 (e : Evidence) :
    review check_b0d80e4bd7f5_3 e = .unmet ↔ gap check_b0d80e4bd7f5_3 e :=
  gap_iff check_b0d80e4bd7f5_3 e
example : tests check_b0d80e4bd7f5_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《连城国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec094fc4f0324
原文节选
第三条（节选）　在保护区内从事相关活动的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_0f0b676b9184_3 : Rule := ⟨"在保护区内从事相关活动的单位和个人，", none, .observe, "本条例",
    "本条例", [], none⟩
theorem rule_0f0b676b9184_3 (e : Evidence) :
    review check_0f0b676b9184_3 e = .unmet ↔ gap check_0f0b676b9184_3 e :=
  gap_iff check_0f0b676b9184_3 e
example : tests check_0f0b676b9184_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
