import Std

/- 《松原市网络文明建设条例》
松原市人民代表大会常务委员会 · 索引公布日 2023-07-31，施行日 2023-08-01
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd756383c0c
-/

namespace LocalLaw.«吉林省».«松原市».«松原市网络文明建设条例»

/- 原文
第七条　互联网新闻信息服务单位和政务新媒体主办单位要建立健全值班值守制度，加强日常监测，确保信息更新及时、内容准确权威，发现违法和不良信息应当第一时间处置。
-/

/- 第七条值班与日常信息管理。互联网新闻信息服务单位和政务新媒体主办单位须建立健全值班值守制度，加强日常监测，及时更新并保证信息准确权威。 -/
def routineInformationDuties (newsService governmentMedia dutySystem monitoring timely accurateAuthoritative : Bool) : Prop :=
  (newsService = true ∨ governmentMedia = true) →
    dutySystem = true ∧ monitoring = true ∧ timely = true ∧ accurateAuthoritative = true

theorem monitoringRequired {newsService governmentMedia dutySystem timely accurateAuthoritative : Bool}
    (covered : newsService = true ∨ governmentMedia = true) :
    ¬ routineInformationDuties newsService governmentMedia dutySystem false timely accurateAuthoritative := by
  intro compliant
  exact Bool.noConfusion (compliant covered).2.1

example : routineInformationDuties true false true true true true := by
  unfold routineInformationDuties
  decide

example : ¬ routineInformationDuties false true true false true true :=
  monitoringRequired (Or.inr rfl)

end LocalLaw.«吉林省».«松原市».«松原市网络文明建设条例»
