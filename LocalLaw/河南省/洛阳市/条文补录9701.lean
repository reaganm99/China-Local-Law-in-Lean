import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《洛阳市人民代表大会及其常务委员会地方立法程序规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2889411d8
原文节选
第四条（节选）　地方立法应当从本行政区域的具体情况和实际需要出发，并遵循不与宪法、法律、行政法规和本省的地方性法规相抵触的原则。
应为事项正反记录核对
-/
def check_16dfab14d359_4 : Rule :=
  ⟨"地方立法", .duty, "从本行政区域的具体情况和实际需要出发，并遵循不与宪法、法律、行政法规和本省的地方性法规相抵触的原则"⟩
theorem rule_16dfab14d359_4 (e : Evidence) :
    (review check_16dfab14d359_4 e = present check_16dfab14d359_4.mode ↔ eligible check_16dfab14d359_4 e ∧
      e.confirms check_16dfab14d359_4.conduct = .yes ∧ e.refutes check_16dfab14d359_4.conduct = .no) ∧
    (review check_16dfab14d359_4 e = absent check_16dfab14d359_4.mode ↔ eligible check_16dfab14d359_4 e ∧
      e.confirms check_16dfab14d359_4.conduct = .no ∧ e.refutes check_16dfab14d359_4.conduct = .yes) ∧
    (review check_16dfab14d359_4 e = .conflict ↔ eligible check_16dfab14d359_4 e ∧
      e.confirms check_16dfab14d359_4.conduct = .yes ∧ e.refutes check_16dfab14d359_4.conduct = .yes) :=
  outcomes check_16dfab14d359_4 e
example : tests check_16dfab14d359_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市伊洛河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3f350c505a
原文节选
第十三条（节选）　伊洛河水污染防治应当坚持综合治理、系统治理、源头治理，优先保护饮用水水源，严格控制工业污染、城乡生活污染，防治农业面源污染，预防、控制、减少伊洛河水环境污染和生态破坏。
应为事项正反记录核对
-/
def check_935c4c01bb83_13 : Rule :=
  ⟨"伊洛河水污染防治", .duty, "坚持综合治理、系统治理、源头治理，优先保护饮用水水源，严格控制工业污染、城乡生活污染，防治农业面源污染，预防、控制、减少伊洛河水环境污染和生态破坏"⟩
theorem rule_935c4c01bb83_13 (e : Evidence) :
    (review check_935c4c01bb83_13 e = present check_935c4c01bb83_13.mode ↔ eligible check_935c4c01bb83_13 e ∧
      e.confirms check_935c4c01bb83_13.conduct = .yes ∧ e.refutes check_935c4c01bb83_13.conduct = .no) ∧
    (review check_935c4c01bb83_13 e = absent check_935c4c01bb83_13.mode ↔ eligible check_935c4c01bb83_13 e ∧
      e.confirms check_935c4c01bb83_13.conduct = .no ∧ e.refutes check_935c4c01bb83_13.conduct = .yes) ∧
    (review check_935c4c01bb83_13 e = .conflict ↔ eligible check_935c4c01bb83_13 e ∧
      e.confirms check_935c4c01bb83_13.conduct = .yes ∧ e.refutes check_935c4c01bb83_13.conduct = .yes) :=
  outcomes check_935c4c01bb83_13 e
example : tests check_935c4c01bb83_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6a0c0190715897d32743
原文节选
第二十四条（节选）　实行收费管理的公共停车设施应当给予车辆不少于三十分钟的免费停放时间，鼓励公益性机构配建停车场的免费停放时间适当延长。
应为事项正反记录核对
-/
def check_baf0b35fe86c_24 : Rule :=
  ⟨"实行收费管理的公共停车设施", .duty, "给予车辆不少于三十分钟的免费停放时间，鼓励公益性机构配建停车场的免费停放时间适当延长"⟩
theorem rule_baf0b35fe86c_24 (e : Evidence) :
    (review check_baf0b35fe86c_24 e = present check_baf0b35fe86c_24.mode ↔ eligible check_baf0b35fe86c_24 e ∧
      e.confirms check_baf0b35fe86c_24.conduct = .yes ∧ e.refutes check_baf0b35fe86c_24.conduct = .no) ∧
    (review check_baf0b35fe86c_24 e = absent check_baf0b35fe86c_24.mode ↔ eligible check_baf0b35fe86c_24 e ∧
      e.confirms check_baf0b35fe86c_24.conduct = .no ∧ e.refutes check_baf0b35fe86c_24.conduct = .yes) ∧
    (review check_baf0b35fe86c_24 e = .conflict ↔ eligible check_baf0b35fe86c_24 e ∧
      e.confirms check_baf0b35fe86c_24.conduct = .yes ∧ e.refutes check_baf0b35fe86c_24.conduct = .yes) :=
  outcomes check_baf0b35fe86c_24 e
example : tests check_baf0b35fe86c_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市公园和广场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e4106b97328
原文节选
第四条（节选）　公园和广场的保护和管理应当倡导社会主义核心价值观，体现公益性质，坚持政府主导、合理布局、规范使用、公众参与、社会监督的原则。
应为事项正反记录核对
-/
def check_9884e0b93c7b_4 : Rule :=
  ⟨"公园和广场的保护和管理", .duty, "倡导社会主义核心价值观，体现公益性质，坚持政府主导、合理布局、规范使用、公众参与、社会监督的原则"⟩
theorem rule_9884e0b93c7b_4 (e : Evidence) :
    (review check_9884e0b93c7b_4 e = present check_9884e0b93c7b_4.mode ↔ eligible check_9884e0b93c7b_4 e ∧
      e.confirms check_9884e0b93c7b_4.conduct = .yes ∧ e.refutes check_9884e0b93c7b_4.conduct = .no) ∧
    (review check_9884e0b93c7b_4 e = absent check_9884e0b93c7b_4.mode ↔ eligible check_9884e0b93c7b_4 e ∧
      e.confirms check_9884e0b93c7b_4.conduct = .no ∧ e.refutes check_9884e0b93c7b_4.conduct = .yes) ∧
    (review check_9884e0b93c7b_4 e = .conflict ↔ eligible check_9884e0b93c7b_4 e ∧
      e.confirms check_9884e0b93c7b_4.conduct = .yes ∧ e.refutes check_9884e0b93c7b_4.conduct = .yes) :=
  outcomes check_9884e0b93c7b_4 e
example : tests check_9884e0b93c7b_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017714f957d019dd
原文节选
第二十四条（节选）　自然资源和规划主管部门接到申请后，应当会同同级文物主管部门进行审查和批准。
应为事项正反记录核对
-/
def check_1729a8f7a203_24 : Rule :=
  ⟨"自然资源和规划主管部门接到申请后，", .duty, "会同同级文物主管部门进行审查和批准"⟩
theorem rule_1729a8f7a203_24 (e : Evidence) :
    (review check_1729a8f7a203_24 e = present check_1729a8f7a203_24.mode ↔ eligible check_1729a8f7a203_24 e ∧
      e.confirms check_1729a8f7a203_24.conduct = .yes ∧ e.refutes check_1729a8f7a203_24.conduct = .no) ∧
    (review check_1729a8f7a203_24 e = absent check_1729a8f7a203_24.mode ↔ eligible check_1729a8f7a203_24 e ∧
      e.confirms check_1729a8f7a203_24.conduct = .no ∧ e.refutes check_1729a8f7a203_24.conduct = .yes) ∧
    (review check_1729a8f7a203_24 e = .conflict ↔ eligible check_1729a8f7a203_24 e ∧
      e.confirms check_1729a8f7a203_24.conduct = .yes ∧ e.refutes check_1729a8f7a203_24.conduct = .yes) :=
  outcomes check_1729a8f7a203_24 e
example : tests check_1729a8f7a203_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市县乡公路养护管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ee98e7e64
原文节选
第十三条（节选）　县乡公路养护资金专款专用，任何单位、个人不得挤占、挪用。
禁止事项正反记录核对
-/
def check_488d2070ba75_13 : Rule :=
  ⟨"县乡公路养护资金专款专用，任何单位、个人", .ban, "挤占、挪用"⟩
theorem rule_488d2070ba75_13 (e : Evidence) :
    (review check_488d2070ba75_13 e = present check_488d2070ba75_13.mode ↔ eligible check_488d2070ba75_13 e ∧
      e.confirms check_488d2070ba75_13.conduct = .yes ∧ e.refutes check_488d2070ba75_13.conduct = .no) ∧
    (review check_488d2070ba75_13 e = absent check_488d2070ba75_13.mode ↔ eligible check_488d2070ba75_13 e ∧
      e.confirms check_488d2070ba75_13.conduct = .no ∧ e.refutes check_488d2070ba75_13.conduct = .yes) ∧
    (review check_488d2070ba75_13 e = .conflict ↔ eligible check_488d2070ba75_13 e ∧
      e.confirms check_488d2070ba75_13.conduct = .yes ∧ e.refutes check_488d2070ba75_13.conduct = .yes) :=
  outcomes check_488d2070ba75_13 e
example : tests check_488d2070ba75_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e4268f3678b
原文节选
第十一条（节选）　市、县、镇人民政府应当依据城市总体规划、镇总体规划，结合国民经济和社会发展规划以及土地利用总体规划，组织制定近期建设规划，报总体规划审批机关备案。
应为事项正反记录核对
-/
def check_a3a759068a4b_11 : Rule :=
  ⟨"市、县、镇人民政府", .duty, "依据城市总体规划、镇总体规划，结合国民经济和社会发展规划以及土地利用总体规划，组织制定近期建设规划，报总体规划审批机关备案"⟩
theorem rule_a3a759068a4b_11 (e : Evidence) :
    (review check_a3a759068a4b_11 e = present check_a3a759068a4b_11.mode ↔ eligible check_a3a759068a4b_11 e ∧
      e.confirms check_a3a759068a4b_11.conduct = .yes ∧ e.refutes check_a3a759068a4b_11.conduct = .no) ∧
    (review check_a3a759068a4b_11 e = absent check_a3a759068a4b_11.mode ↔ eligible check_a3a759068a4b_11 e ∧
      e.confirms check_a3a759068a4b_11.conduct = .no ∧ e.refutes check_a3a759068a4b_11.conduct = .yes) ∧
    (review check_a3a759068a4b_11 e = .conflict ↔ eligible check_a3a759068a4b_11 e ∧
      e.confirms check_a3a759068a4b_11.conduct = .yes ∧ e.refutes check_a3a759068a4b_11.conduct = .yes) :=
  outcomes check_a3a759068a4b_11 e
example : tests check_a3a759068a4b_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第三条（节选）　大气污染防治应当以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治。
应为事项正反记录核对
-/
def check_93b9ec6be6c3_3 : Rule :=
  ⟨"大气污染防治", .duty, "以改善大气环境质量为目标，坚持精准治污、科学治污、依法治污的方针，坚持统筹规划、源头防控、分类管理、社会共治"⟩
theorem rule_93b9ec6be6c3_3 (e : Evidence) :
    (review check_93b9ec6be6c3_3 e = present check_93b9ec6be6c3_3.mode ↔ eligible check_93b9ec6be6c3_3 e ∧
      e.confirms check_93b9ec6be6c3_3.conduct = .yes ∧ e.refutes check_93b9ec6be6c3_3.conduct = .no) ∧
    (review check_93b9ec6be6c3_3 e = absent check_93b9ec6be6c3_3.mode ↔ eligible check_93b9ec6be6c3_3 e ∧
      e.confirms check_93b9ec6be6c3_3.conduct = .no ∧ e.refutes check_93b9ec6be6c3_3.conduct = .yes) ∧
    (review check_93b9ec6be6c3_3 e = .conflict ↔ eligible check_93b9ec6be6c3_3 e ∧
      e.confirms check_93b9ec6be6c3_3.conduct = .yes ∧ e.refutes check_93b9ec6be6c3_3.conduct = .yes) :=
  outcomes check_93b9ec6be6c3_3 e
example : tests check_93b9ec6be6c3_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e3e52ab72e9
原文节选
第十七条（节选）　市、县、区人民政府应当调整能源结构，落实清洁低碳能源政策措施，推广清洁低碳能源的生产和使用，实施气代煤、电代煤，减少煤炭等化石燃料使用量。
应为事项正反记录核对
-/
def check_93b9ec6be6c3_17 : Rule :=
  ⟨"市、县、区人民政府", .duty, "调整能源结构，落实清洁低碳能源政策措施，推广清洁低碳能源的生产和使用，实施气代煤、电代煤，减少煤炭等化石燃料使用量"⟩
theorem rule_93b9ec6be6c3_17 (e : Evidence) :
    (review check_93b9ec6be6c3_17 e = present check_93b9ec6be6c3_17.mode ↔ eligible check_93b9ec6be6c3_17 e ∧
      e.confirms check_93b9ec6be6c3_17.conduct = .yes ∧ e.refutes check_93b9ec6be6c3_17.conduct = .no) ∧
    (review check_93b9ec6be6c3_17 e = absent check_93b9ec6be6c3_17.mode ↔ eligible check_93b9ec6be6c3_17 e ∧
      e.confirms check_93b9ec6be6c3_17.conduct = .no ∧ e.refutes check_93b9ec6be6c3_17.conduct = .yes) ∧
    (review check_93b9ec6be6c3_17 e = .conflict ↔ eligible check_93b9ec6be6c3_17 e ∧
      e.confirms check_93b9ec6be6c3_17.conduct = .yes ∧ e.refutes check_93b9ec6be6c3_17.conduct = .yes) :=
  outcomes check_93b9ec6be6c3_17 e
example : tests check_93b9ec6be6c3_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1273c30ee
原文节选
第十四条（节选）　年度政府投资项目总规模和重大投资项目应当向社会公布，接受社会监督。
应为事项正反记录核对
-/
def check_7af87f512e5e_14 : Rule :=
  ⟨"年度政府投资项目总规模和重大投资项目", .duty, "向社会公布，接受社会监督"⟩
theorem rule_7af87f512e5e_14 (e : Evidence) :
    (review check_7af87f512e5e_14 e = present check_7af87f512e5e_14.mode ↔ eligible check_7af87f512e5e_14 e ∧
      e.confirms check_7af87f512e5e_14.conduct = .yes ∧ e.refutes check_7af87f512e5e_14.conduct = .no) ∧
    (review check_7af87f512e5e_14 e = absent check_7af87f512e5e_14.mode ↔ eligible check_7af87f512e5e_14 e ∧
      e.confirms check_7af87f512e5e_14.conduct = .no ∧ e.refutes check_7af87f512e5e_14.conduct = .yes) ∧
    (review check_7af87f512e5e_14 e = .conflict ↔ eligible check_7af87f512e5e_14 e ∧
      e.confirms check_7af87f512e5e_14.conduct = .yes ∧ e.refutes check_7af87f512e5e_14.conduct = .yes) :=
  outcomes check_7af87f512e5e_14 e
example : tests check_7af87f512e5e_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e3ec36d5049
原文节选
第十九条（节选）　取水许可应当以水而定、量水而行，优先保证城乡居民生活用水，统筹兼顾农业、工业、服务业和生态环境等用水需要。
应为事项正反记录核对
-/
def check_a9d4d3f23301_19 : Rule :=
  ⟨"取水许可", .duty, "以水而定、量水而行，优先保证城乡居民生活用水，统筹兼顾农业、工业、服务业和生态环境等用水需要"⟩
theorem rule_a9d4d3f23301_19 (e : Evidence) :
    (review check_a9d4d3f23301_19 e = present check_a9d4d3f23301_19.mode ↔ eligible check_a9d4d3f23301_19 e ∧
      e.confirms check_a9d4d3f23301_19.conduct = .yes ∧ e.refutes check_a9d4d3f23301_19.conduct = .no) ∧
    (review check_a9d4d3f23301_19 e = absent check_a9d4d3f23301_19.mode ↔ eligible check_a9d4d3f23301_19 e ∧
      e.confirms check_a9d4d3f23301_19.conduct = .no ∧ e.refutes check_a9d4d3f23301_19.conduct = .yes) ∧
    (review check_a9d4d3f23301_19 e = .conflict ↔ eligible check_a9d4d3f23301_19 e ∧
      e.confirms check_a9d4d3f23301_19.conduct = .yes ∧ e.refutes check_a9d4d3f23301_19.conduct = .yes) :=
  outcomes check_a9d4d3f23301_19 e
example : tests check_a9d4d3f23301_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《洛阳市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3fc191322
原文节选
第十条（节选）　行政机关、司法机关应当结合行政执法、司法活动，向社会公众宣传有关的法律知识。
应为事项正反记录核对
-/
def check_745bc3093c10_10 : Rule :=
  ⟨"行政机关、司法机关", .duty, "结合行政执法、司法活动，向社会公众宣传有关的法律知识"⟩
theorem rule_745bc3093c10_10 (e : Evidence) :
    (review check_745bc3093c10_10 e = present check_745bc3093c10_10.mode ↔ eligible check_745bc3093c10_10 e ∧
      e.confirms check_745bc3093c10_10.conduct = .yes ∧ e.refutes check_745bc3093c10_10.conduct = .no) ∧
    (review check_745bc3093c10_10 e = absent check_745bc3093c10_10.mode ↔ eligible check_745bc3093c10_10 e ∧
      e.confirms check_745bc3093c10_10.conduct = .no ∧ e.refutes check_745bc3093c10_10.conduct = .yes) ∧
    (review check_745bc3093c10_10 e = .conflict ↔ eligible check_745bc3093c10_10 e ∧
      e.confirms check_745bc3093c10_10.conduct = .yes ∧ e.refutes check_745bc3093c10_10.conduct = .yes) :=
  outcomes check_745bc3093c10_10 e
example : tests check_745bc3093c10_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
