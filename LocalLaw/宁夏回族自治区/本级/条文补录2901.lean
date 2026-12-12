import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第二十六条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_86c365e18969_26 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_86c365e18969_26 (e : Evidence) (c : Claim) :
    review check_86c365e18969_26 e c = .matched ↔ matchesRule check_86c365e18969_26 e c :=
  matches_iff check_86c365e18969_26 e c
example : tests check_86c365e18969_26 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第三十二条（节选）　自治区人民代表大会每年举行会议时，自治区人民代表大会常务委员会、自治区人民政府、自治区高级人民法院、自治区人民检察院应当分别向会议提出工作报告，
义务接收对象核对
-/
def check_86c365e18969_32 : Rule := ⟨"自治区人民代表大会每年举行会议时，自治区人民代表大会常务委员会、自治区人民政府、自治区高级人民法院、自治区人民检察院", .obligation, some "分别", "会议", "提出", "工作报告"⟩
theorem rule_86c365e18969_32 (e : Evidence) (c : Claim) :
    review check_86c365e18969_32 e c = .matched ↔ matchesRule check_86c365e18969_32 e c :=
  matches_iff check_86c365e18969_32 e c
example : tests check_86c365e18969_32 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第三十四条（节选）　自治区人民代表大会每年举行会议时，自治区人民政府应当向会议提出关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、本年度国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_86c365e18969_34 : Rule := ⟨"自治区人民代表大会每年举行会议时，自治区人民政府", .obligation, none, "会议", "提出", "关于上一年度国民经济和社会发展计划执行情况与本年度国民经济和社会发展计划草案的报告、本年度国民经济和社会发展计划草案"⟩
theorem rule_86c365e18969_34 (e : Evidence) (c : Claim) :
    review check_86c365e18969_34 e c = .matched ↔ matchesRule check_86c365e18969_34 e c :=
  matches_iff check_86c365e18969_34 e c
example : tests check_86c365e18969_34 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第四十九条（节选）　大会闭会期间，可以向自治区人民代表大会常务委员会提出辞职，
可选程序对象核对
-/
def check_86c365e18969_49 : Rule := ⟨"大会闭会期间，", .permission, none, "自治区人民代表大会常务委员会", "提出", "辞职"⟩
theorem rule_86c365e18969_49 (e : Evidence) (c : Claim) :
    review check_86c365e18969_49 e c = .matched ↔ matchesRule check_86c365e18969_49 e c :=
  matches_iff check_86c365e18969_49 e c
example : tests check_86c365e18969_49 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
