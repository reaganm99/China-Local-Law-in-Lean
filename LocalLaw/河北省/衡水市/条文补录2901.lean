import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《衡水市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019888d5753454f1
原文节选
第十二条（节选）　纳入取水许可管理的用水单位应当向水行政主管部门申请核定用水计划，
义务接收对象核对
-/
def check_3c866d3e024b_12 : Rule := ⟨"纳入取水许可管理的用水单位", .obligation, none, "水行政主管部门", "申请", "核定用水计划"⟩
theorem rule_3c866d3e024b_12 (e : Evidence) (c : Claim) :
    review check_3c866d3e024b_12 e c = .matched ↔ matchesRule check_3c866d3e024b_12 e c :=
  matches_iff check_3c866d3e024b_12 e c
example : tests check_3c866d3e024b_12 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
