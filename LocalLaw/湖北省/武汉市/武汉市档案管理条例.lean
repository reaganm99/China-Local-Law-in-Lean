import Std

/- 《武汉市档案管理条例》
武汉市人民代表大会常务委员会 · 索引公布日 2019-08-14，施行日 2019-08-14
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbbe8304242f
-/

namespace LocalLaw.«湖北省».«武汉市».«武汉市档案管理条例»

/- 原文
第七条　从事档案工作的人员，应经档案专业培训考核，取得岗位资格证书。
档案工作人员变动时，应按有关规定办理交接手续。
从事档案整理、评估、咨询等中介服务的机构，应当报档案行政管理部门备案。
-/

/- 档案工作人员的岗位条件及变动交接。从事档案工作须经档案专业培训考核并取得岗位资格证书；工作人员变动时须按规定办理交接。 -/
def staffRequirementsMet (professionalAssessment certified staffChanged handoverCompleted : Bool) : Bool :=
  professionalAssessment && certified && (!staffChanged || handoverCompleted)

theorem certifiedStaffRequirements (professionalAssessment staffChanged handoverCompleted : Bool) :
    staffRequirementsMet professionalAssessment true staffChanged handoverCompleted =
      (professionalAssessment && (!staffChanged || handoverCompleted)) := by
  cases professionalAssessment <;> rfl

example : staffRequirementsMet true true true true = true := by decide
example : staffRequirementsMet true true true false = false := by decide
example : staffRequirementsMet true true false false = true := by decide
example : staffRequirementsMet false true false false = false := by decide

/- 原文
第二十一条　中华人民共和国公民和组织，持有介绍信或工作证，身份 证等合法证明，可以利用已开放的档案。
外国人或者外国组织利用已开放的档案，须经市有关主管部门介绍以及保存该档案的档 案馆同意。
机关、团体、企业事业单位和其他组织及中国公民利用档案馆保存的未开放的档案，须 经保存该档案的档案馆同意，必要时还须经有关的档案行政管理部门同意。
-/

/- 档案开放状态与不同利用主体的条件。境内公民和组织利用已开放档案可凭合法证明；外国人或外国组织利用已开放档案须有市有关主管部门介绍及保管档案馆同意。条文所列境内主体利用未开放档案须经保管档案馆同意，必要时须再获有关档案行政管理部门同意。 -/
inductive AccessRoute where
  | domesticOpen
  | foreignOpen
  | domesticUnopened

def accessConditionsMet (route : AccessRoute)
    (lawfulProof municipalIntroduction archiveConsent additionalConsentRequired administrativeConsent : Bool) : Bool :=
  match route with
  | .domesticOpen => lawfulProof
  | .foreignOpen => municipalIntroduction && archiveConsent
  | .domesticUnopened => archiveConsent && (!additionalConsentRequired || administrativeConsent)

theorem unopenedAdditionalApproval (proof introduction administrativeConsent : Bool) :
    accessConditionsMet .domesticUnopened proof introduction true true administrativeConsent =
      administrativeConsent := by rfl

example : accessConditionsMet .domesticOpen true false false false false = true := by decide
example : accessConditionsMet .foreignOpen true true false false false = false := by decide
example : accessConditionsMet .domesticUnopened false false true false false = true := by decide
example : accessConditionsMet .domesticUnopened false false true true false = false := by decide

end LocalLaw.«湖北省».«武汉市».«武汉市档案管理条例»
