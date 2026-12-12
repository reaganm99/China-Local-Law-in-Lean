import Std

/- 《广西壮族自治区防震减灾条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2018-09-30，施行日 2018-09-30
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb137234a5d8b
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区防震减灾条例»

/- 原文
第十二条　防震减灾规划报送本级人民政府审批前，地震工作主管部门应当征求有关部门、单位、专家和社会公众的意见。
防震减灾规划报送审批文件中应当附具意见采纳情况及理由。
-/

/- 规划报批的征求意见和附件要求。报批前征求有关部门、单位、专家和社会公众意见，报批文件应附意见采纳情况及理由。 -/
def planningSubmissionReady (departments entities experts publicConsulted adoption reasons : Bool) : Bool :=
  departments && entities && experts && publicConsulted && adoption && reasons

theorem consultationWithoutReasonsIsInsufficient (departments entities experts publicConsulted adoption : Bool) :
    planningSubmissionReady departments entities experts publicConsulted adoption false = false := by
  simp [planningSubmissionReady]

example : planningSubmissionReady true true true true true true = true := by decide
example : planningSubmissionReady true true true false true true = false := by decide

/- 原文
第三十五条　各级人民政府应当制定本行政区域的地震应急预案，报上一级人民政府地震工作主管部门备案。南宁市地震应急预案，应当同时报国务院地震工作主管部门备案。
各级人民政府以及法律、法规规定应当制定地震应急预案的部门和单位，应当根据实际情况适时修订地震应急预案。经修订的地震应急预案应当按照原程序报送备案。
-/

/- 第一款，各级人民政府地震应急预案备案。向上一级人民政府地震工作主管部门备案，南宁市的预案同时向国务院地震工作主管部门备案。 -/
def earthquakePlanFiled (isNanning upperDepartmentFiled stateCouncilDepartmentFiled : Bool) : Bool :=
  upperDepartmentFiled && (!isNanning || stateCouncilDepartmentFiled)

theorem nanningNeedsBothFilings (upper national : Bool) :
    earthquakePlanFiled true upper national = true ↔ upper = true ∧ national = true := by
  simp [earthquakePlanFiled]

example : earthquakePlanFiled true true true = true := by decide
example : earthquakePlanFiled true true false = false := by decide
example : earthquakePlanFiled false true false = true := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区防震减灾条例»
