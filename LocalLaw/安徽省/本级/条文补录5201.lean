import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《中国（安徽）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074231b560a87
原文节选
第二十七条（节选）　自贸试验区应当创新服务贸易管理，按照国家有关规定实行跨境服务贸易负面清单管理模式，放宽服务贸易准入，扩大优质服务进出口。
单类引用要求核对
-/
def check_9698b9dfea35_27 : Rule :=
  ⟨"自贸试验区应当创新服务贸易管理，", "按照国家有关规定", .national, none, "实行跨境服务贸易负面清单管理模式，放宽服务贸易准入，扩大优质服务进出口"⟩
theorem rule_9698b9dfea35_27 (e : Evidence) :
    review check_9698b9dfea35_27 e = .conforms ↔ aligned check_9698b9dfea35_27 e :=
  aligned_iff check_9698b9dfea35_27 e
example : tests check_9698b9dfea35_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff705157c09
原文节选
第三十条（节选）　经营性人力资源服务机构提供免费职业介绍等公益性人力资源服务的，按照国家及省有关规定申请相关财政补贴。
两类引用要求核对
-/
def check_9979e6132a52_30 : Rule :=
  ⟨"经营性人力资源服务机构提供免费职业介绍等公益性人力资源服务的，", "按照国家及省有关规定", .national, (some .provincial), "申请相关财政补贴"⟩
theorem rule_9979e6132a52_30 (e : Evidence) :
    review check_9979e6132a52_30 e = .conforms ↔ aligned check_9979e6132a52_30 e :=
  aligned_iff check_9979e6132a52_30 e
example : tests check_9979e6132a52_30 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975214eb6b3a11
原文节选
第三十二条（节选）　常务委员会通过的地方性法规、决议、决定和任免名单，依照有关法规的规定在《安徽日报》上公布，并及时在《安徽省人民代表大会常务委员会公报》、安徽人大网上刊载。
单类引用要求核对
-/
def check_2ae63ddb6c9a_32 : Rule :=
  ⟨"常务委员会通过的地方性法规、决议、决定和任免名单，", "依照有关法规的规定", .regulations, none, "在《安徽日报》上公布，并及时在《安徽省人民代表大会常务委员会公报》、安徽人大网上刊载"⟩
theorem rule_2ae63ddb6c9a_32 (e : Evidence) :
    review check_2ae63ddb6c9a_32 e = .conforms ↔ aligned check_2ae63ddb6c9a_32 e :=
  aligned_iff check_2ae63ddb6c9a_32 e
example : tests check_2ae63ddb6c9a_32 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省促进大别山等革命老区振兴发展条例》
https://flk.npc.gov.cn/detail?id=ff808181813ca99901814c2b70b45740
原文节选
第七条（节选）　国有企业、事业单位等按照国家和省有关规定，根据自身优势，在项目、资金、人才、科技等方面对革命老区振兴发展给予支持。
两类引用要求核对
-/
def check_29a923e2d56e_7 : Rule :=
  ⟨"国有企业、事业单位等", "按照国家和省有关规定", .national, (some .provincial), "根据自身优势，在项目、资金、人才、科技等方面对革命老区振兴发展给予支持"⟩
theorem rule_29a923e2d56e_7 (e : Evidence) :
    review check_29a923e2d56e_7 e = .conforms ↔ aligned check_29a923e2d56e_7 e :=
  aligned_iff check_29a923e2d56e_7 e
example : tests check_29a923e2d56e_7 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第十一条（节选）　散装水泥专项资金的征收、使用和管理按照国家和省有关规定执行。
两类引用要求核对
-/
def check_ac211aa3058c_11 : Rule :=
  ⟨"散装水泥专项资金的征收、使用和管理", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_ac211aa3058c_11 (e : Evidence) :
    review check_ac211aa3058c_11 e = .conforms ↔ aligned check_ac211aa3058c_11 e :=
  aligned_iff check_ac211aa3058c_11 e
example : tests check_ac211aa3058c_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省促进散装水泥发展和应用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c382dd0461
原文节选
第十三条（节选）　水泥、预拌混凝土和预拌砂浆生产企业研究开发新技术、新产品、新工艺实际发生的研究开发费用，可以在计算企业所得税应纳税所得额时，按照国家规定实行加计扣除。
单类引用要求核对
-/
def check_ac211aa3058c_13 : Rule :=
  ⟨"水泥、预拌混凝土和预拌砂浆生产企业研究开发新技术、新产品、新工艺实际发生的研究开发费用，可以在计算企业所得税应纳税所得额时，", "按照国家规定", .national, none, "实行加计扣除"⟩
theorem rule_ac211aa3058c_13 (e : Evidence) :
    review check_ac211aa3058c_13 e = .conforms ↔ aligned check_ac211aa3058c_13 e :=
  aligned_iff check_ac211aa3058c_13 e
example : tests check_ac211aa3058c_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166f0bc7ab7124d
原文节选
第四十一条（节选）　非营利性研究开发机构和高等院校依法从职务科技成果转化收入中给予科技人员现金奖励的，科技人员按照国家有关规定享受税收优惠政策。
单类引用要求核对
-/
def check_b856d81d772a_41 : Rule :=
  ⟨"非营利性研究开发机构和高等院校依法从职务科技成果转化收入中给予科技人员现金奖励的，科技人员", "按照国家有关规定", .national, none, "享受税收优惠政策"⟩
theorem rule_b856d81d772a_41 (e : Evidence) :
    review check_b856d81d772a_41 e = .conforms ↔ aligned check_b856d81d772a_41 e :=
  aligned_iff check_b856d81d772a_41 e
example : tests check_b856d81d772a_41 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省保护和促进台湾同胞投资条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163aebf45fd6690
原文节选
第二十七条（节选）　台湾同胞投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属，依照国家和本省有关规定享受法律援助服务。
两类引用要求核对
-/
def check_e4eaec802e44_27 : Rule :=
  ⟨"台湾同胞投资者个人及其随行家属和台湾同胞投资企业中的台湾同胞职工及其随行家属，", "依照国家和本省有关规定", .national, (some .provincial), "享受法律援助服务"⟩
theorem rule_e4eaec802e44_27 (e : Evidence) :
    review check_e4eaec802e44_27 e = .conforms ↔ aligned check_e4eaec802e44_27 e :=
  aligned_iff check_e4eaec802e44_27 e
example : tests check_e4eaec802e44_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841b7790137
原文节选
第二十五条（节选）　从事农业机械生产作业服务的收入，按照国家规定给予税收优惠。
单类引用要求核对
-/
def check_ad99656251ee_25 : Rule :=
  ⟨"从事农业机械生产作业服务的收入，", "按照国家规定", .national, none, "给予税收优惠"⟩
theorem rule_ad99656251ee_25 (e : Evidence) :
    review check_ad99656251ee_25 e = .conforms ↔ aligned check_ad99656251ee_25 e :=
  aligned_iff check_ad99656251ee_25 e
example : tests check_ad99656251ee_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省劳动人事争议调解仲裁条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd80dda2d51c5
原文节选
第二十二条（节选）　仲裁委员会按照国家有关规定组成。
单类引用要求核对
-/
def check_5546a2343297_22 : Rule :=
  ⟨"仲裁委员会", "按照国家有关规定", .national, none, "组成"⟩
theorem rule_5546a2343297_22 (e : Evidence) :
    review check_5546a2343297_22 e = .conforms ↔ aligned check_5546a2343297_22 e :=
  aligned_iff check_5546a2343297_22 e
example : tests check_5546a2343297_22 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d6d9c7ce9
原文节选
第三十四条（节选）　按照国家有关规定组织特种作业人员的培训、考核、发证；
单类引用要求核对
-/
def check_4c8391f57392_34 : Rule :=
  ⟨"", "按照国家有关规定", .national, none, "组织特种作业人员的培训、考核、发证"⟩
theorem rule_4c8391f57392_34 (e : Evidence) :
    review check_4c8391f57392_34 e = .conforms ↔ aligned check_4c8391f57392_34 e :=
  aligned_iff check_4c8391f57392_34 e
example : tests check_4c8391f57392_34 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省华侨捐赠条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fcae3a7330
原文节选
第十条（节选）　捐赠人捐赠财产的，依照法律、行政法规规定，享受税收优惠待遇。
两类引用要求核对
-/
def check_0cd88a91fe5b_10 : Rule :=
  ⟨"捐赠人捐赠财产的，", "依照法律、行政法规规定", .laws, (some .administrative), "享受税收优惠待遇"⟩
theorem rule_0cd88a91fe5b_10 (e : Evidence) :
    review check_0cd88a91fe5b_10 e = .conforms ↔ aligned check_0cd88a91fe5b_10 e :=
  aligned_iff check_0cd88a91fe5b_10 e
example : tests check_0cd88a91fe5b_10 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101724fe51386674f
原文节选
第十三条（节选）　科研机构、高等院校对新型墙体材料的技术转让和科技成果转化，企业研究与开发新型墙体材料实际发生的技术开发费用，按照国家规定享受税收优惠政策。
单类引用要求核对
-/
def check_f331111242ed_13 : Rule :=
  ⟨"科研机构、高等院校对新型墙体材料的技术转让和科技成果转化，企业研究与开发新型墙体材料实际发生的技术开发费用，", "按照国家规定", .national, none, "享受税收优惠政策"⟩
theorem rule_f331111242ed_13 (e : Evidence) :
    review check_f331111242ed_13 e = .conforms ↔ aligned check_f331111242ed_13 e :=
  aligned_iff check_f331111242ed_13 e
example : tests check_f331111242ed_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第五十六条（节选）　对本级人民代表大会选举的上一级人民代表大会代表的监督，依照有关法律法规规定执行。
两类引用要求核对
-/
def check_4c700194e7f5_56 : Rule :=
  ⟨"对本级人民代表大会选举的上一级人民代表大会代表的监督，", "依照有关法律法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_4c700194e7f5_56 (e : Evidence) :
    review check_4c700194e7f5_56 e = .conforms ↔ aligned check_4c700194e7f5_56 e :=
  aligned_iff check_4c700194e7f5_56 e
example : tests check_4c700194e7f5_56 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0cc232d24ea
原文节选
第五十七条（节选）　对本级人民代表大会及其常务委员会选举、任命的国家机关工作人员的监督，依照有关法律法规规定执行。
两类引用要求核对
-/
def check_4c700194e7f5_57 : Rule :=
  ⟨"对本级人民代表大会及其常务委员会选举、任命的国家机关工作人员的监督，", "依照有关法律法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_4c700194e7f5_57 (e : Evidence) :
    review check_4c700194e7f5_57 e = .conforms ↔ aligned check_4c700194e7f5_57 e :=
  aligned_iff check_4c700194e7f5_57 e
example : tests check_4c700194e7f5_57 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省城市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d132d510d9
原文节选
第四条（节选）　由省人民政府确定，市、县人民政府应由一个部门或一个机构统一负责城市房地产交易管理工作，制作、颁发统一的房地产权证书，并依照有关法律规定，将房屋的所有权和该房屋占用范围内的土地使用权的确认和变更分别载入房地产权证书。
单类引用要求核对
-/
def check_3134aba95732_4 : Rule :=
  ⟨"由省人民政府确定，市、县人民政府应由一个部门或一个机构统一负责城市房地产交易管理工作，制作、颁发统一的房地产权证书，并", "依照有关法律规定", .laws, none, "将房屋的所有权和该房屋占用范围内的土地使用权的确认和变更分别载入房地产权证书"⟩
theorem rule_3134aba95732_4 (e : Evidence) :
    review check_3134aba95732_4 e = .conforms ↔ aligned check_3134aba95732_4 e :=
  aligned_iff check_3134aba95732_4 e
example : tests check_3134aba95732_4 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省城镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cbe37b0c2e
原文节选
第四十一条（节选）　消防救援取用水的，按照有关法律、法规规定执行。
两类引用要求核对
-/
def check_d8df6690cc69_41 : Rule :=
  ⟨"消防救援取用水的，", "按照有关法律、法规规定", .laws, (some .regulations), "执行"⟩
theorem rule_d8df6690cc69_41 (e : Evidence) :
    review check_d8df6690cc69_41 e = .conforms ↔ aligned check_d8df6690cc69_41 e :=
  aligned_iff check_d8df6690cc69_41 e
example : tests check_d8df6690cc69_41 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66aad02d0612
原文节选
第十七条（节选）　市、县人民政府授权的实施机构应当与取得管道燃气特许经营权的经营者，按照国家有关规定签订特许经营协议。
单类引用要求核对
-/
def check_5a97323663a8_17 : Rule :=
  ⟨"市、县人民政府授权的实施机构应当与取得管道燃气特许经营权的经营者，", "按照国家有关规定", .national, none, "签订特许经营协议"⟩
theorem rule_5a97323663a8_17 (e : Evidence) :
    review check_5a97323663a8_17 e = .conforms ↔ aligned check_5a97323663a8_17 e :=
  aligned_iff check_5a97323663a8_17 e
example : tests check_5a97323663a8_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第十九条（节选）　幼儿园的班级人数按照国家和省规定执行。
两类引用要求核对
-/
def check_4a2203e96636_19 : Rule :=
  ⟨"幼儿园的班级人数", "按照国家和省规定", .national, (some .provincial), "执行"⟩
theorem rule_4a2203e96636_19 (e : Evidence) :
    review check_4a2203e96636_19 e = .conforms ↔ aligned check_4a2203e96636_19 e :=
  aligned_iff check_4a2203e96636_19 e
example : tests check_4a2203e96636_19 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第四十五条（节选）　国有企事业单位举办的幼儿园提供普惠性服务的，按照国家有关规定享受奖补政策。
单类引用要求核对
-/
def check_4a2203e96636_45 : Rule :=
  ⟨"国有企事业单位举办的幼儿园提供普惠性服务的，", "按照国家有关规定", .national, none, "享受奖补政策"⟩
theorem rule_4a2203e96636_45 (e : Evidence) :
    review check_4a2203e96636_45 e = .conforms ↔ aligned check_4a2203e96636_45 e :=
  aligned_iff check_4a2203e96636_45 e
example : tests check_4a2203e96636_45 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国体育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8be793cb08fd
原文节选
第六条（节选）　对在体育事业发展中做出突出贡献的组织和个人，按照国家和省有关规定予以表彰、奖励。
两类引用要求核对
-/
def check_e178674ad6ff_6 : Rule :=
  ⟨"对在体育事业发展中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "予以表彰、奖励"⟩
theorem rule_e178674ad6ff_6 (e : Evidence) :
    review check_e178674ad6ff_6 e = .conforms ↔ aligned check_e178674ad6ff_6 e :=
  aligned_iff check_e178674ad6ff_6 e
example : tests check_e178674ad6ff_6 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国公共图书馆法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180742c5c0f0bfa
原文节选
第十条（节选）　公共图书馆应当按照国家有关规定，根据其功能、馆藏规模、馆舍面积、运营模式、服务范围、服务时间及服务人口等因素配备工作人员。
单类引用要求核对
-/
def check_497408186716_10 : Rule :=
  ⟨"公共图书馆应当", "按照国家有关规定", .national, none, "根据其功能、馆藏规模、馆舍面积、运营模式、服务范围、服务时间及服务人口等因素配备工作人员"⟩
theorem rule_497408186716_10 (e : Evidence) :
    review check_497408186716_10 e = .conforms ↔ aligned check_497408186716_10 e :=
  aligned_iff check_497408186716_10 e
example : tests check_497408186716_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第十八条（节选）　当事人因分户要求分立土地承包经营权的，发包方应当与其分别签订承包合同，并按照国家规定办理土地承包经营权证书或林权证书。
单类引用要求核对
-/
def check_f13257741bc5_18 : Rule :=
  ⟨"当事人因分户要求分立土地承包经营权的，发包方应当与其分别签订承包合同，并", "按照国家规定", .national, none, "办理土地承包经营权证书或林权证书"⟩
theorem rule_f13257741bc5_18 (e : Evidence) :
    review check_f13257741bc5_18 e = .conforms ↔ aligned check_f13257741bc5_18 e :=
  aligned_iff check_f13257741bc5_18 e
example : tests check_f13257741bc5_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第三十六条（节选）　土地承包经营权采取互换、转让方式流转，当事人要求登记的，按照国家有关规定办理。
单类引用要求核对
-/
def check_f13257741bc5_36 : Rule :=
  ⟨"土地承包经营权采取互换、转让方式流转，当事人要求登记的，", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_f13257741bc5_36 (e : Evidence) :
    review check_f13257741bc5_36 e = .conforms ↔ aligned check_f13257741bc5_36 e :=
  aligned_iff check_f13257741bc5_36 e
example : tests check_f13257741bc5_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c42895050e
原文节选
第四十八条（节选）　农村土地承包仲裁委员会组成、仲裁员任职条件等事项，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_f13257741bc5_48 : Rule :=
  ⟨"农村土地承包仲裁委员会组成、仲裁员任职条件等事项，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_f13257741bc5_48 (e : Evidence) :
    review check_f13257741bc5_48 e = .conforms ↔ aligned check_f13257741bc5_48 e :=
  aligned_iff check_f13257741bc5_48 e
example : tests check_f13257741bc5_48 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d1ca08ab
原文节选
第十三条（节选）　普通话水平测试等级按照国家规定分为三级六等，最高等级为一级甲等，最低等级为三级乙等。
单类引用要求核对
-/
def check_b5b9dd7015e2_13 : Rule :=
  ⟨"普通话水平测试等级", "按照国家规定", .national, none, "分为三级六等，最高等级为一级甲等，最低等级为三级乙等"⟩
theorem rule_b5b9dd7015e2_13 (e : Evidence) :
    review check_b5b9dd7015e2_13 e = .conforms ↔ aligned check_b5b9dd7015e2_13 e :=
  aligned_iff check_b5b9dd7015e2_13 e
example : tests check_b5b9dd7015e2_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第二十条（节选）　实行耕地保护补偿激励制度，具体按照国家和省有关规定执行。
两类引用要求核对
-/
def check_9f8569187095_20 : Rule :=
  ⟨"实行耕地保护补偿激励制度，具体", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_9f8569187095_20 (e : Evidence) :
    review check_9f8569187095_20 e = .conforms ↔ aligned check_9f8569187095_20 e :=
  aligned_iff check_9f8569187095_20 e
example : tests check_9f8569187095_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fdc30f622b
原文节选
第二十九条（节选）　农用地优先保护类、安全利用类、严格管控类的划分标准按照国家有关规定执行。
单类引用要求核对
-/
def check_f81f171ae96c_29 : Rule :=
  ⟨"农用地优先保护类、安全利用类、严格管控类的划分标准", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_f81f171ae96c_29 (e : Evidence) :
    review check_f81f171ae96c_29 e = .conforms ↔ aligned check_f81f171ae96c_29 e :=
  aligned_iff check_f81f171ae96c_29 e
example : tests check_f81f171ae96c_29 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第九条（节选）　对保障妇女合法权益成绩显著的组织和个人，按照国家及省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_a8e4bc7c704c_9 : Rule :=
  ⟨"对保障妇女合法权益成绩显著的组织和个人，", "按照国家及省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_a8e4bc7c704c_9 (e : Evidence) :
    review check_a8e4bc7c704c_9 e = .conforms ↔ aligned check_a8e4bc7c704c_9 e :=
  aligned_iff check_a8e4bc7c704c_9 e
example : tests check_a8e4bc7c704c_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941af46d1c67d3
原文节选
第三十条（节选）　福利彩票公益金按照国家有关规定用于资助困难妇女的公益活动。
单类引用要求核对
-/
def check_a8e4bc7c704c_30 : Rule :=
  ⟨"福利彩票公益金", "按照国家有关规定", .national, none, "用于资助困难妇女的公益活动"⟩
theorem rule_a8e4bc7c704c_30 (e : Evidence) :
    review check_a8e4bc7c704c_30 e = .conforms ↔ aligned check_a8e4bc7c704c_30 e :=
  aligned_iff check_a8e4bc7c704c_30 e
example : tests check_a8e4bc7c704c_30 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第二十八条（节选）　工会依照国家规定对新建、扩建企业和技术改造工程中的劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投产使用进行监督。
单类引用要求核对
-/
def check_62a0a78be093_28 : Rule :=
  ⟨"工会", "依照国家规定", .national, none, "对新建、扩建企业和技术改造工程中的劳动条件和安全卫生设施与主体工程同时设计、同时施工、同时投产使用进行监督"⟩
theorem rule_62a0a78be093_28 (e : Evidence) :
    review check_62a0a78be093_28 e = .conforms ↔ aligned check_62a0a78be093_28 e :=
  aligned_iff check_62a0a78be093_28 e
example : tests check_62a0a78be093_28 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d41657cbb
原文节选
第四十一条（节选）　县级以上各级总工会所属事业单位的离休、退休人员的费用，按照国家有关规定，由同级人民政府财政负担；
单类引用要求核对
-/
def check_62a0a78be093_41 : Rule :=
  ⟨"县级以上各级总工会所属事业单位的离休、退休人员的费用，", "按照国家有关规定", .national, none, "由同级人民政府财政负担"⟩
theorem rule_62a0a78be093_41 (e : Evidence) :
    review check_62a0a78be093_41 e = .conforms ↔ aligned check_62a0a78be093_41 e :=
  aligned_iff check_62a0a78be093_41 e
example : tests check_62a0a78be093_41 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194d9fd0de1733c
原文节选
第十二条（节选）　归侨、侨眷在资金、技术、人才、设备引进和商品出口、劳务输出等方面做出突出贡献的，按照国家和省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_e5efa481b26e_12 : Rule :=
  ⟨"归侨、侨眷在资金、技术、人才、设备引进和商品出口、劳务输出等方面做出突出贡献的，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_e5efa481b26e_12 (e : Evidence) :
    review check_e5efa481b26e_12 e = .conforms ↔ aligned check_e5efa481b26e_12 e :=
  aligned_iff check_e5efa481b26e_12 e
example : tests check_e5efa481b26e_12 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第十四条（节选）　对落聘的国家支付工资的教师，其工作调整，由学校、教育行政部门和人事部门按照国家有关规定办理。
单类引用要求核对
-/
def check_1c27c6e89571_14 : Rule :=
  ⟨"对落聘的国家支付工资的教师，其工作调整，由学校、教育行政部门和人事部门", "按照国家有关规定", .national, none, "办理"⟩
theorem rule_1c27c6e89571_14 (e : Evidence) :
    review check_1c27c6e89571_14 e = .conforms ↔ aligned check_1c27c6e89571_14 e :=
  aligned_iff check_1c27c6e89571_14 e
example : tests check_1c27c6e89571_14 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284319cb0292
原文节选
第二十条（节选）　国家补助、集体支付工资的教师退养后，按照国家有关规定发给生活补助费。
单类引用要求核对
-/
def check_1c27c6e89571_20 : Rule :=
  ⟨"国家补助、集体支付工资的教师退养后，", "按照国家有关规定", .national, none, "发给生活补助费"⟩
theorem rule_1c27c6e89571_20 (e : Evidence) :
    review check_1c27c6e89571_20 e = .conforms ↔ aligned check_1c27c6e89571_20 e :=
  aligned_iff check_1c27c6e89571_20 e
example : tests check_1c27c6e89571_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ecf5788bc0fa7
原文节选
第十六条（节选）　辟为参观游览场所的国有文物保护单位的经营性收入，按照国家和省有关规定用于文物保护单位的修缮、保养和安全管理。
两类引用要求核对
-/
def check_13b2d9a92c3e_16 : Rule :=
  ⟨"辟为参观游览场所的国有文物保护单位的经营性收入，", "按照国家和省有关规定", .national, (some .provincial), "用于文物保护单位的修缮、保养和安全管理"⟩
theorem rule_13b2d9a92c3e_16 (e : Evidence) :
    review check_13b2d9a92c3e_16 e = .conforms ↔ aligned check_13b2d9a92c3e_16 e :=
  aligned_iff check_13b2d9a92c3e_16 e
example : tests check_13b2d9a92c3e_16 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文节选
第四条（节选）　建立林业基金和森林生态效益补偿基金制度，具体办法由省人民政府按照国家有关规定制定。
单类引用要求核对
-/
def check_772ad1cc7705_4 : Rule :=
  ⟨"建立林业基金和森林生态效益补偿基金制度，具体办法由省人民政府", "按照国家有关规定", .national, none, "制定"⟩
theorem rule_772ad1cc7705_4 (e : Evidence) :
    review check_772ad1cc7705_4 e = .conforms ↔ aligned check_772ad1cc7705_4 e :=
  aligned_iff check_772ad1cc7705_4 e
example : tests check_772ad1cc7705_4 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194d9fc20126210
原文节选
第十三条（节选）　林木采伐许可证的申请、核发按照国家有关规定执行。
单类引用要求核对
-/
def check_772ad1cc7705_13 : Rule :=
  ⟨"林木采伐许可证的申请、核发", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_772ad1cc7705_13 (e : Evidence) :
    review check_772ad1cc7705_13 e = .conforms ↔ aligned check_772ad1cc7705_13 e :=
  aligned_iff check_772ad1cc7705_13 e
example : tests check_772ad1cc7705_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d018074535ec60c76
原文节选
第二十三条（节选）　河道及水工程的管理和保护范围的划定，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_d947b7882b46_23 : Rule :=
  ⟨"河道及水工程的管理和保护范围的划定，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_d947b7882b46_23 (e : Evidence) :
    review check_d947b7882b46_23 e = .conforms ↔ aligned check_d947b7882b46_23 e :=
  aligned_iff check_d947b7882b46_23 e
example : tests check_d947b7882b46_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180744e1e8d0d4c
原文节选
第十条（节选）　权属有争议的，按照有关法律规定处理。
单类引用要求核对
-/
def check_8d566647e2ed_10 : Rule :=
  ⟨"权属有争议的，", "按照有关法律规定", .laws, none, "处理"⟩
theorem rule_8d566647e2ed_10 (e : Evidence) :
    review check_8d566647e2ed_10 e = .conforms ↔ aligned check_8d566647e2ed_10 e :=
  aligned_iff check_8d566647e2ed_10 e
example : tests check_8d566647e2ed_10 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国环境影响评价法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191b17bd22f1a1b
原文节选
第九条（节选）　应当进行环境影响评价的规划的具体范围，按照国家有关规定执行。
单类引用要求核对
-/
def check_ae52862f7280_9 : Rule :=
  ⟨"应当进行环境影响评价的规划的具体范围，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_ae52862f7280_9 (e : Evidence) :
    review check_ae52862f7280_9 e = .conforms ↔ aligned check_ae52862f7280_9 e :=
  aligned_iff check_ae52862f7280_9 e
example : tests check_ae52862f7280_9 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第十七条（节选）　城市220千伏以下变电站申请办理建设工程规划许可证，可以按照国家规定将用地预审意见作为使用土地证明文件。
单类引用要求核对
-/
def check_b06286f3bb1d_17 : Rule :=
  ⟨"城市220千伏以下变电站申请办理建设工程规划许可证，可以", "按照国家规定", .national, none, "将用地预审意见作为使用土地证明文件"⟩
theorem rule_b06286f3bb1d_17 (e : Evidence) :
    review check_b06286f3bb1d_17 e = .conforms ↔ aligned check_b06286f3bb1d_17 e :=
  aligned_iff check_b06286f3bb1d_17 e
example : tests check_b06286f3bb1d_17 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第十九条（节选）　省人民政府及其有关部门按照国家有关规定建立基本养老金正常调整机制。
单类引用要求核对
-/
def check_c7d8836680aa_19 : Rule :=
  ⟨"省人民政府及其有关部门", "按照国家有关规定", .national, none, "建立基本养老金正常调整机制"⟩
theorem rule_c7d8836680aa_19 (e : Evidence) :
    review check_c7d8836680aa_19 e = .conforms ↔ aligned check_c7d8836680aa_19 e :=
  aligned_iff check_c7d8836680aa_19 e
example : tests check_c7d8836680aa_19 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国职业教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01862427b96e1107
原文节选
第二十五条（节选）　对技能大师、劳动模范、能工巧匠、非物质文化遗产代表性传承人等高技能人才，可以按照国家规定以直接考察方式招聘到与所获技能奖项相关的岗位任教。
单类引用要求核对
-/
def check_43547675e9f6_25 : Rule :=
  ⟨"对技能大师、劳动模范、能工巧匠、非物质文化遗产代表性传承人等高技能人才，可以", "按照国家规定", .national, none, "以直接考察方式招聘到与所获技能奖项相关的岗位任教"⟩
theorem rule_43547675e9f6_25 (e : Evidence) :
    review check_43547675e9f6_25 e = .conforms ↔ aligned check_43547675e9f6_25 e :=
  aligned_iff check_43547675e9f6_25 e
example : tests check_43547675e9f6_25 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第二十三条（节选）　野猪等有重要生态、科学、社会价值的陆生野生动物因数量增长超过生态容量并对生产、生活造成严重危害的，有关县级以上人民政府野生动物保护主管部门应当依照国家和省有关规定，制定种群调控计划，合理确定猎捕数量，报省人民政府野生动物保护主管部门批准后组织专业人员进行猎捕。
两类引用要求核对
-/
def check_ef072dd92fd9_23 : Rule :=
  ⟨"野猪等有重要生态、科学、社会价值的陆生野生动物因数量增长超过生态容量并对生产、生活造成严重危害的，有关县级以上人民政府野生动物保护主管部门应当", "依照国家和省有关规定", .national, (some .provincial), "制定种群调控计划，合理确定猎捕数量，报省人民政府野生动物保护主管部门批准后组织专业人员进行猎捕"⟩
theorem rule_ef072dd92fd9_23 (e : Evidence) :
    review check_ef072dd92fd9_23 e = .conforms ↔ aligned check_ef072dd92fd9_23 e :=
  aligned_iff check_ef072dd92fd9_23 e
example : tests check_ef072dd92fd9_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第四十一条（节选）　本办法规定的猎获物价值、野生动物及其制品价值的评估标准和方法，以及没收野生动物及其制品的处置，按照国家有关规定执行。
单类引用要求核对
-/
def check_ef072dd92fd9_41 : Rule :=
  ⟨"本办法规定的猎获物价值、野生动物及其制品价值的评估标准和方法，以及没收野生动物及其制品的处置，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_ef072dd92fd9_41 (e : Evidence) :
    review check_ef072dd92fd9_41 e = .conforms ↔ aligned check_ef072dd92fd9_41 e :=
  aligned_iff check_ef072dd92fd9_41 e
example : tests check_ef072dd92fd9_41 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180745584350d6a
原文节选
第二十七条（节选）　对经有调度权限的防汛指挥机构调度运用后的行洪区、蓄洪区，依照国家和省有关规定给予补偿、救助。
两类引用要求核对
-/
def check_e15fc4cfeab0_27 : Rule :=
  ⟨"对经有调度权限的防汛指挥机构调度运用后的行洪区、蓄洪区，", "依照国家和省有关规定", .national, (some .provincial), "给予补偿、救助"⟩
theorem rule_e15fc4cfeab0_27 (e : Evidence) :
    review check_e15fc4cfeab0_27 e = .conforms ↔ aligned check_e15fc4cfeab0_27 e :=
  aligned_iff check_e15fc4cfeab0_27 e
example : tests check_e15fc4cfeab0_27 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省审计监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06c29307c2e
原文节选
第二十六条（节选）　在其任职期间按照国家和省有关规定进行经济责任审计监督。
两类引用要求核对
-/
def check_21f3867fc71d_26 : Rule :=
  ⟨"在其任职期间", "按照国家和省有关规定", .national, (some .provincial), "进行经济责任审计监督"⟩
theorem rule_21f3867fc71d_26 (e : Evidence) :
    review check_21f3867fc71d_26 e = .conforms ↔ aligned check_21f3867fc71d_26 e :=
  aligned_iff check_21f3867fc71d_26 e
example : tests check_21f3867fc71d_26 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省工业企业技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845e6be0519
原文节选
第二十四条（节选）　企业为开发新技术、新产品、新工艺发生的研究开发费用，未形成无形资产计入当期损益的，在按照国家规定据实扣除的基础上，按照研究开发费用的50%加计扣除；
单类引用要求核对
-/
def check_0eb8de38e23c_24 : Rule :=
  ⟨"企业为开发新技术、新产品、新工艺发生的研究开发费用，未形成无形资产计入当期损益的，在", "按照国家规定", .national, none, "据实扣除的基础上，按照研究开发费用的50%加计扣除"⟩
theorem rule_0eb8de38e23c_24 (e : Evidence) :
    review check_0eb8de38e23c_24 e = .conforms ↔ aligned check_0eb8de38e23c_24 e :=
  aligned_iff check_0eb8de38e23c_24 e
example : tests check_0eb8de38e23c_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b846aca9451ce
原文节选
第二十八条（节选）　经批准占道施工、挖掘城市道路的，城市道路占用费、挖掘修复费的收取、使用按照国家和省有关规定执行。
两类引用要求核对
-/
def check_e721475e534e_28 : Rule :=
  ⟨"经批准占道施工、挖掘城市道路的，城市道路占用费、挖掘修复费的收取、使用", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_e721475e534e_28 (e : Evidence) :
    review check_e721475e534e_28 e = .conforms ↔ aligned check_e721475e534e_28 e :=
  aligned_iff check_e721475e534e_28 e
example : tests check_e721475e534e_28 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第二十四条（节选）　广播电台、电视台、广播电视站、广播电视发射台、转播台、微波站、卫星上行站、有线广播电视传输覆盖网等，应当按照国家规定播放或者转播广播电视节目。
单类引用要求核对
-/
def check_a6fb4b4326b4_24 : Rule :=
  ⟨"广播电台、电视台、广播电视站、广播电视发射台、转播台、微波站、卫星上行站、有线广播电视传输覆盖网等，应当", "按照国家规定", .national, none, "播放或者转播广播电视节目"⟩
theorem rule_a6fb4b4326b4_24 (e : Evidence) :
    review check_a6fb4b4326b4_24 e = .conforms ↔ aligned check_a6fb4b4326b4_24 e :=
  aligned_iff check_a6fb4b4326b4_24 e
example : tests check_a6fb4b4326b4_24 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第二十七条（节选）　从事互联网视听节目服务应当依照国家有关规定，取得信息网络传播视听节目许可证或者履行备案手续。
单类引用要求核对
-/
def check_a6fb4b4326b4_27 : Rule :=
  ⟨"从事互联网视听节目服务应当", "依照国家有关规定", .national, none, "取得信息网络传播视听节目许可证或者履行备案手续"⟩
theorem rule_a6fb4b4326b4_27 (e : Evidence) :
    review check_a6fb4b4326b4_27 e = .conforms ↔ aligned check_a6fb4b4326b4_27 e :=
  aligned_iff check_a6fb4b4326b4_27 e
example : tests check_a6fb4b4326b4_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d6d67a1345
原文节选
第三十三条（节选）　新建、改建和扩建住宅小区，应当按照国家有关规定配套设置有线广播电视设施，并纳入住宅小区工程总体验收。
单类引用要求核对
-/
def check_a6fb4b4326b4_33 : Rule :=
  ⟨"新建、改建和扩建住宅小区，应当", "按照国家有关规定", .national, none, "配套设置有线广播电视设施，并纳入住宅小区工程总体验收"⟩
theorem rule_a6fb4b4326b4_33 (e : Evidence) :
    review check_a6fb4b4326b4_33 e = .conforms ↔ aligned check_a6fb4b4326b4_33 e :=
  aligned_iff check_a6fb4b4326b4_33 e
example : tests check_a6fb4b4326b4_33 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第二十一条（节选）　引江济淮工程水量调度方案和年度水量调度计划的编制、下达按照国家有关规定执行。
单类引用要求核对
-/
def check_69948308459d_21 : Rule :=
  ⟨"引江济淮工程水量调度方案和年度水量调度计划的编制、下达", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_69948308459d_21 (e : Evidence) :
    review check_69948308459d_21 e = .conforms ↔ aligned check_69948308459d_21 e :=
  aligned_iff check_69948308459d_21 e
example : tests check_69948308459d_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b301d7a9e
原文节选
第二十一条（节选）　税务机关依照国家有关规定审核后，给予办理。
单类引用要求核对
-/
def check_ddacd40fa304_21 : Rule :=
  ⟨"税务机关", "依照国家有关规定", .national, none, "审核后，给予办理"⟩
theorem rule_ddacd40fa304_21 (e : Evidence) :
    review check_ddacd40fa304_21 e = .conforms ↔ aligned check_ddacd40fa304_21 e :=
  aligned_iff check_ddacd40fa304_21 e
example : tests check_ddacd40fa304_21 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197521056be39e6
原文节选
第十八条（节选）　义务兵服现役期间，其家庭由批准入伍地县级人民政府按照国家和省有关规定发给优待金，同时按照规定享受其他优待。
两类引用要求核对
-/
def check_95cb8e645411_18 : Rule :=
  ⟨"义务兵服现役期间，其家庭由批准入伍地县级人民政府", "按照国家和省有关规定", .national, (some .provincial), "发给优待金，同时按照规定享受其他优待"⟩
theorem rule_95cb8e645411_18 (e : Evidence) :
    review check_95cb8e645411_18 e = .conforms ↔ aligned check_95cb8e645411_18 e :=
  aligned_iff check_95cb8e645411_18 e
example : tests check_95cb8e645411_18 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612891d3924876
原文节选
第三十六条（节选）　旅行社约定的旅游饭店、运输企业、餐馆、购物场所、景区等，在提供约定的服务中侵害旅游者合法权益的，旅游者可以依照法律规定直接要求旅行社赔偿；
单类引用要求核对
-/
def check_950f5ebbbdd9_36 : Rule :=
  ⟨"旅行社约定的旅游饭店、运输企业、餐馆、购物场所、景区等，在提供约定的服务中侵害旅游者合法权益的，旅游者可以", "依照法律规定", .laws, none, "直接要求旅行社赔偿"⟩
theorem rule_950f5ebbbdd9_36 (e : Evidence) :
    review check_950f5ebbbdd9_36 e = .conforms ↔ aligned check_950f5ebbbdd9_36 e :=
  aligned_iff check_950f5ebbbdd9_36 e
example : tests check_950f5ebbbdd9_36 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b60e6324300c1
原文节选
第三十六条（节选）　无线电管理机构依据国家和省有关规定，设置无线电管理技术设施保护标识，并公布保护电话。
两类引用要求核对
-/
def check_679c8df46a00_36 : Rule :=
  ⟨"无线电管理机构", "依据国家和省有关规定", .national, (some .provincial), "设置无线电管理技术设施保护标识，并公布保护电话"⟩
theorem rule_679c8df46a00_36 (e : Evidence) :
    review check_679c8df46a00_36 e = .conforms ↔ aligned check_679c8df46a00_36 e :=
  aligned_iff check_679c8df46a00_36 e
example : tests check_679c8df46a00_36 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第八条（节选）　对保护未成年人有显著成绩的组织和个人，按照国家和省有关规定给予表彰和奖励。
两类引用要求核对
-/
def check_c64f875be52e_8 : Rule :=
  ⟨"对保护未成年人有显著成绩的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰和奖励"⟩
theorem rule_c64f875be52e_8 (e : Evidence) :
    review check_c64f875be52e_8 e = .conforms ↔ aligned check_c64f875be52e_8 e :=
  aligned_iff check_c64f875be52e_8 e
example : tests check_c64f875be52e_8 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第二十条（节选）　考入普通高等学校的残疾学生，按照省有关规定享受一次性救助和学年救助。
单类引用要求核对
-/
def check_37b92f9c4313_20 : Rule :=
  ⟨"考入普通高等学校的残疾学生，", "按照省有关规定", .provincial, none, "享受一次性救助和学年救助"⟩
theorem rule_37b92f9c4313_20 (e : Evidence) :
    review check_37b92f9c4313_20 e = .conforms ↔ aligned check_37b92f9c4313_20 e :=
  aligned_iff check_37b92f9c4313_20 e
example : tests check_37b92f9c4313_20 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc39391b05
原文节选
第二十四条（节选）　设区的市和县级人民政府不履行或者不正确履行职责，致使本地区超限超载运输现象严重的，由上级人民政府按照国家和省有关规定对其负责人实行问责。
两类引用要求核对
-/
def check_63873c4e4175_24 : Rule :=
  ⟨"设区的市和县级人民政府不履行或者不正确履行职责，致使本地区超限超载运输现象严重的，由上级人民政府", "按照国家和省有关规定", .national, (some .provincial), "对其负责人实行问责"⟩
theorem rule_63873c4e4175_24 (e : Evidence) :
    review check_63873c4e4175_24 e = .conforms ↔ aligned check_63873c4e4175_24 e :=
  aligned_iff check_63873c4e4175_24 e
example : tests check_63873c4e4175_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第二十七条（节选）　根据国家相关规定，探索设立法律援助职称专业，畅通职称申报渠道，推动法律援助队伍专业化发展。
单类引用要求核对
-/
def check_fedb2f4f837a_27 : Rule :=
  ⟨"", "根据国家相关规定", .national, none, "探索设立法律援助职称专业，畅通职称申报渠道，推动法律援助队伍专业化发展"⟩
theorem rule_fedb2f4f837a_27 (e : Evidence) :
    review check_fedb2f4f837a_27 e = .conforms ↔ aligned check_fedb2f4f837a_27 e :=
  aligned_iff check_fedb2f4f837a_27 e
example : tests check_fedb2f4f837a_27 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51ee27de705e
原文节选
第十八条（节选）　工程建设项目涉及多项测绘服务的，按照国家规定推行在用地、规划、施工、竣工验收及不动产登记等阶段对同一标的物只测一次，实行一次委托、联合测绘、成果共享，避免重复测绘。
单类引用要求核对
-/
def check_90df118e1e40_18 : Rule :=
  ⟨"工程建设项目涉及多项测绘服务的，", "按照国家规定", .national, none, "推行在用地、规划、施工、竣工验收及不动产登记等阶段对同一标的物只测一次，实行一次委托、联合测绘、成果共享，避免重复测绘"⟩
theorem rule_90df118e1e40_18 (e : Evidence) :
    review check_90df118e1e40_18 e = .conforms ↔ aligned check_90df118e1e40_18 e :=
  aligned_iff check_90df118e1e40_18 e
example : tests check_90df118e1e40_18 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第十五条（节选）　住房和城乡建设部门按照国家和本省有关规定，负责建设工程消防设计审查、消防验收、备案和抽查工作。
两类引用要求核对
-/
def check_797aea3f5e44_15 : Rule :=
  ⟨"住房和城乡建设部门", "按照国家和本省有关规定", .national, (some .provincial), "负责建设工程消防设计审查、消防验收、备案和抽查工作"⟩
theorem rule_797aea3f5e44_15 (e : Evidence) :
    review check_797aea3f5e44_15 e = .conforms ↔ aligned check_797aea3f5e44_15 e :=
  aligned_iff check_797aea3f5e44_15 e
example : tests check_797aea3f5e44_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第三十四条（节选）　经省人民政府科学技术行政部门会同财政、税务等部门认定的科普基地，以及经省科学技术协会认定的科普教育基地，依照国家和省有关规定享受优惠政策。
两类引用要求核对
-/
def check_253f3f6f4997_34 : Rule :=
  ⟨"经省人民政府科学技术行政部门会同财政、税务等部门认定的科普基地，以及经省科学技术协会认定的科普教育基地，", "依照国家和省有关规定", .national, (some .provincial), "享受优惠政策"⟩
theorem rule_253f3f6f4997_34 (e : Evidence) :
    review check_253f3f6f4997_34 e = .conforms ↔ aligned check_253f3f6f4997_34 e :=
  aligned_iff check_253f3f6f4997_34 e
example : tests check_253f3f6f4997_34 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第三十五条（节选）　出版发行科普类图书、期刊、报纸、音像制品，依照国家有关规定享受优惠政策。
单类引用要求核对
-/
def check_253f3f6f4997_35 : Rule :=
  ⟨"出版发行科普类图书、期刊、报纸、音像制品，", "依照国家有关规定", .national, none, "享受优惠政策"⟩
theorem rule_253f3f6f4997_35 (e : Evidence) :
    review check_253f3f6f4997_35 e = .conforms ↔ aligned check_253f3f6f4997_35 e :=
  aligned_iff check_253f3f6f4997_35 e
example : tests check_253f3f6f4997_35 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第八条（节选）　红色资源认定标准和认定办法，由省红色资源保护和传承联席会议按照国家有关规定制定。
单类引用要求核对
-/
def check_e62c607305a7_8 : Rule :=
  ⟨"红色资源认定标准和认定办法，由省红色资源保护和传承联席会议", "按照国家有关规定", .national, none, "制定"⟩
theorem rule_e62c607305a7_8 (e : Evidence) :
    review check_e62c607305a7_8 e = .conforms ↔ aligned check_e62c607305a7_8 e :=
  aligned_iff check_e62c607305a7_8 e
example : tests check_e62c607305a7_8 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省红色资源保护和传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2ae9c017dc60e3c270720
原文节选
第十七条（节选）　属于档案、可移动文物的，按照有关法律法规规定，实施保护管理；
两类引用要求核对
-/
def check_e62c607305a7_17 : Rule :=
  ⟨"属于档案、可移动文物的，", "按照有关法律法规规定", .laws, (some .regulations), "实施保护管理"⟩
theorem rule_e62c607305a7_17 (e : Evidence) :
    review check_e62c607305a7_17 e = .conforms ↔ aligned check_e62c607305a7_17 e :=
  aligned_iff check_e62c607305a7_17 e
example : tests check_e62c607305a7_17 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第二十四条（节选）　对老年教育工作中做出突出贡献的组织和个人，按照国家和省有关规定给予表彰、奖励。
两类引用要求核对
-/
def check_43e4e6395104_24 : Rule :=
  ⟨"对老年教育工作中做出突出贡献的组织和个人，", "按照国家和省有关规定", .national, (some .provincial), "给予表彰、奖励"⟩
theorem rule_43e4e6395104_24 (e : Evidence) :
    review check_43e4e6395104_24 e = .conforms ↔ aligned check_43e4e6395104_24 e :=
  aligned_iff check_43e4e6395104_24 e
example : tests check_43e4e6395104_24 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省自建房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01856099b6b07071
原文节选
第三十一条（节选）　历史建筑和文物保护单位、风景名胜区、自然保护区、宗教活动场所等范围内的自建房屋安全管理，以及自建房屋的消防、电梯、供水、供电、供热、燃气、通讯、防雷、抗震等专业设施设备的安全管理，依照有关法律、法规的规定执行。
两类引用要求核对
-/
def check_79468768a60d_31 : Rule :=
  ⟨"历史建筑和文物保护单位、风景名胜区、自然保护区、宗教活动场所等范围内的自建房屋安全管理，以及自建房屋的消防、电梯、供水、供电、供热、燃气、通讯、防雷、抗震等专业设施设备的安全管理，", "依照有关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_79468768a60d_31 (e : Evidence) :
    review check_79468768a60d_31 e = .conforms ↔ aligned check_79468768a60d_31 e :=
  aligned_iff check_79468768a60d_31 e
example : tests check_79468768a60d_31 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第十一条（节选）　具体划分标准依照国家和本省有关规定执行。
两类引用要求核对
-/
def check_49216ee8e179_11 : Rule :=
  ⟨"具体划分标准", "依照国家和本省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_49216ee8e179_11 (e : Evidence) :
    review check_49216ee8e179_11 e = .conforms ↔ aligned check_49216ee8e179_11 e :=
  aligned_iff check_49216ee8e179_11 e
example : tests check_49216ee8e179_11 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第十二条（节选）　国家级自然保护区的建立，按照国家有关规定办理审批手续。
单类引用要求核对
-/
def check_49216ee8e179_12 : Rule :=
  ⟨"国家级自然保护区的建立，", "按照国家有关规定", .national, none, "办理审批手续"⟩
theorem rule_49216ee8e179_12 (e : Evidence) :
    review check_49216ee8e179_12 e = .conforms ↔ aligned check_49216ee8e179_12 e :=
  aligned_iff check_49216ee8e179_12 e
example : tests check_49216ee8e179_12 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c95d0180746099a80f3e
原文节选
第四十二条（节选）　县级以上人民政府发展改革、经济和信息化、住房城乡建设、水行政、财政等有关部门，应当对节水改造项目、节水示范项目和非常规水源开发利用项目优先立项，并根据国家和省有关规定给予税费等政策和资金扶持。
两类引用要求核对
-/
def check_bbd6fd231906_42 : Rule :=
  ⟨"县级以上人民政府发展改革、经济和信息化、住房城乡建设、水行政、财政等有关部门，应当对节水改造项目、节水示范项目和非常规水源开发利用项目优先立项，并", "根据国家和省有关规定", .national, (some .provincial), "给予税费等政策和资金扶持"⟩
theorem rule_bbd6fd231906_42 (e : Evidence) :
    review check_bbd6fd231906_42 e = .conforms ↔ aligned check_bbd6fd231906_42 e :=
  aligned_iff check_bbd6fd231906_42 e
example : tests check_bbd6fd231906_42 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第十三条（节选）　政府投资项目和企业投资项目的节能审查，按照国家有关规定进行。
单类引用要求核对
-/
def check_2b082d3eb167_13 : Rule :=
  ⟨"政府投资项目和企业投资项目的节能审查，", "按照国家有关规定", .national, none, "进行"⟩
theorem rule_2b082d3eb167_13 (e : Evidence) :
    review check_2b082d3eb167_13 e = .conforms ↔ aligned check_2b082d3eb167_13 e :=
  aligned_iff check_2b082d3eb167_13 e
example : tests check_2b082d3eb167_13 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744c32d8c408ba
原文节选
第三十七条（节选）　省人民政府节能主管部门根据国家有关规定，开展用能权有偿使用和交易工作。
单类引用要求核对
-/
def check_2b082d3eb167_37 : Rule :=
  ⟨"省人民政府节能主管部门", "根据国家有关规定", .national, none, "开展用能权有偿使用和交易工作"⟩
theorem rule_2b082d3eb167_37 (e : Evidence) :
    review check_2b082d3eb167_37 e = .conforms ↔ aligned check_2b082d3eb167_37 e :=
  aligned_iff check_2b082d3eb167_37 e
example : tests check_2b082d3eb167_37 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d1f51a9621991
原文节选
第四条（节选）　国家权力机关、司法机关、新闻媒体和公民、法人、其他组织对行政执法活动的监督依照有关法律、法规的规定进行。
两类引用要求核对
-/
def check_8caffbd33df9_4 : Rule :=
  ⟨"国家权力机关、司法机关、新闻媒体和公民、法人、其他组织对行政执法活动的监督", "依照有关法律、法规的规定", .laws, (some .regulations), "进行"⟩
theorem rule_8caffbd33df9_4 (e : Evidence) :
    review check_8caffbd33df9_4 e = .conforms ↔ aligned check_8caffbd33df9_4 e :=
  aligned_iff check_8caffbd33df9_4 e
example : tests check_8caffbd33df9_4 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec06260477a74
原文节选
第十一条（节选）　出口商品、出版古籍和文学书籍及其他需要使用非国家法定计量单位的，按照国家有关规定执行。
单类引用要求核对
-/
def check_e8ba5ef856ed_11 : Rule :=
  ⟨"出口商品、出版古籍和文学书籍及其他需要使用非国家法定计量单位的，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_e8ba5ef856ed_11 (e : Evidence) :
    review check_e8ba5ef856ed_11 e = .conforms ↔ aligned check_e8ba5ef856ed_11 e :=
  aligned_iff check_e8ba5ef856ed_11 e
example : tests check_e8ba5ef856ed_11 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba05a3de14a07
原文节选
第七十二条（节选）　网络预约出租汽车经营服务管理依照国家有关规定执行。
单类引用要求核对
-/
def check_36842c2a0965_72 : Rule :=
  ⟨"网络预约出租汽车经营服务管理", "依照国家有关规定", .national, none, "执行"⟩
theorem rule_36842c2a0965_72 (e : Evidence) :
    review check_36842c2a0965_72 e = .conforms ↔ aligned check_36842c2a0965_72 e :=
  aligned_iff check_36842c2a0965_72 e
example : tests check_36842c2a0965_72 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《安徽省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a200e3c6c05a2
原文节选
第四十五条（节选）　船舶污染事故的调查处理，按照国家有关规定执行。
单类引用要求核对
-/
def check_a0207cd7bf41_45 : Rule :=
  ⟨"船舶污染事故的调查处理，", "按照国家有关规定", .national, none, "执行"⟩
theorem rule_a0207cd7bf41_45 (e : Evidence) :
    review check_a0207cd7bf41_45 e = .conforms ↔ aligned check_a0207cd7bf41_45 e :=
  aligned_iff check_a0207cd7bf41_45 e
example : tests check_a0207cd7bf41_45 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
