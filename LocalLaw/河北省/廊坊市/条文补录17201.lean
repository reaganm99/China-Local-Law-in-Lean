import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《廊坊市公共卫生服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45cc82760af5
原文节选
第十九条（节选）　市、县（市、区）人民政府应当健全以疾病预防控制机构和专科疾病防治机构为骨干，医疗机构为依托，基层医疗卫生机构为网底，职责明确、能级分明、运转顺畅、上下协同、保障有力的疾病预防控制体系。
明确要求的主语或事项与履行记录
-/
def check_e6dcb20bf463_19 : Rule :=
  ⟨"市、县（市、区）人民政府", .subject, "应当健全以疾病预防控制机构和专科疾病防治机构为骨干，医疗机构为依托，基层医疗卫生机构为网底，职责明确、能级分明、运转顺畅、上下协同、保障有力的疾病预防控制体系"⟩
theorem rule_e6dcb20bf463_19 (e : Evidence) :
    review check_e6dcb20bf463_19 e = .supports ↔ e.scope check_e6dcb20bf463_19.lead = .yes ∧
      e.subject check_e6dcb20bf463_19.lead = .yes ∧ frameMatches check_e6dcb20bf463_19 e = .yes ∧ e.excepted = .no ∧
      found check_e6dcb20bf463_19 e true = true ∧ found check_e6dcb20bf463_19 e false = false :=
  support_iff check_e6dcb20bf463_19 e
example : tests check_e6dcb20bf463_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第十三条（节选）　距离乡镇卫生院超过十公里，或者人口超过十万人或者急救医疗资源短缺的乡镇村街应当至少设置一个急救站（点）。
明确要求的主语或事项与履行记录
-/
def check_47fff0524dc5_13 : Rule :=
  ⟨"距离乡镇卫生院超过十公里，或者人口超过十万人或者急救医疗资源短缺的乡镇村街", .subject, "应当至少设置一个急救站（点）"⟩
theorem rule_47fff0524dc5_13 (e : Evidence) :
    review check_47fff0524dc5_13 e = .supports ↔ e.scope check_47fff0524dc5_13.lead = .yes ∧
      e.subject check_47fff0524dc5_13.lead = .yes ∧ frameMatches check_47fff0524dc5_13 e = .yes ∧ e.excepted = .no ∧
      found check_47fff0524dc5_13 e true = true ∧ found check_47fff0524dc5_13 e false = false :=
  support_iff check_47fff0524dc5_13 e
example : tests check_47fff0524dc5_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第十七条（节选）　市、县（市、区）卫生健康行政主管部门应当在急救中心设立紧急医疗救援中心，承担突发公共事件的紧急医疗救援职责和任务。
明确要求的主语或事项与履行记录
-/
def check_47fff0524dc5_17 : Rule :=
  ⟨"市、县（市、区）卫生健康行政主管部门", .subject, "应当在急救中心设立紧急医疗救援中心，承担突发公共事件的紧急医疗救援职责和任务"⟩
theorem rule_47fff0524dc5_17 (e : Evidence) :
    review check_47fff0524dc5_17 e = .supports ↔ e.scope check_47fff0524dc5_17.lead = .yes ∧
      e.subject check_47fff0524dc5_17.lead = .yes ∧ frameMatches check_47fff0524dc5_17 e = .yes ∧ e.excepted = .no ∧
      found check_47fff0524dc5_17 e true = true ∧ found check_47fff0524dc5_17 e false = false :=
  support_iff check_47fff0524dc5_17 e
example : tests check_47fff0524dc5_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第二十三条（节选）　急救中心的指挥调度人员应当掌握医疗急救知识、院前医疗急救机构设置基本情况和院内医疗急救机构接诊能力，及时接听急救呼叫电话，询问并记录患者信息，根据国家、省和本市有关标准进行分类登记处理。
明确要求的主语或事项与履行记录
-/
def check_47fff0524dc5_23 : Rule :=
  ⟨"急救中心的指挥调度人员", .subject, "应当掌握医疗急救知识、院前医疗急救机构设置基本情况和院内医疗急救机构接诊能力，及时接听急救呼叫电话，询问并记录患者信息，根据国家、省和本市有关标准进行分类登记处理"⟩
theorem rule_47fff0524dc5_23 (e : Evidence) :
    review check_47fff0524dc5_23 e = .supports ↔ e.scope check_47fff0524dc5_23.lead = .yes ∧
      e.subject check_47fff0524dc5_23.lead = .yes ∧ frameMatches check_47fff0524dc5_23 e = .yes ∧ e.excepted = .no ∧
      found check_47fff0524dc5_23 e true = true ∧ found check_47fff0524dc5_23 e false = false :=
  support_iff check_47fff0524dc5_23 e
example : tests check_47fff0524dc5_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第二十六条（节选）　每辆院前急救救护车应当配齐医师、护士、驾驶员各一人；
明确要求的主语或事项与履行记录
-/
def check_47fff0524dc5_26 : Rule :=
  ⟨"每辆院前急救救护车", .subject, "应当配齐医师、护士、驾驶员各一人"⟩
theorem rule_47fff0524dc5_26 (e : Evidence) :
    review check_47fff0524dc5_26 e = .supports ↔ e.scope check_47fff0524dc5_26.lead = .yes ∧
      e.subject check_47fff0524dc5_26.lead = .yes ∧ frameMatches check_47fff0524dc5_26 e = .yes ∧ e.excepted = .no ∧
      found check_47fff0524dc5_26 e true = true ∧ found check_47fff0524dc5_26 e false = false :=
  support_iff check_47fff0524dc5_26 e
example : tests check_47fff0524dc5_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第二十九条（节选）　对接收的生活无着、流浪乞讨患者，医疗机构应当及时救治，并通知救助管理机构。
明确要求的主语或事项与履行记录
-/
def check_47fff0524dc5_29 : Rule :=
  ⟨"对接收的生活无着、流浪乞讨患者，医疗机构", .subject, "应当及时救治，并通知救助管理机构"⟩
theorem rule_47fff0524dc5_29 (e : Evidence) :
    review check_47fff0524dc5_29 e = .supports ↔ e.scope check_47fff0524dc5_29.lead = .yes ∧
      e.subject check_47fff0524dc5_29.lead = .yes ∧ frameMatches check_47fff0524dc5_29 e = .yes ∧ e.excepted = .no ∧
      found check_47fff0524dc5_29 e true = true ∧ found check_47fff0524dc5_29 e false = false :=
  support_iff check_47fff0524dc5_29 e
example : tests check_47fff0524dc5_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《廊坊市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e26f62e3fa9
原文节选
第三十三条（节选）　中医类别医师应当按照其执业范围从事院前医疗急救服务工作。
明确要求的主语或事项与履行记录
-/
def check_47fff0524dc5_33 : Rule :=
  ⟨"中医类别医师", .subject, "应当按照其执业范围从事院前医疗急救服务工作"⟩
theorem rule_47fff0524dc5_33 (e : Evidence) :
    review check_47fff0524dc5_33 e = .supports ↔ e.scope check_47fff0524dc5_33.lead = .yes ∧
      e.subject check_47fff0524dc5_33.lead = .yes ∧ frameMatches check_47fff0524dc5_33 e = .yes ∧ e.excepted = .no ∧
      found check_47fff0524dc5_33 e true = true ∧ found check_47fff0524dc5_33 e false = false :=
  support_iff check_47fff0524dc5_33 e
example : tests check_47fff0524dc5_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
