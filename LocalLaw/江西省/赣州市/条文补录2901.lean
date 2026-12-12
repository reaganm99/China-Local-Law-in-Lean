import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第二十七条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_f0f6c9e5c15a_27 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_f0f6c9e5c15a_27 (e : Evidence) (c : Claim) :
    review check_f0f6c9e5c15a_27 e c = .matched ↔ matchesRule check_f0f6c9e5c15a_27 e c :=
  matches_iff check_f0f6c9e5c15a_27 e c
example : tests check_f0f6c9e5c15a_27 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《赣州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198411ad901985a9db10d010e
原文节选
第三十七条（节选）　市人民代表大会每年举行会议的时候，市人民政府应当向会议提出关于上一年度全市国民经济和社会发展计划执行情况与本年度全市国民经济和社会发展计划草案的报告、全市国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_f0f6c9e5c15a_37 : Rule := ⟨"市人民代表大会每年举行会议的时候，市人民政府", .obligation, none, "会议", "提出", "关于上一年度全市国民经济和社会发展计划执行情况与本年度全市国民经济和社会发展计划草案的报告、全市国民经济和社会发展计划草案"⟩
theorem rule_f0f6c9e5c15a_37 (e : Evidence) (c : Claim) :
    review check_f0f6c9e5c15a_37 e c = .matched ↔ matchesRule check_f0f6c9e5c15a_37 e c :=
  matches_iff check_f0f6c9e5c15a_37 e c
example : tests check_f0f6c9e5c15a_37 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第十八条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_b2672f70f034_18 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_b2672f70f034_18 (e : Evidence) (c : Claim) :
    review check_b2672f70f034_18 e c = .matched ↔ matchesRule check_b2672f70f034_18 e c :=
  matches_iff check_b2672f70f034_18 e c
example : tests check_b2672f70f034_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《赣州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825c3466830
原文节选
第三十条（节选）　市人民代表大会常务委员会主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_b2672f70f034_30 : Rule := ⟨"市人民代表大会常务委员会主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_b2672f70f034_30 (e : Evidence) (c : Claim) :
    review check_b2672f70f034_30 e c = .matched ↔ matchesRule check_b2672f70f034_30 e c :=
  matches_iff check_b2672f70f034_30 e c
example : tests check_b2672f70f034_30 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
