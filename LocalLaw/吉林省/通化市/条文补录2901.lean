import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第二十五条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_cad2e06e1f75_25 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_cad2e06e1f75_25 (e : Evidence) (c : Claim) :
    review check_cad2e06e1f75_25 e c = .matched ↔ matchesRule check_cad2e06e1f75_25 e c :=
  matches_iff check_cad2e06e1f75_25 e c
example : tests check_cad2e06e1f75_25 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《通化市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef42493592ac7
原文节选
第三十三条（节选）　市人民代表大会每年举行会议时，市人民政府应当向会议提出关于上年度全市国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_cad2e06e1f75_33 : Rule := ⟨"市人民代表大会每年举行会议时，市人民政府", .obligation, none, "会议", "提出", "关于上年度全市国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案"⟩
theorem rule_cad2e06e1f75_33 (e : Evidence) (c : Claim) :
    review check_cad2e06e1f75_33 e c = .matched ↔ matchesRule check_cad2e06e1f75_33 e c :=
  matches_iff check_cad2e06e1f75_33 e c
example : tests check_cad2e06e1f75_33 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第十九条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_1eeca84e8c15_19 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_1eeca84e8c15_19 (e : Evidence) (c : Claim) :
    review check_1eeca84e8c15_19 e c = .matched ↔ matchesRule check_1eeca84e8c15_19 e c :=
  matches_iff check_1eeca84e8c15_19 e c
example : tests check_1eeca84e8c15_19 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第三十一条（节选）　主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_1eeca84e8c15_31 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_1eeca84e8c15_31 (e : Evidence) (c : Claim) :
    review check_1eeca84e8c15_31 e c = .matched ↔ matchesRule check_1eeca84e8c15_31 e c :=
  matches_iff check_1eeca84e8c15_31 e c
example : tests check_1eeca84e8c15_31 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《通化市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a0475cbc35e46
原文节选
第六十四条（节选）　国家机关、社会团体、企业事业组织以及公民，可以向常务委员会提出法规清理的建议。
可选程序对象核对
-/
def check_1eeca84e8c15_64 : Rule := ⟨"国家机关、社会团体、企业事业组织以及公民，", .permission, none, "常务委员会", "提出", "法规清理的建议"⟩
theorem rule_1eeca84e8c15_64 (e : Evidence) (c : Claim) :
    review check_1eeca84e8c15_64 e c = .matched ↔ matchesRule check_1eeca84e8c15_64 e c :=
  matches_iff check_1eeca84e8c15_64 e c
example : tests check_1eeca84e8c15_64 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
