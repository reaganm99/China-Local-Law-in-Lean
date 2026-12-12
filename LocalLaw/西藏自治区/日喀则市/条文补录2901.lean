import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第二十六条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明，
义务接收对象核对
-/
def check_64f67de40245_26 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_64f67de40245_26 (e : Evidence) (c : Claim) :
    review check_64f67de40245_26 e c = .matched ↔ matchesRule check_64f67de40245_26 e c :=
  matches_iff check_64f67de40245_26 e c
example : tests check_64f67de40245_26 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第三十八条（节选）　市人民代表大会每年举行会议的时候，市人民政府应当向会议提出关于本年度国民经济和社会发展计划执行情况与下一年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_64f67de40245_38 : Rule := ⟨"市人民代表大会每年举行会议的时候，市人民政府", .obligation, none, "会议", "提出", "关于本年度国民经济和社会发展计划执行情况与下一年度国民经济和社会发展计划草案的报告、国民经济和社会发展计划草案"⟩
theorem rule_64f67de40245_38 (e : Evidence) (c : Claim) :
    review check_64f67de40245_38 e c = .matched ↔ matchesRule check_64f67de40245_38 e c :=
  matches_iff check_64f67de40245_38 e c
example : tests check_64f67de40245_38 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《日喀则市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ecbba8bc93053
原文节选
第四十五条（节选）　在大会闭会期间，可以向市人民代表大会常务委员会提出辞职，
可选程序对象核对
-/
def check_64f67de40245_45 : Rule := ⟨"在大会闭会期间，", .permission, none, "市人民代表大会常务委员会", "提出", "辞职"⟩
theorem rule_64f67de40245_45 (e : Evidence) (c : Claim) :
    review check_64f67de40245_45 e c = .matched ↔ matchesRule check_64f67de40245_45 e c :=
  matches_iff check_64f67de40245_45 e c
example : tests check_64f67de40245_45 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
