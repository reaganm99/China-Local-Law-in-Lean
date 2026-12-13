import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《呼和浩特市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b5823169278c
原文节选
第二条（节选）　市人民代表大会代表工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线。
应为事项正反记录核对
-/
def check_271db2382d6f_2 : Rule :=
  ⟨"市人民代表大会代表工作", .duty, "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线"⟩
theorem rule_271db2382d6f_2 (e : Evidence) :
    (review check_271db2382d6f_2 e = present check_271db2382d6f_2.mode ↔ eligible check_271db2382d6f_2 e ∧
      e.confirms check_271db2382d6f_2.conduct = .yes ∧ e.refutes check_271db2382d6f_2.conduct = .no) ∧
    (review check_271db2382d6f_2 e = absent check_271db2382d6f_2.mode ↔ eligible check_271db2382d6f_2 e ∧
      e.confirms check_271db2382d6f_2.conduct = .no ∧ e.refutes check_271db2382d6f_2.conduct = .yes) ∧
    (review check_271db2382d6f_2 e = .conflict ↔ eligible check_271db2382d6f_2 e ∧
      e.confirms check_271db2382d6f_2.conduct = .yes ∧ e.refutes check_271db2382d6f_2.conduct = .yes) :=
  outcomes check_271db2382d6f_2 e
example : tests check_271db2382d6f_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909154ac8e74e3
原文节选
第十五条（节选）　有关的专门委员会或者常务委员会有关工作机构应当提前参与有关方面的地方性法规草案起草工作。
应为事项正反记录核对
-/
def check_6d9f1df4566d_15 : Rule :=
  ⟨"有关的专门委员会或者常务委员会有关工作机构", .duty, "提前参与有关方面的地方性法规草案起草工作"⟩
theorem rule_6d9f1df4566d_15 (e : Evidence) :
    (review check_6d9f1df4566d_15 e = present check_6d9f1df4566d_15.mode ↔ eligible check_6d9f1df4566d_15 e ∧
      e.confirms check_6d9f1df4566d_15.conduct = .yes ∧ e.refutes check_6d9f1df4566d_15.conduct = .no) ∧
    (review check_6d9f1df4566d_15 e = absent check_6d9f1df4566d_15.mode ↔ eligible check_6d9f1df4566d_15 e ∧
      e.confirms check_6d9f1df4566d_15.conduct = .no ∧ e.refutes check_6d9f1df4566d_15.conduct = .yes) ∧
    (review check_6d9f1df4566d_15 e = .conflict ↔ eligible check_6d9f1df4566d_15 e ∧
      e.confirms check_6d9f1df4566d_15.conduct = .yes ∧ e.refutes check_6d9f1df4566d_15.conduct = .yes) :=
  outcomes check_6d9f1df4566d_15 e
example : tests check_6d9f1df4566d_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第二十三条（节选）　市出席自治区人民代表大会代表，可以列席市人民代表大会会议。
可选事项正反记录核对
-/
def check_c55ad1cb84af_23 : Rule :=
  ⟨"市出席自治区人民代表大会代表，", .choice, "列席市人民代表大会会议"⟩
theorem rule_c55ad1cb84af_23 (e : Evidence) :
    (review check_c55ad1cb84af_23 e = present check_c55ad1cb84af_23.mode ↔ eligible check_c55ad1cb84af_23 e ∧
      e.confirms check_c55ad1cb84af_23.conduct = .yes ∧ e.refutes check_c55ad1cb84af_23.conduct = .no) ∧
    (review check_c55ad1cb84af_23 e = absent check_c55ad1cb84af_23.mode ↔ eligible check_c55ad1cb84af_23 e ∧
      e.confirms check_c55ad1cb84af_23.conduct = .no ∧ e.refutes check_c55ad1cb84af_23.conduct = .yes) ∧
    (review check_c55ad1cb84af_23 e = .conflict ↔ eligible check_c55ad1cb84af_23 e ∧
      e.confirms check_c55ad1cb84af_23.conduct = .yes ∧ e.refutes check_c55ad1cb84af_23.conduct = .yes) :=
  outcomes check_c55ad1cb84af_23 e
example : tests check_c55ad1cb84af_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc9bbbe25258
原文节选
第五十二条（节选）　各代表团审议议案和有关报告的时候，有关部门应当派负责人员到会，听取意见，回答询问。
应为事项正反记录核对
-/
def check_c55ad1cb84af_52 : Rule :=
  ⟨"各代表团审议议案和有关报告的时候，有关部门", .duty, "派负责人员到会，听取意见，回答询问"⟩
theorem rule_c55ad1cb84af_52 (e : Evidence) :
    (review check_c55ad1cb84af_52 e = present check_c55ad1cb84af_52.mode ↔ eligible check_c55ad1cb84af_52 e ∧
      e.confirms check_c55ad1cb84af_52.conduct = .yes ∧ e.refutes check_c55ad1cb84af_52.conduct = .no) ∧
    (review check_c55ad1cb84af_52 e = absent check_c55ad1cb84af_52.mode ↔ eligible check_c55ad1cb84af_52 e ∧
      e.confirms check_c55ad1cb84af_52.conduct = .no ∧ e.refutes check_c55ad1cb84af_52.conduct = .yes) ∧
    (review check_c55ad1cb84af_52 e = .conflict ↔ eligible check_c55ad1cb84af_52 e ∧
      e.confirms check_c55ad1cb84af_52.conduct = .yes ∧ e.refutes check_c55ad1cb84af_52.conduct = .yes) :=
  outcomes check_c55ad1cb84af_52 e
example : tests check_c55ad1cb84af_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第三条（节选）　博物馆事业发展应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持科学规划、统筹协调，改革创新、社会参与，开放共享、服务大众的原则。
应为事项正反记录核对
-/
def check_088866b86a31_3 : Rule :=
  ⟨"博物馆事业发展", .duty, "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持科学规划、统筹协调，改革创新、社会参与，开放共享、服务大众的原则"⟩
theorem rule_088866b86a31_3 (e : Evidence) :
    (review check_088866b86a31_3 e = present check_088866b86a31_3.mode ↔ eligible check_088866b86a31_3 e ∧
      e.confirms check_088866b86a31_3.conduct = .yes ∧ e.refutes check_088866b86a31_3.conduct = .no) ∧
    (review check_088866b86a31_3 e = absent check_088866b86a31_3.mode ↔ eligible check_088866b86a31_3 e ∧
      e.confirms check_088866b86a31_3.conduct = .no ∧ e.refutes check_088866b86a31_3.conduct = .yes) ∧
    (review check_088866b86a31_3 e = .conflict ↔ eligible check_088866b86a31_3 e ∧
      e.confirms check_088866b86a31_3.conduct = .yes ∧ e.refutes check_088866b86a31_3.conduct = .yes) :=
  outcomes check_088866b86a31_3 e
example : tests check_088866b86a31_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第七条（节选）　编制博物馆事业发展规划应当根据本市国民经济和社会发展水平、藏品资源、文化特色和公众精神文化需求等，科学确定博物馆事业发展方向、数量、种类、规模和布局等，使本市博物馆充分展示独特的自然和历史文化资源，建立具有本市特色的博物馆体系。
应为事项正反记录核对
-/
def check_088866b86a31_7 : Rule :=
  ⟨"编制博物馆事业发展规划", .duty, "根据本市国民经济和社会发展水平、藏品资源、文化特色和公众精神文化需求等，科学确定博物馆事业发展方向、数量、种类、规模和布局等，使本市博物馆充分展示独特的自然和历史文化资源，建立具有本市特色的博物馆体系"⟩
theorem rule_088866b86a31_7 (e : Evidence) :
    (review check_088866b86a31_7 e = present check_088866b86a31_7.mode ↔ eligible check_088866b86a31_7 e ∧
      e.confirms check_088866b86a31_7.conduct = .yes ∧ e.refutes check_088866b86a31_7.conduct = .no) ∧
    (review check_088866b86a31_7 e = absent check_088866b86a31_7.mode ↔ eligible check_088866b86a31_7 e ∧
      e.confirms check_088866b86a31_7.conduct = .no ∧ e.refutes check_088866b86a31_7.conduct = .yes) ∧
    (review check_088866b86a31_7 e = .conflict ↔ eligible check_088866b86a31_7 e ∧
      e.confirms check_088866b86a31_7.conduct = .yes ∧ e.refutes check_088866b86a31_7.conduct = .yes) :=
  outcomes check_088866b86a31_7 e
example : tests check_088866b86a31_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第十条（节选）　市、旗县区人民政府文物主管部门应当孵化培育博物馆，将具备部分博物馆功能、尚未达到登记备案条件的社会机构，纳入行业指导范畴。
应为事项正反记录核对
-/
def check_088866b86a31_10 : Rule :=
  ⟨"市、旗县区人民政府文物主管部门", .duty, "孵化培育博物馆，将具备部分博物馆功能、尚未达到登记备案条件的社会机构，纳入行业指导范畴"⟩
theorem rule_088866b86a31_10 (e : Evidence) :
    (review check_088866b86a31_10 e = present check_088866b86a31_10.mode ↔ eligible check_088866b86a31_10 e ∧
      e.confirms check_088866b86a31_10.conduct = .yes ∧ e.refutes check_088866b86a31_10.conduct = .no) ∧
    (review check_088866b86a31_10 e = absent check_088866b86a31_10.mode ↔ eligible check_088866b86a31_10 e ∧
      e.confirms check_088866b86a31_10.conduct = .no ∧ e.refutes check_088866b86a31_10.conduct = .yes) ∧
    (review check_088866b86a31_10 e = .conflict ↔ eligible check_088866b86a31_10 e ∧
      e.confirms check_088866b86a31_10.conduct = .yes ∧ e.refutes check_088866b86a31_10.conduct = .yes) :=
  outcomes check_088866b86a31_10 e
example : tests check_088866b86a31_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市博物馆发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190914495cb0448
原文节选
第三十九条（节选）　市、旗县区人民政府及其文物主管部门应当对博物馆事业发展作出突出贡献的单位或者个人，依法给予精神鼓励或者物质奖励。
应为事项正反记录核对
-/
def check_088866b86a31_39 : Rule :=
  ⟨"市、旗县区人民政府及其文物主管部门", .duty, "对博物馆事业发展作出突出贡献的单位或者个人，依法给予精神鼓励或者物质奖励"⟩
theorem rule_088866b86a31_39 (e : Evidence) :
    (review check_088866b86a31_39 e = present check_088866b86a31_39.mode ↔ eligible check_088866b86a31_39 e ∧
      e.confirms check_088866b86a31_39.conduct = .yes ∧ e.refutes check_088866b86a31_39.conduct = .no) ∧
    (review check_088866b86a31_39 e = absent check_088866b86a31_39.mode ↔ eligible check_088866b86a31_39 e ∧
      e.confirms check_088866b86a31_39.conduct = .no ∧ e.refutes check_088866b86a31_39.conduct = .yes) ∧
    (review check_088866b86a31_39 e = .conflict ↔ eligible check_088866b86a31_39 e ∧
      e.confirms check_088866b86a31_39.conduct = .yes ∧ e.refutes check_088866b86a31_39.conduct = .yes) :=
  outcomes check_088866b86a31_39 e
example : tests check_088866b86a31_39 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8d0951f2297
原文节选
第二十二条（节选）　因特殊情况不能避开，确需在古树名木保护范围内新建、扩建建筑物、构筑物或者铺设管线的，建设单位应当在施工前报告市、旗县区人民政府古树名木主管部门，制定保护方案并组织实施，并按照要求采取必要的工程措施，尽可能减轻对古树名木及其生长环境的损害。
应为事项正反记录核对
-/
def check_0f193815e908_22 : Rule :=
  ⟨"因特殊情况不能避开，确需在古树名木保护范围内新建、扩建建筑物、构筑物或者铺设管线的，建设单位", .duty, "在施工前报告市、旗县区人民政府古树名木主管部门，制定保护方案并组织实施，并按照要求采取必要的工程措施，尽可能减轻对古树名木及其生长环境的损害"⟩
theorem rule_0f193815e908_22 (e : Evidence) :
    (review check_0f193815e908_22 e = present check_0f193815e908_22.mode ↔ eligible check_0f193815e908_22 e ∧
      e.confirms check_0f193815e908_22.conduct = .yes ∧ e.refutes check_0f193815e908_22.conduct = .no) ∧
    (review check_0f193815e908_22 e = absent check_0f193815e908_22.mode ↔ eligible check_0f193815e908_22 e ∧
      e.confirms check_0f193815e908_22.conduct = .no ∧ e.refutes check_0f193815e908_22.conduct = .yes) ∧
    (review check_0f193815e908_22 e = .conflict ↔ eligible check_0f193815e908_22 e ∧
      e.confirms check_0f193815e908_22.conduct = .yes ∧ e.refutes check_0f193815e908_22.conduct = .yes) :=
  outcomes check_0f193815e908_22 e
example : tests check_0f193815e908_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第二十五条（节选）　附着地面建筑进行地下工程建设的，应当随地面建筑一并向城乡规划主管部门申请办理规划许可。
应为事项正反记录核对
-/
def check_24cb41f81f3e_25 : Rule :=
  ⟨"附着地面建筑进行地下工程建设的，", .duty, "随地面建筑一并向城乡规划主管部门申请办理规划许可"⟩
theorem rule_24cb41f81f3e_25 (e : Evidence) :
    (review check_24cb41f81f3e_25 e = present check_24cb41f81f3e_25.mode ↔ eligible check_24cb41f81f3e_25 e ∧
      e.confirms check_24cb41f81f3e_25.conduct = .yes ∧ e.refutes check_24cb41f81f3e_25.conduct = .no) ∧
    (review check_24cb41f81f3e_25 e = absent check_24cb41f81f3e_25.mode ↔ eligible check_24cb41f81f3e_25 e ∧
      e.confirms check_24cb41f81f3e_25.conduct = .no ∧ e.refutes check_24cb41f81f3e_25.conduct = .yes) ∧
    (review check_24cb41f81f3e_25 e = .conflict ↔ eligible check_24cb41f81f3e_25 e ∧
      e.confirms check_24cb41f81f3e_25.conduct = .yes ∧ e.refutes check_24cb41f81f3e_25.conduct = .yes) :=
  outcomes check_24cb41f81f3e_25 e
example : tests check_24cb41f81f3e_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f751dd2d103fc
原文节选
第四十三条（节选）　在规划区内单独建设建筑小品、城市雕塑等，建设单位应当持土地使用权证书、现状地形图、施工图以及有关部门的批准文件等材料，向城乡规划主管部门申请办理建设工程规划许可证。
应为事项正反记录核对
-/
def check_24cb41f81f3e_43 : Rule :=
  ⟨"在规划区内单独建设建筑小品、城市雕塑等，建设单位", .duty, "持土地使用权证书、现状地形图、施工图以及有关部门的批准文件等材料，向城乡规划主管部门申请办理建设工程规划许可证"⟩
theorem rule_24cb41f81f3e_43 (e : Evidence) :
    (review check_24cb41f81f3e_43 e = present check_24cb41f81f3e_43.mode ↔ eligible check_24cb41f81f3e_43 e ∧
      e.confirms check_24cb41f81f3e_43.conduct = .yes ∧ e.refutes check_24cb41f81f3e_43.conduct = .no) ∧
    (review check_24cb41f81f3e_43 e = absent check_24cb41f81f3e_43.mode ↔ eligible check_24cb41f81f3e_43 e ∧
      e.confirms check_24cb41f81f3e_43.conduct = .no ∧ e.refutes check_24cb41f81f3e_43.conduct = .yes) ∧
    (review check_24cb41f81f3e_43 e = .conflict ↔ eligible check_24cb41f81f3e_43 e ∧
      e.confirms check_24cb41f81f3e_43.conduct = .yes ∧ e.refutes check_24cb41f81f3e_43.conduct = .yes) :=
  outcomes check_24cb41f81f3e_43 e
example : tests check_24cb41f81f3e_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第十三条（节选）　城市新区开发、旧城区成片改造，市、区人民政府应当根据本市城市中小学、幼儿园布局规划，按照国家规定的设计规范和建设标准配套建设中小学、幼儿园。
应为事项正反记录核对
-/
def check_c2c3829f3f39_13 : Rule :=
  ⟨"城市新区开发、旧城区成片改造，市、区人民政府", .duty, "根据本市城市中小学、幼儿园布局规划，按照国家规定的设计规范和建设标准配套建设中小学、幼儿园"⟩
theorem rule_c2c3829f3f39_13 (e : Evidence) :
    (review check_c2c3829f3f39_13 e = present check_c2c3829f3f39_13.mode ↔ eligible check_c2c3829f3f39_13 e ∧
      e.confirms check_c2c3829f3f39_13.conduct = .yes ∧ e.refutes check_c2c3829f3f39_13.conduct = .no) ∧
    (review check_c2c3829f3f39_13 e = absent check_c2c3829f3f39_13.mode ↔ eligible check_c2c3829f3f39_13 e ∧
      e.confirms check_c2c3829f3f39_13.conduct = .no ∧ e.refutes check_c2c3829f3f39_13.conduct = .yes) ∧
    (review check_c2c3829f3f39_13 e = .conflict ↔ eligible check_c2c3829f3f39_13 e ∧
      e.confirms check_c2c3829f3f39_13.conduct = .yes ∧ e.refutes check_c2c3829f3f39_13.conduct = .yes) :=
  outcomes check_c2c3829f3f39_13 e
example : tests check_c2c3829f3f39_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市中小学幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db836458c5557
原文节选
第二十四条（节选）　市人民政府可以依据本条例制定有关规定。
可选事项正反记录核对
-/
def check_c2c3829f3f39_24 : Rule :=
  ⟨"市人民政府", .choice, "依据本条例制定有关规定"⟩
theorem rule_c2c3829f3f39_24 (e : Evidence) :
    (review check_c2c3829f3f39_24 e = present check_c2c3829f3f39_24.mode ↔ eligible check_c2c3829f3f39_24 e ∧
      e.confirms check_c2c3829f3f39_24.conduct = .yes ∧ e.refutes check_c2c3829f3f39_24.conduct = .no) ∧
    (review check_c2c3829f3f39_24 e = absent check_c2c3829f3f39_24.mode ↔ eligible check_c2c3829f3f39_24 e ∧
      e.confirms check_c2c3829f3f39_24.conduct = .no ∧ e.refutes check_c2c3829f3f39_24.conduct = .yes) ∧
    (review check_c2c3829f3f39_24 e = .conflict ↔ eligible check_c2c3829f3f39_24 e ∧
      e.confirms check_c2c3829f3f39_24.conduct = .yes ∧ e.refutes check_c2c3829f3f39_24.conduct = .yes) :=
  outcomes check_c2c3829f3f39_24 e
example : tests check_c2c3829f3f39_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市公共汽车客运管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128917e9a4826
原文节选
第二十九条（节选）　经营者应当对城市公共汽车场站定期进行维护、保养和更新，保持其整洁、完好，符合国家有关法律规定和行业技术标准。
应为事项正反记录核对
-/
def check_207b63113ee8_29 : Rule :=
  ⟨"经营者", .duty, "对城市公共汽车场站定期进行维护、保养和更新，保持其整洁、完好，符合国家有关法律规定和行业技术标准"⟩
theorem rule_207b63113ee8_29 (e : Evidence) :
    (review check_207b63113ee8_29 e = present check_207b63113ee8_29.mode ↔ eligible check_207b63113ee8_29 e ∧
      e.confirms check_207b63113ee8_29.conduct = .yes ∧ e.refutes check_207b63113ee8_29.conduct = .no) ∧
    (review check_207b63113ee8_29 e = absent check_207b63113ee8_29.mode ↔ eligible check_207b63113ee8_29 e ∧
      e.confirms check_207b63113ee8_29.conduct = .no ∧ e.refutes check_207b63113ee8_29.conduct = .yes) ∧
    (review check_207b63113ee8_29 e = .conflict ↔ eligible check_207b63113ee8_29 e ∧
      e.confirms check_207b63113ee8_29.conduct = .yes ∧ e.refutes check_207b63113ee8_29.conduct = .yes) :=
  outcomes check_207b63113ee8_29 e
example : tests check_207b63113ee8_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056be4e2f335a
原文节选
第十六条（节选）　房地产抵押，抵押当事人应当签定书面抵押合同，办理房地产抵押登记。
应为事项正反记录核对
-/
def check_fc7e751185bc_16 : Rule :=
  ⟨"房地产抵押，抵押当事人", .duty, "签定书面抵押合同，办理房地产抵押登记"⟩
theorem rule_fc7e751185bc_16 (e : Evidence) :
    (review check_fc7e751185bc_16 e = present check_fc7e751185bc_16.mode ↔ eligible check_fc7e751185bc_16 e ∧
      e.confirms check_fc7e751185bc_16.conduct = .yes ∧ e.refutes check_fc7e751185bc_16.conduct = .no) ∧
    (review check_fc7e751185bc_16 e = absent check_fc7e751185bc_16.mode ↔ eligible check_fc7e751185bc_16 e ∧
      e.confirms check_fc7e751185bc_16.conduct = .no ∧ e.refutes check_fc7e751185bc_16.conduct = .yes) ∧
    (review check_fc7e751185bc_16 e = .conflict ↔ eligible check_fc7e751185bc_16 e ∧
      e.confirms check_fc7e751185bc_16.conduct = .yes ∧ e.refutes check_fc7e751185bc_16.conduct = .yes) :=
  outcomes check_fc7e751185bc_16 e
example : tests check_fc7e751185bc_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第三条（节选）　城市绿化工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，以生态优先、绿色发展为导向，坚持政府主导、公众参与、科学规划、因地制宜、严格保护的原则。
应为事项正反记录核对
-/
def check_e4c762e9c138_3 : Rule :=
  ⟨"城市绿化工作", .duty, "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，以生态优先、绿色发展为导向，坚持政府主导、公众参与、科学规划、因地制宜、严格保护的原则"⟩
theorem rule_e4c762e9c138_3 (e : Evidence) :
    (review check_e4c762e9c138_3 e = present check_e4c762e9c138_3.mode ↔ eligible check_e4c762e9c138_3 e ∧
      e.confirms check_e4c762e9c138_3.conduct = .yes ∧ e.refutes check_e4c762e9c138_3.conduct = .no) ∧
    (review check_e4c762e9c138_3 e = absent check_e4c762e9c138_3.mode ↔ eligible check_e4c762e9c138_3 e ∧
      e.confirms check_e4c762e9c138_3.conduct = .no ∧ e.refutes check_e4c762e9c138_3.conduct = .yes) ∧
    (review check_e4c762e9c138_3 e = .conflict ↔ eligible check_e4c762e9c138_3 e ∧
      e.confirms check_e4c762e9c138_3.conduct = .yes ∧ e.refutes check_e4c762e9c138_3.conduct = .yes) :=
  outcomes check_e4c762e9c138_3 e
example : tests check_e4c762e9c138_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f74b350407ec4
原文节选
第二十二条（节选）　城市绿地保护管理责任人应当在植物死亡后的第一个绿化季节进行补植更新。
应为事项正反记录核对
-/
def check_e4c762e9c138_22 : Rule :=
  ⟨"城市绿地保护管理责任人", .duty, "在植物死亡后的第一个绿化季节进行补植更新"⟩
theorem rule_e4c762e9c138_22 (e : Evidence) :
    (review check_e4c762e9c138_22 e = present check_e4c762e9c138_22.mode ↔ eligible check_e4c762e9c138_22 e ∧
      e.confirms check_e4c762e9c138_22.conduct = .yes ∧ e.refutes check_e4c762e9c138_22.conduct = .no) ∧
    (review check_e4c762e9c138_22 e = absent check_e4c762e9c138_22.mode ↔ eligible check_e4c762e9c138_22 e ∧
      e.confirms check_e4c762e9c138_22.conduct = .no ∧ e.refutes check_e4c762e9c138_22.conduct = .yes) ∧
    (review check_e4c762e9c138_22 e = .conflict ↔ eligible check_e4c762e9c138_22 e ∧
      e.confirms check_e4c762e9c138_22.conduct = .yes ∧ e.refutes check_e4c762e9c138_22.conduct = .yes) :=
  outcomes check_e4c762e9c138_22 e
example : tests check_e4c762e9c138_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第十一条（节选）　市人民政府园林建设主管部门和土默特左旗、玉泉区、赛罕区人民政府大黑河郊野公园管理部门，应当按照大黑河郊野公园总体规划和专项规划要求，根据原地形地貌，科学合理实施文旅和休闲景观建设项目的选址、布局、高度、体量等。
应为事项正反记录核对
-/
def check_e2fa5d33bf04_11 : Rule :=
  ⟨"市人民政府园林建设主管部门和土默特左旗、玉泉区、赛罕区人民政府大黑河郊野公园管理部门，", .duty, "按照大黑河郊野公园总体规划和专项规划要求，根据原地形地貌，科学合理实施文旅和休闲景观建设项目的选址、布局、高度、体量等"⟩
theorem rule_e2fa5d33bf04_11 (e : Evidence) :
    (review check_e2fa5d33bf04_11 e = present check_e2fa5d33bf04_11.mode ↔ eligible check_e2fa5d33bf04_11 e ∧
      e.confirms check_e2fa5d33bf04_11.conduct = .yes ∧ e.refutes check_e2fa5d33bf04_11.conduct = .no) ∧
    (review check_e2fa5d33bf04_11 e = absent check_e2fa5d33bf04_11.mode ↔ eligible check_e2fa5d33bf04_11 e ∧
      e.confirms check_e2fa5d33bf04_11.conduct = .no ∧ e.refutes check_e2fa5d33bf04_11.conduct = .yes) ∧
    (review check_e2fa5d33bf04_11 e = .conflict ↔ eligible check_e2fa5d33bf04_11 e ∧
      e.confirms check_e2fa5d33bf04_11.conduct = .yes ∧ e.refutes check_e2fa5d33bf04_11.conduct = .yes) :=
  outcomes check_e2fa5d33bf04_11 e
example : tests check_e2fa5d33bf04_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市大黑河郊野公园生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056bd8d6d404b
原文节选
第十八条（节选）　市人民政府园林建设主管部门和土默特左旗、玉泉区、赛罕区人民政府大黑河郊野公园管理部门，应当通过打造特色人文休闲景观，发展生态观光游、休闲度假游、乡村特色游等，建设生态秀美、特色鲜明、人文内涵丰富的生态郊野空间，满足市民亲近自然、休闲游憩、运动健身、科普学习需求。
应为事项正反记录核对
-/
def check_e2fa5d33bf04_18 : Rule :=
  ⟨"市人民政府园林建设主管部门和土默特左旗、玉泉区、赛罕区人民政府大黑河郊野公园管理部门，", .duty, "通过打造特色人文休闲景观，发展生态观光游、休闲度假游、乡村特色游等，建设生态秀美、特色鲜明、人文内涵丰富的生态郊野空间，满足市民亲近自然、休闲游憩、运动健身、科普学习需求"⟩
theorem rule_e2fa5d33bf04_18 (e : Evidence) :
    (review check_e2fa5d33bf04_18 e = present check_e2fa5d33bf04_18.mode ↔ eligible check_e2fa5d33bf04_18 e ∧
      e.confirms check_e2fa5d33bf04_18.conduct = .yes ∧ e.refutes check_e2fa5d33bf04_18.conduct = .no) ∧
    (review check_e2fa5d33bf04_18 e = absent check_e2fa5d33bf04_18.mode ↔ eligible check_e2fa5d33bf04_18 e ∧
      e.confirms check_e2fa5d33bf04_18.conduct = .no ∧ e.refutes check_e2fa5d33bf04_18.conduct = .yes) ∧
    (review check_e2fa5d33bf04_18 e = .conflict ↔ eligible check_e2fa5d33bf04_18 e ∧
      e.confirms check_e2fa5d33bf04_18.conduct = .yes ∧ e.refutes check_e2fa5d33bf04_18.conduct = .yes) :=
  outcomes check_e2fa5d33bf04_18 e
example : tests check_e2fa5d33bf04_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第十二条（节选）　职工二百人以上的企业、事业单位、社会组织的工会，可以设专职工会主席。
可选事项正反记录核对
-/
def check_267bdf562330_12 : Rule :=
  ⟨"职工二百人以上的企业、事业单位、社会组织的工会，", .choice, "设专职工会主席"⟩
theorem rule_267bdf562330_12 (e : Evidence) :
    (review check_267bdf562330_12 e = present check_267bdf562330_12.mode ↔ eligible check_267bdf562330_12 e ∧
      e.confirms check_267bdf562330_12.conduct = .yes ∧ e.refutes check_267bdf562330_12.conduct = .no) ∧
    (review check_267bdf562330_12 e = absent check_267bdf562330_12.mode ↔ eligible check_267bdf562330_12 e ∧
      e.confirms check_267bdf562330_12.conduct = .no ∧ e.refutes check_267bdf562330_12.conduct = .yes) ∧
    (review check_267bdf562330_12 e = .conflict ↔ eligible check_267bdf562330_12 e ∧
      e.confirms check_267bdf562330_12.conduct = .yes ∧ e.refutes check_267bdf562330_12.conduct = .yes) :=
  outcomes check_267bdf562330_12 e
example : tests check_267bdf562330_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第十五条（节选）　市、旗县区人民政府劳动行政部门应当会同同级工会和企业方面代表，建立劳动关系三方协商机制，共同研究解决劳动关系方面的重大问题。
应为事项正反记录核对
-/
def check_267bdf562330_15 : Rule :=
  ⟨"市、旗县区人民政府劳动行政部门", .duty, "会同同级工会和企业方面代表，建立劳动关系三方协商机制，共同研究解决劳动关系方面的重大问题"⟩
theorem rule_267bdf562330_15 (e : Evidence) :
    (review check_267bdf562330_15 e = present check_267bdf562330_15.mode ↔ eligible check_267bdf562330_15 e ∧
      e.confirms check_267bdf562330_15.conduct = .yes ∧ e.refutes check_267bdf562330_15.conduct = .no) ∧
    (review check_267bdf562330_15 e = absent check_267bdf562330_15.mode ↔ eligible check_267bdf562330_15 e ∧
      e.confirms check_267bdf562330_15.conduct = .no ∧ e.refutes check_267bdf562330_15.conduct = .yes) ∧
    (review check_267bdf562330_15 e = .conflict ↔ eligible check_267bdf562330_15 e ∧
      e.confirms check_267bdf562330_15.conduct = .yes ∧ e.refutes check_267bdf562330_15.conduct = .yes) :=
  outcomes check_267bdf562330_15 e
example : tests check_267bdf562330_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第九条（节选）　市、旗县区人民政府及其有关部门应当结合区位、资源和政策等优势，超前布局战略性新兴产业和未来产业，培育新职业新岗位，增强就业新动能。
应为事项正反记录核对
-/
def check_b867e2a67988_9 : Rule :=
  ⟨"市、旗县区人民政府及其有关部门", .duty, "结合区位、资源和政策等优势，超前布局战略性新兴产业和未来产业，培育新职业新岗位，增强就业新动能"⟩
theorem rule_b867e2a67988_9 (e : Evidence) :
    (review check_b867e2a67988_9 e = present check_b867e2a67988_9.mode ↔ eligible check_b867e2a67988_9 e ∧
      e.confirms check_b867e2a67988_9.conduct = .yes ∧ e.refutes check_b867e2a67988_9.conduct = .no) ∧
    (review check_b867e2a67988_9 e = absent check_b867e2a67988_9.mode ↔ eligible check_b867e2a67988_9 e ∧
      e.confirms check_b867e2a67988_9.conduct = .no ∧ e.refutes check_b867e2a67988_9.conduct = .yes) ∧
    (review check_b867e2a67988_9 e = .conflict ↔ eligible check_b867e2a67988_9 e ∧
      e.confirms check_b867e2a67988_9.conduct = .yes ∧ e.refutes check_b867e2a67988_9.conduct = .yes) :=
  outcomes check_b867e2a67988_9 e
example : tests check_b867e2a67988_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b48c9a7fb0ee5
原文节选
第十二条（节选）　市、旗县区人民政府应当根据就业状况和就业工作目标，在同级财政预算中足额安排就业补助资金，合理安排创业扶持资金，按照规定使用失业保险基金和人才专项经费等用于促进就业创业。
应为事项正反记录核对
-/
def check_b867e2a67988_12 : Rule :=
  ⟨"市、旗县区人民政府", .duty, "根据就业状况和就业工作目标，在同级财政预算中足额安排就业补助资金，合理安排创业扶持资金，按照规定使用失业保险基金和人才专项经费等用于促进就业创业"⟩
theorem rule_b867e2a67988_12 (e : Evidence) :
    (review check_b867e2a67988_12 e = present check_b867e2a67988_12.mode ↔ eligible check_b867e2a67988_12 e ∧
      e.confirms check_b867e2a67988_12.conduct = .yes ∧ e.refutes check_b867e2a67988_12.conduct = .no) ∧
    (review check_b867e2a67988_12 e = absent check_b867e2a67988_12.mode ↔ eligible check_b867e2a67988_12 e ∧
      e.confirms check_b867e2a67988_12.conduct = .no ∧ e.refutes check_b867e2a67988_12.conduct = .yes) ∧
    (review check_b867e2a67988_12 e = .conflict ↔ eligible check_b867e2a67988_12 e ∧
      e.confirms check_b867e2a67988_12.conduct = .yes ∧ e.refutes check_b867e2a67988_12.conduct = .yes) :=
  outcomes check_b867e2a67988_12 e
example : tests check_b867e2a67988_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市接诉即办工作条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186009e09b32ec0
原文节选
第二十四条（节选）　诉求事项办结后，市接诉即办工作管理部门应当通过电话、短信、网络等方式对诉求人进行回访，核实办理情况，听取诉求人对办理过程和结果的评价。
应为事项正反记录核对
-/
def check_31938b23826a_24 : Rule :=
  ⟨"诉求事项办结后，市接诉即办工作管理部门", .duty, "通过电话、短信、网络等方式对诉求人进行回访，核实办理情况，听取诉求人对办理过程和结果的评价"⟩
theorem rule_31938b23826a_24 (e : Evidence) :
    (review check_31938b23826a_24 e = present check_31938b23826a_24.mode ↔ eligible check_31938b23826a_24 e ∧
      e.confirms check_31938b23826a_24.conduct = .yes ∧ e.refutes check_31938b23826a_24.conduct = .no) ∧
    (review check_31938b23826a_24 e = absent check_31938b23826a_24.mode ↔ eligible check_31938b23826a_24 e ∧
      e.confirms check_31938b23826a_24.conduct = .no ∧ e.refutes check_31938b23826a_24.conduct = .yes) ∧
    (review check_31938b23826a_24 e = .conflict ↔ eligible check_31938b23826a_24 e ∧
      e.confirms check_31938b23826a_24.conduct = .yes ∧ e.refutes check_31938b23826a_24.conduct = .yes) :=
  outcomes check_31938b23826a_24 e
example : tests check_31938b23826a_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b7105eb6f07cb
原文节选
第二十五条（节选）　市、旗县区人民政府以及有关部门应当对文明行为促进作出贡献的先进个人予以表彰、奖励。
应为事项正反记录核对
-/
def check_693b3424b1c4_25 : Rule :=
  ⟨"市、旗县区人民政府以及有关部门", .duty, "对文明行为促进作出贡献的先进个人予以表彰、奖励"⟩
theorem rule_693b3424b1c4_25 (e : Evidence) :
    (review check_693b3424b1c4_25 e = present check_693b3424b1c4_25.mode ↔ eligible check_693b3424b1c4_25 e ∧
      e.confirms check_693b3424b1c4_25.conduct = .yes ∧ e.refutes check_693b3424b1c4_25.conduct = .no) ∧
    (review check_693b3424b1c4_25 e = absent check_693b3424b1c4_25.mode ↔ eligible check_693b3424b1c4_25 e ∧
      e.confirms check_693b3424b1c4_25.conduct = .no ∧ e.refutes check_693b3424b1c4_25.conduct = .yes) ∧
    (review check_693b3424b1c4_25 e = .conflict ↔ eligible check_693b3424b1c4_25 e ∧
      e.confirms check_693b3424b1c4_25.conduct = .yes ∧ e.refutes check_693b3424b1c4_25.conduct = .yes) :=
  outcomes check_693b3424b1c4_25 e
example : tests check_693b3424b1c4_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197bebe70a21ca6
原文节选
第二十六条（节选）　各级人民政府应当为城乡低收入困难群体、重点优抚对象等免费提供遗体接运、遗体存放、遗体火化和骨灰寄存等基本殡葬服务。
应为事项正反记录核对
-/
def check_8804e5c6d0ff_26 : Rule :=
  ⟨"各级人民政府", .duty, "为城乡低收入困难群体、重点优抚对象等免费提供遗体接运、遗体存放、遗体火化和骨灰寄存等基本殡葬服务"⟩
theorem rule_8804e5c6d0ff_26 (e : Evidence) :
    (review check_8804e5c6d0ff_26 e = present check_8804e5c6d0ff_26.mode ↔ eligible check_8804e5c6d0ff_26 e ∧
      e.confirms check_8804e5c6d0ff_26.conduct = .yes ∧ e.refutes check_8804e5c6d0ff_26.conduct = .no) ∧
    (review check_8804e5c6d0ff_26 e = absent check_8804e5c6d0ff_26.mode ↔ eligible check_8804e5c6d0ff_26 e ∧
      e.confirms check_8804e5c6d0ff_26.conduct = .no ∧ e.refutes check_8804e5c6d0ff_26.conduct = .yes) ∧
    (review check_8804e5c6d0ff_26 e = .conflict ↔ eligible check_8804e5c6d0ff_26 e ∧
      e.confirms check_8804e5c6d0ff_26.conduct = .yes ∧ e.refutes check_8804e5c6d0ff_26.conduct = .yes) :=
  outcomes check_8804e5c6d0ff_26 e
example : tests check_8804e5c6d0ff_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市气象条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb71c9442d0
原文节选
第三条（节选）　本市气象工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线。
应为事项正反记录核对
-/
def check_0b71e1d3bd4a_3 : Rule :=
  ⟨"本市气象工作", .duty, "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线"⟩
theorem rule_0b71e1d3bd4a_3 (e : Evidence) :
    (review check_0b71e1d3bd4a_3 e = present check_0b71e1d3bd4a_3.mode ↔ eligible check_0b71e1d3bd4a_3 e ∧
      e.confirms check_0b71e1d3bd4a_3.conduct = .yes ∧ e.refutes check_0b71e1d3bd4a_3.conduct = .no) ∧
    (review check_0b71e1d3bd4a_3 e = absent check_0b71e1d3bd4a_3.mode ↔ eligible check_0b71e1d3bd4a_3 e ∧
      e.confirms check_0b71e1d3bd4a_3.conduct = .no ∧ e.refutes check_0b71e1d3bd4a_3.conduct = .yes) ∧
    (review check_0b71e1d3bd4a_3 e = .conflict ↔ eligible check_0b71e1d3bd4a_3 e ∧
      e.confirms check_0b71e1d3bd4a_3.conduct = .yes ∧ e.refutes check_0b71e1d3bd4a_3.conduct = .yes) :=
  outcomes check_0b71e1d3bd4a_3 e
example : tests check_0b71e1d3bd4a_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f52643f151889
原文节选
第二十二条（节选）　市、旗县区人民政府应当安排治理水土流失专项经费，用于治理因自然因素造成的水土流失及投资建设公共水土保持设施。
应为事项正反记录核对
-/
def check_15edd20c3e19_22 : Rule :=
  ⟨"市、旗县区人民政府", .duty, "安排治理水土流失专项经费，用于治理因自然因素造成的水土流失及投资建设公共水土保持设施"⟩
theorem rule_15edd20c3e19_22 (e : Evidence) :
    (review check_15edd20c3e19_22 e = present check_15edd20c3e19_22.mode ↔ eligible check_15edd20c3e19_22 e ∧
      e.confirms check_15edd20c3e19_22.conduct = .yes ∧ e.refutes check_15edd20c3e19_22.conduct = .no) ∧
    (review check_15edd20c3e19_22 e = absent check_15edd20c3e19_22.mode ↔ eligible check_15edd20c3e19_22 e ∧
      e.confirms check_15edd20c3e19_22.conduct = .no ∧ e.refutes check_15edd20c3e19_22.conduct = .yes) ∧
    (review check_15edd20c3e19_22 e = .conflict ↔ eligible check_15edd20c3e19_22 e ∧
      e.confirms check_15edd20c3e19_22.conduct = .yes ∧ e.refutes check_15edd20c3e19_22.conduct = .yes) :=
  outcomes check_15edd20c3e19_22 e
example : tests check_15edd20c3e19_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a70d135447dbd
原文节选
第四十四条（节选）　建设项目取水未论证非常规水利用的，不得批准其新增取水许可。
禁止事项正反记录核对
-/
def check_254c8a2a0995_44 : Rule :=
  ⟨"建设项目取水未论证非常规水利用的，", .ban, "批准其新增取水许可"⟩
theorem rule_254c8a2a0995_44 (e : Evidence) :
    (review check_254c8a2a0995_44 e = present check_254c8a2a0995_44.mode ↔ eligible check_254c8a2a0995_44 e ∧
      e.confirms check_254c8a2a0995_44.conduct = .yes ∧ e.refutes check_254c8a2a0995_44.conduct = .no) ∧
    (review check_254c8a2a0995_44 e = absent check_254c8a2a0995_44.mode ↔ eligible check_254c8a2a0995_44 e ∧
      e.confirms check_254c8a2a0995_44.conduct = .no ∧ e.refutes check_254c8a2a0995_44.conduct = .yes) ∧
    (review check_254c8a2a0995_44 e = .conflict ↔ eligible check_254c8a2a0995_44 e ∧
      e.confirms check_254c8a2a0995_44.conduct = .yes ∧ e.refutes check_254c8a2a0995_44.conduct = .yes) :=
  outcomes check_254c8a2a0995_44 e
example : tests check_254c8a2a0995_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第三条（节选）　海绵城市建设管理应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循生态为本、自然循环，规划引领、统筹推进，政府引导、社会参与的原则。
应为事项正反记录核对
-/
def check_ca3361116b48_3 : Rule :=
  ⟨"海绵城市建设管理", .duty, "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，遵循生态为本、自然循环，规划引领、统筹推进，政府引导、社会参与的原则"⟩
theorem rule_ca3361116b48_3 (e : Evidence) :
    (review check_ca3361116b48_3 e = present check_ca3361116b48_3.mode ↔ eligible check_ca3361116b48_3 e ∧
      e.confirms check_ca3361116b48_3.conduct = .yes ∧ e.refutes check_ca3361116b48_3.conduct = .no) ∧
    (review check_ca3361116b48_3 e = absent check_ca3361116b48_3.mode ↔ eligible check_ca3361116b48_3 e ∧
      e.confirms check_ca3361116b48_3.conduct = .no ∧ e.refutes check_ca3361116b48_3.conduct = .yes) ∧
    (review check_ca3361116b48_3 e = .conflict ↔ eligible check_ca3361116b48_3 e ∧
      e.confirms check_ca3361116b48_3.conduct = .yes ∧ e.refutes check_ca3361116b48_3.conduct = .yes) :=
  outcomes check_ca3361116b48_3 e
example : tests check_ca3361116b48_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019192be11770f17
原文节选
第十七条（节选）　城市新建区域海绵城市建设应当以目标为导向，落实海绵城市建设指标要求和内容，合理控制开发强度，保持开发前后水文特征基本不变。
应为事项正反记录核对
-/
def check_ca3361116b48_17 : Rule :=
  ⟨"城市新建区域海绵城市建设", .duty, "以目标为导向，落实海绵城市建设指标要求和内容，合理控制开发强度，保持开发前后水文特征基本不变"⟩
theorem rule_ca3361116b48_17 (e : Evidence) :
    (review check_ca3361116b48_17 e = present check_ca3361116b48_17.mode ↔ eligible check_ca3361116b48_17 e ∧
      e.confirms check_ca3361116b48_17.conduct = .yes ∧ e.refutes check_ca3361116b48_17.conduct = .no) ∧
    (review check_ca3361116b48_17 e = absent check_ca3361116b48_17.mode ↔ eligible check_ca3361116b48_17 e ∧
      e.confirms check_ca3361116b48_17.conduct = .no ∧ e.refutes check_ca3361116b48_17.conduct = .yes) ∧
    (review check_ca3361116b48_17 e = .conflict ↔ eligible check_ca3361116b48_17 e ∧
      e.confirms check_ca3361116b48_17.conduct = .yes ∧ e.refutes check_ca3361116b48_17.conduct = .yes) :=
  outcomes check_ca3361116b48_17 e
example : tests check_ca3361116b48_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第十一条（节选）　新建、改建、扩建燃气工程项目应当符合国家设计规范标准和燃气发展专项规划，依法履行燃气建设工程审批程序。
应为事项正反记录核对
-/
def check_88d370355f8e_11 : Rule :=
  ⟨"新建、改建、扩建燃气工程项目", .duty, "符合国家设计规范标准和燃气发展专项规划，依法履行燃气建设工程审批程序"⟩
theorem rule_88d370355f8e_11 (e : Evidence) :
    (review check_88d370355f8e_11 e = present check_88d370355f8e_11.mode ↔ eligible check_88d370355f8e_11 e ∧
      e.confirms check_88d370355f8e_11.conduct = .yes ∧ e.refutes check_88d370355f8e_11.conduct = .no) ∧
    (review check_88d370355f8e_11 e = absent check_88d370355f8e_11.mode ↔ eligible check_88d370355f8e_11 e ∧
      e.confirms check_88d370355f8e_11.conduct = .no ∧ e.refutes check_88d370355f8e_11.conduct = .yes) ∧
    (review check_88d370355f8e_11 e = .conflict ↔ eligible check_88d370355f8e_11 e ∧
      e.confirms check_88d370355f8e_11.conduct = .yes ∧ e.refutes check_88d370355f8e_11.conduct = .yes) :=
  outcomes check_88d370355f8e_11 e
example : tests check_88d370355f8e_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018caf2c75ad2a35
原文节选
第三十八条（节选）　燃气经营者应当按照规划对既有建筑居民燃气用户实施改造，更换智能燃气计量表，安装安全自闭阀，费用列入经营成本支出。
应为事项正反记录核对
-/
def check_88d370355f8e_38 : Rule :=
  ⟨"燃气经营者", .duty, "按照规划对既有建筑居民燃气用户实施改造，更换智能燃气计量表，安装安全自闭阀，费用列入经营成本支出"⟩
theorem rule_88d370355f8e_38 (e : Evidence) :
    (review check_88d370355f8e_38 e = present check_88d370355f8e_38.mode ↔ eligible check_88d370355f8e_38 e ∧
      e.confirms check_88d370355f8e_38.conduct = .yes ∧ e.refutes check_88d370355f8e_38.conduct = .no) ∧
    (review check_88d370355f8e_38 e = absent check_88d370355f8e_38.mode ↔ eligible check_88d370355f8e_38 e ∧
      e.confirms check_88d370355f8e_38.conduct = .no ∧ e.refutes check_88d370355f8e_38.conduct = .yes) ∧
    (review check_88d370355f8e_38 e = .conflict ↔ eligible check_88d370355f8e_38 e ∧
      e.confirms check_88d370355f8e_38.conduct = .yes ∧ e.refutes check_88d370355f8e_38.conduct = .yes) :=
  outcomes check_88d370355f8e_38 e
example : tests check_88d370355f8e_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282003126189
原文节选
第三十五条（节选）　公职人员、教师、医护人员应当带头戒烟。
应为事项正反记录核对
-/
def check_0efe65f382f1_35 : Rule :=
  ⟨"公职人员、教师、医护人员", .duty, "带头戒烟"⟩
theorem rule_0efe65f382f1_35 (e : Evidence) :
    (review check_0efe65f382f1_35 e = present check_0efe65f382f1_35.mode ↔ eligible check_0efe65f382f1_35 e ∧
      e.confirms check_0efe65f382f1_35.conduct = .yes ∧ e.refutes check_0efe65f382f1_35.conduct = .no) ∧
    (review check_0efe65f382f1_35 e = absent check_0efe65f382f1_35.mode ↔ eligible check_0efe65f382f1_35 e ∧
      e.confirms check_0efe65f382f1_35.conduct = .no ∧ e.refutes check_0efe65f382f1_35.conduct = .yes) ∧
    (review check_0efe65f382f1_35 e = .conflict ↔ eligible check_0efe65f382f1_35 e ∧
      e.confirms check_0efe65f382f1_35.conduct = .yes ∧ e.refutes check_0efe65f382f1_35.conduct = .yes) :=
  outcomes check_0efe65f382f1_35 e
example : tests check_0efe65f382f1_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第三条（节选）　文化轴带的保护工作应当坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持政府主导、统筹规划，社会参与、共建共享，合理利用、强化保护的原则。
应为事项正反记录核对
-/
def check_81a747b44da5_3 : Rule :=
  ⟨"文化轴带的保护工作", .duty, "坚持中国共产党的领导，以铸牢中华民族共同体意识为工作主线，坚持政府主导、统筹规划，社会参与、共建共享，合理利用、强化保护的原则"⟩
theorem rule_81a747b44da5_3 (e : Evidence) :
    (review check_81a747b44da5_3 e = present check_81a747b44da5_3.mode ↔ eligible check_81a747b44da5_3 e ∧
      e.confirms check_81a747b44da5_3.conduct = .yes ∧ e.refutes check_81a747b44da5_3.conduct = .no) ∧
    (review check_81a747b44da5_3 e = absent check_81a747b44da5_3.mode ↔ eligible check_81a747b44da5_3 e ∧
      e.confirms check_81a747b44da5_3.conduct = .no ∧ e.refutes check_81a747b44da5_3.conduct = .yes) ∧
    (review check_81a747b44da5_3 e = .conflict ↔ eligible check_81a747b44da5_3 e ∧
      e.confirms check_81a747b44da5_3.conduct = .yes ∧ e.refutes check_81a747b44da5_3.conduct = .yes) :=
  outcomes check_81a747b44da5_3 e
example : tests check_81a747b44da5_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市草原丝绸之路公园文化轴带保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929d662a5a518a
原文节选
第十五条（节选）　市人民政府和新城区、赛罕区人民政府及其文化旅游主管部门应当会同史料研究机构，征集、调查反映弘扬中华优秀传统文化、革命文化、社会主义先进文化的口述资料、文艺作品、历史故事、民俗活动等。
应为事项正反记录核对
-/
def check_81a747b44da5_15 : Rule :=
  ⟨"市人民政府和新城区、赛罕区人民政府及其文化旅游主管部门", .duty, "会同史料研究机构，征集、调查反映弘扬中华优秀传统文化、革命文化、社会主义先进文化的口述资料、文艺作品、历史故事、民俗活动等"⟩
theorem rule_81a747b44da5_15 (e : Evidence) :
    (review check_81a747b44da5_15 e = present check_81a747b44da5_15.mode ↔ eligible check_81a747b44da5_15 e ∧
      e.confirms check_81a747b44da5_15.conduct = .yes ∧ e.refutes check_81a747b44da5_15.conduct = .no) ∧
    (review check_81a747b44da5_15 e = absent check_81a747b44da5_15.mode ↔ eligible check_81a747b44da5_15 e ∧
      e.confirms check_81a747b44da5_15.conduct = .no ∧ e.refutes check_81a747b44da5_15.conduct = .yes) ∧
    (review check_81a747b44da5_15 e = .conflict ↔ eligible check_81a747b44da5_15 e ∧
      e.confirms check_81a747b44da5_15.conduct = .yes ∧ e.refutes check_81a747b44da5_15.conduct = .yes) :=
  outcomes check_81a747b44da5_15 e
example : tests check_81a747b44da5_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第六条（节选）　街道办事处应当以铸牢中华民族共同体意识为主线，全面深入持久开展民族团结进步工作，加强各民族交往交流交融，促进各族群众守望相助，维护首府民族团结和社会稳定。
应为事项正反记录核对
-/
def check_f0d140b1bfe4_6 : Rule :=
  ⟨"街道办事处", .duty, "以铸牢中华民族共同体意识为主线，全面深入持久开展民族团结进步工作，加强各民族交往交流交融，促进各族群众守望相助，维护首府民族团结和社会稳定"⟩
theorem rule_f0d140b1bfe4_6 (e : Evidence) :
    (review check_f0d140b1bfe4_6 e = present check_f0d140b1bfe4_6.mode ↔ eligible check_f0d140b1bfe4_6 e ∧
      e.confirms check_f0d140b1bfe4_6.conduct = .yes ∧ e.refutes check_f0d140b1bfe4_6.conduct = .no) ∧
    (review check_f0d140b1bfe4_6 e = absent check_f0d140b1bfe4_6.mode ↔ eligible check_f0d140b1bfe4_6 e ∧
      e.confirms check_f0d140b1bfe4_6.conduct = .no ∧ e.refutes check_f0d140b1bfe4_6.conduct = .yes) ∧
    (review check_f0d140b1bfe4_6 e = .conflict ↔ eligible check_f0d140b1bfe4_6 e ∧
      e.confirms check_f0d140b1bfe4_6.conduct = .yes ∧ e.refutes check_f0d140b1bfe4_6.conduct = .yes) :=
  outcomes check_f0d140b1bfe4_6 e
example : tests check_f0d140b1bfe4_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018923ab464a274b
原文节选
第三十五条（节选）　街道办事处应当培育生活服务类、公益慈善类、文体活动类等社区社会组织，通过购买服务、公益创投、补贴奖励、资源支持、专项扶持、项目承接、人员培训、活动场地费用减免等方式组织开展社区服务，加强居民互动，培育社区文化，促进社区和谐。
应为事项正反记录核对
-/
def check_f0d140b1bfe4_35 : Rule :=
  ⟨"街道办事处", .duty, "培育生活服务类、公益慈善类、文体活动类等社区社会组织，通过购买服务、公益创投、补贴奖励、资源支持、专项扶持、项目承接、人员培训、活动场地费用减免等方式组织开展社区服务，加强居民互动，培育社区文化，促进社区和谐"⟩
theorem rule_f0d140b1bfe4_35 (e : Evidence) :
    (review check_f0d140b1bfe4_35 e = present check_f0d140b1bfe4_35.mode ↔ eligible check_f0d140b1bfe4_35 e ∧
      e.confirms check_f0d140b1bfe4_35.conduct = .yes ∧ e.refutes check_f0d140b1bfe4_35.conduct = .no) ∧
    (review check_f0d140b1bfe4_35 e = absent check_f0d140b1bfe4_35.mode ↔ eligible check_f0d140b1bfe4_35 e ∧
      e.confirms check_f0d140b1bfe4_35.conduct = .no ∧ e.refutes check_f0d140b1bfe4_35.conduct = .yes) ∧
    (review check_f0d140b1bfe4_35 e = .conflict ↔ eligible check_f0d140b1bfe4_35 e ∧
      e.confirms check_f0d140b1bfe4_35.conduct = .yes ∧ e.refutes check_f0d140b1bfe4_35.conduct = .yes) :=
  outcomes check_f0d140b1bfe4_35 e
example : tests check_f0d140b1bfe4_35 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018543d6ec5e4fa6
原文节选
第十六条（节选）　地处偏远、没有利用单位的长城点段，长城所在地旗县区人民政府应当聘请长城保护员对辖区内的长城进行分段巡查、看护。
应为事项正反记录核对
-/
def check_c3a324e72b22_16 : Rule :=
  ⟨"地处偏远、没有利用单位的长城点段，长城所在地旗县区人民政府", .duty, "聘请长城保护员对辖区内的长城进行分段巡查、看护"⟩
theorem rule_c3a324e72b22_16 (e : Evidence) :
    (review check_c3a324e72b22_16 e = present check_c3a324e72b22_16.mode ↔ eligible check_c3a324e72b22_16 e ∧
      e.confirms check_c3a324e72b22_16.conduct = .yes ∧ e.refutes check_c3a324e72b22_16.conduct = .no) ∧
    (review check_c3a324e72b22_16 e = absent check_c3a324e72b22_16.mode ↔ eligible check_c3a324e72b22_16 e ∧
      e.confirms check_c3a324e72b22_16.conduct = .no ∧ e.refutes check_c3a324e72b22_16.conduct = .yes) ∧
    (review check_c3a324e72b22_16 e = .conflict ↔ eligible check_c3a324e72b22_16 e ∧
      e.confirms check_c3a324e72b22_16.conduct = .yes ∧ e.refutes check_c3a324e72b22_16.conduct = .yes) :=
  outcomes check_c3a324e72b22_16 e
example : tests check_c3a324e72b22_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《呼和浩特经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197be4a14796ab1
原文节选
第十七条（节选）　开发区内土地开发和基础设施建设应当根据发展规划和土地用途，按照统一规划、成片开发、滚动发展的原则，有计划地组织实施。
应为事项正反记录核对
-/
def check_0cf026b22bab_17 : Rule :=
  ⟨"开发区内土地开发和基础设施建设", .duty, "根据发展规划和土地用途，按照统一规划、成片开发、滚动发展的原则，有计划地组织实施"⟩
theorem rule_0cf026b22bab_17 (e : Evidence) :
    (review check_0cf026b22bab_17 e = present check_0cf026b22bab_17.mode ↔ eligible check_0cf026b22bab_17 e ∧
      e.confirms check_0cf026b22bab_17.conduct = .yes ∧ e.refutes check_0cf026b22bab_17.conduct = .no) ∧
    (review check_0cf026b22bab_17 e = absent check_0cf026b22bab_17.mode ↔ eligible check_0cf026b22bab_17 e ∧
      e.confirms check_0cf026b22bab_17.conduct = .no ∧ e.refutes check_0cf026b22bab_17.conduct = .yes) ∧
    (review check_0cf026b22bab_17 e = .conflict ↔ eligible check_0cf026b22bab_17 e ∧
      e.confirms check_0cf026b22bab_17.conduct = .yes ∧ e.refutes check_0cf026b22bab_17.conduct = .yes) :=
  outcomes check_0cf026b22bab_17 e
example : tests check_0cf026b22bab_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
