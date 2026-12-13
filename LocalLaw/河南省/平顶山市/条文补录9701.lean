import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《平顶山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182112af88e3361
原文节选
第七条（节选）　企业登记机关应当根据企业自主申报的经营范围，明确告知企业需要办理的许可事项，同时将需要申请许可的企业信息告知相关主管部门。
应为事项正反记录核对
-/
def check_06d138934ef5_7 : Rule :=
  ⟨"企业登记机关", .duty, "根据企业自主申报的经营范围，明确告知企业需要办理的许可事项，同时将需要申请许可的企业信息告知相关主管部门"⟩
theorem rule_06d138934ef5_7 (e : Evidence) :
    (review check_06d138934ef5_7 e = present check_06d138934ef5_7.mode ↔ eligible check_06d138934ef5_7 e ∧
      e.confirms check_06d138934ef5_7.conduct = .yes ∧ e.refutes check_06d138934ef5_7.conduct = .no) ∧
    (review check_06d138934ef5_7 e = absent check_06d138934ef5_7.mode ↔ eligible check_06d138934ef5_7 e ∧
      e.confirms check_06d138934ef5_7.conduct = .no ∧ e.refutes check_06d138934ef5_7.conduct = .yes) ∧
    (review check_06d138934ef5_7 e = .conflict ↔ eligible check_06d138934ef5_7 e ∧
      e.confirms check_06d138934ef5_7.conduct = .yes ∧ e.refutes check_06d138934ef5_7.conduct = .yes) :=
  outcomes check_06d138934ef5_7 e
example : tests check_06d138934ef5_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《平顶山市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d169fa0e63c03
原文节选
第十五条（节选）　环境协调区内，新建、改建、扩建房屋的，应当根据传统村落保护发展规划总体要求，做好自然环境控制，为核心保护区和建设控制地带提供良好的保护屏障和景观背景。
应为事项正反记录核对
-/
def check_de5ed7ab6582_15 : Rule :=
  ⟨"环境协调区内，新建、改建、扩建房屋的，", .duty, "根据传统村落保护发展规划总体要求，做好自然环境控制，为核心保护区和建设控制地带提供良好的保护屏障和景观背景"⟩
theorem rule_de5ed7ab6582_15 (e : Evidence) :
    (review check_de5ed7ab6582_15 e = present check_de5ed7ab6582_15.mode ↔ eligible check_de5ed7ab6582_15 e ∧
      e.confirms check_de5ed7ab6582_15.conduct = .yes ∧ e.refutes check_de5ed7ab6582_15.conduct = .no) ∧
    (review check_de5ed7ab6582_15 e = absent check_de5ed7ab6582_15.mode ↔ eligible check_de5ed7ab6582_15 e ∧
      e.confirms check_de5ed7ab6582_15.conduct = .no ∧ e.refutes check_de5ed7ab6582_15.conduct = .yes) ∧
    (review check_de5ed7ab6582_15 e = .conflict ↔ eligible check_de5ed7ab6582_15 e ∧
      e.confirms check_de5ed7ab6582_15.conduct = .yes ∧ e.refutes check_de5ed7ab6582_15.conduct = .yes) :=
  outcomes check_de5ed7ab6582_15 e
example : tests check_de5ed7ab6582_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《平顶山市农村自建住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101945d94fc3e57b4
原文节选
第十五条（节选）　乡镇人民政府应当按照不同村庄的风貌定位，引导村民按照设计图册建设住房。
应为事项正反记录核对
-/
def check_c797a636dfcc_15 : Rule :=
  ⟨"乡镇人民政府", .duty, "按照不同村庄的风貌定位，引导村民按照设计图册建设住房"⟩
theorem rule_c797a636dfcc_15 (e : Evidence) :
    (review check_c797a636dfcc_15 e = present check_c797a636dfcc_15.mode ↔ eligible check_c797a636dfcc_15 e ∧
      e.confirms check_c797a636dfcc_15.conduct = .yes ∧ e.refutes check_c797a636dfcc_15.conduct = .no) ∧
    (review check_c797a636dfcc_15 e = absent check_c797a636dfcc_15.mode ↔ eligible check_c797a636dfcc_15 e ∧
      e.confirms check_c797a636dfcc_15.conduct = .no ∧ e.refutes check_c797a636dfcc_15.conduct = .yes) ∧
    (review check_c797a636dfcc_15 e = .conflict ↔ eligible check_c797a636dfcc_15 e ∧
      e.confirms check_c797a636dfcc_15.conduct = .yes ∧ e.refutes check_c797a636dfcc_15.conduct = .yes) :=
  outcomes check_c797a636dfcc_15 e
example : tests check_c797a636dfcc_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《平顶山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bef5cec187d
原文节选
第二十二条（节选）　从事车辆清洗、维修、装饰的经营者，应当在室内或者院内作业，并对作业场所进出口进行硬化处理，设置沉淀排污设施，保持场所及周边路面整洁、无污水，地砖无松动。
应为事项正反记录核对
-/
def check_f98936faa82b_22 : Rule :=
  ⟨"从事车辆清洗、维修、装饰的经营者，", .duty, "在室内或者院内作业，并对作业场所进出口进行硬化处理，设置沉淀排污设施，保持场所及周边路面整洁、无污水，地砖无松动"⟩
theorem rule_f98936faa82b_22 (e : Evidence) :
    (review check_f98936faa82b_22 e = present check_f98936faa82b_22.mode ↔ eligible check_f98936faa82b_22 e ∧
      e.confirms check_f98936faa82b_22.conduct = .yes ∧ e.refutes check_f98936faa82b_22.conduct = .no) ∧
    (review check_f98936faa82b_22 e = absent check_f98936faa82b_22.mode ↔ eligible check_f98936faa82b_22 e ∧
      e.confirms check_f98936faa82b_22.conduct = .no ∧ e.refutes check_f98936faa82b_22.conduct = .yes) ∧
    (review check_f98936faa82b_22 e = .conflict ↔ eligible check_f98936faa82b_22 e ∧
      e.confirms check_f98936faa82b_22.conduct = .yes ∧ e.refutes check_f98936faa82b_22.conduct = .yes) :=
  outcomes check_f98936faa82b_22 e
example : tests check_f98936faa82b_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第十四条（节选）　城市绿化建设应当选用适应本地自然条件的植物种类，注重市树、市花及优质乡土树木的种植，科学合理配置乔木、灌木、地被植物和花卉，保护城市植物的多样性。
应为事项正反记录核对
-/
def check_64d87ce544c6_14 : Rule :=
  ⟨"城市绿化建设", .duty, "选用适应本地自然条件的植物种类，注重市树、市花及优质乡土树木的种植，科学合理配置乔木、灌木、地被植物和花卉，保护城市植物的多样性"⟩
theorem rule_64d87ce544c6_14 (e : Evidence) :
    (review check_64d87ce544c6_14 e = present check_64d87ce544c6_14.mode ↔ eligible check_64d87ce544c6_14 e ∧
      e.confirms check_64d87ce544c6_14.conduct = .yes ∧ e.refutes check_64d87ce544c6_14.conduct = .no) ∧
    (review check_64d87ce544c6_14 e = absent check_64d87ce544c6_14.mode ↔ eligible check_64d87ce544c6_14 e ∧
      e.confirms check_64d87ce544c6_14.conduct = .no ∧ e.refutes check_64d87ce544c6_14.conduct = .yes) ∧
    (review check_64d87ce544c6_14 e = .conflict ↔ eligible check_64d87ce544c6_14 e ∧
      e.confirms check_64d87ce544c6_14.conduct = .yes ∧ e.refutes check_64d87ce544c6_14.conduct = .yes) :=
  outcomes check_64d87ce544c6_14 e
example : tests check_64d87ce544c6_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第二十二条（节选）　机关、事业单位和文化、教育、体育等公共建筑，符合建筑规范适宜屋顶绿化的，应当实施屋顶绿化。
应为事项正反记录核对
-/
def check_64d87ce544c6_22 : Rule :=
  ⟨"机关、事业单位和文化、教育、体育等公共建筑，符合建筑规范适宜屋顶绿化的，", .duty, "实施屋顶绿化"⟩
theorem rule_64d87ce544c6_22 (e : Evidence) :
    (review check_64d87ce544c6_22 e = present check_64d87ce544c6_22.mode ↔ eligible check_64d87ce544c6_22 e ∧
      e.confirms check_64d87ce544c6_22.conduct = .yes ∧ e.refutes check_64d87ce544c6_22.conduct = .no) ∧
    (review check_64d87ce544c6_22 e = absent check_64d87ce544c6_22.mode ↔ eligible check_64d87ce544c6_22 e ∧
      e.confirms check_64d87ce544c6_22.conduct = .no ∧ e.refutes check_64d87ce544c6_22.conduct = .yes) ∧
    (review check_64d87ce544c6_22 e = .conflict ↔ eligible check_64d87ce544c6_22 e ∧
      e.confirms check_64d87ce544c6_22.conduct = .yes ∧ e.refutes check_64d87ce544c6_22.conduct = .yes) :=
  outcomes check_64d87ce544c6_22 e
example : tests check_64d87ce544c6_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《平顶山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bf266ef3baf
原文节选
第三十条（节选）　管护责任人应当按照树木正常生长的规律，定期对养护管理的树木组织修剪。
应为事项正反记录核对
-/
def check_64d87ce544c6_30 : Rule :=
  ⟨"管护责任人", .duty, "按照树木正常生长的规律，定期对养护管理的树木组织修剪"⟩
theorem rule_64d87ce544c6_30 (e : Evidence) :
    (review check_64d87ce544c6_30 e = present check_64d87ce544c6_30.mode ↔ eligible check_64d87ce544c6_30 e ∧
      e.confirms check_64d87ce544c6_30.conduct = .yes ∧ e.refutes check_64d87ce544c6_30.conduct = .no) ∧
    (review check_64d87ce544c6_30 e = absent check_64d87ce544c6_30.mode ↔ eligible check_64d87ce544c6_30 e ∧
      e.confirms check_64d87ce544c6_30.conduct = .no ∧ e.refutes check_64d87ce544c6_30.conduct = .yes) ∧
    (review check_64d87ce544c6_30 e = .conflict ↔ eligible check_64d87ce544c6_30 e ∧
      e.confirms check_64d87ce544c6_30.conduct = .yes ∧ e.refutes check_64d87ce544c6_30.conduct = .yes) :=
  outcomes check_64d87ce544c6_30 e
example : tests check_64d87ce544c6_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《平顶山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bf46a8a4a1c
原文节选
第三条（节选）　文明行为促进工作应当坚持党的全面领导，在习近平新时代中国特色社会主义思想指导下，坚持以人民为中心，遵循规范与倡导相结合、政府主导与社会共治相结合、重点治理与统筹推进相结合、激励与惩戒相结合的原则。
应为事项正反记录核对
-/
def check_050614f793e3_3 : Rule :=
  ⟨"文明行为促进工作", .duty, "坚持党的全面领导，在习近平新时代中国特色社会主义思想指导下，坚持以人民为中心，遵循规范与倡导相结合、政府主导与社会共治相结合、重点治理与统筹推进相结合、激励与惩戒相结合的原则"⟩
theorem rule_050614f793e3_3 (e : Evidence) :
    (review check_050614f793e3_3 e = present check_050614f793e3_3.mode ↔ eligible check_050614f793e3_3 e ∧
      e.confirms check_050614f793e3_3.conduct = .yes ∧ e.refutes check_050614f793e3_3.conduct = .no) ∧
    (review check_050614f793e3_3 e = absent check_050614f793e3_3.mode ↔ eligible check_050614f793e3_3 e ∧
      e.confirms check_050614f793e3_3.conduct = .no ∧ e.refutes check_050614f793e3_3.conduct = .yes) ∧
    (review check_050614f793e3_3 e = .conflict ↔ eligible check_050614f793e3_3 e ∧
      e.confirms check_050614f793e3_3.conduct = .yes ∧ e.refutes check_050614f793e3_3.conduct = .yes) :=
  outcomes check_050614f793e3_3 e
example : tests check_050614f793e3_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
