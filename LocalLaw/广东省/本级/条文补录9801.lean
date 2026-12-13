import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第二十一条（节选）　省人民代表大会决定授权常务委员会审议的议案，交有关的专门委员会审议，或者委托有关工作委员会进行初步审查，提出报告，由主任会议决定提请常务委员会会议审议。
办理事项与权限核对
-/
def check_b244498400a5_21 : Rule :=
  ⟨"省人民代表大会决定授权常务委员会审议的议案，交有关的专门委员会审议，或者委托有关工作委员会进行初步审查，提出报告，", "主任会议", none, "决定提请常务委员会会议审议", false⟩
theorem rule_b244498400a5_21 (e : Evidence) :
    review check_b244498400a5_21 e = seen check_b244498400a5_21 ↔
    e.scope check_b244498400a5_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b244498400a5_21.principal = .yes ∧ e.competent check_b244498400a5_21.principal check_b244498400a5_21.act = .yes ∧
    partnerStatus check_b244498400a5_21 e = .yes ∧ e.recorded check_b244498400a5_21.act = .yes :=
  seen_iff check_b244498400a5_21 e
example : tests check_b244498400a5_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第五十八条（节选）　代表要求印发书面意见的，由秘书处作出安排。
办理事项与权限核对
-/
def check_716516e12e56_58 : Rule :=
  ⟨"代表要求印发书面意见的，", "秘书处", none, "作出安排", false⟩
theorem rule_716516e12e56_58 (e : Evidence) :
    review check_716516e12e56_58 e = seen check_716516e12e56_58 ↔
    e.scope check_716516e12e56_58.context = .yes ∧ e.linked = .yes ∧
    e.actor check_716516e12e56_58.principal = .yes ∧ e.competent check_716516e12e56_58.principal check_716516e12e56_58.act = .yes ∧
    partnerStatus check_716516e12e56_58 e = .yes ∧ e.recorded check_716516e12e56_58.act = .yes :=
  seen_iff check_716516e12e56_58 e
example : tests check_716516e12e56_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省保税区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb1f352ab0
原文节选
第五条（节选）　全省保税区综合协调管理工作，由省人民政府指定有关部门负责。
办理事项与权限核对
-/
def check_10d60a1ac5a5_5 : Rule :=
  ⟨"全省保税区综合协调管理工作，", "省人民政府", none, "指定有关部门负责", false⟩
theorem rule_10d60a1ac5a5_5 (e : Evidence) :
    review check_10d60a1ac5a5_5 e = seen check_10d60a1ac5a5_5 ↔
    e.scope check_10d60a1ac5a5_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_10d60a1ac5a5_5.principal = .yes ∧ e.competent check_10d60a1ac5a5_5.principal check_10d60a1ac5a5_5.act = .yes ∧
    partnerStatus check_10d60a1ac5a5_5 e = .yes ∧ e.recorded check_10d60a1ac5a5_5.act = .yes :=
  seen_iff check_10d60a1ac5a5_5 e
example : tests check_10d60a1ac5a5_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省全民健身条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b456e5a8c1df8
原文节选
第二十九条（节选）　在保质期内的全民健身设备需要修理、更换的，由产品经营者依照法律规定和约定负责。
办理事项与权限核对
-/
def check_38b348623363_29 : Rule :=
  ⟨"在保质期内的全民健身设备需要修理、更换的，", "产品经营者", none, "依照法律规定和约定负责", false⟩
theorem rule_38b348623363_29 (e : Evidence) :
    review check_38b348623363_29 e = seen check_38b348623363_29 ↔
    e.scope check_38b348623363_29.context = .yes ∧ e.linked = .yes ∧
    e.actor check_38b348623363_29.principal = .yes ∧ e.competent check_38b348623363_29.principal check_38b348623363_29.act = .yes ∧
    partnerStatus check_38b348623363_29 e = .yes ∧ e.recorded check_38b348623363_29.act = .yes :=
  seen_iff check_38b348623363_29 e
example : tests check_38b348623363_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019155098e3a07e0
原文节选
第二十条（节选）　台湾同胞的捐赠事务，由县级以上人民政府台湾事务主管部门负责管理和监督。
办理事项与权限核对
-/
def check_6653551a691d_20 : Rule :=
  ⟨"台湾同胞的捐赠事务，", "县级以上人民政府台湾事务主管部门", none, "负责管理和监督", false⟩
theorem rule_6653551a691d_20 (e : Evidence) :
    review check_6653551a691d_20 e = seen check_6653551a691d_20 ↔
    e.scope check_6653551a691d_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6653551a691d_20.principal = .yes ∧ e.competent check_6653551a691d_20.principal check_6653551a691d_20.act = .yes ∧
    partnerStatus check_6653551a691d_20 e = .yes ∧ e.recorded check_6653551a691d_20.act = .yes :=
  seen_iff check_6653551a691d_20 e
example : tests check_6653551a691d_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01803bf2c1af4ee2
原文节选
第四十五条（节选）　司法鉴定收费标准和管理办法由省人民政府价格主管部门会同省人民政府司法行政部门制定，并向社会公布。
会同办理事项与权限核对
-/
def check_30a0141263f9_45 : Rule :=
  ⟨"司法鉴定收费标准和管理办法", "省人民政府价格主管部门", some "省人民政府司法行政部门", "制定，并向社会公布", false⟩
theorem rule_30a0141263f9_45 (e : Evidence) :
    review check_30a0141263f9_45 e = seen check_30a0141263f9_45 ↔
    e.scope check_30a0141263f9_45.context = .yes ∧ e.linked = .yes ∧
    e.actor check_30a0141263f9_45.principal = .yes ∧ e.competent check_30a0141263f9_45.principal check_30a0141263f9_45.act = .yes ∧
    partnerStatus check_30a0141263f9_45 e = .yes ∧ e.recorded check_30a0141263f9_45.act = .yes :=
  seen_iff check_30a0141263f9_45 e
example : tests check_30a0141263f9_45 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第二条（节选）　省、设区的市的人民代表大会的代表，由下一级人民代表大会选举。
办理事项与权限核对
-/
def check_de57a38d7235_2 : Rule :=
  ⟨"省、设区的市的人民代表大会的代表，", "下一级人民代表大会", none, "选举", false⟩
theorem rule_de57a38d7235_2 (e : Evidence) :
    review check_de57a38d7235_2 e = seen check_de57a38d7235_2 ↔
    e.scope check_de57a38d7235_2.context = .yes ∧ e.linked = .yes ∧
    e.actor check_de57a38d7235_2.principal = .yes ∧ e.competent check_de57a38d7235_2.principal check_de57a38d7235_2.act = .yes ∧
    partnerStatus check_de57a38d7235_2 e = .yes ∧ e.recorded check_de57a38d7235_2.act = .yes :=
  seen_iff check_de57a38d7235_2 e
example : tests check_de57a38d7235_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第九条（节选）　正在筹备设立的乡、民族乡、镇的选举委员会的组成人员由上一级人民代表大会常务委员会任命。
办理事项与权限核对
-/
def check_de57a38d7235_9 : Rule :=
  ⟨"正在筹备设立的乡、民族乡、镇的选举委员会的组成人员", "上一级人民代表大会常务委员会", none, "任命", false⟩
theorem rule_de57a38d7235_9 (e : Evidence) :
    review check_de57a38d7235_9 e = seen check_de57a38d7235_9 ↔
    e.scope check_de57a38d7235_9.context = .yes ∧ e.linked = .yes ∧
    e.actor check_de57a38d7235_9.principal = .yes ∧ e.competent check_de57a38d7235_9.principal check_de57a38d7235_9.act = .yes ∧
    partnerStatus check_de57a38d7235_9 e = .yes ∧ e.recorded check_de57a38d7235_9.act = .yes :=
  seen_iff check_de57a38d7235_9 e
example : tests check_de57a38d7235_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第四十一条（节选）　当选代表名单由人民代表大会主席团予以公布。
办理事项与权限核对
-/
def check_de57a38d7235_41 : Rule :=
  ⟨"当选代表名单", "人民代表大会主席团", none, "予以公布", false⟩
theorem rule_de57a38d7235_41 (e : Evidence) :
    review check_de57a38d7235_41 e = seen check_de57a38d7235_41 ↔
    e.scope check_de57a38d7235_41.context = .yes ∧ e.linked = .yes ∧
    e.actor check_de57a38d7235_41.principal = .yes ∧ e.competent check_de57a38d7235_41.principal check_de57a38d7235_41.act = .yes ∧
    partnerStatus check_de57a38d7235_41 e = .yes ∧ e.recorded check_de57a38d7235_41.act = .yes :=
  seen_iff check_de57a38d7235_41 e
example : tests check_de57a38d7235_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285712141660
原文节选
第八条（节选）　中小学教师专业技术职务任职资格评定的具体工作，由县级以上教育行政部门负责。
办理事项与权限核对
-/
def check_af53c6979373_8 : Rule :=
  ⟨"中小学教师专业技术职务任职资格评定的具体工作，", "县级以上教育行政部门", none, "负责", false⟩
theorem rule_af53c6979373_8 (e : Evidence) :
    review check_af53c6979373_8 e = seen check_af53c6979373_8 ↔
    e.scope check_af53c6979373_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_af53c6979373_8.principal = .yes ∧ e.competent check_af53c6979373_8.principal check_af53c6979373_8.act = .yes ∧
    partnerStatus check_af53c6979373_8 e = .yes ∧ e.recorded check_af53c6979373_8.act = .yes :=
  seen_iff check_af53c6979373_8 e
example : tests check_af53c6979373_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第二十二条（节选）　其他取水由县级以上人民政府水行政主管部门按照省人民政府规定的审批权限审批。
办理事项与权限核对
-/
def check_f60d1610963a_22 : Rule :=
  ⟨"其他取水", "县级以上人民政府水行政主管部门", none, "按照省人民政府规定的审批权限审批", false⟩
theorem rule_f60d1610963a_22 (e : Evidence) :
    review check_f60d1610963a_22 e = seen check_f60d1610963a_22 ↔
    e.scope check_f60d1610963a_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f60d1610963a_22.principal = .yes ∧ e.competent check_f60d1610963a_22.principal check_f60d1610963a_22.act = .yes ∧
    partnerStatus check_f60d1610963a_22 e = .yes ∧ e.recorded check_f60d1610963a_22.act = .yes :=
  seen_iff check_f60d1610963a_22 e
example : tests check_f60d1610963a_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第六条（节选）　矿山安全监督员由省安监部门考核发证。
办理事项与权限核对
-/
def check_0450a1482a92_6 : Rule :=
  ⟨"矿山安全监督员", "省安监部门", none, "考核发证", false⟩
theorem rule_0450a1482a92_6 (e : Evidence) :
    review check_0450a1482a92_6 e = seen check_0450a1482a92_6 ↔
    e.scope check_0450a1482a92_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0450a1482a92_6.principal = .yes ∧ e.competent check_0450a1482a92_6.principal check_0450a1482a92_6.act = .yes ∧
    partnerStatus check_0450a1482a92_6 e = .yes ∧ e.recorded check_0450a1482a92_6.act = .yes :=
  seen_iff check_0450a1482a92_6 e
example : tests check_0450a1482a92_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841f0210173
原文节选
第二十一条（节选）　对安全工作有突出贡献的单位或个人，由县级以上安监部门给予奖励。
办理事项与权限核对
-/
def check_0450a1482a92_21 : Rule :=
  ⟨"对安全工作有突出贡献的单位或个人，", "县级以上安监部门", none, "给予奖励", false⟩
theorem rule_0450a1482a92_21 (e : Evidence) :
    review check_0450a1482a92_21 e = seen check_0450a1482a92_21 ↔
    e.scope check_0450a1482a92_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0450a1482a92_21.principal = .yes ∧ e.competent check_0450a1482a92_21.principal check_0450a1482a92_21.act = .yes ∧
    partnerStatus check_0450a1482a92_21 e = .yes ∧ e.recorded check_0450a1482a92_21.act = .yes :=
  seen_iff check_0450a1482a92_21 e
example : tests check_0450a1482a92_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168a7e7c5b209bb
原文节选
第七条（节选）　宣誓仪式由省监察委员会、省高级人民法院、省人民检察院分别组织。
办理事项与权限核对
-/
def check_d806900a1916_7 : Rule :=
  ⟨"宣誓仪式", "省监察委员会、省高级人民法院、省人民检察院", none, "分别组织", false⟩
theorem rule_d806900a1916_7 (e : Evidence) :
    review check_d806900a1916_7 e = seen check_d806900a1916_7 ↔
    e.scope check_d806900a1916_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d806900a1916_7.principal = .yes ∧ e.competent check_d806900a1916_7.principal check_d806900a1916_7.act = .yes ∧
    partnerStatus check_d806900a1916_7 e = .yes ∧ e.recorded check_d806900a1916_7.act = .yes :=
  seen_iff check_d806900a1916_7 e
example : tests check_d806900a1916_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第五十六条（节选）　用人单位少报职工工资，未足额缴纳工伤保险费，造成工伤职工享受的工伤保险待遇降低的，工伤保险待遇差额部分由用人单位向工伤职工补足。
办理事项与权限核对
-/
def check_bc79c915c2e6_56 : Rule :=
  ⟨"用人单位少报职工工资，未足额缴纳工伤保险费，造成工伤职工享受的工伤保险待遇降低的，工伤保险待遇差额部分", "用人单位", none, "向工伤职工补足", false⟩
theorem rule_bc79c915c2e6_56 (e : Evidence) :
    review check_bc79c915c2e6_56 e = seen check_bc79c915c2e6_56 ↔
    e.scope check_bc79c915c2e6_56.context = .yes ∧ e.linked = .yes ∧
    e.actor check_bc79c915c2e6_56.principal = .yes ∧ e.competent check_bc79c915c2e6_56.principal check_bc79c915c2e6_56.act = .yes ∧
    partnerStatus check_bc79c915c2e6_56 e = .yes ∧ e.recorded check_bc79c915c2e6_56.act = .yes :=
  seen_iff check_bc79c915c2e6_56 e
example : tests check_bc79c915c2e6_56 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第二十条（节选）　重大建设项目、国家和省级重大科研项目的档案，由档案行政管理部门和有关主管部门按照国家有关法律法规对项目档案进行鉴定、验收。
办理事项与权限核对
-/
def check_a0809deadbb0_20 : Rule :=
  ⟨"重大建设项目、国家和省级重大科研项目的档案，", "档案行政管理部门和有关主管部门", none, "按照国家有关法律法规对项目档案进行鉴定、验收", false⟩
theorem rule_a0809deadbb0_20 (e : Evidence) :
    review check_a0809deadbb0_20 e = seen check_a0809deadbb0_20 ↔
    e.scope check_a0809deadbb0_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a0809deadbb0_20.principal = .yes ∧ e.competent check_a0809deadbb0_20.principal check_a0809deadbb0_20.act = .yes ∧
    partnerStatus check_a0809deadbb0_20 e = .yes ∧ e.recorded check_a0809deadbb0_20.act = .yes :=
  seen_iff check_a0809deadbb0_20 e
example : tests check_a0809deadbb0_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第八条（节选）　合作区范围内鹅埠、小漠、鲘门、赤石街道有关管理机构由合作区管委会管理，依法在职权范围内以自己的名义行使职权并承担相应责任。
办理事项与权限核对
-/
def check_4b047e1ff6a9_8 : Rule :=
  ⟨"合作区范围内鹅埠、小漠、鲘门、赤石街道有关管理机构", "合作区管委会", none, "管理，依法在职权范围内以自己的名义行使职权并承担相应责任", false⟩
theorem rule_4b047e1ff6a9_8 (e : Evidence) :
    review check_4b047e1ff6a9_8 e = seen check_4b047e1ff6a9_8 ↔
    e.scope check_4b047e1ff6a9_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4b047e1ff6a9_8.principal = .yes ∧ e.competent check_4b047e1ff6a9_8.principal check_4b047e1ff6a9_8.act = .yes ∧
    partnerStatus check_4b047e1ff6a9_8 e = .yes ∧ e.recorded check_4b047e1ff6a9_8.act = .yes :=
  seen_iff check_4b047e1ff6a9_8 e
example : tests check_4b047e1ff6a9_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第十二条（节选）　省人民政府发展改革部门审批、核准的港口工程竣工验收，由省人民政府交通主管部门组织。
办理事项与权限核对
-/
def check_5cb5fa1f73a2_12 : Rule :=
  ⟨"省人民政府发展改革部门审批、核准的港口工程竣工验收，", "省人民政府交通主管部门", none, "组织", false⟩
theorem rule_5cb5fa1f73a2_12 (e : Evidence) :
    review check_5cb5fa1f73a2_12 e = seen check_5cb5fa1f73a2_12 ↔
    e.scope check_5cb5fa1f73a2_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5cb5fa1f73a2_12.principal = .yes ∧ e.competent check_5cb5fa1f73a2_12.principal check_5cb5fa1f73a2_12.act = .yes ∧
    partnerStatus check_5cb5fa1f73a2_12 e = .yes ∧ e.recorded check_5cb5fa1f73a2_12.act = .yes :=
  seen_iff check_5cb5fa1f73a2_12 e
example : tests check_5cb5fa1f73a2_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第六十条（节选）　共有物业的维修、更新、改造费用，由共有该物业的业主按照各自拥有的物业专有部分建筑面积比例分摊。
办理事项与权限核对
-/
def check_ed8512bba398_60 : Rule :=
  ⟨"共有物业的维修、更新、改造费用，", "共有该物业的业主", none, "按照各自拥有的物业专有部分建筑面积比例分摊", false⟩
theorem rule_ed8512bba398_60 (e : Evidence) :
    review check_ed8512bba398_60 e = seen check_ed8512bba398_60 ↔
    e.scope check_ed8512bba398_60.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ed8512bba398_60.principal = .yes ∧ e.competent check_ed8512bba398_60.principal check_ed8512bba398_60.act = .yes ∧
    partnerStatus check_ed8512bba398_60 e = .yes ∧ e.recorded check_ed8512bba398_60.act = .yes :=
  seen_iff check_ed8512bba398_60 e
example : tests check_ed8512bba398_60 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省特种设备安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d17a7a111b
原文节选
第六十九条（节选）　自用气体的非经营性充装行为，由充装单位所属行业的主管部门进行监督管理。
办理事项与权限核对
-/
def check_ecbb29321be5_69 : Rule :=
  ⟨"自用气体的非经营性充装行为，", "充装单位所属行业的主管部门", none, "进行监督管理", false⟩
theorem rule_ecbb29321be5_69 (e : Evidence) :
    review check_ecbb29321be5_69 e = seen check_ecbb29321be5_69 ↔
    e.scope check_ecbb29321be5_69.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ecbb29321be5_69.principal = .yes ∧ e.competent check_ecbb29321be5_69.principal check_ecbb29321be5_69.act = .yes ∧
    partnerStatus check_ecbb29321be5_69 e = .yes ∧ e.recorded check_ecbb29321be5_69.act = .yes :=
  seen_iff check_ecbb29321be5_69 e
example : tests check_ecbb29321be5_69 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第三十八条（节选）　省、市、县补充养老保险办法由省、市、县人民政府制订。
办理事项与权限核对
-/
def check_dbc68c29efae_38 : Rule :=
  ⟨"省、市、县补充养老保险办法", "省、市、县人民政府", none, "制订", false⟩
theorem rule_dbc68c29efae_38 (e : Evidence) :
    review check_dbc68c29efae_38 e = seen check_dbc68c29efae_38 ↔
    e.scope check_dbc68c29efae_38.context = .yes ∧ e.linked = .yes ∧
    e.actor check_dbc68c29efae_38.principal = .yes ∧ e.competent check_dbc68c29efae_38.principal check_dbc68c29efae_38.act = .yes ∧
    partnerStatus check_dbc68c29efae_38 e = .yes ∧ e.recorded check_dbc68c29efae_38.act = .yes :=
  seen_iff check_dbc68c29efae_38 e
example : tests check_dbc68c29efae_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第十二条（节选）　执行委员会是理事会的常设机构，主持红十字会的日常工作，向理事会负责并报告工作，其人员组成由理事会决定。
办理事项与权限核对
-/
def check_fc2036c8f60a_12 : Rule :=
  ⟨"执行委员会是理事会的常设机构，主持红十字会的日常工作，向理事会负责并报告工作，其人员组成", "理事会", none, "决定", false⟩
theorem rule_fc2036c8f60a_12 (e : Evidence) :
    review check_fc2036c8f60a_12 e = seen check_fc2036c8f60a_12 ↔
    e.scope check_fc2036c8f60a_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fc2036c8f60a_12.principal = .yes ∧ e.competent check_fc2036c8f60a_12.principal check_fc2036c8f60a_12.act = .yes ∧
    partnerStatus check_fc2036c8f60a_12 e = .yes ∧ e.recorded check_fc2036c8f60a_12.act = .yes :=
  seen_iff check_fc2036c8f60a_12 e
example : tests check_fc2036c8f60a_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193ceb82e403499
原文节选
第二十五条（节选）　因见义勇为部分丧失劳动能力的，由所在单位安排力所能及的工作。
办理事项与权限核对
-/
def check_7bee37c14c0c_25 : Rule :=
  ⟨"因见义勇为部分丧失劳动能力的，", "所在单位", none, "安排力所能及的工作", false⟩
theorem rule_7bee37c14c0c_25 (e : Evidence) :
    review check_7bee37c14c0c_25 e = seen check_7bee37c14c0c_25 ↔
    e.scope check_7bee37c14c0c_25.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7bee37c14c0c_25.principal = .yes ∧ e.competent check_7bee37c14c0c_25.principal check_7bee37c14c0c_25.act = .yes ∧
    partnerStatus check_7bee37c14c0c_25 e = .yes ∧ e.recorded check_7bee37c14c0c_25.act = .yes :=
  seen_iff check_7bee37c14c0c_25 e
example : tests check_7bee37c14c0c_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《广东省预算执行审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e49360239a
原文节选
第二十条（节选）　审计机关的预算执行情况，由上级审计机关进行审计。
办理事项与权限核对
-/
def check_25e18ebc5137_20 : Rule :=
  ⟨"审计机关的预算执行情况，", "上级审计机关", none, "进行审计", false⟩
theorem rule_25e18ebc5137_20 (e : Evidence) :
    review check_25e18ebc5137_20 e = seen check_25e18ebc5137_20 ↔
    e.scope check_25e18ebc5137_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_25e18ebc5137_20.principal = .yes ∧ e.competent check_25e18ebc5137_20.principal check_25e18ebc5137_20.act = .yes ∧
    partnerStatus check_25e18ebc5137_20 e = .yes ∧ e.recorded check_25e18ebc5137_20.act = .yes :=
  seen_iff check_25e18ebc5137_20 e
example : tests check_25e18ebc5137_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
