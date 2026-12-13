import Std

/- 按地方文本的完整单句分别翻译。补选使用经核实的选区标识。志愿者注册按当事人的申请和相应批准核对。
   服务项目只核对列举项，未列项目仍可属于公益服务。经费只判别来源，不据此判断管理、支出和其他合法性。 -/
namespace LocalLaw.Supplement

/- 《新疆维吾尔自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d71edddb02e2d
原文节选
第十七条（节选）　志愿服务的范围主要包括扶贫济困、帮老助幼、帮残助弱、支教助学、医疗卫生、科技推广、环境保护、抢险救灾、青少年服务、治安防范、法律援助、社区服务、大型社会公益活动的服务等社会公益服务。
志愿服务的明列公益类别
-/
def listedService_141abe6d9494_17 (s : String) : Bool := decide (s ∈ ["扶贫济困", "帮老助幼", "帮残助弱", "支教助学", "医疗卫生", "科技推广", "环境保护", "抢险救灾", "青少年服务", "治安防范", "法律援助", "社区服务", "大型社会公益活动的服务"])
theorem rule_141abe6d9494_17 (s : String) :
    listedService_141abe6d9494_17 s = true ↔ s ∈ ["扶贫济困", "帮老助幼", "帮残助弱", "支教助学", "医疗卫生", "科技推广", "环境保护", "抢险救灾", "青少年服务", "治安防范", "法律援助", "社区服务", "大型社会公益活动的服务"] := by simp [listedService_141abe6d9494_17]
example : listedService_141abe6d9494_17 "帮老助幼" = true := by decide
example : listedService_141abe6d9494_17 "大型社会公益活动的服务" = true := by decide
example : listedService_141abe6d9494_17 "未列项目" = false := by decide

end LocalLaw.Supplement
