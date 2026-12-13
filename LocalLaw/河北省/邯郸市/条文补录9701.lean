import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第三条（节选）　历史文化名城、名镇、名村和传统村落的保护应当坚持统筹谋划、系统推进，价值导向、应保尽保，合理利用、传承发展，多方参与、形成合力的原则。
应为事项正反记录核对
-/
def check_35a9ae37604f_3 : Rule :=
  ⟨"历史文化名城、名镇、名村和传统村落的保护", .duty, "坚持统筹谋划、系统推进，价值导向、应保尽保，合理利用、传承发展，多方参与、形成合力的原则"⟩
theorem rule_35a9ae37604f_3 (e : Evidence) :
    (review check_35a9ae37604f_3 e = present check_35a9ae37604f_3.mode ↔ eligible check_35a9ae37604f_3 e ∧
      e.confirms check_35a9ae37604f_3.conduct = .yes ∧ e.refutes check_35a9ae37604f_3.conduct = .no) ∧
    (review check_35a9ae37604f_3 e = absent check_35a9ae37604f_3.mode ↔ eligible check_35a9ae37604f_3 e ∧
      e.confirms check_35a9ae37604f_3.conduct = .no ∧ e.refutes check_35a9ae37604f_3.conduct = .yes) ∧
    (review check_35a9ae37604f_3 e = .conflict ↔ eligible check_35a9ae37604f_3 e ∧
      e.confirms check_35a9ae37604f_3.conduct = .yes ∧ e.refutes check_35a9ae37604f_3.conduct = .yes) :=
  outcomes check_35a9ae37604f_3 e
example : tests check_35a9ae37604f_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45d01e110b61
原文节选
第二十八条（节选）　在历史文化街区、名镇、名村和传统村落的核心保护范围内，不得擅自进行新建、扩建活动。
禁止事项正反记录核对
-/
def check_35a9ae37604f_28 : Rule :=
  ⟨"在历史文化街区、名镇、名村和传统村落的核心保护范围内，", .ban, "擅自进行新建、扩建活动"⟩
theorem rule_35a9ae37604f_28 (e : Evidence) :
    (review check_35a9ae37604f_28 e = present check_35a9ae37604f_28.mode ↔ eligible check_35a9ae37604f_28 e ∧
      e.confirms check_35a9ae37604f_28.conduct = .yes ∧ e.refutes check_35a9ae37604f_28.conduct = .no) ∧
    (review check_35a9ae37604f_28 e = absent check_35a9ae37604f_28.mode ↔ eligible check_35a9ae37604f_28 e ∧
      e.confirms check_35a9ae37604f_28.conduct = .no ∧ e.refutes check_35a9ae37604f_28.conduct = .yes) ∧
    (review check_35a9ae37604f_28 e = .conflict ↔ eligible check_35a9ae37604f_28 e ∧
      e.confirms check_35a9ae37604f_28.conduct = .yes ∧ e.refutes check_35a9ae37604f_28.conduct = .yes) :=
  outcomes check_35a9ae37604f_28 e
example : tests check_35a9ae37604f_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea019ff8f49a15101e
原文节选
第五十九条（节选）　市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县级人民代表大会常务委员会，可以向市人民代表大会常务委员会书面提出法规解释要求。
可选事项正反记录核对
-/
def check_578ea3df8164_59 : Rule :=
  ⟨"市人民政府、市监察委员会、市中级人民法院、市人民检察院、市人民代表大会各专门委员会以及县级人民代表大会常务委员会，", .choice, "向市人民代表大会常务委员会书面提出法规解释要求"⟩
theorem rule_578ea3df8164_59 (e : Evidence) :
    (review check_578ea3df8164_59 e = present check_578ea3df8164_59.mode ↔ eligible check_578ea3df8164_59 e ∧
      e.confirms check_578ea3df8164_59.conduct = .yes ∧ e.refutes check_578ea3df8164_59.conduct = .no) ∧
    (review check_578ea3df8164_59 e = absent check_578ea3df8164_59.mode ↔ eligible check_578ea3df8164_59 e ∧
      e.confirms check_578ea3df8164_59.conduct = .no ∧ e.refutes check_578ea3df8164_59.conduct = .yes) ∧
    (review check_578ea3df8164_59 e = .conflict ↔ eligible check_578ea3df8164_59 e ∧
      e.confirms check_578ea3df8164_59.conduct = .yes ∧ e.refutes check_578ea3df8164_59.conduct = .yes) :=
  outcomes check_578ea3df8164_59 e
example : tests check_578ea3df8164_59 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第十四条（节选）　从事城市供热经营活动的单位应当取得供热经营许可证。
应为事项正反记录核对
-/
def check_f0c5a083d1f8_14 : Rule :=
  ⟨"从事城市供热经营活动的单位", .duty, "取得供热经营许可证"⟩
theorem rule_f0c5a083d1f8_14 (e : Evidence) :
    (review check_f0c5a083d1f8_14 e = present check_f0c5a083d1f8_14.mode ↔ eligible check_f0c5a083d1f8_14 e ∧
      e.confirms check_f0c5a083d1f8_14.conduct = .yes ∧ e.refutes check_f0c5a083d1f8_14.conduct = .no) ∧
    (review check_f0c5a083d1f8_14 e = absent check_f0c5a083d1f8_14.mode ↔ eligible check_f0c5a083d1f8_14 e ∧
      e.confirms check_f0c5a083d1f8_14.conduct = .no ∧ e.refutes check_f0c5a083d1f8_14.conduct = .yes) ∧
    (review check_f0c5a083d1f8_14 e = .conflict ↔ eligible check_f0c5a083d1f8_14 e ∧
      e.confirms check_f0c5a083d1f8_14.conduct = .yes ∧ e.refutes check_f0c5a083d1f8_14.conduct = .yes) :=
  outcomes check_f0c5a083d1f8_14 e
example : tests check_f0c5a083d1f8_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198c0146b477b5b
原文节选
第二十条（节选）　室温连续四十八小时以上不达标的，应当按照合同约定减收热费。
应为事项正反记录核对
-/
def check_f0c5a083d1f8_20 : Rule :=
  ⟨"室温连续四十八小时以上不达标的，", .duty, "按照合同约定减收热费"⟩
theorem rule_f0c5a083d1f8_20 (e : Evidence) :
    (review check_f0c5a083d1f8_20 e = present check_f0c5a083d1f8_20.mode ↔ eligible check_f0c5a083d1f8_20 e ∧
      e.confirms check_f0c5a083d1f8_20.conduct = .yes ∧ e.refutes check_f0c5a083d1f8_20.conduct = .no) ∧
    (review check_f0c5a083d1f8_20 e = absent check_f0c5a083d1f8_20.mode ↔ eligible check_f0c5a083d1f8_20 e ∧
      e.confirms check_f0c5a083d1f8_20.conduct = .no ∧ e.refutes check_f0c5a083d1f8_20.conduct = .yes) ∧
    (review check_f0c5a083d1f8_20 e = .conflict ↔ eligible check_f0c5a083d1f8_20 e ∧
      e.confirms check_f0c5a083d1f8_20.conduct = .yes ∧ e.refutes check_f0c5a083d1f8_20.conduct = .yes) :=
  outcomes check_f0c5a083d1f8_20 e
example : tests check_f0c5a083d1f8_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016daa6bcaa7306b
原文节选
第十一条（节选）　自然资源规划行政主管部门在编制详细规划时，应当结合城市公共交通规划和城市公共汽车客运线网规划，充分考虑地块开发强度、人口指标、交通承载力以及各种交通方式有效衔接等因素，合理确定城市公共汽车客运设施的位置、规模和用地面积，并且提出控制要求。
应为事项正反记录核对
-/
def check_ff77a28c0f33_11 : Rule :=
  ⟨"自然资源规划行政主管部门在编制详细规划时，", .duty, "结合城市公共交通规划和城市公共汽车客运线网规划，充分考虑地块开发强度、人口指标、交通承载力以及各种交通方式有效衔接等因素，合理确定城市公共汽车客运设施的位置、规模和用地面积，并且提出控制要求"⟩
theorem rule_ff77a28c0f33_11 (e : Evidence) :
    (review check_ff77a28c0f33_11 e = present check_ff77a28c0f33_11.mode ↔ eligible check_ff77a28c0f33_11 e ∧
      e.confirms check_ff77a28c0f33_11.conduct = .yes ∧ e.refutes check_ff77a28c0f33_11.conduct = .no) ∧
    (review check_ff77a28c0f33_11 e = absent check_ff77a28c0f33_11.mode ↔ eligible check_ff77a28c0f33_11 e ∧
      e.confirms check_ff77a28c0f33_11.conduct = .no ∧ e.refutes check_ff77a28c0f33_11.conduct = .yes) ∧
    (review check_ff77a28c0f33_11 e = .conflict ↔ eligible check_ff77a28c0f33_11 e ∧
      e.confirms check_ff77a28c0f33_11.conduct = .yes ∧ e.refutes check_ff77a28c0f33_11.conduct = .yes) :=
  outcomes check_ff77a28c0f33_11 e
example : tests check_ff77a28c0f33_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第六十一条（节选）　市容和环境卫生设施建设应当以政府投资为基础，鼓励公民、法人或者其他组织投资，建立多元化的投资融资机制，推进市容和环境卫生行业的市场化、社会化进程，依法保障投资者的合法权益。
应为事项正反记录核对
-/
def check_2b7615f24642_61 : Rule :=
  ⟨"市容和环境卫生设施建设", .duty, "以政府投资为基础，鼓励公民、法人或者其他组织投资，建立多元化的投资融资机制，推进市容和环境卫生行业的市场化、社会化进程，依法保障投资者的合法权益"⟩
theorem rule_2b7615f24642_61 (e : Evidence) :
    (review check_2b7615f24642_61 e = present check_2b7615f24642_61.mode ↔ eligible check_2b7615f24642_61 e ∧
      e.confirms check_2b7615f24642_61.conduct = .yes ∧ e.refutes check_2b7615f24642_61.conduct = .no) ∧
    (review check_2b7615f24642_61 e = absent check_2b7615f24642_61.mode ↔ eligible check_2b7615f24642_61 e ∧
      e.confirms check_2b7615f24642_61.conduct = .no ∧ e.refutes check_2b7615f24642_61.conduct = .yes) ∧
    (review check_2b7615f24642_61 e = .conflict ↔ eligible check_2b7615f24642_61 e ∧
      e.confirms check_2b7615f24642_61.conduct = .yes ∧ e.refutes check_2b7615f24642_61.conduct = .yes) :=
  outcomes check_2b7615f24642_61 e
example : tests check_2b7615f24642_61 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第六十四条（节选）　从事综合开发建设的单位，应当按照环境卫生专业规划、环境卫生设施设置规定和标准配套建设公共厕所及生活废弃物的清扫、收集、运输等环境卫生设施。
应为事项正反记录核对
-/
def check_2b7615f24642_64 : Rule :=
  ⟨"从事综合开发建设的单位，", .duty, "按照环境卫生专业规划、环境卫生设施设置规定和标准配套建设公共厕所及生活废弃物的清扫、收集、运输等环境卫生设施"⟩
theorem rule_2b7615f24642_64 (e : Evidence) :
    (review check_2b7615f24642_64 e = present check_2b7615f24642_64.mode ↔ eligible check_2b7615f24642_64 e ∧
      e.confirms check_2b7615f24642_64.conduct = .yes ∧ e.refutes check_2b7615f24642_64.conduct = .no) ∧
    (review check_2b7615f24642_64 e = absent check_2b7615f24642_64.mode ↔ eligible check_2b7615f24642_64 e ∧
      e.confirms check_2b7615f24642_64.conduct = .no ∧ e.refutes check_2b7615f24642_64.conduct = .yes) ∧
    (review check_2b7615f24642_64 e = .conflict ↔ eligible check_2b7615f24642_64 e ∧
      e.confirms check_2b7615f24642_64.conduct = .yes ∧ e.refutes check_2b7615f24642_64.conduct = .yes) :=
  outcomes check_2b7615f24642_64 e
example : tests check_2b7615f24642_64 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4998a07f72c8
原文节选
第六十六条（节选）　新建、改建住宅区，开发建设单位应当按照环境卫生专业规划要求配套建设公共厕所、密闭式垃圾收集、转运站和其他环境卫生设施。
应为事项正反记录核对
-/
def check_2b7615f24642_66 : Rule :=
  ⟨"新建、改建住宅区，开发建设单位", .duty, "按照环境卫生专业规划要求配套建设公共厕所、密闭式垃圾收集、转运站和其他环境卫生设施"⟩
theorem rule_2b7615f24642_66 (e : Evidence) :
    (review check_2b7615f24642_66 e = present check_2b7615f24642_66.mode ↔ eligible check_2b7615f24642_66 e ∧
      e.confirms check_2b7615f24642_66.conduct = .yes ∧ e.refutes check_2b7615f24642_66.conduct = .no) ∧
    (review check_2b7615f24642_66 e = absent check_2b7615f24642_66.mode ↔ eligible check_2b7615f24642_66 e ∧
      e.confirms check_2b7615f24642_66.conduct = .no ∧ e.refutes check_2b7615f24642_66.conduct = .yes) ∧
    (review check_2b7615f24642_66 e = .conflict ↔ eligible check_2b7615f24642_66 e ∧
      e.confirms check_2b7615f24642_66.conduct = .yes ∧ e.refutes check_2b7615f24642_66.conduct = .yes) :=
  outcomes check_2b7615f24642_66 e
example : tests check_2b7615f24642_66 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d34336cab6968
原文节选
第四条（节选）　城市规划区内负有管理权的单位，应当按照城市总体规划和城市绿地系统规划负责其管理范围内的绿化建设和管理，城市人民政府城市绿化行政主管部门对其绿化设计、施工实行监督、检查和指导。
应为事项正反记录核对
-/
def check_1639ddf492bc_4 : Rule :=
  ⟨"城市规划区内负有管理权的单位，", .duty, "按照城市总体规划和城市绿地系统规划负责其管理范围内的绿化建设和管理，城市人民政府城市绿化行政主管部门对其绿化设计、施工实行监督、检查和指导"⟩
theorem rule_1639ddf492bc_4 (e : Evidence) :
    (review check_1639ddf492bc_4 e = present check_1639ddf492bc_4.mode ↔ eligible check_1639ddf492bc_4 e ∧
      e.confirms check_1639ddf492bc_4.conduct = .yes ∧ e.refutes check_1639ddf492bc_4.conduct = .no) ∧
    (review check_1639ddf492bc_4 e = absent check_1639ddf492bc_4.mode ↔ eligible check_1639ddf492bc_4 e ∧
      e.confirms check_1639ddf492bc_4.conduct = .no ∧ e.refutes check_1639ddf492bc_4.conduct = .yes) ∧
    (review check_1639ddf492bc_4 e = .conflict ↔ eligible check_1639ddf492bc_4 e ∧
      e.confirms check_1639ddf492bc_4.conduct = .yes ∧ e.refutes check_1639ddf492bc_4.conduct = .yes) :=
  outcomes check_1639ddf492bc_4 e
example : tests check_1639ddf492bc_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第五条（节选）　工会、共产主义青年团、残疾人联合会等群团组织，居民委员会、村民委员会以及法律援助机构等单位应当在各自的工作范围内，维护妇女合法权益。
应为事项正反记录核对
-/
def check_b5fa0ed35a9c_5 : Rule :=
  ⟨"工会、共产主义青年团、残疾人联合会等群团组织，居民委员会、村民委员会以及法律援助机构等单位", .duty, "在各自的工作范围内，维护妇女合法权益"⟩
theorem rule_b5fa0ed35a9c_5 (e : Evidence) :
    (review check_b5fa0ed35a9c_5 e = present check_b5fa0ed35a9c_5.mode ↔ eligible check_b5fa0ed35a9c_5 e ∧
      e.confirms check_b5fa0ed35a9c_5.conduct = .yes ∧ e.refutes check_b5fa0ed35a9c_5.conduct = .no) ∧
    (review check_b5fa0ed35a9c_5 e = absent check_b5fa0ed35a9c_5.mode ↔ eligible check_b5fa0ed35a9c_5 e ∧
      e.confirms check_b5fa0ed35a9c_5.conduct = .no ∧ e.refutes check_b5fa0ed35a9c_5.conduct = .yes) ∧
    (review check_b5fa0ed35a9c_5 e = .conflict ↔ eligible check_b5fa0ed35a9c_5 e ∧
      e.confirms check_b5fa0ed35a9c_5.conduct = .yes ∧ e.refutes check_b5fa0ed35a9c_5.conduct = .yes) :=
  outcomes check_b5fa0ed35a9c_5 e
example : tests check_b5fa0ed35a9c_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d90822ea26954
原文节选
第十三条（节选）　用人单位应当根据妇女的特点，依法保护妇女在工作和劳动时的安全、健康以及休息的权利。
应为事项正反记录核对
-/
def check_b5fa0ed35a9c_13 : Rule :=
  ⟨"用人单位", .duty, "根据妇女的特点，依法保护妇女在工作和劳动时的安全、健康以及休息的权利"⟩
theorem rule_b5fa0ed35a9c_13 (e : Evidence) :
    (review check_b5fa0ed35a9c_13 e = present check_b5fa0ed35a9c_13.mode ↔ eligible check_b5fa0ed35a9c_13 e ∧
      e.confirms check_b5fa0ed35a9c_13.conduct = .yes ∧ e.refutes check_b5fa0ed35a9c_13.conduct = .no) ∧
    (review check_b5fa0ed35a9c_13 e = absent check_b5fa0ed35a9c_13.mode ↔ eligible check_b5fa0ed35a9c_13 e ∧
      e.confirms check_b5fa0ed35a9c_13.conduct = .no ∧ e.refutes check_b5fa0ed35a9c_13.conduct = .yes) ∧
    (review check_b5fa0ed35a9c_13 e = .conflict ↔ eligible check_b5fa0ed35a9c_13 e ∧
      e.confirms check_b5fa0ed35a9c_13.conduct = .yes ∧ e.refutes check_b5fa0ed35a9c_13.conduct = .yes) :=
  outcomes check_b5fa0ed35a9c_13 e
example : tests check_b5fa0ed35a9c_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市文物保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286985eb281f
原文节选
第十三条（节选）　在本行政区域可能埋藏文物的地方进行修路挖渠、埋设管线、新建及改扩建房屋、开辟窑场及取土场等基本建设和生产建设，或者成片出让土地和划定开发区，建设单位应当按以下程序办理文物保护手续。
应为事项正反记录核对
-/
def check_57bc783eebab_13 : Rule :=
  ⟨"在本行政区域可能埋藏文物的地方进行修路挖渠、埋设管线、新建及改扩建房屋、开辟窑场及取土场等基本建设和生产建设，或者成片出让土地和划定开发区，建设单位", .duty, "按以下程序办理文物保护手续"⟩
theorem rule_57bc783eebab_13 (e : Evidence) :
    (review check_57bc783eebab_13 e = present check_57bc783eebab_13.mode ↔ eligible check_57bc783eebab_13 e ∧
      e.confirms check_57bc783eebab_13.conduct = .yes ∧ e.refutes check_57bc783eebab_13.conduct = .no) ∧
    (review check_57bc783eebab_13 e = absent check_57bc783eebab_13.mode ↔ eligible check_57bc783eebab_13 e ∧
      e.confirms check_57bc783eebab_13.conduct = .no ∧ e.refutes check_57bc783eebab_13.conduct = .yes) ∧
    (review check_57bc783eebab_13 e = .conflict ↔ eligible check_57bc783eebab_13 e ∧
      e.confirms check_57bc783eebab_13.conduct = .yes ∧ e.refutes check_57bc783eebab_13.conduct = .yes) :=
  outcomes check_57bc783eebab_13 e
example : tests check_57bc783eebab_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《邯郸市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebb6044fd6755
原文节选
第三条（节选）　爱国卫生工作应当以人民健康为中心，坚持政府主导、部门协作、属地管理、全民参与、科学治理、预防为主、群防群控、共建共享的原则。
应为事项正反记录核对
-/
def check_6106e8ddad70_3 : Rule :=
  ⟨"爱国卫生工作", .duty, "以人民健康为中心，坚持政府主导、部门协作、属地管理、全民参与、科学治理、预防为主、群防群控、共建共享的原则"⟩
theorem rule_6106e8ddad70_3 (e : Evidence) :
    (review check_6106e8ddad70_3 e = present check_6106e8ddad70_3.mode ↔ eligible check_6106e8ddad70_3 e ∧
      e.confirms check_6106e8ddad70_3.conduct = .yes ∧ e.refutes check_6106e8ddad70_3.conduct = .no) ∧
    (review check_6106e8ddad70_3 e = absent check_6106e8ddad70_3.mode ↔ eligible check_6106e8ddad70_3 e ∧
      e.confirms check_6106e8ddad70_3.conduct = .no ∧ e.refutes check_6106e8ddad70_3.conduct = .yes) ∧
    (review check_6106e8ddad70_3 e = .conflict ↔ eligible check_6106e8ddad70_3 e ∧
      e.confirms check_6106e8ddad70_3.conduct = .yes ∧ e.refutes check_6106e8ddad70_3.conduct = .yes) :=
  outcomes check_6106e8ddad70_3 e
example : tests check_6106e8ddad70_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
