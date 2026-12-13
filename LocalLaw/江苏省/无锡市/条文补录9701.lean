import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第十条（节选）　全面落实国家市场准入负面清单制度，保障各类市场主体可以依法平等进入负面清单以外的领域。
可选事项正反记录核对
-/
def check_fdb5285a6d90_10 : Rule :=
  ⟨"全面落实国家市场准入负面清单制度，保障各类市场主体", .choice, "依法平等进入负面清单以外的领域"⟩
theorem rule_fdb5285a6d90_10 (e : Evidence) :
    (review check_fdb5285a6d90_10 e = present check_fdb5285a6d90_10.mode ↔ eligible check_fdb5285a6d90_10 e ∧
      e.confirms check_fdb5285a6d90_10.conduct = .yes ∧ e.refutes check_fdb5285a6d90_10.conduct = .no) ∧
    (review check_fdb5285a6d90_10 e = absent check_fdb5285a6d90_10.mode ↔ eligible check_fdb5285a6d90_10 e ∧
      e.confirms check_fdb5285a6d90_10.conduct = .no ∧ e.refutes check_fdb5285a6d90_10.conduct = .yes) ∧
    (review check_fdb5285a6d90_10 e = .conflict ↔ eligible check_fdb5285a6d90_10 e ∧
      e.confirms check_fdb5285a6d90_10.conduct = .yes ∧ e.refutes check_fdb5285a6d90_10.conduct = .yes) :=
  outcomes check_fdb5285a6d90_10 e
example : tests check_fdb5285a6d90_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市促进行业协会发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284332e502ab
原文节选
第八条（节选）　行业协会设立办事机构，其工作人员应当实现职业化。
应为事项正反记录核对
-/
def check_67a330f6da48_8 : Rule :=
  ⟨"行业协会设立办事机构，其工作人员", .duty, "实现职业化"⟩
theorem rule_67a330f6da48_8 (e : Evidence) :
    (review check_67a330f6da48_8 e = present check_67a330f6da48_8.mode ↔ eligible check_67a330f6da48_8 e ∧
      e.confirms check_67a330f6da48_8.conduct = .yes ∧ e.refutes check_67a330f6da48_8.conduct = .no) ∧
    (review check_67a330f6da48_8 e = absent check_67a330f6da48_8.mode ↔ eligible check_67a330f6da48_8 e ∧
      e.confirms check_67a330f6da48_8.conduct = .no ∧ e.refutes check_67a330f6da48_8.conduct = .yes) ∧
    (review check_67a330f6da48_8 e = .conflict ↔ eligible check_67a330f6da48_8 e ∧
      e.confirms check_67a330f6da48_8.conduct = .yes ∧ e.refutes check_67a330f6da48_8.conduct = .yes) :=
  outcomes check_67a330f6da48_8 e
example : tests check_67a330f6da48_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市公共交通条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cdb8a80dbf
原文节选
第三十一条（节选）　根据运营需要，产权单位应当允许不同公共汽车经营企业共同使用公共汽车首末站、站点等设施。
应为事项正反记录核对
-/
def check_2d1b19d5a5cd_31 : Rule :=
  ⟨"根据运营需要，产权单位", .duty, "允许不同公共汽车经营企业共同使用公共汽车首末站、站点等设施"⟩
theorem rule_2d1b19d5a5cd_31 (e : Evidence) :
    (review check_2d1b19d5a5cd_31 e = present check_2d1b19d5a5cd_31.mode ↔ eligible check_2d1b19d5a5cd_31 e ∧
      e.confirms check_2d1b19d5a5cd_31.conduct = .yes ∧ e.refutes check_2d1b19d5a5cd_31.conduct = .no) ∧
    (review check_2d1b19d5a5cd_31 e = absent check_2d1b19d5a5cd_31.mode ↔ eligible check_2d1b19d5a5cd_31 e ∧
      e.confirms check_2d1b19d5a5cd_31.conduct = .no ∧ e.refutes check_2d1b19d5a5cd_31.conduct = .yes) ∧
    (review check_2d1b19d5a5cd_31 e = .conflict ↔ eligible check_2d1b19d5a5cd_31 e ∧
      e.confirms check_2d1b19d5a5cd_31.conduct = .yes ∧ e.refutes check_2d1b19d5a5cd_31.conduct = .yes) :=
  outcomes check_2d1b19d5a5cd_31 e
example : tests check_2d1b19d5a5cd_31 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f618fa40f2b4a
原文节选
第五十五条（节选）　地方性法规部分条文被修改的，应当公布新的地方性法规文本。
应为事项正反记录核对
-/
def check_277a9dd402aa_55 : Rule :=
  ⟨"地方性法规部分条文被修改的，", .duty, "公布新的地方性法规文本"⟩
theorem rule_277a9dd402aa_55 (e : Evidence) :
    (review check_277a9dd402aa_55 e = present check_277a9dd402aa_55.mode ↔ eligible check_277a9dd402aa_55 e ∧
      e.confirms check_277a9dd402aa_55.conduct = .yes ∧ e.refutes check_277a9dd402aa_55.conduct = .no) ∧
    (review check_277a9dd402aa_55 e = absent check_277a9dd402aa_55.mode ↔ eligible check_277a9dd402aa_55 e ∧
      e.confirms check_277a9dd402aa_55.conduct = .no ∧ e.refutes check_277a9dd402aa_55.conduct = .yes) ∧
    (review check_277a9dd402aa_55 e = .conflict ↔ eligible check_277a9dd402aa_55 e ∧
      e.confirms check_277a9dd402aa_55.conduct = .yes ∧ e.refutes check_277a9dd402aa_55.conduct = .yes) :=
  outcomes check_277a9dd402aa_55 e
example : tests check_277a9dd402aa_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b723431a3571f
原文节选
第四条（节选）　国土空间规划应当为发展规划确定的重大战略任务落地实施提供空间保障，对专项规划和区域规划提出的开发保护活动提供指导和约束。
应为事项正反记录核对
-/
def check_f20523b276f8_4 : Rule :=
  ⟨"国土空间规划", .duty, "为发展规划确定的重大战略任务落地实施提供空间保障，对专项规划和区域规划提出的开发保护活动提供指导和约束"⟩
theorem rule_f20523b276f8_4 (e : Evidence) :
    (review check_f20523b276f8_4 e = present check_f20523b276f8_4.mode ↔ eligible check_f20523b276f8_4 e ∧
      e.confirms check_f20523b276f8_4.conduct = .yes ∧ e.refutes check_f20523b276f8_4.conduct = .no) ∧
    (review check_f20523b276f8_4 e = absent check_f20523b276f8_4.mode ↔ eligible check_f20523b276f8_4 e ∧
      e.confirms check_f20523b276f8_4.conduct = .no ∧ e.refutes check_f20523b276f8_4.conduct = .yes) ∧
    (review check_f20523b276f8_4 e = .conflict ↔ eligible check_f20523b276f8_4 e ∧
      e.confirms check_f20523b276f8_4.conduct = .yes ∧ e.refutes check_f20523b276f8_4.conduct = .yes) :=
  outcomes check_f20523b276f8_4 e
example : tests check_f20523b276f8_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市各级人民代表大会常务委员会监督司法工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288825623f6e
原文节选
第三条（节选）　人大常委会监督司法工作应当以事实为依据，以法律为准绳，集体行使职权，不直接办理案件。
应为事项正反记录核对
-/
def check_1a3fe46da0c2_3 : Rule :=
  ⟨"人大常委会监督司法工作", .duty, "以事实为依据，以法律为准绳，集体行使职权，不直接办理案件"⟩
theorem rule_1a3fe46da0c2_3 (e : Evidence) :
    (review check_1a3fe46da0c2_3 e = present check_1a3fe46da0c2_3.mode ↔ eligible check_1a3fe46da0c2_3 e ∧
      e.confirms check_1a3fe46da0c2_3.conduct = .yes ∧ e.refutes check_1a3fe46da0c2_3.conduct = .no) ∧
    (review check_1a3fe46da0c2_3 e = absent check_1a3fe46da0c2_3.mode ↔ eligible check_1a3fe46da0c2_3 e ∧
      e.confirms check_1a3fe46da0c2_3.conduct = .no ∧ e.refutes check_1a3fe46da0c2_3.conduct = .yes) ∧
    (review check_1a3fe46da0c2_3 e = .conflict ↔ eligible check_1a3fe46da0c2_3 e ∧
      e.confirms check_1a3fe46da0c2_3.conduct = .yes ∧ e.refutes check_1a3fe46da0c2_3.conduct = .yes) :=
  outcomes check_1a3fe46da0c2_3 e
example : tests check_1a3fe46da0c2_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市大运河梁溪河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a90018657e030176671
原文节选
第十四条（节选）　两河沿岸区人民政府、园区管理机构应当根据滨水公共空间建设导则，对本辖区滨水公共空间内建设项目的设计、施工、运营全流程进行指导、规范。
应为事项正反记录核对
-/
def check_411d801f030f_14 : Rule :=
  ⟨"两河沿岸区人民政府、园区管理机构", .duty, "根据滨水公共空间建设导则，对本辖区滨水公共空间内建设项目的设计、施工、运营全流程进行指导、规范"⟩
theorem rule_411d801f030f_14 (e : Evidence) :
    (review check_411d801f030f_14 e = present check_411d801f030f_14.mode ↔ eligible check_411d801f030f_14 e ∧
      e.confirms check_411d801f030f_14.conduct = .yes ∧ e.refutes check_411d801f030f_14.conduct = .no) ∧
    (review check_411d801f030f_14 e = absent check_411d801f030f_14.mode ↔ eligible check_411d801f030f_14 e ∧
      e.confirms check_411d801f030f_14.conduct = .no ∧ e.refutes check_411d801f030f_14.conduct = .yes) ∧
    (review check_411d801f030f_14 e = .conflict ↔ eligible check_411d801f030f_14 e ∧
      e.confirms check_411d801f030f_14.conduct = .yes ∧ e.refutes check_411d801f030f_14.conduct = .yes) :=
  outcomes check_411d801f030f_14 e
example : tests check_411d801f030f_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f617130cf56a7
原文节选
第三条（节选）　居家养老服务应当以居家老年人的服务需求为导向，坚持政府主导、社会参与、家庭尽责、保障基本、适度普惠、市场运作、自愿选择、就近便利的原则。
应为事项正反记录核对
-/
def check_61d4f2868fa2_3 : Rule :=
  ⟨"居家养老服务", .duty, "以居家老年人的服务需求为导向，坚持政府主导、社会参与、家庭尽责、保障基本、适度普惠、市场运作、自愿选择、就近便利的原则"⟩
theorem rule_61d4f2868fa2_3 (e : Evidence) :
    (review check_61d4f2868fa2_3 e = present check_61d4f2868fa2_3.mode ↔ eligible check_61d4f2868fa2_3 e ∧
      e.confirms check_61d4f2868fa2_3.conduct = .yes ∧ e.refutes check_61d4f2868fa2_3.conduct = .no) ∧
    (review check_61d4f2868fa2_3 e = absent check_61d4f2868fa2_3.mode ↔ eligible check_61d4f2868fa2_3 e ∧
      e.confirms check_61d4f2868fa2_3.conduct = .no ∧ e.refutes check_61d4f2868fa2_3.conduct = .yes) ∧
    (review check_61d4f2868fa2_3 e = .conflict ↔ eligible check_61d4f2868fa2_3 e ∧
      e.confirms check_61d4f2868fa2_3.conduct = .yes ∧ e.refutes check_61d4f2868fa2_3.conduct = .yes) :=
  outcomes check_61d4f2868fa2_3 e
example : tests check_61d4f2868fa2_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da0184329772081394
原文节选
第四十七条（节选）　市、县级市、区人民政府应当加强对依法不需要办理施工许可手续的既有建筑改扩建、装饰装修工程以及小型工程、临时工程、零星施工作业的安全管理，完善安全治理体系。
应为事项正反记录核对
-/
def check_ba9e1a2068c9_47 : Rule :=
  ⟨"市、县级市、区人民政府", .duty, "加强对依法不需要办理施工许可手续的既有建筑改扩建、装饰装修工程以及小型工程、临时工程、零星施工作业的安全管理，完善安全治理体系"⟩
theorem rule_ba9e1a2068c9_47 (e : Evidence) :
    (review check_ba9e1a2068c9_47 e = present check_ba9e1a2068c9_47.mode ↔ eligible check_ba9e1a2068c9_47 e ∧
      e.confirms check_ba9e1a2068c9_47.conduct = .yes ∧ e.refutes check_ba9e1a2068c9_47.conduct = .no) ∧
    (review check_ba9e1a2068c9_47 e = absent check_ba9e1a2068c9_47.mode ↔ eligible check_ba9e1a2068c9_47 e ∧
      e.confirms check_ba9e1a2068c9_47.conduct = .no ∧ e.refutes check_ba9e1a2068c9_47.conduct = .yes) ∧
    (review check_ba9e1a2068c9_47 e = .conflict ↔ eligible check_ba9e1a2068c9_47 e ∧
      e.confirms check_ba9e1a2068c9_47.conduct = .yes ∧ e.refutes check_ba9e1a2068c9_47.conduct = .yes) :=
  outcomes check_ba9e1a2068c9_47 e
example : tests check_ba9e1a2068c9_47 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8f118351e31
原文节选
第五十五条（节选）　受委托的建设工程质量监督机构应当根据有关法律、法规和工程建设强制性标准对建设工程实体质量、相关主体的质量行为等开展监督检查。
应为事项正反记录核对
-/
def check_baea46f1855e_55 : Rule :=
  ⟨"受委托的建设工程质量监督机构", .duty, "根据有关法律、法规和工程建设强制性标准对建设工程实体质量、相关主体的质量行为等开展监督检查"⟩
theorem rule_baea46f1855e_55 (e : Evidence) :
    (review check_baea46f1855e_55 e = present check_baea46f1855e_55.mode ↔ eligible check_baea46f1855e_55 e ∧
      e.confirms check_baea46f1855e_55.conduct = .yes ∧ e.refutes check_baea46f1855e_55.conduct = .no) ∧
    (review check_baea46f1855e_55 e = absent check_baea46f1855e_55.mode ↔ eligible check_baea46f1855e_55 e ∧
      e.confirms check_baea46f1855e_55.conduct = .no ∧ e.refutes check_baea46f1855e_55.conduct = .yes) ∧
    (review check_baea46f1855e_55 e = .conflict ↔ eligible check_baea46f1855e_55 e ∧
      e.confirms check_baea46f1855e_55.conduct = .yes ∧ e.refutes check_baea46f1855e_55.conduct = .yes) :=
  outcomes check_baea46f1855e_55 e
example : tests check_baea46f1855e_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第七条（节选）　市、县级市、区人民代表大会开发区委员会应当会同本级人民代表大会其他专门委员会和常务委员会办事机构、工作机构，建立开发区人大工作协同机制，加强工作联动，实现信息共享，形成工作合力。
应为事项正反记录核对
-/
def check_c940665d0840_7 : Rule :=
  ⟨"市、县级市、区人民代表大会开发区委员会", .duty, "会同本级人民代表大会其他专门委员会和常务委员会办事机构、工作机构，建立开发区人大工作协同机制，加强工作联动，实现信息共享，形成工作合力"⟩
theorem rule_c940665d0840_7 (e : Evidence) :
    (review check_c940665d0840_7 e = present check_c940665d0840_7.mode ↔ eligible check_c940665d0840_7 e ∧
      e.confirms check_c940665d0840_7.conduct = .yes ∧ e.refutes check_c940665d0840_7.conduct = .no) ∧
    (review check_c940665d0840_7 e = absent check_c940665d0840_7.mode ↔ eligible check_c940665d0840_7 e ∧
      e.confirms check_c940665d0840_7.conduct = .no ∧ e.refutes check_c940665d0840_7.conduct = .yes) ∧
    (review check_c940665d0840_7 e = .conflict ↔ eligible check_c940665d0840_7 e ∧
      e.confirms check_c940665d0840_7.conduct = .yes ∧ e.refutes check_c940665d0840_7.conduct = .yes) :=
  outcomes check_c940665d0840_7 e
example : tests check_c940665d0840_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市开发区人大工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6168a35df4
原文节选
第十八条（节选）　市、县级市、区人民代表大会常务委员会应当优化开发区内的代表活动方式，根据需要设立产业代表小组，组织开展活动，发挥代表专业优势。
应为事项正反记录核对
-/
def check_c940665d0840_18 : Rule :=
  ⟨"市、县级市、区人民代表大会常务委员会", .duty, "优化开发区内的代表活动方式，根据需要设立产业代表小组，组织开展活动，发挥代表专业优势"⟩
theorem rule_c940665d0840_18 (e : Evidence) :
    (review check_c940665d0840_18 e = present check_c940665d0840_18.mode ↔ eligible check_c940665d0840_18 e ∧
      e.confirms check_c940665d0840_18.conduct = .yes ∧ e.refutes check_c940665d0840_18.conduct = .no) ∧
    (review check_c940665d0840_18 e = absent check_c940665d0840_18.mode ↔ eligible check_c940665d0840_18 e ∧
      e.confirms check_c940665d0840_18.conduct = .no ∧ e.refutes check_c940665d0840_18.conduct = .yes) ∧
    (review check_c940665d0840_18 e = .conflict ↔ eligible check_c940665d0840_18 e ∧
      e.confirms check_c940665d0840_18.conduct = .yes ∧ e.refutes check_c940665d0840_18.conduct = .yes) :=
  outcomes check_c940665d0840_18 e
example : tests check_c940665d0840_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第三十条（节选）　房屋安全责任人应当承担相应责任。
应为事项正反记录核对
-/
def check_f073d67d341c_30 : Rule :=
  ⟨"房屋安全责任人", .duty, "承担相应责任"⟩
theorem rule_f073d67d341c_30 (e : Evidence) :
    (review check_f073d67d341c_30 e = present check_f073d67d341c_30.mode ↔ eligible check_f073d67d341c_30 e ∧
      e.confirms check_f073d67d341c_30.conduct = .yes ∧ e.refutes check_f073d67d341c_30.conduct = .no) ∧
    (review check_f073d67d341c_30 e = absent check_f073d67d341c_30.mode ↔ eligible check_f073d67d341c_30 e ∧
      e.confirms check_f073d67d341c_30.conduct = .no ∧ e.refutes check_f073d67d341c_30.conduct = .yes) ∧
    (review check_f073d67d341c_30 e = .conflict ↔ eligible check_f073d67d341c_30 e ∧
      e.confirms check_f073d67d341c_30.conduct = .yes ∧ e.refutes check_f073d67d341c_30.conduct = .yes) :=
  outcomes check_f073d67d341c_30 e
example : tests check_f073d67d341c_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第三十七条（节选）　市、县级市、区住房城乡建设部门应当运用信息化技术同步建立房屋安全管理档案，及时更新房屋安全信息及解危情况，实现动态管理。
应为事项正反记录核对
-/
def check_f073d67d341c_37 : Rule :=
  ⟨"市、县级市、区住房城乡建设部门", .duty, "运用信息化技术同步建立房屋安全管理档案，及时更新房屋安全信息及解危情况，实现动态管理"⟩
theorem rule_f073d67d341c_37 (e : Evidence) :
    (review check_f073d67d341c_37 e = present check_f073d67d341c_37.mode ↔ eligible check_f073d67d341c_37 e ∧
      e.confirms check_f073d67d341c_37.conduct = .yes ∧ e.refutes check_f073d67d341c_37.conduct = .no) ∧
    (review check_f073d67d341c_37 e = absent check_f073d67d341c_37.mode ↔ eligible check_f073d67d341c_37 e ∧
      e.confirms check_f073d67d341c_37.conduct = .no ∧ e.refutes check_f073d67d341c_37.conduct = .yes) ∧
    (review check_f073d67d341c_37 e = .conflict ↔ eligible check_f073d67d341c_37 e ∧
      e.confirms check_f073d67d341c_37.conduct = .yes ∧ e.refutes check_f073d67d341c_37.conduct = .yes) :=
  outcomes check_f073d67d341c_37 e
example : tests check_f073d67d341c_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市数字化转型促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189292eaa244677
原文节选
第十六条（节选）　网信、工业和信息化部门应当会同有关部门加快通信网络基础设施建设，支持新一代互联网协议、移动通信网络和高速固定宽带网络部署应用，推进城乡信息通信网络服务能力一体化，提升网络性能和服务能力。
应为事项正反记录核对
-/
def check_0274cc242b2c_16 : Rule :=
  ⟨"网信、工业和信息化部门", .duty, "会同有关部门加快通信网络基础设施建设，支持新一代互联网协议、移动通信网络和高速固定宽带网络部署应用，推进城乡信息通信网络服务能力一体化，提升网络性能和服务能力"⟩
theorem rule_0274cc242b2c_16 (e : Evidence) :
    (review check_0274cc242b2c_16 e = present check_0274cc242b2c_16.mode ↔ eligible check_0274cc242b2c_16 e ∧
      e.confirms check_0274cc242b2c_16.conduct = .yes ∧ e.refutes check_0274cc242b2c_16.conduct = .no) ∧
    (review check_0274cc242b2c_16 e = absent check_0274cc242b2c_16.mode ↔ eligible check_0274cc242b2c_16 e ∧
      e.confirms check_0274cc242b2c_16.conduct = .no ∧ e.refutes check_0274cc242b2c_16.conduct = .yes) ∧
    (review check_0274cc242b2c_16 e = .conflict ↔ eligible check_0274cc242b2c_16 e ∧
      e.confirms check_0274cc242b2c_16.conduct = .yes ∧ e.refutes check_0274cc242b2c_16.conduct = .yes) :=
  outcomes check_0274cc242b2c_16 e
example : tests check_0274cc242b2c_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第四十八条（节选）　残疾人所在单位和基层群众性自治组织，应当关心残疾人的婚姻家庭，对残疾人的家庭、生活、子女教育等方面给予指导和帮助。
应为事项正反记录核对
-/
def check_cd04728146cd_48 : Rule :=
  ⟨"残疾人所在单位和基层群众性自治组织，", .duty, "关心残疾人的婚姻家庭，对残疾人的家庭、生活、子女教育等方面给予指导和帮助"⟩
theorem rule_cd04728146cd_48 (e : Evidence) :
    (review check_cd04728146cd_48 e = present check_cd04728146cd_48.mode ↔ eligible check_cd04728146cd_48 e ∧
      e.confirms check_cd04728146cd_48.conduct = .yes ∧ e.refutes check_cd04728146cd_48.conduct = .no) ∧
    (review check_cd04728146cd_48 e = absent check_cd04728146cd_48.mode ↔ eligible check_cd04728146cd_48 e ∧
      e.confirms check_cd04728146cd_48.conduct = .no ∧ e.refutes check_cd04728146cd_48.conduct = .yes) ∧
    (review check_cd04728146cd_48 e = .conflict ↔ eligible check_cd04728146cd_48 e ∧
      e.confirms check_cd04728146cd_48.conduct = .yes ∧ e.refutes check_cd04728146cd_48.conduct = .yes) :=
  outcomes check_cd04728146cd_48 e
example : tests check_cd04728146cd_48 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市残疾人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127daa2211985
原文节选
第五十条（节选）　盲人、重度残疾人等需要陪护的，必要的陪护人员可以免费进入上述场所。
可选事项正反记录核对
-/
def check_cd04728146cd_50 : Rule :=
  ⟨"盲人、重度残疾人等需要陪护的，必要的陪护人员", .choice, "免费进入上述场所"⟩
theorem rule_cd04728146cd_50 (e : Evidence) :
    (review check_cd04728146cd_50 e = present check_cd04728146cd_50.mode ↔ eligible check_cd04728146cd_50 e ∧
      e.confirms check_cd04728146cd_50.conduct = .yes ∧ e.refutes check_cd04728146cd_50.conduct = .no) ∧
    (review check_cd04728146cd_50 e = absent check_cd04728146cd_50.mode ↔ eligible check_cd04728146cd_50 e ∧
      e.confirms check_cd04728146cd_50.conduct = .no ∧ e.refutes check_cd04728146cd_50.conduct = .yes) ∧
    (review check_cd04728146cd_50 e = .conflict ↔ eligible check_cd04728146cd_50 e ∧
      e.confirms check_cd04728146cd_50.conduct = .yes ∧ e.refutes check_cd04728146cd_50.conduct = .yes) :=
  outcomes check_cd04728146cd_50 e
example : tests check_cd04728146cd_50 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市水土保持规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b722cbad449d1
原文节选
第五条（节选）　在依法公布的水土流失重点预防区、重点治理区以及水土保持规划确定的容易发生水土流失的其他区域开办可能造成水土流失的生产建设项目，相关政府职能部门应当在开工建设前与同级水行政主管部门共享立项、开工等信息，在竣工验收前共享验收信息。
应为事项正反记录核对
-/
def check_75a4bf7afca4_5 : Rule :=
  ⟨"在依法公布的水土流失重点预防区、重点治理区以及水土保持规划确定的容易发生水土流失的其他区域开办可能造成水土流失的生产建设项目，相关政府职能部门", .duty, "在开工建设前与同级水行政主管部门共享立项、开工等信息，在竣工验收前共享验收信息"⟩
theorem rule_75a4bf7afca4_5 (e : Evidence) :
    (review check_75a4bf7afca4_5 e = present check_75a4bf7afca4_5.mode ↔ eligible check_75a4bf7afca4_5 e ∧
      e.confirms check_75a4bf7afca4_5.conduct = .yes ∧ e.refutes check_75a4bf7afca4_5.conduct = .no) ∧
    (review check_75a4bf7afca4_5 e = absent check_75a4bf7afca4_5.mode ↔ eligible check_75a4bf7afca4_5 e ∧
      e.confirms check_75a4bf7afca4_5.conduct = .no ∧ e.refutes check_75a4bf7afca4_5.conduct = .yes) ∧
    (review check_75a4bf7afca4_5 e = .conflict ↔ eligible check_75a4bf7afca4_5 e ∧
      e.confirms check_75a4bf7afca4_5.conduct = .yes ∧ e.refutes check_75a4bf7afca4_5.conduct = .yes) :=
  outcomes check_75a4bf7afca4_5 e
example : tests check_75a4bf7afca4_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第三十八条（节选）　住房城乡建设、市政园林、水利、交通运输等部门应当依据信用管理法律、法规，对海绵城市设施建设、勘察、设计、施工、监理、运行维护单位的行为，依法实施信用管理。
应为事项正反记录核对
-/
def check_7af869af640b_38 : Rule :=
  ⟨"住房城乡建设、市政园林、水利、交通运输等部门", .duty, "依据信用管理法律、法规，对海绵城市设施建设、勘察、设计、施工、监理、运行维护单位的行为，依法实施信用管理"⟩
theorem rule_7af869af640b_38 (e : Evidence) :
    (review check_7af869af640b_38 e = present check_7af869af640b_38.mode ↔ eligible check_7af869af640b_38 e ∧
      e.confirms check_7af869af640b_38.conduct = .yes ∧ e.refutes check_7af869af640b_38.conduct = .no) ∧
    (review check_7af869af640b_38 e = absent check_7af869af640b_38.mode ↔ eligible check_7af869af640b_38 e ∧
      e.confirms check_7af869af640b_38.conduct = .no ∧ e.refutes check_7af869af640b_38.conduct = .yes) ∧
    (review check_7af869af640b_38 e = .conflict ↔ eligible check_7af869af640b_38 e ∧
      e.confirms check_7af869af640b_38.conduct = .yes ∧ e.refutes check_7af869af640b_38.conduct = .yes) :=
  outcomes check_7af869af640b_38 e
example : tests check_7af869af640b_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e01919d62bae86f53
原文节选
第四十六条（节选）　熟悉、演练活动应当尽量避免或者减少对单位、场所正常工作、生活和生产经营活动的影响。
应为事项正反记录核对
-/
def check_93335003cc38_46 : Rule :=
  ⟨"熟悉、演练活动", .duty, "尽量避免或者减少对单位、场所正常工作、生活和生产经营活动的影响"⟩
theorem rule_93335003cc38_46 (e : Evidence) :
    (review check_93335003cc38_46 e = present check_93335003cc38_46.mode ↔ eligible check_93335003cc38_46 e ∧
      e.confirms check_93335003cc38_46.conduct = .yes ∧ e.refutes check_93335003cc38_46.conduct = .no) ∧
    (review check_93335003cc38_46 e = absent check_93335003cc38_46.mode ↔ eligible check_93335003cc38_46 e ∧
      e.confirms check_93335003cc38_46.conduct = .no ∧ e.refutes check_93335003cc38_46.conduct = .yes) ∧
    (review check_93335003cc38_46 e = .conflict ↔ eligible check_93335003cc38_46 e ∧
      e.confirms check_93335003cc38_46.conduct = .yes ∧ e.refutes check_93335003cc38_46.conduct = .yes) :=
  outcomes check_93335003cc38_46 e
example : tests check_93335003cc38_46 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第三条（节选）　社会治理工作应当坚持以人民为中心的发展思想，按照系统治理、依法治理、综合治理和源头治理相结合的原则，完善党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，建设人人有责、人人尽责、人人享有的社会治理共同体。
应为事项正反记录核对
-/
def check_db966d46a0bc_3 : Rule :=
  ⟨"社会治理工作", .duty, "坚持以人民为中心的发展思想，按照系统治理、依法治理、综合治理和源头治理相结合的原则，完善党委领导、政府负责、民主协商、社会协同、公众参与、法治保障、科技支撑的社会治理体系，建设人人有责、人人尽责、人人享有的社会治理共同体"⟩
theorem rule_db966d46a0bc_3 (e : Evidence) :
    (review check_db966d46a0bc_3 e = present check_db966d46a0bc_3.mode ↔ eligible check_db966d46a0bc_3 e ∧
      e.confirms check_db966d46a0bc_3.conduct = .yes ∧ e.refutes check_db966d46a0bc_3.conduct = .no) ∧
    (review check_db966d46a0bc_3 e = absent check_db966d46a0bc_3.mode ↔ eligible check_db966d46a0bc_3 e ∧
      e.confirms check_db966d46a0bc_3.conduct = .no ∧ e.refutes check_db966d46a0bc_3.conduct = .yes) ∧
    (review check_db966d46a0bc_3 e = .conflict ↔ eligible check_db966d46a0bc_3 e ∧
      e.confirms check_db966d46a0bc_3.conduct = .yes ∧ e.refutes check_db966d46a0bc_3.conduct = .yes) :=
  outcomes check_db966d46a0bc_3 e
example : tests check_db966d46a0bc_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018584e6d2ec132b
原文节选
第四十四条（节选）　各级机关、单位应当畅通和规范群众诉求表达、利益协调、权益保障通道，依法按照各自职责做好信访工作，及时受理、办理信访事项，引导群众依法反映诉求、维护合法权益，推动矛盾纠纷及时就地有效化解。
应为事项正反记录核对
-/
def check_db966d46a0bc_44 : Rule :=
  ⟨"各级机关、单位", .duty, "畅通和规范群众诉求表达、利益协调、权益保障通道，依法按照各自职责做好信访工作，及时受理、办理信访事项，引导群众依法反映诉求、维护合法权益，推动矛盾纠纷及时就地有效化解"⟩
theorem rule_db966d46a0bc_44 (e : Evidence) :
    (review check_db966d46a0bc_44 e = present check_db966d46a0bc_44.mode ↔ eligible check_db966d46a0bc_44 e ∧
      e.confirms check_db966d46a0bc_44.conduct = .yes ∧ e.refutes check_db966d46a0bc_44.conduct = .no) ∧
    (review check_db966d46a0bc_44 e = absent check_db966d46a0bc_44.mode ↔ eligible check_db966d46a0bc_44 e ∧
      e.confirms check_db966d46a0bc_44.conduct = .no ∧ e.refutes check_db966d46a0bc_44.conduct = .yes) ∧
    (review check_db966d46a0bc_44 e = .conflict ↔ eligible check_db966d46a0bc_44 e ∧
      e.confirms check_db966d46a0bc_44.conduct = .yes ∧ e.refutes check_db966d46a0bc_44.conduct = .yes) :=
  outcomes check_db966d46a0bc_44 e
example : tests check_db966d46a0bc_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
