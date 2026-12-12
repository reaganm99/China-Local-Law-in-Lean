import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《临沧市南汀河保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175733573ad446e
原文节选
第三条（节选）　南汀河保护管理应当遵循绿色发展、统一规划、综合管理、政府主导、社会参与、保护优先、合理利用的原则。
原则适用核对
-/
def check_48c4a5102875_3 : Rule := ⟨"南汀河保护管理", none, .principle, "绿色发展、统一规划、综合管理、政府主导、社会参与、保护优先、合理利用的原则",
    "绿色发展、统一规划、综合管理、政府主导、社会参与、保护优先、合理利用的原则", [], none⟩
theorem rule_48c4a5102875_3 (e : Evidence) :
    review check_48c4a5102875_3 e = .unmet ↔ gap check_48c4a5102875_3 e :=
  gap_iff check_48c4a5102875_3 e
example : tests check_48c4a5102875_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《临沧市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2e6591221
原文节选
第三条（节选）　在本市行政区域内从事古茶树保护、管理和利用活动的公民、法人和其他组织，应当遵守本条例。
遵守执行核对
-/
def check_b9e8f28ef4ae_3 : Rule := ⟨"在本市行政区域内从事古茶树保护、管理和利用活动的公民、法人和其他组织，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_b9e8f28ef4ae_3 (e : Evidence) :
    review check_b9e8f28ef4ae_3 e = .unmet ↔ gap check_b9e8f28ef4ae_3 e :=
  gap_iff check_b9e8f28ef4ae_3 e
example : tests check_b9e8f28ef4ae_3 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

/- 《临沧市鲁史古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857a806bb665c1
原文节选
第四条（节选）　鲁史古镇保护应当遵循科学规划、严格保护、合理利用、公众参与的原则。
原则适用核对
-/
def check_eee20221e20c_4 : Rule := ⟨"鲁史古镇保护", none, .principle, "科学规划、严格保护、合理利用、公众参与的原则",
    "科学规划、严格保护、合理利用、公众参与的原则", [], none⟩
theorem rule_eee20221e20c_4 (e : Evidence) :
    review check_eee20221e20c_4 e = .unmet ↔ gap check_eee20221e20c_4 e :=
  gap_iff check_eee20221e20c_4 e
example : tests check_eee20221e20c_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
