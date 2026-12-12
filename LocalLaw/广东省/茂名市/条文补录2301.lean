import LocalLaw.Linked

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第十九条（节选）　立法规划、立法计划及其调整情况应当向社会公布，并抄送省人民代表大会常务委员会法制工作机构。
并列行为核对
-/
def check_ef6133525b40_19 : Rule := ⟨"立法规划、立法计划及其调整情况", "向社会公布", .none, "抄送省人民代表大会常务委员会法制工作机构"⟩
theorem rule_ef6133525b40_19 (e : Evidence) :
    review check_ef6133525b40_19 e = .met ↔ fulfilled check_ef6133525b40_19 e :=
  met_iff check_ef6133525b40_19 e
example : tests check_ef6133525b40_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第二十七条（节选）　向市人民代表大会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_ef6133525b40_27 : Rule := ⟨"向市人民代表大会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_ef6133525b40_27 (e : Evidence) :
    review check_ef6133525b40_27 e = .met ↔ fulfilled check_ef6133525b40_27 e :=
  met_iff check_ef6133525b40_27 e
example : tests check_ef6133525b40_27 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《茂名市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921c8703413587
原文节选
第三十八条（节选）　向常务委员会提出地方性法规案，应当同时提出法规草案文本及其说明，并提供必要的参阅资料。
并列行为核对
-/
def check_ef6133525b40_38 : Rule := ⟨"向常务委员会提出地方性法规案，", "同时提出法规草案文本及其说明", .none, "提供必要的参阅资料"⟩
theorem rule_ef6133525b40_38 (e : Evidence) :
    review check_ef6133525b40_38 e = .met ↔ fulfilled check_ef6133525b40_38 e :=
  met_iff check_ef6133525b40_38 e
example : tests check_ef6133525b40_38 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《茂名市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b92f59469cd
原文节选
第三十条（节选）　镇人民政府、街道办事处、村（居）民委员会和社区物业服务人，应当在责任区域内合理设置公共信息栏，供单位和个人发布便民信息，并负责日常管理和保洁。
并列行为核对
-/
def check_7b314c82ae9d_30 : Rule := ⟨"镇人民政府、街道办事处、村（居）民委员会和社区物业服务人，", "在责任区域内合理设置公共信息栏，供单位和个人发布便民信息", .none, "负责日常管理和保洁"⟩
theorem rule_7b314c82ae9d_30 (e : Evidence) :
    review check_7b314c82ae9d_30 e = .met ↔ fulfilled check_7b314c82ae9d_30 e :=
  met_iff check_7b314c82ae9d_30 e
example : tests check_7b314c82ae9d_30 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《茂名市森林防火联防条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20ba234b11c42
原文节选
第九条（节选）　本市森林防火区实行网格化管理，各级林长应当划定网格区块并明确责任人。
并列行为核对
-/
def check_5b644322a57e_9 : Rule := ⟨"本市森林防火区实行网格化管理，各级林长", "划定网格区块", .none, "明确责任人"⟩
theorem rule_5b644322a57e_9 (e : Evidence) :
    review check_5b644322a57e_9 e = .met ↔ fulfilled check_5b644322a57e_9 e :=
  met_iff check_5b644322a57e_9 e
example : tests check_5b644322a57e_9 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

/- 《茂名市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bda59f7946ef8
原文节选
第二十二条（节选）　镇人民政府、街道办事处应当确定气象信息员，报当地气象主管机构备案，并定期开展培训。
并列时效核对
-/
def check_ed55f0012df8_22 : Rule := ⟨"镇人民政府、街道办事处", "确定气象信息员，报当地气象主管机构备案", .timing "定期", "开展培训"⟩
theorem rule_ed55f0012df8_22 (e : Evidence) :
    review check_ed55f0012df8_22 e = .met ↔ fulfilled check_ed55f0012df8_22 e :=
  met_iff check_ed55f0012df8_22 e
example : tests check_ed55f0012df8_22 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .detailMissing, .met, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《茂名市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20ba59f5a6ef3
原文节选
第十五条（节选）　镇人民政府、街道办事处应当根据生活垃圾处理专项规划，在城市管理和综合执法、住房城乡建设主管部门的指导下合理设置生活垃圾收集点，并公布附近区域生活垃圾收集点分布图、投放时间、分类投放管理责任人及联系方式。
并列行为核对
-/
def check_c7d9b1925f80_15 : Rule := ⟨"镇人民政府、街道办事处", "根据生活垃圾处理专项规划，在城市管理和综合执法、住房城乡建设主管部门的指导下合理设置生活垃圾收集点", .none, "公布附近区域生活垃圾收集点分布图、投放时间、分类投放管理责任人及联系方式"⟩
theorem rule_c7d9b1925f80_15 (e : Evidence) :
    review check_c7d9b1925f80_15 e = .met ↔ fulfilled check_c7d9b1925f80_15 e :=
  met_iff check_c7d9b1925f80_15 e
example : tests check_c7d9b1925f80_15 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
