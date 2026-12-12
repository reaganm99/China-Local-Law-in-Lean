import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《朔州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d11d77042
原文节选
第三十条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_6dfd6f3d15ff_30 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_6dfd6f3d15ff_30 (e : Evidence) (c : Claim) :
    review check_6dfd6f3d15ff_30 e c = .matched ↔ matchesRule check_6dfd6f3d15ff_30 e c :=
  matches_iff check_6dfd6f3d15ff_30 e c
example : tests check_6dfd6f3d15ff_30 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《朔州市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625018046207c743594
原文节选
第十七条（节选）　对固体废物污染环境损害社会公共利益的行为，有关机关和组织可以依法向人民法院提起公益诉讼。
可选程序对象核对
-/
def check_ed87aab0dcb2_17 : Rule := ⟨"对固体废物污染环境损害社会公共利益的行为，有关机关和组织", .permission, some "依法", "人民法院", "提起", "公益诉讼"⟩
theorem rule_ed87aab0dcb2_17 (e : Evidence) (c : Claim) :
    review check_ed87aab0dcb2_17 e c = .matched ↔ matchesRule check_ed87aab0dcb2_17 e c :=
  matches_iff check_ed87aab0dcb2_17 e c
example : tests check_ed87aab0dcb2_17 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第二十六条（节选）　市人民代表大会主席团可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_c616770fb9e7_26 : Rule := ⟨"市人民代表大会主席团", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_c616770fb9e7_26 (e : Evidence) (c : Claim) :
    review check_c616770fb9e7_26 e c = .matched ↔ matchesRule check_c616770fb9e7_26 e c :=
  matches_iff check_c616770fb9e7_26 e c
example : tests check_c616770fb9e7_26 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第二十七条（节选）　一个代表团、市人大代表十人以上联名，可以向市人民代表大会提出法规案，
可选程序对象核对
-/
def check_c616770fb9e7_27 : Rule := ⟨"一个代表团、市人大代表十人以上联名，", .permission, none, "市人民代表大会", "提出", "法规案"⟩
theorem rule_c616770fb9e7_27 (e : Evidence) (c : Claim) :
    review check_c616770fb9e7_27 e c = .matched ↔ matchesRule check_c616770fb9e7_27 e c :=
  matches_iff check_c616770fb9e7_27 e c
example : tests check_c616770fb9e7_27 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《朔州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019305a3e2707810
原文节选
第三十四条（节选）　主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_c616770fb9e7_34 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_c616770fb9e7_34 (e : Evidence) (c : Claim) :
    review check_c616770fb9e7_34 e c = .matched ↔ matchesRule check_c616770fb9e7_34 e c :=
  matches_iff check_c616770fb9e7_34 e c
example : tests check_c616770fb9e7_34 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《朔州市长城及古堡保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f93c6b9480c55
原文节选
第二十二条（节选）　在长城及古堡保护范围和建设控制地带内进行影视、广告等拍摄活动的，活动方应当向县（市、区）人民政府文物主管部门报告并备案。
义务接收对象核对
-/
def check_daef48505913_22 : Rule := ⟨"在长城及古堡保护范围和建设控制地带内进行影视、广告等拍摄活动的，活动方", .obligation, none, "县（市、区）人民政府文物主管部门", "报告", "并备案"⟩
theorem rule_daef48505913_22 (e : Evidence) (c : Claim) :
    review check_daef48505913_22 e c = .matched ↔ matchesRule check_daef48505913_22 e c :=
  matches_iff check_daef48505913_22 e c
example : tests check_daef48505913_22 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
