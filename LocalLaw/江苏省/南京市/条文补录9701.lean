import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《南京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db841c818642f
原文节选
第十条（节选）　市、区人民政府和江北新区管理机构及其有关部门应当运用多种形式开展历史文化名城保护的宣传活动，普及保护知识，增强社会公众保护意识。
应为事项正反记录核对
-/
def check_9c6f3c48c5e0_10 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构及其有关部门", .duty, "运用多种形式开展历史文化名城保护的宣传活动，普及保护知识，增强社会公众保护意识"⟩
theorem rule_9c6f3c48c5e0_10 (e : Evidence) :
    (review check_9c6f3c48c5e0_10 e = present check_9c6f3c48c5e0_10.mode ↔ eligible check_9c6f3c48c5e0_10 e ∧
      e.confirms check_9c6f3c48c5e0_10.conduct = .yes ∧ e.refutes check_9c6f3c48c5e0_10.conduct = .no) ∧
    (review check_9c6f3c48c5e0_10 e = absent check_9c6f3c48c5e0_10.mode ↔ eligible check_9c6f3c48c5e0_10 e ∧
      e.confirms check_9c6f3c48c5e0_10.conduct = .no ∧ e.refutes check_9c6f3c48c5e0_10.conduct = .yes) ∧
    (review check_9c6f3c48c5e0_10 e = .conflict ↔ eligible check_9c6f3c48c5e0_10 e ∧
      e.confirms check_9c6f3c48c5e0_10.conduct = .yes ∧ e.refutes check_9c6f3c48c5e0_10.conduct = .yes) :=
  outcomes check_9c6f3c48c5e0_10 e
example : tests check_9c6f3c48c5e0_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市中小学幼儿园用地保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0009efe6781
原文节选
第十一条（节选）　因用地形状不规则而无法符合总平面布局要求的学校，应当适当调整占地面积，满足教学功能要求。
应为事项正反记录核对
-/
def check_2b08650ee011_11 : Rule :=
  ⟨"因用地形状不规则而无法符合总平面布局要求的学校，", .duty, "适当调整占地面积，满足教学功能要求"⟩
theorem rule_2b08650ee011_11 (e : Evidence) :
    (review check_2b08650ee011_11 e = present check_2b08650ee011_11.mode ↔ eligible check_2b08650ee011_11 e ∧
      e.confirms check_2b08650ee011_11.conduct = .yes ∧ e.refutes check_2b08650ee011_11.conduct = .no) ∧
    (review check_2b08650ee011_11 e = absent check_2b08650ee011_11.mode ↔ eligible check_2b08650ee011_11 e ∧
      e.confirms check_2b08650ee011_11.conduct = .no ∧ e.refutes check_2b08650ee011_11.conduct = .yes) ∧
    (review check_2b08650ee011_11 e = .conflict ↔ eligible check_2b08650ee011_11 e ∧
      e.confirms check_2b08650ee011_11.conduct = .yes ∧ e.refutes check_2b08650ee011_11.conduct = .yes) :=
  outcomes check_2b08650ee011_11 e
example : tests check_2b08650ee011_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市人民代表大会关于审查批准和监督国民经济和社会发展计划及财政预算、决算的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daacda1991
原文节选
第二十四条（节选）　每一预算年度终结，市人民政府应当将年度的市本级决算草案，提请常务委员会审查和批准。
应为事项正反记录核对
-/
def check_553514854e2c_24 : Rule :=
  ⟨"每一预算年度终结，市人民政府", .duty, "将年度的市本级决算草案，提请常务委员会审查和批准"⟩
theorem rule_553514854e2c_24 (e : Evidence) :
    (review check_553514854e2c_24 e = present check_553514854e2c_24.mode ↔ eligible check_553514854e2c_24 e ∧
      e.confirms check_553514854e2c_24.conduct = .yes ∧ e.refutes check_553514854e2c_24.conduct = .no) ∧
    (review check_553514854e2c_24 e = absent check_553514854e2c_24.mode ↔ eligible check_553514854e2c_24 e ∧
      e.confirms check_553514854e2c_24.conduct = .no ∧ e.refutes check_553514854e2c_24.conduct = .yes) ∧
    (review check_553514854e2c_24 e = .conflict ↔ eligible check_553514854e2c_24 e ∧
      e.confirms check_553514854e2c_24.conduct = .yes ∧ e.refutes check_553514854e2c_24.conduct = .yes) :=
  outcomes check_553514854e2c_24 e
example : tests check_553514854e2c_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017588060bbd50cd
原文节选
第二十一条（节选）　供水单位应当按照国家、省和市优化供水服务的要求，简化业务流程，精简申请材料，提高供水服务效率。
应为事项正反记录核对
-/
def check_489c86034bc0_21 : Rule :=
  ⟨"供水单位", .duty, "按照国家、省和市优化供水服务的要求，简化业务流程，精简申请材料，提高供水服务效率"⟩
theorem rule_489c86034bc0_21 (e : Evidence) :
    (review check_489c86034bc0_21 e = present check_489c86034bc0_21.mode ↔ eligible check_489c86034bc0_21 e ∧
      e.confirms check_489c86034bc0_21.conduct = .yes ∧ e.refutes check_489c86034bc0_21.conduct = .no) ∧
    (review check_489c86034bc0_21 e = absent check_489c86034bc0_21.mode ↔ eligible check_489c86034bc0_21 e ∧
      e.confirms check_489c86034bc0_21.conduct = .no ∧ e.refutes check_489c86034bc0_21.conduct = .yes) ∧
    (review check_489c86034bc0_21 e = .conflict ↔ eligible check_489c86034bc0_21 e ∧
      e.confirms check_489c86034bc0_21.conduct = .yes ∧ e.refutes check_489c86034bc0_21.conduct = .yes) :=
  outcomes check_489c86034bc0_21 e
example : tests check_489c86034bc0_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e83f772779
原文节选
第二十八条（节选）　从事犬只诊疗的人员应当符合有关法律、法规规定的条件。
应为事项正反记录核对
-/
def check_7856588b0f28_28 : Rule :=
  ⟨"从事犬只诊疗的人员", .duty, "符合有关法律、法规规定的条件"⟩
theorem rule_7856588b0f28_28 (e : Evidence) :
    (review check_7856588b0f28_28 e = present check_7856588b0f28_28.mode ↔ eligible check_7856588b0f28_28 e ∧
      e.confirms check_7856588b0f28_28.conduct = .yes ∧ e.refutes check_7856588b0f28_28.conduct = .no) ∧
    (review check_7856588b0f28_28 e = absent check_7856588b0f28_28.mode ↔ eligible check_7856588b0f28_28 e ∧
      e.confirms check_7856588b0f28_28.conduct = .no ∧ e.refutes check_7856588b0f28_28.conduct = .yes) ∧
    (review check_7856588b0f28_28 e = .conflict ↔ eligible check_7856588b0f28_28 e ∧
      e.confirms check_7856588b0f28_28.conduct = .yes ∧ e.refutes check_7856588b0f28_28.conduct = .yes) :=
  outcomes check_7856588b0f28_28 e
example : tests check_7856588b0f28_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第六条（节选）　立法应当从本市实际出发，适应经济社会发展要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任。
应为事项正反记录核对
-/
def check_6e31a4b6b7a9_6 : Rule :=
  ⟨"立法", .duty, "从本市实际出发，适应经济社会发展要求，科学合理地规定公民、法人和其他组织的权利与义务、国家机关的权力与责任"⟩
theorem rule_6e31a4b6b7a9_6 (e : Evidence) :
    (review check_6e31a4b6b7a9_6 e = present check_6e31a4b6b7a9_6.mode ↔ eligible check_6e31a4b6b7a9_6 e ∧
      e.confirms check_6e31a4b6b7a9_6.conduct = .yes ∧ e.refutes check_6e31a4b6b7a9_6.conduct = .no) ∧
    (review check_6e31a4b6b7a9_6 e = absent check_6e31a4b6b7a9_6.mode ↔ eligible check_6e31a4b6b7a9_6 e ∧
      e.confirms check_6e31a4b6b7a9_6.conduct = .no ∧ e.refutes check_6e31a4b6b7a9_6.conduct = .yes) ∧
    (review check_6e31a4b6b7a9_6 e = .conflict ↔ eligible check_6e31a4b6b7a9_6 e ∧
      e.confirms check_6e31a4b6b7a9_6.conduct = .yes ∧ e.refutes check_6e31a4b6b7a9_6.conduct = .yes) :=
  outcomes check_6e31a4b6b7a9_6 e
example : tests check_6e31a4b6b7a9_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第七条（节选）　立法应当倡导和弘扬社会主义核心价值观，坚持依法治国与以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设。
应为事项正反记录核对
-/
def check_6e31a4b6b7a9_7 : Rule :=
  ⟨"立法", .duty, "倡导和弘扬社会主义核心价值观，坚持依法治国与以德治国相结合，铸牢中华民族共同体意识，推动社会主义精神文明建设"⟩
theorem rule_6e31a4b6b7a9_7 (e : Evidence) :
    (review check_6e31a4b6b7a9_7 e = present check_6e31a4b6b7a9_7.mode ↔ eligible check_6e31a4b6b7a9_7 e ∧
      e.confirms check_6e31a4b6b7a9_7.conduct = .yes ∧ e.refutes check_6e31a4b6b7a9_7.conduct = .no) ∧
    (review check_6e31a4b6b7a9_7 e = absent check_6e31a4b6b7a9_7.mode ↔ eligible check_6e31a4b6b7a9_7 e ∧
      e.confirms check_6e31a4b6b7a9_7.conduct = .no ∧ e.refutes check_6e31a4b6b7a9_7.conduct = .yes) ∧
    (review check_6e31a4b6b7a9_7 e = .conflict ↔ eligible check_6e31a4b6b7a9_7 e ∧
      e.confirms check_6e31a4b6b7a9_7.conduct = .yes ∧ e.refutes check_6e31a4b6b7a9_7.conduct = .yes) :=
  outcomes check_6e31a4b6b7a9_7 e
example : tests check_6e31a4b6b7a9_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f613329eb54f3
原文节选
第十六条（节选）　年度立法计划项目可以分为正式项目、预备项目和调研项目。
可选事项正反记录核对
-/
def check_6e31a4b6b7a9_16 : Rule :=
  ⟨"年度立法计划项目", .choice, "分为正式项目、预备项目和调研项目"⟩
theorem rule_6e31a4b6b7a9_16 (e : Evidence) :
    (review check_6e31a4b6b7a9_16 e = present check_6e31a4b6b7a9_16.mode ↔ eligible check_6e31a4b6b7a9_16 e ∧
      e.confirms check_6e31a4b6b7a9_16.conduct = .yes ∧ e.refutes check_6e31a4b6b7a9_16.conduct = .no) ∧
    (review check_6e31a4b6b7a9_16 e = absent check_6e31a4b6b7a9_16.mode ↔ eligible check_6e31a4b6b7a9_16 e ∧
      e.confirms check_6e31a4b6b7a9_16.conduct = .no ∧ e.refutes check_6e31a4b6b7a9_16.conduct = .yes) ∧
    (review check_6e31a4b6b7a9_16 e = .conflict ↔ eligible check_6e31a4b6b7a9_16 e ∧
      e.confirms check_6e31a4b6b7a9_16.conduct = .yes ∧ e.refutes check_6e31a4b6b7a9_16.conduct = .yes) :=
  outcomes check_6e31a4b6b7a9_16 e
example : tests check_6e31a4b6b7a9_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a24ff766d20df
原文节选
第二十二条（节选）　产生工业固体废物的单位委托他人运输、利用、处置工业固体废物的，应当对受托方的主体资格和技术能力进行核实，依法签订书面合同，在合同中约定污染防治要求。
应为事项正反记录核对
-/
def check_121b064c85d5_22 : Rule :=
  ⟨"产生工业固体废物的单位委托他人运输、利用、处置工业固体废物的，", .duty, "对受托方的主体资格和技术能力进行核实，依法签订书面合同，在合同中约定污染防治要求"⟩
theorem rule_121b064c85d5_22 (e : Evidence) :
    (review check_121b064c85d5_22 e = present check_121b064c85d5_22.mode ↔ eligible check_121b064c85d5_22 e ∧
      e.confirms check_121b064c85d5_22.conduct = .yes ∧ e.refutes check_121b064c85d5_22.conduct = .no) ∧
    (review check_121b064c85d5_22 e = absent check_121b064c85d5_22.mode ↔ eligible check_121b064c85d5_22 e ∧
      e.confirms check_121b064c85d5_22.conduct = .no ∧ e.refutes check_121b064c85d5_22.conduct = .yes) ∧
    (review check_121b064c85d5_22 e = .conflict ↔ eligible check_121b064c85d5_22 e ∧
      e.confirms check_121b064c85d5_22.conduct = .yes ∧ e.refutes check_121b064c85d5_22.conduct = .yes) :=
  outcomes check_121b064c85d5_22 e
example : tests check_121b064c85d5_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第三十九条（节选）　进行建筑物、构筑物、交通设施、管线、市政综合管廊和其他工程建设的，建设单位或者个人应当根据规划条件编制建设工程规划设计方案，按照规定向规划和自然资源行政主管部门申请办理建设工程规划许可证。
应为事项正反记录核对
-/
def check_569a40208a01_39 : Rule :=
  ⟨"进行建筑物、构筑物、交通设施、管线、市政综合管廊和其他工程建设的，建设单位或者个人", .duty, "根据规划条件编制建设工程规划设计方案，按照规定向规划和自然资源行政主管部门申请办理建设工程规划许可证"⟩
theorem rule_569a40208a01_39 (e : Evidence) :
    (review check_569a40208a01_39 e = present check_569a40208a01_39.mode ↔ eligible check_569a40208a01_39 e ∧
      e.confirms check_569a40208a01_39.conduct = .yes ∧ e.refutes check_569a40208a01_39.conduct = .no) ∧
    (review check_569a40208a01_39 e = absent check_569a40208a01_39.mode ↔ eligible check_569a40208a01_39 e ∧
      e.confirms check_569a40208a01_39.conduct = .no ∧ e.refutes check_569a40208a01_39.conduct = .yes) ∧
    (review check_569a40208a01_39 e = .conflict ↔ eligible check_569a40208a01_39 e ∧
      e.confirms check_569a40208a01_39.conduct = .yes ∧ e.refutes check_569a40208a01_39.conduct = .yes) :=
  outcomes check_569a40208a01_39 e
example : tests check_569a40208a01_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584cb00a0100d
原文节选
第六十一条（节选）　违法建设所在地镇人民政府、街道办事处应当予以协助。
应为事项正反记录核对
-/
def check_569a40208a01_61 : Rule :=
  ⟨"违法建设所在地镇人民政府、街道办事处", .duty, "予以协助"⟩
theorem rule_569a40208a01_61 (e : Evidence) :
    (review check_569a40208a01_61 e = present check_569a40208a01_61.mode ↔ eligible check_569a40208a01_61 e ∧
      e.confirms check_569a40208a01_61.conduct = .yes ∧ e.refutes check_569a40208a01_61.conduct = .no) ∧
    (review check_569a40208a01_61 e = absent check_569a40208a01_61.mode ↔ eligible check_569a40208a01_61 e ∧
      e.confirms check_569a40208a01_61.conduct = .no ∧ e.refutes check_569a40208a01_61.conduct = .yes) ∧
    (review check_569a40208a01_61 e = .conflict ↔ eligible check_569a40208a01_61 e ∧
      e.confirms check_569a40208a01_61.conduct = .yes ∧ e.refutes check_569a40208a01_61.conduct = .yes) :=
  outcomes check_569a40208a01_61 e
example : tests check_569a40208a01_61 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第九条（节选）　城市治理委员会依据市人民政府的授权，依法对城市治理重要事项作出的决议，政府有关部门、有关单位应当遵守和执行。
应为事项正反记录核对
-/
def check_d8a6dd6de064_9 : Rule :=
  ⟨"城市治理委员会依据市人民政府的授权，依法对城市治理重要事项作出的决议，政府有关部门、有关单位", .duty, "遵守和执行"⟩
theorem rule_d8a6dd6de064_9 (e : Evidence) :
    (review check_d8a6dd6de064_9 e = present check_d8a6dd6de064_9.mode ↔ eligible check_d8a6dd6de064_9 e ∧
      e.confirms check_d8a6dd6de064_9.conduct = .yes ∧ e.refutes check_d8a6dd6de064_9.conduct = .no) ∧
    (review check_d8a6dd6de064_9 e = absent check_d8a6dd6de064_9.mode ↔ eligible check_d8a6dd6de064_9 e ∧
      e.confirms check_d8a6dd6de064_9.conduct = .no ∧ e.refutes check_d8a6dd6de064_9.conduct = .yes) ∧
    (review check_d8a6dd6de064_9 e = .conflict ↔ eligible check_d8a6dd6de064_9 e ∧
      e.confirms check_d8a6dd6de064_9.conduct = .yes ∧ e.refutes check_d8a6dd6de064_9.conduct = .yes) :=
  outcomes check_d8a6dd6de064_9 e
example : tests check_d8a6dd6de064_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第十二条（节选）　各级人民政府及其有关部门应当广泛宣传与城市治理有关的法律、法规、规章，引导、鼓励和支持公众对城市治理的投资、捐赠和志愿服务行为，对在城市治理中做出显著成绩的单位和个人给予表彰和奖励。
应为事项正反记录核对
-/
def check_d8a6dd6de064_12 : Rule :=
  ⟨"各级人民政府及其有关部门", .duty, "广泛宣传与城市治理有关的法律、法规、规章，引导、鼓励和支持公众对城市治理的投资、捐赠和志愿服务行为，对在城市治理中做出显著成绩的单位和个人给予表彰和奖励"⟩
theorem rule_d8a6dd6de064_12 (e : Evidence) :
    (review check_d8a6dd6de064_12 e = present check_d8a6dd6de064_12.mode ↔ eligible check_d8a6dd6de064_12 e ∧
      e.confirms check_d8a6dd6de064_12.conduct = .yes ∧ e.refutes check_d8a6dd6de064_12.conduct = .no) ∧
    (review check_d8a6dd6de064_12 e = absent check_d8a6dd6de064_12.mode ↔ eligible check_d8a6dd6de064_12 e ∧
      e.confirms check_d8a6dd6de064_12.conduct = .no ∧ e.refutes check_d8a6dd6de064_12.conduct = .yes) ∧
    (review check_d8a6dd6de064_12 e = .conflict ↔ eligible check_d8a6dd6de064_12 e ∧
      e.confirms check_d8a6dd6de064_12.conduct = .yes ∧ e.refutes check_d8a6dd6de064_12.conduct = .yes) :=
  outcomes check_d8a6dd6de064_12 e
example : tests check_d8a6dd6de064_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市城市治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3d42d04b9
原文节选
第四十条（节选）　附建于城市道路的各类地下管线设施应当统一规划、统筹建设。
应为事项正反记录核对
-/
def check_d8a6dd6de064_40 : Rule :=
  ⟨"附建于城市道路的各类地下管线设施", .duty, "统一规划、统筹建设"⟩
theorem rule_d8a6dd6de064_40 (e : Evidence) :
    (review check_d8a6dd6de064_40 e = present check_d8a6dd6de064_40.mode ↔ eligible check_d8a6dd6de064_40 e ∧
      e.confirms check_d8a6dd6de064_40.conduct = .yes ∧ e.refutes check_d8a6dd6de064_40.conduct = .no) ∧
    (review check_d8a6dd6de064_40 e = absent check_d8a6dd6de064_40.mode ↔ eligible check_d8a6dd6de064_40 e ∧
      e.confirms check_d8a6dd6de064_40.conduct = .no ∧ e.refutes check_d8a6dd6de064_40.conduct = .yes) ∧
    (review check_d8a6dd6de064_40 e = .conflict ↔ eligible check_d8a6dd6de064_40 e ∧
      e.confirms check_d8a6dd6de064_40.conduct = .yes ∧ e.refutes check_d8a6dd6de064_40.conduct = .yes) :=
  outcomes check_d8a6dd6de064_40 e
example : tests check_d8a6dd6de064_40 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第十二条（节选）　编制风景名胜区城市设计应当根据风景名胜区总体规划、详细规划，以及历史文化街区保护规划、历史风貌区保护规划、南京城墙保护规划等已批准的上位规划，发掘和合理利用风景名胜区的历史文化资源，并按照程序纳入控制性详细规划。
应为事项正反记录核对
-/
def check_76c6519fcf02_12 : Rule :=
  ⟨"编制风景名胜区城市设计", .duty, "根据风景名胜区总体规划、详细规划，以及历史文化街区保护规划、历史风貌区保护规划、南京城墙保护规划等已批准的上位规划，发掘和合理利用风景名胜区的历史文化资源，并按照程序纳入控制性详细规划"⟩
theorem rule_76c6519fcf02_12 (e : Evidence) :
    (review check_76c6519fcf02_12 e = present check_76c6519fcf02_12.mode ↔ eligible check_76c6519fcf02_12 e ∧
      e.confirms check_76c6519fcf02_12.conduct = .yes ∧ e.refutes check_76c6519fcf02_12.conduct = .no) ∧
    (review check_76c6519fcf02_12 e = absent check_76c6519fcf02_12.mode ↔ eligible check_76c6519fcf02_12 e ∧
      e.confirms check_76c6519fcf02_12.conduct = .no ∧ e.refutes check_76c6519fcf02_12.conduct = .yes) ∧
    (review check_76c6519fcf02_12 e = .conflict ↔ eligible check_76c6519fcf02_12 e ∧
      e.confirms check_76c6519fcf02_12.conduct = .yes ∧ e.refutes check_76c6519fcf02_12.conduct = .yes) :=
  outcomes check_76c6519fcf02_12 e
example : tests check_76c6519fcf02_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市夫子庙秦淮风光带风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d1bc4957593a
原文节选
第二十二条（节选）　保护责任人应当按照风景名胜区相关规划和维护、修缮要求，对历史建筑、规划控制建筑及其他风貌建筑进行维护、修缮，并承担相关费用。
应为事项正反记录核对
-/
def check_76c6519fcf02_22 : Rule :=
  ⟨"保护责任人", .duty, "按照风景名胜区相关规划和维护、修缮要求，对历史建筑、规划控制建筑及其他风貌建筑进行维护、修缮，并承担相关费用"⟩
theorem rule_76c6519fcf02_22 (e : Evidence) :
    (review check_76c6519fcf02_22 e = present check_76c6519fcf02_22.mode ↔ eligible check_76c6519fcf02_22 e ∧
      e.confirms check_76c6519fcf02_22.conduct = .yes ∧ e.refutes check_76c6519fcf02_22.conduct = .no) ∧
    (review check_76c6519fcf02_22 e = absent check_76c6519fcf02_22.mode ↔ eligible check_76c6519fcf02_22 e ∧
      e.confirms check_76c6519fcf02_22.conduct = .no ∧ e.refutes check_76c6519fcf02_22.conduct = .yes) ∧
    (review check_76c6519fcf02_22 e = .conflict ↔ eligible check_76c6519fcf02_22 e ∧
      e.confirms check_76c6519fcf02_22.conduct = .yes ∧ e.refutes check_76c6519fcf02_22.conduct = .yes) :=
  outcomes check_76c6519fcf02_22 e
example : tests check_76c6519fcf02_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第三十条（节选）　用人单位制定规章制度、签订集体合同涉及女职工劳动保护、福利待遇、社会保险等事项的，不得含有歧视妇女的内容。
禁止事项正反记录核对
-/
def check_b4f23f7b5c93_30 : Rule :=
  ⟨"用人单位制定规章制度、签订集体合同涉及女职工劳动保护、福利待遇、社会保险等事项的，", .ban, "含有歧视妇女的内容"⟩
theorem rule_b4f23f7b5c93_30 (e : Evidence) :
    (review check_b4f23f7b5c93_30 e = present check_b4f23f7b5c93_30.mode ↔ eligible check_b4f23f7b5c93_30 e ∧
      e.confirms check_b4f23f7b5c93_30.conduct = .yes ∧ e.refutes check_b4f23f7b5c93_30.conduct = .no) ∧
    (review check_b4f23f7b5c93_30 e = absent check_b4f23f7b5c93_30.mode ↔ eligible check_b4f23f7b5c93_30 e ∧
      e.confirms check_b4f23f7b5c93_30.conduct = .no ∧ e.refutes check_b4f23f7b5c93_30.conduct = .yes) ∧
    (review check_b4f23f7b5c93_30 e = .conflict ↔ eligible check_b4f23f7b5c93_30 e ∧
      e.confirms check_b4f23f7b5c93_30.conduct = .yes ∧ e.refutes check_b4f23f7b5c93_30.conduct = .yes) :=
  outcomes check_b4f23f7b5c93_30 e
example : tests check_b4f23f7b5c93_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第三十三条（节选）　市、区人民政府和江北新区管理机构应当在规划、财政、教育、住房保障等方面采取积极措施，完善落实生育支持政策，减轻妇女和家庭生育养育教育负担。
应为事项正反记录核对
-/
def check_b4f23f7b5c93_33 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", .duty, "在规划、财政、教育、住房保障等方面采取积极措施，完善落实生育支持政策，减轻妇女和家庭生育养育教育负担"⟩
theorem rule_b4f23f7b5c93_33 (e : Evidence) :
    (review check_b4f23f7b5c93_33 e = present check_b4f23f7b5c93_33.mode ↔ eligible check_b4f23f7b5c93_33 e ∧
      e.confirms check_b4f23f7b5c93_33.conduct = .yes ∧ e.refutes check_b4f23f7b5c93_33.conduct = .no) ∧
    (review check_b4f23f7b5c93_33 e = absent check_b4f23f7b5c93_33.mode ↔ eligible check_b4f23f7b5c93_33 e ∧
      e.confirms check_b4f23f7b5c93_33.conduct = .no ∧ e.refutes check_b4f23f7b5c93_33.conduct = .yes) ∧
    (review check_b4f23f7b5c93_33 e = .conflict ↔ eligible check_b4f23f7b5c93_33 e ∧
      e.confirms check_b4f23f7b5c93_33.conduct = .yes ∧ e.refutes check_b4f23f7b5c93_33.conduct = .yes) :=
  outcomes check_b4f23f7b5c93_33 e
example : tests check_b4f23f7b5c93_33 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941699661159d1
原文节选
第四十二条（节选）　农村妇女结婚，未取得其他农村集体经济组织成员身份的，原农村集体经济组织不得取消其成员身份。
禁止事项正反记录核对
-/
def check_b4f23f7b5c93_42 : Rule :=
  ⟨"农村妇女结婚，未取得其他农村集体经济组织成员身份的，原农村集体经济组织", .ban, "取消其成员身份"⟩
theorem rule_b4f23f7b5c93_42 (e : Evidence) :
    (review check_b4f23f7b5c93_42 e = present check_b4f23f7b5c93_42.mode ↔ eligible check_b4f23f7b5c93_42 e ∧
      e.confirms check_b4f23f7b5c93_42.conduct = .yes ∧ e.refutes check_b4f23f7b5c93_42.conduct = .no) ∧
    (review check_b4f23f7b5c93_42 e = absent check_b4f23f7b5c93_42.mode ↔ eligible check_b4f23f7b5c93_42 e ∧
      e.confirms check_b4f23f7b5c93_42.conduct = .no ∧ e.refutes check_b4f23f7b5c93_42.conduct = .yes) ∧
    (review check_b4f23f7b5c93_42 e = .conflict ↔ eligible check_b4f23f7b5c93_42 e ∧
      e.confirms check_b4f23f7b5c93_42.conduct = .yes ∧ e.refutes check_b4f23f7b5c93_42.conduct = .yes) :=
  outcomes check_b4f23f7b5c93_42 e
example : tests check_b4f23f7b5c93_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第十二条（节选）　房屋使用安全责任人在楼面结构层开凿、扩大洞口，或者拆改房屋中抗震、防火措施以外的非承重墙体的，应当向房屋所在地的区房屋安全行政主管部门申请房屋结构变动安全许可。
应为事项正反记录核对
-/
def check_6d2f56e34b06_12 : Rule :=
  ⟨"房屋使用安全责任人在楼面结构层开凿、扩大洞口，或者拆改房屋中抗震、防火措施以外的非承重墙体的，", .duty, "向房屋所在地的区房屋安全行政主管部门申请房屋结构变动安全许可"⟩
theorem rule_6d2f56e34b06_12 (e : Evidence) :
    (review check_6d2f56e34b06_12 e = present check_6d2f56e34b06_12.mode ↔ eligible check_6d2f56e34b06_12 e ∧
      e.confirms check_6d2f56e34b06_12.conduct = .yes ∧ e.refutes check_6d2f56e34b06_12.conduct = .no) ∧
    (review check_6d2f56e34b06_12 e = absent check_6d2f56e34b06_12.mode ↔ eligible check_6d2f56e34b06_12 e ∧
      e.confirms check_6d2f56e34b06_12.conduct = .no ∧ e.refutes check_6d2f56e34b06_12.conduct = .yes) ∧
    (review check_6d2f56e34b06_12 e = .conflict ↔ eligible check_6d2f56e34b06_12 e ∧
      e.confirms check_6d2f56e34b06_12.conduct = .yes ∧ e.refutes check_6d2f56e34b06_12.conduct = .yes) :=
  outcomes check_6d2f56e34b06_12 e
example : tests check_6d2f56e34b06_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f1183727f
原文节选
第四十九条（节选）　镇人民政府、街道办事处应当会同规划、建设、国土资源、城市管理等相关部门结合新农村建设和村庄综合治理，有计划地对辖区内手续不全的农村房屋依法采取补办手续、拆除、改建等方式进行治理。
应为事项正反记录核对
-/
def check_6d2f56e34b06_49 : Rule :=
  ⟨"镇人民政府、街道办事处", .duty, "会同规划、建设、国土资源、城市管理等相关部门结合新农村建设和村庄综合治理，有计划地对辖区内手续不全的农村房屋依法采取补办手续、拆除、改建等方式进行治理"⟩
theorem rule_6d2f56e34b06_49 (e : Evidence) :
    (review check_6d2f56e34b06_49 e = present check_6d2f56e34b06_49.mode ↔ eligible check_6d2f56e34b06_49 e ∧
      e.confirms check_6d2f56e34b06_49.conduct = .yes ∧ e.refutes check_6d2f56e34b06_49.conduct = .no) ∧
    (review check_6d2f56e34b06_49 e = absent check_6d2f56e34b06_49.mode ↔ eligible check_6d2f56e34b06_49 e ∧
      e.confirms check_6d2f56e34b06_49.conduct = .no ∧ e.refutes check_6d2f56e34b06_49.conduct = .yes) ∧
    (review check_6d2f56e34b06_49 e = .conflict ↔ eligible check_6d2f56e34b06_49 e ∧
      e.confirms check_6d2f56e34b06_49.conduct = .yes ∧ e.refutes check_6d2f56e34b06_49.conduct = .yes) :=
  outcomes check_6d2f56e34b06_49 e
example : tests check_6d2f56e34b06_49 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市教育督导条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bb718ffca2d22
原文节选
第五条（节选）　教育督导工作应当依法、科学开展，以提高教育教学质量为中心，遵循教育规律，坚持实事求是、客观公正，坚持督政与督学并重、监督与指导并重。
应为事项正反记录核对
-/
def check_b2eec7f81bf0_5 : Rule :=
  ⟨"教育督导工作", .duty, "依法、科学开展，以提高教育教学质量为中心，遵循教育规律，坚持实事求是、客观公正，坚持督政与督学并重、监督与指导并重"⟩
theorem rule_b2eec7f81bf0_5 (e : Evidence) :
    (review check_b2eec7f81bf0_5 e = present check_b2eec7f81bf0_5.mode ↔ eligible check_b2eec7f81bf0_5 e ∧
      e.confirms check_b2eec7f81bf0_5.conduct = .yes ∧ e.refutes check_b2eec7f81bf0_5.conduct = .no) ∧
    (review check_b2eec7f81bf0_5 e = absent check_b2eec7f81bf0_5.mode ↔ eligible check_b2eec7f81bf0_5 e ∧
      e.confirms check_b2eec7f81bf0_5.conduct = .no ∧ e.refutes check_b2eec7f81bf0_5.conduct = .yes) ∧
    (review check_b2eec7f81bf0_5 e = .conflict ↔ eligible check_b2eec7f81bf0_5 e ∧
      e.confirms check_b2eec7f81bf0_5.conduct = .yes ∧ e.refutes check_b2eec7f81bf0_5.conduct = .yes) :=
  outcomes check_b2eec7f81bf0_5 e
example : tests check_b2eec7f81bf0_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第三条（节选）　本市文明行为促进工作应当弘扬南京市民开明开放、诚朴诚信、博爱博雅、创业创新的精神，以美丽整洁的生活环境、规范有序的社会秩序、便捷高效的公共服务为目标，形成向上向善、诚信互助的社风民风。
应为事项正反记录核对
-/
def check_df0d94c62513_3 : Rule :=
  ⟨"本市文明行为促进工作", .duty, "弘扬南京市民开明开放、诚朴诚信、博爱博雅、创业创新的精神，以美丽整洁的生活环境、规范有序的社会秩序、便捷高效的公共服务为目标，形成向上向善、诚信互助的社风民风"⟩
theorem rule_df0d94c62513_3 (e : Evidence) :
    (review check_df0d94c62513_3 e = present check_df0d94c62513_3.mode ↔ eligible check_df0d94c62513_3 e ∧
      e.confirms check_df0d94c62513_3.conduct = .yes ∧ e.refutes check_df0d94c62513_3.conduct = .no) ∧
    (review check_df0d94c62513_3 e = absent check_df0d94c62513_3.mode ↔ eligible check_df0d94c62513_3 e ∧
      e.confirms check_df0d94c62513_3.conduct = .no ∧ e.refutes check_df0d94c62513_3.conduct = .yes) ∧
    (review check_df0d94c62513_3 e = .conflict ↔ eligible check_df0d94c62513_3 e ∧
      e.confirms check_df0d94c62513_3.conduct = .yes ∧ e.refutes check_df0d94c62513_3.conduct = .yes) :=
  outcomes check_df0d94c62513_3 e
example : tests check_df0d94c62513_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174a0b5719b002c
原文节选
第三十七条（节选）　中小学校应当与爱国主义教育基地建立工作联系制度，制定教育活动计划，组织学生到基地参加教育活动，培养青少年爱国主义情怀。
应为事项正反记录核对
-/
def check_df0d94c62513_37 : Rule :=
  ⟨"中小学校", .duty, "与爱国主义教育基地建立工作联系制度，制定教育活动计划，组织学生到基地参加教育活动，培养青少年爱国主义情怀"⟩
theorem rule_df0d94c62513_37 (e : Evidence) :
    (review check_df0d94c62513_37 e = present check_df0d94c62513_37.mode ↔ eligible check_df0d94c62513_37 e ∧
      e.confirms check_df0d94c62513_37.conduct = .yes ∧ e.refutes check_df0d94c62513_37.conduct = .no) ∧
    (review check_df0d94c62513_37 e = absent check_df0d94c62513_37.mode ↔ eligible check_df0d94c62513_37 e ∧
      e.confirms check_df0d94c62513_37.conduct = .no ∧ e.refutes check_df0d94c62513_37.conduct = .yes) ∧
    (review check_df0d94c62513_37 e = .conflict ↔ eligible check_df0d94c62513_37 e ∧
      e.confirms check_df0d94c62513_37.conduct = .yes ∧ e.refutes check_df0d94c62513_37.conduct = .yes) :=
  outcomes check_df0d94c62513_37 e
example : tests check_df0d94c62513_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第六条（节选）　盲人协会、聋人协会、肢残人协会、智力残疾人及亲友协会、精神残疾人及亲友协会等专门协会，应当加强和本类别残疾人的沟通联系，反映残疾人的特殊愿望和需求，组织开展各类服务项目和活动，帮助本类别残疾人解决实际困难。
应为事项正反记录核对
-/
def check_b6dd69a2af10_6 : Rule :=
  ⟨"盲人协会、聋人协会、肢残人协会、智力残疾人及亲友协会、精神残疾人及亲友协会等专门协会，", .duty, "加强和本类别残疾人的沟通联系，反映残疾人的特殊愿望和需求，组织开展各类服务项目和活动，帮助本类别残疾人解决实际困难"⟩
theorem rule_b6dd69a2af10_6 (e : Evidence) :
    (review check_b6dd69a2af10_6 e = present check_b6dd69a2af10_6.mode ↔ eligible check_b6dd69a2af10_6 e ∧
      e.confirms check_b6dd69a2af10_6.conduct = .yes ∧ e.refutes check_b6dd69a2af10_6.conduct = .no) ∧
    (review check_b6dd69a2af10_6 e = absent check_b6dd69a2af10_6.mode ↔ eligible check_b6dd69a2af10_6 e ∧
      e.confirms check_b6dd69a2af10_6.conduct = .no ∧ e.refutes check_b6dd69a2af10_6.conduct = .yes) ∧
    (review check_b6dd69a2af10_6 e = .conflict ↔ eligible check_b6dd69a2af10_6 e ∧
      e.confirms check_b6dd69a2af10_6.conduct = .yes ∧ e.refutes check_b6dd69a2af10_6.conduct = .yes) :=
  outcomes check_b6dd69a2af10_6 e
example : tests check_b6dd69a2af10_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e1815412f8
原文节选
第四十二条（节选）　市、区人民政府和江北新区管理机构应当对符合保障性住房申请条件的残疾人家庭优先安排保障性住房，对农村低收入残疾人家庭危房改造给予适当补贴。
应为事项正反记录核对
-/
def check_b6dd69a2af10_42 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构", .duty, "对符合保障性住房申请条件的残疾人家庭优先安排保障性住房，对农村低收入残疾人家庭危房改造给予适当补贴"⟩
theorem rule_b6dd69a2af10_42 (e : Evidence) :
    (review check_b6dd69a2af10_42 e = present check_b6dd69a2af10_42.mode ↔ eligible check_b6dd69a2af10_42 e ∧
      e.confirms check_b6dd69a2af10_42.conduct = .yes ∧ e.refutes check_b6dd69a2af10_42.conduct = .no) ∧
    (review check_b6dd69a2af10_42 e = absent check_b6dd69a2af10_42.mode ↔ eligible check_b6dd69a2af10_42 e ∧
      e.confirms check_b6dd69a2af10_42.conduct = .no ∧ e.refutes check_b6dd69a2af10_42.conduct = .yes) ∧
    (review check_b6dd69a2af10_42 e = .conflict ↔ eligible check_b6dd69a2af10_42 e ∧
      e.confirms check_b6dd69a2af10_42.conduct = .yes ∧ e.refutes check_b6dd69a2af10_42.conduct = .yes) :=
  outcomes check_b6dd69a2af10_42 e
example : tests check_b6dd69a2af10_42 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec033719f71a7
原文节选
第三十五条（节选）　居住建筑和公益性公共建筑的节能改造，市、区人民政府和江北新区管理机构应当适当给予补贴。
应为事项正反记录核对
-/
def check_4ac63fd6c002_35 : Rule :=
  ⟨"居住建筑和公益性公共建筑的节能改造，市、区人民政府和江北新区管理机构", .duty, "适当给予补贴"⟩
theorem rule_4ac63fd6c002_35 (e : Evidence) :
    (review check_4ac63fd6c002_35 e = present check_4ac63fd6c002_35.mode ↔ eligible check_4ac63fd6c002_35 e ∧
      e.confirms check_4ac63fd6c002_35.conduct = .yes ∧ e.refutes check_4ac63fd6c002_35.conduct = .no) ∧
    (review check_4ac63fd6c002_35 e = absent check_4ac63fd6c002_35.mode ↔ eligible check_4ac63fd6c002_35 e ∧
      e.confirms check_4ac63fd6c002_35.conduct = .no ∧ e.refutes check_4ac63fd6c002_35.conduct = .yes) ∧
    (review check_4ac63fd6c002_35 e = .conflict ↔ eligible check_4ac63fd6c002_35 e ∧
      e.confirms check_4ac63fd6c002_35.conduct = .yes ∧ e.refutes check_4ac63fd6c002_35.conduct = .yes) :=
  outcomes check_4ac63fd6c002_35 e
example : tests check_4ac63fd6c002_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市水库保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c5fbc815134
原文节选
第二十四条（节选）　在水库生态保护带内，区人民政府和江北新区管理机构应当采取措施，减少生产、生活污水对水库的污染，防治农业面源污染，对主要入库河道、河口进行综合治理，实施生态恢复。
应为事项正反记录核对
-/
def check_92795730f937_24 : Rule :=
  ⟨"在水库生态保护带内，区人民政府和江北新区管理机构", .duty, "采取措施，减少生产、生活污水对水库的污染，防治农业面源污染，对主要入库河道、河口进行综合治理，实施生态恢复"⟩
theorem rule_92795730f937_24 (e : Evidence) :
    (review check_92795730f937_24 e = present check_92795730f937_24.mode ↔ eligible check_92795730f937_24 e ∧
      e.confirms check_92795730f937_24.conduct = .yes ∧ e.refutes check_92795730f937_24.conduct = .no) ∧
    (review check_92795730f937_24 e = absent check_92795730f937_24.mode ↔ eligible check_92795730f937_24 e ∧
      e.confirms check_92795730f937_24.conduct = .no ∧ e.refutes check_92795730f937_24.conduct = .yes) ∧
    (review check_92795730f937_24 e = .conflict ↔ eligible check_92795730f937_24 e ∧
      e.confirms check_92795730f937_24.conduct = .yes ∧ e.refutes check_92795730f937_24.conduct = .yes) :=
  outcomes check_92795730f937_24 e
example : tests check_92795730f937_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第十九条（节选）　任何单位和个人不得占用、围圈、填堵玄武湖水体、水面。
禁止事项正反记录核对
-/
def check_9cf3b30dee67_19 : Rule :=
  ⟨"任何单位和个人", .ban, "占用、围圈、填堵玄武湖水体、水面"⟩
theorem rule_9cf3b30dee67_19 (e : Evidence) :
    (review check_9cf3b30dee67_19 e = present check_9cf3b30dee67_19.mode ↔ eligible check_9cf3b30dee67_19 e ∧
      e.confirms check_9cf3b30dee67_19.conduct = .yes ∧ e.refutes check_9cf3b30dee67_19.conduct = .no) ∧
    (review check_9cf3b30dee67_19 e = absent check_9cf3b30dee67_19.mode ↔ eligible check_9cf3b30dee67_19 e ∧
      e.confirms check_9cf3b30dee67_19.conduct = .no ∧ e.refutes check_9cf3b30dee67_19.conduct = .yes) ∧
    (review check_9cf3b30dee67_19 e = .conflict ↔ eligible check_9cf3b30dee67_19 e ∧
      e.confirms check_9cf3b30dee67_19.conduct = .yes ∧ e.refutes check_9cf3b30dee67_19.conduct = .yes) :=
  outcomes check_9cf3b30dee67_19 e
example : tests check_9cf3b30dee67_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市玄武湖景区保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1013e10ac
原文节选
第二十六条（节选）　规划、建设、环境保护、宗教事务、文物、水行政等主管部门以及玄武区人民政府应当依据本条例规定，按照职责与管辖履行规划建设、水体保护、文物保护等职责。
应为事项正反记录核对
-/
def check_9cf3b30dee67_26 : Rule :=
  ⟨"规划、建设、环境保护、宗教事务、文物、水行政等主管部门以及玄武区人民政府", .duty, "依据本条例规定，按照职责与管辖履行规划建设、水体保护、文物保护等职责"⟩
theorem rule_9cf3b30dee67_26 (e : Evidence) :
    (review check_9cf3b30dee67_26 e = present check_9cf3b30dee67_26.mode ↔ eligible check_9cf3b30dee67_26 e ∧
      e.confirms check_9cf3b30dee67_26.conduct = .yes ∧ e.refutes check_9cf3b30dee67_26.conduct = .no) ∧
    (review check_9cf3b30dee67_26 e = absent check_9cf3b30dee67_26.mode ↔ eligible check_9cf3b30dee67_26 e ∧
      e.confirms check_9cf3b30dee67_26.conduct = .no ∧ e.refutes check_9cf3b30dee67_26.conduct = .yes) ∧
    (review check_9cf3b30dee67_26 e = .conflict ↔ eligible check_9cf3b30dee67_26 e ∧
      e.confirms check_9cf3b30dee67_26.conduct = .yes ∧ e.refutes check_9cf3b30dee67_26.conduct = .yes) :=
  outcomes check_9cf3b30dee67_26 e
example : tests check_9cf3b30dee67_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f38646956767
原文节选
第十条（节选）　市、区人民政府和江北新区管理机构及其有关部门应当综合运用财政、税收、金融、产业、科技、人才等政策措施，健全知识产权激励和保障机制，建立以企业为主体、市场为导向、产学研服金相结合的知识产权高质量发展体系。
应为事项正反记录核对
-/
def check_719bc0378481_10 : Rule :=
  ⟨"市、区人民政府和江北新区管理机构及其有关部门", .duty, "综合运用财政、税收、金融、产业、科技、人才等政策措施，健全知识产权激励和保障机制，建立以企业为主体、市场为导向、产学研服金相结合的知识产权高质量发展体系"⟩
theorem rule_719bc0378481_10 (e : Evidence) :
    (review check_719bc0378481_10 e = present check_719bc0378481_10.mode ↔ eligible check_719bc0378481_10 e ∧
      e.confirms check_719bc0378481_10.conduct = .yes ∧ e.refutes check_719bc0378481_10.conduct = .no) ∧
    (review check_719bc0378481_10 e = absent check_719bc0378481_10.mode ↔ eligible check_719bc0378481_10 e ∧
      e.confirms check_719bc0378481_10.conduct = .no ∧ e.refutes check_719bc0378481_10.conduct = .yes) ∧
    (review check_719bc0378481_10 e = .conflict ↔ eligible check_719bc0378481_10 e ∧
      e.confirms check_719bc0378481_10.conduct = .yes ∧ e.refutes check_719bc0378481_10.conduct = .yes) :=
  outcomes check_719bc0378481_10 e
example : tests check_719bc0378481_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c7b4eaf5424
原文节选
第六十条（节选）　社会信用主体可以通过公开信用承诺、提交信用报告、承担违约责任、与权利人和解等方式修复信用。
可选事项正反记录核对
-/
def check_515e0fb155dc_60 : Rule :=
  ⟨"社会信用主体", .choice, "通过公开信用承诺、提交信用报告、承担违约责任、与权利人和解等方式修复信用"⟩
theorem rule_515e0fb155dc_60 (e : Evidence) :
    (review check_515e0fb155dc_60 e = present check_515e0fb155dc_60.mode ↔ eligible check_515e0fb155dc_60 e ∧
      e.confirms check_515e0fb155dc_60.conduct = .yes ∧ e.refutes check_515e0fb155dc_60.conduct = .no) ∧
    (review check_515e0fb155dc_60 e = absent check_515e0fb155dc_60.mode ↔ eligible check_515e0fb155dc_60 e ∧
      e.confirms check_515e0fb155dc_60.conduct = .no ∧ e.refutes check_515e0fb155dc_60.conduct = .yes) ∧
    (review check_515e0fb155dc_60 e = .conflict ↔ eligible check_515e0fb155dc_60 e ∧
      e.confirms check_515e0fb155dc_60.conduct = .yes ∧ e.refutes check_515e0fb155dc_60.conduct = .yes) :=
  outcomes check_515e0fb155dc_60 e
example : tests check_515e0fb155dc_60 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d2ce81120c
原文节选
第十九条（节选）　职业学校、职业培训机构和其他职业教育机构应当结合职业培训，开展科技教育，普及科技知识，提高劳动者科技素质。
应为事项正反记录核对
-/
def check_f49981c16bb1_19 : Rule :=
  ⟨"职业学校、职业培训机构和其他职业教育机构", .duty, "结合职业培训，开展科技教育，普及科技知识，提高劳动者科技素质"⟩
theorem rule_f49981c16bb1_19 (e : Evidence) :
    (review check_f49981c16bb1_19 e = present check_f49981c16bb1_19.mode ↔ eligible check_f49981c16bb1_19 e ∧
      e.confirms check_f49981c16bb1_19.conduct = .yes ∧ e.refutes check_f49981c16bb1_19.conduct = .no) ∧
    (review check_f49981c16bb1_19 e = absent check_f49981c16bb1_19.mode ↔ eligible check_f49981c16bb1_19 e ∧
      e.confirms check_f49981c16bb1_19.conduct = .no ∧ e.refutes check_f49981c16bb1_19.conduct = .yes) ∧
    (review check_f49981c16bb1_19 e = .conflict ↔ eligible check_f49981c16bb1_19 e ∧
      e.confirms check_f49981c16bb1_19.conduct = .yes ∧ e.refutes check_f49981c16bb1_19.conduct = .yes) :=
  outcomes check_f49981c16bb1_19 e
example : tests check_f49981c16bb1_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市管线管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167cea4cdc33a83
原文节选
第三十七条（节选）　管线产权、管理单位应当根据统一的数据标准和共享机制建立专业管线信息系统，做好管线运行信息的存储和维护，按照相关规定向管线数字化管理机构及时、准确报送管线信息。
应为事项正反记录核对
-/
def check_6713cf1183f8_37 : Rule :=
  ⟨"管线产权、管理单位", .duty, "根据统一的数据标准和共享机制建立专业管线信息系统，做好管线运行信息的存储和维护，按照相关规定向管线数字化管理机构及时、准确报送管线信息"⟩
theorem rule_6713cf1183f8_37 (e : Evidence) :
    (review check_6713cf1183f8_37 e = present check_6713cf1183f8_37.mode ↔ eligible check_6713cf1183f8_37 e ∧
      e.confirms check_6713cf1183f8_37.conduct = .yes ∧ e.refutes check_6713cf1183f8_37.conduct = .no) ∧
    (review check_6713cf1183f8_37 e = absent check_6713cf1183f8_37.mode ↔ eligible check_6713cf1183f8_37 e ∧
      e.confirms check_6713cf1183f8_37.conduct = .no ∧ e.refutes check_6713cf1183f8_37.conduct = .yes) ∧
    (review check_6713cf1183f8_37 e = .conflict ↔ eligible check_6713cf1183f8_37 e ∧
      e.confirms check_6713cf1183f8_37.conduct = .yes ∧ e.refutes check_6713cf1183f8_37.conduct = .yes) :=
  outcomes check_6713cf1183f8_37 e
example : tests check_6713cf1183f8_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第八条（节选）　景区规划应当突出景区的自然特性、文化内涵、生态保护和地方特色，合理设定功能结构和空间布局，明确保护要求和措施，合理划定建设用地，严格控制建设规模并明确控制指标。
应为事项正反记录核对
-/
def check_f727755933b9_8 : Rule :=
  ⟨"景区规划", .duty, "突出景区的自然特性、文化内涵、生态保护和地方特色，合理设定功能结构和空间布局，明确保护要求和措施，合理划定建设用地，严格控制建设规模并明确控制指标"⟩
theorem rule_f727755933b9_8 (e : Evidence) :
    (review check_f727755933b9_8 e = present check_f727755933b9_8.mode ↔ eligible check_f727755933b9_8 e ∧
      e.confirms check_f727755933b9_8.conduct = .yes ∧ e.refutes check_f727755933b9_8.conduct = .no) ∧
    (review check_f727755933b9_8 e = absent check_f727755933b9_8.mode ↔ eligible check_f727755933b9_8 e ∧
      e.confirms check_f727755933b9_8.conduct = .no ∧ e.refutes check_f727755933b9_8.conduct = .yes) ∧
    (review check_f727755933b9_8 e = .conflict ↔ eligible check_f727755933b9_8 e ∧
      e.confirms check_f727755933b9_8.conduct = .yes ∧ e.refutes check_f727755933b9_8.conduct = .yes) :=
  outcomes check_f727755933b9_8 e
example : tests check_f727755933b9_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市老山景区保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b0660333f153b
原文节选
第三十条（节选）　在景区举办大型游乐、演出、攀岩、滑翔或者从事影视剧拍摄、广告等活动，有关行政主管部门审批时，应当征求景区管理机构的意见。
应为事项正反记录核对
-/
def check_f727755933b9_30 : Rule :=
  ⟨"在景区举办大型游乐、演出、攀岩、滑翔或者从事影视剧拍摄、广告等活动，有关行政主管部门审批时，", .duty, "征求景区管理机构的意见"⟩
theorem rule_f727755933b9_30 (e : Evidence) :
    (review check_f727755933b9_30 e = present check_f727755933b9_30.mode ↔ eligible check_f727755933b9_30 e ∧
      e.confirms check_f727755933b9_30.conduct = .yes ∧ e.refutes check_f727755933b9_30.conduct = .no) ∧
    (review check_f727755933b9_30 e = absent check_f727755933b9_30.mode ↔ eligible check_f727755933b9_30 e ∧
      e.confirms check_f727755933b9_30.conduct = .no ∧ e.refutes check_f727755933b9_30.conduct = .yes) ∧
    (review check_f727755933b9_30 e = .conflict ↔ eligible check_f727755933b9_30 e ∧
      e.confirms check_f727755933b9_30.conduct = .yes ∧ e.refutes check_f727755933b9_30.conduct = .yes) :=
  outcomes check_f727755933b9_30 e
example : tests check_f727755933b9_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市雨花台烈士陵园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efb670e3a6e30
原文节选
第十七条（节选）　雨花台烈士陵园保护范围内的地形地貌、林木植被、山体岩石、泉湖水体等是英雄烈士纪念设施依存的环境载体，受法律保护，任何单位和个人不得破坏或者随意改变。
禁止事项正反记录核对
-/
def check_3cadbf8f573a_17 : Rule :=
  ⟨"雨花台烈士陵园保护范围内的地形地貌、林木植被、山体岩石、泉湖水体等是英雄烈士纪念设施依存的环境载体，受法律保护，任何单位和个人", .ban, "破坏或者随意改变"⟩
theorem rule_3cadbf8f573a_17 (e : Evidence) :
    (review check_3cadbf8f573a_17 e = present check_3cadbf8f573a_17.mode ↔ eligible check_3cadbf8f573a_17 e ∧
      e.confirms check_3cadbf8f573a_17.conduct = .yes ∧ e.refutes check_3cadbf8f573a_17.conduct = .no) ∧
    (review check_3cadbf8f573a_17 e = absent check_3cadbf8f573a_17.mode ↔ eligible check_3cadbf8f573a_17 e ∧
      e.confirms check_3cadbf8f573a_17.conduct = .no ∧ e.refutes check_3cadbf8f573a_17.conduct = .yes) ∧
    (review check_3cadbf8f573a_17 e = .conflict ↔ eligible check_3cadbf8f573a_17 e ∧
      e.confirms check_3cadbf8f573a_17.conduct = .yes ∧ e.refutes check_3cadbf8f573a_17.conduct = .yes) :=
  outcomes check_3cadbf8f573a_17 e
example : tests check_3cadbf8f573a_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南京市鼓励和保护台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df0b4a1de0
原文节选
第三条（节选）　台湾同胞投资者在本市的投资活动必须遵守国家法律、法规和本省、市地方性法规。
应为事项正反记录核对
-/
def check_d2c817345546_3 : Rule :=
  ⟨"台湾同胞投资者在本市的投资活动", .duty, "遵守国家法律、法规和本省、市地方性法规"⟩
theorem rule_d2c817345546_3 (e : Evidence) :
    (review check_d2c817345546_3 e = present check_d2c817345546_3.mode ↔ eligible check_d2c817345546_3 e ∧
      e.confirms check_d2c817345546_3.conduct = .yes ∧ e.refutes check_d2c817345546_3.conduct = .no) ∧
    (review check_d2c817345546_3 e = absent check_d2c817345546_3.mode ↔ eligible check_d2c817345546_3 e ∧
      e.confirms check_d2c817345546_3.conduct = .no ∧ e.refutes check_d2c817345546_3.conduct = .yes) ∧
    (review check_d2c817345546_3 e = .conflict ↔ eligible check_d2c817345546_3 e ∧
      e.confirms check_d2c817345546_3.conduct = .yes ∧ e.refutes check_d2c817345546_3.conduct = .yes) :=
  outcomes check_d2c817345546_3 e
example : tests check_d2c817345546_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
