import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《湘西土家族苗族自治州浦市历史文化名镇保护管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685b12284f0ff8
原文节选
第十五条（节选）　核心区内新建、扩建属于基础设施和公共服务设施的建筑应当为坡屋顶，高度不得超过二层，门窗、墙体、屋顶等应当符合风貌要求，色彩控制为黑、白、灰及红褐色、原木色等。
计量要求的包含式上限
-/
def check_e88c8f675ce4_15 : Rule :=
  ⟨"核心区内新建、扩建属于基础设施和公共服务设施的建筑应当为坡屋顶，高度不得超过二层，门窗、墙体、屋顶等应当符合风貌要求，色彩控制为黑、白、灰及红褐色、原木色等。", "层", .upper, 2, 1⟩
theorem rule_e88c8f675ce4_15 (e : Reading) :
    check check_e88c8f675ce4_15 e = some true ↔ fits check_e88c8f675ce4_15 e ∧ e.part * 1 ≤ 2 * e.total :=
  upper_iff check_e88c8f675ce4_15 e rfl
example : tests check_e88c8f675ce4_15 =
    [some true, some true, some false, none, none, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
