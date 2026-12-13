import LocalLaw.LinkedDuties

/- 仅核对“并”连接的两项行为。外部先核实主体、条件、时间、例外和其余分句。
两项行为须属同一事项，不从“并”字推导先后顺序或必须同时发生。
缺少证据不直接判为缺项。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedDuties

/- 《湖北省汉江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d18acc459d
原文节选
第五十八条（节选）　对汉江流域水环境保护不力的地区，省人民政府生态环境主管部门应当会同有关部门约谈所在地人民政府主要负责人，并将约谈情况向社会公开，
明示并列义务同案核对
-/
def check_c678db679fa1_58 : Rule :=
  ⟨"对汉江流域水环境保护不力的地区，省人民政府生态环境主管部门应当", "会同有关部门约谈所在地人民政府主要负责人", "将约谈情况向社会公开"⟩
theorem rule_c678db679fa1_58 (e : Evidence) :
    review check_c678db679fa1_58 e = .both ↔ e.scope = .yes ∧ e.record check_c678db679fa1_58.first = .yes ∧
    e.record check_c678db679fa1_58.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_c678db679fa1_58 e
example : tests check_c678db679fa1_58 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

/- 《湖北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9e275c94aea
原文节选
第五条（节选）　从事制造、修理计量器具的企业、事业单位，应当具有与所制造、修理的计量器具相适应的设施、人员和检定仪器设备等，并满足安全要求。
明示并列义务同案核对
-/
def check_419863ec2cee_5 : Rule :=
  ⟨"从事制造、修理计量器具的企业、事业单位，应当", "具有与所制造、修理的计量器具相适应的设施、人员和检定仪器设备等", "满足安全要求"⟩
theorem rule_419863ec2cee_5 (e : Evidence) :
    review check_419863ec2cee_5 e = .both ↔ e.scope = .yes ∧ e.record check_419863ec2cee_5.first = .yes ∧
    e.record check_419863ec2cee_5.second = .yes ∧ e.sameCase = .yes :=
  both_iff check_419863ec2cee_5 e
example : tests check_419863ec2cee_5 =
    [.outside, .pending, .both, .splitCase, .pending, .neither, .secondMissing, .firstMissing,
     .pending, .incomplete, .incomplete, .pending, .pending] := by rfl

end LocalLaw.Supplement
