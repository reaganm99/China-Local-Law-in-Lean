import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第七条（节选）　流域水资源保护、治涝、供水等与水利有关的专业规划由流域管理机构组织编制，
组织实施主体
-/
def check_7ddfa9096da2_7 : Rule := ⟨"流域水资源保护、治涝、供水等与水利有关的专业规划", "流域管理机构", .organize, "组织编制", false, false⟩
theorem rule_7ddfa9096da2_7 (e : Evidence) :
    review check_7ddfa9096da2_7 e = .missing ↔ gap check_7ddfa9096da2_7 e :=
  gap_iff check_7ddfa9096da2_7 e
example : tests check_7ddfa9096da2_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第八条（节选）　区域水资源保护、治涝、供水等与水利有关的专业规划由相关市、县人民政府水行政主管部门编制，
制定编制主体
-/
def check_7ddfa9096da2_8 : Rule := ⟨"区域水资源保护、治涝、供水等与水利有关的专业规划", "相关市、县人民政府水行政主管部门", .prepare, "编制", false, false⟩
theorem rule_7ddfa9096da2_8 (e : Evidence) :
    review check_7ddfa9096da2_8 e = .missing ↔ gap check_7ddfa9096da2_8 e :=
  gap_iff check_7ddfa9096da2_8 e
example : tests check_7ddfa9096da2_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第十三条（节选）　流域水量分配方案涉及地级以上市水量分配以及向流域外调水的水量分配，由流域管理机构组织实施；
组织实施主体
-/
def check_7ddfa9096da2_13 : Rule := ⟨"流域水量分配方案涉及地级以上市水量分配以及向流域外调水的水量分配，", "流域管理机构", .organize, "组织实施", false, false⟩
theorem rule_7ddfa9096da2_13 (e : Evidence) :
    review check_7ddfa9096da2_13 e = .missing ↔ gap check_7ddfa9096da2_13 e :=
  gap_iff check_7ddfa9096da2_13 e
example : tests check_7ddfa9096da2_13 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省产品质量监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284011ed7f8f
原文节选
第十七条（节选）　定期监督检验工作由各级人民政府技术监督管理部门组织实施。
组织实施主体
-/
def check_8eac5d407c67_17 : Rule := ⟨"定期监督检验工作", "各级人民政府技术监督管理部门", .organize, "组织实施", false, false⟩
theorem rule_8eac5d407c67_17 (e : Evidence) :
    review check_8eac5d407c67_17 e = .missing ↔ gap check_8eac5d407c67_17 e :=
  gap_iff check_8eac5d407c67_17 e
example : tests check_8eac5d407c67_17 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第五十三条（节选）　常务委员会通过的地方性法规、决议、决定，由常务委员会发布公告予以公布。
公告发布主体
-/
def check_b244498400a5_53 : Rule := ⟨"常务委员会通过的地方性法规、决议、决定，", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_b244498400a5_53 (e : Evidence) :
    review check_b244498400a5_53 e = .missing ↔ gap check_b244498400a5_53 e :=
  gap_iff check_b244498400a5_53 e
example : tests check_b244498400a5_53 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第五十四条（节选）　常务委员会通过的人事任免事项以及关于省人民代表大会代表选举、补选、辞职、罢免等事项，由常务委员会公布。
公告发布主体
-/
def check_b244498400a5_54 : Rule := ⟨"常务委员会通过的人事任免事项以及关于省人民代表大会代表选举、补选、辞职、罢免等事项，", "常务委员会", .publish, "公布", false, false⟩
theorem rule_b244498400a5_54 (e : Evidence) :
    review check_b244498400a5_54 e = .missing ↔ gap check_b244498400a5_54 e :=
  gap_iff check_b244498400a5_54 e
example : tests check_b244498400a5_54 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第四条（节选）　会议召开的日期、地点，由省人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_716516e12e56_4 : Rule := ⟨"会议召开的日期、地点，", "省人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_716516e12e56_4 (e : Evidence) :
    review check_716516e12e56_4 e = .missing ↔ gap check_716516e12e56_4 e :=
  gap_iff check_716516e12e56_4 e
example : tests check_716516e12e56_4 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第二十条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由有各代表团团长参加的主席团会议决定。
决定审批主体
-/
def check_716516e12e56_20 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "有各代表团团长参加的主席团会议", .decide, "决定", false, false⟩
theorem rule_716516e12e56_20 (e : Evidence) :
    review check_716516e12e56_20 e = .missing ↔ gap check_716516e12e56_20 e :=
  gap_iff check_716516e12e56_20 e
example : tests check_716516e12e56_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第六十四条（节选）　省人民代表大会通过的地方性法规，由主席团发布省人民代表大会公告予以公布。
公告发布主体
-/
def check_716516e12e56_64 : Rule := ⟨"省人民代表大会通过的地方性法规，", "主席团发布省人民代表大会", .publish, "公告予以公布", false, false⟩
theorem rule_716516e12e56_64 (e : Evidence) :
    review check_716516e12e56_64 e = .missing ↔ gap check_716516e12e56_64 e :=
  gap_iff check_716516e12e56_64 e
example : tests check_716516e12e56_64 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省促进粤港澳大湾区海上搜寻救助合作条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed3684356205a
原文节选
第五条（节选）　省和内地九市海上搜救中心日常工作由同级海事管理机构承担。
办理管理主体
-/
def check_336f6937fc80_5 : Rule := ⟨"省和内地九市海上搜救中心日常工作", "同级海事管理机构", .administer, "承担", false, false⟩
theorem rule_336f6937fc80_5 (e : Evidence) :
    review check_336f6937fc80_5 e = .missing ↔ gap check_336f6937fc80_5 e :=
  gap_iff check_336f6937fc80_5 e
example : tests check_336f6937fc80_5 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省全民义务植树条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d24018170ace2184f2c
原文节选
第十条（节选）　农村适龄公民按照所在地人民政府绿化委员会的安排，由乡（镇）人民政府组织参加义务植树。
组织实施主体
-/
def check_e41fec5872eb_10 : Rule := ⟨"农村适龄公民按照所在地人民政府绿化委员会的安排，", "乡（镇）人民政府", .organize, "组织参加义务植树", false, false⟩
theorem rule_e41fec5872eb_10 (e : Evidence) :
    review check_e41fec5872eb_10 e = .missing ↔ gap check_e41fec5872eb_10 e :=
  gap_iff check_e41fec5872eb_10 e
example : tests check_e41fec5872eb_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第十一条（节选）　不收费公路交通标志、标线的设置，由建设单位负责；
办理管理主体
-/
def check_98c9515980b5_11 : Rule := ⟨"不收费公路交通标志、标线的设置，", "建设单位", .administer, "负责", false, false⟩
theorem rule_98c9515980b5_11 (e : Evidence) :
    review check_98c9515980b5_11 e = .missing ↔ gap check_98c9515980b5_11 e :=
  gap_iff check_98c9515980b5_11 e
example : tests check_98c9515980b5_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第三十四条（节选）　收费站站址的变更由县级以上人民政府交通主管部门审核逐级报省人民政府交通主管部门批准。
决定审批主体
-/
def check_98c9515980b5_34 : Rule := ⟨"收费站站址的变更", "县级以上人民政府交通主管部门", .decide, "审核逐级报省人民政府交通主管部门批准", false, false⟩
theorem rule_98c9515980b5_34 (e : Evidence) :
    review check_98c9515980b5_34 e = .missing ↔ gap check_98c9515980b5_34 e :=
  gap_iff check_98c9515980b5_34 e
example : tests check_98c9515980b5_34 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第十二条（节选）　申报省历史文化名城的，由城市、县人民政府提出申请，
制定编制主体
-/
def check_4d2c208bd80d_12 : Rule := ⟨"申报省历史文化名城的，", "城市、县人民政府", .prepare, "提出申请", false, false⟩
theorem rule_4d2c208bd80d_12 (e : Evidence) :
    review check_4d2c208bd80d_12 e = .missing ↔ gap check_4d2c208bd80d_12 e :=
  gap_iff check_4d2c208bd80d_12 e
example : tests check_4d2c208bd80d_12 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017554c177482327
原文节选
第十三条（节选）　在闭会期间提出的，由交办单位负责受理。
办理管理主体
-/
def check_80a74871a5b7_13 : Rule := ⟨"在闭会期间提出的，", "交办单位", .administer, "负责受理", false, false⟩
theorem rule_80a74871a5b7_13 (e : Evidence) :
    review check_80a74871a5b7_13 e = .missing ↔ gap check_80a74871a5b7_13 e :=
  gap_iff check_80a74871a5b7_13 e
example : tests check_80a74871a5b7_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第十二条（节选）　提请人民代表大会常务委员会审议的人事任免案，由主任会议决定提请人民代表大会常务委员会会议审议。
决定审批主体
-/
def check_a81b6e60a31f_12 : Rule := ⟨"提请人民代表大会常务委员会审议的人事任免案，", "主任会议", .decide, "决定提请人民代表大会常务委员会会议审议", false, false⟩
theorem rule_a81b6e60a31f_12 (e : Evidence) :
    review check_a81b6e60a31f_12 e = .missing ↔ gap check_a81b6e60a31f_12 e :=
  gap_iff check_a81b6e60a31f_12 e
example : tests check_a81b6e60a31f_12 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第二十二条（节选）　人民代表大会常务委员会任命和决定任命的人员，由人民代表大会常务委员会颁发任命书，
办理管理主体
-/
def check_a81b6e60a31f_22 : Rule := ⟨"人民代表大会常务委员会任命和决定任命的人员，", "人民代表大会常务委员会", .administer, "颁发任命书", false, false⟩
theorem rule_a81b6e60a31f_22 (e : Evidence) :
    review check_a81b6e60a31f_22 e = .missing ↔ gap check_a81b6e60a31f_22 e :=
  gap_iff check_a81b6e60a31f_22 e
example : tests check_a81b6e60a31f_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第八条（节选）　省国土空间总体规划由省人民政府组织编制，
组织实施主体
-/
def check_1495b88b4382_8 : Rule := ⟨"省国土空间总体规划", "省人民政府", .organize, "组织编制", false, false⟩
theorem rule_1495b88b4382_8 (e : Evidence) :
    review check_1495b88b4382_8 e = .missing ↔ gap check_1495b88b4382_8 e :=
  gap_iff check_1495b88b4382_8 e
example : tests check_1495b88b4382_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第九条（节选）　城镇开发边界内的详细规划由地级以上[市、县（市）人民政府]{.mark}自然资源主管部门组织编制，
组织实施主体
-/
def check_1495b88b4382_9 : Rule := ⟨"城镇开发边界内的详细规划", "地级以上[市、县（市）人民政府]{.mark}自然资源主管部门", .organize, "组织编制", false, false⟩
theorem rule_1495b88b4382_9 (e : Evidence) :
    review check_1495b88b4382_9 e = .missing ↔ gap check_1495b88b4382_9 e :=
  gap_iff check_1495b88b4382_9 e
example : tests check_1495b88b4382_9 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第二十五条（节选）　标准地名由地名主管部门向社会公布并负责编纂出版。
公告发布主体
-/
def check_de589094c9ee_25 : Rule := ⟨"标准地名", "地名主管部门", .publish, "向社会公布并负责编纂出版", false, false⟩
theorem rule_de589094c9ee_25 (e : Evidence) :
    review check_de589094c9ee_25 e = .missing ↔ gap check_de589094c9ee_25 e :=
  gap_iff check_de589094c9ee_25 e
example : tests check_de589094c9ee_25 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第二十条（节选）　立法规划和立法计划需要进行调整的，由省人民代表大会常务委员会法制工作机构提出调整意见，
制定编制主体
-/
def check_a9ef6a47ad76_20 : Rule := ⟨"立法规划和立法计划需要进行调整的，", "省人民代表大会常务委员会法制工作机构", .prepare, "提出调整意见", false, false⟩
theorem rule_a9ef6a47ad76_20 (e : Evidence) :
    review check_a9ef6a47ad76_20 e = .missing ↔ gap check_a9ef6a47ad76_20 e :=
  gap_iff check_a9ef6a47ad76_20 e
example : tests check_a9ef6a47ad76_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第三十九条（节选）　省人民代表大会通过的地方性法规由大会主席团发布公告予以公布。
公告发布主体
-/
def check_a9ef6a47ad76_39 : Rule := ⟨"省人民代表大会通过的地方性法规", "大会主席团", .publish, "发布公告予以公布", false, false⟩
theorem rule_a9ef6a47ad76_39 (e : Evidence) :
    review check_a9ef6a47ad76_39 e = .missing ↔ gap check_a9ef6a47ad76_39 e :=
  gap_iff check_a9ef6a47ad76_39 e
example : tests check_a9ef6a47ad76_39 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第六十七条（节选）　省人民代表大会常务委员会通过的地方性法规由常务委员会发布公告予以公布。
公告发布主体
-/
def check_a9ef6a47ad76_67 : Rule := ⟨"省人民代表大会常务委员会通过的地方性法规", "常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_a9ef6a47ad76_67 (e : Evidence) :
    review check_a9ef6a47ad76_67 e = .missing ↔ gap check_a9ef6a47ad76_67 e :=
  gap_iff check_a9ef6a47ad76_67 e
example : tests check_a9ef6a47ad76_67 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第七十七条（节选）　设区的市的地方性法规案、自治县的自治条例和单行条例案的提出、审议和表决程序，按照立法法第八十七条的要求，由本级人民代表大会规定。
制定编制主体
-/
def check_a9ef6a47ad76_77 : Rule := ⟨"设区的市的地方性法规案、自治县的自治条例和单行条例案的提出、审议和表决程序，按照立法法第八十七条的要求，", "本级人民代表大会", .prepare, "规定", false, false⟩
theorem rule_a9ef6a47ad76_77 (e : Evidence) :
    review check_a9ef6a47ad76_77 e = .missing ↔ gap check_a9ef6a47ad76_77 e :=
  gap_iff check_a9ef6a47ad76_77 e
example : tests check_a9ef6a47ad76_77 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第八十二条（节选）　对报请省人民代表大会常务委员会批准的地方性法规、自治条例和单行条例，由主任会议决定列入省人民代表大会常务委员会会议议程，
决定审批主体
-/
def check_a9ef6a47ad76_82 : Rule := ⟨"对报请省人民代表大会常务委员会批准的地方性法规、自治条例和单行条例，", "主任会议", .decide, "决定列入省人民代表大会常务委员会会议议程", false, false⟩
theorem rule_a9ef6a47ad76_82 (e : Evidence) :
    review check_a9ef6a47ad76_82 e = .missing ↔ gap check_a9ef6a47ad76_82 e :=
  gap_iff check_a9ef6a47ad76_82 e
example : tests check_a9ef6a47ad76_82 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第一百零一条（节选）　省的地方性法规之间对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，由省人民代表大会常务委员会裁决。
决定审批主体
-/
def check_a9ef6a47ad76_101 : Rule := ⟨"省的地方性法规之间对同一事项的新的一般规定与旧的特别规定不一致，不能确定如何适用时，", "省人民代表大会常务委员会", .decide, "裁决", false, false⟩
theorem rule_a9ef6a47ad76_101 (e : Evidence) :
    review check_a9ef6a47ad76_101 e = .missing ↔ gap check_a9ef6a47ad76_101 e :=
  gap_iff check_a9ef6a47ad76_101 e
example : tests check_a9ef6a47ad76_101 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a210adf2910bf0
原文节选
第二十四条（节选）　没有委托物业管理且没有自行管理的，由居民委员会负责；
办理管理主体
-/
def check_f58a6e422c0b_24 : Rule := ⟨"没有委托物业管理且没有自行管理的，", "居民委员会", .administer, "负责", false, false⟩
theorem rule_f58a6e422c0b_24 (e : Evidence) :
    review check_f58a6e422c0b_24 e = .missing ↔ gap check_f58a6e422c0b_24 e :=
  gap_iff check_f58a6e422c0b_24 e
example : tests check_f58a6e422c0b_24 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第六条（节选）　省城乡规划委员会的产生、任期、议事规则等有关事项由省人民政府规定。
制定编制主体
-/
def check_af315c3996bd_6 : Rule := ⟨"省城乡规划委员会的产生、任期、议事规则等有关事项", "省人民政府", .prepare, "规定", false, false⟩
theorem rule_af315c3996bd_6 (e : Evidence) :
    review check_af315c3996bd_6 e = .missing ↔ gap check_af315c3996bd_6 e :=
  gap_iff check_af315c3996bd_6 e
example : tests check_af315c3996bd_6 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第十二条（节选）　分区规划由城市人民政府城乡规划主管部门组织编制，
组织实施主体
-/
def check_af315c3996bd_12 : Rule := ⟨"分区规划", "城市人民政府城乡规划主管部门", .organize, "组织编制", false, false⟩
theorem rule_af315c3996bd_12 (e : Evidence) :
    review check_af315c3996bd_12 e = .missing ↔ gap check_af315c3996bd_12 e :=
  gap_iff check_af315c3996bd_12 e
example : tests check_af315c3996bd_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第二十条（节选）　城市设计的技术规范，由省人民政府城乡规划主管部门制定。
制定编制主体
-/
def check_af315c3996bd_20 : Rule := ⟨"城市设计的技术规范，", "省人民政府城乡规划主管部门", .prepare, "制定", false, false⟩
theorem rule_af315c3996bd_20 (e : Evidence) :
    review check_af315c3996bd_20 e = .missing ↔ gap check_af315c3996bd_20 e :=
  gap_iff check_af315c3996bd_20 e
example : tests check_af315c3996bd_20 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第三十二条（节选）　需核发选址意见书的建设项目，属于国家和省批准、核准项目投资的，由省人民政府城乡规划主管部门核发选址意见书；
办理管理主体
-/
def check_af315c3996bd_32 : Rule := ⟨"需核发选址意见书的建设项目，属于国家和省批准、核准项目投资的，", "省人民政府城乡规划主管部门", .administer, "核发选址意见书", false, false⟩
theorem rule_af315c3996bd_32 (e : Evidence) :
    review check_af315c3996bd_32 e = .missing ↔ gap check_af315c3996bd_32 e :=
  gap_iff check_af315c3996bd_32 e
example : tests check_af315c3996bd_32 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第三十三条（节选）　由省人民政府城乡规划主管部门核发选址意见书的建设项目，
办理管理主体
-/
def check_af315c3996bd_33 : Rule := ⟨"", "省人民政府城乡规划主管部门", .administer, "核发选址意见书的建设项目", false, false⟩
theorem rule_af315c3996bd_33 (e : Evidence) :
    review check_af315c3996bd_33 e = .missing ↔ gap check_af315c3996bd_33 e :=
  gap_iff check_af315c3996bd_33 e
example : tests check_af315c3996bd_33 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省城市控制性详细规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284dfb370cb1
原文节选
第十六条（节选）　控制性详细规划草案经城市规划委员会审议通过后，由城市规划行政主管部门根据审议意见修改完善并报同级人民政府批准。
决定审批主体
-/
def check_dca7ece526e2_16 : Rule := ⟨"控制性详细规划草案经城市规划委员会审议通过后，", "城市规划行政主管部门根据审议意见修改完善并报同级人民政府", .decide, "批准", false, false⟩
theorem rule_dca7ece526e2_16 (e : Evidence) :
    review check_dca7ece526e2_16 e = .missing ↔ gap check_dca7ece526e2_16 e :=
  gap_iff check_dca7ece526e2_16 e
example : tests check_dca7ece526e2_16 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a21098d5353a21
原文节选
第四十二条（节选）　高排放非道路移动机械的认定标准由省人民政府生态环境主管部门制定。
制定编制主体
-/
def check_2365ca7868c5_42 : Rule := ⟨"高排放非道路移动机械的认定标准", "省人民政府生态环境主管部门", .prepare, "制定", false, false⟩
theorem rule_2365ca7868c5_42 (e : Evidence) :
    review check_2365ca7868c5_42 e = .missing ↔ gap check_2365ca7868c5_42 e :=
  gap_iff check_2365ca7868c5_42 e
example : tests check_2365ca7868c5_42 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第四十条（节选）　临时庇护场所的设立标准、服务内容和工作规范，由省人民政府民政部门另行制定。
制定编制主体
-/
def check_ba712d508c39_40 : Rule := ⟨"临时庇护场所的设立标准、服务内容和工作规范，", "省人民政府民政部门", .prepare, "制定", false, true⟩
theorem rule_ba712d508c39_40 (e : Evidence) :
    review check_ba712d508c39_40 e = .missing ↔ gap check_ba712d508c39_40 e :=
  gap_iff check_ba712d508c39_40 e
example : tests check_ba712d508c39_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第九条（节选）　变更后的单位未建立工会的，由变更后所在地工会管理会籍。
办理管理主体
-/
def check_9aa041a76dfb_9 : Rule := ⟨"变更后的单位未建立工会的，", "变更后所在地工会", .administer, "管理会籍", false, false⟩
theorem rule_9aa041a76dfb_9 (e : Evidence) :
    review check_9aa041a76dfb_9 e = .missing ↔ gap check_9aa041a76dfb_9 e :=
  gap_iff check_9aa041a76dfb_9 e
example : tests check_9aa041a76dfb_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第二十五条（节选）　省级文物保护单位的撤销，由省人民政府核定公布；
决定审批主体
-/
def check_796684305ebc_25 : Rule := ⟨"省级文物保护单位的撤销，", "省人民政府", .decide, "核定公布", false, false⟩
theorem rule_796684305ebc_25 (e : Evidence) :
    review check_796684305ebc_25 e = .missing ↔ gap check_796684305ebc_25 e :=
  gap_iff check_796684305ebc_25 e
example : tests check_796684305ebc_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第二十九条（节选）　遇有重要发现的，由省文物行政主管部门及时报国务院文物行政主管部门处理。
办理管理主体
-/
def check_796684305ebc_29 : Rule := ⟨"遇有重要发现的，", "省文物行政主管部门及时报国务院文物行政主管部门", .administer, "处理", false, false⟩
theorem rule_796684305ebc_29 (e : Evidence) :
    review check_796684305ebc_29 e = .missing ↔ gap check_796684305ebc_29 e :=
  gap_iff check_796684305ebc_29 e
example : tests check_796684305ebc_29 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第三十条（节选）　拟确定为一般文物的，由文物收藏单位组织专家鉴定确认。
组织实施主体
-/
def check_796684305ebc_30 : Rule := ⟨"拟确定为一般文物的，", "文物收藏单位", .organize, "组织专家鉴定确认", false, false⟩
theorem rule_796684305ebc_30 (e : Evidence) :
    review check_796684305ebc_30 e = .missing ↔ gap check_796684305ebc_30 e :=
  gap_iff check_796684305ebc_30 e
example : tests check_796684305ebc_30 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128401a4d7f99
原文节选
第四十一条（节选）　村民委员会不依照法律、法规的规定履行法定义务的，由镇（乡）人民政府责令改正。
责令改正主体
-/
def check_232e4e643036_41 : Rule := ⟨"村民委员会不依照法律、法规的规定履行法定义务的，", "镇（乡）人民政府", .orderCorrection, "责令改正", false, false⟩
theorem rule_232e4e643036_41 (e : Evidence) :
    review check_232e4e643036_41 e = .missing ↔ gap check_232e4e643036_41 e :=
  gap_iff check_232e4e643036_41 e
example : tests check_232e4e643036_41 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国民族区域自治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f23ad8320a
原文节选
第十四条（节选）　民族自治地方国道、省道的建设和改造资金，由省、市人民政府有关部门负责筹措。
办理管理主体
-/
def check_20b9e05bf9b0_14 : Rule := ⟨"民族自治地方国道、省道的建设和改造资金，", "省、市人民政府有关部门", .administer, "负责筹措", false, false⟩
theorem rule_20b9e05bf9b0_14 (e : Evidence) :
    review check_20b9e05bf9b0_14 e = .missing ↔ gap check_20b9e05bf9b0_14 e :=
  gap_iff check_20b9e05bf9b0_14 e
example : tests check_20b9e05bf9b0_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第二十六条（节选）　在地下水限制开采区内，对已有的地下水取水工程，由审批机关核准开采量，
决定审批主体
-/
def check_f60d1610963a_26 : Rule := ⟨"在地下水限制开采区内，对已有的地下水取水工程，", "审批机关", .decide, "核准开采量", false, false⟩
theorem rule_f60d1610963a_26 (e : Evidence) :
    review check_f60d1610963a_26 e = .missing ↔ gap check_f60d1610963a_26 e :=
  gap_iff check_f60d1610963a_26 e
example : tests check_f60d1610963a_26 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845fc670530
原文节选
第四十五条（节选）　省人民政府水行政主管部门和有关行业管理部门依据节约用水规划和经济社会发展要求，拟订本省行业用水定额地方标准，由省质量监督部门发布实施。
公告发布主体
-/
def check_f60d1610963a_45 : Rule := ⟨"省人民政府水行政主管部门和有关行业管理部门依据节约用水规划和经济社会发展要求，拟订本省行业用水定额地方标准，", "省质量监督部门", .publish, "发布实施", false, false⟩
theorem rule_f60d1610963a_45 (e : Evidence) :
    review check_f60d1610963a_45 e = .missing ↔ gap check_f60d1610963a_45 e :=
  gap_iff check_f60d1610963a_45 e
example : tests check_f60d1610963a_45 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第十条（节选）　实行施工总承包的建设工程，消防安全责任由总承包单位负责；
办理管理主体
-/
def check_376e2d9f083a_10 : Rule := ⟨"实行施工总承包的建设工程，消防安全责任", "总承包单位", .administer, "负责", false, false⟩
theorem rule_376e2d9f083a_10 (e : Evidence) :
    review check_376e2d9f083a_10 e = .missing ↔ gap check_376e2d9f083a_10 e :=
  gap_iff check_376e2d9f083a_10 e
example : tests check_376e2d9f083a_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第十三条（节选）　具体范围由省人民政府确定。
决定审批主体
-/
def check_376e2d9f083a_13 : Rule := ⟨"具体范围", "省人民政府", .decide, "确定", false, false⟩
theorem rule_376e2d9f083a_13 (e : Evidence) :
    review check_376e2d9f083a_13 e = .missing ↔ gap check_376e2d9f083a_13 e :=
  gap_iff check_376e2d9f083a_13 e
example : tests check_376e2d9f083a_13 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168a7e7c5b209bb
原文节选
第四条（节选）　宣誓仪式由乡、民族乡、镇人民代表大会会议主席团组织。
组织实施主体
-/
def check_d806900a1916_4 : Rule := ⟨"宣誓仪式", "乡、民族乡、镇人民代表大会会议主席团", .organize, "组织", false, false⟩
theorem rule_d806900a1916_4 (e : Evidence) :
    review check_d806900a1916_4 e = .missing ↔ gap check_d806900a1916_4 e :=
  gap_iff check_d806900a1916_4 e
example : tests check_d806900a1916_4 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168a7e7c5b209bb
原文节选
第五条（节选）　宣誓仪式由省人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_d806900a1916_5 : Rule := ⟨"宣誓仪式", "省人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_d806900a1916_5 (e : Evidence) :
    review check_d806900a1916_5 e = .missing ↔ gap check_d806900a1916_5 e :=
  gap_iff check_d806900a1916_5 e
example : tests check_d806900a1916_5 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168a7e7c5b209bb
原文节选
第六条（节选）　宣誓仪式由省人民代表大会常务委员会主任会议组织。
组织实施主体
-/
def check_d806900a1916_6 : Rule := ⟨"宣誓仪式", "省人民代表大会常务委员会主任会议", .organize, "组织", false, false⟩
theorem rule_d806900a1916_6 (e : Evidence) :
    review check_d806900a1916_6 e = .missing ↔ gap check_d806900a1916_6 e :=
  gap_iff check_d806900a1916_6 e
example : tests check_d806900a1916_6 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168a7e7c5b209bb
原文节选
第八条（节选）　宣誓仪式由任命机关组织。
组织实施主体
-/
def check_d806900a1916_8 : Rule := ⟨"宣誓仪式", "任命机关", .organize, "组织", false, false⟩
theorem rule_d806900a1916_8 (e : Evidence) :
    review check_d806900a1916_8 e = .missing ↔ gap check_d806900a1916_8 e :=
  gap_iff check_d806900a1916_8 e
example : tests check_d806900a1916_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省封山育林条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2239fc9702aa
原文节选
第十七条（节选）　属于国家所有的封山育林范围的林地，由代表国家行使经营权的组织承担管理和保护义务。
办理管理主体
-/
def check_5507fd7bc510_17 : Rule := ⟨"属于国家所有的封山育林范围的林地，", "代表国家行使经营权的组织", .administer, "承担管理和保护义务", false, false⟩
theorem rule_5507fd7bc510_17 (e : Evidence) :
    review check_5507fd7bc510_17 e = .missing ↔ gap check_5507fd7bc510_17 e :=
  gap_iff check_5507fd7bc510_17 e
example : tests check_5507fd7bc510_17 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第四十条（节选）　用人单位实行承包经营的，工伤保险责任由职工劳动关系所在单位承担。
办理管理主体
-/
def check_bc79c915c2e6_40 : Rule := ⟨"用人单位实行承包经营的，工伤保险责任", "职工劳动关系所在单位", .administer, "承担", false, false⟩
theorem rule_bc79c915c2e6_40 (e : Evidence) :
    review check_bc79c915c2e6_40 e = .missing ↔ gap check_bc79c915c2e6_40 e :=
  gap_iff check_bc79c915c2e6_40 e
example : tests check_bc79c915c2e6_40 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第四十一条（节选）　职工所在用人单位未依法缴纳工伤保险费，发生工伤事故的，由用人单位支付工伤保险待遇。
办理管理主体
-/
def check_bc79c915c2e6_41 : Rule := ⟨"职工所在用人单位未依法缴纳工伤保险费，发生工伤事故的，", "用人单位", .administer, "支付工伤保险待遇", false, false⟩
theorem rule_bc79c915c2e6_41 (e : Evidence) :
    review check_bc79c915c2e6_41 e = .missing ↔ gap check_bc79c915c2e6_41 e :=
  gap_iff check_bc79c915c2e6_41 e
example : tests check_bc79c915c2e6_41 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省工伤保险条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457b5cc91dc6
原文节选
第四十四条（节选）　工伤保险费由用人单位承担，
办理管理主体
-/
def check_bc79c915c2e6_44 : Rule := ⟨"工伤保险费", "用人单位", .administer, "承担", false, false⟩
theorem rule_bc79c915c2e6_44 (e : Evidence) :
    review check_bc79c915c2e6_44 e = .missing ↔ gap check_bc79c915c2e6_44 e :=
  gap_iff check_bc79c915c2e6_44 e
example : tests check_bc79c915c2e6_44 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省工艺美术保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179effc9ce5780e
原文节选
第七条（节选）　具体认定工作由工艺美术社会组织承担。
办理管理主体
-/
def check_b2616f76cfd7_7 : Rule := ⟨"具体认定工作", "工艺美术社会组织", .administer, "承担", false, false⟩
theorem rule_b2616f76cfd7_7 (e : Evidence) :
    review check_b2616f76cfd7_7 e = .missing ↔ gap check_b2616f76cfd7_7 e :=
  gap_iff check_b2616f76cfd7_7 e
example : tests check_b2616f76cfd7_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018533c077f11bb7
原文节选
第七条（节选）　具体管理办法由省人民政府建筑垃圾主管部门制定。
制定编制主体
-/
def check_c9fd52e585b6_7 : Rule := ⟨"具体管理办法", "省人民政府建筑垃圾主管部门", .prepare, "制定", false, false⟩
theorem rule_c9fd52e585b6_7 (e : Evidence) :
    review check_c9fd52e585b6_7 e = .missing ↔ gap check_c9fd52e585b6_7 e :=
  gap_iff check_c9fd52e585b6_7 e
example : tests check_c9fd52e585b6_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省文化设施条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225a453904d7
原文节选
第二十八条（节选）　侵占、损坏公共文化设施的，由县级以上文化行政主管部门责令限期改正；
责令改正主体
-/
def check_296539ecca20_28 : Rule := ⟨"侵占、损坏公共文化设施的，", "县级以上文化行政主管部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_296539ecca20_28 (e : Evidence) :
    review check_296539ecca20_28 e = .missing ↔ gap check_296539ecca20_28 e :=
  gap_iff check_296539ecca20_28 e
example : tests check_296539ecca20_28 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第三十五条（节选）　候选人所得票数符合当选要求且通过资格审查的，由村民选举委员会确认选举有效后当场公布选举结果；
决定审批主体
-/
def check_d7af62f10d57_35 : Rule := ⟨"候选人所得票数符合当选要求且通过资格审查的，", "村民选举委员会", .decide, "确认选举有效后当场公布选举结果", false, false⟩
theorem rule_d7af62f10d57_35 (e : Evidence) :
    review check_d7af62f10d57_35 e = .missing ↔ gap check_d7af62f10d57_35 e :=
  gap_iff check_d7af62f10d57_35 e
example : tests check_d7af62f10d57_35 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省查处生产销售假冒伪劣商品违法行为条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313032d2
原文节选
第五十二条（节选）　奖励的具体办法由省人民政府另行制定。
制定编制主体
-/
def check_cc1bc7fc310f_52 : Rule := ⟨"奖励的具体办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_cc1bc7fc310f_52 (e : Evidence) :
    review check_cc1bc7fc310f_52 e = .missing ↔ gap check_cc1bc7fc310f_52 e :=
  gap_iff check_cc1bc7fc310f_52 e
example : tests check_cc1bc7fc310f_52 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第四十一条（节选）　县级以上人民政府有关行政主管部门在标准制定、实施过程中出现争议的，由同级标准化行政主管部门组织协商；
组织实施主体
-/
def check_847b7b9ab5dc_41 : Rule := ⟨"县级以上人民政府有关行政主管部门在标准制定、实施过程中出现争议的，", "同级标准化行政主管部门", .organize, "组织协商", false, false⟩
theorem rule_847b7b9ab5dc_41 (e : Evidence) :
    review check_847b7b9ab5dc_41 e = .missing ↔ gap check_847b7b9ab5dc_41 e :=
  gap_iff check_847b7b9ab5dc_41 e
example : tests check_847b7b9ab5dc_41 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409d5239250b2
原文节选
第四十六条（节选）　社会团体和企业在团体标准、企业标准实施验证、评价过程中弄虚作假、出具虚假结论的，由标准化行政主管部门责令改正，
责令改正主体
-/
def check_847b7b9ab5dc_46 : Rule := ⟨"社会团体和企业在团体标准、企业标准实施验证、评价过程中弄虚作假、出具虚假结论的，", "标准化行政主管部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_847b7b9ab5dc_46 (e : Evidence) :
    review check_847b7b9ab5dc_46 e = .missing ↔ gap check_847b7b9ab5dc_46 e :=
  gap_iff check_847b7b9ab5dc_46 e
example : tests check_847b7b9ab5dc_46 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第三十七条（节选）　省级和市县级公益林划定和管理办法由省人民政府制定。
制定编制主体
-/
def check_3dc273cf44ae_37 : Rule := ⟨"省级和市县级公益林划定和管理办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_3dc273cf44ae_37 (e : Evidence) :
    review check_3dc273cf44ae_37 e = .missing ↔ gap check_3dc273cf44ae_37 e :=
  gap_iff check_3dc273cf44ae_37 e
example : tests check_3dc273cf44ae_37 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第四十一条（节选）　公益林采伐限额由省人民政府林业主管部门统一管理，
办理管理主体
-/
def check_3dc273cf44ae_41 : Rule := ⟨"公益林采伐限额", "省人民政府林业主管部门", .administer, "统一管理", false, false⟩
theorem rule_3dc273cf44ae_41 (e : Evidence) :
    review check_3dc273cf44ae_41 e = .missing ↔ gap check_3dc273cf44ae_41 e :=
  gap_iff check_3dc273cf44ae_41 e
example : tests check_3dc273cf44ae_41 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第五十条（节选）　实行一级保护的古树和名木由省人民政府古树名木主管部门组织认定并向社会公布。
组织实施主体
-/
def check_3dc273cf44ae_50 : Rule := ⟨"实行一级保护的古树和名木", "省人民政府古树名木主管部门", .organize, "组织认定并向社会公布", false, false⟩
theorem rule_3dc273cf44ae_50 (e : Evidence) :
    review check_3dc273cf44ae_50 e = .missing ↔ gap check_3dc273cf44ae_50 e :=
  gap_iff check_3dc273cf44ae_50 e
example : tests check_3dc273cf44ae_50 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第四十条（节选）　参加森林火灾扑救人员的误工补贴、生活补助以及扑救森林火灾所发生的其他费用的补偿标准，由省人民政府制定。
制定编制主体
-/
def check_c93d9065b1c4_40 : Rule := ⟨"参加森林火灾扑救人员的误工补贴、生活补助以及扑救森林火灾所发生的其他费用的补偿标准，", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_c93d9065b1c4_40 (e : Evidence) :
    review check_c93d9065b1c4_40 e = .missing ↔ gap check_c93d9065b1c4_40 e :=
  gap_iff check_c93d9065b1c4_40 e
example : tests check_c93d9065b1c4_40 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533afc5e13a5f
原文节选
第二十六条（节选）　气候可行性论证的管理办法由省人民政府制定。
制定编制主体
-/
def check_c97c41010556_26 : Rule := ⟨"气候可行性论证的管理办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_c97c41010556_26 (e : Evidence) :
    review check_c97c41010556_26 e = .missing ↔ gap check_c97c41010556_26 e :=
  gap_iff check_c97c41010556_26 e
example : tests check_c97c41010556_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第七条（节选）　其他小型水利工程由乡（镇）人民政府管理。
办理管理主体
-/
def check_986893156eb5_7 : Rule := ⟨"其他小型水利工程", "乡（镇）人民政府", .administer, "管理", false, false⟩
theorem rule_986893156eb5_7 (e : Evidence) :
    review check_986893156eb5_7 e = .missing ↔ gap check_986893156eb5_7 e :=
  gap_iff check_986893156eb5_7 e
example : tests check_986893156eb5_7 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第二十五条（节选）　具体办法由省人民政府制定。
制定编制主体
-/
def check_986893156eb5_25 : Rule := ⟨"具体办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_986893156eb5_25 (e : Evidence) :
    review check_986893156eb5_25 e = .missing ↔ gap check_986893156eb5_25 e :=
  gap_iff check_986893156eb5_25 e
example : tests check_986893156eb5_25 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省水土保持条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dea92f1d71
原文节选
第二十六条（节选）　生产建设项目在生产建设过程中造成的水土流失，由生产建设单位负责治理；
办理管理主体
-/
def check_ffbf3ebc24fb_26 : Rule := ⟨"生产建设项目在生产建设过程中造成的水土流失，", "生产建设单位", .administer, "负责治理", false, false⟩
theorem rule_ffbf3ebc24fb_26 (e : Evidence) :
    review check_ffbf3ebc24fb_26 e = .missing ↔ gap check_ffbf3ebc24fb_26 e :=
  gap_iff check_ffbf3ebc24fb_26 e
example : tests check_ffbf3ebc24fb_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第六条（节选）　主要河口滩涂由省水行政主管部门管理；
办理管理主体
-/
def check_1097b28602ee_6 : Rule := ⟨"主要河口滩涂", "省水行政主管部门", .administer, "管理", false, false⟩
theorem rule_1097b28602ee_6 (e : Evidence) :
    review check_1097b28602ee_6 e = .missing ↔ gap check_1097b28602ee_6 e :=
  gap_iff check_1097b28602ee_6 e
example : tests check_1097b28602ee_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第七条（节选）　其他主要河口的具体范围由省水利、自然资源等行政管理部门组织划分，
组织实施主体
-/
def check_1097b28602ee_7 : Rule := ⟨"其他主要河口的具体范围", "省水利、自然资源等行政管理部门", .organize, "组织划分", false, false⟩
theorem rule_1097b28602ee_7 (e : Evidence) :
    review check_1097b28602ee_7 e = .missing ↔ gap check_1097b28602ee_7 e :=
  gap_iff check_1097b28602ee_7 e
example : tests check_1097b28602ee_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第二十一条（节选）　河口滩涂经开发形成土地的，由县级以上人民政府自然资源行政主管部门依法管理，
办理管理主体
-/
def check_1097b28602ee_21 : Rule := ⟨"河口滩涂经开发形成土地的，", "县级以上人民政府自然资源行政主管部门", .administer, "管理", true, false⟩
theorem rule_1097b28602ee_21 (e : Evidence) :
    review check_1097b28602ee_21 e = .missing ↔ gap check_1097b28602ee_21 e :=
  gap_iff check_1097b28602ee_21 e
example : tests check_1097b28602ee_21 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .pending, .met, .outside, .pending, .pending] := by rfl

/- 《广东省河口滩涂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec4a8f20222ed
原文节选
第二十五条（节选）　河口滩涂开发利用的检查、监督等日常管理工作，由河口滩涂所在地水行政主管部门负责。
办理管理主体
-/
def check_1097b28602ee_25 : Rule := ⟨"河口滩涂开发利用的检查、监督等日常管理工作，", "河口滩涂所在地水行政主管部门", .administer, "负责", false, false⟩
theorem rule_1097b28602ee_25 (e : Evidence) :
    review check_1097b28602ee_25 e = .missing ↔ gap check_1097b28602ee_25 e :=
  gap_iff check_1097b28602ee_25 e
example : tests check_1097b28602ee_25 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2146878e18e8
原文节选
第二十三条（节选）　对河道范围内阻碍行洪的障碍物，按照谁设障、谁清除的原则，由水行政主管部门提出清障计划和实施方案，
制定编制主体
-/
def check_0a4d2fb00dff_23 : Rule := ⟨"对河道范围内阻碍行洪的障碍物，按照谁设障、谁清除的原则，", "水行政主管部门", .prepare, "提出清障计划和实施方案", false, false⟩
theorem rule_0a4d2fb00dff_23 (e : Evidence) :
    review check_0a4d2fb00dff_23 e = .missing ↔ gap check_0a4d2fb00dff_23 e :=
  gap_iff check_0a4d2fb00dff_23 e
example : tests check_0a4d2fb00dff_23 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f7a23b72a74f7
原文节选
第五十九条（节选）　冒用法律援助名义提供法律服务并谋取利益的，由司法行政部门责令改正，
责令改正主体
-/
def check_722b769ff7dd_59 : Rule := ⟨"冒用法律援助名义提供法律服务并谋取利益的，", "司法行政部门", .orderCorrection, "责令改正", false, false⟩
theorem rule_722b769ff7dd_59 (e : Evidence) :
    review check_722b769ff7dd_59 e = .missing ↔ gap check_722b769ff7dd_59 e :=
  gap_iff check_722b769ff7dd_59 e
example : tests check_722b769ff7dd_59 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第七条（节选）　其他确需建立相对独立的平面坐标系统的，由省人民政府测绘行政主管部门批准。
决定审批主体
-/
def check_ba3a17fc959b_7 : Rule := ⟨"其他确需建立相对独立的平面坐标系统的，", "省人民政府测绘行政主管部门", .decide, "批准", false, false⟩
theorem rule_ba3a17fc959b_7 (e : Evidence) :
    review check_ba3a17fc959b_7 e = .missing ↔ gap check_ba3a17fc959b_7 e :=
  gap_iff check_ba3a17fc959b_7 e
example : tests check_ba3a17fc959b_7 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省测绘条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842236201a6
原文节选
第十三条（节选）　全省统一的三等以上（含三等）平面控制网、高程控制网和空间定位系统的建立、更新与维护以及比例尺小于1∶5000（含1∶5000）的地形图、影像图和相应数字化产品的测制与更新由省人民政府测绘行政主管部门负责。
办理管理主体
-/
def check_ba3a17fc959b_13 : Rule := ⟨"全省统一的三等以上（含三等）平面控制网、高程控制网和空间定位系统的建立、更新与维护以及比例尺小于1∶5000（含1∶5000）的地形图、影像图和相应数字化产品的测制与更新", "省人民政府测绘行政主管部门", .administer, "负责", false, false⟩
theorem rule_ba3a17fc959b_13 (e : Evidence) :
    review check_ba3a17fc959b_13 e = .missing ↔ gap check_ba3a17fc959b_13 e :=
  gap_iff check_ba3a17fc959b_13 e
example : tests check_ba3a17fc959b_13 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第四十四条（节选）　深圳市、汕尾市协商建立合作区收益共享机制，具体由省人民政府指导深圳市、汕尾市共同协商确定。
办理管理主体
-/
def check_4b047e1ff6a9_44 : Rule := ⟨"深圳市、汕尾市协商建立合作区收益共享机制，具体", "省人民政府", .administer, "指导深圳市、汕尾市共同协商确定", false, false⟩
theorem rule_4b047e1ff6a9_44 (e : Evidence) :
    review check_4b047e1ff6a9_44 e = .missing ↔ gap check_4b047e1ff6a9_44 e :=
  gap_iff check_4b047e1ff6a9_44 e
example : tests check_4b047e1ff6a9_44 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第十一条（节选）　跨县、市行政区域的，由共同的上一级人民政府确定。
决定审批主体
-/
def check_1f04223f90c3_11 : Rule := ⟨"跨县、市行政区域的，", "共同的上一级人民政府", .decide, "确定", false, false⟩
theorem rule_1f04223f90c3_11 (e : Evidence) :
    review check_1f04223f90c3_11 e = .missing ↔ gap check_1f04223f90c3_11 e :=
  gap_iff check_1f04223f90c3_11 e
example : tests check_1f04223f90c3_11 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第七条（节选）　全省港口布局规划由省人民政府根据全国港口布局规划和全省经济社会发展情况组织编制，
制定编制主体
-/
def check_5cb5fa1f73a2_7 : Rule := ⟨"全省港口布局规划", "省人民政府根据全国港口布局规划和全省经济社会发展情况组织", .prepare, "编制", false, false⟩
theorem rule_5cb5fa1f73a2_7 (e : Evidence) :
    review check_5cb5fa1f73a2_7 e = .missing ↔ gap check_5cb5fa1f73a2_7 e :=
  gap_iff check_5cb5fa1f73a2_7 e
example : tests check_5cb5fa1f73a2_7 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288d3a8d439f
原文节选
第四十五条（节选）　渔业港口的管理工作由县级以上人民政府渔业行政主管部门负责。
办理管理主体
-/
def check_5cb5fa1f73a2_45 : Rule := ⟨"渔业港口的管理工作", "县级以上人民政府渔业行政主管部门", .administer, "负责", false, false⟩
theorem rule_5cb5fa1f73a2_45 (e : Evidence) :
    review check_5cb5fa1f73a2_45 e = .missing ↔ gap check_5cb5fa1f73a2_45 e :=
  gap_iff check_5cb5fa1f73a2_45 e
example : tests check_5cb5fa1f73a2_45 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c5d2c34971bef
原文节选
第九条（节选）　一个物业管理区域成立一个业主大会，由一个物业服务企业提供物业管理服务。
办理管理主体
-/
def check_ed8512bba398_9 : Rule := ⟨"一个物业管理区域成立一个业主大会，", "一个物业服务企业", .administer, "提供物业管理服务", false, false⟩
theorem rule_ed8512bba398_9 (e : Evidence) :
    review check_ed8512bba398_9 e = .missing ↔ gap check_ed8512bba398_9 e :=
  gap_iff check_ed8512bba398_9 e
example : tests check_ed8512bba398_9 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省社会养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841dd9a015f
原文节选
第二条（节选）　国家机关、财政拨款的事业单位、社会团体工作人员的养老保险基金计征和发放办法由省人民政府另行制定。
制定编制主体
-/
def check_dbc68c29efae_2 : Rule := ⟨"国家机关、财政拨款的事业单位、社会团体工作人员的养老保险基金计征和发放办法", "省人民政府", .prepare, "制定", false, true⟩
theorem rule_dbc68c29efae_2 (e : Evidence) :
    review check_dbc68c29efae_2 e = .missing ↔ gap check_dbc68c29efae_2 e :=
  gap_iff check_dbc68c29efae_2 e
example : tests check_dbc68c29efae_2 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .missing, .outside, .pending, .pending] := by rfl

/- 《广东省社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643832ae301d
原文节选
第二十三条（节选）　特困人员供养标准由省人民政府确定并公布。
决定审批主体
-/
def check_8df9b92c80c1_23 : Rule := ⟨"特困人员供养标准", "省人民政府", .decide, "确定并公布", false, false⟩
theorem rule_8df9b92c80c1_23 (e : Evidence) :
    review check_8df9b92c80c1_23 e = .missing ↔ gap check_8df9b92c80c1_23 e :=
  gap_iff check_8df9b92c80c1_23 e
example : tests check_8df9b92c80c1_23 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第十条（节选）　中等职业学校教育由中等职业学校实施；
组织实施主体
-/
def check_dcad5e46f835_10 : Rule := ⟨"中等职业学校教育", "中等职业学校", .organize, "实施", false, false⟩
theorem rule_dcad5e46f835_10 (e : Evidence) :
    review check_dcad5e46f835_10 e = .missing ↔ gap check_dcad5e46f835_10 e :=
  gap_iff check_dcad5e46f835_10 e
example : tests check_dcad5e46f835_10 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第十二条（节选）　技工学校按隶属关系由省、市人民政府统筹管理。
组织实施主体
-/
def check_dcad5e46f835_12 : Rule := ⟨"技工学校按隶属关系", "省、市人民政府", .organize, "统筹管理", false, false⟩
theorem rule_dcad5e46f835_12 (e : Evidence) :
    review check_dcad5e46f835_12 e = .missing ↔ gap check_dcad5e46f835_12 e :=
  gap_iff check_dcad5e46f835_12 e
example : tests check_dcad5e46f835_12 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第三十七条（节选）　具体办法由职工代表大会决定。
决定审批主体
-/
def check_6cddcc966663_37 : Rule := ⟨"具体办法", "职工代表大会", .decide, "决定", false, false⟩
theorem rule_6cddcc966663_37 (e : Evidence) :
    review check_6cddcc966663_37 e = .missing ↔ gap check_6cddcc966663_37 e :=
  gap_iff check_6cddcc966663_37 e
example : tests check_6cddcc966663_37 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省航道管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4e77113ed
原文节选
第二十六条（节选）　收费标准和具体征收办法由省人民政府制定。
制定编制主体
-/
def check_07285a1726b2_26 : Rule := ⟨"收费标准和具体征收办法", "省人民政府", .prepare, "制定", false, false⟩
theorem rule_07285a1726b2_26 (e : Evidence) :
    review check_07285a1726b2_26 e = .missing ↔ gap check_07285a1726b2_26 e :=
  gap_iff check_07285a1726b2_26 e
example : tests check_07285a1726b2_26 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省行业协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cecf510ebc
原文节选
第十八条（节选）　行业协会的成立、变更、注销登记，由登记管理机关向社会公告。
公告发布主体
-/
def check_1ed78d4841c5_18 : Rule := ⟨"行业协会的成立、变更、注销登记，", "登记管理机关", .publish, "向社会公告", false, false⟩
theorem rule_1ed78d4841c5_18 (e : Evidence) :
    review check_1ed78d4841c5_18 e = .missing ↔ gap check_1ed78d4841c5_18 e :=
  gap_iff check_1ed78d4841c5_18 e
example : tests check_1ed78d4841c5_18 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省行政执法责任制条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128573f9f168f
原文节选
第十九条（节选）　国务院有关行政主管部门对行政执法案卷的制作归档尚未有统一规定的，由省人民政府有关行政主管部门负责统一规范；
办理管理主体
-/
def check_42a641fe546f_19 : Rule := ⟨"国务院有关行政主管部门对行政执法案卷的制作归档尚未有统一规定的，", "省人民政府有关行政主管部门", .administer, "负责统一规范", false, false⟩
theorem rule_42a641fe546f_19 (e : Evidence) :
    review check_42a641fe546f_19 e = .missing ↔ gap check_42a641fe546f_19 e :=
  gap_iff check_42a641fe546f_19 e
example : tests check_42a641fe546f_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第二十二条（节选）　各级人民政府的议事协调机构不单独设立办事机构，具体工作由有关的行政机构承担。
办理管理主体
-/
def check_1606ed57b61b_22 : Rule := ⟨"各级人民政府的议事协调机构不单独设立办事机构，具体工作", "有关的行政机构", .administer, "承担", false, false⟩
theorem rule_1606ed57b61b_22 (e : Evidence) :
    review check_1606ed57b61b_22 e = .missing ↔ gap check_1606ed57b61b_22 e :=
  gap_iff check_1606ed57b61b_22 e
example : tests check_1606ed57b61b_22 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第二十七条（节选）　县级以上人民政府行政机构的编制增减，由本级人民政府机构编制管理机关在本级人民政府的行政编制总额内核定；
制定编制主体
-/
def check_1606ed57b61b_27 : Rule := ⟨"县级以上人民政府行政机构的编制增减，", "本级人民政府机构", .prepare, "编制管理机关在本级人民政府的行政编制总额内核定", false, false⟩
theorem rule_1606ed57b61b_27 (e : Evidence) :
    review check_1606ed57b61b_27 e = .missing ↔ gap check_1606ed57b61b_27 e :=
  gap_iff check_1606ed57b61b_27 e
example : tests check_1606ed57b61b_27 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省行政机构设置和编制管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128575f6b16af
原文节选
第四十一条（节选）　事业编制的全省性标准由省人民政府机构编制管理机关会同省财政部门和其他有关部门制定。
制定编制主体
-/
def check_1606ed57b61b_41 : Rule := ⟨"事业编制的全省性标准", "省人民政府机构", .prepare, "编制管理机关会同省财政部门和其他有关部门制定", false, false⟩
theorem rule_1606ed57b61b_41 (e : Evidence) :
    review check_1606ed57b61b_41 e = .missing ↔ gap check_1606ed57b61b_41 e :=
  gap_iff check_1606ed57b61b_41 e
example : tests check_1606ed57b61b_41 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省野生动物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171821349855a59
原文节选
第七条（节选）　省重点保护野生动物名录，由省人民政府组织科学评估后制定、调整并公布。
组织实施主体
-/
def check_325032f06bc0_7 : Rule := ⟨"省重点保护野生动物名录，", "省人民政府", .organize, "组织科学评估后制定、调整并公布", false, false⟩
theorem rule_325032f06bc0_7 (e : Evidence) :
    review check_325032f06bc0_7 e = .missing ↔ gap check_325032f06bc0_7 e :=
  gap_iff check_325032f06bc0_7 e
example : tests check_325032f06bc0_7 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166b04e5703089f
原文节选
第二十六条（节选）　铁路沿线的地质灾害风险隐患，属于铁路地界以内的，由铁路运输企业负责整治；
办理管理主体
-/
def check_e0da50bc38ba_26 : Rule := ⟨"铁路沿线的地质灾害风险隐患，属于铁路地界以内的，", "铁路运输企业", .administer, "负责整治", false, false⟩
theorem rule_e0da50bc38ba_26 (e : Evidence) :
    review check_e0da50bc38ba_26 e = .missing ↔ gap check_e0da50bc38ba_26 e :=
  gap_iff check_e0da50bc38ba_26 e
example : tests check_e0da50bc38ba_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第六条（节选）　县级以上人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作，其日常工作由本级人民政府地震工作主管部门承担。
办理管理主体
-/
def check_eb38f7e91d65_6 : Rule := ⟨"县级以上人民政府抗震救灾指挥机构负责统一领导、指挥和协调本行政区域的抗震救灾工作，其日常工作", "本级人民政府地震工作主管部门", .administer, "承担", false, false⟩
theorem rule_eb38f7e91d65_6 (e : Evidence) :
    review check_eb38f7e91d65_6 e = .missing ↔ gap check_eb38f7e91d65_6 e :=
  gap_iff check_eb38f7e91d65_6 e
example : tests check_eb38f7e91d65_6 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第十条（节选）　国家和省投资建设的省地震监测台网（站）由省人民政府地震工作主管部门负责管理。
办理管理主体
-/
def check_eb38f7e91d65_10 : Rule := ⟨"国家和省投资建设的省地震监测台网（站）", "省人民政府地震工作主管部门", .administer, "负责管理", false, false⟩
theorem rule_eb38f7e91d65_10 (e : Evidence) :
    review check_eb38f7e91d65_10 e = .missing ↔ gap check_eb38f7e91d65_10 e :=
  gap_iff check_eb38f7e91d65_10 e
example : tests check_eb38f7e91d65_10 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第十一条（节选）　专用地震监测台网（站）由建设单位负责建设、运行和维护，
办理管理主体
-/
def check_eb38f7e91d65_11 : Rule := ⟨"专用地震监测台网（站）", "建设单位", .administer, "负责建设、运行和维护", false, false⟩
theorem rule_eb38f7e91d65_11 (e : Evidence) :
    review check_eb38f7e91d65_11 e = .missing ↔ gap check_eb38f7e91d65_11 e :=
  gap_iff check_eb38f7e91d65_11 e
example : tests check_eb38f7e91d65_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《广东省预算审批监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f214f42ab1946
原文节选
第三十六条（节选）　未设立专门委员会的，由本级人民代表大会常务委员会有关工作机构向人民代表大会常务委员会提出关于本级预算调整方案的研究意见报告。
制定编制主体
-/
def check_591612901918_36 : Rule := ⟨"未设立专门委员会的，", "本级人民代表大会常务委员会有关工作机构向人民代表大会常务委员会", .prepare, "提出关于本级预算调整方案的研究意见报告", false, false⟩
theorem rule_591612901918_36 (e : Evidence) :
    review check_591612901918_36 e = .missing ↔ gap check_591612901918_36 e :=
  gap_iff check_591612901918_36 e
example : tests check_591612901918_36 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
