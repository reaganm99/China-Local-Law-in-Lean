import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《石家庄市岗南黄壁庄水库饮用水水源污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d799320c24
原文节选
第十四条（节选）　在两库饮用水水源二级保护区和准保护区内建设其它项目，建设单位应当向县级以上人民政府环境影响评价审批主管部门报送环境影响评价文件，
义务接收对象核对
-/
def check_4af2a121340d_14 : Rule := ⟨"在两库饮用水水源二级保护区和准保护区内建设其它项目，建设单位", .obligation, none, "县级以上人民政府环境影响评价审批主管部门", "报送", "环境影响评价文件"⟩
theorem rule_4af2a121340d_14 (e : Evidence) (c : Claim) :
    review check_4af2a121340d_14 e c = .matched ↔ matchesRule check_4af2a121340d_14 e c :=
  matches_iff check_4af2a121340d_14 e c
example : tests check_4af2a121340d_14 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
