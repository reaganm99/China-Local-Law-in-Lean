import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《徐州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ef931600a92
原文节选
第十二条（节选）　公园绿地、防护绿地、道路绿地等政府投资建设的重点城市绿化工程，建设单位在施工前应当向园林绿化主管部门申请办理绿化工程质量安全监督手续。
义务接收对象核对
-/
def check_8d4a2f4ec2d1_12 : Rule := ⟨"公园绿地、防护绿地、道路绿地等政府投资建设的重点城市绿化工程，建设单位在施工前", .obligation, none, "园林绿化主管部门", "申请", "办理绿化工程质量安全监督手续"⟩
theorem rule_8d4a2f4ec2d1_12 (e : Evidence) (c : Claim) :
    review check_8d4a2f4ec2d1_12 e c = .matched ↔ matchesRule check_8d4a2f4ec2d1_12 e c :=
  matches_iff check_8d4a2f4ec2d1_12 e c
example : tests check_8d4a2f4ec2d1_12 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
