import Std

/- 《深圳市海上交通安全条例》
深圳市人民代表大会常务委员会 · 索引公布日 2024-06-11，施行日 2024-06-11
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
-/

namespace LocalLaw.«广东省».«深圳市».«深圳市海上交通安全条例»

/- 原文
第四条　市人民政府依据有关法律、法规建立的海上搜救机构（以下简称海救机构）负责海上交通事故和险情应急救援的组织、协调和指挥。
海救机构由海事、公安、交通运输、卫生健康、应急管理、海洋综合执法、海警等部门以及其他相关单位组成，其日常工作由海事部门具体负责。
-/

/- 海上搜救机构日常工作。海事部门负责机构日常工作 -/
inductive RescueDepartment where
  | maritime | transport
  deriving DecidableEq

def handlesDailyRescueOfficeWork (department : RescueDepartment) : Prop :=
  department = .maritime

theorem transportDoesNotHandleDailyWork :
    ¬ handlesDailyRescueOfficeWork .transport := by unfold handlesDailyRescueOfficeWork; decide

example : handlesDailyRescueOfficeWork .maritime := rfl
example : ¬ handlesDailyRescueOfficeWork .transport := by unfold handlesDailyRescueOfficeWork; decide

/- 原文
第三十条　船长是船舶的安全责任人，全面负责船舶航行、停泊和作业的安全。
船长在处理有关海上交通安全事务方面具有独立判断和决定权，但是有可能损害公共利益和海洋环境的情形除外。
-/

/- 船长独立判断和决定权的例外。以条文所述可能损害公共利益和海洋环境的情形为例外 -/
def hasIndependentSafetyDecisionAuthority (potentialHarmException : Bool) : Bool :=
  !potentialHarmException

theorem harmExceptionExcludesIndependentDecision :
    hasIndependentSafetyDecisionAuthority true = false := rfl

example : hasIndependentSafetyDecisionAuthority false = true := rfl
example : hasIndependentSafetyDecisionAuthority true = false := rfl

/- 原文
第三十三条　海事部门应当依照有关法律、法规的规定以及海洋功能区划、航道发展规划、港口总体布局规划，并结合海上交通安全需要，划定、调整或者撤销掉头区、警戒区、避航区、停泊区、作业区、航路、锚地、推荐航线以及其他与通航安全有关的交通管制区，与航道有关的，应当征求航道管理部门的意见，并向社会公布。
-/

/- 征求意见和公布程序。涉航道须征求航道管理部门意见，均须向社会公布 -/
def meetsZoneNoticeProcedure (concernsChannel consulted published : Bool) : Bool :=
  (!concernsChannel || consulted) && published

theorem channelConsultationRequired (published : Bool) :
    meetsZoneNoticeProcedure true false published = false := rfl

example : meetsZoneNoticeProcedure true true true = true := by decide
example : meetsZoneNoticeProcedure false false false = false := by decide

end LocalLaw.«广东省».«深圳市».«深圳市海上交通安全条例»
