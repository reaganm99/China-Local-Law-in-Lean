import LocalLaw.AdvanceNotices

/- 核对相对于会议举行、期限届满等明确事件的提前量。不把月、工作日与自然日相互折算。
主体、事项、例外、原文指定的事件、实际行为和两者之间的时距均须结合全文与适用日历另核。
原文明示“除特殊情况外”时，单独核实特殊情况。恰在界点但未确认是否计入时保留待核。
仅核对节选的提前办理要求，不据此判断其余程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AdvanceNotices

/- 《安徽省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b188bf29607e
原文节选
第十条（节选）　常务委员会决定提请省人民代表大会审议的法规案，应当在会议举行的一个月前将法规草案发给代表，
月数提前量核对
-/
def check_f6f074ff7291_10 : Rule := ⟨"常务委员会决定提请省人民代表大会审议的法规案，", "会议举行的", "将法规草案发给代表", .months, 1, false⟩
theorem rule_f6f074ff7291_10 (e : Evidence) :
    review check_f6f074ff7291_10 e = .met ↔ fulfilled check_f6f074ff7291_10 e :=
  met_iff check_f6f074ff7291_10 e
example : tests check_f6f074ff7291_10 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第十九条（节选）　拟提请常务委员会会议审议的人事任免案，应当在常务委员会会议举行十五日前报送常务委员会人事任免工作机构。
日数提前量核对
-/
def check_2ae63ddb6c9a_19 : Rule := ⟨"拟提请常务委员会会议审议的人事任免案，", "常务委员会会议举行", "报送常务委员会人事任免工作机构", .days, 15, false⟩
theorem rule_2ae63ddb6c9a_19 (e : Evidence) :
    review check_2ae63ddb6c9a_19 e = .met ↔ fulfilled check_2ae63ddb6c9a_19 e :=
  met_iff check_2ae63ddb6c9a_19 e
example : tests check_2ae63ddb6c9a_19 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《安徽省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221ae363fa
原文节选
第二十四条（节选）　人民法院通知司法鉴定人出庭作证的，应当在开庭三日前将通知书送达司法鉴定人，为司法鉴定人出庭设置司法鉴定人席，保障司法鉴定人出庭作证时的执业权利和人身安全。
日数提前量核对
-/
def check_f750bbe7913a_24 : Rule := ⟨"人民法院通知司法鉴定人出庭作证的，", "开庭", "将通知书送达司法鉴定人，为司法鉴定人出庭设置司法鉴定人席，保障司法鉴定人出庭作证时的执业权利和人身安全", .days, 3, false⟩
theorem rule_f750bbe7913a_24 (e : Evidence) :
    review check_f750bbe7913a_24 e = .met ↔ fulfilled check_f750bbe7913a_24 e :=
  met_iff check_f750bbe7913a_24 e
example : tests check_f750bbe7913a_24 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第二十三条（节选）　有效期届满，需要继续从事燃气经营活动的，持证企业应当在许可证有效期届满三十日前向燃气管理部门提出申请。
日数提前量核对
-/
def check_5a97323663a8_23 : Rule := ⟨"有效期届满，需要继续从事燃气经营活动的，持证企业", "许可证有效期届满", "向燃气管理部门提出申请", .days, 30, false⟩
theorem rule_5a97323663a8_23 (e : Evidence) :
    review check_5a97323663a8_23 e = .met ↔ fulfilled check_5a97323663a8_23 e :=
  met_iff check_5a97323663a8_23 e
example : tests check_5a97323663a8_23 =
    [.short, .short, .pending, .met, .met, .met, .met, .missing,
     .short, .pending, .otherUnit, .outside, .pending] := by rfl

end LocalLaw.Supplement
