import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第六十二条（节选）　国家规定的自贸试验区投资、贸易、金融、税收等改革试点措施发生调整，按照国家规定执行。
单类引用要求核对
-/
def check_655c23a0381a_62 : Rule :=
  ⟨"国家规定的自贸试验区投资、贸易、金融、税收等改革试点措施发生调整，", "按照国家规定", .national, none, "执行"⟩
theorem rule_655c23a0381a_62 (e : Evidence) :
    review check_655c23a0381a_62 e = .conforms ↔ aligned check_655c23a0381a_62 e :=
  aligned_iff check_655c23a0381a_62 e
example : tests check_655c23a0381a_62 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第二十九条（节选）　管理专利工作的部门处理专利侵权纠纷案件，认定专利侵权行为成立的，应当责令侵权人立即停止侵权，并按照法律、法规的规定制止侵权行为。
两类引用要求核对
-/
def check_d0d27f7af7c3_29 : Rule :=
  ⟨"管理专利工作的部门处理专利侵权纠纷案件，认定专利侵权行为成立的，应当责令侵权人立即停止侵权，并", "按照法律、法规的规定", .laws, (some .regulations), "制止侵权行为"⟩
theorem rule_d0d27f7af7c3_29 (e : Evidence) :
    review check_d0d27f7af7c3_29 e = .conforms ↔ aligned check_d0d27f7af7c3_29 e :=
  aligned_iff check_d0d27f7af7c3_29 e
example : tests check_d0d27f7af7c3_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第三十二条（节选）　管理专利工作的部门查处假冒专利案件，认定假冒专利行为成立的，应当责令行为人按照法律、法规的规定改正，对有证据证明是假冒专利的产品，可以依法查封或者扣押。
两类引用要求核对
-/
def check_d0d27f7af7c3_32 : Rule :=
  ⟨"管理专利工作的部门查处假冒专利案件，认定假冒专利行为成立的，应当责令行为人", "按照法律、法规的规定", .laws, (some .regulations), "改正，对有证据证明是假冒专利的产品，可以依法查封或者扣押"⟩
theorem rule_d0d27f7af7c3_32 (e : Evidence) :
    review check_d0d27f7af7c3_32 e = .conforms ↔ aligned check_d0d27f7af7c3_32 e :=
  aligned_iff check_d0d27f7af7c3_32 e
example : tests check_d0d27f7af7c3_32 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第二十三条（节选）　其他议案依照法律、法规的规定报送常务委员会。
两类引用要求核对
-/
def check_f3694bfb8133_23 : Rule :=
  ⟨"其他议案", "依照法律、法规的规定", .laws, (some .regulations), "报送常务委员会"⟩
theorem rule_f3694bfb8133_23 (e : Evidence) :
    review check_f3694bfb8133_23 e = .conforms ↔ aligned check_f3694bfb8133_23 e :=
  aligned_iff check_f3694bfb8133_23 e
example : tests check_f3694bfb8133_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第十四条（节选）　散装水泥、预拌混凝土和预拌砂浆生产企业当年研究开发新技术、新工艺、新产品实际发生的研究开发费用，在计算应纳税所得额时按照国家有关规定实行加计扣除。
单类引用要求核对
-/
def check_9a942f8bab6c_14 : Rule :=
  ⟨"散装水泥、预拌混凝土和预拌砂浆生产企业当年研究开发新技术、新工艺、新产品实际发生的研究开发费用，在计算应纳税所得额时", "按照国家有关规定", .national, none, "实行加计扣除"⟩
theorem rule_9a942f8bab6c_14 (e : Evidence) :
    review check_9a942f8bab6c_14 e = .conforms ↔ aligned check_9a942f8bab6c_14 e :=
  aligned_iff check_9a942f8bab6c_14 e
example : tests check_9a942f8bab6c_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第十六条（节选）　促进散装水泥发展应当注重发挥市场主导作用，鼓励使用预拌混凝土和预拌砂浆，对全部使用预拌混凝土和预拌砂浆的建设项目，县级以上人民政府及其有关部门应当按照国家有关规定给予补贴和奖励。
单类引用要求核对
-/
def check_9a942f8bab6c_16 : Rule :=
  ⟨"促进散装水泥发展应当注重发挥市场主导作用，鼓励使用预拌混凝土和预拌砂浆，对全部使用预拌混凝土和预拌砂浆的建设项目，县级以上人民政府及其有关部门应当", "按照国家有关规定", .national, none, "给予补贴和奖励"⟩
theorem rule_9a942f8bab6c_16 (e : Evidence) :
    review check_9a942f8bab6c_16 e = .conforms ↔ aligned check_9a942f8bab6c_16 e :=
  aligned_iff check_9a942f8bab6c_16 e
example : tests check_9a942f8bab6c_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff33ce4071
原文节选
第二十九条（节选）　散装水泥专项资金的征收、使用和管理按照国家有关规定执行。
单类引用要求核对
-/
def check_9a942f8bab6c_29 : Rule :=
  ⟨"散装水泥专项资金的征收、使用和管理", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_9a942f8bab6c_29 (e : Evidence) :
    review check_9a942f8bab6c_29 e = .conforms ↔ aligned check_9a942f8bab6c_29 e :=
  aligned_iff check_9a942f8bab6c_29 e
example : tests check_9a942f8bab6c_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第八条（节选）　按照国家和本省有关规定，对在信息化工作中作出突出贡献的个人和组织给予表彰。
两类引用要求核对
-/
def check_c9b994ca9f88_8 : Rule :=
  ⟨"", "按照国家和本省有关规定", .national, (some .provincial), "对在信息化工作中作出突出贡献的个人和组织给予表彰"⟩
theorem rule_c9b994ca9f88_8 (e : Evidence) :
    review check_c9b994ca9f88_8 e = .conforms ↔ aligned check_c9b994ca9f88_8 e :=
  aligned_iff check_c9b994ca9f88_8 e
example : tests check_c9b994ca9f88_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第十七条（节选）　公共机构以及公共场所、公共设施的所有者、管理者或者使用者应当支持通信基础设施建设，按照国家和本省有关规定开放建筑物、绿地、杆塔等资源，推进智慧杆塔建设和一杆多用。
两类引用要求核对
-/
def check_c9b994ca9f88_17 : Rule :=
  ⟨"公共机构以及公共场所、公共设施的所有者、管理者或者使用者应当支持通信基础设施建设，", "按照国家和本省有关规定", .national, (some .provincial), "开放建筑物、绿地、杆塔等资源，推进智慧杆塔建设和一杆多用"⟩
theorem rule_c9b994ca9f88_17 (e : Evidence) :
    review check_c9b994ca9f88_17 e = .conforms ↔ aligned check_c9b994ca9f88_17 e :=
  aligned_iff check_c9b994ca9f88_17 e
example : tests check_c9b994ca9f88_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第二十三条（节选）　符合条件的从事电子信息产品制造、软件和信息技术服务、信息通信的个人和组织，按照国家和本省有关规定享受优惠政策。
两类引用要求核对
-/
def check_c9b994ca9f88_23 : Rule :=
  ⟨"符合条件的从事电子信息产品制造、软件和信息技术服务、信息通信的个人和组织，", "按照国家和本省有关规定", .national, (some .provincial), "享受优惠政策"⟩
theorem rule_c9b994ca9f88_23 (e : Evidence) :
    review check_c9b994ca9f88_23 e = .conforms ↔ aligned check_c9b994ca9f88_23 e :=
  aligned_iff check_c9b994ca9f88_23 e
example : tests check_c9b994ca9f88_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第五十条（节选）　养老服务机构按照国家和省有关规定享受税收优惠和行政事业性收费减免政策；
两类引用要求核对
-/
def check_12d8829bab6e_50 : Rule :=
  ⟨"养老服务机构", "按照国家和省有关规定", .national, (some .provincial), "享受税收优惠和行政事业性收费减免政策"⟩
theorem rule_12d8829bab6e_50 (e : Evidence) :
    review check_12d8829bab6e_50 e = .conforms ↔ aligned check_12d8829bab6e_50 e :=
  aligned_iff check_12d8829bab6e_50 e
example : tests check_12d8829bab6e_50 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省农民合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128193a2b5a0d
原文节选
第十条（节选）　县（市、区）工商行政管理部门在办理农民合作社注册登记时，按照国家和本省有关规定为其冠名。
两类引用要求核对
-/
def check_93c79d4d222c_10 : Rule :=
  ⟨"县（市、区）工商行政管理部门在办理农民合作社注册登记时，", "按照国家和本省有关规定", .national, (some .provincial), "为其冠名"⟩
theorem rule_93c79d4d222c_10 (e : Evidence) :
    review check_93c79d4d222c_10 e = .conforms ↔ aligned check_93c79d4d222c_10 e :=
  aligned_iff check_93c79d4d222c_10 e
example : tests check_93c79d4d222c_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第六十二条（节选）　从事固体废物综合利用等固体废物污染环境防治工作的，依照法律、行政法规的规定，享受税收优惠。
两类引用要求核对
-/
def check_9283ed4b6456_62 : Rule :=
  ⟨"从事固体废物综合利用等固体废物污染环境防治工作的，", "依照法律、行政法规的规定", .laws, (some .administrative), "享受税收优惠"⟩
theorem rule_9283ed4b6456_62 (e : Evidence) :
    review check_9283ed4b6456_62 e = .conforms ↔ aligned check_9283ed4b6456_62 e :=
  aligned_iff check_9283ed4b6456_62 e
example : tests check_9283ed4b6456_62 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161881c53770190
原文节选
第二十九条（节选）　情节严重的，依照有关法律法规规定予以处置。
两类引用要求核对
-/
def check_62e00ae2e86d_29 : Rule :=
  ⟨"情节严重的，", "依照有关法律法规规定", .laws, (some .regulations), "予以处置"⟩
theorem rule_62e00ae2e86d_29 (e : Evidence) :
    review check_62e00ae2e86d_29 e = .conforms ↔ aligned check_62e00ae2e86d_29 e :=
  aligned_iff check_62e00ae2e86d_29 e
example : tests check_62e00ae2e86d_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第十二条（节选）　地方铁路建设用地和征地拆迁、安置工作，依照有关法律、法规的规定办理。
两类引用要求核对
-/
def check_7f664a7cd69b_12 : Rule :=
  ⟨"地方铁路建设用地和征地拆迁、安置工作，", "依照有关法律、法规的规定", .laws, (some .regulations), "办理"⟩
theorem rule_7f664a7cd69b_12 (e : Evidence) :
    review check_7f664a7cd69b_12 e = .conforms ↔ aligned check_7f664a7cd69b_12 e :=
  aligned_iff check_7f664a7cd69b_12 e
example : tests check_7f664a7cd69b_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第十五条（节选）　铁路建设单位应当在工程项目开工前，依照国家有关规定办理工程质量监督手续。
单类引用要求核对
-/
def check_7f664a7cd69b_15 : Rule :=
  ⟨"铁路建设单位应当在工程项目开工前，", "依照国家有关规定", .national, none, "办理工程质量监督手续"⟩
theorem rule_7f664a7cd69b_15 (e : Evidence) :
    review check_7f664a7cd69b_15 e = .conforms ↔ aligned check_7f664a7cd69b_15 e :=
  aligned_iff check_7f664a7cd69b_15 e
example : tests check_7f664a7cd69b_15 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第二十六条（节选）　见义勇为行为人因实施见义勇为行为死亡并依法被评定为烈士、属于因公牺牲或者视同工伤死亡的，其近亲属按照国家和本省有关规定享受相应待遇。
两类引用要求核对
-/
def check_98777e5c8912_26 : Rule :=
  ⟨"见义勇为行为人因实施见义勇为行为死亡并依法被评定为烈士、属于因公牺牲或者视同工伤死亡的，其近亲属", "按照国家和本省有关规定", .national, (some .provincial), "享受相应待遇"⟩
theorem rule_98777e5c8912_26 (e : Evidence) :
    review check_98777e5c8912_26 e = .conforms ↔ aligned check_98777e5c8912_26 e :=
  aligned_iff check_98777e5c8912_26 e
example : tests check_98777e5c8912_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第三十三条（节选）　所得奖金和奖品，按照国家有关规定免征个人所得税。
单类引用要求核对
-/
def check_98777e5c8912_33 : Rule :=
  ⟨"所得奖金和奖品，", "按照国家有关规定", .national, none, "免征个人所得税"⟩
theorem rule_98777e5c8912_33 (e : Evidence) :
    review check_98777e5c8912_33 e = .conforms ↔ aligned check_98777e5c8912_33 e :=
  aligned_iff check_98777e5c8912_33 e
example : tests check_98777e5c8912_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第七条（节选）　负有安全生产监督管理职责的部门，依照有关法律、法规的规定，在各自的职责范围内对有关的安全生产工作实施监督管理。
两类引用要求核对
-/
def check_16c5d607e5bb_7 : Rule :=
  ⟨"负有安全生产监督管理职责的部门，", "依照有关法律、法规的规定", .laws, (some .regulations), "在各自的职责范围内对有关的安全生产工作实施监督管理"⟩
theorem rule_16c5d607e5bb_7 (e : Evidence) :
    review check_16c5d607e5bb_7 e = .conforms ↔ aligned check_16c5d607e5bb_7 e :=
  aligned_iff check_16c5d607e5bb_7 e
example : tests check_16c5d607e5bb_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第二十三条（节选）　宗教活动场所扩建、异地重建，在宗教活动场所内改建或者新建建筑物的，按照国家有关规定办理。
单类引用要求核对
-/
def check_111af4b3a8ea_23 : Rule :=
  ⟨"宗教活动场所扩建、异地重建，在宗教活动场所内改建或者新建建筑物的，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_111af4b3a8ea_23 (e : Evidence) :
    review check_111af4b3a8ea_23 e = .conforms ↔ aligned check_111af4b3a8ea_23 e :=
  aligned_iff check_111af4b3a8ea_23 e
example : tests check_111af4b3a8ea_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第四十九条（节选）　宗教团体、宗教院校、宗教活动场所可以按照国家有关规定接受境内外组织和个人的捐赠，用于与其宗旨相符的活动。
单类引用要求核对
-/
def check_111af4b3a8ea_49 : Rule :=
  ⟨"宗教团体、宗教院校、宗教活动场所可以", "按照国家有关规定", .national, none, "接受境内外组织和个人的捐赠，用于与其宗旨相符的活动"⟩
theorem rule_111af4b3a8ea_49 (e : Evidence) :
    review check_111af4b3a8ea_49 e = .conforms ↔ aligned check_111af4b3a8ea_49 e :=
  aligned_iff check_111af4b3a8ea_49 e
example : tests check_111af4b3a8ea_49 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第三十五条（节选）　代表依法执行代表职务，按照国家有关规定给予代表往返的旅费和必要的物质上的便利或者补贴。
单类引用要求核对
-/
def check_ba99343dfed8_35 : Rule :=
  ⟨"代表依法执行代表职务，", "按照国家有关规定", .national, none, "给予代表往返的旅费和必要的物质上的便利或者补贴"⟩
theorem rule_ba99343dfed8_35 (e : Evidence) :
    review check_ba99343dfed8_35 e = .conforms ↔ aligned check_ba99343dfed8_35 e :=
  aligned_iff check_ba99343dfed8_35 e
example : tests check_ba99343dfed8_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第四十七条（节选）　法定劳动年龄内的家庭成员均处于失业状况的城市居民家庭，享受城市居民最低生活保障的家庭，以及人均收入在贫困线以下的农村家庭等特殊困难家庭中符合条件的子女就读技工学校的，依照国家和本省有关规定予以资助，并在毕业后由技工学校和公共就业服务机构推荐就业。
两类引用要求核对
-/
def check_72cbf271705b_47 : Rule :=
  ⟨"法定劳动年龄内的家庭成员均处于失业状况的城市居民家庭，享受城市居民最低生活保障的家庭，以及人均收入在贫困线以下的农村家庭等特殊困难家庭中符合条件的子女就读技工学校的，", "依照国家和本省有关规定", .national, (some .provincial), "予以资助，并在毕业后由技工学校和公共就业服务机构推荐就业"⟩
theorem rule_72cbf271705b_47 (e : Evidence) :
    review check_72cbf271705b_47 e = .conforms ↔ aligned check_72cbf271705b_47 e :=
  aligned_iff check_72cbf271705b_47 e
example : tests check_72cbf271705b_47 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第二十四条（节选）　工会依照国家规定对新建、扩建企业和技术改造工程中的劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投产使用进行监督。
单类引用要求核对
-/
def check_a3679e52960b_24 : Rule :=
  ⟨"工会", "依照国家规定", .national, none, "对新建、扩建企业和技术改造工程中的劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投产使用进行监督"⟩
theorem rule_a3679e52960b_24 (e : Evidence) :
    review check_a3679e52960b_24 e = .conforms ↔ aligned check_a3679e52960b_24 e :=
  aligned_iff check_a3679e52960b_24 e
example : tests check_a3679e52960b_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1572a2e
原文节选
第七条（节选）　经批准来本省定居的华侨，有关部门应当按照国家和省有关规定妥善安置。
两类引用要求核对
-/
def check_5f2a07c0d2c5_7 : Rule :=
  ⟨"经批准来本省定居的华侨，有关部门应当", "按照国家和省有关规定", .national, (some .provincial), "妥善安置"⟩
theorem rule_5f2a07c0d2c5_7 (e : Evidence) :
    review check_5f2a07c0d2c5_7 e = .conforms ↔ aligned check_5f2a07c0d2c5_7 e :=
  aligned_iff check_5f2a07c0d2c5_7 e
example : tests check_5f2a07c0d2c5_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第五条（节选）　必须进行招标的项目，其招标范围和规模标准按照国家有关规定执行。
单类引用要求核对
-/
def check_8362e02d1fea_5 : Rule :=
  ⟨"必须进行招标的项目，其招标范围和规模标准", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_8362e02d1fea_5 (e : Evidence) :
    review check_8362e02d1fea_5 e = .conforms ↔ aligned check_8362e02d1fea_5 e :=
  aligned_iff check_8362e02d1fea_5 e
example : tests check_8362e02d1fea_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第三十四条（节选）　对有重大贡献的教师，依照国家有关规定授予荣誉称号。
单类引用要求核对
-/
def check_63b1c111e238_34 : Rule :=
  ⟨"对有重大贡献的教师，", "依照国家有关规定", .national, none, "授予荣誉称号"⟩
theorem rule_63b1c111e238_34 (e : Evidence) :
    review check_63b1c111e238_34 e = .conforms ↔ aligned check_63b1c111e238_34 e :=
  aligned_iff check_63b1c111e238_34 e
example : tests check_63b1c111e238_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第六十八条（节选）　本办法未规定具体标准的，依照法律的规定处罚。
单类引用要求核对
-/
def check_50416c5d08e1_68 : Rule :=
  ⟨"本办法未规定具体标准的，", "依照法律的规定", .laws, none, "处罚"⟩
theorem rule_50416c5d08e1_68 (e : Evidence) :
    review check_50416c5d08e1_68 e = .conforms ↔ aligned check_50416c5d08e1_68 e :=
  aligned_iff check_50416c5d08e1_68 e
example : tests check_50416c5d08e1_68 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b3073b7e186e
原文节选
第五十五条（节选）　对成绩显著的单位、组织和个人，按照国家和本省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_64f30e7d3c81_55 : Rule :=
  ⟨"对成绩显著的单位、组织和个人，", "按照国家和本省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_64f30e7d3c81_55 (e : Evidence) :
    review check_64f30e7d3c81_55 e = .conforms ↔ aligned check_64f30e7d3c81_55 e :=
  aligned_iff check_64f30e7d3c81_55 e
example : tests check_64f30e7d3c81_55 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第九条（节选）　创办报纸、新闻期刊、新闻图片等新闻出版单位，按照国家有关规定办理审批手续。
单类引用要求核对
-/
def check_8a75f6250797_9 : Rule :=
  ⟨"创办报纸、新闻期刊、新闻图片等新闻出版单位，", "按照国家有关规定", .national, none, "办理审批手续"⟩
theorem rule_8a75f6250797_9 (e : Evidence) :
    review check_8a75f6250797_9 e = .conforms ↔ aligned check_8a75f6250797_9 e :=
  aligned_iff check_8a75f6250797_9 e
example : tests check_8a75f6250797_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第五条（节选）　地处洪涝、地震、滑坡等自然灾害易发地区的村镇，应当按照国家和本省的有关规定，在村镇总体规划中制定防灾减灾措施。
两类引用要求核对
-/
def check_b963c3a0416f_5 : Rule :=
  ⟨"地处洪涝、地震、滑坡等自然灾害易发地区的村镇，应当", "按照国家和本省的有关规定", .national, (some .provincial), "在村镇总体规划中制定防灾减灾措施"⟩
theorem rule_b963c3a0416f_5 (e : Evidence) :
    review check_b963c3a0416f_5 e = .conforms ↔ aligned check_b963c3a0416f_5 e :=
  aligned_iff check_b963c3a0416f_5 e
example : tests check_b963c3a0416f_5 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第十三条（节选）　使用列入民用建筑节能推广使用目录中的技术、工艺、材料、设备的，依照国家和省有关规定享受税收优惠和其他扶持政策。
两类引用要求核对
-/
def check_b8f215997880_13 : Rule :=
  ⟨"使用列入民用建筑节能推广使用目录中的技术、工艺、材料、设备的，", "依照国家和省有关规定", .national, (some .provincial), "享受税收优惠和其他扶持政策"⟩
theorem rule_b8f215997880_13 (e : Evidence) :
    review check_b8f215997880_13 e = .conforms ↔ aligned check_b8f215997880_13 e :=
  aligned_iff check_b8f215997880_13 e
example : tests check_b8f215997880_13 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1ff3137644f6
原文节选
第三十一条（节选）　永定河流域有关部门、单位应当按照国家和本省有关规定通过市场机制开展多种形式的用水权交易解决用水矛盾，鼓励跨流域、跨区域用水权交易。
两类引用要求核对
-/
def check_6f3c9167d9fc_31 : Rule :=
  ⟨"永定河流域有关部门、单位应当", "按照国家和本省有关规定", .national, (some .provincial), "通过市场机制开展多种形式的用水权交易解决用水矛盾，鼓励跨流域、跨区域用水权交易"⟩
theorem rule_6f3c9167d9fc_31 (e : Evidence) :
    review check_6f3c9167d9fc_31 e = .conforms ↔ aligned check_6f3c9167d9fc_31 e :=
  aligned_iff check_6f3c9167d9fc_31 e
example : tests check_6f3c9167d9fc_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省河湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535e85443491
原文节选
第四十八条（节选）　各级总河（湖）长、河（湖）长的设立和确定依照国家和本省的有关规定执行。
两类引用要求核对
-/
def check_35e914854612_48 : Rule :=
  ⟨"各级总河（湖）长、河（湖）长的设立和确定", "依照国家和本省的有关规定", .national, (some .provincial), "执行"⟩
theorem rule_35e914854612_48 (e : Evidence) :
    review check_35e914854612_48 e = .conforms ↔ aligned check_35e914854612_48 e :=
  aligned_iff check_35e914854612_48 e
example : tests check_35e914854612_48 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第四十二条（节选）　利用水生野生动物及其产品的活动，由县级以上人民政府渔业行政主管部门按照国家有关规定进行管理。
单类引用要求核对
-/
def check_02a90266dee8_42 : Rule :=
  ⟨"利用水生野生动物及其产品的活动，由县级以上人民政府渔业行政主管部门", "按照国家有关规定", .national, none, "进行管理"⟩
theorem rule_02a90266dee8_42 (e : Evidence) :
    review check_02a90266dee8_42 e = .conforms ↔ aligned check_02a90266dee8_42 e :=
  aligned_iff check_02a90266dee8_42 e
example : tests check_02a90266dee8_42 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省渔业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287750323542
原文节选
第五十四条（节选）　经查实属于无捕捞许可证从事捕捞作业的，按照国家规定处罚。
单类引用要求核对
-/
def check_02a90266dee8_54 : Rule :=
  ⟨"经查实属于无捕捞许可证从事捕捞作业的，", "按照国家规定", .national, none, "处罚"⟩
theorem rule_02a90266dee8_54 (e : Evidence) :
    review check_02a90266dee8_54 e = .conforms ↔ aligned check_02a90266dee8_54 e :=
  aligned_iff check_02a90266dee8_54 e
example : tests check_02a90266dee8_54 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02c632183965
原文节选
第十六条（节选）　检验合格后由渔业船舶检验机构按照国家规定签发检验证书或者签署检验意见。
单类引用要求核对
-/
def check_aadfa7586b43_16 : Rule :=
  ⟨"检验合格后由渔业船舶检验机构", "按照国家规定", .national, none, "签发检验证书或者签署检验意见"⟩
theorem rule_aadfa7586b43_16 (e : Evidence) :
    review check_aadfa7586b43_16 e = .conforms ↔ aligned check_aadfa7586b43_16 e :=
  aligned_iff check_aadfa7586b43_16 e
example : tests check_aadfa7586b43_16 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第八条（节选）　县级以上人民政府对在知识产权保护和促进工作中作出突出贡献的集体和个人，按照国家和本省有关规定给予表彰奖励。
两类引用要求核对
-/
def check_e6bc2931737d_8 : Rule :=
  ⟨"县级以上人民政府对在知识产权保护和促进工作中作出突出贡献的集体和个人，", "按照国家和本省有关规定", .national, (some .provincial), "给予表彰奖励"⟩
theorem rule_e6bc2931737d_8 (e : Evidence) :
    review check_e6bc2931737d_8 e = .conforms ↔ aligned check_e6bc2931737d_8 e :=
  aligned_iff check_e6bc2931737d_8 e
example : tests check_e6bc2931737d_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b45e64fab1b7f
原文节选
第二十二条（节选）　企业发生的知识产权申请费、注册费、代理费、检索费、评议费以及与研发活动直接相关的其他费用，按照国家有关规定享受研发费用税前加计扣除政策。
单类引用要求核对
-/
def check_e6bc2931737d_22 : Rule :=
  ⟨"企业发生的知识产权申请费、注册费、代理费、检索费、评议费以及与研发活动直接相关的其他费用，", "按照国家有关规定", .national, none, "享受研发费用税前加计扣除政策"⟩
theorem rule_e6bc2931737d_22 (e : Evidence) :
    review check_e6bc2931737d_22 e = .conforms ↔ aligned check_e6bc2931737d_22 e :=
  aligned_iff check_e6bc2931737d_22 e
example : tests check_e6bc2931737d_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省统计条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198e93c6839312f
原文节选
第九条（节选）　部门统计调查项目由县级以上人民政府有关部门按照国家有关规定组织实施。
单类引用要求核对
-/
def check_874a5b5acecb_9 : Rule :=
  ⟨"部门统计调查项目由县级以上人民政府有关部门", "按照国家有关规定", .national, none, "组织实施"⟩
theorem rule_874a5b5acecb_9 (e : Evidence) :
    review check_874a5b5acecb_9 e = .conforms ↔ aligned check_874a5b5acecb_9 e :=
  aligned_iff check_874a5b5acecb_9 e
example : tests check_874a5b5acecb_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196d50dc3d76
原文节选
第六十五条（节选）　对节水潜力大、使用面广的用水产品，按照国家规定实行水效标识管理。
单类引用要求核对
-/
def check_353a25516855_65 : Rule :=
  ⟨"对节水潜力大、使用面广的用水产品，", "按照国家规定", .national, none, "实行水效标识管理"⟩
theorem rule_353a25516855_65 (e : Evidence) :
    review check_353a25516855_65 e = .conforms ↔ aligned check_353a25516855_65 e :=
  aligned_iff check_353a25516855_65 e
example : tests check_353a25516855_65 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第五条（节选）　国家法定计量单位的名称、符号按照国家有关规定执行。
单类引用要求核对
-/
def check_e319d6a5d829_5 : Rule :=
  ⟨"国家法定计量单位的名称、符号", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_e319d6a5d829_5 (e : Evidence) :
    review check_e319d6a5d829_5 e = .conforms ↔ aligned check_e319d6a5d829_5 e :=
  aligned_iff check_e319d6a5d829_5 e
example : tests check_e319d6a5d829_5 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第七条（节选）　进出口商品，再版、出版古代书籍，文学作品和其他需要使用非国家法定计量单位的，按照国家有关规定执行。
单类引用要求核对
-/
def check_e319d6a5d829_7 : Rule :=
  ⟨"进出口商品，再版、出版古代书籍，文学作品和其他需要使用非国家法定计量单位的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_e319d6a5d829_7 (e : Evidence) :
    review check_e319d6a5d829_7 e = .conforms ↔ aligned check_e319d6a5d829_7 e :=
  aligned_iff check_e319d6a5d829_7 e
example : tests check_e319d6a5d829_7 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第十七条（节选）　服现役满规定年限，以逐月领取退役金方式安置的，按照国家有关规定逐月领取退役金。
单类引用要求核对
-/
def check_9542cafb405c_17 : Rule :=
  ⟨"服现役满规定年限，以逐月领取退役金方式安置的，", "按照国家有关规定", .national, none, "逐月领取退役金"⟩
theorem rule_9542cafb405c_17 (e : Evidence) :
    review check_9542cafb405c_17 e = .conforms ↔ aligned check_9542cafb405c_17 e :=
  aligned_iff check_9542cafb405c_17 e
example : tests check_9542cafb405c_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第十八条（节选）　服现役满规定年限，以逐月领取退役金方式安置的，按照国家有关规定逐月领取退役金。
单类引用要求核对
-/
def check_9542cafb405c_18 : Rule :=
  ⟨"服现役满规定年限，以逐月领取退役金方式安置的，", "按照国家有关规定", .national, none, "逐月领取退役金"⟩
theorem rule_9542cafb405c_18 (e : Evidence) :
    review check_9542cafb405c_18 e = .conforms ↔ aligned check_9542cafb405c_18 e :=
  aligned_iff check_9542cafb405c_18 e
example : tests check_9542cafb405c_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第十九条（节选）　以自主就业方式安置的，领取一次性退役金，并由安置地人民政府按照本省有关规定给予一次性经济补助。
单类引用要求核对
-/
def check_9542cafb405c_19 : Rule :=
  ⟨"以自主就业方式安置的，领取一次性退役金，并由安置地人民政府", "按照本省有关规定", .provincial, none, "给予一次性经济补助"⟩
theorem rule_9542cafb405c_19 (e : Evidence) :
    review check_9542cafb405c_19 e = .conforms ↔ aligned check_9542cafb405c_19 e :=
  aligned_iff check_9542cafb405c_19 e
example : tests check_9542cafb405c_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第二十条（节选）　对转业军官、安排工作的军士和义务兵，由县级以上人民政府按照国家有关规定，根据上一级人民政府下达的安置数量任务和机关、群团组织、事业单位、国有企业的实际情况，组织有关部门研究制定本级安置计划，并组织实施。
单类引用要求核对
-/
def check_9542cafb405c_20 : Rule :=
  ⟨"对转业军官、安排工作的军士和义务兵，由县级以上人民政府", "按照国家有关规定", .national, none, "根据上一级人民政府下达的安置数量任务和机关、群团组织、事业单位、国有企业的实际情况，组织有关部门研究制定本级安置计划，并组织实施"⟩
theorem rule_9542cafb405c_20 (e : Evidence) :
    review check_9542cafb405c_20 e = .conforms ↔ aligned check_9542cafb405c_20 e :=
  aligned_iff check_9542cafb405c_20 e
example : tests check_9542cafb405c_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01902ef2369400f7
原文节选
第二十三条（节选）　邮政普遍服务专用车辆运递邮件，按照省有关规定减免车辆通行费。
单类引用要求核对
-/
def check_65ee4754b1f2_23 : Rule :=
  ⟨"邮政普遍服务专用车辆运递邮件，", "按照省有关规定", .provincial, none, "减免车辆通行费"⟩
theorem rule_65ee4754b1f2_23 (e : Evidence) :
    review check_65ee4754b1f2_23 e = .conforms ↔ aligned check_65ee4754b1f2_23 e :=
  aligned_iff check_65ee4754b1f2_23 e
example : tests check_65ee4754b1f2_23 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省错案和执法过错责任追究条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8ff8939a6
原文节选
第十九条（节选）　法律、法规对错案和执法过错责任人有明确规定的，依照法律、法规的规定处理。
两类引用要求核对
-/
def check_cf68aa3299a4_19 : Rule :=
  ⟨"法律、法规对错案和执法过错责任人有明确规定的，", "依照法律、法规的规定", .laws, (some .regulations), "处理"⟩
theorem rule_cf68aa3299a4_19 (e : Evidence) :
    review check_cf68aa3299a4_19 e = .conforms ↔ aligned check_cf68aa3299a4_19 e :=
  aligned_iff check_cf68aa3299a4_19 e
example : tests check_cf68aa3299a4_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc0d133d03
原文节选
第七条（节选）　对在非物质文化遗产保护、保存工作中做出突出贡献的组织和个人，由县级以上人民政府按照国家和本省有关规定予以表彰、奖励。
两类引用要求核对
-/
def check_0930f9e5febf_7 : Rule :=
  ⟨"对在非物质文化遗产保护、保存工作中做出突出贡献的组织和个人，由县级以上人民政府", "按照国家和本省有关规定", .national, (some .provincial), "予以表彰、奖励"⟩
theorem rule_0930f9e5febf_7 (e : Evidence) :
    review check_0930f9e5febf_7 e = .conforms ↔ aligned check_0930f9e5febf_7 e :=
  aligned_iff check_0930f9e5febf_7 e
example : tests check_0930f9e5febf_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第六条（节选）　雄安新区管理委员会按照国家和省有关规定设置的所属管理机构，依法依规归口统筹行使设区的市人民政府行政管理部门的行政执法、监督管理等行政管理职权。
两类引用要求核对
-/
def check_c3cbbfd622d8_6 : Rule :=
  ⟨"雄安新区管理委员会", "按照国家和省有关规定", .national, (some .provincial), "设置的所属管理机构，依法依规归口统筹行使设区的市人民政府行政管理部门的行政执法、监督管理等行政管理职权"⟩
theorem rule_c3cbbfd622d8_6 (e : Evidence) :
    review check_c3cbbfd622d8_6 e = .conforms ↔ aligned check_c3cbbfd622d8_6 e :=
  aligned_iff check_c3cbbfd622d8_6 e
example : tests check_c3cbbfd622d8_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第三十五条（节选）　雄安新区可以按照国家规定，对符合税制改革和发展方向的税收政策，在现行税收制度框架内优先实施；
单类引用要求核对
-/
def check_c3cbbfd622d8_35 : Rule :=
  ⟨"雄安新区可以", "按照国家规定", .national, none, "对符合税制改革和发展方向的税收政策，在现行税收制度框架内优先实施"⟩
theorem rule_c3cbbfd622d8_35 (e : Evidence) :
    review check_c3cbbfd622d8_35 e = .conforms ↔ aligned check_c3cbbfd622d8_35 e :=
  aligned_iff check_c3cbbfd622d8_35 e
example : tests check_c3cbbfd622d8_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
