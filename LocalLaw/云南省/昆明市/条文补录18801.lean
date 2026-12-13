import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《昆明市中小学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ebd13c2b81
原文节选
第三十七条（节选）　对侵占、破坏学校体育场地、设备和器材，由当地人民政府或者教育行政管理部门责令行为人限期清退和修复场地、赔偿或者修复设备和器材。
事项与原文指定办理方
-/
def check_72f7661f52a4_37 : Rule :=
  ⟨"对侵占、破坏学校体育场地、设备和器材，", "由当地人民政府或者教育行政管理部门责令行为人限期清退和修复场地、赔偿或者修复设备和器材", .assignment⟩
theorem rule_72f7661f52a4_37 (e : Evidence) :
    applyRule check_72f7661f52a4_37 e = result check_72f7661f52a4_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_72f7661f52a4_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_72f7661f52a4_37.response = .yes :=
  triggered_iff check_72f7661f52a4_37 e
example : tests check_72f7661f52a4_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第十六条（节选）　提交市人民代表大会预备会议表决的有关事项，由市人民代表大会常务委员会提出；
事项与原文指定办理方
-/
def check_2a43a59234a9_16 : Rule :=
  ⟨"提交市人民代表大会预备会议表决的有关事项，", "由市人民代表大会常务委员会提出", .assignment⟩
theorem rule_2a43a59234a9_16 (e : Evidence) :
    applyRule check_2a43a59234a9_16 e = result check_2a43a59234a9_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2a43a59234a9_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2a43a59234a9_16.response = .yes :=
  triggered_iff check_2a43a59234a9_16 e
example : tests check_2a43a59234a9_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f9ec4731b
原文节选
第八条（节选）　市、县（市、区）和开发（度假）区城市管理综合行政执法部门实施行政处罚的具体事项，由市、县（市、区）人民政府和开发（度假）区管委会依法确定，并向社会公布。
事项与原文指定办理方
-/
def check_e0b7f11ad147_8 : Rule :=
  ⟨"市、县（市、区）和开发（度假）区城市管理综合行政执法部门实施行政处罚的具体事项，", "由市、县（市、区）人民政府和开发（度假）区管委会依法确定，并向社会公布", .assignment⟩
theorem rule_e0b7f11ad147_8 (e : Evidence) :
    applyRule check_e0b7f11ad147_8 e = result check_e0b7f11ad147_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e0b7f11ad147_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e0b7f11ad147_8.response = .yes :=
  triggered_iff check_e0b7f11ad147_8 e
example : tests check_e0b7f11ad147_8 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第五十二条（节选）　违反本条例规定，擅自开凿地下水井取用地下水的单位或者个人，由相关部门依法处罚，直至封井。
事项与原文指定办理方
-/
def check_07a174633bef_52 : Rule :=
  ⟨"违反本条例规定，擅自开凿地下水井取用地下水的单位或者个人，", "由相关部门依法处罚，直至封井", .assignment⟩
theorem rule_07a174633bef_52 (e : Evidence) :
    applyRule check_07a174633bef_52 e = result check_07a174633bef_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_07a174633bef_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_07a174633bef_52.response = .yes :=
  triggered_iff check_07a174633bef_52 e
example : tests check_07a174633bef_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市消防条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae1f1b56f3e
原文节选
第三十六条（节选）　县（市、区）人民政府建立的政府专职消防队，由当地消防救援机构管理；
事项与原文指定办理方
-/
def check_30b2145e9465_36 : Rule :=
  ⟨"县（市、区）人民政府建立的政府专职消防队，", "由当地消防救援机构管理", .assignment⟩
theorem rule_30b2145e9465_36 (e : Evidence) :
    applyRule check_30b2145e9465_36 e = result check_30b2145e9465_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_30b2145e9465_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_30b2145e9465_36.response = .yes :=
  triggered_iff check_30b2145e9465_36 e
example : tests check_30b2145e9465_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《昆明市燃气管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e820f52757
原文节选
第三十五条（节选）　对报告燃气事故或者事故隐患的单位和个人，由燃气管理部门或者燃气经营者予以表彰奖励。
事项与原文指定办理方
-/
def check_e1db376a4822_35 : Rule :=
  ⟨"对报告燃气事故或者事故隐患的单位和个人，", "由燃气管理部门或者燃气经营者予以表彰奖励", .assignment⟩
theorem rule_e1db376a4822_35 (e : Evidence) :
    applyRule check_e1db376a4822_35 e = result check_e1db376a4822_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e1db376a4822_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e1db376a4822_35.response = .yes :=
  triggered_iff check_e1db376a4822_35 e
example : tests check_e1db376a4822_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
