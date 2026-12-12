import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《上饶市历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016ab58421200d1a
原文节选
第二十七条（节选）　有关单位和部门在编制、审核房屋征迁方案时，应当核实历史建筑的信息，并遵守本条例和其他法律、法规对历史建筑保护的相关规定。
当时履责分支核对
-/
def check_1df13cb0f7ea_27 : Rule := ⟨"有关单位和部门在编制、审核房屋征迁方案时", .atEvent, "", .duty, "核实历史建筑的信息，并遵守本条例和其他法律、法规对历史建筑保护的相关规定"⟩
theorem rule_1df13cb0f7ea_27 (e : Evidence) :
    favorable (review check_1df13cb0f7ea_27 e) ↔ supported check_1df13cb0f7ea_27 e :=
  review_iff check_1df13cb0f7ea_27 e
example : tests check_1df13cb0f7ea_27 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上饶市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818f9594d6018fa9ab540613e7
原文节选
第十九条（节选）　使用家用电器、乐器或者进行其他家庭场所活动的，应当控制音量或者采取其他有效措施，防止噪声污染。
条件履责分支核对
-/
def check_8a2ee72a6d2a_19 : Rule := ⟨"使用家用电器、乐器或者进行其他家庭场所活动的", .caseFact, "", .duty, "控制音量或者采取其他有效措施，防止噪声污染"⟩
theorem rule_8a2ee72a6d2a_19 (e : Evidence) :
    favorable (review check_8a2ee72a6d2a_19 e) ↔ supported check_8a2ee72a6d2a_19 e :=
  review_iff check_8a2ee72a6d2a_19 e
example : tests check_8a2ee72a6d2a_19 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上饶市燃气安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2c18375542d9
原文节选
第十条（节选）　管道燃气经营者因施工、检修或者突发事件等原因需要临时调整供气量或者暂停供气的，恢复正常供气时，应当通过电视、网络、移动通讯或者张贴公告等方式事先通知燃气用户。
当时履责分支核对
-/
def check_b5f1390bb0a3_10 : Rule := ⟨"管道燃气经营者因施工、检修或者突发事件等原因需要临时调整供气量或者暂停供气的，恢复正常供气时", .atEvent, "", .duty, "通过电视、网络、移动通讯或者张贴公告等方式事先通知燃气用户"⟩
theorem rule_b5f1390bb0a3_10 (e : Evidence) :
    favorable (review check_b5f1390bb0a3_10 e) ↔ supported check_b5f1390bb0a3_10 e :=
  review_iff check_b5f1390bb0a3_10 e
example : tests check_b5f1390bb0a3_10 =
    [.pending, .pending, .pending, .performed, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第四十三条（节选）　拟提请市人民代表大会常务委员会会议审议通过的法规案，在市人民代表大会法制委员会提出审议结果报告前，市人民代表大会常务委员会法制工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果、可能出现的问题和可能影响法规实施的重大因素等进行评估。
事前授权分支核对
-/
def check_fd807b6b9127_43 : Rule := ⟨"拟提请市人民代表大会常务委员会会议审议通过的法规案，在市人民代表大会法制委员会提出审议结果报告前", .before, "市人民代表大会常务委员会法制工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果、可能出现的问题和可能影响法规实施的重大因素等进行评估"⟩
theorem rule_fd807b6b9127_43 (e : Evidence) :
    favorable (review check_fd807b6b9127_43 e) ↔ supported check_fd807b6b9127_43 e :=
  review_iff check_fd807b6b9127_43 e
example : tests check_fd807b6b9127_43 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《上饶市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc249574033c
原文节选
第二十九条（节选）　妨碍安全视距，影响通行的，管理维护单位应当排除妨碍。
条件履责分支核对
-/
def check_5d7f81370d13_29 : Rule := ⟨"妨碍安全视距，影响通行的", .caseFact, "管理维护单位", .duty, "排除妨碍"⟩
theorem rule_5d7f81370d13_29 (e : Evidence) :
    favorable (review check_5d7f81370d13_29 e) ↔ supported check_5d7f81370d13_29 e :=
  review_iff check_5d7f81370d13_29 e
example : tests check_5d7f81370d13_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
