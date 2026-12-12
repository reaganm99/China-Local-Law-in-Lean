import Std

/- 《上海市推进国际商事仲裁中心建设条例》
上海市人民代表大会常务委员会 · 索引公布日 2023-11-22，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebce82a75598
-/

namespace LocalLaw.«上海市».«上海市推进国际商事仲裁中心建设条例»

/- 原文
第二十二条　本市仲裁机构和境外仲裁业务机构管理的仲裁地在上海的仲裁案件，当事人及其代理人因客观原因不能自行收集证据，仲裁庭调查收集亦有困难，但确有必要收集，且证据所在地或者可收集地在本市的，本市人民法院可以根据仲裁机构的申请给予支持。
-/

/- 第二十二条规定的上海法院协助收集证据。案件由本市仲裁机构或境外仲裁业务机构管理，仲裁地在上海。依仲裁机构申请，法院可以协助收集当事人及其代理人因客观原因不能自行收集、仲裁庭收集也有困难且确有必要的证据。证据须位于本市或可在本市收集。 -/
def mayAssistCollectingEvidence
    (eligibleInstitution seatInShanghai partiesUnableForObjectiveReasons
    tribunalHasDifficulty necessary evidenceInShanghai collectibleInShanghai
    institutionApplied : Bool) : Bool :=
  eligibleInstitution && seatInShanghai && partiesUnableForObjectiveReasons &&
    tribunalHasDifficulty && necessary && (evidenceInShanghai || collectibleInShanghai) &&
    institutionApplied

theorem collectibleInShanghaiSatisfiesLocation (evidenceInShanghai : Bool) :
    mayAssistCollectingEvidence true true true true true evidenceInShanghai true true = true := by
  cases evidenceInShanghai <;> rfl

example : mayAssistCollectingEvidence true true true true true true false true = true := rfl
example : mayAssistCollectingEvidence true true true true true false false true = false := rfl
example : mayAssistCollectingEvidence true true true true true false true false = false := rfl

end LocalLaw.«上海市».«上海市推进国际商事仲裁中心建设条例»
