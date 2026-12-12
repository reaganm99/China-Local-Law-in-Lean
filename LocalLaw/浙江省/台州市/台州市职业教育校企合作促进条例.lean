import Std

/- 《台州市职业教育校企合作促进条例》
台州市人民代表大会常务委员会 · 索引公布日 2023-10-13，施行日 2024-01-01
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e2eb723bef
-/

namespace LocalLaw.«浙江省».«台州市».«台州市职业教育校企合作促进条例»

/- 原文
第九条　职业院校和企业可以根据就业市场需求和产业发展方向，在人才培养、技术创新、就业创业、社会服务、文化传承等方面，开展以下合作：
（一）合作举办混合所有制的职业教育机构，共同组建产教联盟、产业学院等产教融合平台；
（二）联合开展教育教学改革，加强学科建设，合作设置专业，动态调整课程体系，共同研制教学标准；
（三）共建技术攻关与创新平台，联合开展科技攻关、技术服务、产品研发、成果转化；
（四）合作开展学徒制、订单式人才培养，联合招收学员，实行校企双主体育人；
（五）共建学生实习实训基地，联合开展实习实训、岗位体验、就业实践；
（六）联合实施技能人才继续教育和培训；
（七）共建教师实践流动站、“双师型”教师培养培训基地等，联合开展职业教育教师培养培训和教学创新团队建设，建立完善产业教授制度、工匠之师制度；
（八）组织开展职业技能竞赛、优秀企业文化传承和社会服务等活动；
（九）设立或者捐赠职业教育奖励基金、职业教育奖学金和助学金等；
（十）联合推进职业教育国际合作，培养国际化技术技能人才；
（十一）依法开展的其他合作。
-/

/- 职业院校和企业开展校企合作。模型区分条文列举的合作方式与依法开展的其他合作，并检验就业市场需求与产业发展方向 -/
inductive SchoolEnterpriseActivity where
  | listed
  | other

def permittedSchoolEnterpriseCooperation (activity : SchoolEnterpriseActivity)
    (marketDemand industryDirection lawful : Prop) : Prop :=
  marketDemand ∧ industryDirection ∧
    match activity with
    | .listed => True
    | .other => lawful

theorem unlistedCooperationRequiresLegalBasis (marketDemand industryDirection lawful : Prop)
    (h : permittedSchoolEnterpriseCooperation .other marketDemand industryDirection lawful) :
    lawful := h.2.2

example : permittedSchoolEnterpriseCooperation .other True True True :=
  ⟨trivial, trivial, trivial⟩

example : ¬ permittedSchoolEnterpriseCooperation .other True True False :=
  fun h => h.2.2

/- 原文
第十七条　职业院校开展校企合作所得收入，可以用于改善办学条件和激励教师等参与校企合作。所得收入应当统一纳入学校财务核算和管理，符合有关规定的，可以将收入的一定比例核定为绩效工资增量，用于激励教职工。
职业院校的教职工在校企合作中合法取得的企业兼职报酬和科技成果转化奖励收入不纳入绩效工资总量。
-/

/- 职业院校校企合作收入中的绩效工资核定与教职工收入排除。模型分别识别纳入学校财务核算管理且符合规定的合作收入，以及教职工合法取得的两类排除收入 -/
def maySetSchoolPerformanceIncrement (accounted eligible : Prop) : Prop :=
  accounted ∧ eligible

inductive CooperationStaffIncome where
  | enterprisePartTime
  | commercializationAward
  | other

def excludedFromPerformanceTotal (income : CooperationStaffIncome) (lawful : Prop) : Prop :=
  lawful ∧
    match income with
    | .enterprisePartTime | .commercializationAward => True
    | .other => False

theorem schoolIncrementAndStaffExclusions (accounted eligible lawful : Prop)
    (increment : maySetSchoolPerformanceIncrement accounted eligible) (hLawful : lawful) :
    accounted ∧ excludedFromPerformanceTotal .enterprisePartTime lawful ∧
      excludedFromPerformanceTotal .commercializationAward lawful :=
  ⟨increment.1, ⟨hLawful, trivial⟩, ⟨hLawful, trivial⟩⟩

example : excludedFromPerformanceTotal .commercializationAward True :=
  ⟨trivial, trivial⟩

example : ¬ excludedFromPerformanceTotal .enterprisePartTime False :=
  fun h => h.1

example : ¬ maySetSchoolPerformanceIncrement True False :=
  fun h => h.2

end LocalLaw.«浙江省».«台州市».«台州市职业教育校企合作促进条例»
