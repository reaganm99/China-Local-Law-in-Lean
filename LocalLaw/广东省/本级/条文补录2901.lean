import LocalLaw.Recipients

/- 按具体表述核对接收对象、通知或申请等动作、所涉事项与明示修饰语。未另列事项时须按全文核实。
主体、前置条件、例外和时点依据完整原文及适用事实另核。行动内容保留其内部并列及选择关系。
只检查引文是否明示“有权”“可以”或“应当、必须”。notStated 不否定其他依据，也不代表禁止。
不能据此推断申请自动获准或推断当事人已完成规定程序。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Recipients

/- 《广东省东江西江北江韩江流域水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858f6ed1855
原文节选
第十五条（节选）　需要在年度水量调度计划外使用其他地级以上市计划内水量分配指标的，应当向流域管理机构提出申请，
义务接收对象核对
-/
def check_7ddfa9096da2_15 : Rule := ⟨"需要在年度水量调度计划外使用其他地级以上市计划内水量分配指标的，", .obligation, none, "流域管理机构", "提出", "申请"⟩
theorem rule_7ddfa9096da2_15 (e : Evidence) (c : Claim) :
    review check_7ddfa9096da2_15 e c = .matched ↔ matchesRule check_7ddfa9096da2_15 e c :=
  matches_iff check_7ddfa9096da2_15 e c
example : tests check_7ddfa9096da2_15 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第二十四条（节选）　列入会议议程的议案，提案人应当向会议提出关于议案的说明和有关材料。
义务接收对象核对
-/
def check_716516e12e56_24 : Rule := ⟨"列入会议议程的议案，提案人", .obligation, none, "会议", "提出", "关于议案的说明和有关材料"⟩
theorem rule_716516e12e56_24 (e : Evidence) (c : Claim) :
    review check_716516e12e56_24 e c = .matched ↔ matchesRule check_716516e12e56_24 e c :=
  matches_iff check_716516e12e56_24 e c
example : tests check_716516e12e56_24 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广东省医疗废物管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ceddc30eca
原文节选
第二十五条（节选）　从事医疗废物集中处置活动的单位，应当向地级以上市人民政府环境保护行政主管部门申请领取经营许可证；
义务接收对象核对
-/
def check_2ea226a6781a_25 : Rule := ⟨"从事医疗废物集中处置活动的单位，", .obligation, none, "地级以上市人民政府环境保护行政主管部门", "申请", "领取经营许可证"⟩
theorem rule_2ea226a6781a_25 (e : Evidence) (c : Claim) :
    review check_2ea226a6781a_25 e c = .matched ↔ matchesRule check_2ea226a6781a_25 e c :=
  matches_iff check_2ea226a6781a_25 e c
example : tests check_2ea226a6781a_25 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac543303ff9
原文节选
第十三条（节选）　符合条件而没有申报历史文化名镇、名村的，省人民政府住房城乡建设主管部门会同文物主管部门组织专家论证后，可以向县级人民政府提出申报建议；
可选程序对象核对
-/
def check_4d2c208bd80d_13 : Rule := ⟨"符合条件而没有申报历史文化名镇、名村的，省人民政府住房城乡建设主管部门会同文物主管部门组织专家论证后，", .permission, none, "县级人民政府", "提出", "申报建议"⟩
theorem rule_4d2c208bd80d_13 (e : Evidence) (c : Claim) :
    review check_4d2c208bd80d_13 e c = .matched ↔ matchesRule check_4d2c208bd80d_13 e c :=
  matches_iff check_4d2c208bd80d_13 e c
example : tests check_4d2c208bd80d_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广东省各级人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818225750b018286ef5f173fdd
原文节选
第十八条（节选）　县级以上地方各级人民政府、监察委员会、人民法院和人民检察院，可以向本级人民代表大会常务委员会提出对本办法第十六条所列国家工作人员的撤职案。
可选程序对象核对
-/
def check_a81b6e60a31f_18 : Rule := ⟨"县级以上地方各级人民政府、监察委员会、人民法院和人民检察院，", .permission, none, "本级人民代表大会常务委员会", "提出", "对本办法第十六条所列国家工作人员的撤职案"⟩
theorem rule_a81b6e60a31f_18 (e : Evidence) (c : Claim) :
    review check_a81b6e60a31f_18 e c = .matched ↔ matchesRule check_a81b6e60a31f_18 e c :=
  matches_iff check_a81b6e60a31f_18 e c
example : tests check_a81b6e60a31f_18 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广东省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6ed142614
原文节选
第二十条（节选）　以国名、省名等行政区域名称冠名的建筑物、住宅区的命名、更名，建设单位应当向所在地地名主管部门提出申请，
义务接收对象核对
-/
def check_de589094c9ee_20 : Rule := ⟨"以国名、省名等行政区域名称冠名的建筑物、住宅区的命名、更名，建设单位", .obligation, none, "所在地地名主管部门", "提出", "申请"⟩
theorem rule_de589094c9ee_20 (e : Evidence) (c : Claim) :
    review check_de589094c9ee_20 e c = .matched ↔ matchesRule check_de589094c9ee_20 e c :=
  matches_iff check_de589094c9ee_20 e c
example : tests check_de589094c9ee_20 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第十三条（节选）　一切国家机关、各政党和各社会团体、各企业事业组织、公民都可以向省人民代表大会常务委员会提出制定、修改、废止地方性法规的建议，
可选程序对象核对
-/
def check_a9ef6a47ad76_13 : Rule := ⟨"一切国家机关、各政党和各社会团体、各企业事业组织、公民都", .permission, none, "省人民代表大会常务委员会", "提出", "制定、修改、废止地方性法规的建议"⟩
theorem rule_a9ef6a47ad76_13 (e : Evidence) (c : Claim) :
    review check_a9ef6a47ad76_13 e c = .matched ↔ matchesRule check_a9ef6a47ad76_13 e c :=
  matches_iff check_a9ef6a47ad76_13 e c
example : tests check_a9ef6a47ad76_13 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第二十五条（节选）　省人民代表大会主席团可以向省人民代表大会提出地方性法规案，
可选程序对象核对
-/
def check_a9ef6a47ad76_25 : Rule := ⟨"省人民代表大会主席团", .permission, none, "省人民代表大会", "提出", "地方性法规案"⟩
theorem rule_a9ef6a47ad76_25 (e : Evidence) (c : Claim) :
    review check_a9ef6a47ad76_25 e c = .matched ↔ matchesRule check_a9ef6a47ad76_25 e c :=
  matches_iff check_a9ef6a47ad76_25 e c
example : tests check_a9ef6a47ad76_25 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第四十一条（节选）　主任会议可以向常务委员会提出地方性法规案，
可选程序对象核对
-/
def check_a9ef6a47ad76_41 : Rule := ⟨"主任会议", .permission, none, "常务委员会", "提出", "地方性法规案"⟩
theorem rule_a9ef6a47ad76_41 (e : Evidence) (c : Claim) :
    review check_a9ef6a47ad76_41 e c = .matched ↔ matchesRule check_a9ef6a47ad76_41 e c :=
  matches_iff check_a9ef6a47ad76_41 e c
example : tests check_a9ef6a47ad76_41 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广东省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb799c2b1a
原文节选
第二十五条（节选）　依法需要修改城乡规划的，组织编制机关应当向原审批机关提出申请，
义务接收对象核对
-/
def check_af315c3996bd_25 : Rule := ⟨"依法需要修改城乡规划的，组织编制机关", .obligation, none, "原审批机关", "提出", "申请"⟩
theorem rule_af315c3996bd_25 (e : Evidence) (c : Claim) :
    review check_af315c3996bd_25 e c = .matched ↔ matchesRule check_af315c3996bd_25 e c :=
  matches_iff check_af315c3996bd_25 e c
example : tests check_af315c3996bd_25 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广东省城镇房屋租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5e27fa7094b
原文节选
第二十四条（节选）　当事人没有在租赁合同中订立仲裁条款，事后又没有达成书面仲裁协议的，可以向人民法院提起诉讼。
可选程序对象核对
-/
def check_82befb60cb79_24 : Rule := ⟨"当事人没有在租赁合同中订立仲裁条款，事后又没有达成书面仲裁协议的，", .permission, none, "人民法院", "提起", "诉讼"⟩
theorem rule_82befb60cb79_24 (e : Evidence) (c : Claim) :
    review check_82befb60cb79_24 e c = .matched ↔ matchesRule check_82befb60cb79_24 e c :=
  matches_iff check_82befb60cb79_24 e c
example : tests check_82befb60cb79_24 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第四十三条（节选）　符合临时救助条件的家庭暴力受害人可以依法向户籍所在地（居住地）的乡镇人民政府、街道办事处提出临时救助申请。
可选程序对象核对
-/
def check_ba712d508c39_43 : Rule := ⟨"符合临时救助条件的家庭暴力受害人", .permission, some "依法", "户籍所在地（居住地）的乡镇人民政府、街道办事处", "提出", "临时救助申请"⟩
theorem rule_ba712d508c39_43 (e : Evidence) (c : Claim) :
    review check_ba712d508c39_43 e c = .matched ↔ matchesRule check_ba712d508c39_43 e c :=
  matches_iff check_ba712d508c39_43 e c
example : tests check_ba712d508c39_43 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .modifierGap, .pending, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第十二条（节选）　由水利工程提供生产、生活和其他用水服务的单位和个人，应当向水利工程管理单位缴纳水费。
义务接收对象核对
-/
def check_986893156eb5_12 : Rule := ⟨"由水利工程提供生产、生活和其他用水服务的单位和个人，", .obligation, none, "水利工程管理单位", "缴纳", "水费"⟩
theorem rule_986893156eb5_12 (e : Evidence) (c : Claim) :
    review check_986893156eb5_12 e c = .matched ↔ matchesRule check_986893156eb5_12 e c :=
  matches_iff check_986893156eb5_12 e c
example : tests check_986893156eb5_12 .mustProceed =
    [.notStated, .notStated, .matched, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

/- 《广东省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f2175a3551b32
原文节选
第十二条（节选）　公民、法人和其他组织认为某项非物质文化遗产体现优秀传统文化，具有历史、文学、艺术、科学价值，可以向文化主管部门提出列入非物质文化遗产代表性项目名录的建议。
可选程序对象核对
-/
def check_f545c813c3d9_12 : Rule := ⟨"公民、法人和其他组织认为某项非物质文化遗产体现优秀传统文化，具有历史、文学、艺术、科学价值，", .permission, none, "文化主管部门", "提出", "列入非物质文化遗产代表性项目名录的建议"⟩
theorem rule_f545c813c3d9_12 (e : Evidence) (c : Claim) :
    review check_f545c813c3d9_12 e c = .matched ↔ matchesRule check_f545c813c3d9_12 e c :=
  matches_iff check_f545c813c3d9_12 e c
example : tests check_f545c813c3d9_12 .mayProceed =
    [.notStated, .matched, .notStated, .notStated, .matched, .matched, .outside, .recipientGap,
     .actionGap, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
