import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第十三条（节选）　执行过程中，因立法条件发生变更或者本市经济社会发展迫切需要，确需增减立法项目或者调整法规案提请审议时间的，应当报经主任会议讨论决定。
条件履责分支核对
-/
def check_97292c2c5e99_13 : Rule := ⟨"执行过程中，因立法条件发生变更或者本市经济社会发展迫切需要，确需增减立法项目或者调整法规案提请审议时间的", .caseFact, "", .duty, "报经主任会议讨论决定"⟩
theorem rule_97292c2c5e99_13 (e : Evidence) :
    favorable (review check_97292c2c5e99_13 e) ↔ supported check_97292c2c5e99_13 e :=
  review_iff check_97292c2c5e99_13 e
example : tests check_97292c2c5e99_13 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第四十二条（节选）　列入常务委员会会议议程的法规案，经常务委员会会议第一次审议后，常务委员会法制工作委员会应当将法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见。
事后履责分支核对
-/
def check_97292c2c5e99_42 : Rule := ⟨"列入常务委员会会议议程的法规案，经常务委员会会议第一次审议后", .after, "常务委员会法制工作委员会", .duty, "将法规草案发送相关领域的市人民代表大会代表、县（市、区）人民代表大会常务委员会以及有关部门、组织和专家征求意见"⟩
theorem rule_97292c2c5e99_42 (e : Evidence) :
    favorable (review check_97292c2c5e99_42 e) ↔ supported check_97292c2c5e99_42 e :=
  review_iff check_97292c2c5e99_42 e
example : tests check_97292c2c5e99_42 =
    [.pending, .pending, .performed, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第四十三条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会法制工作委员会可以对法规草案中主要制度规范的可行性、法规出台时间、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_97292c2c5e99_43 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会法制工作委员会", .permission, "对法规草案中主要制度规范的可行性、法规出台时间、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_97292c2c5e99_43 (e : Evidence) :
    favorable (review check_97292c2c5e99_43 e) ↔ supported check_97292c2c5e99_43 e :=
  review_iff check_97292c2c5e99_43 e
example : tests check_97292c2c5e99_43 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沧州市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301657a39070b0a00
原文节选
第二十七条（节选）　进行管线建设，确需穿越城市绿地的，建设单位应当在施工前告知当地城市绿化行政主管部门，并负责及时恢复原貌或者给予补偿。
条件履责分支核对
-/
def check_aa8f62a46f6d_27 : Rule := ⟨"进行管线建设，确需穿越城市绿地的", .caseFact, "建设单位", .duty, "在施工前告知当地城市绿化行政主管部门，并负责及时恢复原貌或者给予补偿"⟩
theorem rule_aa8f62a46f6d_27 (e : Evidence) :
    favorable (review check_aa8f62a46f6d_27 e) ↔ supported check_aa8f62a46f6d_27 e :=
  review_iff check_aa8f62a46f6d_27 e
example : tests check_aa8f62a46f6d_27 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第五条（节选）　排水与污水处理行政主管部门（以下称排水行政主管部门）会同有关部门，制定或者修订排水与污水处理规划时，应当依据国民经济和社会发展规划、国土空间总体规划、水污染防治规划和防洪规划，并与海绵城市、道路、绿地、水系、综合管廊等专项规划相衔接。
当时履责分支核对
-/
def check_f9432a4443f3_5 : Rule := ⟨"排水与污水处理行政主管部门（以下称排水行政主管部门）会同有关部门，制定或者修订排水与污水处理规划时", .atEvent, "", .duty, "依据国民经济和社会发展规划、国土空间总体规划、水污染防治规划和防洪规划，并与海绵城市、道路、绿地、水系、综合管廊等专项规划相衔接"⟩
theorem rule_f9432a4443f3_5 (e : Evidence) :
    favorable (review check_f9432a4443f3_5 e) ↔ supported check_f9432a4443f3_5 e :=
  review_iff check_f9432a4443f3_5 e
example : tests check_f9432a4443f3_5 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
