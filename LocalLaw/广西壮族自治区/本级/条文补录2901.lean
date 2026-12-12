import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《广西壮族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ef63f8ef54791
原文节选
第二十九条（节选）　列入会议议程的议案，提案人和有关的自治区人民代表大会专门委员会、自治区人民代表大会常务委员会工作机构应当向会议提供有关资料。
义务接收对象核对
-/
def check_b0c84ee8f95e_29 : Rule := ⟨"列入会议议程的议案，提案人和有关的自治区人民代表大会专门委员会、自治区人民代表大会常务委员会工作机构", .obligation, none, "会议", "提供", "有关资料"⟩
theorem rule_b0c84ee8f95e_29 (e : Evidence) (c : Claim) :
    review check_b0c84ee8f95e_29 e c = .matched ↔ matchesRule check_b0c84ee8f95e_29 e c :=
  matches_iff check_b0c84ee8f95e_29 e c
example : tests check_b0c84ee8f95e_29 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广西壮族自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ec144a45ae8
原文节选
第十八条（节选）　自治区人民代表大会主席团可以向自治区人民代表大会提出地方性法规案（以下简称法规案），
可选程序对象核对
-/
def check_0c4bde179be1_18 : Rule := ⟨"自治区人民代表大会主席团", .permission, none, "自治区人民代表大会", "提出", "地方性法规案（以下简称法规案）"⟩
theorem rule_0c4bde179be1_18 (e : Evidence) (c : Claim) :
    review check_0c4bde179be1_18 e c = .matched ↔ matchesRule check_0c4bde179be1_18 e c :=
  matches_iff check_0c4bde179be1_18 e c
example : tests check_0c4bde179be1_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
