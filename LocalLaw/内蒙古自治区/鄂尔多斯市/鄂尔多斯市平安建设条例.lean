import Std

/- 《鄂尔多斯市平安建设条例》
鄂尔多斯市人民代表大会常务委员会 · 索引公布日 2024-10-10，施行日 2024-12-01
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ae02a1f60877
-/

namespace LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市平安建设条例»

/- 原文
第二十二条　国家机关、人民团体、企业事业单位、社会组织、基层群众性自治组织、学校、家庭应当各负其责、相互配合，依法做好未成年人保护工作，建立健全家庭保护、学校保护、社会保护、网络保护、政府保护、司法保护相结合的综合保护体系，对未成年人的不良行为和严重不良行为及时进行分级预防、干预和矫治。
-/

/- 保护主体及协作。列举主体共同承担依法配合的未成年人保护工作 -/
inductive Participant where
  | stateOrgan | peoplesOrganization | enterpriseOrInstitution | socialOrganization
  | grassrootsAutonomousOrganization | school | family | other
  deriving DecidableEq

def listedParticipant : Participant → Bool
  | .other => false
  | _ => true

def coordinationApplies (first second : Participant) (minorProtectionWork : Bool) : Bool :=
  listedParticipant first && listedParticipant second && minorProtectionWork

theorem coordination_applies_to_listed_participants
    (first second : Participant)
    (hFirst : listedParticipant first = true)
    (hSecond : listedParticipant second = true) :
    coordinationApplies first second true = true := by
  simp [coordinationApplies, hFirst, hSecond]

example : coordinationApplies .school .family true = true := by decide
example : coordinationApplies .school .family false = false := by decide

/- 原文
第四十五条　行政复议机关、监察委员会、人民法院、人民检察院、公安机关发现有关部门和单位在平安建设工作中存在突出问题或者重大风险隐患的，应当依法提出行政复议建议书、监察建议、司法建议、检察建议、公安提示函，有关部门和单位应当及时研究处理并反馈处理情况。
-/

/- 接到意见后的处理及反馈。收到依法提出的所列文书后，有关部门和单位应当及时研究处理并反馈处理情况 -/
def recommendationFollowup (issuedToRelevantBody : Bool)
    (timelyConsideredAndHandled feedbackProvided : Bool) : Bool :=
  !issuedToRelevantBody || (timelyConsideredAndHandled && feedbackProvided)

theorem written_recommendation_requires_handling_and_feedback
    (timelyConsideredAndHandled feedbackProvided : Bool) :
    recommendationFollowup true timelyConsideredAndHandled feedbackProvided = true ↔
      timelyConsideredAndHandled = true ∧ feedbackProvided = true := by
  cases timelyConsideredAndHandled <;> cases feedbackProvided <;>
    decide

example : recommendationFollowup true true true = true := by decide
example : recommendationFollowup true true false = false := by decide

end LocalLaw.«内蒙古自治区».«鄂尔多斯市».«鄂尔多斯市平安建设条例»
