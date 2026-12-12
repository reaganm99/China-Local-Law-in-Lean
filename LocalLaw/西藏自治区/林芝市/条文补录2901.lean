import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第二十二条（节选）　大会秘书处应当向主席团报告代表出席会议的情况和缺席的原因。
义务接收对象核对
-/
def check_bbf407120c28_22 : Rule := ⟨"大会秘书处", .obligation, none, "主席团", "报告", "代表出席会议的情况和缺席的原因"⟩
theorem rule_bbf407120c28_22 (e : Evidence) (c : Claim) :
    review check_bbf407120c28_22 e c = .matched ↔ matchesRule check_bbf407120c28_22 e c :=
  matches_iff check_bbf407120c28_22 e c
example : tests check_bbf407120c28_22 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《林芝市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
原文节选
第三十二条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明。
义务接收对象核对
-/
def check_bbf407120c28_32 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明"⟩
theorem rule_bbf407120c28_32 (e : Evidence) (c : Claim) :
    review check_bbf407120c28_32 e c = .matched ↔ matchesRule check_bbf407120c28_32 e c :=
  matches_iff check_bbf407120c28_32 e c
example : tests check_bbf407120c28_32 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《林芝市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019787572bb31d5b
原文节选
第十四条（节选）　未能按时提请审议的，提案人应当向市人民代表大会有关的专门委员会说明原因，
义务接收对象核对
-/
def check_50e926db5f3d_14 : Rule := ⟨"未能按时提请审议的，提案人", .obligation, none, "市人民代表大会有关的专门委员会", "说明", "原因"⟩
theorem rule_50e926db5f3d_14 (e : Evidence) (c : Claim) :
    review check_50e926db5f3d_14 e c = .matched ↔ matchesRule check_50e926db5f3d_14 e c :=
  matches_iff check_50e926db5f3d_14 e c
example : tests check_50e926db5f3d_14 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《林芝市雅鲁藏布江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f5410187883acea503ea
原文节选
第十条（节选）　对雅鲁藏布江流域污染环境、破坏生态，损害公共利益的行为，法律规定的机关和符合条件的社会组织可以依法向人民法院提起公益诉讼。
可选程序对象核对
-/
def check_bca12989c8dc_10 : Rule := ⟨"对雅鲁藏布江流域污染环境、破坏生态，损害公共利益的行为，法律规定的机关和符合条件的社会组织", .permission, some "依法", "人民法院", "提起", "公益诉讼"⟩
theorem rule_bca12989c8dc_10 (e : Evidence) (c : Claim) :
    review check_bca12989c8dc_10 e c = .matched ↔ matchesRule check_bca12989c8dc_10 e c :=
  matches_iff check_bca12989c8dc_10 e c
example : tests check_bca12989c8dc_10 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
