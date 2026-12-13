import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第十五条（节选）　市、县（市）区、乡（镇）人民政府应当建立自然灾害应急机制，
首项明确行为的履行义务
-/
def check_d99aee4c0f45_15 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市）区、乡（镇）人民政府", "", "建立自然灾害应急机制", .duty⟩
theorem rule_d99aee4c0f45_15 (e : Evidence) :
    review check_d99aee4c0f45_15 e = outcome check_d99aee4c0f45_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_d99aee4c0f45_15.context = .yes ∧ e.party check_d99aee4c0f45_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d99aee4c0f45_15.action = .yes ∧ qualification check_d99aee4c0f45_15 e = .yes :=
  review_iff check_d99aee4c0f45_15 e
example : tests check_d99aee4c0f45_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef4698d6728f7
原文节选
第四十三条（节选）　市、县（市）区、乡（镇）人民政府应当推进平安乡村建设，
首项明确行为的履行义务
-/
def check_d99aee4c0f45_43 : Rule :=
  ⟨"本条适用范围与共同条件", "市、县（市）区、乡（镇）人民政府", "", "推进平安乡村建设", .duty⟩
theorem rule_d99aee4c0f45_43 (e : Evidence) :
    review check_d99aee4c0f45_43 e = outcome check_d99aee4c0f45_43.mode true ↔ e.sameEvent = true ∧
    e.applies check_d99aee4c0f45_43.context = .yes ∧ e.party check_d99aee4c0f45_43.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d99aee4c0f45_43.action = .yes ∧ qualification check_d99aee4c0f45_43 e = .yes :=
  review_iff check_d99aee4c0f45_43 e
example : tests check_d99aee4c0f45_43 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7b519bb726b8
原文节选
第十八条（节选）　经批准在公园内进行工程施工、设施设备维修的，应当在施工、维修现场设置围挡及安全警示标识，
首项明确行为的履行义务
-/
def check_5dd8178d2b35_18 : Rule :=
  ⟨"经批准在公园内进行工程施工、设施设备维修的，", "本分句依上下文确定的适用主体", "", "在施工、维修现场设置围挡及安全警示标识", .duty⟩
theorem rule_5dd8178d2b35_18 (e : Evidence) :
    review check_5dd8178d2b35_18 e = outcome check_5dd8178d2b35_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_5dd8178d2b35_18.context = .yes ∧ e.party check_5dd8178d2b35_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_5dd8178d2b35_18.action = .yes ∧ qualification check_5dd8178d2b35_18 e = .yes :=
  review_iff check_5dd8178d2b35_18 e
example : tests check_5dd8178d2b35_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bba35c22e1f9d
原文节选
第十八条（节选）　有关部门出版本行政区域的地图前，应当事先经过测绘地理信息工作主管部门审核地图中标注的地名，
首项明确行为的履行义务
-/
def check_9a81fb0719e0_18 : Rule :=
  ⟨"有关部门出版本行政区域的地图前，", "本分句依上下文确定的适用主体", "事先", "经过测绘地理信息工作主管部门审核地图中标注的地名", .duty⟩
theorem rule_9a81fb0719e0_18 (e : Evidence) :
    review check_9a81fb0719e0_18 e = outcome check_9a81fb0719e0_18.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a81fb0719e0_18.context = .yes ∧ e.party check_9a81fb0719e0_18.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a81fb0719e0_18.action = .yes ∧ qualification check_9a81fb0719e0_18 e = .yes :=
  review_iff check_9a81fb0719e0_18 e
example : tests check_9a81fb0719e0_18 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《长春市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016ea0e18e586fc3
原文节选
第四十二条（节选）　生产经营单位应当根据风险评估的结果，
首项明确行为的履行义务
-/
def check_df78ac8642fc_42 : Rule :=
  ⟨"本条适用范围与共同条件", "生产经营单位", "", "根据风险评估的结果", .duty⟩
theorem rule_df78ac8642fc_42 (e : Evidence) :
    review check_df78ac8642fc_42 e = outcome check_df78ac8642fc_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_df78ac8642fc_42.context = .yes ∧ e.party check_df78ac8642fc_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_df78ac8642fc_42.action = .yes ∧ qualification check_df78ac8642fc_42 e = .yes :=
  review_iff check_df78ac8642fc_42 e
example : tests check_df78ac8642fc_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bba36480e27fe
原文节选
第四十七条（节选）　燃气用户应当对户内燃气设施及燃气燃烧器具等进行日常检查，
首项明确行为的履行义务
-/
def check_efdbfeede6b7_47 : Rule :=
  ⟨"燃气用户", "本分句依上下文确定的适用主体", "", "对户内燃气设施及燃气燃烧器具等进行日常检查", .duty⟩
theorem rule_efdbfeede6b7_47 (e : Evidence) :
    review check_efdbfeede6b7_47 e = outcome check_efdbfeede6b7_47.mode true ↔ e.sameEvent = true ∧
    e.applies check_efdbfeede6b7_47.context = .yes ∧ e.party check_efdbfeede6b7_47.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_efdbfeede6b7_47.action = .yes ∧ qualification check_efdbfeede6b7_47 e = .yes :=
  review_iff check_efdbfeede6b7_47 e
example : tests check_efdbfeede6b7_47 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《长春市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301862577b86747b3
原文节选
第四十八条（节选）　县（市）区人民政府派驻机构及其工作人员不接受街道办事处的统筹协调、指挥调度的，街道办事处有权向其派出部门提出处理建议，
首项明确行为的行使权利
-/
def check_f05c7bb461dc_48 : Rule :=
  ⟨"县（市）区人民政府派驻机构及其工作人员不接受街道办事处的统筹协调、指挥调度的", "街道办事处", "", "向其派出部门提出处理建议", .right⟩
theorem rule_f05c7bb461dc_48 (e : Evidence) :
    review check_f05c7bb461dc_48 e = outcome check_f05c7bb461dc_48.mode true ↔ e.sameEvent = true ∧
    e.applies check_f05c7bb461dc_48.context = .yes ∧ e.party check_f05c7bb461dc_48.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f05c7bb461dc_48.action = .yes ∧ qualification check_f05c7bb461dc_48 e = .yes :=
  review_iff check_f05c7bb461dc_48 e
example : tests check_f05c7bb461dc_48 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
