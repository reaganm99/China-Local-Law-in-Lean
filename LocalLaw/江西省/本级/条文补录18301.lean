import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《江西省人民代表大会常务委员会主任会议议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862f9312205
原文节选
第八条（节选）　在主任会议举行的三日前，常务委员会办公厅应将会议议题、开会日期和地点通知主任会议组成人员，并将会议文件同时送达主任会议组成人员。
单字义务词与办理场合与履行记录
-/
def check_cd2936a0c4cb_8 : Rule :=
  ⟨"在主任会议举行的三日前，常务委员会办公厅", .event, "应将会议议题、开会日期和地点通知主任会议组成人员，并将会议文件同时送达主任会议组成人员"⟩
theorem rule_cd2936a0c4cb_8 (e : Evidence) :
    review check_cd2936a0c4cb_8 e = .supports ↔ e.scope check_cd2936a0c4cb_8.lead = .yes ∧
      e.subject check_cd2936a0c4cb_8.lead = .yes ∧ frameMatches check_cd2936a0c4cb_8 e = .yes ∧ e.excepted = .no ∧
      found check_cd2936a0c4cb_8 e true = true ∧ found check_cd2936a0c4cb_8 e false = false :=
  support_iff check_cd2936a0c4cb_8 e
example : tests check_cd2936a0c4cb_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《江西省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ac73a9f2496
原文节选
第二十七条（节选）　参与科技成果转化的有关单位及其职工均应遵守国家有关技术秘密管理的规定，签订保守科技成果技术秘密协议，共同维护技术秘密保护制度。
单字义务词与主语或事项与履行记录
-/
def check_496b06ea21d0_27 : Rule :=
  ⟨"参与科技成果转化的有关单位及其职工均", .subject, "应遵守国家有关技术秘密管理的规定，签订保守科技成果技术秘密协议，共同维护技术秘密保护制度"⟩
theorem rule_496b06ea21d0_27 (e : Evidence) :
    review check_496b06ea21d0_27 e = .supports ↔ e.scope check_496b06ea21d0_27.lead = .yes ∧
      e.subject check_496b06ea21d0_27.lead = .yes ∧ frameMatches check_496b06ea21d0_27 e = .yes ∧ e.excepted = .no ∧
      found check_496b06ea21d0_27 e true = true ∧ found check_496b06ea21d0_27 e false = false :=
  support_iff check_496b06ea21d0_27 e
example : tests check_496b06ea21d0_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第五十六条（节选）　罢免县级和乡级的人民代表大会代表，须经原选区过半数的选民通过。
单字义务词与主语或事项与履行记录
-/
def check_a29e12877af3_56 : Rule :=
  ⟨"罢免县级和乡级的人民代表大会代表，", .subject, "须经原选区过半数的选民通过"⟩
theorem rule_a29e12877af3_56 (e : Evidence) :
    review check_a29e12877af3_56 e = .supports ↔ e.scope check_a29e12877af3_56.lead = .yes ∧
      e.subject check_a29e12877af3_56.lead = .yes ∧ frameMatches check_a29e12877af3_56 e = .yes ∧ e.excepted = .no ∧
      found check_a29e12877af3_56 e true = true ∧ found check_a29e12877af3_56 e false = false :=
  support_iff check_a29e12877af3_56 e
example : tests check_a29e12877af3_56 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第五十九条（节选）　接受辞职请求的决定，须报上一级人民代表大会常务委员会备案、公告。
单字义务词与主语或事项与履行记录
-/
def check_a29e12877af3_59 : Rule :=
  ⟨"接受辞职请求的决定，", .subject, "须报上一级人民代表大会常务委员会备案、公告"⟩
theorem rule_a29e12877af3_59 (e : Evidence) :
    review check_a29e12877af3_59 e = .supports ↔ e.scope check_a29e12877af3_59.lead = .yes ∧
      e.subject check_a29e12877af3_59.lead = .yes ∧ frameMatches check_a29e12877af3_59 e = .yes ∧ e.excepted = .no ∧
      found check_a29e12877af3_59 e true = true ∧ found check_a29e12877af3_59 e false = false :=
  support_iff check_a29e12877af3_59 e
example : tests check_a29e12877af3_59 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第二十三条（节选）　以划拨方式取得的土地使用权，经有批准权的人民政府批准，准予转让的，受让方应到土地所在地的市、县人民政府土地主管部门办理土地使用权出让手续，并按规定缴纳土地使用权出让金。
单字义务词与前件与履行记录
-/
def check_0a05f7f7fd9a_23 : Rule :=
  ⟨"以划拨方式取得的土地使用权，经有批准权的人民政府批准，准予转让的，受让方", .condition, "应到土地所在地的市、县人民政府土地主管部门办理土地使用权出让手续，并按规定缴纳土地使用权出让金"⟩
theorem rule_0a05f7f7fd9a_23 (e : Evidence) :
    review check_0a05f7f7fd9a_23 e = .supports ↔ e.scope check_0a05f7f7fd9a_23.lead = .yes ∧
      e.subject check_0a05f7f7fd9a_23.lead = .yes ∧ frameMatches check_0a05f7f7fd9a_23 e = .yes ∧ e.excepted = .no ∧
      found check_0a05f7f7fd9a_23 e true = true ∧ found check_0a05f7f7fd9a_23 e false = false :=
  support_iff check_0a05f7f7fd9a_23 e
example : tests check_0a05f7f7fd9a_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《江西省山林权属争议调解处理办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ddd270a90e76
原文节选
第十九条（节选）　有关单位、个人有义务配合和协助乡（镇）人民政府或自然资源主管部门调查，如实提供材料，需要时应出具书面证明。
单字义务词与办理场合与履行记录
-/
def check_a044e6e804ab_19 : Rule :=
  ⟨"有关单位、个人有义务配合和协助乡（镇）人民政府或自然资源主管部门调查，如实提供材料，需要时", .event, "应出具书面证明"⟩
theorem rule_a044e6e804ab_19 (e : Evidence) :
    review check_a044e6e804ab_19 e = .supports ↔ e.scope check_a044e6e804ab_19.lead = .yes ∧
      e.subject check_a044e6e804ab_19.lead = .yes ∧ frameMatches check_a044e6e804ab_19 e = .yes ∧ e.excepted = .no ∧
      found check_a044e6e804ab_19 e true = true ∧ found check_a044e6e804ab_19 e false = false :=
  support_iff check_a044e6e804ab_19 e
example : tests check_a044e6e804ab_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《江西省渡口管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb59f2c907c9
原文节选
第六条（节选）　客、货流量较大的渡口，应设置候船室或风雨亭（棚）。
单字义务词与主语或事项与履行记录
-/
def check_d7b5c707d80f_6 : Rule :=
  ⟨"客、货流量较大的渡口，", .subject, "应设置候船室或风雨亭（棚）"⟩
theorem rule_d7b5c707d80f_6 (e : Evidence) :
    review check_d7b5c707d80f_6 e = .supports ↔ e.scope check_d7b5c707d80f_6.lead = .yes ∧
      e.subject check_d7b5c707d80f_6.lead = .yes ∧ frameMatches check_d7b5c707d80f_6 e = .yes ∧ e.excepted = .no ∧
      found check_d7b5c707d80f_6 e true = true ∧ found check_d7b5c707d80f_6 e false = false :=
  support_iff check_d7b5c707d80f_6 e
example : tests check_d7b5c707d80f_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
