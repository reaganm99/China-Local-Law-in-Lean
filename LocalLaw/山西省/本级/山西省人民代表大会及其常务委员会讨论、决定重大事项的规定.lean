import Std

/- 《山西省人民代表大会及其常务委员会讨论、决定重大事项的规定》
山西省人民代表大会常务委员会 · 索引公布日 2017-09-29，施行日 2017-09-29
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b2c0494f
-/

namespace LocalLaw.«山西省».«本级».«山西省人民代表大会及其常务委员会讨论、决定重大事项的规定»

/- 原文
第八条　省人民代表大会主席团、常务委员会、各专门委员会，省人民政府、省高级人民法院、省人民检察院，省人民代表大会代表十人以上联名或者一个以上代表团，可以向省人民代表大会提出属于其职权范围内的重大事项的议案或者报告。
常务委员会主任会议、各专门委员会，省人民政府、省高级人民法院、省人民检察院，常务委员会组成人员五人以上联名可以向常务委员会提出属于其职权范围内的重大事项的议案或者报告。
-/

/- 代表和常委会组成人员联名提出重大事项议案或者报告。人大代表十人联名、常委会组成人员五人联名，事项须分别属于接收机关职权范围。 -/
def assemblyJointSubmission (withinPower : Bool) (representatives : Nat) : Bool :=
  withinPower && decide (10 ≤ representatives)

def committeeJointSubmission (withinPower : Bool) (members : Nat) : Bool :=
  withinPower && decide (5 ≤ members)

theorem five_members_may_submit : committeeJointSubmission true 5 = true := by decide

example : assemblyJointSubmission true 10 = true := by decide
example : assemblyJointSubmission true 9 = false := by decide
example : committeeJointSubmission true 4 = false := by decide
example : committeeJointSubmission false 5 = false := by decide

/- 原文
第九条　提请省人民代表大会或者常务委员会讨论、决定的重大事项的议案或者报告，应当包括以下主要内容：
（一）基本情况；
（二）有关的法律、法规、规章和政策依据；
（三）有关的决策方案及其说明；
（四）有关的统计数据、调查分析等资料。
-/

/- 重大事项议案或者报告的主要内容。主要内容包括基本情况、有关法律政策等依据、决策方案及说明、统计数据与调查分析等资料。 -/
def hasRequiredContent (background basis proposal materials : Bool) : Bool :=
  background && basis && proposal && materials

theorem missing_materials_fails (background basis proposal : Bool) :
    hasRequiredContent background basis proposal false = false := by
  cases background <;> cases basis <;> cases proposal <;> decide

example : hasRequiredContent true true true true = true := by decide
example : hasRequiredContent true false true true = false := by decide

/- 原文
第十一条　省人民代表大会及其常务委员会对专业性、技术性较强的重大事项，应当组织专家、专业机构进行论证和评估；对社会关注度高的重大事项，应当公开相关信息、进行解释说明，可以通过网络、报刊等媒体向社会公开征求意见。
-/

/- 重大事项的论证、评估和公开说明。专业性或技术性较强的重大事项触发专家、专业机构论证评估，社会关注度高的重大事项触发公开信息及解释说明。 -/
def majorMatterDuties (specialized highPublicAttention : Bool) : Bool × Bool :=
  (specialized, highPublicAttention)

def satisfiesMajorMatterDuties (specialized highPublicAttention evaluated explained : Bool) :
    Bool :=
  let duties := majorMatterDuties specialized highPublicAttention
  (!duties.1 || evaluated) && (!duties.2 || explained)

theorem both_duties_apply (evaluated explained : Bool) :
    satisfiesMajorMatterDuties true true evaluated explained = (evaluated && explained) := by
  rfl

example : satisfiesMajorMatterDuties false true false true = true := by decide
example : satisfiesMajorMatterDuties true true true false = false := by decide

end LocalLaw.«山西省».«本级».«山西省人民代表大会及其常务委员会讨论、决定重大事项的规定»
