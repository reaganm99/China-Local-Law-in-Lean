import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第十二条（节选）　市、县（区）人民政府有关部门应当加强对公共服务企业运营的监督管理。
加强工作
-/
def check_10063d1d9c6d_12 : Rule := ⟨"市、县（区）人民政府有关部门", .strengthen, "对公共服务企业运营的监督管理"⟩
theorem rule_10063d1d9c6d_12 (e : Evidence) :
    review check_10063d1d9c6d_12 e = .missing ↔ gap check_10063d1d9c6d_12 e :=
  gap_iff check_10063d1d9c6d_12 e
example : tests check_10063d1d9c6d_12 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0e5da6a2688
原文节选
第四条（节选）　市、县（区）人民政府应当加强对住宅小区物业管理工作的组织领导，
加强工作
-/
def check_edf1389b5a53_4 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对住宅小区物业管理工作的组织领导"⟩
theorem rule_edf1389b5a53_4 (e : Evidence) :
    review check_edf1389b5a53_4 e = .missing ↔ gap check_edf1389b5a53_4 e :=
  gap_iff check_edf1389b5a53_4 e
example : tests check_edf1389b5a53_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第十条（节选）　镇人民政府应当组织编制村庄规划,报所在地县（区）人民政府审批。
组织活动
-/
def check_8f1c9dab5d9a_10 : Rule := ⟨"镇人民政府", .organize, "编制村庄规划,报所在地县（区）人民政府审批"⟩
theorem rule_8f1c9dab5d9a_10 (e : Evidence) :
    review check_8f1c9dab5d9a_10 e = .missing ↔ gap check_8f1c9dab5d9a_10 e :=
  gap_iff check_8f1c9dab5d9a_10 e
example : tests check_8f1c9dab5d9a_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第十五条（节选）　市、县人民政府城乡规划主管部门应当组织编制城市设计，
组织活动
-/
def check_8f1c9dab5d9a_15 : Rule := ⟨"市、县人民政府城乡规划主管部门", .organize, "编制城市设计"⟩
theorem rule_8f1c9dab5d9a_15 (e : Evidence) :
    review check_8f1c9dab5d9a_15 e = .missing ↔ gap check_8f1c9dab5d9a_15 e :=
  gap_iff check_8f1c9dab5d9a_15 e
example : tests check_8f1c9dab5d9a_15 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第二十条（节选）　市、县人民政府应当组织编制各级重点文物保护单位保护规划以及重要历史建筑、工业遗存、古树名木保护规划，
组织活动
-/
def check_8f1c9dab5d9a_20 : Rule := ⟨"市、县人民政府", .organize, "编制各级重点文物保护单位保护规划以及重要历史建筑、工业遗存、古树名木保护规划"⟩
theorem rule_8f1c9dab5d9a_20 (e : Evidence) :
    review check_8f1c9dab5d9a_20 e = .missing ↔ gap check_8f1c9dab5d9a_20 e :=
  gap_iff check_8f1c9dab5d9a_20 e
example : tests check_8f1c9dab5d9a_20 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第三条（节选）　市、县（区）人民政府应当加强排水管理工作领导，
加强工作
-/
def check_2a9b5e9f7e0f_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "排水管理工作领导"⟩
theorem rule_2a9b5e9f7e0f_3 (e : Evidence) :
    review check_2a9b5e9f7e0f_3 e = .missing ↔ gap check_2a9b5e9f7e0f_3 e :=
  gap_iff check_2a9b5e9f7e0f_3 e
example : tests check_2a9b5e9f7e0f_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第十一条（节选）　市场监督管理部门应当加强对生产、流通领域建筑装饰装修材料质量的监督管理，
加强工作
-/
def check_0ce9a52758d8_11 : Rule := ⟨"市场监督管理部门", .strengthen, "对生产、流通领域建筑装饰装修材料质量的监督管理"⟩
theorem rule_0ce9a52758d8_11 (e : Evidence) :
    review check_0ce9a52758d8_11 e = .missing ↔ gap check_0ce9a52758d8_11 e :=
  gap_iff check_0ce9a52758d8_11 e
example : tests check_0ce9a52758d8_11 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市户外广告和牌匾标识管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a3595541a98
原文节选
第四条（节选）　市、县(区)人民政府应当加强对户外广告和牌匾标识管理工作的领导。
加强工作
-/
def check_5ccb4ed885ae_4 : Rule := ⟨"市、县(区)人民政府", .strengthen, "对户外广告和牌匾标识管理工作的领导"⟩
theorem rule_5ccb4ed885ae_4 (e : Evidence) :
    review check_5ccb4ed885ae_4 e = .missing ↔ gap check_5ccb4ed885ae_4 e :=
  gap_iff check_5ccb4ed885ae_4 e
example : tests check_5ccb4ed885ae_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190819ac2a91edc
原文节选
第十五条（节选）　市、县（区）人民政府应当加强爱国卫生管理工作信息化建设，
加强工作
-/
def check_3c05686791a6_15 : Rule := ⟨"市、县（区）人民政府", .strengthen, "爱国卫生管理工作信息化建设"⟩
theorem rule_3c05686791a6_15 (e : Evidence) :
    review check_3c05686791a6_15 e = .missing ↔ gap check_3c05686791a6_15 e :=
  gap_iff check_3c05686791a6_15 e
example : tests check_3c05686791a6_15 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e306af0b451c
原文节选
第三条（节选）　市、县（区）人民政府应当加强对本行政区域内电梯安全工作的领导，
加强工作
-/
def check_daae9d32e122_3 : Rule := ⟨"市、县（区）人民政府", .strengthen, "对本行政区域内电梯安全工作的领导"⟩
theorem rule_daae9d32e122_3 (e : Evidence) :
    review check_daae9d32e122_3 e = .missing ↔ gap check_daae9d32e122_3 e :=
  gap_iff check_daae9d32e122_3 e
example : tests check_daae9d32e122_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第二十七条（节选）　市、县（区）人民政府绿化行政主管部门应当开展绿化资源调查，
开展活动
-/
def check_846c0842bf23_27 : Rule := ⟨"市、县（区）人民政府绿化行政主管部门", .conduct, "绿化资源调查"⟩
theorem rule_846c0842bf23_27 (e : Evidence) :
    review check_846c0842bf23_27 e = .missing ↔ gap check_846c0842bf23_27 e :=
  gap_iff check_846c0842bf23_27 e
example : tests check_846c0842bf23_27 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

end LocalLaw.Supplement
