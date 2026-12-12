import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第二十八条（节选）　对污染城市湖泊环境、破坏城市湖泊生态、损害环境公共利益的行为，法律规定的机关和有关组织可以依法向人民法院提起环境污染公益诉讼。
可选程序对象核对
-/
def check_a29c84314523_28 : Rule := ⟨"对污染城市湖泊环境、破坏城市湖泊生态、损害环境公共利益的行为，法律规定的机关和有关组织", .permission, some "依法", "人民法院", "提起", "环境污染公益诉讼"⟩
theorem rule_a29c84314523_28 (e : Evidence) (c : Claim) :
    review check_a29c84314523_28 e c = .matched ↔ matchesRule check_a29c84314523_28 e c :=
  matches_iff check_a29c84314523_28 e c
example : tests check_a29c84314523_28 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
