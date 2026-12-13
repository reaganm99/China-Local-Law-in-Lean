import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第八条（节选）　自治区人民代表大会常务委员会在自治区人民代表大会会议举行前，进行下列准备工作：（一）提出会议议程草案；（二）提出主席团和秘书长名单草案以及大会需要设立的委员会人员名单草案；（三）决定列席会议人员名单；（四）会议的其他准备事项。
按项核对列明工作
-/
def check_b0c84ee8f95e_8 : Rule :=
  ⟨"自治区人民代表大会常务委员会在自治区人民代表大会会议举行前，进行下列准备工作：", .task, ["提出会议议程草案", "提出主席团和秘书长名单草案以及大会需要设立的委员会人员名单草案", "决定列席会议人员名单", "会议的其他准备事项"]⟩
theorem rule_b0c84ee8f95e_8 (i : Nat) (e : Evidence) :
    review check_b0c84ee8f95e_8 i e = positive check_b0c84ee8f95e_8.mode ↔
    e.scope check_b0c84ee8f95e_8.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b0c84ee8f95e_8 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b0c84ee8f95e_8 i e
example : tests check_b0c84ee8f95e_8 =
    [.badIndex, .badIndex, .taskMatch, .taskMatch, .notMatched, .notMatched, .taskMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第十六条（节选）　主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任大会每次全体会议的执行主席，并决定下列事项：（一）大会副秘书长的人选；（二）会议日程；（三）会议期间代表提出议案的截止时间；（四）其他需要由主席团第一次会议决定的事项。
按项核对审议与决定事项
-/
def check_b0c84ee8f95e_16 : Rule :=
  ⟨"主席团第一次会议推选主席团常务主席若干人，推选主席团成员若干人分别担任大会每次全体会议的执行主席，并决定下列事项：", .agenda, ["大会副秘书长的人选", "会议日程", "会议期间代表提出议案的截止时间", "其他需要由主席团第一次会议决定的事项"]⟩
theorem rule_b0c84ee8f95e_16 (i : Nat) (e : Evidence) :
    review check_b0c84ee8f95e_16 i e = positive check_b0c84ee8f95e_16.mode ↔
    e.scope check_b0c84ee8f95e_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b0c84ee8f95e_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b0c84ee8f95e_16 i e
example : tests check_b0c84ee8f95e_16 =
    [.badIndex, .badIndex, .agendaMatter, .agendaMatter, .notMatched, .notMatched, .agendaMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第十二条（节选）　自治区人民代表大会及其常务委员会可以就下列事项制定地方性法规：（一）为执行法律、行政法规的规定，需要根据本自治区的实际情况作具体规定的事项；（二）属于地方性事务需要制定地方性法规的事项；（三）全国人民代表大会及其常务委员会授权自治区人民代表大会及其常务委员会作出规定的事项。
按项核对地方立法事项
-/
def check_0c4bde179be1_12 : Rule :=
  ⟨"自治区人民代表大会及其常务委员会可以就下列事项制定地方性法规：", .legislation, ["为执行法律、行政法规的规定，需要根据本自治区的实际情况作具体规定的事项", "属于地方性事务需要制定地方性法规的事项", "全国人民代表大会及其常务委员会授权自治区人民代表大会及其常务委员会作出规定的事项"]⟩
theorem rule_0c4bde179be1_12 (i : Nat) (e : Evidence) :
    review check_0c4bde179be1_12 i e = positive check_0c4bde179be1_12.mode ↔
    e.scope check_0c4bde179be1_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0c4bde179be1_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0c4bde179be1_12 i e
example : tests check_0c4bde179be1_12 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《广西壮族自治区食品安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96904f8e501690df7db4d02ff
原文节选
第十八条（节选）　禁止生产经营下列食品、食品添加剂、食品相关产品：（一）以餐厨废弃油脂等餐厨废弃物加工制作的食品；（二）无产品名称，无生产者名称或者地址的食品、食品添加剂；（三）伪造产地，伪造或者冒用他人名称、地址、生产许可证编号的食品、食品添加剂；（四）以假充真、以次充好的食品、食品添加剂；（五）法律、行政法规禁止生产经营的食品、食品添加剂和食品相关产品。
按项核对明列禁止
-/
def check_17b6ffb4d880_18 : Rule :=
  ⟨"禁止生产经营下列食品、食品添加剂、食品相关产品：", .ban, ["以餐厨废弃油脂等餐厨废弃物加工制作的食品", "无产品名称，无生产者名称或者地址的食品、食品添加剂", "伪造产地，伪造或者冒用他人名称、地址、生产许可证编号的食品、食品添加剂", "以假充真、以次充好的食品、食品添加剂", "法律、行政法规禁止生产经营的食品、食品添加剂和食品相关产品"]⟩
theorem rule_17b6ffb4d880_18 (i : Nat) (e : Evidence) :
    review check_17b6ffb4d880_18 i e = positive check_17b6ffb4d880_18.mode ↔
    e.scope check_17b6ffb4d880_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_17b6ffb4d880_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_17b6ffb4d880_18 i e
example : tests check_17b6ffb4d880_18 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
