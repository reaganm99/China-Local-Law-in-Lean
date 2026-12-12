import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《肇庆市端砚石资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2067536a04928
原文节选
第十五条（节选）　端砚石资源探矿权新立、转让、延续、保留、注销登记，端砚石资源采矿权新立、延续、变更、注销登记及其出租、转让审批，应当依法向省、市自然资源主管部门提出申请，
义务接收对象核对
-/
def check_a743344a668c_15 : Rule := ⟨"端砚石资源探矿权新立、转让、延续、保留、注销登记，端砚石资源采矿权新立、延续、变更、注销登记及其出租、转让审批，", .obligation, some "依法", "省、市自然资源主管部门", "提出", "申请"⟩
theorem rule_a743344a668c_15 (e : Evidence) (c : Claim) :
    review check_a743344a668c_15 e c = .matched ↔ matchesRule check_a743344a668c_15 e c :=
  matches_iff check_a743344a668c_15 e c
example : tests check_a743344a668c_15 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
