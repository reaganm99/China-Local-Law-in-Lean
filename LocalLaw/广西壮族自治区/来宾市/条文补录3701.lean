import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《来宾市北之江流域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07b5f6b72ef
原文节选
第十七条（节选）　工矿企业、工业以及其他各类园区污水处理厂和城镇污水处理厂在北之江流域河流、湖泊、水库新建、改建或者扩大排污口的，应当提交入河排污口设置论证报告或者简要分析材料、建设项目依据文件，报有审批权的生态环境行政主管部门审批。
条件履责分支核对
-/
def check_657404751534_17 : Rule := ⟨"工矿企业、工业以及其他各类园区污水处理厂和城镇污水处理厂在北之江流域河流、湖泊、水库新建、改建或者扩大排污口的", .caseFact, "", .duty, "提交入河排污口设置论证报告或者简要分析材料、建设项目依据文件，报有审批权的生态环境行政主管部门审批"⟩
theorem rule_657404751534_17 (e : Evidence) :
    favorable (review check_657404751534_17 e) ↔ supported check_657404751534_17 e :=
  review_iff check_657404751534_17 e
example : tests check_657404751534_17 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《来宾市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019aa07e194d7306
原文节选
第四十条（节选）　列入常务委员会会议议程的法规案，各方面的意见比较一致的，可以经过两次常务委员会会议审议后交付表决；
条件授权分支核对
-/
def check_7e25c278474b_40 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经过两次常务委员会会议审议后交付表决"⟩
theorem rule_7e25c278474b_40 (e : Evidence) :
    favorable (review check_7e25c278474b_40 e) ↔ supported check_7e25c278474b_40 e :=
  review_iff check_7e25c278474b_40 e
example : tests check_7e25c278474b_40 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
