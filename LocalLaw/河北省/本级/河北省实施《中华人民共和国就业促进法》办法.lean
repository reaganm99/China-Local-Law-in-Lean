import Std

/- 《河北省实施《中华人民共和国就业促进法》办法》
河北省人民代表大会常务委员会 · 索引公布日 2009-11-28
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
-/

namespace LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国就业促进法》办法»

/- 原文
第四十四条　县级以上人民政府及其有关部门应当按照有关规定，对就业困难人员采取以下就业扶持措施：
（一）提供公共就业服务；
（二）对吸纳就业困难人员就业的用人单位按规定给予岗位补贴和社会保险补贴；
（三）优先安排到公益性岗位就业；
（四）对自主创业的，提供创业服务、小额担保贷款服务和贷款贴息，以及有关税收优惠和减免行政事业性收费；
（五）对灵活就业并办理就业登记手续、参加社会保险的，给予社会保险补贴。
-/

/- 第五项灵活就业社会保险补贴。对就业困难人员，核对灵活就业、办理就业登记和参加社会保险 -/
def flexibleEmploymentSubsidy (hardship flexible registered insured : Bool) : Bool :=
  hardship && flexible && registered && insured

theorem flexibleEmploymentSubsidyFactors (hardship flexible registered insured : Bool) :
    flexibleEmploymentSubsidy hardship flexible registered insured = true ↔
      hardship = true ∧ flexible = true ∧ registered = true ∧ insured = true := by
  cases hardship <;> cases flexible <;> cases registered <;> cases insured <;> decide

example : flexibleEmploymentSubsidy true true true true = true := by decide
example : flexibleEmploymentSubsidy true true false true = false := by decide
example : flexibleEmploymentSubsidy true true true false = false := by decide

/- 原文
第四十五条　下列公益性岗位应当优先安排符合岗位要求的就业困难人员就业：
（一）县级以上人民政府及其有关部门投资建设的市政公用设施和其他建设项目适合安排就业困难人员就业的岗位；
（二）县级以上人民政府及其有关部门组织进行的社会公益活动提供的服务岗位；
（三）机关、团体、事业单位的工勤服务岗位。
就业困难人员在前款规定的岗位就业后，依照国家和本省有关规定享受岗位补贴和社会保险补贴。
-/

/- 第一款公益性岗位优先安排。列举岗位包括适合安排的政府投资建设项目岗位、政府组织的公益活动服务岗位和机关团体事业单位工勤服务岗位 -/
def priorityPlacement
    (hardship qualified suitableInvestmentPost publicActivityPost institutionalServicePost : Bool) :
    Bool :=
  hardship && qualified && (suitableInvestmentPost || publicActivityPost || institutionalServicePost)

theorem priorityForListedPublicServicePost
    (suitableInvestmentPost publicActivityPost institutionalServicePost : Bool) :
    priorityPlacement true true suitableInvestmentPost publicActivityPost institutionalServicePost =
      true ↔
    suitableInvestmentPost = true ∨ publicActivityPost = true ∨
      institutionalServicePost = true := by
  cases suitableInvestmentPost <;> cases publicActivityPost <;>
    cases institutionalServicePost <;> decide

example : priorityPlacement true true false true false = true := by decide
example : priorityPlacement true false false true false = false := by decide
example : priorityPlacement true true false false false = false := by decide

end LocalLaw.«河北省».«本级».«河北省实施《中华人民共和国就业促进法》办法»
