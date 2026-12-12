import Std

/- 《浙江省科学技术进步条例》
浙江省人民代表大会常务委员会 · 索引公布日 2023-09-28，施行日 2023-12-01
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b37a254631c3a
-/

namespace LocalLaw.«浙江省».«本级».«浙江省科学技术进步条例»

/- 原文
第十五条　省人民政府设立自然科学基金，资助开展基础研究、应用基础研究和前沿技术研究，支持科学技术人才培养和团队建设，增强原始创新能力和关键核心技术供给能力。
设区的市人民政府、有条件的县（市、区）人民政府以及企业、行业协会等社会力量可以按照规定与省自然科学基金联合出资设立有关基金。
-/

/- 第二款联合设立基金。设区的市政府、有条件的县级政府或所列社会力量，依规定与省自然科学基金联合出资，可以设立有关基金 -/
inductive JointFundApplicant where
  | prefectureCity
  | county (qualified : Bool)
  | socialParticipant

def jointFundEligible (applicant : JointFundApplicant)
    (followsRules cofundsWithProvince : Bool) : Bool :=
  let qualifies := match applicant with
    | .prefectureCity | .socialParticipant => true
    | .county qualified => qualified
  qualifies && followsRules && cofundsWithProvince

theorem countyEligibilityControlsJointFund (qualified : Bool) :
    jointFundEligible (.county qualified) true true = qualified := by
  cases qualified <;> rfl

example : jointFundEligible .prefectureCity true true = true := rfl
example : jointFundEligible (.county false) true true = false := rfl
example : jointFundEligible .socialParticipant true false = false := rfl

/- 原文
第二十一条　利用财政性资金设立的应用类科技计划项目，应当在立项时约定项目承担者的科技成果转化义务和转化期限。项目承担者在约定期限内未实施转化且无正当理由的，项目主管部门可以将科技成果在技术市场信息网络等平台上予以发布，并可以按照有关规定以有偿或者无偿的方式许可他人实施。具体办法由省科学技术主管部门会同省有关部门制定。
-/

/- 主管部门发布转化成果的权限。财政性资金设立的应用类项目，承担者未在约定期限内实施转化且无正当理由时，主管部门可以发布成果 -/
def transferPublicationPermitted (fiscallyFunded appliedProject missedTransferDeadline
    justified : Bool) : Bool :=
  fiscallyFunded && appliedProject && missedTransferDeadline && !justified

theorem justificationBlocksPublication (fiscallyFunded appliedProject
    missedTransferDeadline : Bool) :
    transferPublicationPermitted fiscallyFunded appliedProject missedTransferDeadline true =
      false := by
  simp [transferPublicationPermitted]

example : transferPublicationPermitted true true true false = true := rfl
example : transferPublicationPermitted true true true true = false := rfl
example : transferPublicationPermitted true false true false = false := rfl

end LocalLaw.«浙江省».«本级».«浙江省科学技术进步条例»
