import Std

/- 《克拉玛依市文明行为促进条例》
克拉玛依市人民代表大会常务委员会 · 索引公布日 2023-10-17，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818c00e12e018c13e79f7433af
-/

namespace LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«克拉玛依市文明行为促进条例»

/- 原文
第二十七条　违反本条例实施不文明行为，当事人自愿参加社会服务的，可以依法从轻、减轻或者不予行政处罚。
-/

/- 自愿社会服务的行政处罚裁量。违反条例实施不文明行为且自愿参加社会服务时，可以在符合法律条件的情况下从轻、减轻或者不予处罚 -/
def article27DiscretionAvailable
    (violatedOrdinance participatedVoluntarily permittedByLaw : Bool) : Bool :=
  violatedOrdinance && participatedVoluntarily && permittedByLaw

theorem noArticle27DiscretionWithoutVoluntaryService
    (violatedOrdinance permittedByLaw : Bool) :
    article27DiscretionAvailable violatedOrdinance false permittedByLaw = false := by
  cases violatedOrdinance <;> cases permittedByLaw <;> rfl

example : article27DiscretionAvailable true true true = true := rfl
example : article27DiscretionAvailable true true false = false := rfl

end LocalLaw.«新疆维吾尔自治区».«克拉玛依市».«克拉玛依市文明行为促进条例»
