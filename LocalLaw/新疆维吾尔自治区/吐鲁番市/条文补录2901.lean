import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《吐鲁番市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189b5c5ae0189bacd0867119d
原文节选
第三十六条（节选）　市人民代表大会举行会议时，市人民政府应当向会议提出关于上一年度市国民经济和社会发展计划执行情况与本年度市国民经济和社会发展计划草案的报告、市国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_e0cec71978f7_36 : Rule := ⟨"市人民代表大会举行会议时，市人民政府", .obligation, none, "会议", "提出", "关于上一年度市国民经济和社会发展计划执行情况与本年度市国民经济和社会发展计划草案的报告、市国民经济和社会发展计划草案"⟩
theorem rule_e0cec71978f7_36 (e : Evidence) (c : Claim) :
    review check_e0cec71978f7_36 e c = .matched ↔ matchesRule check_e0cec71978f7_36 e c :=
  matches_iff check_e0cec71978f7_36 e c
example : tests check_e0cec71978f7_36 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第十八条（节选）　市人民代表大会主席团可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_6a70113aa015_18 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_6a70113aa015_18 (e : Evidence) (c : Claim) :
    review check_6a70113aa015_18 e c = .matched ↔ matchesRule check_6a70113aa015_18 e c :=
  matches_iff check_6a70113aa015_18 e c
example : tests check_6a70113aa015_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第二十九条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_6a70113aa015_29 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_6a70113aa015_29 (e : Evidence) (c : Claim) :
    review check_6a70113aa015_29 e c = .matched ↔ matchesRule check_6a70113aa015_29 e c :=
  matches_iff check_6a70113aa015_29 e c
example : tests check_6a70113aa015_29 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《吐鲁番市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192aebce7660c8a
原文节选
第五十条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会专门委员会以及区县人民代表大会常务委员会，可以书面向常务委员会提出地方性法规解释要求。
可选程序对象核对
-/
def check_6a70113aa015_50 : Rule := ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院和市人民代表大会专门委员会以及区县人民代表大会常务委员会，", .permission, some "书面", "常务委员会", "提出", "地方性法规解释要求"⟩
theorem rule_6a70113aa015_50 (e : Evidence) (c : Claim) :
    review check_6a70113aa015_50 e c = .matched ↔ matchesRule check_6a70113aa015_50 e c :=
  matches_iff check_6a70113aa015_50 e c
example : tests check_6a70113aa015_50 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
