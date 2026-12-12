import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第二十一条（节选）　自治区人民代表大会主席团可以向自治区人民代表大会提出法规案，
可选程序对象核对
-/
def check_a43a4efdddf9_21 : Rule := ⟨"自治区人民代表大会主席团", .permission, none, "自治区人民代表大会", "提出", "法规案"⟩
theorem rule_a43a4efdddf9_21 (e : Evidence) (c : Claim) :
    review check_a43a4efdddf9_21 e c = .matched ↔ matchesRule check_a43a4efdddf9_21 e c :=
  matches_iff check_a43a4efdddf9_21 e c
example : tests check_a43a4efdddf9_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eb51618dd5f28
原文节选
第四十九条（节选）　自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院和专门委员会以及设区的市、自治州人民代表大会常务委员会、自治区人民代表大会常务委员会派出机构可以向常务委员会提出地方性法规、自治条例和单行条例解释要求。
可选程序对象核对
-/
def check_a43a4efdddf9_49 : Rule := ⟨"自治区人民政府、自治区监察委员会、自治区高级人民法院、自治区人民检察院和专门委员会以及设区的市、自治州人民代表大会常务委员会、自治区人民代表大会常务委员会派出机构", .permission, none, "常务委员会", "提出", "地方性法规、自治条例和单行条例解释要求"⟩
theorem rule_a43a4efdddf9_49 (e : Evidence) (c : Claim) :
    review check_a43a4efdddf9_49 e c = .matched ↔ matchesRule check_a43a4efdddf9_49 e c :=
  matches_iff check_a43a4efdddf9_49 e c
example : tests check_a43a4efdddf9_49 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第二十三条（节选）　主席团、自治区人民代表大会常务委员会、自治区人民代表大会专门委员会、自治区人民政府，可以向自治区人民代表大会提出属于自治区人民代表大会职权范围内的议案，
可选程序对象核对
-/
def check_f8fbae7d799a_23 : Rule := ⟨"主席团、自治区人民代表大会常务委员会、自治区人民代表大会专门委员会、自治区人民政府，", .permission, none, "自治区人民代表大会", "提出", "属于自治区人民代表大会职权范围内的议案"⟩
theorem rule_f8fbae7d799a_23 (e : Evidence) (c : Claim) :
    review check_f8fbae7d799a_23 e c = .matched ↔ matchesRule check_f8fbae7d799a_23 e c :=
  matches_iff check_f8fbae7d799a_23 e c
example : tests check_f8fbae7d799a_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《新疆维吾尔自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818727bc1701875b21f78325d1
原文节选
第三十六条（节选）　自治区人民代表大会举行会议时，自治区人民政府应当向会议提出关于上一年度自治区国民经济和社会发展计划执行情况与本年度自治区国民经济和社会发展计划草案的报告、自治区国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_f8fbae7d799a_36 : Rule := ⟨"自治区人民代表大会举行会议时，自治区人民政府", .obligation, none, "会议", "提出", "关于上一年度自治区国民经济和社会发展计划执行情况与本年度自治区国民经济和社会发展计划草案的报告、自治区国民经济和社会发展计划草案"⟩
theorem rule_f8fbae7d799a_36 (e : Evidence) (c : Claim) :
    review check_f8fbae7d799a_36 e c = .matched ↔ matchesRule check_f8fbae7d799a_36 e c :=
  matches_iff check_f8fbae7d799a_36 e c
example : tests check_f8fbae7d799a_36 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
