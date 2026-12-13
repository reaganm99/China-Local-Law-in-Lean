import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《浙江省实施《中华人民共和国反电信网络诈骗法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a14e6a3c845a1
原文节选
第三十八条（节选）　人民检察院在履行反电信网络诈骗职责中，对于侵害国家利益和社会公共利益的行为，可以依法向人民法院提起公益诉讼。
可选程序对象核对
-/
def check_45d0e196758b_38 : Rule := ⟨"人民检察院在履行反电信网络诈骗职责中，对于侵害国家利益和社会公共利益的行为，", .permission, some "依法", "人民法院", "提起", "公益诉讼"⟩
theorem rule_45d0e196758b_38 (e : Evidence) (c : Claim) :
    review check_45d0e196758b_38 e c = .matched ↔ matchesRule check_45d0e196758b_38 e c :=
  matches_iff check_45d0e196758b_38 e c
example : tests check_45d0e196758b_38 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
