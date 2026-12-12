import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《甘肃省专利条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01853c9c18d045d8
原文节选
第十条（节选）　企业事业单位研究开发经费和符合条件的运用专利所得，按照国家有关规定享受税收优惠政策。
单类引用要求核对
-/
def check_a8fc664d59d5_10 : Rule :=
  ⟨"企业事业单位研究开发经费和符合条件的运用专利所得，", "按照国家有关规定", .national, none, "享受税收优惠政策"⟩
theorem rule_a8fc664d59d5_10 (e : Evidence) :
    review check_a8fc664d59d5_10 e = .conforms ↔ aligned check_a8fc664d59d5_10 e :=
  aligned_iff check_a8fc664d59d5_10 e
example : tests check_a8fc664d59d5_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省会计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184645f83cd5b14
原文节选
第十一条（节选）　总会计师的设置、任职资格、任免程序等，依照法律、行政法规的规定执行。
两类引用要求核对
-/
def check_e3ba323f7c05_11 : Rule :=
  ⟨"总会计师的设置、任职资格、任免程序等，", "依照法律、行政法规的规定", .laws, (some .administrative), "执行"⟩
theorem rule_e3ba323f7c05_11 (e : Evidence) :
    review check_e3ba323f7c05_11 e = .conforms ↔ aligned check_e3ba323f7c05_11 e :=
  aligned_iff check_e3ba323f7c05_11 e
example : tests check_e3ba323f7c05_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca0117af65f0e
原文节选
第十一条（节选）　县级以上人民政府及其有关部门对在发展全民健身事业中做出突出贡献的组织和个人，按照国家有关规定给予表彰、奖励。
单类引用要求核对
-/
def check_646e60b1800d_11 : Rule :=
  ⟨"县级以上人民政府及其有关部门对在发展全民健身事业中做出突出贡献的组织和个人，", "按照国家有关规定", .national, none, "给予表彰、奖励"⟩
theorem rule_646e60b1800d_11 (e : Evidence) :
    review check_646e60b1800d_11 e = .conforms ↔ aligned check_646e60b1800d_11 e :=
  aligned_iff check_646e60b1800d_11 e
example : tests check_646e60b1800d_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2bd976d83c2c
原文节选
第二十七条（节选）　公共图书馆提供文献信息复制、文本打印、即时付费数据库检索、科技查新、参考咨询等与其功能相配套的服务，可以按照国家和本省有关规定，报经县级以上人民政府有关部门批准，收取适当费用。
两类引用要求核对
-/
def check_096982c4a34c_27 : Rule :=
  ⟨"公共图书馆提供文献信息复制、文本打印、即时付费数据库检索、科技查新、参考咨询等与其功能相配套的服务，可以", "按照国家和本省有关规定", .national, (some .provincial), "报经县级以上人民政府有关部门批准，收取适当费用"⟩
theorem rule_096982c4a34c_27 (e : Evidence) :
    review check_096982c4a34c_27 e = .conforms ↔ aligned check_096982c4a34c_27 e :=
  aligned_iff check_096982c4a34c_27 e
example : tests check_096982c4a34c_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第二十二条（节选）　对通过农机鉴定的产品，由农业机械鉴定机构按照国家有关规定予以公布，颁发农业机械鉴定证书。
单类引用要求核对
-/
def check_34baffc9cf3a_22 : Rule :=
  ⟨"对通过农机鉴定的产品，由农业机械鉴定机构", "按照国家有关规定", .national, none, "予以公布，颁发农业机械鉴定证书"⟩
theorem rule_34baffc9cf3a_22 (e : Evidence) :
    review check_34baffc9cf3a_22 e = .conforms ↔ aligned check_34baffc9cf3a_22 e :=
  aligned_iff check_34baffc9cf3a_22 e
example : tests check_34baffc9cf3a_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0184643b963c13dc
原文节选
第三十三条（节选）　拖拉机、联合收割机驾驶人应当按照国家规定，经考试合格后，取得相应类别的驾驶证。
单类引用要求核对
-/
def check_34baffc9cf3a_33 : Rule :=
  ⟨"拖拉机、联合收割机驾驶人应当", "按照国家规定", .national, none, "经考试合格后，取得相应类别的驾驶证"⟩
theorem rule_34baffc9cf3a_33 (e : Evidence) :
    review check_34baffc9cf3a_33 e = .conforms ↔ aligned check_34baffc9cf3a_33 e :=
  aligned_iff check_34baffc9cf3a_33 e
example : tests check_34baffc9cf3a_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de015906c2756
原文节选
第四十三条（节选）　省人民政府农业农村主管部门按照国家规定确认官方兽医资格人员并公布；
单类引用要求核对
-/
def check_d2738782f38e_43 : Rule :=
  ⟨"省人民政府农业农村主管部门", "按照国家规定", .national, none, "确认官方兽医资格人员并公布"⟩
theorem rule_d2738782f38e_43 (e : Evidence) :
    review check_d2738782f38e_43 e = .conforms ↔ aligned check_d2738782f38e_43 e :=
  aligned_iff check_d2738782f38e_43 e
example : tests check_d2738782f38e_43 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第二十条（节选）　宗教院校实行特定的教师资格认定、职称评审聘任和学生学位授予制度，具体事宜按照国家有关规定执行。
单类引用要求核对
-/
def check_4bc68c1b298e_20 : Rule :=
  ⟨"宗教院校实行特定的教师资格认定、职称评审聘任和学生学位授予制度，具体事宜", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_4bc68c1b298e_20 (e : Evidence) :
    review check_4bc68c1b298e_20 e = .conforms ↔ aligned check_4bc68c1b298e_20 e :=
  aligned_iff check_4bc68c1b298e_20 e
example : tests check_4bc68c1b298e_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第五十九条（节选）　宗教团体、宗教院校和寺观教堂按照国家有关规定可以编印、发送的宗教内部资料性出版物，应当经省宗教事务部门批准后，向省负责出版管理的部门申请核发准印证。
单类引用要求核对
-/
def check_4bc68c1b298e_59 : Rule :=
  ⟨"宗教团体、宗教院校和寺观教堂", "按照国家有关规定", .national, none, "可以编印、发送的宗教内部资料性出版物，应当经省宗教事务部门批准后，向省负责出版管理的部门申请核发准印证"⟩
theorem rule_4bc68c1b298e_59 (e : Evidence) :
    review check_4bc68c1b298e_59 e = .conforms ↔ aligned check_4bc68c1b298e_59 e :=
  aligned_iff check_4bc68c1b298e_59 e
example : tests check_4bc68c1b298e_59 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第六十一条（节选）　超出个人自用、合理数量的宗教类出版物及印刷品进境，或者以其他方式进口宗教类出版物及印刷品，应当按照国家有关规定办理。
单类引用要求核对
-/
def check_4bc68c1b298e_61 : Rule :=
  ⟨"超出个人自用、合理数量的宗教类出版物及印刷品进境，或者以其他方式进口宗教类出版物及印刷品，应当", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_4bc68c1b298e_61 (e : Evidence) :
    review check_4bc68c1b298e_61 e = .conforms ↔ aligned check_4bc68c1b298e_61 e :=
  aligned_iff check_4bc68c1b298e_61 e
example : tests check_4bc68c1b298e_61 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省宗教事务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a521d10b3044c
原文节选
第七十条（节选）　宗教团体、宗教院校、宗教活动场所可以按照国家有关规定接受境内外组织和个人的捐赠，用于与其宗旨相符的活动。
单类引用要求核对
-/
def check_4bc68c1b298e_70 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所可以", "按照国家有关规定", .national, none, "接受境内外组织和个人的捐赠，用于与其宗旨相符的活动"⟩
theorem rule_4bc68c1b298e_70 (e : Evidence) :
    review check_4bc68c1b298e_70 e = .conforms ↔ aligned check_4bc68c1b298e_70 e :=
  aligned_iff check_4bc68c1b298e_70 e
example : tests check_4bc68c1b298e_70 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d6b009d72fe
原文节选
第二条（节选）　本省地方各级人民代表大会代表（以下简称代表）依照法律规定选举产生，是本省地方各级国家权力机关组成人员。
单类引用要求核对
-/
def check_261e897a005c_2 : Rule :=
  ⟨"本省地方各级人民代表大会代表（以下简称代表）", "依照法律规定", .laws, none, "选举产生，是本省地方各级国家权力机关组成人员"⟩
theorem rule_261e897a005c_2 (e : Evidence) :
    review check_261e897a005c_2 e = .conforms ↔ aligned check_261e897a005c_2 e :=
  aligned_iff check_261e897a005c_2 e
example : tests check_261e897a005c_2 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de106506c2ae6
原文节选
第六条（节选）　本省按照国家规定建立国土空间规划体系。
单类引用要求核对
-/
def check_b31370d62281_6 : Rule :=
  ⟨"本省", "按照国家规定", .national, none, "建立国土空间规划体系"⟩
theorem rule_b31370d62281_6 (e : Evidence) :
    review check_b31370d62281_6 e = .conforms ↔ aligned check_b31370d62281_6 e :=
  aligned_iff check_b31370d62281_6 e
example : tests check_b31370d62281_6 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846444a6357a38
原文节选
第四条（节选）　工会依照法律规定通过职工代表大会等形式，保障职工民主权利。
单类引用要求核对
-/
def check_78619d819541_4 : Rule :=
  ⟨"工会", "依照法律规定", .laws, none, "通过职工代表大会等形式，保障职工民主权利"⟩
theorem rule_78619d819541_4 (e : Evidence) :
    review check_78619d819541_4 e = .conforms ↔ aligned check_78619d819541_4 e :=
  aligned_iff check_78619d819541_4 e
example : tests check_78619d819541_4 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818179b8ad410179c00f74c70152
原文节选
第十一条（节选）　按照国家规定，对在造林绿化、森林保护、森林经营管理、治沙造林、义务植树以及林业科学研究等方面成绩显著的组织或者个人，给予表彰、奖励。
单类引用要求核对
-/
def check_f705b04fed9c_11 : Rule :=
  ⟨"", "按照国家规定", .national, none, "对在造林绿化、森林保护、森林经营管理、治沙造林、义务植树以及林业科学研究等方面成绩显著的组织或者个人，给予表彰、奖励"⟩
theorem rule_f705b04fed9c_11 (e : Evidence) :
    review check_f705b04fed9c_11 e = .conforms ↔ aligned check_f705b04fed9c_11 e :=
  aligned_iff check_f705b04fed9c_11 e
example : tests check_f705b04fed9c_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d6d73865
原文节选
第三条（节选）　突发事件的等级和分级标准按照国家有关规定执行。
单类引用要求核对
-/
def check_3d2631f4608e_3 : Rule :=
  ⟨"突发事件的等级和分级标准", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_3d2631f4608e_3 (e : Evidence) :
    review check_3d2631f4608e_3 e = .conforms ↔ aligned check_3d2631f4608e_3 e :=
  aligned_iff check_3d2631f4608e_3 e
example : tests check_3d2631f4608e_3 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92ddac017c96209d290419
原文节选
第三十三条（节选）　各级人民政府应当为自主创业人员在经营场地方面提供方便，有条件的地方可以建立创业园区或者创业孵化基地，提供创业孵化服务、房租补贴和融资等政策扶持，并按照国家和本省有关规定减免相关税、费。
两类引用要求核对
-/
def check_dfe0c77d9a1e_33 : Rule :=
  ⟨"各级人民政府应当为自主创业人员在经营场地方面提供方便，有条件的地方可以建立创业园区或者创业孵化基地，提供创业孵化服务、房租补贴和融资等政策扶持，并", "按照国家和本省有关规定", .national, (some .provincial), "减免相关税、费"⟩
theorem rule_dfe0c77d9a1e_33 (e : Evidence) :
    review check_dfe0c77d9a1e_33 e = .conforms ↔ aligned check_dfe0c77d9a1e_33 e :=
  aligned_iff check_dfe0c77d9a1e_33 e
example : tests check_dfe0c77d9a1e_33 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b69d08e285d0e
原文节选
第六十八条（节选）　承担平安建设协调职责的机构或者有关部门应当按照国家和本省规定，对在平安建设工作中成绩显著的单位、组织和个人给予表彰、奖励。
两类引用要求核对
-/
def check_977271dc10d2_68 : Rule :=
  ⟨"承担平安建设协调职责的机构或者有关部门应当", "按照国家和本省规定", .national, (some .provincial), "对在平安建设工作中成绩显著的单位、组织和个人给予表彰、奖励"⟩
theorem rule_977271dc10d2_68 (e : Evidence) :
    review check_977271dc10d2_68 e = .conforms ↔ aligned check_977271dc10d2_68 e :=
  aligned_iff check_977271dc10d2_68 e
example : tests check_977271dc10d2_68 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fb983b3c86
原文节选
第十六条（节选）　广播电台、电视台和广播电视传输覆盖网应当按照国家有关规定，完整转播或者传输中央和省广播电视第一套节目。
单类引用要求核对
-/
def check_f2d1f22e0c42_16 : Rule :=
  ⟨"广播电台、电视台和广播电视传输覆盖网应当", "按照国家有关规定", .national, none, "完整转播或者传输中央和省广播电视第一套节目"⟩
theorem rule_f2d1f22e0c42_16 (e : Evidence) :
    review check_f2d1f22e0c42_16 e = .conforms ↔ aligned check_f2d1f22e0c42_16 e :=
  aligned_iff check_f2d1f22e0c42_16 e
example : tests check_f2d1f22e0c42_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c8f1149ba0cd4
原文节选
第十二条（节选）　专业技术人员执业资格注册管理，按照国家有关规定执行。
单类引用要求核对
-/
def check_87475d177329_12 : Rule :=
  ⟨"专业技术人员执业资格注册管理，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_87475d177329_12 (e : Evidence) :
    review check_87475d177329_12 e = .conforms ↔ aligned check_87475d177329_12 e :=
  aligned_iff check_87475d177329_12 e
example : tests check_87475d177329_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017ddfd889882657
原文节选
第二十条（节选）　经认定登记的技术合同，法人和非法人组织可以按照国家和本省有关规定，从所取得的技术交易净收入中提取一定比例作为奖励和报酬，给予技术成果完成人和为成果转化做出重要贡献的人员。
两类引用要求核对
-/
def check_ee87960ac23f_20 : Rule :=
  ⟨"经认定登记的技术合同，法人和非法人组织可以", "按照国家和本省有关规定", .national, (some .provincial), "从所取得的技术交易净收入中提取一定比例作为奖励和报酬，给予技术成果完成人和为成果转化做出重要贡献的人员"⟩
theorem rule_ee87960ac23f_20 (e : Evidence) :
    review check_ee87960ac23f_20 e = .conforms ↔ aligned check_ee87960ac23f_20 e :=
  aligned_iff check_ee87960ac23f_20 e
example : tests check_ee87960ac23f_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省查处生产销售假冒伪劣商品行为条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171a62cc93e0a12
原文节选
第十六条（节选）　检验费和样品损耗费由送检的市场监督管理部门在办案经费中列支或者按照国家有关规定开支。
单类引用要求核对
-/
def check_bcf33b333e4e_16 : Rule :=
  ⟨"检验费和样品损耗费由送检的市场监督管理部门在办案经费中列支或者", "按照国家有关规定", .national, none, "开支"⟩
theorem rule_bcf33b333e4e_16 (e : Evidence) :
    review check_bcf33b333e4e_16 e = .conforms ↔ aligned check_bcf33b333e4e_16 e :=
  aligned_iff check_bcf33b333e4e_16 e
example : tests check_bcf33b333e4e_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第十四条（节选）　档案馆的设立、变更和管理按照国家有关规定执行。
单类引用要求核对
-/
def check_bc9a48e43f00_14 : Rule :=
  ⟨"档案馆的设立、变更和管理", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_bc9a48e43f00_14 (e : Evidence) :
    review check_bc9a48e43f00_14 e = .conforms ↔ aligned check_bc9a48e43f00_14 e :=
  aligned_iff check_bc9a48e43f00_14 e
example : tests check_bc9a48e43f00_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省档案条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184643424c279d1
原文节选
第四十四条（节选）　档案馆按照国家有关规定，建立健全档案数字资源检测、备份、迁移、恢复等工作机制，对档案数字资源进行异质、异地备份，确保长期保存和安全可用。
单类引用要求核对
-/
def check_bc9a48e43f00_44 : Rule :=
  ⟨"档案馆", "按照国家有关规定", .national, none, "建立健全档案数字资源检测、备份、迁移、恢复等工作机制，对档案数字资源进行异质、异地备份，确保长期保存和安全可用"⟩
theorem rule_bc9a48e43f00_44 (e : Evidence) :
    review check_bc9a48e43f00_44 e = .conforms ↔ aligned check_bc9a48e43f00_44 e :=
  aligned_iff check_bc9a48e43f00_44 e
example : tests check_bc9a48e43f00_44 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第八条（节选）　县级以上人民政府和有关部门对在社会主义现代化建设中做出显著成绩的残疾人，对维护残疾人合法权益、发展残疾人事业、为残疾人服务做出显著成绩的单位和个人，按照国家有关规定给予表彰和奖励。
单类引用要求核对
-/
def check_f9605f80d088_8 : Rule :=
  ⟨"县级以上人民政府和有关部门对在社会主义现代化建设中做出显著成绩的残疾人，对维护残疾人合法权益、发展残疾人事业、为残疾人服务做出显著成绩的单位和个人，", "按照国家有关规定", .national, none, "给予表彰和奖励"⟩
theorem rule_f9605f80d088_8 (e : Evidence) :
    review check_f9605f80d088_8 e = .conforms ↔ aligned check_f9605f80d088_8 e :=
  aligned_iff check_f9605f80d088_8 e
example : tests check_f9605f80d088_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181b23a7847755a
原文节选
第十五条（节选）　有关无障碍环境建设，依照国家和本省有关规定执行。
两类引用要求核对
-/
def check_f9605f80d088_15 : Rule :=
  ⟨"有关无障碍环境建设，", "依照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_f9605f80d088_15 (e : Evidence) :
    review check_f9605f80d088_15 e = .conforms ↔ aligned check_f9605f80d088_15 e :=
  aligned_iff check_f9605f80d088_15 e
example : tests check_f9605f80d088_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省民兵预备役工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcc5083dbc
原文节选
第七条（节选）　预备役部队按照国家和本省有关规定，负责组建区域内所属预备役人员的编组、教育、训练和管理等工作。
两类引用要求核对
-/
def check_42a50e4b00ba_7 : Rule :=
  ⟨"预备役部队", "按照国家和本省有关规定", .national, (some .provincial), "负责组建区域内所属预备役人员的编组、教育、训练和管理等工作"⟩
theorem rule_42a50e4b00ba_7 (e : Evidence) :
    review check_42a50e4b00ba_7 e = .conforms ↔ aligned check_42a50e4b00ba_7 e :=
  aligned_iff check_42a50e4b00ba_7 e
example : tests check_42a50e4b00ba_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省水利工程设施管理保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181b2403e65548e
原文节选
第十五条（节选）　水利工程设施管理和保护范围与公路建筑控制区、河道管理范围、铁路线路安全保护区或者石油、电力以及其他重要设施保护区重叠的，由县级以上人民政府组织有关部门依照法律、行政法规的规定协商划定并公告。
两类引用要求核对
-/
def check_a3309b8c371f_15 : Rule :=
  ⟨"水利工程设施管理和保护范围与公路建筑控制区、河道管理范围、铁路线路安全保护区或者石油、电力以及其他重要设施保护区重叠的，由县级以上人民政府组织有关部门", "依照法律、行政法规的规定", .laws, (some .administrative), "协商划定并公告"⟩
theorem rule_a3309b8c371f_15 (e : Evidence) :
    review check_a3309b8c371f_15 e = .conforms ↔ aligned check_a3309b8c371f_15 e :=
  aligned_iff check_a3309b8c371f_15 e
example : tests check_a3309b8c371f_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省水路交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cf939b7a62abb
原文节选
第七条（节选）　航道技术等级的划分、批准、备案，依照法律、法规的规定执行。
两类引用要求核对
-/
def check_644bd831af48_7 : Rule :=
  ⟨"航道技术等级的划分、批准、备案，", "依照法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_644bd831af48_7 (e : Evidence) :
    review check_644bd831af48_7 e = .conforms ↔ aligned check_644bd831af48_7 e :=
  aligned_iff check_644bd831af48_7 e
example : tests check_644bd831af48_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04204be1009a6
原文节选
第四条（节选）　各级总河长、河湖长的设立和调整，依照国家和本省有关规定执行。
两类引用要求核对
-/
def check_e2029201b2bb_4 : Rule :=
  ⟨"各级总河长、河湖长的设立和调整，", "依照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_e2029201b2bb_4 (e : Evidence) :
    review check_e2029201b2bb_4 e = .conforms ↔ aligned check_e2029201b2bb_4 e :=
  aligned_iff check_e2029201b2bb_4 e
example : tests check_e2029201b2bb_4 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省烟草专卖若干规定》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018064dd6db15ce1
原文节选
第七条（节选）　邮寄、异地携带烟草制品的数量按照国家有关规定执行。
单类引用要求核对
-/
def check_a0dd52356138_7 : Rule :=
  ⟨"邮寄、异地携带烟草制品的数量", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_a0dd52356138_7 (e : Evidence) :
    review check_a0dd52356138_7 e = .conforms ↔ aligned check_a0dd52356138_7 e :=
  aligned_iff check_a0dd52356138_7 e
example : tests check_a0dd52356138_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f0dcaa6876203
原文节选
第三十七条（节选）　涉及特种设备的，依照法律法规的规定办理相关手续。
两类引用要求核对
-/
def check_35cd305b4b5f_37 : Rule :=
  ⟨"涉及特种设备的，", "依照法律法规的规定", .laws, (some .regulations), "办理相关手续"⟩
theorem rule_35cd305b4b5f_37 (e : Evidence) :
    review check_35cd305b4b5f_37 e = .conforms ↔ aligned check_35cd305b4b5f_37 e :=
  aligned_iff check_35cd305b4b5f_37 e
example : tests check_35cd305b4b5f_37 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省电网建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187a19cb7dd1465
原文节选
第二十条（节选）　架空输配电线路通过林地需要砍伐林木的，依法办理砍伐审批手续，并按照国家有关规定给予相关权利人一次性经济补偿。
单类引用要求核对
-/
def check_24a561237054_20 : Rule :=
  ⟨"架空输配电线路通过林地需要砍伐林木的，依法办理砍伐审批手续，并", "按照国家有关规定", .national, none, "给予相关权利人一次性经济补偿"⟩
theorem rule_24a561237054_20 (e : Evidence) :
    review check_24a561237054_20 e = .conforms ↔ aligned check_24a561237054_20 e :=
  aligned_iff check_24a561237054_20 e
example : tests check_24a561237054_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d8388314904
原文节选
第二十六条（节选）　企业发生的知识产权申请费、注册费、代理费、研发成果的检索和评议费用，以及与研发活动直接相关的其他费用，按照国家有关规定享受研发费用加计扣除优惠。
单类引用要求核对
-/
def check_564b468649c5_26 : Rule :=
  ⟨"企业发生的知识产权申请费、注册费、代理费、研发成果的检索和评议费用，以及与研发活动直接相关的其他费用，", "按照国家有关规定", .national, none, "享受研发费用加计扣除优惠"⟩
theorem rule_564b468649c5_26 (e : Evidence) :
    review check_564b468649c5_26 e = .conforms ↔ aligned check_564b468649c5_26 e :=
  aligned_iff check_564b468649c5_26 e
example : tests check_564b468649c5_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省石羊河流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04205bde309c1
原文节选
第二十九条（节选）　对超定额取用水的，按照国家有关规定对超定额部分累进收取水资源费。
单类引用要求核对
-/
def check_ae6cbba6408a_29 : Rule :=
  ⟨"对超定额取用水的，", "按照国家有关规定", .national, none, "对超定额部分累进收取水资源费"⟩
theorem rule_ae6cbba6408a_29 (e : Evidence) :
    review check_ae6cbba6408a_29 e = .conforms ↔ aligned check_ae6cbba6408a_29 e :=
  aligned_iff check_ae6cbba6408a_29 e
example : tests check_ae6cbba6408a_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de0f84b55090d
原文节选
第十六条（节选）　国家机关和法律、法规授权的具有管理公共事务职能的组织应当依照国家和本省规定，对属于主动公开的政府信息的公共信用信息，通过政府公报、政府网站或者其他互联网政务媒体、新闻发布会以及广播、电视、报刊等途径予以公开。
两类引用要求核对
-/
def check_8569de9331d4_16 : Rule :=
  ⟨"国家机关和法律、法规授权的具有管理公共事务职能的组织应当", "依照国家和本省规定", .national, (some .provincial), "对属于主动公开的政府信息的公共信用信息，通过政府公报、政府网站或者其他互联网政务媒体、新闻发布会以及广播、电视、报刊等途径予以公开"⟩
theorem rule_8569de9331d4_16 (e : Evidence) :
    review check_8569de9331d4_16 e = .conforms ↔ aligned check_8569de9331d4_16 e :=
  aligned_iff check_8569de9331d4_16 e
example : tests check_8569de9331d4_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第十条（节选）　最低生活保障家庭收入、财产状况的认定办法，由省人民政府按照国家有关规定制定。
单类引用要求核对
-/
def check_341d47226214_10 : Rule :=
  ⟨"最低生活保障家庭收入、财产状况的认定办法，由省人民政府", "按照国家有关规定", .national, none, "制定"⟩
theorem rule_341d47226214_10 (e : Evidence) :
    review check_341d47226214_10 e = .conforms ↔ aligned check_341d47226214_10 e :=
  aligned_iff check_341d47226214_10 e
example : tests check_341d47226214_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第四十一条（节选）　各级人民政府按照国家规定通过财政投入、用地供应等措施为实施住房救助提供保障。
单类引用要求核对
-/
def check_341d47226214_41 : Rule :=
  ⟨"各级人民政府", "按照国家规定", .national, none, "通过财政投入、用地供应等措施为实施住房救助提供保障"⟩
theorem rule_341d47226214_41 (e : Evidence) :
    review check_341d47226214_41 e = .conforms ↔ aligned check_341d47226214_41 e :=
  aligned_iff check_341d47226214_41 e
example : tests check_341d47226214_41 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第四十六条（节选）　吸纳就业救助对象的用人单位，按照国家有关规定享受社会保险补贴、税收优惠、创业担保贷款等就业扶持政策。
单类引用要求核对
-/
def check_341d47226214_46 : Rule :=
  ⟨"吸纳就业救助对象的用人单位，", "按照国家有关规定", .national, none, "享受社会保险补贴、税收优惠、创业担保贷款等就业扶持政策"⟩
theorem rule_341d47226214_46 (e : Evidence) :
    review check_341d47226214_46 e = .conforms ↔ aligned check_341d47226214_46 e :=
  aligned_iff check_341d47226214_46 e
example : tests check_341d47226214_46 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第五十三条（节选）　救助管理机构按照国家和本省的有关规定，对生活无着的流浪、乞讨人员提供临时食宿、急病救治、协助返回等救助。
两类引用要求核对
-/
def check_341d47226214_53 : Rule :=
  ⟨"救助管理机构", "按照国家和本省的有关规定", .national, (some .provincial), "对生活无着的流浪、乞讨人员提供临时食宿、急病救治、协助返回等救助"⟩
theorem rule_341d47226214_53 (e : Evidence) :
    review check_341d47226214_53 e = .conforms ↔ aligned check_341d47226214_53 e :=
  aligned_iff check_341d47226214_53 e
example : tests check_341d47226214_53 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省社会救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff08194040
原文节选
第五十五条（节选）　社会力量参与社会救助，按照国家和本省有关规定享受财政补贴、税收优惠、费用减免等政策。
两类引用要求核对
-/
def check_341d47226214_55 : Rule :=
  ⟨"社会力量参与社会救助，", "按照国家和本省有关规定", .national, (some .provincial), "享受财政补贴、税收优惠、费用减免等政策"⟩
theorem rule_341d47226214_55 (e : Evidence) :
    review check_341d47226214_55 e = .conforms ↔ aligned check_341d47226214_55 e :=
  aligned_iff check_341d47226214_55 e
example : tests check_341d47226214_55 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128101a7c507a
原文节选
第三十一条（节选）　省科普基地的认定工作按照国家和本省有关规定执行。
两类引用要求核对
-/
def check_2745e50a0608_31 : Rule :=
  ⟨"省科普基地的认定工作", "按照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_2745e50a0608_31 (e : Evidence) :
    review check_2745e50a0608_31 e = .conforms ↔ aligned check_2745e50a0608_31 e :=
  aligned_iff check_2745e50a0608_31 e
example : tests check_2745e50a0608_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a10cf3ec62a2f
原文节选
第三十三条（节选）　利用财政性资金设立的科学技术研究开发机构、高等学校应当鼓励和支持科研人员按照国家有关规定通过参与、合作、兼职或者在职创办企业、离岗创办企业等形式到企业开展科技创新和科技成果转化工作。
单类引用要求核对
-/
def check_f2dfcc3c08bb_33 : Rule :=
  ⟨"利用财政性资金设立的科学技术研究开发机构、高等学校应当鼓励和支持科研人员", "按照国家有关规定", .national, none, "通过参与、合作、兼职或者在职创办企业、离岗创办企业等形式到企业开展科技创新和科技成果转化工作"⟩
theorem rule_f2dfcc3c08bb_33 (e : Evidence) :
    review check_f2dfcc3c08bb_33 e = .conforms ↔ aligned check_f2dfcc3c08bb_33 e :=
  aligned_iff check_f2dfcc3c08bb_33 e
example : tests check_f2dfcc3c08bb_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701853c9fe75207fc
原文节选
第二十二条（节选）　一般公共预算年度执行中有超收、短收或者存在结余资金的情况，应当依照有关法律法规的规定执行。
两类引用要求核对
-/
def check_82d8b8c1f167_22 : Rule :=
  ⟨"一般公共预算年度执行中有超收、短收或者存在结余资金的情况，应当", "依照有关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_82d8b8c1f167_22 (e : Evidence) :
    review check_82d8b8c1f167_22 e = .conforms ↔ aligned check_82d8b8c1f167_22 e :=
  aligned_iff check_82d8b8c1f167_22 e
example : tests check_82d8b8c1f167_22 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省高标准农田建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04209ad9a0a04
原文节选
第二十一条（节选）　确需进行调整或者终止的，按照国家有关规定办理审核批复和备案。
单类引用要求核对
-/
def check_49d6357abb60_21 : Rule :=
  ⟨"确需进行调整或者终止的，", "按照国家有关规定", .national, none, "办理审核批复和备案"⟩
theorem rule_49d6357abb60_21 (e : Evidence) :
    review check_49d6357abb60_21 e = .conforms ↔ aligned check_49d6357abb60_21 e :=
  aligned_iff check_49d6357abb60_21 e
example : tests check_49d6357abb60_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《甘肃省麦积山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bd86f7000960
原文节选
第十四条（节选）　符合风景名胜区规划的，按照有关法律、法规规定办理相关批准手续后，方可开工建设。
两类引用要求核对
-/
def check_d24f97614274_14 : Rule :=
  ⟨"符合风景名胜区规划的，", "按照有关法律、法规规定", .laws, (some .regulations), "办理相关批准手续后，方可开工建设"⟩
theorem rule_d24f97614274_14 (e : Evidence) :
    review check_d24f97614274_14 e = .conforms ↔ aligned check_d24f97614274_14 e :=
  aligned_iff check_d24f97614274_14 e
example : tests check_d24f97614274_14 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
