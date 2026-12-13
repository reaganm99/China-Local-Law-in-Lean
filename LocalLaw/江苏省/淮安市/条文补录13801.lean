import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《淮安国家历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b736b4f6d0c55
原文节选
第十三条（节选）　（四）不得违反规划新建、改建、扩建建（构）筑物。
适用语境与禁止行为
-/
def check_97295f9ae7d5_13 : Rule :=
  ⟨"（四）", "（四）", "", "违反规划新建、改建、扩建建（构）筑物", .ban⟩
theorem rule_97295f9ae7d5_13 (e : Evidence) :
    review check_97295f9ae7d5_13 e = outcome check_97295f9ae7d5_13.mode true ↔ e.sameEvent = true ∧
    e.applies check_97295f9ae7d5_13.context = .yes ∧ e.party check_97295f9ae7d5_13.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_97295f9ae7d5_13.action = .yes ∧ qualification check_97295f9ae7d5_13 e = .yes :=
  review_iff check_97295f9ae7d5_13 e
example : tests check_97295f9ae7d5_13 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《淮安市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0aa1bc9027df
原文节选
第七十二条（节选）　市、县（区）人民政府应当结合实际，对交付时间长、配套设施设备不齐全或者破损严重的老旧小区，制定改造提升计划和后期管理办法，逐步实施改造，完善配套基础设施和公共服务设施，改善居住环境，及时处置危及房屋安全和人身财产安全的紧急情况。
适用语境与履行义务
-/
def check_103ab5ba880e_72 : Rule :=
  ⟨"市、县（区）人民政府", "市、县（区）人民政府", "", "结合实际，对交付时间长、配套设施设备不齐全或者破损严重的老旧小区，制定改造提升计划和后期管理办法，逐步实施改造，完善配套基础设施和公共服务设施，改善居住环境，及时处置危及房屋安全和人身财产安全的紧急情况", .duty⟩
theorem rule_103ab5ba880e_72 (e : Evidence) :
    review check_103ab5ba880e_72 e = outcome check_103ab5ba880e_72.mode true ↔ e.sameEvent = true ∧
    e.applies check_103ab5ba880e_72.context = .yes ∧ e.party check_103ab5ba880e_72.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_103ab5ba880e_72.action = .yes ∧ qualification check_103ab5ba880e_72 e = .yes :=
  review_iff check_103ab5ba880e_72 e
example : tests check_103ab5ba880e_72 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮安市周恩来纪念地保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56ec663320ca
原文节选
第三十条（节选）　纪念地管理局应当协调派驻执法人员，依法开展纪念地相关的管理和执法活动，并提供必要的保障。
适用语境与履行义务
-/
def check_82a6b1e7246f_30 : Rule :=
  ⟨"纪念地管理局", "纪念地管理局", "", "协调派驻执法人员，依法开展纪念地相关的管理和执法活动，并提供必要的保障", .duty⟩
theorem rule_82a6b1e7246f_30 (e : Evidence) :
    review check_82a6b1e7246f_30 e = outcome check_82a6b1e7246f_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_82a6b1e7246f_30.context = .yes ∧ e.party check_82a6b1e7246f_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_82a6b1e7246f_30.action = .yes ∧ qualification check_82a6b1e7246f_30 e = .yes :=
  review_iff check_82a6b1e7246f_30 e
example : tests check_82a6b1e7246f_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮安市地下管线管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f19960470687
原文节选
第四条（节选）　各类园区管委会应当做好本园区内的地下管线管理工作。
适用语境与履行义务
-/
def check_519bd1f33e7f_4 : Rule :=
  ⟨"各类园区管委会", "各类园区管委会", "", "做好本园区内的地下管线管理工作", .duty⟩
theorem rule_519bd1f33e7f_4 (e : Evidence) :
    review check_519bd1f33e7f_4 e = outcome check_519bd1f33e7f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_519bd1f33e7f_4.context = .yes ∧ e.party check_519bd1f33e7f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_519bd1f33e7f_4.action = .yes ∧ qualification check_519bd1f33e7f_4 e = .yes :=
  review_iff check_519bd1f33e7f_4 e
example : tests check_519bd1f33e7f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《淮安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08438d2d3230a
原文节选
第二十六条（节选）　有关单位应当为开展慈善公益活动提供场所和其他便利条件。
适用语境与履行义务
-/
def check_da58e444018b_26 : Rule :=
  ⟨"有关单位", "有关单位", "", "为开展慈善公益活动提供场所和其他便利条件", .duty⟩
theorem rule_da58e444018b_26 (e : Evidence) :
    review check_da58e444018b_26 e = outcome check_da58e444018b_26.mode true ↔ e.sameEvent = true ∧
    e.applies check_da58e444018b_26.context = .yes ∧ e.party check_da58e444018b_26.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_da58e444018b_26.action = .yes ∧ qualification check_da58e444018b_26 e = .yes :=
  review_iff check_da58e444018b_26 e
example : tests check_da58e444018b_26 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
