import Std

/- 《齐齐哈尔市人民代表大会及其常务委员会立法条例》
齐齐哈尔市人民代表大会 · 索引公布日 2025-03-28，施行日 2025-03-28
https://flk.npc.gov.cn/detail?id=ff808181968021090196a33f753b4890
-/

namespace LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市人民代表大会及其常务委员会立法条例»

/- 原文
第十条　市人民代表大会及其常务委员会根据本市的具体情况和实际需要，在不同宪法、法律、行政法规和省的地方性法规相抵触的前提下，可以对城乡建设与管理、生态文明建设、历史文化保护、基层治理等方面的事项制定地方性法规，法律对设区的市制定地方性法规的事项另有规定的，从其规定。
-/

/- 普通地方立法事项的权限条件。选取法律对设区的市立法事项无另行规定的分支，结合本市具体情况与需要，对规定范围内的事项可制定地方性法规，前提是不抵触列明的上位法。 -/
def ordinaryLegislativeAuthority
    (localCircumstances actualNeed coveredSubject conflictsWithHigherLaw specialStatutoryRule : Bool) : Bool :=
  !specialStatutoryRule && localCircumstances && actualNeed && coveredSubject && !conflictsWithHigherLaw

theorem conflictDefeatsOrdinaryLegislativeAuthority (localCircumstances actualNeed coveredSubject : Bool) :
    ordinaryLegislativeAuthority localCircumstances actualNeed coveredSubject true false = false := by
  cases localCircumstances <;> cases actualNeed <;> cases coveredSubject <;> decide

example : ordinaryLegislativeAuthority true true true false false = true := by decide
example : ordinaryLegislativeAuthority true true true true false = false := by decide

/- 原文
第十一条　在市人民代表大会闭会期间，市人民代表大会常务委员会（以下简称常务委员会）可以对市人民代表大会制定的地方性法规进行部分补充和修改，但不得同该地方性法规的基本原则相抵触。
-/

/- 市人大闭会期间的部分补充和修改。市人大常委会在闭会期间对市人大制定的地方性法规进行部分补充和修改时，不得抵触法规基本原则。 -/
def recessAmendmentAuthorized
    (duringRecess enactedByMunicipalCongress partialChange conflictsWithBasicPrinciples : Bool) : Bool :=
  duringRecess && enactedByMunicipalCongress && partialChange && !conflictsWithBasicPrinciples

theorem conflictWithPrinciplesDefeatsAmendmentAuthority (partialChange : Bool) :
    recessAmendmentAuthorized true true partialChange true = false := by
  cases partialChange <;> decide

example : recessAmendmentAuthorized true true true false = true := by decide
example : recessAmendmentAuthorized true true true true = false := by decide

/- 原文
第十五条　立法规划、年度立法计划项目草案需征求省人民代表大会常务委员会法制工作机构意见，向市委报告，由常务委员会主任会议（以下简称主任会议）通过后向社会公布。
常务委员会的年度立法计划，应当于每年1月31日前报送省人民代表大会常务委员会法制工作机构。
-/

/- 立法规划和年度立法计划项目草案的公布。选取草案公布前的程序，征求省人大常委会法制工作机构意见、向市委报告，并由常委会主任会议通过。 -/
def legislativeDraftReadyForPublication
    (provincialOpinionSought municipalPartyCommitteeInformed directorsMeetingApproved : Bool) : Bool :=
  provincialOpinionSought && municipalPartyCommitteeInformed && directorsMeetingApproved

theorem publicationRequiresDirectorsMeetingApproval (directorsMeetingApproved : Bool) :
    legislativeDraftReadyForPublication true true directorsMeetingApproved = directorsMeetingApproved := by
  cases directorsMeetingApproved <;> decide

example : legislativeDraftReadyForPublication true true true = true := by decide
example : legislativeDraftReadyForPublication true true false = false := by decide

end LocalLaw.«黑龙江省».«齐齐哈尔市».«齐齐哈尔市人民代表大会及其常务委员会立法条例»
