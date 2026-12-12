import Std

/- 《徐州市消防条例》
徐州市人民代表大会常务委员会 · 索引公布日 2023-10-11，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818b6b80c1018b6ef77fc90a88
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市消防条例»

/- 原文
第三十条　消防设施维护保养检测、消防安全评估等消防技术服务机构及其执业人员，应当依法开展社会消防技术服务活动，接受消防救援机构的监督管理。
建设工程消防设计文件技术审查、竣工验收消防查验、消防验收现场评定等消防审验技术服务机构及其从业人员，应当依法开展消防审验技术服务活动，接受住房和城乡建设部门的监督管理。
-/

/- 两类消防技术服务的行业义务。消防技术服务与消防审验技术服务均须依法开展，并按业务类别接受对应部门监督管理。 -/
inductive FireServiceKind where
  | socialTechnical
  | constructionReview

def fireServiceCompliant (kind : FireServiceKind)
    (lawfulWork fireRescueOversight housingConstructionOversight : Bool) : Bool :=
  lawfulWork && (match kind with
    | .socialTechnical => fireRescueOversight
    | .constructionReview => housingConstructionOversight)

theorem otherSupervisorInsufficient (lawful : Bool) :
    fireServiceCompliant .socialTechnical lawful false true = false ∧
    fireServiceCompliant .constructionReview lawful true false = false := by
  cases lawful <;> decide

example : fireServiceCompliant .socialTechnical true true false = true := by decide
example : fireServiceCompliant .constructionReview true true false = false := by decide
example : fireServiceCompliant .constructionReview true false true = true := by decide

/- 原文
第三十四条　符合条件的政府专职消防救援队登记为事业单位法人。政府专职消防救援队应当与国家综合性消防救援队伍实行统一指挥、统一纪律、统一训练、统一荣誉。
建立专职消防队的人民政府应当为消防队队员办理人身意外伤害保险；建立专职消防队的企、事业单位应当为消防队队员办理人身意外伤害保险。
-/

/- 末款专职消防队队员保险。建立专职消防队的人民政府、企业或事业单位须为队员办理人身意外伤害保险。 -/
inductive FullTimeTeamOrganizer where
  | government
  | enterprise
  | publicInstitution
  | other

def accidentInsuranceRequired (organizer : FullTimeTeamOrganizer)
    (establishedTeam : Bool) : Bool :=
  establishedTeam && (match organizer with
    | .government | .enterprise | .publicInstitution => true
    | .other => false)

def memberInsuranceCompliant (organizer : FullTimeTeamOrganizer)
    (establishedTeam insuredMember : Bool) : Bool :=
  !accidentInsuranceRequired organizer establishedTeam || insuredMember

theorem uninsuredMemberViolatesDuty :
    memberInsuranceCompliant .government true false = false ∧
    memberInsuranceCompliant .enterprise true false = false ∧
    memberInsuranceCompliant .publicInstitution true false = false := by decide

example : memberInsuranceCompliant .government true true = true := by decide
example : memberInsuranceCompliant .enterprise true false = false := by decide
example : memberInsuranceCompliant .publicInstitution false false = true := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市消防条例»
