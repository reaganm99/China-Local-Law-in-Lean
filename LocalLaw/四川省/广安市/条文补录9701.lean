import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第五条（节选）　地方立法应当从实际需要出发，适应经济社会发展和全面深化改革要求，依法科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_a86f31bf00d7_5 : Rule :=
  ⟨"地方立法", .duty, "从实际需要出发，适应经济社会发展和全面深化改革要求，依法科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_a86f31bf00d7_5 (e : Evidence) :
    (review check_a86f31bf00d7_5 e = present check_a86f31bf00d7_5.mode ↔ eligible check_a86f31bf00d7_5 e ∧
      e.confirms check_a86f31bf00d7_5.conduct = .yes ∧ e.refutes check_a86f31bf00d7_5.conduct = .no) ∧
    (review check_a86f31bf00d7_5 e = absent check_a86f31bf00d7_5.mode ↔ eligible check_a86f31bf00d7_5 e ∧
      e.confirms check_a86f31bf00d7_5.conduct = .no ∧ e.refutes check_a86f31bf00d7_5.conduct = .yes) ∧
    (review check_a86f31bf00d7_5 e = .conflict ↔ eligible check_a86f31bf00d7_5 e ∧
      e.confirms check_a86f31bf00d7_5.conduct = .yes ∧ e.refutes check_a86f31bf00d7_5.conduct = .yes) :=
  outcomes check_a86f31bf00d7_5 e
example : tests check_a86f31bf00d7_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第六条（节选）　地方立法应当以人民为中心，体现人民的意志，尊重和保障人权，保障和促进社会公平正义。
应为事项正反记录核对
-/
def check_a86f31bf00d7_6 : Rule :=
  ⟨"地方立法", .duty, "以人民为中心，体现人民的意志，尊重和保障人权，保障和促进社会公平正义"⟩
theorem rule_a86f31bf00d7_6 (e : Evidence) :
    (review check_a86f31bf00d7_6 e = present check_a86f31bf00d7_6.mode ↔ eligible check_a86f31bf00d7_6 e ∧
      e.confirms check_a86f31bf00d7_6.conduct = .yes ∧ e.refutes check_a86f31bf00d7_6.conduct = .no) ∧
    (review check_a86f31bf00d7_6 e = absent check_a86f31bf00d7_6.mode ↔ eligible check_a86f31bf00d7_6 e ∧
      e.confirms check_a86f31bf00d7_6.conduct = .no ∧ e.refutes check_a86f31bf00d7_6.conduct = .yes) ∧
    (review check_a86f31bf00d7_6 e = .conflict ↔ eligible check_a86f31bf00d7_6 e ∧
      e.confirms check_a86f31bf00d7_6.conduct = .yes ∧ e.refutes check_a86f31bf00d7_6.conduct = .yes) :=
  outcomes check_a86f31bf00d7_6 e
example : tests check_a86f31bf00d7_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_a86f31bf00d7_7 : Rule :=
  ⟨"地方立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国和以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_a86f31bf00d7_7 (e : Evidence) :
    (review check_a86f31bf00d7_7 e = present check_a86f31bf00d7_7.mode ↔ eligible check_a86f31bf00d7_7 e ∧
      e.confirms check_a86f31bf00d7_7.conduct = .yes ∧ e.refutes check_a86f31bf00d7_7.conduct = .no) ∧
    (review check_a86f31bf00d7_7 e = absent check_a86f31bf00d7_7.mode ↔ eligible check_a86f31bf00d7_7 e ∧
      e.confirms check_a86f31bf00d7_7.conduct = .no ∧ e.refutes check_a86f31bf00d7_7.conduct = .yes) ∧
    (review check_a86f31bf00d7_7 e = .conflict ↔ eligible check_a86f31bf00d7_7 e ∧
      e.confirms check_a86f31bf00d7_7.conduct = .yes ∧ e.refutes check_a86f31bf00d7_7.conduct = .yes) :=
  outcomes check_a86f31bf00d7_7 e
example : tests check_a86f31bf00d7_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广安市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601965ceb57bf2307
原文节选
第二十二条（节选）　有关专门委员会、常务委员会办事工作机构负责起草或者组织有关单位起草地方性法规草案，市人民政府法制机构及有关单位应当按照要求参与配合。
应为事项正反记录核对
-/
def check_a86f31bf00d7_22 : Rule :=
  ⟨"有关专门委员会、常务委员会办事工作机构负责起草或者组织有关单位起草地方性法规草案，市人民政府法制机构及有关单位", .duty, "按照要求参与配合"⟩
theorem rule_a86f31bf00d7_22 (e : Evidence) :
    (review check_a86f31bf00d7_22 e = present check_a86f31bf00d7_22.mode ↔ eligible check_a86f31bf00d7_22 e ∧
      e.confirms check_a86f31bf00d7_22.conduct = .yes ∧ e.refutes check_a86f31bf00d7_22.conduct = .no) ∧
    (review check_a86f31bf00d7_22 e = absent check_a86f31bf00d7_22.mode ↔ eligible check_a86f31bf00d7_22 e ∧
      e.confirms check_a86f31bf00d7_22.conduct = .no ∧ e.refutes check_a86f31bf00d7_22.conduct = .yes) ∧
    (review check_a86f31bf00d7_22 e = .conflict ↔ eligible check_a86f31bf00d7_22 e ∧
      e.confirms check_a86f31bf00d7_22.conduct = .yes ∧ e.refutes check_a86f31bf00d7_22.conduct = .yes) :=
  outcomes check_a86f31bf00d7_22 e
example : tests check_a86f31bf00d7_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广安市城乡污水处理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24ba9aea705c
原文节选
第十四条（节选）　公共污水管网未覆盖的宾馆、餐饮、洗车企业等企业事业单位和其他生产经营者应当自建配套的水污染物处理设施或者采取其他收集处理水污染物的措施，确保其排放的污水符合污染物排放标准。
应为事项正反记录核对
-/
def check_7a56283a42de_14 : Rule :=
  ⟨"公共污水管网未覆盖的宾馆、餐饮、洗车企业等企业事业单位和其他生产经营者", .duty, "自建配套的水污染物处理设施或者采取其他收集处理水污染物的措施，确保其排放的污水符合污染物排放标准"⟩
theorem rule_7a56283a42de_14 (e : Evidence) :
    (review check_7a56283a42de_14 e = present check_7a56283a42de_14.mode ↔ eligible check_7a56283a42de_14 e ∧
      e.confirms check_7a56283a42de_14.conduct = .yes ∧ e.refutes check_7a56283a42de_14.conduct = .no) ∧
    (review check_7a56283a42de_14 e = absent check_7a56283a42de_14.mode ↔ eligible check_7a56283a42de_14 e ∧
      e.confirms check_7a56283a42de_14.conduct = .no ∧ e.refutes check_7a56283a42de_14.conduct = .yes) ∧
    (review check_7a56283a42de_14 e = .conflict ↔ eligible check_7a56283a42de_14 e ∧
      e.confirms check_7a56283a42de_14.conduct = .yes ∧ e.refutes check_7a56283a42de_14.conduct = .yes) :=
  outcomes check_7a56283a42de_14 e
example : tests check_7a56283a42de_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第二十一条（节选）　户外广告、招牌以及标牌、交通标识等设施的设置应当符合城市容貌标准和技术规范的要求，保持安全、完好、整洁，符合城市特色、街区特点，与主体建筑风格和周边市容景观相协调。
应为事项正反记录核对
-/
def check_74345f4028a3_21 : Rule :=
  ⟨"户外广告、招牌以及标牌、交通标识等设施的设置", .duty, "符合城市容貌标准和技术规范的要求，保持安全、完好、整洁，符合城市特色、街区特点，与主体建筑风格和周边市容景观相协调"⟩
theorem rule_74345f4028a3_21 (e : Evidence) :
    (review check_74345f4028a3_21 e = present check_74345f4028a3_21.mode ↔ eligible check_74345f4028a3_21 e ∧
      e.confirms check_74345f4028a3_21.conduct = .yes ∧ e.refutes check_74345f4028a3_21.conduct = .no) ∧
    (review check_74345f4028a3_21 e = absent check_74345f4028a3_21.mode ↔ eligible check_74345f4028a3_21 e ∧
      e.confirms check_74345f4028a3_21.conduct = .no ∧ e.refutes check_74345f4028a3_21.conduct = .yes) ∧
    (review check_74345f4028a3_21 e = .conflict ↔ eligible check_74345f4028a3_21 e ∧
      e.confirms check_74345f4028a3_21.conduct = .yes ∧ e.refutes check_74345f4028a3_21.conduct = .yes) :=
  outcomes check_74345f4028a3_21 e
example : tests check_74345f4028a3_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广安市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855cd4c76e3919
原文节选
第四条（节选）　文明行为促进工作应当构建党委统一领导、政府组织实施、部门各负其责、社会协同推进、群众共同参与的工作格局，形成共建共治共享的长效工作机制。
应为事项正反记录核对
-/
def check_f7999c9f8478_4 : Rule :=
  ⟨"文明行为促进工作", .duty, "构建党委统一领导、政府组织实施、部门各负其责、社会协同推进、群众共同参与的工作格局，形成共建共治共享的长效工作机制"⟩
theorem rule_f7999c9f8478_4 (e : Evidence) :
    (review check_f7999c9f8478_4 e = present check_f7999c9f8478_4.mode ↔ eligible check_f7999c9f8478_4 e ∧
      e.confirms check_f7999c9f8478_4.conduct = .yes ∧ e.refutes check_f7999c9f8478_4.conduct = .no) ∧
    (review check_f7999c9f8478_4 e = absent check_f7999c9f8478_4.mode ↔ eligible check_f7999c9f8478_4 e ∧
      e.confirms check_f7999c9f8478_4.conduct = .no ∧ e.refutes check_f7999c9f8478_4.conduct = .yes) ∧
    (review check_f7999c9f8478_4 e = .conflict ↔ eligible check_f7999c9f8478_4 e ∧
      e.confirms check_f7999c9f8478_4.conduct = .yes ∧ e.refutes check_f7999c9f8478_4.conduct = .yes) :=
  outcomes check_f7999c9f8478_4 e
example : tests check_f7999c9f8478_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《广安市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca56239e05648
原文节选
第十一条（节选）　海绵城市设施应当与建设项目主体工程同步规划、同步设计、同步建设、同步验收、同步移交使用。
应为事项正反记录核对
-/
def check_5e4999fb96d6_11 : Rule :=
  ⟨"海绵城市设施", .duty, "与建设项目主体工程同步规划、同步设计、同步建设、同步验收、同步移交使用"⟩
theorem rule_5e4999fb96d6_11 (e : Evidence) :
    (review check_5e4999fb96d6_11 e = present check_5e4999fb96d6_11.mode ↔ eligible check_5e4999fb96d6_11 e ∧
      e.confirms check_5e4999fb96d6_11.conduct = .yes ∧ e.refutes check_5e4999fb96d6_11.conduct = .no) ∧
    (review check_5e4999fb96d6_11 e = absent check_5e4999fb96d6_11.mode ↔ eligible check_5e4999fb96d6_11 e ∧
      e.confirms check_5e4999fb96d6_11.conduct = .no ∧ e.refutes check_5e4999fb96d6_11.conduct = .yes) ∧
    (review check_5e4999fb96d6_11 e = .conflict ↔ eligible check_5e4999fb96d6_11 e ∧
      e.confirms check_5e4999fb96d6_11.conduct = .yes ∧ e.refutes check_5e4999fb96d6_11.conduct = .yes) :=
  outcomes check_5e4999fb96d6_11 e
example : tests check_5e4999fb96d6_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第二十八条（节选）　列入保护名录的文物、遗址、纪念地，邓小平故里管理局应当在其所在地设立保护标志，载明保护对象、保护范围、保护要求、责任单位。
应为事项正反记录核对
-/
def check_23d23624f703_28 : Rule :=
  ⟨"列入保护名录的文物、遗址、纪念地，邓小平故里管理局", .duty, "在其所在地设立保护标志，载明保护对象、保护范围、保护要求、责任单位"⟩
theorem rule_23d23624f703_28 (e : Evidence) :
    (review check_23d23624f703_28 e = present check_23d23624f703_28.mode ↔ eligible check_23d23624f703_28 e ∧
      e.confirms check_23d23624f703_28.conduct = .yes ∧ e.refutes check_23d23624f703_28.conduct = .no) ∧
    (review check_23d23624f703_28 e = absent check_23d23624f703_28.mode ↔ eligible check_23d23624f703_28 e ∧
      e.confirms check_23d23624f703_28.conduct = .no ∧ e.refutes check_23d23624f703_28.conduct = .yes) ∧
    (review check_23d23624f703_28 e = .conflict ↔ eligible check_23d23624f703_28 e ∧
      e.confirms check_23d23624f703_28.conduct = .yes ∧ e.refutes check_23d23624f703_28.conduct = .yes) :=
  outcomes check_23d23624f703_28 e
example : tests check_23d23624f703_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
