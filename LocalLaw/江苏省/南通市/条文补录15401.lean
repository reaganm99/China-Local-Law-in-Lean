import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第五条（节选）　下列事项不应当作为代表议案提出：（一）中央和省级国家机关职权范围内的事项；（二）本市行政机关、监察机关、审判机关、检察机关职权范围内的事项；（三）县（市、区）人民代表大会及其常务委员会、镇人民代表大会职权范围内的事项；（四）政党、社会团体、企业事业组织和个人的事务；（五）其他不属于市人民代表大会职权范围内的事项。
连续编号分项核对·列举事项的分项归属
-/
def check_c2046ba81427_5 : Rule :=
  ⟨"下列事项不应当作为代表议案提出：", .candidate, ["中央和省级国家机关职权范围内的事项", "本市行政机关、监察机关、审判机关、检察机关职权范围内的事项", "县（市、区）人民代表大会及其常务委员会、镇人民代表大会职权范围内的事项", "政党、社会团体、企业事业组织和个人的事务", "其他不属于市人民代表大会职权范围内的事项"]⟩
theorem rule_c2046ba81427_5 (e : Evidence) :
    confirmed check_c2046ba81427_5 e = true ↔ e.sameCase = true ∧ e.common check_c2046ba81427_5.head = .yes ∧
      (∃ s ∈ check_c2046ba81427_5.items, matched check_c2046ba81427_5 e s = true) ∧
      (requiresAll check_c2046ba81427_5.mode = true → ∀ s ∈ check_c2046ba81427_5.items, accounted check_c2046ba81427_5 e s = true) :=
  confirmed_iff check_c2046ba81427_5 e
set_option maxRecDepth 4096 in
example : tests check_c2046ba81427_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南通市人民代表大会代表议案处理办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db86f2c174964
原文节选
第十二条（节选）　议案审查委员会根据议案内容向大会主席团提出下列处理意见：（一）代表议案符合议案基本要求，且条件成熟的，建议列入本次大会会议议程；（二）代表议案符合议案基本要求，但其必要性、可行性需要进一步研究的，建议交由市人民代表大会常务委员会或者专门委员会在大会闭会后审议；（三）代表议案不符合议案基本要求的，建议不作为代表议案处理。
连续编号分项核对·列举事项的分项归属
-/
def check_c2046ba81427_12 : Rule :=
  ⟨"议案审查委员会根据议案内容向大会主席团提出下列处理意见：", .candidate, ["代表议案符合议案基本要求，且条件成熟的，建议列入本次大会会议议程", "代表议案符合议案基本要求，但其必要性、可行性需要进一步研究的，建议交由市人民代表大会常务委员会或者专门委员会在大会闭会后审议", "代表议案不符合议案基本要求的，建议不作为代表议案处理"]⟩
theorem rule_c2046ba81427_12 (e : Evidence) :
    confirmed check_c2046ba81427_12 e = true ↔ e.sameCase = true ∧ e.common check_c2046ba81427_12.head = .yes ∧
      (∃ s ∈ check_c2046ba81427_12.items, matched check_c2046ba81427_12 e s = true) ∧
      (requiresAll check_c2046ba81427_12.mode = true → ∀ s ∈ check_c2046ba81427_12.items, accounted check_c2046ba81427_12 e s = true) :=
  confirmed_iff check_c2046ba81427_12 e
set_option maxRecDepth 4096 in
example : tests check_c2046ba81427_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南通市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f00496b4b1789
原文节选
第十条（节选）　推动公民积极践行下列社会公德、职业道德、家庭美德和个人品德：（一）文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法；（二）爱岗敬业、诚实守信、办事公道、热情服务、奉献社会；（三）尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助；（四）爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律。
连续编号分项核对·列举事项的分项归属
-/
def check_1aff33edb91e_10 : Rule :=
  ⟨"推动公民积极践行下列社会公德、职业道德、家庭美德和个人品德：", .candidate, ["文明礼貌、助人为乐、爱护公物、保护环境、遵纪守法", "爱岗敬业、诚实守信、办事公道、热情服务、奉献社会", "尊老爱幼、男女平等、夫妻和睦、勤俭持家、邻里互助", "爱国奉献、明礼遵规、勤劳善良、宽厚正直、自强自律"]⟩
theorem rule_1aff33edb91e_10 (e : Evidence) :
    confirmed check_1aff33edb91e_10 e = true ↔ e.sameCase = true ∧ e.common check_1aff33edb91e_10.head = .yes ∧
      (∃ s ∈ check_1aff33edb91e_10.items, matched check_1aff33edb91e_10 e s = true) ∧
      (requiresAll check_1aff33edb91e_10.mode = true → ∀ s ∈ check_1aff33edb91e_10.items, accounted check_1aff33edb91e_10 e s = true) :=
  confirmed_iff check_1aff33edb91e_10 e
set_option maxRecDepth 4096 in
example : tests check_1aff33edb91e_10 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《南通市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7346b0ef08ae
原文节选
第六条（节选）　公安机关应当依法履行下列消防工作职责：（一）查处职责范围内涉及消防安全的违法犯罪行为；（二）协助维护火灾和消防救援现场秩序，保护火灾现场，参与火灾事故调查处理；（三）法律、法规、规章规定的其他消防工作职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_499aab650e6e_6 : Rule :=
  ⟨"公安机关应当依法履行下列消防工作职责：", .role, ["查处职责范围内涉及消防安全的违法犯罪行为", "协助维护火灾和消防救援现场秩序，保护火灾现场，参与火灾事故调查处理", "法律、法规、规章规定的其他消防工作职责"]⟩
theorem rule_499aab650e6e_6 (e : Evidence) :
    confirmed check_499aab650e6e_6 e = true ↔ e.sameCase = true ∧ e.common check_499aab650e6e_6.head = .yes ∧
      (∃ s ∈ check_499aab650e6e_6.items, matched check_499aab650e6e_6 e s = true) ∧
      (requiresAll check_499aab650e6e_6.mode = true → ∀ s ∈ check_499aab650e6e_6.items, accounted check_499aab650e6e_6 e s = true) :=
  confirmed_iff check_499aab650e6e_6 e
set_option maxRecDepth 4096 in
example : tests check_499aab650e6e_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

end LocalLaw.Supplement
