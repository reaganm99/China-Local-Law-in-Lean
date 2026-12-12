import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《十堰市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a76044bc3
原文节选
第二十三条（节选）　主任会议可以向常务委员会提出法规案，
可选程序对象核对
-/
def check_e85621a53e60_23 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "法规案"⟩
theorem rule_e85621a53e60_23 (e : Evidence) (c : Claim) :
    review check_e85621a53e60_23 e c = .matched ↔ matchesRule check_e85621a53e60_23 e c :=
  matches_iff check_e85621a53e60_23 e c
example : tests check_e85621a53e60_23 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《十堰市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941beabbde7f70
原文节选
第三十六条（节选）　确需移动燃气计量装置的，应当向管道燃气经营者提出申请，
义务接收对象核对
-/
def check_0a8b83b4af27_36 : Rule := ⟨"确需移动燃气计量装置的，", .obligation, none, "管道燃气经营者", "提出", "申请"⟩
theorem rule_0a8b83b4af27_36 (e : Evidence) (c : Claim) :
    review check_0a8b83b4af27_36 e c = .matched ↔ matchesRule check_0a8b83b4af27_36 e c :=
  matches_iff check_0a8b83b4af27_36 e c
example : tests check_0a8b83b4af27_36 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《十堰市生态文明建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3563a24e8c
原文节选
第五十条（节选）　对污染环境、破坏生态，损害社会公共利益的行为，符合条件的社会组织和有关司法机关可以向人民法院提起公益诉讼。
可选程序对象核对
-/
def check_c55f873407d4_50 : Rule := ⟨"对污染环境、破坏生态，损害社会公共利益的行为，符合条件的社会组织和有关司法机关", .permission, none, "人民法院", "提起", "公益诉讼"⟩
theorem rule_c55f873407d4_50 (e : Evidence) (c : Claim) :
    review check_c55f873407d4_50 e c = .matched ↔ matchesRule check_c55f873407d4_50 e c :=
  matches_iff check_c55f873407d4_50 e c
example : tests check_c55f873407d4_50 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
