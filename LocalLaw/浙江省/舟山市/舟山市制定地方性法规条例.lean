import Std

/- 《舟山市制定地方性法规条例》
舟山市人民代表大会 · 索引公布日 2024-06-15，施行日 2024-06-15
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
-/

namespace LocalLaw.«浙江省».«舟山市».«舟山市制定地方性法规条例»

/- 原文
第二十九条　列入常务委员会会议议程的地方性法规案，除特殊情况外，常务委员会办公室应当在常务委员会会议举行的五日前，将地方性法规草案及有关材料发送给常务委员会组成人员。
-/

/- 常委会会议材料发送期限。法规案列入常委会会议议程且无特殊情况时适用五日前发送要求 -/
def agendaMaterialsDeadlineMissed (onAgenda exceptional : Bool) (daysBefore : Nat) : Bool :=
  onAgenda && !exceptional && decide (daysBefore < 5)

theorem fourDaysFallsShort : agendaMaterialsDeadlineMissed true false 4 = true := by
  decide

example : agendaMaterialsDeadlineMissed true false 5 = false := by decide
example : agendaMaterialsDeadlineMissed true true 4 = false := by decide

/- 原文
第四十八条　地方性法规被修改的，应当公布新的地方性法规文本。
地方性法规被废止的，除由其他地方性法规规定废止该地方性法规的以外，由市人民代表大会常务委员会发布公告予以公布。
-/

/- 修改文本公布与废止公告。修改后须公布新文本，废止时常委会须发布公告，但由其他地方性法规规定废止的除外 -/
inductive RegulationChange where
  | amended | repealed (byAnotherLocalRegulation : Bool)

inductive PublicationRequirement where
  | newText | standingCommitteeAnnouncement | noSeparateAnnouncement
  deriving DecidableEq

def publicationRequirement : RegulationChange → PublicationRequirement
  | .amended => .newText
  | .repealed false => .standingCommitteeAnnouncement
  | .repealed true => .noSeparateAnnouncement

theorem publicationForAmendmentAndRepealByRegulation :
    publicationRequirement .amended = .newText ∧
      publicationRequirement (.repealed true) ≠ .standingCommitteeAnnouncement := by
  decide

example : publicationRequirement (.repealed false) = .standingCommitteeAnnouncement := by decide
example : publicationRequirement (.repealed true) = .noSeparateAnnouncement := by decide

end LocalLaw.«浙江省».«舟山市».«舟山市制定地方性法规条例»
