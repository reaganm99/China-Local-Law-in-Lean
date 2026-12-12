import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第二十五条（节选）　经许可临时占用或者挖掘城市道路的，施工单位应当在施工现场设立规范的公示牌，向社会公示许可的部门、占用时间、范围、期限和监督电话等，接受监督。
条件履责分支核对
-/
def check_64044345efd6_25 : Rule := ⟨"经许可临时占用或者挖掘城市道路的", .caseFact, "施工单位", .duty, "在施工现场设立规范的公示牌，向社会公示许可的部门、占用时间、范围、期限和监督电话等，接受监督"⟩
theorem rule_64044345efd6_25 (e : Evidence) :
    favorable (review check_64044345efd6_25 e) ↔ supported check_64044345efd6_25 e :=
  review_iff check_64044345efd6_25 e
example : tests check_64044345efd6_25 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵港市扬尘污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b683d03a42a2d
原文节选
第十三条（节选）　城市规划区内装饰装修，在墙体拆改、开槽切割等易产生扬尘污染的施工时，应当采取关闭门窗、喷淋、局部覆盖等措施。
当时履责分支核对
-/
def check_796a87682c36_13 : Rule := ⟨"城市规划区内装饰装修，在墙体拆改、开槽切割等易产生扬尘污染的施工时", .atEvent, "", .duty, "采取关闭门窗、喷淋、局部覆盖等措施"⟩
theorem rule_796a87682c36_13 (e : Evidence) :
    favorable (review check_796a87682c36_13 e) ↔ supported check_796a87682c36_13 e :=
  review_iff check_796a87682c36_13 e
example : tests check_796a87682c36_13 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第十八条（节选）　对存在重大意见分歧或者涉及利益关系重大调整的，应当采取召开由公民、法人和其他组织参加的座谈会、听证会等形式，征求意见。
条件履责分支核对
-/
def check_220289818c48_18 : Rule := ⟨"对存在重大意见分歧或者涉及利益关系重大调整的", .caseFact, "", .duty, "采取召开由公民、法人和其他组织参加的座谈会、听证会等形式，征求意见"⟩
theorem rule_220289818c48_18 (e : Evidence) :
    favorable (review check_220289818c48_18 e) ↔ supported check_220289818c48_18 e :=
  review_iff check_220289818c48_18 e
example : tests check_220289818c48_18 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第二十条（节选）　提请审议的法规案，在提请审议前，应当对法规案中有关的执法主体的职责和权限划分做好协调工作，对与部门规章、自治区人民政府规章不一致的规定做好论证工作。
事前履责分支核对
-/
def check_220289818c48_20 : Rule := ⟨"提请审议的法规案，在提请审议前", .before, "", .duty, "对法规案中有关的执法主体的职责和权限划分做好协调工作，对与部门规章、自治区人民政府规章不一致的规定做好论证工作"⟩
theorem rule_220289818c48_20 (e : Evidence) :
    favorable (review check_220289818c48_20 e) ↔ supported check_220289818c48_20 e :=
  review_iff check_220289818c48_20 e
example : tests check_220289818c48_20 =
    [.pending, .performed, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《贵港市立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a252011d65cf7
原文节选
第四十九条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_220289818c48_49 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_220289818c48_49 (e : Evidence) :
    favorable (review check_220289818c48_49 e) ↔ supported check_220289818c48_49 e :=
  review_iff check_220289818c48_49 e
example : tests check_220289818c48_49 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
