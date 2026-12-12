import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《营口市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926626699d57db
原文节选
第二十七条（节选）　市人民代表大会主席团（以下简称主席团）可以向市人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_0bcc604ae9f4_27 : Rule := ⟨"市人民代表大会主席团（以下简称主席团）", .permission, none, "市人民代表大会", "提出", "地方性法规案"⟩
theorem rule_0bcc604ae9f4_27 (e : Evidence) (c : Claim) :
    review check_0bcc604ae9f4_27 e c = .matched ↔ matchesRule check_0bcc604ae9f4_27 e c :=
  matches_iff check_0bcc604ae9f4_27 e c
example : tests check_0bcc604ae9f4_27 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《营口市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3c4aeb89096f
原文节选
第二十七条（节选）　热用户有用热需求的，应当向供热单位提出申请，
义务接收对象核对
-/
def check_1c75d3640d9e_27 : Rule := ⟨"热用户有用热需求的，", .obligation, none, "供热单位", "提出", "申请"⟩
theorem rule_1c75d3640d9e_27 (e : Evidence) (c : Claim) :
    review check_1c75d3640d9e_27 e c = .matched ↔ matchesRule check_1c75d3640d9e_27 e c :=
  matches_iff check_1c75d3640d9e_27 e c
example : tests check_1c75d3640d9e_27 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
