import Std

/- 《淮安市制定地方性法规条例》
淮安市人民代表大会 · 索引公布日 2024-04-07，施行日 2024-04-15
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61dd751b5e28
-/

namespace LocalLaw.«江苏省».«淮安市».«淮安市制定地方性法规条例»

/- 原文
第二十三条　列入人民代表大会会议议程的地方性法规案，在交付表决前，提案人要求撤回的，应当说明理由，经主席团同意，并向大会报告，对该地方性法规案的审议即行终止。
-/

/- 市人民代表大会会议审议的撤回程序。法规案已列入议程，提案人在表决前要求撤回，说明理由，经主席团同意并向大会报告后终止审议 -/
def reviewTerminatesOnWithdrawal (onAgenda beforeVote proposedWithdrawal reasonsGiven
    presidiumConsents reportedToAssembly : Bool) : Bool :=
  onAgenda && beforeVote && proposedWithdrawal && reasonsGiven && presidiumConsents &&
    reportedToAssembly

theorem terminationRequiresReportingToAssembly
    (agenda beforeVote request reasons consent report : Bool)
    (h : reviewTerminatesOnWithdrawal agenda beforeVote request reasons consent report = true) :
    report = true := by
  exact (Bool.and_eq_true_iff.mp h).2

example : reviewTerminatesOnWithdrawal true true true true true true = true := by decide
example : reviewTerminatesOnWithdrawal true true true true true false = false := by decide

/- 原文
第五十条　经省人民代表大会常务委员会批准的地方性法规，由常务委员会发布公告予以公布。
地方性法规被修改的，应当公布新的地方性法规文本；地方性法规被废止的，除由其他地方性法规规定废止该地方性法规的以外，应当发布公告予以公布。
市人民代表大会及其常务委员会制定的地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报、淮安人大网和《淮安日报》上刊载，在常务委员会公报上刊登的文本为标准文本。
-/

/- 批准、修改及废止的单项公布要求。省人大常委会批准后由市人大常委会发布公告，修改后公布新文本，废止时除由其他地方性法规规定废止外发布公告 -/
inductive PublicationEvent where
  | provincialApproval
  | amendment
  | repeal (byAnotherLocalRegulation : Bool)

inductive PublicationRequirement where
  | municipalStandingCommitteeAnnouncement
  | publishNewText
  deriving DecidableEq

def publicationRequiredForEvent : PublicationEvent → Option PublicationRequirement
  | .provincialApproval => some .municipalStandingCommitteeAnnouncement
  | .amendment => some .publishNewText
  | .repeal byAnotherLocalRegulation =>
      if byAnotherLocalRegulation then none else some .municipalStandingCommitteeAnnouncement

theorem repealByAnotherRegulationExceptsRepealAnnouncement :
    publicationRequiredForEvent (.repeal true) = none ∧
      publicationRequiredForEvent (.repeal false) =
        some .municipalStandingCommitteeAnnouncement := by
  exact ⟨rfl, rfl⟩

example : publicationRequiredForEvent .amendment = some .publishNewText := by decide
example : publicationRequiredForEvent (.repeal true) ≠
    some .municipalStandingCommitteeAnnouncement := by decide

end LocalLaw.«江苏省».«淮安市».«淮安市制定地方性法规条例»
