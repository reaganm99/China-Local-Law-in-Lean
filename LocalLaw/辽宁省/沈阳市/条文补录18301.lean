import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第十一条（节选）　在公路上增设平面交叉道口，须依据国家有关规定经过批准，并按照国家规定的技术标准建设。
单字义务词与主语或事项与履行记录
-/
def check_1dd93ce1ee1b_11 : Rule :=
  ⟨"在公路上增设平面交叉道口，", .subject, "须依据国家有关规定经过批准，并按照国家规定的技术标准建设"⟩
theorem rule_1dd93ce1ee1b_11 (e : Evidence) :
    review check_1dd93ce1ee1b_11 e = .supports ↔ e.scope check_1dd93ce1ee1b_11.lead = .yes ∧
      e.subject check_1dd93ce1ee1b_11.lead = .yes ∧ frameMatches check_1dd93ce1ee1b_11 e = .yes ∧ e.excepted = .no ∧
      found check_1dd93ce1ee1b_11 e true = true ∧ found check_1dd93ce1ee1b_11 e false = false :=
  support_iff check_1dd93ce1ee1b_11 e
example : tests check_1dd93ce1ee1b_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e7e251db1
原文节选
第十二条（节选）　在前款范围内因抢险、防汛需要修筑堤坝、压缩或者拓宽河床的，须依法批准。
单字义务词与前件与履行记录
-/
def check_1dd93ce1ee1b_12 : Rule :=
  ⟨"在前款范围内因抢险、防汛需要修筑堤坝、压缩或者拓宽河床的，", .condition, "须依法批准"⟩
theorem rule_1dd93ce1ee1b_12 (e : Evidence) :
    review check_1dd93ce1ee1b_12 e = .supports ↔ e.scope check_1dd93ce1ee1b_12.lead = .yes ∧
      e.subject check_1dd93ce1ee1b_12.lead = .yes ∧ frameMatches check_1dd93ce1ee1b_12 e = .yes ∧ e.excepted = .no ∧
      found check_1dd93ce1ee1b_12 e true = true ∧ found check_1dd93ce1ee1b_12 e false = false :=
  support_iff check_1dd93ce1ee1b_12 e
example : tests check_1dd93ce1ee1b_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《沈阳市国民经济和社会发展计划审批监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e815a1db5
原文节选
第十一条（节选）　市人民政府调整年度国民经济和社会发展计划的方案一般应在每年的10月31日前提出。
单字义务词与主语或事项与履行记录
-/
def check_aec289d514b4_11 : Rule :=
  ⟨"市人民政府调整年度国民经济和社会发展计划的方案一般", .subject, "应在每年的10月31日前提出"⟩
theorem rule_aec289d514b4_11 (e : Evidence) :
    review check_aec289d514b4_11 e = .supports ↔ e.scope check_aec289d514b4_11.lead = .yes ∧
      e.subject check_aec289d514b4_11.lead = .yes ∧ frameMatches check_aec289d514b4_11 e = .yes ∧ e.excepted = .no ∧
      found check_aec289d514b4_11 e true = true ∧ found check_aec289d514b4_11 e false = false :=
  support_iff check_aec289d514b4_11 e
example : tests check_aec289d514b4_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6e896134e
原文节选
第二十八条（节选）　履带车、铁轮车或者超重、超高、超长车辆需要在城市道路上行驶的，事先须征得市政设施行政主管部门同意，并按照公安交通管理部门指定的时间、路线行驶。
单字义务词与前件与履行记录
-/
def check_986a460e49dd_28 : Rule :=
  ⟨"履带车、铁轮车或者超重、超高、超长车辆需要在城市道路上行驶的，事先", .condition, "须征得市政设施行政主管部门同意，并按照公安交通管理部门指定的时间、路线行驶"⟩
theorem rule_986a460e49dd_28 (e : Evidence) :
    review check_986a460e49dd_28 e = .supports ↔ e.scope check_986a460e49dd_28.lead = .yes ∧
      e.subject check_986a460e49dd_28.lead = .yes ∧ frameMatches check_986a460e49dd_28 e = .yes ∧ e.excepted = .no ∧
      found check_986a460e49dd_28 e true = true ∧ found check_986a460e49dd_28 e false = false :=
  support_iff check_986a460e49dd_28 e
example : tests check_986a460e49dd_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《沈阳市故宫、福陵和昭陵保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128022a9f43bd
原文节选
第十二条（节选）　公园围墙外的建筑物、构筑物的高度和建筑风格应与昭陵风貌相协调。
单字义务词与主语或事项与履行记录
-/
def check_61f5ef844891_12 : Rule :=
  ⟨"公园围墙外的建筑物、构筑物的高度和建筑风格", .subject, "应与昭陵风貌相协调"⟩
theorem rule_61f5ef844891_12 (e : Evidence) :
    review check_61f5ef844891_12 e = .supports ↔ e.scope check_61f5ef844891_12.lead = .yes ∧
      e.subject check_61f5ef844891_12.lead = .yes ∧ frameMatches check_61f5ef844891_12 e = .yes ∧ e.excepted = .no ∧
      found check_61f5ef844891_12 e true = true ∧ found check_61f5ef844891_12 e false = false :=
  support_iff check_61f5ef844891_12 e
example : tests check_61f5ef844891_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第二条（节选）　本市行政区域内的机关、社会团体、企事业单位及其他组织和公民，均应遵守本条例。
单字义务词与主语或事项与履行记录
-/
def check_8911e70accc4_2 : Rule :=
  ⟨"本市行政区域内的机关、社会团体、企事业单位及其他组织和公民，均", .subject, "应遵守本条例"⟩
theorem rule_8911e70accc4_2 (e : Evidence) :
    review check_8911e70accc4_2 e = .supports ↔ e.scope check_8911e70accc4_2.lead = .yes ∧
      e.subject check_8911e70accc4_2.lead = .yes ∧ frameMatches check_8911e70accc4_2 e = .yes ∧ e.excepted = .no ∧
      found check_8911e70accc4_2 e true = true ∧ found check_8911e70accc4_2 e false = false :=
  support_iff check_8911e70accc4_2 e
example : tests check_8911e70accc4_2 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《沈阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fede744010
原文节选
第二十六条（节选）　科普场所开展科普活动应向社会开放，改进科普工作形式和充实科普内容，提高科普工作质量，并建立健全科普管理的规章制度。
单字义务词与主语或事项与履行记录
-/
def check_8911e70accc4_26 : Rule :=
  ⟨"科普场所开展科普活动", .subject, "应向社会开放，改进科普工作形式和充实科普内容，提高科普工作质量，并建立健全科普管理的规章制度"⟩
theorem rule_8911e70accc4_26 (e : Evidence) :
    review check_8911e70accc4_26 e = .supports ↔ e.scope check_8911e70accc4_26.lead = .yes ∧
      e.subject check_8911e70accc4_26.lead = .yes ∧ frameMatches check_8911e70accc4_26 e = .yes ∧ e.excepted = .no ∧
      found check_8911e70accc4_26 e true = true ∧ found check_8911e70accc4_26 e false = false :=
  support_iff check_8911e70accc4_26 e
example : tests check_8911e70accc4_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
