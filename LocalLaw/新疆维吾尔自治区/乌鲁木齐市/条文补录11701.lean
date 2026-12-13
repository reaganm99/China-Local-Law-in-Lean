import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《乌鲁木齐市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861e0e020f4
原文节选
第二十七条（节选）　规划、设计新建物业项目时，开发建设单位应当按照建设工程项目总建筑面积的千分之二至千分之五配置物业管理用房，物业管理用房建筑面积不得少于五十平方米。
计量要求的包含式下限
-/
def check_5a700e25ed78_27 : Rule :=
  ⟨"规划、设计新建物业项目时，开发建设单位应当按照建设工程项目总建筑面积的千分之二至千分之五配置物业管理用房，物业管理用房建筑面积不得少于五十平方米。", "平方米", .lower, 50, 1⟩
theorem rule_5a700e25ed78_27 (e : Reading) :
    check check_5a700e25ed78_27 e = some true ↔ fits check_5a700e25ed78_27 e ∧ 50 * e.total ≤ e.part * 1 :=
  lower_iff check_5a700e25ed78_27 e rfl
example : tests check_5a700e25ed78_27 =
    [some false, some true, some true, none, none, none, none, some true, some false] := by rfl

end LocalLaw.Supplement
