import Std

/- 《安康市暴雨灾害预警与响应规定》
安康市人民代表大会常务委员会 · 索引公布日 2024-01-03，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e544ed4c17426
-/

namespace LocalLaw.«陕西省».«安康市».«安康市暴雨灾害预警与响应规定»

/- 原文
第十七条　学校、幼儿园、托育机构、培训机构应当根据暴雨预警信息提示，采取暂停室外活动、调整教学时间、停课、组织转移等措施，做好安全防护工作。
城乡公共交通主管部门应当根据暴雨预警信息提示，采取班线暂停运行、车辆就近到安全场所暂避、组织乘客转移到安全地带等措施，做好安全防护工作。
旅游景区（点）、露天矿山、地下矿山、尾矿库、建筑施工工地、危险化学品企业等应当严格执行暴雨预警信号相关行业响应措施。
-/

/- 分行业暴雨预警响应。教育托育培训机构和城乡公共交通主管部门依预警提示采取适当防护措施，列举的行业经营单位须严格履行行业响应措施。 -/
inductive RainResponder where
  | educationOrCare | publicTransitAuthority | listedIndustry

def rainResponse (actor : RainResponder) (warningGuidedProtection strictIndustryResponse : Bool) : Bool :=
  match actor with
  | .educationOrCare | .publicTransitAuthority => warningGuidedProtection
  | .listedIndustry => strictIndustryResponse

theorem industryResponseSuffices (protection : Bool) :
    rainResponse .listedIndustry protection true = true := rfl

example : rainResponse .educationOrCare true false = true := by decide
example : rainResponse .publicTransitAuthority false true = false := by decide
example : rainResponse .listedIndustry true false = false := by decide

/- 原文
第十九条　市、县（市、区）人民政府以及承担行政管理职能的开发区管理机构建立健全自然灾害抢险救援资金保障机制和应急物资储备机制，设立应急救援专项资金，保障应急救援所需经费。
-/

/- 抢险救援资金与物资保障。市县级政府和具有行政管理职能的开发区机构，须落实资金保障机制、物资储备机制、应急救援专项资金和所需经费。 -/
def rescueResources (fundingMechanism suppliesReserve dedicatedFund sufficientFunding : Bool) : Bool :=
  fundingMechanism && suppliesReserve && dedicatedFund && sufficientFunding

theorem reserveRequired :
    rescueResources true false true true = false := by decide

example : rescueResources true true true true = true := by decide
example : rescueResources true true true false = false := by decide

end LocalLaw.«陕西省».«安康市».«安康市暴雨灾害预警与响应规定»
