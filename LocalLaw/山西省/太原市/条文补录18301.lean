import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《太原市天然林保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128795f6b36a7
原文节选
第二十条（节选）　在天然林保护范围内，利用森林资源从事旅游、养殖、种植经营活动，须按管理权限经林业行政主管部门批准。
单字义务词与主语或事项与履行记录
-/
def check_66330a78c297_20 : Rule :=
  ⟨"在天然林保护范围内，利用森林资源从事旅游、养殖、种植经营活动，", .subject, "须按管理权限经林业行政主管部门批准"⟩
theorem rule_66330a78c297_20 (e : Evidence) :
    review check_66330a78c297_20 e = .supports ↔ e.scope check_66330a78c297_20.lead = .yes ∧
      e.subject check_66330a78c297_20.lead = .yes ∧ frameMatches check_66330a78c297_20 e = .yes ∧ e.excepted = .no ∧
      found check_66330a78c297_20 e true = true ∧ found check_66330a78c297_20 e false = false :=
  support_iff check_66330a78c297_20 e
example : tests check_66330a78c297_20 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第十四条（节选）　机关、团体、企事业单位职工见义勇为负伤后,治疗期间的工资、奖金、福利等待遇,所在单位应按出勤办理。
单字义务词与办理场合与履行记录
-/
def check_86a89776543f_14 : Rule :=
  ⟨"机关、团体、企事业单位职工见义勇为负伤后,治疗期间的工资、奖金、福利等待遇,所在单位", .event, "应按出勤办理"⟩
theorem rule_86a89776543f_14 (e : Evidence) :
    review check_86a89776543f_14 e = .supports ↔ e.scope check_86a89776543f_14.lead = .yes ∧
      e.subject check_86a89776543f_14.lead = .yes ∧ frameMatches check_86a89776543f_14 e = .yes ∧ e.excepted = .no ∧
      found check_86a89776543f_14 e true = true ∧ found check_86a89776543f_14 e false = false :=
  support_iff check_86a89776543f_14 e
example : tests check_86a89776543f_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《太原市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871ea872ff8
原文节选
第十九条（节选）　获得县（市、区）级以上人民政府授予见义勇为荣誉称号的人员,有关单位在就业、入学、分配住房、工资晋级等方面应给予适当照顾。
单字义务词与主语或事项与履行记录
-/
def check_86a89776543f_19 : Rule :=
  ⟨"获得县（市、区）级以上人民政府授予见义勇为荣誉称号的人员,有关单位在就业、入学、分配住房、工资晋级等方面", .subject, "应给予适当照顾"⟩
theorem rule_86a89776543f_19 (e : Evidence) :
    review check_86a89776543f_19 e = .supports ↔ e.scope check_86a89776543f_19.lead = .yes ∧
      e.subject check_86a89776543f_19.lead = .yes ∧ frameMatches check_86a89776543f_19 e = .yes ∧ e.excepted = .no ∧
      found check_86a89776543f_19 e true = true ∧ found check_86a89776543f_19 e false = false :=
  support_iff check_86a89776543f_19 e
example : tests check_86a89776543f_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市学前教育管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287138c12f4f
原文节选
第二条（节选）　凡在本市行政区域内从事学前教育活动的单位和个人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_b700a3725558_2 : Rule :=
  ⟨"凡在本市行政区域内从事学前教育活动的单位和个人，均", .subject, "应遵守本条例"⟩
theorem rule_b700a3725558_2 (e : Evidence) :
    review check_b700a3725558_2 e = .supports ↔ e.scope check_b700a3725558_2.lead = .yes ∧
      e.subject check_b700a3725558_2.lead = .yes ∧ frameMatches check_b700a3725558_2 e = .yes ∧ e.excepted = .no ∧
      found check_b700a3725558_2 e true = true ∧ found check_b700a3725558_2 e false = false :=
  support_iff check_b700a3725558_2 e
example : tests check_b700a3725558_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市晋祠保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2777e30d0eae
原文节选
第三条（节选）　晋祠保护区内的所有单位和个人，以及进入晋祠保护区参观、游览、考察的单位和个人，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_b1be7eda5f05_3 : Rule :=
  ⟨"晋祠保护区内的所有单位和个人，以及进入晋祠保护区参观、游览、考察的单位和个人，均", .subject, "应遵守本条例"⟩
theorem rule_b1be7eda5f05_3 (e : Evidence) :
    review check_b1be7eda5f05_3 e = .supports ↔ e.scope check_b1be7eda5f05_3.lead = .yes ∧
      e.subject check_b1be7eda5f05_3.lead = .yes ∧ frameMatches check_b1be7eda5f05_3 e = .yes ∧ e.excepted = .no ∧
      found check_b1be7eda5f05_3 e true = true ∧ found check_b1be7eda5f05_3 e false = false :=
  support_iff check_b1be7eda5f05_3 e
example : tests check_b1be7eda5f05_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《太原市禁止燃放烟花爆竹的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128715a842f6e
原文节选
第九条（节选）　公告须载明燃放的具体时间、地点及品种。
单字义务词与主语或事项与履行记录
-/
def check_0edf19583ac1_9 : Rule :=
  ⟨"公告", .subject, "须载明燃放的具体时间、地点及品种"⟩
theorem rule_0edf19583ac1_9 (e : Evidence) :
    review check_0edf19583ac1_9 e = .supports ↔ e.scope check_0edf19583ac1_9.lead = .yes ∧
      e.subject check_0edf19583ac1_9.lead = .yes ∧ frameMatches check_0edf19583ac1_9 e = .yes ∧ e.excepted = .no ∧
      found check_0edf19583ac1_9 e true = true ∧ found check_0edf19583ac1_9 e false = false :=
  support_iff check_0edf19583ac1_9 e
example : tests check_0edf19583ac1_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
