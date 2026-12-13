import Std

/- 《衡水市海绵城市建设管理条例》
衡水市人民代表大会常务委员会 · 索引公布日 2025-06-03，施行日 2025-07-01
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
-/

namespace LocalLaw.«河北省».«衡水市».«衡水市海绵城市建设管理条例»

/- 原文
第十八条　建设单位应当将海绵城市设施纳入工程竣工验收，工程竣工验收报告应当写明海绵城市设施建设情况。
海绵城市设施专项验收应当纳入工程建设项目竣工阶段联合验收环节，验收合格后，建设项目方可交付使用。
建设单位应当在竣工验收合格之日起三个月内，将包含海绵城市建设资料在内的工程档案资料报送城建档案管理机构。
-/

/- 第三款档案报送。以竣工验收合格之日为起点，三个月内向城建档案管理机构报送含海绵城市建设资料的工程档案 -/
def archiveSubmissionComplies (withinThreeMonths toCityArchive includesSpongeRecords : Bool) : Bool :=
  withinThreeMonths && toCityArchive && includesSpongeRecords

theorem incompleteArchiveFailsSubmission :
    archiveSubmissionComplies true true false = false := by
  decide

example : archiveSubmissionComplies true true true = true := by decide
example : archiveSubmissionComplies false true true = false := by decide
example : archiveSubmissionComplies true false true = false := by decide

/- 原文
第二十八条　本市对建设项目的建设、勘察、设计、施工、监理、施工图审查、运行维护管理等单位实施信用管理。有关单位有违反本条例规定行为被行政处罚的，依法记入住房城乡建设行业信用信息管理系统。
-/

/- 第二句的信用信息记载。有关建设项目单位因违反本条例受到行政处罚时，应依法记入指定行业信用信息系统 -/
def creditEntryRequired (coveredUnit penalizedForOrdinanceViolation : Bool) : Bool :=
  coveredUnit && penalizedForOrdinanceViolation

theorem violationWithoutPenaltyDoesNotTriggerCreditEntry :
    creditEntryRequired true false = false := by
  decide

example : creditEntryRequired true true = true := by decide
example : creditEntryRequired false true = false := by decide

end LocalLaw.«河北省».«衡水市».«衡水市海绵城市建设管理条例»
