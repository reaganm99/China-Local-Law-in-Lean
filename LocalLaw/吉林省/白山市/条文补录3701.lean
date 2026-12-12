import LocalLaw.Circumstances

/- 前文作为整体核对，按其词尾区分条件、事前、事后、当时或期间。主体未单列时依上下文确认。
针对规范词直接支配的行为核对履行、禁止或许可。后文一并列示以保留限定，
后续独立行为及其他主体的责任另核。未行使许可不构成未履责。事实未明时保留待核。
未覆盖全部条款，自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Circumstances

/- 《白山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bcc2d6ed4
原文节选
第二十四条（节选）　拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前，常务委员会工作机构可以对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估。
事前授权分支核对
-/
def check_443cceb2e3e1_24 : Rule := ⟨"拟提请常务委员会会议审议通过的法规案，在法制委员会提出审议结果报告前", .before, "常务委员会工作机构", .permission, "对法规草案中主要制度规范的可行性、法规出台时机、法规实施的社会效果和可能出现的问题等进行评估"⟩
theorem rule_443cceb2e3e1_24 (e : Evidence) :
    favorable (review check_443cceb2e3e1_24 e) ↔ supported check_443cceb2e3e1_24 e :=
  review_iff check_443cceb2e3e1_24 e
example : tests check_443cceb2e3e1_24 =
    [.pending, .permitted, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《白山市城市管理行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101708545046e1125
原文节选
第三十条（节选）　公民、法人和其他组织发现城市管理行政执法部门及其工作人员执法行为违法或者行政不作为的，可以依法向有关部门检举、控告。
条件授权分支核对
-/
def check_081176c8c6fd_30 : Rule := ⟨"公民、法人和其他组织发现城市管理行政执法部门及其工作人员执法行为违法或者行政不作为的", .caseFact, "", .permission, "依法向有关部门检举、控告"⟩
theorem rule_081176c8c6fd_30 (e : Evidence) :
    favorable (review check_081176c8c6fd_30 e) ↔ supported check_081176c8c6fd_30 e :=
  review_iff check_081176c8c6fd_30 e
example : tests check_081176c8c6fd_30 =
    [.permitted, .pending, .pending, .pending, .pending, .permitted, .permitted, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第二十三条（节选）　经批准临时占用、挖掘城市道路的，应当服从管理部门因城市建设和交通管理的需要，依法作出的变更或中止占用、挖掘许可的决定。
条件履责分支核对
-/
def check_d42ab9f75bbe_23 : Rule := ⟨"经批准临时占用、挖掘城市道路的", .caseFact, "", .duty, "服从管理部门因城市建设和交通管理的需要，依法作出的变更或中止占用、挖掘许可的决定"⟩
theorem rule_d42ab9f75bbe_23 (e : Evidence) :
    favorable (review check_d42ab9f75bbe_23 e) ↔ supported check_d42ab9f75bbe_23 e :=
  review_iff check_d42ab9f75bbe_23 e
example : tests check_d42ab9f75bbe_23 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

/- 《白山市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce12801684b2abbfa0ae9
原文节选
第二十九条（节选）　依附于城市桥涵设施的各种管线、杆线等，因城市桥涵设施改建、扩建等原因需要拆除的，其产权单位应当在规定期限内自行拆除。
条件履责分支核对
-/
def check_d42ab9f75bbe_29 : Rule := ⟨"依附于城市桥涵设施的各种管线、杆线等，因城市桥涵设施改建、扩建等原因需要拆除的", .caseFact, "其产权单位", .duty, "在规定期限内自行拆除"⟩
theorem rule_d42ab9f75bbe_29 (e : Evidence) :
    favorable (review check_d42ab9f75bbe_29 e) ↔ supported check_d42ab9f75bbe_29 e :=
  review_iff check_d42ab9f75bbe_29 e
example : tests check_d42ab9f75bbe_29 =
    [.performed, .pending, .pending, .pending, .pending, .omitted, .pending, .outside, .dormant, .otherSubject,
     .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
