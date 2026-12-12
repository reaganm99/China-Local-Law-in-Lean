import Std

/- 《广西壮族自治区实施宪法宣誓制度办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2023-07-27，施行日 2023-07-27
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a3a50e6917a1f
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施宪法宣誓制度办法»

/- 原文
第四条　自治区人民代表大会选举或者通过的下列国家工作人员，在依照法定程序产生后，进行宪法宣誓。宣誓仪式由自治区人民代表大会会议主席团组织：
（一）自治区人民代表大会常务委员会主任、副主任、秘书长、委员；
（二）自治区主席、副主席；
（三）自治区监察委员会主任；
（四）自治区高级人民法院院长；
（五）自治区人民代表大会专门委员会主任委员、副主任委员、委员。
因故不能参加自治区人民代表大会会议主席团组织的宪法宣誓仪式的人员，另外进行宪法宣誓。宣誓仪式由自治区人民代表大会常务委员会主任会议组织。
自治区人民代表大会选出的自治区人民检察院检察长，报经最高人民检察院检察长提请全国人民代表大会常务委员会批准后，进行宪法宣誓。宣誓仪式由自治区人民代表大会常务委员会主任会议组织。
-/

/- 自治区人民代表大会产生的主要人员宣誓仪式。依法产生的第一款人员由会议主席团组织，因故不能参加的由主任会议另行组织；按规定获批准的自治区检察长由主任会议组织。 -/
inductive OathOrganizer where
  | congressPresidium
  | standingCommitteeChairs
  deriving DecidableEq

def articleFourOrganizer (listedInFirstParagraph lawfullySelected cannotAttend
    congressElectedChiefProcurator approvedByNationalStandingCommittee : Bool) :
    Option OathOrganizer :=
  if listedInFirstParagraph && lawfullySelected then
    if cannotAttend then some .standingCommitteeChairs else some .congressPresidium
  else if congressElectedChiefProcurator && approvedByNationalStandingCommittee then
    some .standingCommitteeChairs
  else none

theorem fallbackUsesStandingCommitteeChairs (chiefProcurator approved : Bool) :
    articleFourOrganizer true true true chiefProcurator approved =
      some .standingCommitteeChairs := rfl

example : articleFourOrganizer true true false false false = some .congressPresidium := by
  decide

example : articleFourOrganizer false true false true false = none := by
  decide

/- 原文
第十条　宣誓仪式可以采取单独宣誓或者集体宣誓的形式。单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词，诵读结束后，宣誓人自报姓名。集体宣誓时，由组织宣誓仪式的机关从宣誓人中指定一人领誓，领誓人左手抚按《中华人民共和国宪法》，右手举拳，领诵誓词；其他宣誓人整齐排列，右手举拳，在领誓人领诵下，跟诵誓词，诵读结束后，宣誓人自报姓名。
宣誓场所应当庄重、严肃，悬挂中华人民共和国国旗和国徽。宣誓仪式应当奏唱中华人民共和国国歌。
宣誓人着装应当整洁得体，配发制式服装的宣誓人应当着制式服装。
组织宣誓仪式的机关，可以根据本办法的规定并结合实际情况，制定宣誓的具体实施方案。
-/

/- 单独宣誓动作和诵读顺序。单独宣誓时左手按宪法、右手举拳、诵读誓词，并在诵读后自报姓名。 -/
def individualOathStepsMet
    (leftHandOnConstitution rightFistRaised recited nameAfterRecital : Bool) : Prop :=
  leftHandOnConstitution = true ∧ rightFistRaised = true ∧
    recited = true ∧ nameAfterRecital = true

theorem individualOathRequiresNameAfterRecital {leftHandOnConstitution rightFistRaised
    recited nameAfterRecital : Bool}
    (met : individualOathStepsMet leftHandOnConstitution rightFistRaised
      recited nameAfterRecital) : nameAfterRecital = true :=
  met.2.2.2

example : individualOathStepsMet true true true true := by
  unfold individualOathStepsMet
  decide

example : ¬ individualOathStepsMet true true true false := by
  unfold individualOathStepsMet
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施宪法宣誓制度办法»
