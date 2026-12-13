import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第五十五条（节选）　塞罕坝森林草原火灾信息由省人民政府森林草原防灭火指挥机构或者省人民政府林业和草原主管部门按照规定向社会发布。
明列依据与办理记录核对
-/
def check_53829ec33b70_55 : Rule :=
  ⟨"塞罕坝森林草原火灾信息由省人民政府森林草原防灭火指挥机构或者省人民政府林业和草原主管部门", .record, .rule, "按照规定", "向社会发布"⟩
theorem rule_53829ec33b70_55 (e : Evidence) :
    review check_53829ec33b70_55 e = .matched ↔ confirmed check_53829ec33b70_55 e :=
  matched_iff check_53829ec33b70_55 e
example : tests check_53829ec33b70_55 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第五十三条（节选）　在人力资源服务机构中，根据中国共产党章程及有关规定，建立党的组织并开展活动，
明列依据与办理记录核对
-/
def check_5e84e09d7002_53 : Rule :=
  ⟨"在人力资源服务机构中，", .record, .rule, "根据中国共产党章程及有关规定", "建立党的组织并开展活动"⟩
theorem rule_5e84e09d7002_53 (e : Evidence) :
    review check_5e84e09d7002_53 e = .matched ↔ confirmed check_5e84e09d7002_53 e :=
  matched_iff check_5e84e09d7002_53 e
example : tests check_5e84e09d7002_53 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省人民代表大会常务委员会关于加强建筑市场监督管理的决定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bc118c5772e08
原文节选
第四条（节选）　设区的市、县（市、区）住房城乡建设行政主管部门、城市管理综合行政执法部门按照职责分工直接负责本级行政区域内建筑市场监督管理工作。
明列依据与办理记录核对
-/
def check_3689c9359565_4 : Rule :=
  ⟨"设区的市、县（市、区）住房城乡建设行政主管部门、城市管理综合行政执法部门", .record, .division, "按照职责分工", "直接负责本级行政区域内建筑市场监督管理工作"⟩
theorem rule_3689c9359565_4 (e : Evidence) :
    review check_3689c9359565_4 e = .matched ↔ confirmed check_3689c9359565_4 e :=
  matched_iff check_3689c9359565_4 e
example : tests check_3689c9359565_4 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《河北省人民代表大会常务委员会组成人员参加执法检查和视察活动的办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817486e57dc
原文节选
第四条（节选）　常委会组成人员应当按照要求参加常委会的执法检查和视察活动，
明列依据与办理记录核对
-/
def check_375e6b6ffb18_4 : Rule :=
  ⟨"常委会组成人员", .duty, .requirement, "按照要求", "参加常委会的执法检查和视察活动"⟩
theorem rule_375e6b6ffb18_4 (e : Evidence) :
    review check_375e6b6ffb18_4 e = .matched ↔ confirmed check_375e6b6ffb18_4 e :=
  matched_iff check_375e6b6ffb18_4 e
example : tests check_375e6b6ffb18_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第四十九条（节选）　宣誓仪式依照《河北省实施宪法宣誓制度办法》的规定执行。
明列依据与办理记录核对
-/
def check_e331197abdc3_49 : Rule :=
  ⟨"宣誓仪式", .record, .rule, "依照《河北省实施宪法宣誓制度办法》的规定", "执行"⟩
theorem rule_e331197abdc3_49 (e : Evidence) :
    review check_e331197abdc3_49 e = .matched ↔ confirmed check_e331197abdc3_49 e :=
  matched_iff check_e331197abdc3_49 e
example : tests check_e331197abdc3_49 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2530cfc3cf7
原文节选
第三十条（节选）　公司制企业的董事会、监事会中职工代表的数量，依照《中华人民共和国公司法》等法律的有关规定执行。
明列依据与办理记录核对
-/
def check_0137303619b7_30 : Rule :=
  ⟨"公司制企业的董事会、监事会中职工代表的数量，", .record, .rule, "依照《中华人民共和国公司法》等法律的有关规定", "执行"⟩
theorem rule_0137303619b7_30 (e : Evidence) :
    review check_0137303619b7_30 e = .matched ↔ confirmed check_0137303619b7_30 e :=
  matched_iff check_0137303619b7_30 e
example : tests check_0137303619b7_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省促进企业技术创新条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688303f28b1887
原文节选
第二十六条（节选）　企业技术创新活动依照法律、行政法规和国家规定享受税收优惠。
明列依据与办理记录核对
-/
def check_7f143edc13b5_26 : Rule :=
  ⟨"企业技术创新活动", .record, .rule, "依照法律、行政法规和国家规定", "享受税收优惠"⟩
theorem rule_7f143edc13b5_26 (e : Evidence) :
    review check_7f143edc13b5_26 e = .matched ↔ confirmed check_7f143edc13b5_26 e :=
  matched_iff check_7f143edc13b5_26 e
example : tests check_7f143edc13b5_26 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第二十八条（节选）　水泥、预拌混凝土、预拌砂浆和水泥制品生产企业应当依照统计法律、法规的规定，向当地人民政府散装水泥行政主管部门报送有关统计报表。
明列依据与办理记录核对
-/
def check_9a942f8bab6c_28 : Rule :=
  ⟨"水泥、预拌混凝土、预拌砂浆和水泥制品生产企业", .duty, .rule, "依照统计法律、法规的规定", "向当地人民政府散装水泥行政主管部门报送有关统计报表"⟩
theorem rule_9a942f8bab6c_28 (e : Evidence) :
    review check_9a942f8bab6c_28 e = .matched ↔ confirmed check_9a942f8bab6c_28 e :=
  matched_iff check_9a942f8bab6c_28 e
example : tests check_9a942f8bab6c_28 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第四十九条（节选）　国有企业、事业单位按照规定对完成、转化职务科技成果作出重要贡献的人员给予奖励和报酬的支出计入当年本单位工资总额，
明列依据与办理记录核对
-/
def check_71bf86719977_49 : Rule :=
  ⟨"国有企业、事业单位", .record, .rule, "按照规定", "对完成、转化职务科技成果作出重要贡献的人员给予奖励和报酬的支出计入当年本单位工资总额"⟩
theorem rule_71bf86719977_49 (e : Evidence) :
    review check_71bf86719977_49 e = .matched ↔ confirmed check_71bf86719977_49 e :=
  matched_iff check_71bf86719977_49 e
example : tests check_71bf86719977_49 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第十五条（节选）　使用财政性资金新建、改建、扩建的信息化项目，应当按照固定资产投资管理程序执行，
明列依据与办理记录核对
-/
def check_c9b994ca9f88_15 : Rule :=
  ⟨"使用财政性资金新建、改建、扩建的信息化项目，", .duty, .process, "按照固定资产投资管理程序", "执行"⟩
theorem rule_c9b994ca9f88_15 (e : Evidence) :
    review check_c9b994ca9f88_15 e = .matched ↔ confirmed check_c9b994ca9f88_15 e :=
  matched_iff check_c9b994ca9f88_15 e
example : tests check_c9b994ca9f88_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第十条（节选）　县乡两级人民代表大会少数民族应选代表名额，按照选举法第五章有关规定确定。
明列依据与办理记录核对
-/
def check_8cc259167bfe_10 : Rule :=
  ⟨"县乡两级人民代表大会少数民族应选代表名额，", .record, .rule, "按照选举法第五章有关规定", "确定"⟩
theorem rule_8cc259167bfe_10 (e : Evidence) :
    review check_8cc259167bfe_10 e = .matched ↔ confirmed check_8cc259167bfe_10 e :=
  matched_iff check_8cc259167bfe_10 e
example : tests check_8cc259167bfe_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第三十五条（节选）　书刊条码的管理按国家有关规定执行。
明列依据与办理记录核对
-/
def check_a64179e8574b_35 : Rule :=
  ⟨"书刊条码的管理", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_a64179e8574b_35 (e : Evidence) :
    review check_a64179e8574b_35 e = .matched ↔ confirmed check_a64179e8574b_35 e :=
  matched_iff check_a64179e8574b_35 e
example : tests check_a64179e8574b_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第四十四条（节选）　涉及到房地产转让的，按照房地产转让相关法律、法规的规定办理房地产转让手续。
明列依据与办理记录核对
-/
def check_ee9f3207d4c1_44 : Rule :=
  ⟨"涉及到房地产转让的，", .record, .rule, "按照房地产转让相关法律、法规的规定", "办理房地产转让手续"⟩
theorem rule_ee9f3207d4c1_44 (e : Evidence) :
    review check_ee9f3207d4c1_44 e = .matched ↔ confirmed check_ee9f3207d4c1_44 e :=
  matched_iff check_ee9f3207d4c1_44 e
example : tests check_ee9f3207d4c1_44 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第七十五条（节选）　设区的市人民代表大会及其常务委员会可以根据区域协调发展的需要，在立法权限内开展协同立法，
明列依据与可选行为核对
-/
def check_acb76ce5812d_75 : Rule :=
  ⟨"设区的市人民代表大会及其常务委员会", .option, .need, "根据区域协调发展的需要", "在立法权限内开展协同立法"⟩
theorem rule_acb76ce5812d_75 (e : Evidence) :
    review check_acb76ce5812d_75 e = .matched ↔ confirmed check_acb76ce5812d_75 e :=
  matched_iff check_acb76ce5812d_75 e
example : tests check_acb76ce5812d_75 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第二十七条（节选）　勘查出资人应当根据地质勘查的特点和技术要求，选择具有相应资格的勘查单位，
明列依据与办理记录核对
-/
def check_edd9a7f1d50c_27 : Rule :=
  ⟨"勘查出资人", .duty, .requirement, "根据地质勘查的特点和技术要求", "选择具有相应资格的勘查单位"⟩
theorem rule_edd9a7f1d50c_27 (e : Evidence) :
    review check_edd9a7f1d50c_27 e = .matched ↔ confirmed check_edd9a7f1d50c_27 e :=
  matched_iff check_edd9a7f1d50c_27 e
example : tests check_edd9a7f1d50c_27 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第三十二条（节选）　城市、县人民政府应当结合经济社会发展水平和当地实际情况，依据城市总体规划、近期建设规划，
实际情况和需要核对
-/
def check_0713ee63705a_32 : Rule :=
  ⟨"城市、县人民政府", .duty, .circumstance, "结合经济社会发展水平和当地实际情况", "依据城市总体规划、近期建设规划"⟩
theorem rule_0713ee63705a_32 (e : Evidence) :
    review check_0713ee63705a_32 e = .matched ↔ confirmed check_0713ee63705a_32 e :=
  matched_iff check_0713ee63705a_32 e
example : tests check_0713ee63705a_32 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第四十五条（节选）　具体实施办法，依照国家和省人民政府有关规定执行。
明列依据与办理记录核对
-/
def check_204ded70c591_45 : Rule :=
  ⟨"具体实施办法，", .record, .rule, "依照国家和省人民政府有关规定", "执行"⟩
theorem rule_204ded70c591_45 (e : Evidence) :
    review check_204ded70c591_45 e = .matched ↔ confirmed check_204ded70c591_45 e :=
  matched_iff check_204ded70c591_45 e
example : tests check_204ded70c591_45 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第五条（节选）　各级人民政府及其有关部门、负责多元化解纠纷指导工作的机构、人民法院、人民检察院、人民团体、基层群众性自治组织、企事业单位和其他社会组织，按照职责分工建立风险预防、排查分析、依法处理等制度，
明列依据与办理记录核对
-/
def check_e8c1c5396bf2_5 : Rule :=
  ⟨"各级人民政府及其有关部门、负责多元化解纠纷指导工作的机构、人民法院、人民检察院、人民团体、基层群众性自治组织、企事业单位和其他社会组织，", .record, .division, "按照职责分工", "建立风险预防、排查分析、依法处理等制度"⟩
theorem rule_e8c1c5396bf2_5 (e : Evidence) :
    review check_e8c1c5396bf2_5 e = .matched ↔ confirmed check_e8c1c5396bf2_5 e :=
  matched_iff check_e8c1c5396bf2_5 e
example : tests check_e8c1c5396bf2_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第三十一条（节选）　见义勇为行为人因实施见义勇为行为死亡的，其家庭致孤成员按照规定纳入城市社会福利机构或者农村五保供养范围，
明列依据与办理记录核对
-/
def check_98777e5c8912_31 : Rule :=
  ⟨"见义勇为行为人因实施见义勇为行为死亡的，其家庭致孤成员", .record, .rule, "按照规定", "纳入城市社会福利机构或者农村五保供养范围"⟩
theorem rule_98777e5c8912_31 (e : Evidence) :
    review check_98777e5c8912_31 e = .matched ↔ confirmed check_98777e5c8912_31 e :=
  matched_iff check_98777e5c8912_31 e
example : tests check_98777e5c8912_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第六十二条（节选）　社会组织或者个人依法举办的民办学校实施义务教育的，依照《中华人民共和国民办教育促进法》有关规定执行；
明列依据与办理记录核对
-/
def check_f9114d1f9da8_62 : Rule :=
  ⟨"社会组织或者个人依法举办的民办学校实施义务教育的，", .record, .rule, "依照《中华人民共和国民办教育促进法》有关规定", "执行"⟩
theorem rule_f9114d1f9da8_62 (e : Evidence) :
    review check_f9114d1f9da8_62 e = .matched ↔ confirmed check_f9114d1f9da8_62 e :=
  matched_iff check_f9114d1f9da8_62 e
example : tests check_f9114d1f9da8_62 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第五十九条（节选）　调查委员会的人员组成、开展工作的程序与要求，依照监督法的有关规定执行。
明列依据与办理记录核对
-/
def check_8d5e0ad5b425_59 : Rule :=
  ⟨"调查委员会的人员组成、开展工作的程序与要求，", .record, .rule, "依照监督法的有关规定", "执行"⟩
theorem rule_8d5e0ad5b425_59 (e : Evidence) :
    review check_8d5e0ad5b425_59 e = .matched ↔ confirmed check_8d5e0ad5b425_59 e :=
  matched_iff check_8d5e0ad5b425_59 e
example : tests check_8d5e0ad5b425_59 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第三十三条（节选）　公司制企业的董事会、监事会中职工代表的产生，依照公司法的有关规定执行。
明列依据与办理记录核对
-/
def check_a3679e52960b_33 : Rule :=
  ⟨"公司制企业的董事会、监事会中职工代表的产生，", .record, .rule, "依照公司法的有关规定", "执行"⟩
theorem rule_a3679e52960b_33 (e : Evidence) :
    review check_a3679e52960b_33 e = .matched ↔ confirmed check_a3679e52960b_33 e :=
  matched_iff check_a3679e52960b_33 e
example : tests check_a3679e52960b_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第十五条（节选）　在志愿服务组织中，根据中国共产党章程的规定，设立中国共产党的组织，
明列依据与办理记录核对
-/
def check_7e0768fe959d_15 : Rule :=
  ⟨"在志愿服务组织中，", .record, .rule, "根据中国共产党章程的规定", "设立中国共产党的组织"⟩
theorem rule_7e0768fe959d_15 (e : Evidence) :
    review check_7e0768fe959d_15 e = .matched ↔ confirmed check_7e0768fe959d_15 e :=
  matched_iff check_7e0768fe959d_15 e
example : tests check_7e0768fe959d_15 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第八条（节选）　散居少数民族应选当地人民代表大会代表名额和代表选举办法，依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的规定执行。
明列依据与办理记录核对
-/
def check_3a2385d78f22_8 : Rule :=
  ⟨"散居少数民族应选当地人民代表大会代表名额和代表选举办法，", .record, .rule, "依照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的规定", "执行"⟩
theorem rule_3a2385d78f22_8 (e : Evidence) :
    review check_3a2385d78f22_8 e = .matched ↔ confirmed check_3a2385d78f22_8 e :=
  matched_iff check_3a2385d78f22_8 e
example : tests check_3a2385d78f22_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第十条（节选）　各级国家机关要按照有关规定，有计划地从少数民族公民中选拔配备各级干部，
明列依据与办理记录核对
-/
def check_3a2385d78f22_10 : Rule :=
  ⟨"各级国家机关要", .record, .rule, "按照有关规定", "有计划地从少数民族公民中选拔配备各级干部"⟩
theorem rule_3a2385d78f22_10 (e : Evidence) :
    review check_3a2385d78f22_10 e = .matched ↔ confirmed check_3a2385d78f22_10 e :=
  matched_iff check_3a2385d78f22_10 e
example : tests check_3a2385d78f22_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第十九条（节选）　散居少数民族人口较多地方的人民政府和有关部门，要按照有关规定，采取有力措施，
明列依据与办理记录核对
-/
def check_3a2385d78f22_19 : Rule :=
  ⟨"散居少数民族人口较多地方的人民政府和有关部门，要", .record, .rule, "按照有关规定", "采取有力措施"⟩
theorem rule_3a2385d78f22_19 (e : Evidence) :
    review check_3a2385d78f22_19 e = .matched ↔ confirmed check_3a2385d78f22_19 e :=
  matched_iff check_3a2385d78f22_19 e
example : tests check_3a2385d78f22_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第二十四条（节选）　散居少数民族人口较多地方的人民政府，要根据散居少数民族的民族特点和具体条件，帮助散居少数民族设立民族小学、民族中学，
明列依据与办理记录核对
-/
def check_3a2385d78f22_24 : Rule :=
  ⟨"散居少数民族人口较多地方的人民政府，要", .record, .condition, "根据散居少数民族的民族特点和具体条件", "帮助散居少数民族设立民族小学、民族中学"⟩
theorem rule_3a2385d78f22_24 (e : Evidence) :
    review check_3a2385d78f22_24 e = .matched ↔ confirmed check_3a2385d78f22_24 e :=
  matched_iff check_3a2385d78f22_24 e
example : tests check_3a2385d78f22_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第二十七条（节选）　国家举办的各级各类学校招收新生的时候，按照有关规定对散居少数民族考生适当放宽录取标准和条件。
明列依据与办理记录核对
-/
def check_3a2385d78f22_27 : Rule :=
  ⟨"国家举办的各级各类学校招收新生的时候，", .record, .rule, "按照有关规定", "对散居少数民族考生适当放宽录取标准和条件"⟩
theorem rule_3a2385d78f22_27 (e : Evidence) :
    review check_3a2385d78f22_27 e = .matched ↔ confirmed check_3a2385d78f22_27 e :=
  matched_iff check_3a2385d78f22_27 e
example : tests check_3a2385d78f22_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第三条（节选）　县级以上新闻出版行政管理部门和广播电视行政管理部门，按照职责分工，对本行政区域内的新闻工作实施行政管理。
明列依据与办理记录核对
-/
def check_8a75f6250797_3 : Rule :=
  ⟨"县级以上新闻出版行政管理部门和广播电视行政管理部门，", .record, .division, "按照职责分工", "对本行政区域内的新闻工作实施行政管理"⟩
theorem rule_8a75f6250797_3 (e : Evidence) :
    review check_8a75f6250797_3 e = .matched ↔ confirmed check_8a75f6250797_3 e :=
  matched_iff check_8a75f6250797_3 e
example : tests check_8a75f6250797_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第四十五条（节选）　县级以上人民政府旅游主管部门按照国家标准对旅游景区实行质量等级评定制度，
明列依据与办理记录核对
-/
def check_a2d6edecef1c_45 : Rule :=
  ⟨"县级以上人民政府旅游主管部门", .record, .standard, "按照国家标准", "对旅游景区实行质量等级评定制度"⟩
theorem rule_a2d6edecef1c_45 (e : Evidence) :
    review check_a2d6edecef1c_45 e = .matched ↔ confirmed check_a2d6edecef1c_45 e :=
  matched_iff check_a2d6edecef1c_45 e
example : tests check_a2d6edecef1c_45 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省气象探测条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ff8c8079a0ced
原文节选
第二十九条（节选）　省气象主管机构会同省人民政府数据管理等部门按照国家和本省有关要求，推动实施公共气象数据授权运营。
明列依据与办理记录核对
-/
def check_e597296f2b7a_29 : Rule :=
  ⟨"省气象主管机构会同省人民政府数据管理等部门", .record, .requirement, "按照国家和本省有关要求", "推动实施公共气象数据授权运营"⟩
theorem rule_e597296f2b7a_29 (e : Evidence) :
    review check_e597296f2b7a_29 e = .matched ↔ confirmed check_e597296f2b7a_29 e :=
  matched_iff check_e597296f2b7a_29 e
example : tests check_e597296f2b7a_29 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第三十五条（节选）　专用电信网、广播电视传输网等其他电信设施的建设和保护，依照有关规定执行。
明列依据与办理记录核对
-/
def check_a9ba5b68939c_35 : Rule :=
  ⟨"专用电信网、广播电视传输网等其他电信设施的建设和保护，", .record, .rule, "依照有关规定", "执行"⟩
theorem rule_a9ba5b68939c_35 (e : Evidence) :
    review check_a9ba5b68939c_35 e = .matched ↔ confirmed check_a9ba5b68939c_35 e :=
  matched_iff check_a9ba5b68939c_35 e
example : tests check_a9ba5b68939c_35 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ebc99bcca7308
原文节选
第三十七条（节选）　省地质矿产主管部门根据工作需要，可向重点矿山企业派遣矿产督察员或者向矿山企业集中的地区派遣巡回矿产督察员，
实际情况和需要核对
-/
def check_b5e7776a47e1_37 : Rule :=
  ⟨"省地质矿产主管部门", .record, .need, "根据工作需要", "可向重点矿山企业派遣矿产督察员或者向矿山企业集中的地区派遣巡回矿产督察员"⟩
theorem rule_b5e7776a47e1_37 (e : Evidence) :
    review check_b5e7776a47e1_37 e = .matched ↔ confirmed check_b5e7776a47e1_37 e :=
  matched_iff check_b5e7776a47e1_37 e
example : tests check_b5e7776a47e1_37 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第二十五条（节选）　邮政企业按照国家规定办理机要通信、国家规定报刊的发行以及义务兵平常信函、盲人读物和烈士遗物的免费寄递等特殊服务，
明列依据与办理记录核对
-/
def check_65ee4754b1f2_25 : Rule :=
  ⟨"邮政企业", .record, .rule, "按照国家规定", "办理机要通信、国家规定报刊的发行以及义务兵平常信函、盲人读物和烈士遗物的免费寄递等特殊服务"⟩
theorem rule_65ee4754b1f2_25 (e : Evidence) :
    review check_65ee4754b1f2_25 e = .matched ↔ confirmed check_65ee4754b1f2_25 e :=
  matched_iff check_65ee4754b1f2_25 e
example : tests check_65ee4754b1f2_25 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第二十条（节选）　错案和执法过错责任人给当事人造成损失的，依照《中华人民共和国国家赔偿法》的规定予以赔偿。
明列依据与办理记录核对
-/
def check_cf68aa3299a4_20 : Rule :=
  ⟨"错案和执法过错责任人给当事人造成损失的，", .record, .rule, "依照《中华人民共和国国家赔偿法》的规定", "予以赔偿"⟩
theorem rule_cf68aa3299a4_20 (e : Evidence) :
    review check_cf68aa3299a4_20 e = .matched ↔ confirmed check_cf68aa3299a4_20 e :=
  matched_iff check_cf68aa3299a4_20 e
example : tests check_cf68aa3299a4_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第二十四条（节选）　需由其他机关作出处理决定的，按照有关规定办理。
明列依据与办理记录核对
-/
def check_cf68aa3299a4_24 : Rule :=
  ⟨"需由其他机关作出处理决定的，", .record, .rule, "按照有关规定", "办理"⟩
theorem rule_cf68aa3299a4_24 (e : Evidence) :
    review check_cf68aa3299a4_24 e = .matched ↔ confirmed check_cf68aa3299a4_24 e :=
  matched_iff check_cf68aa3299a4_24 e
example : tests check_cf68aa3299a4_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第三十三条（节选）　必要时，依照法定程序，组织特定问题调查委员会进行调查，
明列依据与办理记录核对
-/
def check_cf68aa3299a4_33 : Rule :=
  ⟨"必要时，", .record, .process, "依照法定程序", "组织特定问题调查委员会进行调查"⟩
theorem rule_cf68aa3299a4_33 (e : Evidence) :
    review check_cf68aa3299a4_33 e = .matched ↔ confirmed check_cf68aa3299a4_33 e :=
  matched_iff check_cf68aa3299a4_33 e
example : tests check_cf68aa3299a4_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第三十七条（节选）　雄安新区可以按照国家规定推进综合性、功能性金融监管体制改革，
明列依据与可选行为核对
-/
def check_c3cbbfd622d8_37 : Rule :=
  ⟨"雄安新区", .option, .rule, "按照国家规定", "推进综合性、功能性金融监管体制改革"⟩
theorem rule_c3cbbfd622d8_37 (e : Evidence) :
    review check_c3cbbfd622d8_37 e = .matched ↔ confirmed check_c3cbbfd622d8_37 e :=
  matched_iff check_c3cbbfd622d8_37 e
example : tests check_c3cbbfd622d8_37 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
