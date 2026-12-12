import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第十一条（节选）　在城市、镇规划区内以划拨方式取得国有土地使用权的建设项目，经有关部门批准、核准、备案后，建设单位应当向城乡规划主管部门提出建设用地规划许可申请，
义务接收对象核对
-/
def check_fc9e81568cf3_11 : Rule := ⟨"在城市、镇规划区内以划拨方式取得国有土地使用权的建设项目，经有关部门批准、核准、备案后，建设单位", .obligation, none, "城乡规划主管部门", "提出", "建设用地规划许可申请"⟩
theorem rule_fc9e81568cf3_11 (e : Evidence) (c : Claim) :
    review check_fc9e81568cf3_11 e c = .matched ↔ matchesRule check_fc9e81568cf3_11 e c :=
  matches_iff check_fc9e81568cf3_11 e c
example : tests check_fc9e81568cf3_11 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
