import Std

/- 《新疆维吾尔自治区大气污染防治条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2018-11-30，施行日 2019-01-01
https://flk.npc.gov.cn/detail?id=2c90e5ba67fb093a01681222b847010b
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区大气污染防治条例»

/- 原文
第十四条　对超过重点大气污染物排放总量控制指标或者未完成国家和自治区下达的大气环境质量改善目标的地区，自治区人民政府生态环境主管部门暂停审批该区域内新增重点大气污染物建设项目的环境影响评价文件。
-/

/- 新增重点大气污染物建设项目环境影响评价文件的审批。地区超过总量控制指标或者未完成下达的改善目标时暂停审批。 -/
def suspendApproval (exceedsControl meetsTarget : Bool) : Bool :=
  exceedsControl || !meetsTarget

theorem exceedanceTriggersSuspension : suspendApproval true true = true := by decide

example : suspendApproval false false = true := by decide
example : suspendApproval false true = false := by decide

/- 原文
第二十条　任何单位和个人有权对污染大气环境的行为，向县级以上人民政府生态环境主管部门或者其他负有大气环境保护监督管理职责的部门举报、投诉。
县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的部门，应当公布举报、投诉方式。举报、投诉的违法行为属于本部门职责范围的，应当及时核实、处理，并答复实名举报、投诉人；不属于本部门职责范围的，应当及时移交有权处理的部门，并告知实名举报、投诉人。
-/

/- 举报投诉的职责分流及实名反馈。范围内核实处理并答复实名举报投诉人，范围外及时移交并告知实名举报投诉人。 -/
inductive ComplaintAction where
  | verifyAndHandle | reply | transfer | notify
  deriving DecidableEq

def complaintActions (withinDuties named : Bool) : List ComplaintAction :=
  if withinDuties then
    if named then [.verifyAndHandle, .reply] else [.verifyAndHandle]
  else
    if named then [.transfer, .notify] else [.transfer]

theorem namedOutsideComplaintIsReferred :
    complaintActions false true = [.transfer, .notify] := by decide

example : complaintActions true true = [.verifyAndHandle, .reply] := by decide
example : ComplaintAction.notify ∉ complaintActions false false := by decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区大气污染防治条例»
