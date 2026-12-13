import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《本溪市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ef2aff5798c
原文节选
第九条（节选）　经批准的中心城区山体保护专项规划任何单位和个人不得擅自改变。
禁止事项正反记录核对
-/
def check_3672ba66ac04_9 : Rule :=
  ⟨"经批准的中心城区山体保护专项规划任何单位和个人", .ban, "擅自改变"⟩
theorem rule_3672ba66ac04_9 (e : Evidence) :
    (review check_3672ba66ac04_9 e = present check_3672ba66ac04_9.mode ↔ eligible check_3672ba66ac04_9 e ∧
      e.confirms check_3672ba66ac04_9.conduct = .yes ∧ e.refutes check_3672ba66ac04_9.conduct = .no) ∧
    (review check_3672ba66ac04_9 e = absent check_3672ba66ac04_9.mode ↔ eligible check_3672ba66ac04_9 e ∧
      e.confirms check_3672ba66ac04_9.conduct = .no ∧ e.refutes check_3672ba66ac04_9.conduct = .yes) ∧
    (review check_3672ba66ac04_9 e = .conflict ↔ eligible check_3672ba66ac04_9 e ∧
      e.confirms check_3672ba66ac04_9.conduct = .yes ∧ e.refutes check_3672ba66ac04_9.conduct = .yes) :=
  outcomes check_3672ba66ac04_9 e
example : tests check_3672ba66ac04_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第五条（节选）　规划确定的热源、热力站、供热管网等供热设施用地，任何单位和个人不得侵占或者擅自改变用途。
禁止事项正反记录核对
-/
def check_d01c37a854c2_5 : Rule :=
  ⟨"规划确定的热源、热力站、供热管网等供热设施用地，任何单位和个人", .ban, "侵占或者擅自改变用途"⟩
theorem rule_d01c37a854c2_5 (e : Evidence) :
    (review check_d01c37a854c2_5 e = present check_d01c37a854c2_5.mode ↔ eligible check_d01c37a854c2_5 e ∧
      e.confirms check_d01c37a854c2_5.conduct = .yes ∧ e.refutes check_d01c37a854c2_5.conduct = .no) ∧
    (review check_d01c37a854c2_5 e = absent check_d01c37a854c2_5.mode ↔ eligible check_d01c37a854c2_5 e ∧
      e.confirms check_d01c37a854c2_5.conduct = .no ∧ e.refutes check_d01c37a854c2_5.conduct = .yes) ∧
    (review check_d01c37a854c2_5 e = .conflict ↔ eligible check_d01c37a854c2_5 e ∧
      e.confirms check_d01c37a854c2_5.conduct = .yes ∧ e.refutes check_d01c37a854c2_5.conduct = .yes) :=
  outcomes check_d01c37a854c2_5 e
example : tests check_d01c37a854c2_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市城市供热管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168833dbcd1197b
原文节选
第二十一条（节选）　供热单位应当告知服务收费标准和保修时限。
应为事项正反记录核对
-/
def check_d01c37a854c2_21 : Rule :=
  ⟨"供热单位", .duty, "告知服务收费标准和保修时限"⟩
theorem rule_d01c37a854c2_21 (e : Evidence) :
    (review check_d01c37a854c2_21 e = present check_d01c37a854c2_21.mode ↔ eligible check_d01c37a854c2_21 e ∧
      e.confirms check_d01c37a854c2_21.conduct = .yes ∧ e.refutes check_d01c37a854c2_21.conduct = .no) ∧
    (review check_d01c37a854c2_21 e = absent check_d01c37a854c2_21.mode ↔ eligible check_d01c37a854c2_21 e ∧
      e.confirms check_d01c37a854c2_21.conduct = .no ∧ e.refutes check_d01c37a854c2_21.conduct = .yes) ∧
    (review check_d01c37a854c2_21 e = .conflict ↔ eligible check_d01c37a854c2_21 e ∧
      e.confirms check_d01c37a854c2_21.conduct = .yes ∧ e.refutes check_d01c37a854c2_21.conduct = .yes) :=
  outcomes check_d01c37a854c2_21 e
example : tests check_d01c37a854c2_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市城市房屋室内装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280328ba44d1
原文节选
第二十三条（节选）　保修期内发生质量问题的，装饰装修企业应当履行保修义务。
应为事项正反记录核对
-/
def check_41179af19f2f_23 : Rule :=
  ⟨"保修期内发生质量问题的，装饰装修企业", .duty, "履行保修义务"⟩
theorem rule_41179af19f2f_23 (e : Evidence) :
    (review check_41179af19f2f_23 e = present check_41179af19f2f_23.mode ↔ eligible check_41179af19f2f_23 e ∧
      e.confirms check_41179af19f2f_23.conduct = .yes ∧ e.refutes check_41179af19f2f_23.conduct = .no) ∧
    (review check_41179af19f2f_23 e = absent check_41179af19f2f_23.mode ↔ eligible check_41179af19f2f_23 e ∧
      e.confirms check_41179af19f2f_23.conduct = .no ∧ e.refutes check_41179af19f2f_23.conduct = .yes) ∧
    (review check_41179af19f2f_23 e = .conflict ↔ eligible check_41179af19f2f_23 e ∧
      e.confirms check_41179af19f2f_23.conduct = .yes ∧ e.refutes check_41179af19f2f_23.conduct = .yes) :=
  outcomes check_41179af19f2f_23 e
example : tests check_41179af19f2f_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b22753b421a0b
原文节选
第十七条（节选）　在绿地中建设绿化管理配套设施及用房的，有关部门在依法办理审批手续时，应当征求绿化行政主管部门意见。
应为事项正反记录核对
-/
def check_ccc165c7283c_17 : Rule :=
  ⟨"在绿地中建设绿化管理配套设施及用房的，有关部门在依法办理审批手续时，", .duty, "征求绿化行政主管部门意见"⟩
theorem rule_ccc165c7283c_17 (e : Evidence) :
    (review check_ccc165c7283c_17 e = present check_ccc165c7283c_17.mode ↔ eligible check_ccc165c7283c_17 e ∧
      e.confirms check_ccc165c7283c_17.conduct = .yes ∧ e.refutes check_ccc165c7283c_17.conduct = .no) ∧
    (review check_ccc165c7283c_17 e = absent check_ccc165c7283c_17.mode ↔ eligible check_ccc165c7283c_17 e ∧
      e.confirms check_ccc165c7283c_17.conduct = .no ∧ e.refutes check_ccc165c7283c_17.conduct = .yes) ∧
    (review check_ccc165c7283c_17 e = .conflict ↔ eligible check_ccc165c7283c_17 e ∧
      e.confirms check_ccc165c7283c_17.conduct = .yes ∧ e.refutes check_ccc165c7283c_17.conduct = .yes) :=
  outcomes check_ccc165c7283c_17 e
example : tests check_ccc165c7283c_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市森林资源流转条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f42891343a
原文节选
第十一条（节选）　流转给本集体经济组织以外的单位或者个人的，应当经本集体经济组织成员的村民会议三分之二以上的成员或者三分之二以上的村民代表同意。
应为事项正反记录核对
-/
def check_f68e13a011d1_11 : Rule :=
  ⟨"流转给本集体经济组织以外的单位或者个人的，", .duty, "经本集体经济组织成员的村民会议三分之二以上的成员或者三分之二以上的村民代表同意"⟩
theorem rule_f68e13a011d1_11 (e : Evidence) :
    (review check_f68e13a011d1_11 e = present check_f68e13a011d1_11.mode ↔ eligible check_f68e13a011d1_11 e ∧
      e.confirms check_f68e13a011d1_11.conduct = .yes ∧ e.refutes check_f68e13a011d1_11.conduct = .no) ∧
    (review check_f68e13a011d1_11 e = absent check_f68e13a011d1_11.mode ↔ eligible check_f68e13a011d1_11 e ∧
      e.confirms check_f68e13a011d1_11.conduct = .no ∧ e.refutes check_f68e13a011d1_11.conduct = .yes) ∧
    (review check_f68e13a011d1_11 e = .conflict ↔ eligible check_f68e13a011d1_11 e ∧
      e.confirms check_f68e13a011d1_11.conduct = .yes ∧ e.refutes check_f68e13a011d1_11.conduct = .yes) :=
  outcomes check_f68e13a011d1_11 e
example : tests check_f68e13a011d1_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第十四条（节选）　残疾人联合会和卫生、教育等行政部门应当培养各类康复专业人员，康复专业人员的职业资格评定，依法纳入相关行业职业资格评定序列。
应为事项正反记录核对
-/
def check_c08150552c65_14 : Rule :=
  ⟨"残疾人联合会和卫生、教育等行政部门", .duty, "培养各类康复专业人员，康复专业人员的职业资格评定，依法纳入相关行业职业资格评定序列"⟩
theorem rule_c08150552c65_14 (e : Evidence) :
    (review check_c08150552c65_14 e = present check_c08150552c65_14.mode ↔ eligible check_c08150552c65_14 e ∧
      e.confirms check_c08150552c65_14.conduct = .yes ∧ e.refutes check_c08150552c65_14.conduct = .no) ∧
    (review check_c08150552c65_14 e = absent check_c08150552c65_14.mode ↔ eligible check_c08150552c65_14 e ∧
      e.confirms check_c08150552c65_14.conduct = .no ∧ e.refutes check_c08150552c65_14.conduct = .yes) ∧
    (review check_c08150552c65_14 e = .conflict ↔ eligible check_c08150552c65_14 e ∧
      e.confirms check_c08150552c65_14.conduct = .yes ∧ e.refutes check_c08150552c65_14.conduct = .yes) :=
  outcomes check_c08150552c65_14 e
example : tests check_c08150552c65_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803440a44ee
原文节选
第二十三条（节选）　鼓励兴办社会福利企业及其他福利性机构，税务部门依法对福利企业给予税收优惠，有关部门应当对福利企业予以扶持。
应为事项正反记录核对
-/
def check_c08150552c65_23 : Rule :=
  ⟨"鼓励兴办社会福利企业及其他福利性机构，税务部门依法对福利企业给予税收优惠，有关部门", .duty, "对福利企业予以扶持"⟩
theorem rule_c08150552c65_23 (e : Evidence) :
    (review check_c08150552c65_23 e = present check_c08150552c65_23.mode ↔ eligible check_c08150552c65_23 e ∧
      e.confirms check_c08150552c65_23.conduct = .yes ∧ e.refutes check_c08150552c65_23.conduct = .no) ∧
    (review check_c08150552c65_23 e = absent check_c08150552c65_23.mode ↔ eligible check_c08150552c65_23 e ∧
      e.confirms check_c08150552c65_23.conduct = .no ∧ e.refutes check_c08150552c65_23.conduct = .yes) ∧
    (review check_c08150552c65_23 e = .conflict ↔ eligible check_c08150552c65_23 e ∧
      e.confirms check_c08150552c65_23.conduct = .yes ∧ e.refutes check_c08150552c65_23.conduct = .yes) :=
  outcomes check_c08150552c65_23 e
example : tests check_c08150552c65_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb2eab3c1d
原文节选
第十六条（节选）　在本市行政区域边远地区死亡的人员可以就近到外地殡仪馆火化。
可选事项正反记录核对
-/
def check_8e4aec44149c_16 : Rule :=
  ⟨"在本市行政区域边远地区死亡的人员", .choice, "就近到外地殡仪馆火化"⟩
theorem rule_8e4aec44149c_16 (e : Evidence) :
    (review check_8e4aec44149c_16 e = present check_8e4aec44149c_16.mode ↔ eligible check_8e4aec44149c_16 e ∧
      e.confirms check_8e4aec44149c_16.conduct = .yes ∧ e.refutes check_8e4aec44149c_16.conduct = .no) ∧
    (review check_8e4aec44149c_16 e = absent check_8e4aec44149c_16.mode ↔ eligible check_8e4aec44149c_16 e ∧
      e.confirms check_8e4aec44149c_16.conduct = .no ∧ e.refutes check_8e4aec44149c_16.conduct = .yes) ∧
    (review check_8e4aec44149c_16 e = .conflict ↔ eligible check_8e4aec44149c_16 e ∧
      e.confirms check_8e4aec44149c_16.conduct = .yes ∧ e.refutes check_8e4aec44149c_16.conduct = .yes) :=
  outcomes check_8e4aec44149c_16 e
example : tests check_8e4aec44149c_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《本溪市物业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859090b1868
原文节选
第二十九条（节选）　实行自助式物业管理的旧住宅区，符合规划的可由市、自治县、区人民政府投资建设物业管理用房和一定比例的经营性用房，规划建设部门应当予以支持。
应为事项正反记录核对
-/
def check_aebbb4524b01_29 : Rule :=
  ⟨"实行自助式物业管理的旧住宅区，符合规划的可由市、自治县、区人民政府投资建设物业管理用房和一定比例的经营性用房，规划建设部门", .duty, "予以支持"⟩
theorem rule_aebbb4524b01_29 (e : Evidence) :
    (review check_aebbb4524b01_29 e = present check_aebbb4524b01_29.mode ↔ eligible check_aebbb4524b01_29 e ∧
      e.confirms check_aebbb4524b01_29.conduct = .yes ∧ e.refutes check_aebbb4524b01_29.conduct = .no) ∧
    (review check_aebbb4524b01_29 e = absent check_aebbb4524b01_29.mode ↔ eligible check_aebbb4524b01_29 e ∧
      e.confirms check_aebbb4524b01_29.conduct = .no ∧ e.refutes check_aebbb4524b01_29.conduct = .yes) ∧
    (review check_aebbb4524b01_29 e = .conflict ↔ eligible check_aebbb4524b01_29 e ∧
      e.confirms check_aebbb4524b01_29.conduct = .yes ∧ e.refutes check_aebbb4524b01_29.conduct = .yes) :=
  outcomes check_aebbb4524b01_29 e
example : tests check_aebbb4524b01_29 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
