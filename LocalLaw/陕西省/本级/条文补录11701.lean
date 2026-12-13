import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《陕西省城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4f9c884b2c7b
原文节选
第十六条（节选）　城镇绿化项目，采用本地乔木树种的比例应当占该项目绿地乔木树种总量的80%以上；乔灌木覆盖率应当占绿地总面积的60%以上，其中乔木覆盖率不低于50%。
比例要求的包含式下限
-/
def check_71781dd3b785_16 : Rule :=
  ⟨"城镇绿化项目，采用本地乔木树种的比例应当占该项目绿地乔木树种总量的80%以上；乔灌木覆盖率应当占绿地总面积的60%以上，其中乔木覆盖率不低于50%。", "比例", .lower, 50, 100⟩
theorem rule_71781dd3b785_16 (e : Reading) :
    check check_71781dd3b785_16 e = some true ↔ fits check_71781dd3b785_16 e ∧ 50 * e.total ≤ e.part * 100 :=
  lower_iff check_71781dd3b785_16 e rfl
example : tests check_71781dd3b785_16 =
    [some false, some true, some true, none, none, none, none, some true, none] := by rfl

/- 《陕西省特种设备安全监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128501dca0fea
原文节选
第三十五条（节选）　延长期限不得超过三十日。
计量要求的包含式上限
-/
def check_0d63188a0bfd_35 : Rule :=
  ⟨"延长期限不得超过三十日。", "日", .upper, 30, 1⟩
theorem rule_0d63188a0bfd_35 (e : Reading) :
    check check_0d63188a0bfd_35 e = some true ↔ fits check_0d63188a0bfd_35 e ∧ e.part * 1 ≤ 30 * e.total :=
  upper_iff check_0d63188a0bfd_35 e rfl
example : tests check_0d63188a0bfd_35 =
    [some true, some true, some false, none, none, none, none, some true, some true] := by rfl

end LocalLaw.Supplement
