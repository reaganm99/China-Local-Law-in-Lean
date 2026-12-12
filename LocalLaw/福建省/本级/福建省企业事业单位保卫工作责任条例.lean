import Std

/- 《福建省企业事业单位保卫工作责任条例》
福建省人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127edeee32db4
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edeee32db4
-/

namespace LocalLaw.«福建省».«本级».«福建省企业事业单位保卫工作责任条例»

/- 原文
第二十七条　对单位职工的行政处分或者罚款，按《企业职工奖惩条例》规定执行。但在作出处罚决定前，应征求本单位工会的意见；作出处罚决定后，单位工会如有不同意见，可以要求复议，并可向上级工会和同级劳动管理机关反映。
-/

/- 单位职工的行政处分或者罚款涉及本单位工会的程序。作出处罚决定前应征求本单位工会意见；决定作出后，工会有不同意见的，可以要求复议，也可以向上级工会和同级劳动管理机关反映。 -/
def unionConsultationRequired (decisionMade : Bool) : Bool :=
  !decisionMade

def unionMayRequestReconsideration (decisionMade unionDisagrees : Bool) : Bool :=
  decisionMade && unionDisagrees

def unionMayReportDisagreement (decisionMade unionDisagrees : Bool) : Bool :=
  decisionMade && unionDisagrees

theorem unionProceduresByDecisionStage (unionDisagrees : Bool) :
    unionConsultationRequired false = true ∧
    unionMayRequestReconsideration true unionDisagrees = unionDisagrees ∧
    unionMayReportDisagreement true unionDisagrees = unionDisagrees := by
  cases unionDisagrees <;> decide

example : unionMayRequestReconsideration true true = true := by decide
example : unionMayReportDisagreement true false = false := by decide
example : unionMayRequestReconsideration false true = false := by decide
example : unionConsultationRequired true = false := by decide

end LocalLaw.«福建省».«本级».«福建省企业事业单位保卫工作责任条例»
