import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《崇左市左江花山岩画文化景观保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd016653485ad1036c
原文节选
第二十四条（节选）　在左江花山岩画文化景观保护区域内需要以岩画本体为背景，进行电影、电视、广告等摄制活动的，应当与文物行政部门签订保护协议，接受文物行政部门监督。
条件履责分支核对
-/
def check_99fabc6ed951_24 : Rule := ⟨"在左江花山岩画文化景观保护区域内需要以岩画本体为背景，进行电影、电视、广告等摄制活动的", .caseFact, "", .duty, "与文物行政部门签订保护协议，接受文物行政部门监督"⟩
theorem rule_99fabc6ed951_24 (e : Evidence) :
    favorable (review check_99fabc6ed951_24 e) ↔ supported check_99fabc6ed951_24 e :=
  review_iff check_99fabc6ed951_24 e
example : tests check_99fabc6ed951_24 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第十六条（节选）　提请审议的法规案，在提请审议前，应当对法规案中有关执法主体的职责和权限划分做好协调工作。
事前履责分支核对
-/
def check_95b01c94bf01_16 : Rule := ⟨"提请审议的法规案，在提请审议前", .before, "", .duty, "对法规案中有关执法主体的职责和权限划分做好协调工作"⟩
theorem rule_95b01c94bf01_16 (e : Evidence) :
    favorable (review check_95b01c94bf01_16 e) ↔ supported check_95b01c94bf01_16 e :=
  review_iff check_95b01c94bf01_16 e
example : tests check_95b01c94bf01_16 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第三十五条（节选）　列入常务委员会会议议程的法规案，各方面的意见比较一致的，可以经过两次常务委员会会议审议交付表决；
条件授权分支核对
-/
def check_95b01c94bf01_35 : Rule := ⟨"列入常务委员会会议议程的法规案，各方面的意见比较一致的", .caseFact, "", .permission, "经过两次常务委员会会议审议交付表决"⟩
theorem rule_95b01c94bf01_35 (e : Evidence) :
    favorable (review check_95b01c94bf01_35 e) ↔ supported check_95b01c94bf01_35 e :=
  review_iff check_95b01c94bf01_35 e
example : tests check_95b01c94bf01_35 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《崇左市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cb05449d3c00
原文节选
第四十一条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_95b01c94bf01_41 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_95b01c94bf01_41 (e : Evidence) :
    favorable (review check_95b01c94bf01_41 e) ↔ supported check_95b01c94bf01_41 e :=
  review_iff check_95b01c94bf01_41 e
example : tests check_95b01c94bf01_41 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
