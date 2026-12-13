import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《江西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369ab06791091
原文节选
第十三条（节选）　乡镇人民代表大会副主席，乡镇人民政府副乡长、副镇长的候选人数应比应选人数多一人至三人，由乡镇人民代表大会根据应选人数在选举办法中规定具体差额数，进行差额选举。
办理事项与权限核对
-/
def check_7056a9596333_13 : Rule :=
  ⟨"乡镇人民代表大会副主席，乡镇人民政府副乡长、副镇长的候选人数应比应选人数多一人至三人，", "乡镇人民代表大会", none, "根据应选人数在选举办法中规定具体差额数，进行差额选举", false⟩
theorem rule_7056a9596333_13 (e : Evidence) :
    review check_7056a9596333_13 e = seen check_7056a9596333_13 ↔
    e.scope check_7056a9596333_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7056a9596333_13.principal = .yes ∧ e.competent check_7056a9596333_13.principal check_7056a9596333_13.act = .yes ∧
    partnerStatus check_7056a9596333_13 e = .yes ∧ e.recorded check_7056a9596333_13.act = .yes :=
  seen_iff check_7056a9596333_13 e
example : tests check_7056a9596333_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181864a5d9101864efc09211eaa
原文节选
第七条（节选）　省监察委员会副主任、委员，由省监察委员会主任提请省人民代表大会常务委员会任免。
办理事项与权限核对
-/
def check_ee171fc82013_7 : Rule :=
  ⟨"省监察委员会副主任、委员，", "省监察委员会主任", none, "提请省人民代表大会常务委员会任免", false⟩
theorem rule_ee171fc82013_7 (e : Evidence) :
    review check_ee171fc82013_7 e = seen check_ee171fc82013_7 ↔
    e.scope check_ee171fc82013_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ee171fc82013_7.principal = .yes ∧ e.competent check_ee171fc82013_7.principal check_ee171fc82013_7.act = .yes ∧
    partnerStatus check_ee171fc82013_7 e = .yes ∧ e.recorded check_ee171fc82013_7.act = .yes :=
  seen_iff check_ee171fc82013_7 e
example : tests check_ee171fc82013_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b3e951a97
原文节选
第十三条（节选）　主席团第一次会议由省人民代表大会常务委员会主任召集。
办理事项与权限核对
-/
def check_c00bf9c04d49_13 : Rule :=
  ⟨"主席团第一次会议", "省人民代表大会常务委员会主任", none, "召集", false⟩
theorem rule_c00bf9c04d49_13 (e : Evidence) :
    review check_c00bf9c04d49_13 e = seen check_c00bf9c04d49_13 ↔
    e.scope check_c00bf9c04d49_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c00bf9c04d49_13.principal = .yes ∧ e.competent check_c00bf9c04d49_13.principal check_c00bf9c04d49_13.act = .yes ∧
    partnerStatus check_c00bf9c04d49_13 e = .yes ∧ e.recorded check_c00bf9c04d49_13.act = .yes :=
  seen_iff check_c00bf9c04d49_13 e
example : tests check_c00bf9c04d49_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江西省企业工会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018369a86bc71072
原文节选
第十二条（节选）　会员重新就业申请转接会籍的，由新用人单位的企业工会及时办理会籍转接手续。
办理事项与权限核对
-/
def check_12f2dd1ceadb_12 : Rule :=
  ⟨"会员重新就业申请转接会籍的，", "新用人单位的企业工会", none, "及时办理会籍转接手续", false⟩
theorem rule_12f2dd1ceadb_12 (e : Evidence) :
    review check_12f2dd1ceadb_12 e = seen check_12f2dd1ceadb_12 ↔
    e.scope check_12f2dd1ceadb_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_12f2dd1ceadb_12.principal = .yes ∧ e.competent check_12f2dd1ceadb_12.principal check_12f2dd1ceadb_12.act = .yes ∧
    partnerStatus check_12f2dd1ceadb_12 e = .yes ∧ e.recorded check_12f2dd1ceadb_12.act = .yes :=
  seen_iff check_12f2dd1ceadb_12 e
example : tests check_12f2dd1ceadb_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江西省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2789e8072440
原文节选
第六条（节选）　本省重点建设的先进制造业集群，由省人民政府按照程序进行动态调整并公布。
办理事项与权限核对
-/
def check_826a7469f3cf_6 : Rule :=
  ⟨"本省重点建设的先进制造业集群，", "省人民政府", none, "按照程序进行动态调整并公布", false⟩
theorem rule_826a7469f3cf_6 (e : Evidence) :
    review check_826a7469f3cf_6 e = seen check_826a7469f3cf_6 ↔
    e.scope check_826a7469f3cf_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_826a7469f3cf_6.principal = .yes ∧ e.competent check_826a7469f3cf_6.principal check_826a7469f3cf_6.act = .yes ∧
    partnerStatus check_826a7469f3cf_6 e = .yes ∧ e.recorded check_826a7469f3cf_6.act = .yes :=
  seen_iff check_826a7469f3cf_6 e
example : tests check_826a7469f3cf_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江西省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191d999beed0875
原文节选
第二十三条（节选）　迁移古树名木的全部费用以及五年以内的恢复、养护费用由申请迁移单位承担。
办理事项与权限核对
-/
def check_eebe8a9883e1_23 : Rule :=
  ⟨"迁移古树名木的全部费用以及五年以内的恢复、养护费用", "申请迁移单位", none, "承担", false⟩
theorem rule_eebe8a9883e1_23 (e : Evidence) :
    review check_eebe8a9883e1_23 e = seen check_eebe8a9883e1_23 ↔
    e.scope check_eebe8a9883e1_23.context = .yes ∧ e.linked = .yes ∧
    e.actor check_eebe8a9883e1_23.principal = .yes ∧ e.competent check_eebe8a9883e1_23.principal check_eebe8a9883e1_23.act = .yes ∧
    partnerStatus check_eebe8a9883e1_23 e = .yes ∧ e.recorded check_eebe8a9883e1_23.act = .yes :=
  seen_iff check_eebe8a9883e1_23 e
example : tests check_eebe8a9883e1_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第三条（节选）　省、设区的市的人民代表大会的代表，由下一级人民代表大会选举。
办理事项与权限核对
-/
def check_a29e12877af3_3 : Rule :=
  ⟨"省、设区的市的人民代表大会的代表，", "下一级人民代表大会", none, "选举", false⟩
theorem rule_a29e12877af3_3 (e : Evidence) :
    review check_a29e12877af3_3 e = seen check_a29e12877af3_3 ↔
    e.scope check_a29e12877af3_3.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a29e12877af3_3.principal = .yes ∧ e.competent check_a29e12877af3_3.principal check_a29e12877af3_3.act = .yes ∧
    partnerStatus check_a29e12877af3_3 e = .yes ∧ e.recorded check_a29e12877af3_3.act = .yes :=
  seen_iff check_a29e12877af3_3 e
example : tests check_a29e12877af3_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江西省各级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dd48acb6623a
原文节选
第五十八条（节选）　表决罢免乡级的人民代表大会代表的要求，由县级的人民代表大会常务委员会委派有关工作机构负责人员和乡级的人民代表大会主席团有关成员到原选区主持。
办理事项与权限核对
-/
def check_a29e12877af3_58 : Rule :=
  ⟨"表决罢免乡级的人民代表大会代表的要求，", "县级的人民代表大会常务委员会", none, "委派有关工作机构负责人员和乡级的人民代表大会主席团有关成员到原选区主持", false⟩
theorem rule_a29e12877af3_58 (e : Evidence) :
    review check_a29e12877af3_58 e = seen check_a29e12877af3_58 ↔
    e.scope check_a29e12877af3_58.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a29e12877af3_58.principal = .yes ∧ e.competent check_a29e12877af3_58.principal check_a29e12877af3_58.act = .yes ∧
    partnerStatus check_a29e12877af3_58 e = .yes ∧ e.recorded check_a29e12877af3_58.act = .yes :=
  seen_iff check_a29e12877af3_58 e
example : tests check_a29e12877af3_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江西省城市国有土地使用权出让和划拨管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286f1f962d4f
原文节选
第七条（节选）　出让的每幅地块、用途、年限和其他条件，由市、县人民政府土地主管部门会同城市规划、城建、房产主管部门拟定方案。
会同办理事项与权限核对
-/
def check_0a05f7f7fd9a_7 : Rule :=
  ⟨"出让的每幅地块、用途、年限和其他条件，", "市、县人民政府土地主管部门", some "城市规划、城建、房产主管部门", "拟定方案", false⟩
theorem rule_0a05f7f7fd9a_7 (e : Evidence) :
    review check_0a05f7f7fd9a_7 e = seen check_0a05f7f7fd9a_7 ↔
    e.scope check_0a05f7f7fd9a_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0a05f7f7fd9a_7.principal = .yes ∧ e.competent check_0a05f7f7fd9a_7.principal check_0a05f7f7fd9a_7.act = .yes ∧
    partnerStatus check_0a05f7f7fd9a_7 e = .yes ∧ e.recorded check_0a05f7f7fd9a_7.act = .yes :=
  seen_iff check_0a05f7f7fd9a_7 e
example : tests check_0a05f7f7fd9a_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《江西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2eb334d024f5
原文节选
第十六条（节选）　小微城市更新项目，物业权利人有更新意愿的，由物业权利人依法办理相关手续后自主实施。
办理事项与权限核对
-/
def check_17ff11528cde_16 : Rule :=
  ⟨"小微城市更新项目，物业权利人有更新意愿的，", "物业权利人", none, "依法办理相关手续后自主实施", false⟩
theorem rule_17ff11528cde_16 (e : Evidence) :
    review check_17ff11528cde_16 e = seen check_17ff11528cde_16 ↔
    e.scope check_17ff11528cde_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_17ff11528cde_16.principal = .yes ∧ e.competent check_17ff11528cde_16.principal check_17ff11528cde_16.act = .yes ∧
    partnerStatus check_17ff11528cde_16 e = .yes ∧ e.recorded check_17ff11528cde_16.act = .yes :=
  seen_iff check_17ff11528cde_16 e
example : tests check_17ff11528cde_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ebfae1df2
原文节选
第十条（节选）　教育行政部门所属的学校、其他教育机构的教师在教育系统内的调配，在不涉及迁移户籍的前提下，由教育行政部门实行统一管理。
办理事项与权限核对
-/
def check_653be1cb680f_10 : Rule :=
  ⟨"教育行政部门所属的学校、其他教育机构的教师在教育系统内的调配，在不涉及迁移户籍的前提下，", "教育行政部门", none, "实行统一管理", false⟩
theorem rule_653be1cb680f_10 (e : Evidence) :
    review check_653be1cb680f_10 e = seen check_653be1cb680f_10 ↔
    e.scope check_653be1cb680f_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_653be1cb680f_10.principal = .yes ∧ e.competent check_653be1cb680f_10.principal check_653be1cb680f_10.act = .yes ∧
    partnerStatus check_653be1cb680f_10 e = .yes ∧ e.recorded check_653be1cb680f_10.act = .yes :=
  seen_iff check_653be1cb680f_10 e
example : tests check_653be1cb680f_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江西省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287028d32e47
原文节选
第七条（节选）　名誉会长和名誉副会长由同级红十字会理事会聘请。
办理事项与权限核对
-/
def check_161d08e058a3_7 : Rule :=
  ⟨"名誉会长和名誉副会长", "同级红十字会理事会", none, "聘请", false⟩
theorem rule_161d08e058a3_7 (e : Evidence) :
    review check_161d08e058a3_7 e = seen check_161d08e058a3_7 ↔
    e.scope check_161d08e058a3_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_161d08e058a3_7.principal = .yes ∧ e.competent check_161d08e058a3_7.principal check_161d08e058a3_7.act = .yes ∧
    partnerStatus check_161d08e058a3_7 e = .yes ∧ e.recorded check_161d08e058a3_7.act = .yes :=
  seen_iff check_161d08e058a3_7 e
example : tests check_161d08e058a3_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江西省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920aa7502e2472
原文节选
第八条（节选）　宣誓仪式由省高级人民法院、省人民检察院分别组织。
办理事项与权限核对
-/
def check_0244fceb1a24_8 : Rule :=
  ⟨"宣誓仪式", "省高级人民法院、省人民检察院", none, "分别组织", false⟩
theorem rule_0244fceb1a24_8 (e : Evidence) :
    review check_0244fceb1a24_8 e = seen check_0244fceb1a24_8 ↔
    e.scope check_0244fceb1a24_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0244fceb1a24_8.principal = .yes ∧ e.competent check_0244fceb1a24_8.principal check_0244fceb1a24_8.act = .yes ∧
    partnerStatus check_0244fceb1a24_8 e = .yes ∧ e.recorded check_0244fceb1a24_8.act = .yes :=
  seen_iff check_0244fceb1a24_8 e
example : tests check_0244fceb1a24_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江西省审计条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01644f12a02d78d0
原文节选
第三十一条（节选）　审计机关之间对审计管辖范围有争议的，由其共同的上级审计机关确定。
办理事项与权限核对
-/
def check_b27ad4300a79_31 : Rule :=
  ⟨"审计机关之间对审计管辖范围有争议的，", "其共同的上级审计机关", none, "确定", false⟩
theorem rule_b27ad4300a79_31 (e : Evidence) :
    review check_b27ad4300a79_31 e = seen check_b27ad4300a79_31 ↔
    e.scope check_b27ad4300a79_31.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b27ad4300a79_31.principal = .yes ∧ e.competent check_b27ad4300a79_31.principal check_b27ad4300a79_31.act = .yes ∧
    partnerStatus check_b27ad4300a79_31 e = .yes ∧ e.recorded check_b27ad4300a79_31.act = .yes :=
  seen_iff check_b27ad4300a79_31 e
example : tests check_b27ad4300a79_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江西省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612861c53520d8
原文节选
第二十九条（节选）　涉及少数民族风俗习惯的宣传报道、文艺创作以及影视摄制，由当地县级以上人民政府民族事务部门会同有关部门监督管理。
会同办理事项与权限核对
-/
def check_6cb481994a2c_29 : Rule :=
  ⟨"涉及少数民族风俗习惯的宣传报道、文艺创作以及影视摄制，", "当地县级以上人民政府民族事务部门", some "有关部门", "监督管理", false⟩
theorem rule_6cb481994a2c_29 (e : Evidence) :
    review check_6cb481994a2c_29 e = seen check_6cb481994a2c_29 ↔
    e.scope check_6cb481994a2c_29.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6cb481994a2c_29.principal = .yes ∧ e.competent check_6cb481994a2c_29.principal check_6cb481994a2c_29.act = .yes ∧
    partnerStatus check_6cb481994a2c_29 e = .yes ∧ e.recorded check_6cb481994a2c_29.act = .yes :=
  seen_iff check_6cb481994a2c_29 e
example : tests check_6cb481994a2c_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《江西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920ad7799d24ce
原文节选
第二十七条（节选）　经批准移动或者拆除的，由申请拆迁单位负责重建或者补偿。
办理事项与权限核对
-/
def check_228549236539_27 : Rule :=
  ⟨"经批准移动或者拆除的，", "申请拆迁单位", none, "负责重建或者补偿", false⟩
theorem rule_228549236539_27 (e : Evidence) :
    review check_228549236539_27 e = seen check_228549236539_27 ↔
    e.scope check_228549236539_27.context = .yes ∧ e.linked = .yes ∧
    e.actor check_228549236539_27.principal = .yes ∧ e.competent check_228549236539_27.principal check_228549236539_27.act = .yes ∧
    partnerStatus check_228549236539_27 e = .yes ∧ e.recorded check_228549236539_27.act = .yes :=
  seen_iff check_228549236539_27 e
example : tests check_228549236539_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江西省测绘管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dee65762a3d13
原文节选
第二十八条（节选）　其中，主要表现地在设区的市行政区域范围内的地图由设区的市人民政府自然资源主管部门负责审核。
办理事项与权限核对
-/
def check_7233263cad29_28 : Rule :=
  ⟨"其中，主要表现地在设区的市行政区域范围内的地图", "设区的市人民政府自然资源主管部门", none, "负责审核", false⟩
theorem rule_7233263cad29_28 (e : Evidence) :
    review check_7233263cad29_28 e = seen check_7233263cad29_28 ↔
    e.scope check_7233263cad29_28.context = .yes ∧ e.linked = .yes ∧
    e.actor check_7233263cad29_28.principal = .yes ∧ e.competent check_7233263cad29_28.principal check_7233263cad29_28.act = .yes ∧
    partnerStatus check_7233263cad29_28 e = .yes ∧ e.recorded check_7233263cad29_28.act = .yes :=
  seen_iff check_7233263cad29_28 e
example : tests check_7233263cad29_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第六十五条（节选）　省人民代表大会及其常务委员会制定的地方性法规，其规定需要进一步明确具体含义或者制定后出现新的情况，需要明确适用法规依据的，由常务委员会进行解释。
办理事项与权限核对
-/
def check_797d3d25c0f4_65 : Rule :=
  ⟨"省人民代表大会及其常务委员会制定的地方性法规，其规定需要进一步明确具体含义或者制定后出现新的情况，需要明确适用法规依据的，", "常务委员会", none, "进行解释", false⟩
theorem rule_797d3d25c0f4_65 (e : Evidence) :
    review check_797d3d25c0f4_65 e = seen check_797d3d25c0f4_65 ↔
    e.scope check_797d3d25c0f4_65.context = .yes ∧ e.linked = .yes ∧
    e.actor check_797d3d25c0f4_65.principal = .yes ∧ e.competent check_797d3d25c0f4_65.principal check_797d3d25c0f4_65.act = .yes ∧
    partnerStatus check_797d3d25c0f4_65 e = .yes ∧ e.recorded check_797d3d25c0f4_65.act = .yes :=
  seen_iff check_797d3d25c0f4_65 e
example : tests check_797d3d25c0f4_65 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第七十条（节选）　设区的市的人民代表大会常务委员会报请省人民代表大会常务委员会批准的地方性法规，由设区的市的人民代表大会常务委员会进行解释。
办理事项与权限核对
-/
def check_797d3d25c0f4_70 : Rule :=
  ⟨"设区的市的人民代表大会常务委员会报请省人民代表大会常务委员会批准的地方性法规，", "设区的市的人民代表大会常务委员会", none, "进行解释", false⟩
theorem rule_797d3d25c0f4_70 (e : Evidence) :
    review check_797d3d25c0f4_70 e = seen check_797d3d25c0f4_70 ↔
    e.scope check_797d3d25c0f4_70.context = .yes ∧ e.linked = .yes ∧
    e.actor check_797d3d25c0f4_70.principal = .yes ∧ e.competent check_797d3d25c0f4_70.principal check_797d3d25c0f4_70.act = .yes ∧
    partnerStatus check_797d3d25c0f4_70 e = .yes ∧ e.recorded check_797d3d25c0f4_70.act = .yes :=
  seen_iff check_797d3d25c0f4_70 e
example : tests check_797d3d25c0f4_70 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
