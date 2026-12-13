import LocalLaw.MeasureLimits

/- 只核对引句中指定量的包含式上下限。外部先核实适用主体、条件、例外、数量口径、分母和单位。
比例用同一群体中的部分与总体计数表示。其他量按原单位给出准确分数，不推算日历期限。
资料不匹配或无有效分母时不判断。其他条件、并列要求与法律后果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MeasureLimits

/- 《兰州市科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de4ee7702145e
原文节选
第三十四条（节选）　利用财政性资金设立的科学技术研究开发机构、高等学校，其科研成果的转让收益，应当在科研负责人、骨干技术人员等重要贡献人员和团队之间合理分配，其分配部分占收益比例不低于50%。
比例要求的包含式下限
-/
def check_7e245bdd920b_34 : Rule :=
  ⟨"利用财政性资金设立的科学技术研究开发机构、高等学校，其科研成果的转让收益，应当在科研负责人、骨干技术人员等重要贡献人员和团队之间合理分配，其分配部分占收益比例不低于50%。", "比例", .lower, 50, 100⟩
theorem rule_7e245bdd920b_34 (e : Reading) :
    check check_7e245bdd920b_34 e = some true ↔ fits check_7e245bdd920b_34 e ∧ 50 * e.total ≤ e.part * 100 :=
  lower_iff check_7e245bdd920b_34 e rfl
example : tests check_7e245bdd920b_34 =
    [some false, some true, some true, none, none, none, none, some true, none] := by rfl

end LocalLaw.Supplement
