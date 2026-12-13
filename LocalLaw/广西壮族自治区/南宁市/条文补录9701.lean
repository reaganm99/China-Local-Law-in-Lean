import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第三条（节选）　历史文化街区和历史建筑的保护应当以铸牢中华民族共同体意识为主线，遵循政府主导、公众参与、科学规划、严格保护、分类管理、合理利用的原则，正确处理历史文化遗产保护与城乡建设、经济社会发展的关系，维护历史文化遗产的真实性、完整性和保护利用的可持续性。
应为事项正反记录核对
-/
def check_341b2698eb44_3 : Rule :=
  ⟨"历史文化街区和历史建筑的保护", .duty, "以铸牢中华民族共同体意识为主线，遵循政府主导、公众参与、科学规划、严格保护、分类管理、合理利用的原则，正确处理历史文化遗产保护与城乡建设、经济社会发展的关系，维护历史文化遗产的真实性、完整性和保护利用的可持续性"⟩
theorem rule_341b2698eb44_3 (e : Evidence) :
    (review check_341b2698eb44_3 e = present check_341b2698eb44_3.mode ↔ eligible check_341b2698eb44_3 e ∧
      e.confirms check_341b2698eb44_3.conduct = .yes ∧ e.refutes check_341b2698eb44_3.conduct = .no) ∧
    (review check_341b2698eb44_3 e = absent check_341b2698eb44_3.mode ↔ eligible check_341b2698eb44_3 e ∧
      e.confirms check_341b2698eb44_3.conduct = .no ∧ e.refutes check_341b2698eb44_3.conduct = .yes) ∧
    (review check_341b2698eb44_3 e = .conflict ↔ eligible check_341b2698eb44_3 e ∧
      e.confirms check_341b2698eb44_3.conduct = .yes ∧ e.refutes check_341b2698eb44_3.conduct = .yes) :=
  outcomes check_341b2698eb44_3 e
example : tests check_341b2698eb44_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b683013dd29a1
原文节选
第二十一条（节选）　涉及新建、扩建基础设施和公共服务设施的，可以与新建、扩建建设工程规划许可一并作出审查决定。
可选事项正反记录核对
-/
def check_341b2698eb44_21 : Rule :=
  ⟨"涉及新建、扩建基础设施和公共服务设施的，", .choice, "与新建、扩建建设工程规划许可一并作出审查决定"⟩
theorem rule_341b2698eb44_21 (e : Evidence) :
    (review check_341b2698eb44_21 e = present check_341b2698eb44_21.mode ↔ eligible check_341b2698eb44_21 e ∧
      e.confirms check_341b2698eb44_21.conduct = .yes ∧ e.refutes check_341b2698eb44_21.conduct = .no) ∧
    (review check_341b2698eb44_21 e = absent check_341b2698eb44_21.mode ↔ eligible check_341b2698eb44_21 e ∧
      e.confirms check_341b2698eb44_21.conduct = .no ∧ e.refutes check_341b2698eb44_21.conduct = .yes) ∧
    (review check_341b2698eb44_21 e = .conflict ↔ eligible check_341b2698eb44_21 e ∧
      e.confirms check_341b2698eb44_21.conduct = .yes ∧ e.refutes check_341b2698eb44_21.conduct = .yes) :=
  outcomes check_341b2698eb44_21 e
example : tests check_341b2698eb44_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f5324aa3e135e
原文节选
第八条（节选）　配套建设的排水与污水处理设施应当与主体工程同时规划设计、同时施工、同时验收投入使用。
应为事项正反记录核对
-/
def check_67da9d6cf326_8 : Rule :=
  ⟨"配套建设的排水与污水处理设施", .duty, "与主体工程同时规划设计、同时施工、同时验收投入使用"⟩
theorem rule_67da9d6cf326_8 (e : Evidence) :
    (review check_67da9d6cf326_8 e = present check_67da9d6cf326_8.mode ↔ eligible check_67da9d6cf326_8 e ∧
      e.confirms check_67da9d6cf326_8.conduct = .yes ∧ e.refutes check_67da9d6cf326_8.conduct = .no) ∧
    (review check_67da9d6cf326_8 e = absent check_67da9d6cf326_8.mode ↔ eligible check_67da9d6cf326_8 e ∧
      e.confirms check_67da9d6cf326_8.conduct = .no ∧ e.refutes check_67da9d6cf326_8.conduct = .yes) ∧
    (review check_67da9d6cf326_8 e = .conflict ↔ eligible check_67da9d6cf326_8 e ∧
      e.confirms check_67da9d6cf326_8.conduct = .yes ∧ e.refutes check_67da9d6cf326_8.conduct = .yes) :=
  outcomes check_67da9d6cf326_8 e
example : tests check_67da9d6cf326_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018b07ebfb7c675b
原文节选
第四条（节选）　工会、共产主义青年团、妇女联合会、文学艺术界联合会、科学技术协会、工商业联合会、残疾人联合会、红十字会等有关人民团体和其他组织，应当发挥各自优势，在各自的工作范围内做好志愿服务工作。
应为事项正反记录核对
-/
def check_7f8e15064049_4 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、文学艺术界联合会、科学技术协会、工商业联合会、残疾人联合会、红十字会等有关人民团体和其他组织，", .duty, "发挥各自优势，在各自的工作范围内做好志愿服务工作"⟩
theorem rule_7f8e15064049_4 (e : Evidence) :
    (review check_7f8e15064049_4 e = present check_7f8e15064049_4.mode ↔ eligible check_7f8e15064049_4 e ∧
      e.confirms check_7f8e15064049_4.conduct = .yes ∧ e.refutes check_7f8e15064049_4.conduct = .no) ∧
    (review check_7f8e15064049_4 e = absent check_7f8e15064049_4.mode ↔ eligible check_7f8e15064049_4 e ∧
      e.confirms check_7f8e15064049_4.conduct = .no ∧ e.refutes check_7f8e15064049_4.conduct = .yes) ∧
    (review check_7f8e15064049_4 e = .conflict ↔ eligible check_7f8e15064049_4 e ∧
      e.confirms check_7f8e15064049_4.conduct = .yes ∧ e.refutes check_7f8e15064049_4.conduct = .yes) :=
  outcomes check_7f8e15064049_4 e
example : tests check_7f8e15064049_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbdd3a4390c7e
原文节选
第八条（节选）　火葬区内，死亡人员的遗体应由当地殡葬服务单位收运，其他单位和个人不得从事遗体收运活动。
禁止事项正反记录核对
-/
def check_cb2c1575f409_8 : Rule :=
  ⟨"火葬区内，死亡人员的遗体应由当地殡葬服务单位收运，其他单位和个人", .ban, "从事遗体收运活动"⟩
theorem rule_cb2c1575f409_8 (e : Evidence) :
    (review check_cb2c1575f409_8 e = present check_cb2c1575f409_8.mode ↔ eligible check_cb2c1575f409_8 e ∧
      e.confirms check_cb2c1575f409_8.conduct = .yes ∧ e.refutes check_cb2c1575f409_8.conduct = .no) ∧
    (review check_cb2c1575f409_8 e = absent check_cb2c1575f409_8.mode ↔ eligible check_cb2c1575f409_8 e ∧
      e.confirms check_cb2c1575f409_8.conduct = .no ∧ e.refutes check_cb2c1575f409_8.conduct = .yes) ∧
    (review check_cb2c1575f409_8 e = .conflict ↔ eligible check_cb2c1575f409_8 e ∧
      e.confirms check_cb2c1575f409_8.conduct = .yes ∧ e.refutes check_cb2c1575f409_8.conduct = .yes) :=
  outcomes check_cb2c1575f409_8 e
example : tests check_cb2c1575f409_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市水土保持若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817a8aaffb017a8e5c5ee4039a
原文节选
第十二条（节选）　区域评估报告有效期内，区域内开挖建筑土石方总量增加30%以上的，园区管理机构应当补充或者修改区域评估报告，报原审批机关审批。
应为事项正反记录核对
-/
def check_760497c8118b_12 : Rule :=
  ⟨"区域评估报告有效期内，区域内开挖建筑土石方总量增加30%以上的，园区管理机构", .duty, "补充或者修改区域评估报告，报原审批机关审批"⟩
theorem rule_760497c8118b_12 (e : Evidence) :
    (review check_760497c8118b_12 e = present check_760497c8118b_12.mode ↔ eligible check_760497c8118b_12 e ∧
      e.confirms check_760497c8118b_12.conduct = .yes ∧ e.refutes check_760497c8118b_12.conduct = .no) ∧
    (review check_760497c8118b_12 e = absent check_760497c8118b_12.mode ↔ eligible check_760497c8118b_12 e ∧
      e.confirms check_760497c8118b_12.conduct = .no ∧ e.refutes check_760497c8118b_12.conduct = .yes) ∧
    (review check_760497c8118b_12 e = .conflict ↔ eligible check_760497c8118b_12 e ∧
      e.confirms check_760497c8118b_12.conduct = .yes ∧ e.refutes check_760497c8118b_12.conduct = .yes) :=
  outcomes check_760497c8118b_12 e
example : tests check_760497c8118b_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市水库管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baeffbcc32ca4
原文节选
第二十二条（节选）　水库在死水位以上时，水库管理机构应当保障生活和农业生产用水。
应为事项正反记录核对
-/
def check_1577178cee66_22 : Rule :=
  ⟨"水库在死水位以上时，水库管理机构", .duty, "保障生活和农业生产用水"⟩
theorem rule_1577178cee66_22 (e : Evidence) :
    (review check_1577178cee66_22 e = present check_1577178cee66_22.mode ↔ eligible check_1577178cee66_22 e ∧
      e.confirms check_1577178cee66_22.conduct = .yes ∧ e.refutes check_1577178cee66_22.conduct = .no) ∧
    (review check_1577178cee66_22 e = absent check_1577178cee66_22.mode ↔ eligible check_1577178cee66_22 e ∧
      e.confirms check_1577178cee66_22.conduct = .no ∧ e.refutes check_1577178cee66_22.conduct = .yes) ∧
    (review check_1577178cee66_22 e = .conflict ↔ eligible check_1577178cee66_22 e ∧
      e.confirms check_1577178cee66_22.conduct = .yes ∧ e.refutes check_1577178cee66_22.conduct = .yes) :=
  outcomes check_1577178cee66_22 e
example : tests check_1577178cee66_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018b07dd185c1697
原文节选
第十四条（节选）　工会、共产主义青年团、妇女联合会等人民团体应当结合自身特点组织开展健康教育，针对职工、青少年、妇女儿童等群体关注的健康问题，普及健康知识和理念。
应为事项正反记录核对
-/
def check_5c3f6b84805c_14 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会等人民团体", .duty, "结合自身特点组织开展健康教育，针对职工、青少年、妇女儿童等群体关注的健康问题，普及健康知识和理念"⟩
theorem rule_5c3f6b84805c_14 (e : Evidence) :
    (review check_5c3f6b84805c_14 e = present check_5c3f6b84805c_14.mode ↔ eligible check_5c3f6b84805c_14 e ∧
      e.confirms check_5c3f6b84805c_14.conduct = .yes ∧ e.refutes check_5c3f6b84805c_14.conduct = .no) ∧
    (review check_5c3f6b84805c_14 e = absent check_5c3f6b84805c_14.mode ↔ eligible check_5c3f6b84805c_14 e ∧
      e.confirms check_5c3f6b84805c_14.conduct = .no ∧ e.refutes check_5c3f6b84805c_14.conduct = .yes) ∧
    (review check_5c3f6b84805c_14 e = .conflict ↔ eligible check_5c3f6b84805c_14 e ∧
      e.confirms check_5c3f6b84805c_14.conduct = .yes ∧ e.refutes check_5c3f6b84805c_14.conduct = .yes) :=
  outcomes check_5c3f6b84805c_14 e
example : tests check_5c3f6b84805c_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市特种行业治安管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01929e1248c54ae6
原文节选
第十三条（节选）　开锁业经营者提供开锁服务应当确认委托人身份，按照有关规定填写开锁服务记录单。
应为事项正反记录核对
-/
def check_18dd069506f0_13 : Rule :=
  ⟨"开锁业经营者提供开锁服务", .duty, "确认委托人身份，按照有关规定填写开锁服务记录单"⟩
theorem rule_18dd069506f0_13 (e : Evidence) :
    (review check_18dd069506f0_13 e = present check_18dd069506f0_13.mode ↔ eligible check_18dd069506f0_13 e ∧
      e.confirms check_18dd069506f0_13.conduct = .yes ∧ e.refutes check_18dd069506f0_13.conduct = .no) ∧
    (review check_18dd069506f0_13 e = absent check_18dd069506f0_13.mode ↔ eligible check_18dd069506f0_13 e ∧
      e.confirms check_18dd069506f0_13.conduct = .no ∧ e.refutes check_18dd069506f0_13.conduct = .yes) ∧
    (review check_18dd069506f0_13 e = .conflict ↔ eligible check_18dd069506f0_13 e ∧
      e.confirms check_18dd069506f0_13.conduct = .yes ∧ e.refutes check_18dd069506f0_13.conduct = .yes) :=
  outcomes check_18dd069506f0_13 e
example : tests check_18dd069506f0_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市环境噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baeebb22b131e
原文节选
第二十一条（节选）　生态环境主管部门应当在施工阶段对上述申报登记内容进行核实。
应为事项正反记录核对
-/
def check_19822b9404c3_21 : Rule :=
  ⟨"生态环境主管部门", .duty, "在施工阶段对上述申报登记内容进行核实"⟩
theorem rule_19822b9404c3_21 (e : Evidence) :
    (review check_19822b9404c3_21 e = present check_19822b9404c3_21.mode ↔ eligible check_19822b9404c3_21 e ∧
      e.confirms check_19822b9404c3_21.conduct = .yes ∧ e.refutes check_19822b9404c3_21.conduct = .no) ∧
    (review check_19822b9404c3_21 e = absent check_19822b9404c3_21.mode ↔ eligible check_19822b9404c3_21 e ∧
      e.confirms check_19822b9404c3_21.conduct = .no ∧ e.refutes check_19822b9404c3_21.conduct = .yes) ∧
    (review check_19822b9404c3_21 e = .conflict ↔ eligible check_19822b9404c3_21 e ∧
      e.confirms check_19822b9404c3_21.conduct = .yes ∧ e.refutes check_19822b9404c3_21.conduct = .yes) :=
  outcomes check_19822b9404c3_21 e
example : tests check_19822b9404c3_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《南宁市西津国家湿地公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa3e0017baf04d26032cf
原文节选
第二十五条（节选）　开发利用湿地的人文历史风貌资源应当以参观、游览和科学考察等为主，限制将其用作商业活动。
应为事项正反记录核对
-/
def check_c5f3aacb4d97_25 : Rule :=
  ⟨"开发利用湿地的人文历史风貌资源", .duty, "以参观、游览和科学考察等为主，限制将其用作商业活动"⟩
theorem rule_c5f3aacb4d97_25 (e : Evidence) :
    (review check_c5f3aacb4d97_25 e = present check_c5f3aacb4d97_25.mode ↔ eligible check_c5f3aacb4d97_25 e ∧
      e.confirms check_c5f3aacb4d97_25.conduct = .yes ∧ e.refutes check_c5f3aacb4d97_25.conduct = .no) ∧
    (review check_c5f3aacb4d97_25 e = absent check_c5f3aacb4d97_25.mode ↔ eligible check_c5f3aacb4d97_25 e ∧
      e.confirms check_c5f3aacb4d97_25.conduct = .no ∧ e.refutes check_c5f3aacb4d97_25.conduct = .yes) ∧
    (review check_c5f3aacb4d97_25 e = .conflict ↔ eligible check_c5f3aacb4d97_25 e ∧
      e.confirms check_c5f3aacb4d97_25.conduct = .yes ∧ e.refutes check_c5f3aacb4d97_25.conduct = .yes) :=
  outcomes check_c5f3aacb4d97_25 e
example : tests check_c5f3aacb4d97_25 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
