import Std

/- 《林芝市人民代表大会议事规则》
林芝市人民代表大会 · 索引公布日 2025-06-05，施行日 2025-06-05
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197a9dda4595000
-/

namespace LocalLaw.«西藏自治区».«林芝市».«林芝市人民代表大会议事规则»

/- 原文
第三条　市人民代表大会坚持以铸牢中华民族共同体意识、推进中华民族共同体建设为主线，坚持以人民为中心，坚持和发展全过程人民民主，始终同各族人民保持密切联系，倾听人民的意见和建议，体现人民意志，保障人民权益，接受人民监督。
-/

/- 人大联系人民与监督。倾听意见建议和接受人民监督是并列要求。 -/
def publicParticipationCondition (heard : Bool) (supervised : Bool) : Bool :=
  heard && supervised

theorem publicParticipation_iff (heard : Bool) (supervised : Bool) :
    publicParticipationCondition heard supervised = true ↔ heard = true ∧ supervised = true := by
  simp [publicParticipationCondition, Bool.and_eq_true]

example : publicParticipationCondition true true = true := by decide
example : publicParticipationCondition true false = false := by decide

/- 原文
第二十五条　市人民代表大会举行新闻发布会、记者会，根据需要设新闻发言人。
市人民代表大会全体会议通过报刊、广播、电视、网络等进行公开报道。
-/

/- 全体会议公开报道。全体会议通过报刊、广播、电视、网络等公开报道。 -/
def publicReportingCondition (plenary : Bool) (publicReport : Bool) : Bool :=
  !plenary || publicReport

theorem publicReporting_iff (plenary : Bool) (publicReport : Bool) :
    publicReportingCondition plenary publicReport = true ↔ plenary = false ∨ publicReport = true := by
  simp [publicReportingCondition, Bool.or_eq_true]

example : publicReportingCondition true true = true := by decide
example : publicReportingCondition true false = false := by decide

end LocalLaw.«西藏自治区».«林芝市».«林芝市人民代表大会议事规则»
