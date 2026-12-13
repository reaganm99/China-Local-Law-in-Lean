import Std

/- 《重庆市民兵预备役工作条例》
重庆市人民代表大会常务委员会 · 索引公布日 2026-07-30，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05acda9da5ccc
-/

namespace LocalLaw.«重庆市».«本级».«重庆市民兵预备役工作条例»

/- 原文
第一条　为加强全市民兵组织建设和预备役人员工作，根据《中华人民共和国预备役人员法》、《民兵工作条例》等法律、行政法规，结合本市实际，制定本条例。
-/

/- 目的条款。加强民兵组织建设与预备役人员工作是立法目的。 -/
def ordinancePurpose (organization personnelWork : Bool) : Bool :=
  organization && personnelWork

theorem ordinancePurpose_criterion (organization personnelWork : Bool) :
    ordinancePurpose organization personnelWork = (organization && personnelWork) := rfl

example : ordinancePurpose true true = true := rfl
example : ordinancePurpose true false = false := rfl

/- 原文
第五条　重庆警备区和各区县（自治县）人民武装部是本地区的军事领导指挥机关兼同级人民政府的兵役机关，在上级军事机关和同级人民政府的领导下，负责本行政区域的民兵、预备役工作。
乡（镇）、街道办事处和企业事业单位人民武装部负责本区域、本单位的民兵、预备役工作。
未设立人民武装部的企业事业单位，应当确定相关机构或指定专人负责本单位的民兵、预备役工作。
-/

/- 单位指定职责承担者。未设人民武装部的企事业单位可确定相关机构或指定专人负责本单位相关工作。 -/
def internalAssignment (designatedOffice designatedPerson : Bool) : Bool :=
  designatedOffice || designatedPerson

theorem internalAssignment_criterion (designatedOffice designatedPerson : Bool) :
    internalAssignment designatedOffice designatedPerson = (designatedOffice || designatedPerson) := rfl

example : internalAssignment true false = true := rfl
example : internalAssignment false false = false := rfl

/- 原文
第六条　基层人民武装部和企事业单位及其有关人员，在民兵、预备役工作中做出显著成绩的，由区县（自治县）人民政府或者军事领导指挥机关给予表彰或奖励；对做出特殊贡献的人员，按国家和本市的有关规定，给予记功、晋级或者授予荣誉称号以及其他奖励。
对在战备值勤和军事训练中受伤、致残、牺牲的民兵、预备役人员，按照国家和本市有关规定给予优待和抚恤。
-/

/- 表彰主体。显著成绩由区县政府或者军事领导指挥机关给予表彰或奖励。 -/
def commendationAuthority (countyGovernment militaryAuthority : Bool) : Bool :=
  countyGovernment || militaryAuthority

theorem commendationAuthority_criterion (countyGovernment militaryAuthority : Bool) :
    commendationAuthority countyGovernment militaryAuthority = (countyGovernment || militaryAuthority) := rfl

example : commendationAuthority true false = true := rfl
example : commendationAuthority false false = false := rfl

/- 原文
第二十五条　民兵工作经费由下列费用组成：
（一）市人民政府安排的民兵事业费；
（二）国家安排的民兵军事训练经费以及区县（自治县）人民政府对民兵的补助经费；
（三）区县（自治县）军事领导指挥机关及民兵的基础设施、训练基地建设、维修、管理费用；
（四）县级以上民兵武器装备仓库建设、维修、管理费用；
（五）财政专项补贴。
预备役人员工作所需经费，按照有关规定列入财政预算。
-/

/- 财政预算范围。预备役人员工作所需经费按有关规定列入财政预算。 -/
def reserveBudgetScope (reserveWork necessaryExpense : Bool) : Bool :=
  reserveWork && necessaryExpense

theorem reserveBudgetScope_criterion (reserveWork necessaryExpense : Bool) :
    reserveBudgetScope reserveWork necessaryExpense = (reserveWork && necessaryExpense) := rfl

example : reserveBudgetScope true true = true := rfl
example : reserveBudgetScope false true = false := rfl

/- 原文
第二十六条　各级人民政府保障民兵、预备役工作的必要经费，民兵、预备役工作经费的增长应当与民兵、预备役建设发展需求和本市经济发展水平相适应。
县级以上人民政府应当将同级军事领导指挥机关民兵的基础设施、训练基地和武器装备仓库建设、维修、管理费用以及国家和市规定的其他费用列入年度财政预算。
-/

/- 经费增长协调要求。经费增长应同时适应工作建设发展需求及本市经济发展水平。 -/
def budgetGrowthCriteria (matchesNeeds matchesEconomy : Bool) : Bool :=
  matchesNeeds && matchesEconomy

theorem budgetGrowthCriteria_criterion (matchesNeeds matchesEconomy : Bool) :
    budgetGrowthCriteria matchesNeeds matchesEconomy = (matchesNeeds && matchesEconomy) := rfl

example : budgetGrowthCriteria true true = true := rfl
example : budgetGrowthCriteria true false = false := rfl

/- 原文
第二十七条　民兵军事训练补助经费按当年下达的民兵军事训练任务所需经费执行。
各乡（镇）、街道办事处用于开展基层民兵工作的经费，纳入财政预算。
国家机关、人民团体、企业事业单位人民武装工作经费由所在单位解决。
-/

/- 单位经费承担。国家机关、人民团体及企事业单位的相关工作经费由所在单位解决。 -/
def unitFunding (listedEmployer fundedByEmployer : Bool) : Bool :=
  listedEmployer && fundedByEmployer

theorem unitFunding_criterion (listedEmployer fundedByEmployer : Bool) :
    unitFunding listedEmployer fundedByEmployer = (listedEmployer && fundedByEmployer) := rfl

example : unitFunding true true = true := rfl
example : unitFunding false true = false := rfl

/- 原文
第二十九条　民兵参加军事训练，是国家机关、团体、企业事业单位职工的，参加军事训练期间原享受的工资、奖金和福利待遇不变，由原单位照常发给，其伙食补助和往返差旅费由原单位按规定报销；其他人员，由区县（自治县）人民政府给予误工补贴。
本市依法保障预备役人员参战、参加军事训练、担负战备勤务、执行非战争军事行动任务期间的待遇。
-/

/- 职工工资福利。职工参训期间由原单位按原待遇发放工资、奖金和福利。 -/
def employeeBenefits (salaryContinued bonusContinued benefitsContinued : Bool) : Bool :=
  salaryContinued && bonusContinued && benefitsContinued

theorem employeeBenefits_criterion (salaryContinued bonusContinued benefitsContinued : Bool) :
    employeeBenefits salaryContinued bonusContinued benefitsContinued = (salaryContinued && bonusContinued && benefitsContinued) := rfl

example : employeeBenefits true true true = true := rfl
example : employeeBenefits false true true = false := rfl

/- 原文
第三十七条　对处罚决定不服的单位和个人，可依法申请行政复议或者向人民法院提起诉讼，逾期既不申请复议也不提起诉讼又不履行处罚决定的，作出处罚决定的机关可申请有管辖权的人民法院强制执行。
-/

/- 申请强制执行。逾期未复议、未起诉且未履行，处罚机关可向有管辖权法院申请强制执行。 -/
def enforcementApplication (periodExpired noReview noSuit noCompliance : Bool) : Bool :=
  periodExpired && noReview && noSuit && noCompliance

theorem enforcementApplication_criterion (periodExpired noReview noSuit noCompliance : Bool) :
    enforcementApplication periodExpired noReview noSuit noCompliance = (periodExpired && noReview && noSuit && noCompliance) := rfl

example : enforcementApplication true true true true = true := rfl
example : enforcementApplication false true true true = false := rfl

end LocalLaw.«重庆市».«本级».«重庆市民兵预备役工作条例»
