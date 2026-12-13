import Std

/- 《石家庄市人才发展促进条例》
石家庄市人民代表大会常务委员会 · 索引公布日 2018-09-20，施行日 2018-11-01
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a73d542b08bb
-/

namespace LocalLaw.«河北省».«石家庄市».«石家庄市人才发展促进条例»

/- 原文
第十四条　市、县级人民政府应当鼓励高等院校、科研院所和企业自主或者以产学研用合作方式，建设各类研发机构。对认定为市级以上的重点实验室、技术创新中心和企业技术中心等研发机构，按照规定给予奖励；新建的院士工作站、博士后科研工作站和博士后科研流动站，经认定后按照规定给予资助。
科技、工信等相关部门应当建立研发机构与企业对接交流机制，促进科研成果及时转化。
-/

/- 研发机构奖励和科研工作站资助。市级以上认定的研发机构依规定获奖励，指定类型工作站或流动站须新建且经认定方依规定获资助 -/
def researchIncentives (researchBody municipalOrHigherRecognition eligibleStation
    newlyEstablished stationRecognized : Bool) : Bool × Bool :=
  (researchBody && municipalOrHigherRecognition,
    eligibleStation && newlyEstablished && stationRecognized)

theorem stationFundingNeedsNewAndRecognized
    (researchBody municipalOrHigherRecognition eligibleStation newlyEstablished stationRecognized : Bool)
    (h : (researchIncentives researchBody municipalOrHigherRecognition eligibleStation
      newlyEstablished stationRecognized).2 = true) :
    newlyEstablished = true ∧ stationRecognized = true := by
  cases newlyEstablished <;> cases stationRecognized <;> simp_all [researchIncentives]

example : researchIncentives false false true true true = (false, true) := by decide
example : researchIncentives true true true false true = (true, false) := by decide
example : researchIncentives true false true true false = (false, false) := by decide

/- 原文
第三十九条　市、县级住房和城乡建设部门在筹建保障房时应当考虑人才住房需求，为人才安居提供便利；鼓励各县（市、区）采取新建、购买、租赁和商品房配建、支持用人单位筹建等方式建设人才公寓。
引进的人才在本市就业创业的，按照规定给予购房补贴或者租房补助。对引进的高层次人才和产业急需特殊人才，按照规定给予安家费补助。
-/

/- 引进人才住房补助和安家费。引进人才在本市就业或创业的，依规定享有购房或租房补助。引进的高层次人才或产业急需特殊人才依规定享有安家费补助 -/
def talentHousingSupport (recruited locallyEmployed locallyStartingBusiness
    highLevel urgentlyNeeded : Bool) : Bool × Bool :=
  (recruited && (locallyEmployed || locallyStartingBusiness),
    recruited && (highLevel || urgentlyNeeded))

theorem settlingAllowanceNeedsRecruitmentAndCategory
    (recruited locallyEmployed locallyStartingBusiness highLevel urgentlyNeeded : Bool)
    (h : (talentHousingSupport recruited locallyEmployed locallyStartingBusiness
      highLevel urgentlyNeeded).2 = true) :
    recruited = true ∧ (highLevel = true ∨ urgentlyNeeded = true) := by
  simpa [talentHousingSupport] using h

example : talentHousingSupport true false true false false = (true, false) := by decide
example : talentHousingSupport true true false false true = (true, true) := by decide
example : talentHousingSupport false true true true true = (false, false) := by decide

end LocalLaw.«河北省».«石家庄市».«石家庄市人才发展促进条例»
