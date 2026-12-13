import Std

/- 按地方条款核对行政职责、适用条件和例外。每项输入取自同一事项，均须事先核实。
   仅译所引分支。未满足本项条件不推断相反结论，其他许可、违法或责任要件须另核。 -/
namespace LocalLaw.Supplement

/- 《湖北省民用机场净空安全保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810f80a5161
原文节选
第二十四条（节选）　无线电管理机构应当及时依法查处。
地方事项的权利保障与职责
-/
-- 以本条规定的干扰情形和相应报告已经核实为前提，仅核承办机关及办理要求。
def timelyReview_d4fdb04e05a8_24 (competentAgency timely handledAccordingToLaw : Bool) : Bool :=
  competentAgency && timely && handledAccordingToLaw
theorem rule_d4fdb04e05a8_24 : timelyReview_d4fdb04e05a8_24 true true true = true ∧ timelyReview_d4fdb04e05a8_24 true true false = false := by decide
example : timelyReview_d4fdb04e05a8_24 true true true = true := by decide
example : timelyReview_d4fdb04e05a8_24 true true false = false := by decide
example : timelyReview_d4fdb04e05a8_24 true false true = false := by decide

end LocalLaw.Supplement
