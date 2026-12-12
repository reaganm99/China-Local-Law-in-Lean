import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第九条（节选）　公民应当自觉践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德。公民应当遵守各类文明行为规范，自觉抵制不文明行为，维护公序良俗。
两项义务分句核对
-/
def check_f5323bec3bc2_9 : Rule :=
  ⟨⟨"公民", .must, "自觉践行以文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法为主要内容的社会公德，以爱岗敬业、诚实守信、办事公道、热情服务、奉献社会为主要内容的职业道德，以尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助为主要内容的家庭美德，以爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律为主要内容的个人品德"⟩, ⟨"公民", .must, "遵守各类文明行为规范，自觉抵制不文明行为，维护公序良俗"⟩⟩
theorem rule_f5323bec3bc2_9 (e : Evidence) :
    review check_f5323bec3bc2_9 e = (.satisfied, .satisfied) ↔
      (e.applies true check_f5323bec3bc2_9.first = .yes ∧ e.happened true check_f5323bec3bc2_9.first = desired .must) ∧
      (e.applies false check_f5323bec3bc2_9.second = .yes ∧ e.happened false check_f5323bec3bc2_9.second = desired .must) :=
  both_iff check_f5323bec3bc2_9 e
example : tests check_f5323bec3bc2_9 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
