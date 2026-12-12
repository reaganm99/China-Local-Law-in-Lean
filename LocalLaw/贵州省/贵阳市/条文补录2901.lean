import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《贵阳市南明河保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a8dd278ae29ee
原文节选
第三十条（节选）　对污染南明河流域生态环境等损害社会公共利益的行为，法律规定的机关和有关组织可以向人民法院提起诉讼。
可选程序对象核对
-/
def check_2ff558437581_30 : Rule := ⟨"对污染南明河流域生态环境等损害社会公共利益的行为，法律规定的机关和有关组织", .permission, none, "人民法院", "提起", "诉讼"⟩
theorem rule_2ff558437581_30 (e : Evidence) (c : Claim) :
    review check_2ff558437581_30 e c = .matched ↔ matchesRule check_2ff558437581_30 e c :=
  matches_iff check_2ff558437581_30 e c
example : tests check_2ff558437581_30 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第十五条（节选）　市人民代表大会主席团（以下简称主席团）可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_01f462d4213f_15 : Rule := ⟨"市人民代表大会主席团（以下简称主席团）", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_01f462d4213f_15 (e : Evidence) (c : Claim) :
    review check_01f462d4213f_15 e c = .matched ↔ matchesRule check_01f462d4213f_15 e c :=
  matches_iff check_01f462d4213f_15 e c
example : tests check_01f462d4213f_15 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《贵阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b36f2891279
原文节选
第二十三条（节选）　主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_01f462d4213f_23 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_01f462d4213f_23 (e : Evidence) (c : Claim) :
    review check_01f462d4213f_23 e c = .matched ↔ matchesRule check_01f462d4213f_23 e c :=
  matches_iff check_01f462d4213f_23 e c
example : tests check_01f462d4213f_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第八条（节选）　燃气工程项目立项前，建设单位应当向燃气主管部门提出申请，
义务接收对象核对
-/
def check_2daf069caf0e_8 : Rule := ⟨"燃气工程项目立项前，建设单位", .obligation, none, "燃气主管部门", "提出", "申请"⟩
theorem rule_2daf069caf0e_8 (e : Evidence) (c : Claim) :
    review check_2daf069caf0e_8 e c = .matched ↔ matchesRule check_2daf069caf0e_8 e c :=
  matches_iff check_2daf069caf0e_8 e c
example : tests check_2daf069caf0e_8 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
