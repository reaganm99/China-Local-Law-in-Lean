import LocalLaw.OfficeMandates

/- 仅核对明列机构的职责分配。外部须核实地方、时点、适用前提与组织分工。
属地范围、具体事项和职责身份不能相互替代。未知材料留待核。
不由此推定排他权限或履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeMandates

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第五条（节选）　其他相关部门和单位按照职责分工负责本行业、本领域社会信用工作，
机构职责及分工核对
-/
def check_380fb232551f_5 : Rule :=
  ⟨"其他相关部门和单位", .division, none, "本行业、本领域社会信用工作"⟩
theorem rule_380fb232551f_5 (e : Evidence) :
    review check_380fb232551f_5 e = .responsible ↔ withinRemit check_380fb232551f_5 e :=
  responsible_iff check_380fb232551f_5 e
example : tests check_380fb232551f_5 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《重庆市自然灾害避险人员转移条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019ff46b646e51e2
原文节选
第四条（节选）　市、区县（自治县）人民政府负责本行政区域内自然灾害避险人员转移工作的组织、协调，
属地管辖及办理职责核对
-/
def check_7204e72cd1df_4 : Rule :=
  ⟨"市、区县（自治县）人民政府", .ordinary, some "本行政区域内", "自然灾害避险人员转移工作的组织、协调"⟩
theorem rule_7204e72cd1df_4 (e : Evidence) :
    review check_7204e72cd1df_4 e = .responsible ↔ withinRemit check_7204e72cd1df_4 e :=
  responsible_iff check_7204e72cd1df_4 e
example : tests check_7204e72cd1df_4 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .mismatch, .pending, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible, .responsible] := by rfl

/- 《重庆市风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d64279f059a
原文节选
第八条（节选）　市和区县（自治县）人民政府有关部门按照职责分工，负责风景名胜区的有关监督管理工作。
机构职责及分工核对
-/
def check_582f013a7e63_8 : Rule :=
  ⟨"市和区县（自治县）人民政府有关部门", .division, none, "风景名胜区的有关监督管理工作"⟩
theorem rule_582f013a7e63_8 (e : Evidence) :
    review check_582f013a7e63_8 e = .responsible ↔ withinRemit check_582f013a7e63_8 e :=
  responsible_iff check_582f013a7e63_8 e
example : tests check_582f013a7e63_8 =
    [.responsible, .outside, .pending, .mismatch, .mismatch, .pending, .mismatch,
     .responsible, .responsible, .mismatch, .pending, .mismatch, .responsible, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
