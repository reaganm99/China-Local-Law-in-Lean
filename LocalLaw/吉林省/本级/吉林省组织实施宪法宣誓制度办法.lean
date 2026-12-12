import Std

/- 《吉林省组织实施宪法宣誓制度办法》
吉林省人民代表大会常务委员会 · 索引公布日 2018-03-30，施行日 2018-03-30
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016395966bbd4206
-/

namespace LocalLaw.«吉林省».«本级».«吉林省组织实施宪法宣誓制度办法»

/- 原文
第二条　地方各级人民代表大会及县级以上地方各级人民代表大会常务委员会选举或者任命的国家工作人员，以及地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，在就职时应当公开进行宪法宣誓。
-/

/- 国家工作人员就职公开宣誓。预设任职者为国家工作人员。区分人大或县级以上人大常委会的选举任命，与地方一府一委两院的任命 -/
inductive Article2Authority where
  | localCongress | standingCommittee | localGovernment | supervisoryCommission
  | localCourt | localProcuratorate | other

def article2PublicOath (authority : Article2Authority)
    (countyLevelOrAbove elected appointed takingOffice : Bool) : Bool :=
  takingOffice && (match authority with
    | .localCongress => elected || appointed
    | .standingCommittee => countyLevelOrAbove && (elected || appointed)
    | .localGovernment | .supervisoryCommission | .localCourt | .localProcuratorate => appointed
    | .other => false)

theorem article2_courtAppointment :
    article2PublicOath .localCourt true false true true = true ∧
    article2PublicOath .localCourt true true false true = false := by decide

example : article2PublicOath .standingCommittee true true false true = true := by decide
example : article2PublicOath .standingCommittee false true false true = false := by decide

/- 原文
第五条　县级以上地方各级人民代表大会常务委员会在本级人民代表大会闭会期间任命的人民代表大会专门委员会个别副主任委员、委员，决定任命的本级人民政府个别副省长、副市长、副州长、副县长、副区长，决定任命的本级人民政府秘书长、厅长、局长、委员会主任，在依照法定程序产生后，进行宪法宣誓。宣誓仪式由县级以上地方各级人民代表大会常务委员会主任会议组织，在常务委员会全体会议上进行。
-/

/- 人大闭会期间任命人员的宣誓。以属于条文所列任命、县级以上地方人大常委会在本级人大闭会期间任命、依照法定程序产生为适用条件。返回主任会议组织及常委会全体会议举行的安排 -/
inductive Article5Arrangement where
  | directorsMeetingAtStandingCommitteePlenary
  deriving DecidableEq

def article5Arrangement (countyOrHigherCommittee listedAppointment duringRecess
    lawfullySelected : Bool) : Option Article5Arrangement :=
  if countyOrHigherCommittee && listedAppointment && duringRecess && lawfullySelected then
    some .directorsMeetingAtStandingCommitteePlenary
  else none

theorem article5_recessChangesArrangement :
    article5Arrangement true true true true = some .directorsMeetingAtStandingCommitteePlenary ∧
    article5Arrangement true true false true = none := by decide

example : article5Arrangement true true true true =
    some .directorsMeetingAtStandingCommitteePlenary := by decide
example : article5Arrangement true true true false = none := by decide

/- 原文
第九条　宣誓仪式根据情况，可以采取单独宣誓或者集体宣誓的形式。单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。集体宣誓时，由一人领誓，领誓人左手抚按《中华人民共和国宪法》，右手举拳，领诵誓词；其他宣誓人整齐排列，右手举拳，跟诵誓词。诵读誓词后，宣誓人自报姓名。
宣誓场所应当庄重、严肃，悬挂中华人民共和国国旗或者国徽。宣誓仪式应当奏唱中华人民共和国国歌。
负责组织宣誓仪式的机关，可以根据本办法并结合实际情况，对宣誓的具体事项作出规定。
-/

/- 宣誓场所布置及国歌。就场所庄重严肃、悬挂国旗或国徽及奏唱国歌建模 -/
def article9Venue (solemn nationalFlag nationalEmblem anthemPerformed : Bool) : Bool :=
  solemn && (nationalFlag || nationalEmblem) && anthemPerformed

theorem article9_emblemSufficesForDisplay :
    article9Venue true false true true = true ∧
    article9Venue true false false true = false := by decide

example : article9Venue true true false true = true := by decide
example : article9Venue true true true false = false := by decide

end LocalLaw.«吉林省».«本级».«吉林省组织实施宪法宣誓制度办法»
