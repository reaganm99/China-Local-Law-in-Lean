import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《克孜勒苏柯尔克孜自治州人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181968021090196d256f30e25c5
原文节选
第三十四条（节选）　自治州人民代表大会举行会议时，自治州人民政府应当向会议提出关于上一年度自治州国民经济和社会发展计划执行情况与本年度自治州国民经济和社会发展计划草案的报告、自治州国民经济和社会发展计划草案，
义务接收对象核对
-/
def check_073362df1073_34 : Rule := ⟨"自治州人民代表大会举行会议时，自治州人民政府", .obligation, none, "会议", "提出", "关于上一年度自治州国民经济和社会发展计划执行情况与本年度自治州国民经济和社会发展计划草案的报告、自治州国民经济和社会发展计划草案"⟩
theorem rule_073362df1073_34 (e : Evidence) (c : Claim) :
    review check_073362df1073_34 e c = .matched ↔ matchesRule check_073362df1073_34 e c :=
  matches_iff check_073362df1073_34 e c
example : tests check_073362df1073_34 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
