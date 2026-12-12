import Std

/- 《宿迁市城市绿地保护条例》
宿迁市人民代表大会常务委员会 · 索引公布日 2016-10-10
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4be650593
-/

namespace LocalLaw.«江苏省».«宿迁市».«宿迁市城市绿地保护条例»

/- 原文
第十四条　永久保护绿地的性质和用途不得改变，因国家重大工程建设项目确需改变其性质或者用途的，由市、县人民政府提出议案，提请本级人民代表大会常务委员会批准。
除因城市总体规划调整外，重点保护绿地的性质和用途不得改变。
因重要市政基础设施、公共设施建设项目需要改变一般保护绿地的性质或者用途的，由市、县规划行政主管部门会同同级绿化行政主管部门提出方案，报本级人民政府批准。
-/

/- 第一款永久保护绿地。因国家重大工程确需变更的，须由相应的市、县人民政府提出议案并经本级人大常委会批准 -/
def permanentChangeException (necessaryMajorNationalProject governmentProposal standingCommitteeApproval : Bool) : Bool :=
  necessaryMajorNationalProject && governmentProposal && standingCommitteeApproval

theorem permanentChangeFailsWithoutApproval (necessaryMajorNationalProject governmentProposal : Bool) :
    permanentChangeException necessaryMajorNationalProject governmentProposal false = false := by
  cases necessaryMajorNationalProject <;> cases governmentProposal <;> decide

example : permanentChangeException true true true = true := by decide
example : permanentChangeException true false true = false := by decide

/- 原文
第二十四条　居住区内的树木生长严重影响居民采光、通风或者安全，居民提出修剪申请的，养护主体应当按照相关技术规范组织修剪。
-/

/- 居住区树木修剪申请。居住区树木严重影响采光、通风或安全且居民提出申请时，养护主体应当按相关技术规范组织修剪 -/
def pruningDuty (residentialTree severeLighting severeVentilation severeSafety residentApplication : Bool) : Bool :=
  residentialTree && (severeLighting || severeVentilation || severeSafety) && residentApplication

theorem pruningDutyRequiresResidentApplication (residentialTree lighting ventilation safety : Bool) :
    pruningDuty residentialTree lighting ventilation safety false = false := by
  simp [pruningDuty]

example : pruningDuty true false true false true = true := by decide
example : pruningDuty true false false false true = false := by decide

end LocalLaw.«江苏省».«宿迁市».«宿迁市城市绿地保护条例»
