import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《银川市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c6e2ef3426f2c
原文节选
第十四条（节选）　修改城市总体规划、县（市）人民政府所在地镇的总体规划前，组织编制机关应当对原规划的实施情况进行总结，并向原审批机关报告，
明示并列义务同案核对
-/
def check_1b8f1ea5abd0_14 : Rule :=
  ⟨"修改城市总体规划、县（市）人民政府所在地镇的总体规划前，组织编制机关应当", "对原规划的实施情况进行总结", "向原审批机关报告"⟩
theorem rule_1b8f1ea5abd0_14 (e : Evidence) :
    review check_1b8f1ea5abd0_14 e = .both ↔ e.scope = .yes ∧ e.record check_1b8f1ea5abd0_14.first = .yes ∧
    e.record check_1b8f1ea5abd0_14.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_1b8f1ea5abd0_14 e
example : tests check_1b8f1ea5abd0_14 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《银川市建筑节能管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128152b5a55d8
原文节选
第二十一条（节选）　房地产开发企业或者房地产经纪机构销售房屋，应当在销售现场公示所售房屋的能源消耗指标、节能措施和保护要求、保温隔热工程保修期等信息，并在房屋买卖合同和住宅质量保证书、住宅使用说明书中载明，
明示并列义务同案核对
-/
def check_7a9044e63150_21 : Rule :=
  ⟨"房地产开发企业或者房地产经纪机构销售房屋，应当", "在销售现场公示所售房屋的能源消耗指标、节能措施和保护要求、保温隔热工程保修期等信息", "在房屋买卖合同和住宅质量保证书、住宅使用说明书中载明"⟩
theorem rule_7a9044e63150_21 (e : Evidence) :
    review check_7a9044e63150_21 e = .both ↔ e.scope = .yes ∧ e.record check_7a9044e63150_21.first = .yes ∧
    e.record check_7a9044e63150_21.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_7a9044e63150_21 e
example : tests check_7a9044e63150_21 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
