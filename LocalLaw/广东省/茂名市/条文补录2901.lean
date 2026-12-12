import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《茂名市化橘红保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b9c86a86a62
原文节选
第二十一条（节选）　地理标志产品保护范围内的化橘红生产经营者，可以向化州市市场监督管理主管部门申请使用地理标志产品专用标志。
可选程序对象核对
-/
def check_b07f33457eb2_21 : Rule := ⟨"地理标志产品保护范围内的化橘红生产经营者，", .permission, none, "化州市市场监督管理主管部门", "申请", "使用地理标志产品专用标志"⟩
theorem rule_b07f33457eb2_21 (e : Evidence) (c : Claim) :
    review check_b07f33457eb2_21 e c = .matched ↔ matchesRule check_b07f33457eb2_21 e c :=
  matches_iff check_b07f33457eb2_21 e c
example : tests check_b07f33457eb2_21 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
