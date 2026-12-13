import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第三十条（节选）　常务委员会组成人员可以个人或者若干人联合就地方性法规案中有关的重要问题进行调研、论证。
可选事项正反记录核对
-/
def check_f499fe853f4c_30 : Rule :=
  ⟨"常务委员会组成人员", .choice, "个人或者若干人联合就地方性法规案中有关的重要问题进行调研、论证"⟩
theorem rule_f499fe853f4c_30 (e : Evidence) :
    (review check_f499fe853f4c_30 e = present check_f499fe853f4c_30.mode ↔ eligible check_f499fe853f4c_30 e ∧
      e.confirms check_f499fe853f4c_30.conduct = .yes ∧ e.refutes check_f499fe853f4c_30.conduct = .no) ∧
    (review check_f499fe853f4c_30 e = absent check_f499fe853f4c_30.mode ↔ eligible check_f499fe853f4c_30 e ∧
      e.confirms check_f499fe853f4c_30.conduct = .no ∧ e.refutes check_f499fe853f4c_30.conduct = .yes) ∧
    (review check_f499fe853f4c_30 e = .conflict ↔ eligible check_f499fe853f4c_30 e ∧
      e.confirms check_f499fe853f4c_30.conduct = .yes ∧ e.refutes check_f499fe853f4c_30.conduct = .yes) :=
  outcomes check_f499fe853f4c_30 e
example : tests check_f499fe853f4c_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《三亚市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685a5177d1f2d
原文节选
第五十六条（节选）　地方性法规被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_f499fe853f4c_56 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_f499fe853f4c_56 (e : Evidence) :
    (review check_f499fe853f4c_56 e = present check_f499fe853f4c_56.mode ↔ eligible check_f499fe853f4c_56 e ∧
      e.confirms check_f499fe853f4c_56.conduct = .yes ∧ e.refutes check_f499fe853f4c_56.conduct = .no) ∧
    (review check_f499fe853f4c_56 e = absent check_f499fe853f4c_56.mode ↔ eligible check_f499fe853f4c_56 e ∧
      e.confirms check_f499fe853f4c_56.conduct = .no ∧ e.refutes check_f499fe853f4c_56.conduct = .yes) ∧
    (review check_f499fe853f4c_56 e = .conflict ↔ eligible check_f499fe853f4c_56 e ∧
      e.confirms check_f499fe853f4c_56.conduct = .yes ∧ e.refutes check_f499fe853f4c_56.conduct = .yes) :=
  outcomes check_f499fe853f4c_56 e
example : tests check_f499fe853f4c_56 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第十二条（节选）　建设单位或者个人在申请规划许可时，应当提交历史文化保护方案。
应为事项正反记录核对
-/
def check_f3a2a7d50f39_12 : Rule :=
  ⟨"建设单位或者个人在申请规划许可时，", .duty, "提交历史文化保护方案"⟩
theorem rule_f3a2a7d50f39_12 (e : Evidence) :
    (review check_f3a2a7d50f39_12 e = present check_f3a2a7d50f39_12.mode ↔ eligible check_f3a2a7d50f39_12 e ∧
      e.confirms check_f3a2a7d50f39_12.conduct = .yes ∧ e.refutes check_f3a2a7d50f39_12.conduct = .no) ∧
    (review check_f3a2a7d50f39_12 e = absent check_f3a2a7d50f39_12.mode ↔ eligible check_f3a2a7d50f39_12 e ∧
      e.confirms check_f3a2a7d50f39_12.conduct = .no ∧ e.refutes check_f3a2a7d50f39_12.conduct = .yes) ∧
    (review check_f3a2a7d50f39_12 e = .conflict ↔ eligible check_f3a2a7d50f39_12 e ∧
      e.confirms check_f3a2a7d50f39_12.conduct = .yes ∧ e.refutes check_f3a2a7d50f39_12.conduct = .yes) :=
  outcomes check_f3a2a7d50f39_12 e
example : tests check_f3a2a7d50f39_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第二十一条（节选）　崖州区人民政府应当将保护责任人的确定结果以及历史建筑的保护和使用要求书面告知保护责任人。
应为事项正反记录核对
-/
def check_f3a2a7d50f39_21 : Rule :=
  ⟨"崖州区人民政府", .duty, "将保护责任人的确定结果以及历史建筑的保护和使用要求书面告知保护责任人"⟩
theorem rule_f3a2a7d50f39_21 (e : Evidence) :
    (review check_f3a2a7d50f39_21 e = present check_f3a2a7d50f39_21.mode ↔ eligible check_f3a2a7d50f39_21 e ∧
      e.confirms check_f3a2a7d50f39_21.conduct = .yes ∧ e.refutes check_f3a2a7d50f39_21.conduct = .no) ∧
    (review check_f3a2a7d50f39_21 e = absent check_f3a2a7d50f39_21.mode ↔ eligible check_f3a2a7d50f39_21 e ∧
      e.confirms check_f3a2a7d50f39_21.conduct = .no ∧ e.refutes check_f3a2a7d50f39_21.conduct = .yes) ∧
    (review check_f3a2a7d50f39_21 e = .conflict ↔ eligible check_f3a2a7d50f39_21 e ∧
      e.confirms check_f3a2a7d50f39_21.conduct = .yes ∧ e.refutes check_f3a2a7d50f39_21.conduct = .yes) :=
  outcomes check_f3a2a7d50f39_21 e
example : tests check_f3a2a7d50f39_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文节选
第三十一条（节选）　停车场用于经营的，经营者应当依法办理商事登记、税务信息确认等手续。
应为事项正反记录核对
-/
def check_1c2267857186_31 : Rule :=
  ⟨"停车场用于经营的，经营者", .duty, "依法办理商事登记、税务信息确认等手续"⟩
theorem rule_1c2267857186_31 (e : Evidence) :
    (review check_1c2267857186_31 e = present check_1c2267857186_31.mode ↔ eligible check_1c2267857186_31 e ∧
      e.confirms check_1c2267857186_31.conduct = .yes ∧ e.refutes check_1c2267857186_31.conduct = .no) ∧
    (review check_1c2267857186_31 e = absent check_1c2267857186_31.mode ↔ eligible check_1c2267857186_31 e ∧
      e.confirms check_1c2267857186_31.conduct = .no ∧ e.refutes check_1c2267857186_31.conduct = .yes) ∧
    (review check_1c2267857186_31 e = .conflict ↔ eligible check_1c2267857186_31 e ∧
      e.confirms check_1c2267857186_31.conduct = .yes ∧ e.refutes check_1c2267857186_31.conduct = .yes) :=
  outcomes check_1c2267857186_31 e
example : tests check_1c2267857186_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第四条（节选）　爱国卫生工作应当以人民健康为中心，坚持党委领导、政府主导、部门协作、属地管理、全员参与、科学治理、预防为主、群防群控、社会监督的原则。
应为事项正反记录核对
-/
def check_d457c7ee24ad_4 : Rule :=
  ⟨"爱国卫生工作", .duty, "以人民健康为中心，坚持党委领导、政府主导、部门协作、属地管理、全员参与、科学治理、预防为主、群防群控、社会监督的原则"⟩
theorem rule_d457c7ee24ad_4 (e : Evidence) :
    (review check_d457c7ee24ad_4 e = present check_d457c7ee24ad_4.mode ↔ eligible check_d457c7ee24ad_4 e ∧
      e.confirms check_d457c7ee24ad_4.conduct = .yes ∧ e.refutes check_d457c7ee24ad_4.conduct = .no) ∧
    (review check_d457c7ee24ad_4 e = absent check_d457c7ee24ad_4.mode ↔ eligible check_d457c7ee24ad_4 e ∧
      e.confirms check_d457c7ee24ad_4.conduct = .no ∧ e.refutes check_d457c7ee24ad_4.conduct = .yes) ∧
    (review check_d457c7ee24ad_4 e = .conflict ↔ eligible check_d457c7ee24ad_4 e ∧
      e.confirms check_d457c7ee24ad_4.conduct = .yes ∧ e.refutes check_d457c7ee24ad_4.conduct = .yes) :=
  outcomes check_d457c7ee24ad_4 e
example : tests check_d457c7ee24ad_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第三十三条（节选）　食品生产经营单位应当建立并执行从业人员健康管理制度。
应为事项正反记录核对
-/
def check_d457c7ee24ad_33 : Rule :=
  ⟨"食品生产经营单位", .duty, "建立并执行从业人员健康管理制度"⟩
theorem rule_d457c7ee24ad_33 (e : Evidence) :
    (review check_d457c7ee24ad_33 e = present check_d457c7ee24ad_33.mode ↔ eligible check_d457c7ee24ad_33 e ∧
      e.confirms check_d457c7ee24ad_33.conduct = .yes ∧ e.refutes check_d457c7ee24ad_33.conduct = .no) ∧
    (review check_d457c7ee24ad_33 e = absent check_d457c7ee24ad_33.mode ↔ eligible check_d457c7ee24ad_33 e ∧
      e.confirms check_d457c7ee24ad_33.conduct = .no ∧ e.refutes check_d457c7ee24ad_33.conduct = .yes) ∧
    (review check_d457c7ee24ad_33 e = .conflict ↔ eligible check_d457c7ee24ad_33 e ∧
      e.confirms check_d457c7ee24ad_33.conduct = .yes ∧ e.refutes check_d457c7ee24ad_33.conduct = .yes) :=
  outcomes check_d457c7ee24ad_33 e
example : tests check_d457c7ee24ad_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《三亚市电梯安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018eeed0c8aa43e2
原文节选
第十九条（节选）　电梯安全评估机构应当出具评估报告，并对评估结论负责。
应为事项正反记录核对
-/
def check_c81e1785719e_19 : Rule :=
  ⟨"电梯安全评估机构", .duty, "出具评估报告，并对评估结论负责"⟩
theorem rule_c81e1785719e_19 (e : Evidence) :
    (review check_c81e1785719e_19 e = present check_c81e1785719e_19.mode ↔ eligible check_c81e1785719e_19 e ∧
      e.confirms check_c81e1785719e_19.conduct = .yes ∧ e.refutes check_c81e1785719e_19.conduct = .no) ∧
    (review check_c81e1785719e_19 e = absent check_c81e1785719e_19.mode ↔ eligible check_c81e1785719e_19 e ∧
      e.confirms check_c81e1785719e_19.conduct = .no ∧ e.refutes check_c81e1785719e_19.conduct = .yes) ∧
    (review check_c81e1785719e_19 e = .conflict ↔ eligible check_c81e1785719e_19 e ∧
      e.confirms check_c81e1785719e_19.conduct = .yes ∧ e.refutes check_c81e1785719e_19.conduct = .yes) :=
  outcomes check_c81e1785719e_19 e
example : tests check_c81e1785719e_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第八条（节选）　常务委员会会议应当在会议举行前将会议日期和议程草案通知常务委员会组成人员和列席会议的部门及人员。
应为事项正反记录核对
-/
def check_5c7e6830570b_8 : Rule :=
  ⟨"常务委员会会议", .duty, "在会议举行前将会议日期和议程草案通知常务委员会组成人员和列席会议的部门及人员"⟩
theorem rule_5c7e6830570b_8 (e : Evidence) :
    (review check_5c7e6830570b_8 e = present check_5c7e6830570b_8.mode ↔ eligible check_5c7e6830570b_8 e ∧
      e.confirms check_5c7e6830570b_8.conduct = .yes ∧ e.refutes check_5c7e6830570b_8.conduct = .no) ∧
    (review check_5c7e6830570b_8 e = absent check_5c7e6830570b_8.mode ↔ eligible check_5c7e6830570b_8 e ∧
      e.confirms check_5c7e6830570b_8.conduct = .no ∧ e.refutes check_5c7e6830570b_8.conduct = .yes) ∧
    (review check_5c7e6830570b_8 e = .conflict ↔ eligible check_5c7e6830570b_8 e ∧
      e.confirms check_5c7e6830570b_8.conduct = .yes ∧ e.refutes check_5c7e6830570b_8.conduct = .yes) :=
  outcomes check_5c7e6830570b_8 e
example : tests check_5c7e6830570b_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《三沙市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc76182f07438
原文节选
第十七条（节选）　提请人事任免案，提请任免的机关应当同时附送人员任免的有关材料。
应为事项正反记录核对
-/
def check_5c7e6830570b_17 : Rule :=
  ⟨"提请人事任免案，提请任免的机关", .duty, "同时附送人员任免的有关材料"⟩
theorem rule_5c7e6830570b_17 (e : Evidence) :
    (review check_5c7e6830570b_17 e = present check_5c7e6830570b_17.mode ↔ eligible check_5c7e6830570b_17 e ∧
      e.confirms check_5c7e6830570b_17.conduct = .yes ∧ e.refutes check_5c7e6830570b_17.conduct = .no) ∧
    (review check_5c7e6830570b_17 e = absent check_5c7e6830570b_17.mode ↔ eligible check_5c7e6830570b_17 e ∧
      e.confirms check_5c7e6830570b_17.conduct = .no ∧ e.refutes check_5c7e6830570b_17.conduct = .yes) ∧
    (review check_5c7e6830570b_17 e = .conflict ↔ eligible check_5c7e6830570b_17 e ∧
      e.confirms check_5c7e6830570b_17.conduct = .yes ∧ e.refutes check_5c7e6830570b_17.conduct = .yes) :=
  outcomes check_5c7e6830570b_17 e
example : tests check_5c7e6830570b_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
