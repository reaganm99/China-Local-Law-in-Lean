import Std

/- 《天津市人民代表大会常务委员会人事任免办法》
天津市人民代表大会常务委员会 · 索引公布日 2017-12-22，施行日 2017-12-22
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
-/

namespace LocalLaw.«天津市».«天津市人民代表大会常务委员会人事任免办法»

/- 原文
第二十二条　市人大常委会表决人事任免案，采用无记名方式，可以使用电子表决器。表决撤职案应当采用无记名投票方式。
市人大常委会表决人事任免案，以全体组成人员的过半数通过。
表决结果由会议主持人当场宣布。
-/

/- 表决的通过票数。赞成票以全体组成人员为基数计算，须严格超过一半 -/
def article22EnoughVotes (total affirmative : Nat) : Prop :=
  total < 2 * affirmative

theorem exactlyHalfInsufficient (half : Nat) :
    ¬ article22EnoughVotes (half + half) half := by
  unfold article22EnoughVotes
  omega

example : article22EnoughVotes 41 21 := by
  unfold article22EnoughVotes
  decide
example : ¬ article22EnoughVotes 40 20 := by
  unfold article22EnoughVotes
  decide

end LocalLaw.«天津市».«天津市人民代表大会常务委员会人事任免办法»


/- 《天津市人民代表大会常务委员会人事任免办法》
天津市人民代表大会常务委员会 · 索引公布日 2017-12-22，施行日 2017-12-22
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
-/

namespace LocalLaw.«天津市».«本级».«天津市人民代表大会常务委员会人事任免办法».Extra24

/- 原文
第二十四条　市人大常委会对已通过任命职务的人员颁发任命书，但专门委员会、代表资格审查委员会、特定问题调查委员会的人员，决定任命的副市长和代理职务除外。
任命书由市人大常委会主任签署。
-/

/- 任命书颁发的主体及例外。市人大常委会向已通过任命者颁发主任签署任命书，所列委员会人员和决定任命副市长代理除外 -/
def appointmentCertificateIssuance (approvedAppointment municipalStandingCommittee committeeMemberException decidedDeputyMayorOrActingRole signedByCommitteeDirector : Bool) : Bool :=
  approvedAppointment && municipalStandingCommittee && !committeeMemberException && !decidedDeputyMayorOrActingRole && signedByCommitteeDirector

theorem appointmentCertificateIssuanceBoundary :
    appointmentCertificateIssuance true true false false true = true ∧ appointmentCertificateIssuance true true true false true = false := by decide

example : appointmentCertificateIssuance true true false false true = true := by decide
example : appointmentCertificateIssuance true true true false true = false := by decide

end LocalLaw.«天津市».«本级».«天津市人民代表大会常务委员会人事任免办法».Extra24
