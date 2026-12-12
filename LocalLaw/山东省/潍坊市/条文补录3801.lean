import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第四条（节选）　居家和社区养老服务应当坚持政府主导、家庭尽责、社会参与、市场运作、保障基本、适度普惠的原则。
原则适用核对
-/
def check_00a3dc253861_4 : Rule := ⟨"居家和社区养老服务", none, .principle, "政府主导、家庭尽责、社会参与、市场运作、保障基本、适度普惠的原则",
    "政府主导、家庭尽责、社会参与、市场运作、保障基本、适度普惠的原则", [], none⟩
theorem rule_00a3dc253861_4 (e : Evidence) :
    review check_00a3dc253861_4 e = .unmet ↔ gap check_00a3dc253861_4 e :=
  gap_iff check_00a3dc253861_4 e
example : tests check_00a3dc253861_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第十三条（节选）　新建城镇居住区应当按照每一百户不低于二十平方米的标准配建社区养老服务设施。
依规办理核对
-/
def check_00a3dc253861_13 : Rule := ⟨"新建城镇居住区", none, .applyRule, "每一百户不低于二十平方米的标准",
    "每一百户不低于二十平方米的标准", [], some "配建社区养老服务设施"⟩
theorem rule_00a3dc253861_13 (e : Evidence) :
    review check_00a3dc253861_13 e = .unmet ↔ gap check_00a3dc253861_13 e :=
  gap_iff check_00a3dc253861_13 e
example : tests check_00a3dc253861_13 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《潍坊市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023e076a87cf1
原文节选
第三条（节选）　文明行为促进工作应当坚持法治与德治相结合、倡导与治理相结合、自律与他律相结合、政府主导与社会共治相结合、奖励与惩戒相结合的原则。
原则适用核对
-/
def check_13f2540452ed_3 : Rule := ⟨"文明行为促进工作", none, .principle, "法治与德治相结合、倡导与治理相结合、自律与他律相结合、政府主导与社会共治相结合、奖励与惩戒相结合的原则",
    "法治与德治相结合、倡导与治理相结合、自律与他律相结合、政府主导与社会共治相结合、奖励与惩戒相结合的原则", [], none⟩
theorem rule_13f2540452ed_3 (e : Evidence) :
    review check_13f2540452ed_3 e = .unmet ↔ gap check_13f2540452ed_3 e :=
  gap_iff check_13f2540452ed_3 e
example : tests check_13f2540452ed_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《潍坊市海岸带保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a023deea9b7cee
原文节选
第二十六条（节选）　天然卤水开采应当符合《中华人民共和国矿产资源法》等法律、法规规定的条件。
符合要求核对
-/
def check_52b38420a9d9_26 : Rule := ⟨"天然卤水开采", none, .matchRule, "《中华人民共和国矿产资源法》等法律、法规规定的条件",
    "《中华人民共和国矿产资源法》等法律、法规规定的条件", [], none⟩
theorem rule_52b38420a9d9_26 (e : Evidence) :
    review check_52b38420a9d9_26 e = .unmet ↔ gap check_52b38420a9d9_26 e :=
  gap_iff check_52b38420a9d9_26 e
example : tests check_52b38420a9d9_26 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第三条（节选）　电梯安全工作应当坚持安全第一、预防为主、权责明确、综合治理的原则。
原则适用核对
-/
def check_fc4a37c559f5_3 : Rule := ⟨"电梯安全工作", none, .principle, "安全第一、预防为主、权责明确、综合治理的原则",
    "安全第一、预防为主、权责明确、综合治理的原则", [], none⟩
theorem rule_fc4a37c559f5_3 (e : Evidence) :
    review check_fc4a37c559f5_3 e = .unmet ↔ gap check_fc4a37c559f5_3 e :=
  gap_iff check_fc4a37c559f5_3 e
example : tests check_fc4a37c559f5_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第二条（节选）　本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，应当遵守本条例。
遵守执行核对
-/
def check_3b38080ff161_2 : Rule := ⟨"本市行政区域内的车辆驾驶人、行人、乘车人以及与道路交通活动有关的单位和个人，", some "本市行政区域内", .observe, "本条例",
    "本条例", [], none⟩
theorem rule_3b38080ff161_2 (e : Evidence) :
    review check_3b38080ff161_2 e = .unmet ↔ gap check_3b38080ff161_2 e :=
  gap_iff check_3b38080ff161_2 e
example : tests check_3b38080ff161_2 =
    [.met, .pending, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .outside] := by rfl

end LocalLaw.Supplement
