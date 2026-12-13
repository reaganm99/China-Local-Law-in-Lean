import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《内蒙古自治区旗县级人民代表大会常务委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae542f0f2523
原文节选
第三十七条（节选）　常务委员会组成人员，在常务委员会会议上的发言和表决，不受法律追究。
常务委员会会议履职保障
-/
-- 核对本条不受法律追究的身份、场合和行为范围。
def protectedSpeechOrVote_af4a7468d5b3_37 (member atStandingMeeting speaking voting : Bool) : Bool :=
  member && atStandingMeeting && (speaking || voting)
theorem rule_af4a7468d5b3_37 : protectedSpeechOrVote_af4a7468d5b3_37 true true true false = true ∧ protectedSpeechOrVote_af4a7468d5b3_37 false true false true = false := by decide
example : protectedSpeechOrVote_af4a7468d5b3_37 true true true false = true := by decide
example : protectedSpeechOrVote_af4a7468d5b3_37 true true false true = true := by decide
example : protectedSpeechOrVote_af4a7468d5b3_37 false true false true = false := by decide
example : protectedSpeechOrVote_af4a7468d5b3_37 true false true false = false := by decide
example : protectedSpeechOrVote_af4a7468d5b3_37 true true false false = false := by decide

end LocalLaw.Supplement
