import Std

/- 《巴音郭楞蒙古自治州燃气管理条例》
巴音郭楞蒙古自治州人民代表大会常务委员会 · 索引公布日 2024-08-12，施行日 2024-08-12
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc773a2a4c03
-/

namespace LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州燃气管理条例»

/- 原文
第九条　燃气管理部门应当会同有关部门，依据国民经济和社会发展规划、国土空间规划、能源规划等，编制本行政区域的燃气发展规划，报本级人民政府批准后实施，并报上一级燃气管理部门备案。
-/

/- 燃气发展规划的批准、实施及备案。规划报本级人民政府批准后实施，并报上一级燃气管理部门备案。 -/
def implementationComplies (governmentApprovedFirst filedWithHigherDepartment : Bool) : Prop :=
  governmentApprovedFirst = true ∧ filedWithHigherDepartment = true

theorem implementation_requires_prior_approval (filedWithHigherDepartment : Bool) :
    ¬ implementationComplies false filedWithHigherDepartment := by
  intro compliance
  cases compliance.1

example : implementationComplies true true := by unfold implementationComplies; decide
example : ¬ implementationComplies true false := by unfold implementationComplies; decide
example : ¬ implementationComplies false true := by unfold implementationComplies; decide

/- 原文
第三十三条　燃气用户有权就燃气收费、服务等事项向燃气经营者查询，燃气经营者应当自收到查询申请之日起五个工作日内予以答复。
燃气用户有权就燃气收费、服务等事项向市场监督管理部门、燃气管理部门以及其他有关部门投诉举报。有关部门应当建立投诉举报制度，设置网络投诉平台，公开投诉举报电话、电子邮箱等，受理燃气用户有关投诉举报，并自收到投诉举报之日起十五个工作日内予以处理；涉及燃气安全的，应当立即处理，处理结果应当反馈投诉举报人。
-/

/- 第一款燃气用户收费及服务查询的答复期限。燃气经营者收到用户就燃气收费、服务等事项提出的查询申请后，应在五个工作日内答复。 -/
def timelyInquiryReply (coveredInquiry : Bool) (workdaysSinceReceipt : Nat) : Prop :=
  coveredInquiry = true ∧ workdaysSinceReceipt ≤ 5

theorem reply_after_five_workdays_is_late (workdaysSinceReceipt : Nat)
    (late : 5 < workdaysSinceReceipt) :
    ¬ timelyInquiryReply true workdaysSinceReceipt := by
  intro timely
  exact (Nat.not_le_of_lt late) timely.2

example : timelyInquiryReply true 5 := by unfold timelyInquiryReply; decide
example : ¬ timelyInquiryReply true 6 := by unfold timelyInquiryReply; decide

end LocalLaw.«新疆维吾尔自治区».«巴音郭楞蒙古自治州».«巴音郭楞蒙古自治州燃气管理条例»
