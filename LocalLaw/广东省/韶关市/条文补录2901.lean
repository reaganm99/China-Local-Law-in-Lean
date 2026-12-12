import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《韶关市珠玑古巷保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f4cec938161b5
原文节选
第十五条（节选）　对保护责任人有异议的，可以向南雄市人民政府授权的行政主管部门提出异议，
可选程序对象核对
-/
def check_53ddcadd0308_15 : Rule := ⟨"对保护责任人有异议的，", .permission, none, "南雄市人民政府授权的行政主管部门", "提出", "异议"⟩
theorem rule_53ddcadd0308_15 (e : Evidence) (c : Claim) :
    review check_53ddcadd0308_15 e c = .matched ↔ matchesRule check_53ddcadd0308_15 e c :=
  matches_iff check_53ddcadd0308_15 e c
example : tests check_53ddcadd0308_15 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
