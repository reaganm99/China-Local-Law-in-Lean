import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《聊城市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601732d66580c097e
原文节选
第三条（节选）　养犬管理应当遵循养犬人自律、政府监管、基层组织参与、社会监督相结合的原则。
原则适用核对
-/
def check_9ff6b7dfdd39_3 : Rule := ⟨"养犬管理", none, .principle, "养犬人自律、政府监管、基层组织参与、社会监督相结合的原则",
    "养犬人自律、政府监管、基层组织参与、社会监督相结合的原则", [], none⟩
theorem rule_9ff6b7dfdd39_3 (e : Evidence) :
    review check_9ff6b7dfdd39_3 e = .unmet ↔ gap check_9ff6b7dfdd39_3 e :=
  gap_iff check_9ff6b7dfdd39_3 e
example : tests check_9ff6b7dfdd39_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《聊城市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a450bdd2611
原文节选
第二条（节选）　本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_c558358b5288_2 : Rule := ⟨"本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_c558358b5288_2 (e : Evidence) :
    review check_c558358b5288_2 e = .unmet ↔ gap check_c558358b5288_2 e :=
  gap_iff check_c558358b5288_2 e
example : tests check_c558358b5288_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
