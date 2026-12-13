import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第二十四条（节选）　设在乡镇行政区域内的中央、省、设区的市所属单位的职工，可以只参加县级人民代表大会代表的选举，不参加乡镇人民代表大会代表的选举。
同一主体整组行为的选择办理
-/
def check_27c48bbf3fdd_24 : Rule :=
  ⟨"本条适用范围与共同条件", "设在乡镇行政区域内的中央、省、设区的市所属单位的职工", "", "只参加县级人民代表大会代表的选举，不参加乡镇人民代表大会代表的选举", .choice⟩
theorem rule_27c48bbf3fdd_24 (e : Evidence) :
    review check_27c48bbf3fdd_24 e = outcome check_27c48bbf3fdd_24.mode true ↔ e.sameEvent = true ∧
    e.applies check_27c48bbf3fdd_24.context = .yes ∧ e.party check_27c48bbf3fdd_24.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_27c48bbf3fdd_24.action = .yes ∧ qualification check_27c48bbf3fdd_24 e = .yes :=
  review_iff check_27c48bbf3fdd_24 e
example : tests check_27c48bbf3fdd_24 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第三十六条（节选）　使用有毒有害原料、排放有毒有害物质、高耗能、污染物排放超过排放标准或者总量控制指标的企业应当依法开展强制性清洁生产审核。
同一主体整组行为的履行义务
-/
def check_451fcd34a361_36 : Rule :=
  ⟨"本条适用范围与共同条件", "使用有毒有害原料、排放有毒有害物质、高耗能、污染物排放超过排放标准或者总量控制指标的企业", "", "依法开展强制性清洁生产审核", .duty⟩
theorem rule_451fcd34a361_36 (e : Evidence) :
    review check_451fcd34a361_36 e = outcome check_451fcd34a361_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_451fcd34a361_36.context = .yes ∧ e.party check_451fcd34a361_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_451fcd34a361_36.action = .yes ∧ qualification check_451fcd34a361_36 e = .yes :=
  review_iff check_451fcd34a361_36 e
example : tests check_451fcd34a361_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第三十七条（节选）　国家机关、人民团体、企业事业单位以及其他组织应当建立健全内部平安建设工作制度，完善内部安全风险责任制度，落实各项安全防范措施，及时掌握本单位职工心理健康情况，对本单位职工开展社会安全责任教育。
同一主体整组行为的履行义务
-/
def check_55dd285e32aa_37 : Rule :=
  ⟨"本条适用范围与共同条件", "国家机关、人民团体、企业事业单位以及其他组织", "", "建立健全内部平安建设工作制度，完善内部安全风险责任制度，落实各项安全防范措施，及时掌握本单位职工心理健康情况，对本单位职工开展社会安全责任教育", .duty⟩
theorem rule_55dd285e32aa_37 (e : Evidence) :
    review check_55dd285e32aa_37 e = outcome check_55dd285e32aa_37.mode true ↔ e.sameEvent = true ∧
    e.applies check_55dd285e32aa_37.context = .yes ∧ e.party check_55dd285e32aa_37.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55dd285e32aa_37.action = .yes ∧ qualification check_55dd285e32aa_37 e = .yes :=
  review_iff check_55dd285e32aa_37 e
example : tests check_55dd285e32aa_37 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第二十九条（节选）　船舶发生海难事故，造成或者可能造成海洋环境重大污染损害的，海事管理机构有权依法采取强制清除、强制打捞或者强制拖航等应急处置措施，避免或者减少污染损害；
同一主体整组行为的行使权利
-/
def check_827a225daf50_29 : Rule :=
  ⟨"船舶发生海难事故，造成或者可能造成海洋环境重大污染损害的", "海事管理机构", "", "依法采取强制清除、强制打捞或者强制拖航等应急处置措施，避免或者减少污染损害", .right⟩
theorem rule_827a225daf50_29 (e : Evidence) :
    review check_827a225daf50_29 e = outcome check_827a225daf50_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_827a225daf50_29.context = .yes ∧ e.party check_827a225daf50_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_827a225daf50_29.action = .yes ∧ qualification check_827a225daf50_29 e = .yes :=
  review_iff check_827a225daf50_29 e
example : tests check_827a225daf50_29 =
    [.exercised, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .unusedRight, .pending, .exercised, .exercised] := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第二十五条（节选）　县级以上地方人民政府农业农村主管部门应当按照国家有关规定向牲畜定点屠宰场点派驻官方兽医。
同一主体整组行为的履行义务
-/
def check_f61940fa982d_25 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上地方人民政府农业农村主管部门", "", "按照国家有关规定向牲畜定点屠宰场点派驻官方兽医", .duty⟩
theorem rule_f61940fa982d_25 (e : Evidence) :
    review check_f61940fa982d_25 e = outcome check_f61940fa982d_25.mode true ↔ e.sameEvent = true ∧
    e.applies check_f61940fa982d_25.context = .yes ∧ e.party check_f61940fa982d_25.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_f61940fa982d_25.action = .yes ∧ qualification check_f61940fa982d_25 e = .yes :=
  review_iff check_f61940fa982d_25 e
example : tests check_f61940fa982d_25 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第七条（节选）　乡(镇)人民政府、城市街道办事处应当依法做好禁毒宣传教育、社区戒毒、社区康复工作。
同一主体整组行为的履行义务
-/
def check_573f0acfc483_7 : Rule :=
  ⟨"本条适用范围与共同条件", "乡(镇)人民政府、城市街道办事处", "", "依法做好禁毒宣传教育、社区戒毒、社区康复工作", .duty⟩
theorem rule_573f0acfc483_7 (e : Evidence) :
    review check_573f0acfc483_7 e = outcome check_573f0acfc483_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_573f0acfc483_7.context = .yes ∧ e.party check_573f0acfc483_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573f0acfc483_7.action = .yes ∧ qualification check_573f0acfc483_7 e = .yes :=
  review_iff check_573f0acfc483_7 e
example : tests check_573f0acfc483_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第十五条（节选）　国家机关、社会团体、企业事业单位和其他组织，应当对本单位工作人员进行禁毒宣传教育，落实禁毒责任制，做好禁毒工作。
同一主体整组行为的履行义务
-/
def check_573f0acfc483_15 : Rule :=
  ⟨"本条适用范围与共同条件", "国家机关、社会团体、企业事业单位和其他组织", "", "对本单位工作人员进行禁毒宣传教育，落实禁毒责任制，做好禁毒工作", .duty⟩
theorem rule_573f0acfc483_15 (e : Evidence) :
    review check_573f0acfc483_15 e = outcome check_573f0acfc483_15.mode true ↔ e.sameEvent = true ∧
    e.applies check_573f0acfc483_15.context = .yes ∧ e.party check_573f0acfc483_15.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573f0acfc483_15.action = .yes ∧ qualification check_573f0acfc483_15 e = .yes :=
  review_iff check_573f0acfc483_15 e
example : tests check_573f0acfc483_15 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第二十一条（节选）　上述场所的经营者、管理者应当予以协助配合。
同一主体整组行为的履行义务
-/
def check_573f0acfc483_21 : Rule :=
  ⟨"本条适用范围与共同条件", "上述场所的经营者、管理者", "", "予以协助配合", .duty⟩
theorem rule_573f0acfc483_21 (e : Evidence) :
    review check_573f0acfc483_21 e = outcome check_573f0acfc483_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_573f0acfc483_21.context = .yes ∧ e.party check_573f0acfc483_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573f0acfc483_21.action = .yes ∧ qualification check_573f0acfc483_21 e = .yes :=
  review_iff check_573f0acfc483_21 e
example : tests check_573f0acfc483_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f386743382
原文节选
第三十二条（节选）　公安机关应当对吸毒人员进行登记，根据吸毒人员的涉毒记录、现实表现、社会危害等情况进行综合评估，实行分级管控、帮助教育。
同一主体整组行为的履行义务
-/
def check_573f0acfc483_32 : Rule :=
  ⟨"本条适用范围与共同条件", "公安机关", "", "对吸毒人员进行登记，根据吸毒人员的涉毒记录、现实表现、社会危害等情况进行综合评估，实行分级管控、帮助教育", .duty⟩
theorem rule_573f0acfc483_32 (e : Evidence) :
    review check_573f0acfc483_32 e = outcome check_573f0acfc483_32.mode true ↔ e.sameEvent = true ∧
    e.applies check_573f0acfc483_32.context = .yes ∧ e.party check_573f0acfc483_32.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_573f0acfc483_32.action = .yes ∧ qualification check_573f0acfc483_32 e = .yes :=
  review_iff check_573f0acfc483_32 e
example : tests check_573f0acfc483_32 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第三十九条（节选）　县级以上地方人民政府负责管理地震工作的部门或者机构以及共青团、红十字会等社会团体和组织可以组织、动员社会力量组建地震灾害救援志愿者队伍，开展地震应急救援培训和演练。
同一主体整组行为的选择办理
-/
def check_184ed64d7549_39 : Rule :=
  ⟨"本条适用范围与共同条件", "县级以上地方人民政府负责管理地震工作的部门或者机构以及共青团、红十字会等社会团体和组织", "", "组织、动员社会力量组建地震灾害救援志愿者队伍，开展地震应急救援培训和演练", .choice⟩
theorem rule_184ed64d7549_39 (e : Evidence) :
    review check_184ed64d7549_39 e = outcome check_184ed64d7549_39.mode true ↔ e.sameEvent = true ∧
    e.applies check_184ed64d7549_39.context = .yes ∧ e.party check_184ed64d7549_39.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_184ed64d7549_39.action = .yes ∧ qualification check_184ed64d7549_39 e = .yes :=
  review_iff check_184ed64d7549_39 e
example : tests check_184ed64d7549_39 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
