import LocalLaw.Designations

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第十九条（节选）　市人大常委会任命的国家机关工作人员，由市人大常委会颁发任命书。
办理管理主体
-/
def check_bf5276af94bf_19 : Rule := ⟨"市人大常委会任命的国家机关工作人员，", "市人大常委会", .administer, "颁发任命书", false, false⟩
theorem rule_bf5276af94bf_19 (e : Evidence) :
    review check_bf5276af94bf_19 e = .missing ↔ gap check_bf5276af94bf_19 e :=
  gap_iff check_bf5276af94bf_19 e
example : tests check_bf5276af94bf_19 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第三十二条（节选）　市人大常委会主任会议提出的撤职案，由市人大常委会会议审议。
决定审批主体
-/
def check_bf5276af94bf_32 : Rule := ⟨"市人大常委会主任会议提出的撤职案，", "市人大常委会会议", .decide, "审议", false, false⟩
theorem rule_bf5276af94bf_32 (e : Evidence) :
    review check_bf5276af94bf_32 e = .missing ↔ gap check_bf5276af94bf_32 e :=
  gap_iff check_bf5276af94bf_32 e
example : tests check_bf5276af94bf_32 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第六条（节选）　常务委员会会议每两个月至少举行一次，一般安排在双月举行，举行会议的日期由常务委员会主任会议决定。
决定审批主体
-/
def check_53f650789672_6 : Rule := ⟨"常务委员会会议每两个月至少举行一次，一般安排在双月举行，举行会议的日期", "常务委员会主任会议", .decide, "决定", false, false⟩
theorem rule_53f650789672_6 (e : Evidence) :
    review check_53f650789672_6 e = .missing ↔ gap check_53f650789672_6 e :=
  gap_iff check_53f650789672_6 e
example : tests check_53f650789672_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第八条（节选）　常务委员会会议议程草案由常务委员会主任会议拟定，
制定编制主体
-/
def check_53f650789672_8 : Rule := ⟨"常务委员会会议议程草案", "常务委员会主任会议", .prepare, "拟定", false, false⟩
theorem rule_53f650789672_8 (e : Evidence) :
    review check_53f650789672_8 e = .missing ↔ gap check_53f650789672_8 e :=
  gap_iff check_53f650789672_8 e
example : tests check_53f650789672_8 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第四十四条（节选）　常务委员会决定市人民检察院代理检察长的人选，由常务委员会和市人民检察院分别报西藏自治区人民代表大会常务委员会和西藏自治区人民检察院备案。
办理管理主体
-/
def check_53f650789672_44 : Rule := ⟨"常务委员会决定市人民检察院代理检察长的人选，", "常务委员会和市人民检察院分别报西藏自治区人民代表大会常务委员会和西藏自治区人民检察院", .administer, "备案", false, false⟩
theorem rule_53f650789672_44 (e : Evidence) :
    review check_53f650789672_44 e = .missing ↔ gap check_53f650789672_44 e :=
  gap_iff check_53f650789672_44 e
example : tests check_53f650789672_44 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第四十五条（节选）　常务委员会接受常务委员会组成人员、市人民政府市长和副市长、市监察委员会主任、市中级人民法院院长、市人民检察院检察长、专门委员会组成人员的辞职请求，由常务委员会报市人民代表大会备案。
办理管理主体
-/
def check_53f650789672_45 : Rule := ⟨"常务委员会接受常务委员会组成人员、市人民政府市长和副市长、市监察委员会主任、市中级人民法院院长、市人民检察院检察长、专门委员会组成人员的辞职请求，", "常务委员会报市人民代表大会", .administer, "备案", false, false⟩
theorem rule_53f650789672_45 (e : Evidence) :
    review check_53f650789672_45 e = .missing ↔ gap check_53f650789672_45 e :=
  gap_iff check_53f650789672_45 e
example : tests check_53f650789672_45 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790744a8d75ecc
原文节选
第四十七条（节选）　向本级人民代表大会代表通报和向社会公布的内容、方式，由常务委员会主任会议决定。
决定审批主体
-/
def check_53f650789672_47 : Rule := ⟨"向本级人民代表大会代表通报和向社会公布的内容、方式，", "常务委员会主任会议", .decide, "决定", false, false⟩
theorem rule_53f650789672_47 (e : Evidence) :
    review check_53f650789672_47 e = .missing ↔ gap check_53f650789672_47 e :=
  gap_iff check_53f650789672_47 e
example : tests check_53f650789672_47 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第六条（节选）　会议召开的日期，由市人民代表大会常务委员会决定并予以公布。
决定审批主体
-/
def check_ebd26707a46a_6 : Rule := ⟨"会议召开的日期，", "市人民代表大会常务委员会", .decide, "决定并予以公布", false, false⟩
theorem rule_ebd26707a46a_6 (e : Evidence) :
    review check_ebd26707a46a_6 e = .missing ↔ gap check_ebd26707a46a_6 e :=
  gap_iff check_ebd26707a46a_6 e
example : tests check_ebd26707a46a_6 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第二十条（节选）　市人民代表大会的议案和有关报告，由各代表团全体会议审议。
决定审批主体
-/
def check_ebd26707a46a_20 : Rule := ⟨"市人民代表大会的议案和有关报告，", "各代表团全体会议", .decide, "审议", false, false⟩
theorem rule_ebd26707a46a_20 (e : Evidence) :
    review check_ebd26707a46a_20 e = .missing ↔ gap check_ebd26707a46a_20 e :=
  gap_iff check_ebd26707a46a_20 e
example : tests check_ebd26707a46a_20 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第二十五条（节选）　举行秘密会议，经主席团征求各代表团的意见后，由主席团会议决定。
决定审批主体
-/
def check_ebd26707a46a_25 : Rule := ⟨"举行秘密会议，经主席团征求各代表团的意见后，", "主席团会议", .decide, "决定", false, false⟩
theorem rule_ebd26707a46a_25 (e : Evidence) :
    review check_ebd26707a46a_25 e = .missing ↔ gap check_ebd26707a46a_25 e :=
  gap_iff check_ebd26707a46a_25 e
example : tests check_ebd26707a46a_25 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第八条（节选）　立法规划和年度立法计划由市人民代表大会常务委员会法制工作委员会组织编制，
组织实施主体
-/
def check_44fe35306cd6_8 : Rule := ⟨"立法规划和年度立法计划", "市人民代表大会常务委员会法制工作委员会", .organize, "组织编制", false, false⟩
theorem rule_44fe35306cd6_8 (e : Evidence) :
    review check_44fe35306cd6_8 e = .missing ↔ gap check_44fe35306cd6_8 e :=
  gap_iff check_44fe35306cd6_8 e
example : tests check_44fe35306cd6_8 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第五十四条（节选）　地方性法规解释草案由市人民代表大会常务委员会主任会议决定列入市人民代表大会常务委员会会议议程。
决定审批主体
-/
def check_44fe35306cd6_54 : Rule := ⟨"地方性法规解释草案", "市人民代表大会常务委员会主任会议", .decide, "决定列入市人民代表大会常务委员会会议议程", false, false⟩
theorem rule_44fe35306cd6_54 (e : Evidence) :
    review check_44fe35306cd6_54 e = .missing ↔ gap check_44fe35306cd6_54 e :=
  gap_iff check_44fe35306cd6_54 e
example : tests check_44fe35306cd6_54 =
    [.met, .missing, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197a0f4bb2d61c7
原文节选
第五十九条（节选）　经自治区人民代表大会常务委员会批准的地方性法规，由市人民代表大会常务委员会发布公告予以公布。
公告发布主体
-/
def check_44fe35306cd6_59 : Rule := ⟨"经自治区人民代表大会常务委员会批准的地方性法规，", "市人民代表大会常务委员会", .publish, "发布公告予以公布", false, false⟩
theorem rule_44fe35306cd6_59 (e : Evidence) :
    review check_44fe35306cd6_59 e = .missing ↔ gap check_44fe35306cd6_59 e :=
  gap_iff check_44fe35306cd6_59 e
example : tests check_44fe35306cd6_59 =
    [.missing, .missing, .missing, .met, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文节选
第十一条（节选）　属于集体所有的，由集体经济组织负责；
办理管理主体
-/
def check_3a6084630615_11 : Rule := ⟨"属于集体所有的，", "集体经济组织", .administer, "负责", false, false⟩
theorem rule_3a6084630615_11 (e : Evidence) :
    review check_3a6084630615_11 e = .missing ↔ gap check_3a6084630615_11 e :=
  gap_iff check_3a6084630615_11 e
example : tests check_3a6084630615_11 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第十一条（节选）　县人民政府所在地镇的总体规划由县人民政府组织编制，
组织实施主体
-/
def check_e7117aa80d4e_11 : Rule := ⟨"县人民政府所在地镇的总体规划", "县人民政府", .organize, "组织编制", false, false⟩
theorem rule_e7117aa80d4e_11 (e : Evidence) :
    review check_e7117aa80d4e_11 e = .missing ↔ gap check_e7117aa80d4e_11 e :=
  gap_iff check_e7117aa80d4e_11 e
example : tests check_e7117aa80d4e_11 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第十六条（节选）　县所辖的其他镇的控制性详细规划由镇人民政府组织编制，
组织实施主体
-/
def check_e7117aa80d4e_16 : Rule := ⟨"县所辖的其他镇的控制性详细规划", "镇人民政府", .organize, "组织编制", false, false⟩
theorem rule_e7117aa80d4e_16 (e : Evidence) :
    review check_e7117aa80d4e_16 e = .missing ↔ gap check_e7117aa80d4e_16 e :=
  gap_iff check_e7117aa80d4e_16 e
example : tests check_e7117aa80d4e_16 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第六十九条（节选）　尚可采取改正措施消除对规划实施的影响的，由自然资源行政主管部门责令限期改正，
责令改正主体
-/
def check_e7117aa80d4e_69 : Rule := ⟨"尚可采取改正措施消除对规划实施的影响的，", "自然资源行政主管部门", .orderCorrection, "责令限期改正", false, false⟩
theorem rule_e7117aa80d4e_69 (e : Evidence) :
    review check_e7117aa80d4e_69 e = .missing ↔ gap check_e7117aa80d4e_69 e :=
  gap_iff check_e7117aa80d4e_69 e
example : tests check_e7117aa80d4e_69 =
    [.missing, .missing, .missing, .missing, .missing, .met, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第二十六条（节选）　本办法具体应用中的问题，由市人民政府负责解释。
办理管理主体
-/
def check_4ea976024e74_26 : Rule := ⟨"本办法具体应用中的问题，", "市人民政府", .administer, "负责解释", false, false⟩
theorem rule_4ea976024e74_26 (e : Evidence) :
    review check_4ea976024e74_26 e = .missing ↔ gap check_4ea976024e74_26 e :=
  gap_iff check_4ea976024e74_26 e
example : tests check_4ea976024e74_26 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
原文节选
第十一条（节选）　在自然保护区的实验区内开展参观考察、旅游活动的，由自然保护区管理机构编制方案，
制定编制主体
-/
def check_debea8418514_11 : Rule := ⟨"在自然保护区的实验区内开展参观考察、旅游活动的，", "自然保护区管理机构", .prepare, "编制方案", false, false⟩
theorem rule_debea8418514_11 (e : Evidence) :
    review check_debea8418514_11 e = .missing ↔ gap check_debea8418514_11 e :=
  gap_iff check_debea8418514_11 e
example : tests check_debea8418514_11 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第九条（节选）　水利工程管理范围，由市、县（区）人民政府水行政主管部门提出方案，
制定编制主体
-/
def check_f6f1d07f3e52_9 : Rule := ⟨"水利工程管理范围，", "市、县（区）人民政府水行政主管部门", .prepare, "提出方案", false, false⟩
theorem rule_f6f1d07f3e52_9 (e : Evidence) :
    review check_f6f1d07f3e52_9 e = .missing ↔ gap check_f6f1d07f3e52_9 e :=
  gap_iff check_f6f1d07f3e52_9 e
example : tests check_f6f1d07f3e52_9 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第十四条（节选）　受益范围在两个村以上的水利工程，由乡镇人民政府管理。
办理管理主体
-/
def check_f6f1d07f3e52_14 : Rule := ⟨"受益范围在两个村以上的水利工程，", "乡镇人民政府", .administer, "管理", false, false⟩
theorem rule_f6f1d07f3e52_14 (e : Evidence) :
    review check_f6f1d07f3e52_14 e = .missing ↔ gap check_f6f1d07f3e52_14 e :=
  gap_iff check_f6f1d07f3e52_14 e
example : tests check_f6f1d07f3e52_14 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977c118dc35cb5
原文节选
第二十三条（节选）　逾期不清除的，由水行政主管部门组织清除，
组织实施主体
-/
def check_f6f1d07f3e52_23 : Rule := ⟨"逾期不清除的，", "水行政主管部门", .organize, "组织清除", false, false⟩
theorem rule_f6f1d07f3e52_23 (e : Evidence) :
    review check_f6f1d07f3e52_23 e = .missing ↔ gap check_f6f1d07f3e52_23 e :=
  gap_iff check_f6f1d07f3e52_23 e
example : tests check_f6f1d07f3e52_23 =
    [.missing, .met, .missing, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第四十七条（节选）　物业管理联席会议由街道办事处、乡镇人民政府负责组织召集，
办理管理主体
-/
def check_6ce3c5d2fad8_47 : Rule := ⟨"物业管理联席会议", "街道办事处、乡镇人民政府", .administer, "负责组织召集", false, false⟩
theorem rule_6ce3c5d2fad8_47 (e : Evidence) :
    review check_6ce3c5d2fad8_47 e = .missing ↔ gap check_6ce3c5d2fad8_47 e :=
  gap_iff check_6ce3c5d2fad8_47 e
example : tests check_6ce3c5d2fad8_47 =
    [.missing, .missing, .missing, .missing, .met, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第七十七条（节选）　临时管理规约、管理规约、业主大会议事规则、业主委员会工作规则示范文本由市住房和城乡建设主管部门制定。
制定编制主体
-/
def check_6ce3c5d2fad8_77 : Rule := ⟨"临时管理规约、管理规约、业主大会议事规则、业主委员会工作规则示范文本", "市住房和城乡建设主管部门", .prepare, "制定", false, false⟩
theorem rule_6ce3c5d2fad8_77 (e : Evidence) :
    review check_6ce3c5d2fad8_77 e = .missing ↔ gap check_6ce3c5d2fad8_77 e :=
  gap_iff check_6ce3c5d2fad8_77 e
example : tests check_6ce3c5d2fad8_77 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第十三条（节选）　选任配备网格长、网格指导员、网格员的具体办法，由市网格化服务管理工作主管部门制定。
制定编制主体
-/
def check_03d3aea62d63_13 : Rule := ⟨"选任配备网格长、网格指导员、网格员的具体办法，", "市网格化服务管理工作主管部门", .prepare, "制定", false, false⟩
theorem rule_03d3aea62d63_13 (e : Evidence) :
    review check_03d3aea62d63_13 e = .missing ↔ gap check_03d3aea62d63_13 e :=
  gap_iff check_03d3aea62d63_13 e
example : tests check_03d3aea62d63_13 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

/- 《拉萨市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1348b7c9588b
原文节选
第二十八条（节选）　专属网格的具体管理办法，由市网格化服务管理工作主管部门制定。
制定编制主体
-/
def check_03d3aea62d63_28 : Rule := ⟨"专属网格的具体管理办法，", "市网格化服务管理工作主管部门", .prepare, "制定", false, false⟩
theorem rule_03d3aea62d63_28 (e : Evidence) :
    review check_03d3aea62d63_28 e = .missing ↔ gap check_03d3aea62d63_28 e :=
  gap_iff check_03d3aea62d63_28 e
example : tests check_03d3aea62d63_28 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
