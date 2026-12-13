import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《云南省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b2d93da2ce5
原文节选
第三十五条（节选）　县级以上人民政府结合社会稳定风险评估结果和土地现状调查情况，依法组织自然资源、财政、农业农村、人力资源社会保障等有关部门拟定征地补偿安置方案并依法公告，公告时间不少于30日。
计量要求的包含式下限
-/
def check_05f6355fd45e_35 : Rule :=
  ⟨"县级以上人民政府结合社会稳定风险评估结果和土地现状调查情况，依法组织自然资源、财政、农业农村、人力资源社会保障等有关部门拟定征地补偿安置方案并依法公告，公告时间不少于30日。", "日", .lower, 30, 1⟩
theorem rule_05f6355fd45e_35 (e : Reading) :
    check check_05f6355fd45e_35 e = some true ↔ fits check_05f6355fd45e_35 e ∧ 30 * e.total ≤ e.part * 1 :=
  lower_iff check_05f6355fd45e_35 e rfl
example : tests check_05f6355fd45e_35 =
    [some false, some true, some true, none, none, none, none, some true, some false] := by rfl

/- 《云南省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c80e8208ee
原文节选
第二十四条（节选）　主席团成员中，工人、技术人员、中层以下管理人员不得少于50％。
比例要求的包含式下限
-/
def check_70e25de10976_24 : Rule :=
  ⟨"主席团成员中，工人、技术人员、中层以下管理人员不得少于50％。", "比例", .lower, 50, 100⟩
theorem rule_70e25de10976_24 (e : Reading) :
    check check_70e25de10976_24 e = some true ↔ fits check_70e25de10976_24 e ∧ 50 * e.total ≤ e.part * 100 :=
  lower_iff check_70e25de10976_24 e rfl
example : tests check_70e25de10976_24 =
    [some false, some true, some true, none, none, none, none, some true, none] := by rfl

end LocalLaw.Supplement
