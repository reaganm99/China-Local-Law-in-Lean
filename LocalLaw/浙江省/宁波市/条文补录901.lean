import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第十一条（节选）　境外组织或者个人可以依法与境内组织或者个人在高新区兴办合资、合作的高科技企业。
主体许可行为
-/
def check_97021d2cfcef_11 : Rule := ⟨.may, none, some "境外组织或者个人", "依法与境内组织或者个人在高新区兴办合资、合作的高科技企业"⟩
theorem rule_97021d2cfcef_11 (x : Request) :
    basis check_97021d2cfcef_11 x = .allowed ↔ established check_97021d2cfcef_11 x :=
  basis_iff check_97021d2cfcef_11 x
example : tests check_97021d2cfcef_11 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第三十六条（节选）　风险投资机构可以依法通过企业购并、股权转让、证券市场上市以及其他方式回收其风险投资。
主体许可行为
-/
def check_97021d2cfcef_36 : Rule := ⟨.may, none, some "风险投资机构", "依法通过企业购并、股权转让、证券市场上市以及其他方式回收其风险投资"⟩
theorem rule_97021d2cfcef_36 (x : Request) :
    basis check_97021d2cfcef_36 x = .allowed ↔ established check_97021d2cfcef_36 x :=
  basis_iff check_97021d2cfcef_36 x
example : tests check_97021d2cfcef_36 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fa0182dc2
原文节选
第六条（节选）　代表有权对市人民代表大会及其常务委员会、市人民政府及其所属部门、市中级人民法院、市人民检察院、宁波海事法院和其他机关、组织的工作提出建议、批评和意见。
主体权利行使
-/
def check_254a9fbecb2d_6 : Rule := ⟨.right, none, some "代表", "对市人民代表大会及其常务委员会、市人民政府及其所属部门、市中级人民法院、市人民检察院、宁波海事法院和其他机关、组织的工作提出建议、批评和意见"⟩
theorem rule_254a9fbecb2d_6 (x : Request) :
    basis check_254a9fbecb2d_6 x = .entitled ↔ established check_254a9fbecb2d_6 x :=
  basis_iff check_254a9fbecb2d_6 x
example : tests check_254a9fbecb2d_6 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第十二条（节选）　村（居）民委员会、企业事业单位人民调解委员会可以建立调解小组和信息员队伍。
主体许可行为
-/
def check_059b6c9e0ed7_12 : Rule := ⟨.may, none, some "村（居）民委员会、企业事业单位人民调解委员会", "建立调解小组和信息员队伍"⟩
theorem rule_059b6c9e0ed7_12 (x : Request) :
    basis check_059b6c9e0ed7_12 x = .allowed ↔ established check_059b6c9e0ed7_12 x :=
  basis_iff check_059b6c9e0ed7_12 x
example : tests check_059b6c9e0ed7_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第二十条（节选）　一方当事人人数众多的，可以推选五名以下代表人参加调解。
条件许可行为
-/
def check_059b6c9e0ed7_20 : Rule := ⟨.may, some "一方当事人人数众多的", none, "推选五名以下代表人参加调解"⟩
theorem rule_059b6c9e0ed7_20 (x : Request) :
    basis check_059b6c9e0ed7_20 x = .allowed ↔ established check_059b6c9e0ed7_20 x :=
  basis_iff check_059b6c9e0ed7_20 x
example : tests check_059b6c9e0ed7_20 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市人民调解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f093e4f68
原文节选
第二十五条（节选）　双方当事人可以依法向人民法院申请司法确认。
主体许可行为
-/
def check_059b6c9e0ed7_25 : Rule := ⟨.may, none, some "双方当事人", "依法向人民法院申请司法确认"⟩
theorem rule_059b6c9e0ed7_25 (x : Request) :
    basis check_059b6c9e0ed7_25 x = .allowed ↔ established check_059b6c9e0ed7_25 x :=
  basis_iff check_059b6c9e0ed7_25 x
example : tests check_059b6c9e0ed7_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第十五条（节选）　企业方要求工资集体协商的，可以向本企业工会提出工资集体协商要求。
条件许可行为
-/
def check_724d51797d69_15 : Rule := ⟨.may, some "企业方要求工资集体协商的", none, "向本企业工会提出工资集体协商要求"⟩
theorem rule_724d51797d69_15 (x : Request) :
    basis check_724d51797d69_15 x = .allowed ↔ established check_724d51797d69_15 x :=
  basis_iff check_724d51797d69_15 x
example : tests check_724d51797d69_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第二十七条（节选）　职工可以向企业工会或者区域、行业工会提出区域性、行业性工资集体协商建议。
主体许可行为
-/
def check_724d51797d69_27 : Rule := ⟨.may, none, some "职工", "向企业工会或者区域、行业工会提出区域性、行业性工资集体协商建议"⟩
theorem rule_724d51797d69_27 (x : Request) :
    basis check_724d51797d69_27 x = .allowed ↔ established check_724d51797d69_27 x :=
  basis_iff check_724d51797d69_27 x
example : tests check_724d51797d69_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第三十七条（节选）　逾期不改正的，可以向同级人力资源和社会保障主管部门提出劳动法律监督建议书；
条件许可行为
-/
def check_724d51797d69_37 : Rule := ⟨.may, some "逾期不改正的", none, "向同级人力资源和社会保障主管部门提出劳动法律监督建议书"⟩
theorem rule_724d51797d69_37 (x : Request) :
    basis check_724d51797d69_37 x = .allowed ↔ established check_724d51797d69_37 x :=
  basis_iff check_724d51797d69_37 x
example : tests check_724d51797d69_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161f3ff361f1ab2
原文节选
第三十九条（节选）　对仲裁裁决不服的，可以依法提起诉讼。
条件许可行为
-/
def check_724d51797d69_39 : Rule := ⟨.may, some "对仲裁裁决不服的", none, "依法提起诉讼"⟩
theorem rule_724d51797d69_39 (x : Request) :
    basis check_724d51797d69_39 x = .allowed ↔ established check_724d51797d69_39 x :=
  basis_iff check_724d51797d69_39 x
example : tests check_724d51797d69_39 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcde082a82d4b
原文节选
第八十一条（节选）　业主对业主委员会、物业服务企业的答复、解释不满意的，可以向市和区（县、市）物业主管部门以及所在地的镇（乡）人民政府、街道办事处申请调查处理。
条件许可行为
-/
def check_b4d71d310d83_81 : Rule := ⟨.may, some "业主对业主委员会、物业服务企业的答复、解释不满意的", none, "向市和区（县、市）物业主管部门以及所在地的镇（乡）人民政府、街道办事处申请调查处理"⟩
theorem rule_b4d71d310d83_81 (x : Request) :
    basis check_b4d71d310d83_81 x = .allowed ↔ established check_b4d71d310d83_81 x :=
  basis_iff check_b4d71d310d83_81 x
example : tests check_b4d71d310d83_81 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017aae224b6e7d76
原文节选
第二十一条（节选）　单位和个人利用自有场地配置体育设施并向公众开放的，所在地的区县（市）人民政府可以给予适当补贴。
条件许可行为
-/
def check_9278970dc434_21 : Rule := ⟨.may, some "单位和个人利用自有场地配置体育设施并向公众开放的", some "所在地的区县（市）人民政府", "给予适当补贴"⟩
theorem rule_9278970dc434_21 (x : Request) :
    basis check_9278970dc434_21 x = .allowed ↔ established check_9278970dc434_21 x :=
  basis_iff check_9278970dc434_21 x
example : tests check_9278970dc434_21 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第二十六条（节选）　公民、法人和其他组织可以依法设立为社会公众提供阅读推广、阅读志愿服务的各类阅读服务组织。
主体许可行为
-/
def check_5d7c07634606_26 : Rule := ⟨.may, none, some "公民、法人和其他组织", "依法设立为社会公众提供阅读推广、阅读志愿服务的各类阅读服务组织"⟩
theorem rule_5d7c07634606_26 (x : Request) :
    basis check_5d7c07634606_26 x = .allowed ↔ established check_5d7c07634606_26 x :=
  basis_iff check_5d7c07634606_26 x
example : tests check_5d7c07634606_26 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709a6b7fea2a18
原文节选
第三十一条（节选）　市和区县（市）人民政府可以依法发起设立公益性全民阅读基金。
主体许可行为
-/
def check_5d7c07634606_31 : Rule := ⟨.may, none, some "市和区县（市）人民政府", "依法发起设立公益性全民阅读基金"⟩
theorem rule_5d7c07634606_31 (x : Request) :
    basis check_5d7c07634606_31 x = .allowed ↔ established check_5d7c07634606_31 x :=
  basis_iff check_5d7c07634606_31 x
example : tests check_5d7c07634606_31 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第三十一条（节选）　主任会议认为市人民政府、市人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_ff1c158752a9_31 : Rule := ⟨.may, some "主任会议认为市人民政府、市人民代表大会各专门委员会提出的地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_ff1c158752a9_31 (x : Request) :
    basis check_ff1c158752a9_31 x = .allowed ↔ established check_ff1c158752a9_31 x :=
  basis_iff check_ff1c158752a9_31 x
example : tests check_ff1c158752a9_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第四十九条（节选）　市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案前，可以将该地方性法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见。
条件许可行为
-/
def check_ff1c158752a9_49 : Rule := ⟨.may, some "市人民代表大会及其常务委员会在拟举行会议审议表决地方性法规草案前", none, "将该地方性法规草案修改稿报送省人民代表大会常务委员会法制工作委员会征求意见"⟩
theorem rule_ff1c158752a9_49 (x : Request) :
    basis check_ff1c158752a9_49 x = .allowed ↔ established check_ff1c158752a9_49 x :=
  basis_iff check_ff1c158752a9_49 x
example : tests check_ff1c158752a9_49 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ab51d6da5
原文节选
第五十七条（节选）　市人民代表大会有关的专门委员会、常务委员会工作机构可以自行开展或者委托有关专家、教学科研单位和社会组织对现行地方性法规或者地方性法规中有关规定进行立法后评估。
主体许可行为
-/
def check_ff1c158752a9_57 : Rule := ⟨.may, none, some "市人民代表大会有关的专门委员会、常务委员会工作机构", "自行开展或者委托有关专家、教学科研单位和社会组织对现行地方性法规或者地方性法规中有关规定进行立法后评估"⟩
theorem rule_ff1c158752a9_57 (x : Request) :
    basis check_ff1c158752a9_57 x = .allowed ↔ established check_ff1c158752a9_57 x :=
  basis_iff check_ff1c158752a9_57 x
example : tests check_ff1c158752a9_57 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市医疗纠纷预防与处置条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdaa8350086e
原文节选
第三十七条（节选）　医疗纠纷发生后，当事人可以向发生地县级卫生健康主管部门提出医疗纠纷行政调解申请。
条件许可行为
-/
def check_50d1ce11ad48_37 : Rule := ⟨.may, some "医疗纠纷发生后", some "当事人", "向发生地县级卫生健康主管部门提出医疗纠纷行政调解申请"⟩
theorem rule_50d1ce11ad48_37 (x : Request) :
    basis check_50d1ce11ad48_37 x = .allowed ↔ established check_50d1ce11ad48_37 x :=
  basis_iff check_50d1ce11ad48_37 x
example : tests check_50d1ce11ad48_37 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
原文节选
第五条（节选）　历史文化街区、名镇、名村所在地的区（县、市）人民政府可以依法成立保护委员会。
主体许可行为
-/
def check_584f3ba643b1_5 : Rule := ⟨.may, none, some "历史文化街区、名镇、名村所在地的区（县、市）人民政府", "依法成立保护委员会"⟩
theorem rule_584f3ba643b1_5 (x : Request) :
    basis check_584f3ba643b1_5 x = .allowed ↔ established check_584f3ba643b1_5 x :=
  basis_iff check_584f3ba643b1_5 x
example : tests check_584f3ba643b1_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市台湾同胞投资保障条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173137d4e792ae4
原文节选
第十三条（节选）　台湾同胞投资企业可以在境内外聘用经营管理人员和招收员工。
主体许可行为
-/
def check_3009c9eba3c9_13 : Rule := ⟨.may, none, some "台湾同胞投资企业", "在境内外聘用经营管理人员和招收员工"⟩
theorem rule_3009c9eba3c9_13 (x : Request) :
    basis check_3009c9eba3c9_13 x = .allowed ↔ established check_3009c9eba3c9_13 x :=
  basis_iff check_3009c9eba3c9_13 x
example : tests check_3009c9eba3c9_13 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第三条（节选）　市、县（市）人民政府可以根据国土空间规划工作需要设立国土空间规划委员会。
主体许可行为
-/
def check_b3a1bd18e58b_3 : Rule := ⟨.may, none, some "市、县（市）人民政府", "根据国土空间规划工作需要设立国土空间规划委员会"⟩
theorem rule_b3a1bd18e58b_3 (x : Request) :
    basis check_b3a1bd18e58b_3 x = .allowed ↔ established check_b3a1bd18e58b_3 x :=
  basis_iff check_b3a1bd18e58b_3 x
example : tests check_b3a1bd18e58b_3 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第七条（节选）　任何组织或者个人有权对国土空间规划制定、修改、实施和监督检查等工作提出意见和建议。
主体权利行使
-/
def check_b3a1bd18e58b_7 : Rule := ⟨.right, none, some "任何组织或者个人", "对国土空间规划制定、修改、实施和监督检查等工作提出意见和建议"⟩
theorem rule_b3a1bd18e58b_7 (x : Request) :
    basis check_b3a1bd18e58b_7 x = .entitled ↔ established check_b3a1bd18e58b_7 x :=
  basis_iff check_b3a1bd18e58b_7 x
example : tests check_b3a1bd18e58b_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第八条（节选）　任何组织或者个人有权向自然资源和规划等有关主管部门或者政务服务平台投诉、举报违反国土空间规划的行为。
主体权利行使
-/
def check_b3a1bd18e58b_8 : Rule := ⟨.right, none, some "任何组织或者个人", "向自然资源和规划等有关主管部门或者政务服务平台投诉、举报违反国土空间规划的行为"⟩
theorem rule_b3a1bd18e58b_8 (x : Request) :
    basis check_b3a1bd18e58b_8 x = .entitled ↔ established check_b3a1bd18e58b_8 x :=
  basis_iff check_b3a1bd18e58b_8 x
example : tests check_b3a1bd18e58b_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6005e8b42697
原文节选
第六十七条（节选）　逾期不拆除的，市和区县（市）人民政府可以责成有关部门采取查封施工现场、强制拆除等措施。
条件许可行为
-/
def check_b3a1bd18e58b_67 : Rule := ⟨.may, some "逾期不拆除的", some "市和区县（市）人民政府", "责成有关部门采取查封施工现场、强制拆除等措施"⟩
theorem rule_b3a1bd18e58b_67 (x : Request) :
    basis check_b3a1bd18e58b_67 x = .allowed ↔ established check_b3a1bd18e58b_67 x :=
  basis_iff check_b3a1bd18e58b_67 x
example : tests check_b3a1bd18e58b_67 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市地名管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e0439b772792
原文节选
第十二条（节选）　市人民政府可以根据需要委托区人民政府批准。
主体许可行为
-/
def check_f0863ea7d5ca_12 : Rule := ⟨.may, none, some "市人民政府", "根据需要委托区人民政府批准"⟩
theorem rule_f0863ea7d5ca_12 (x : Request) :
    basis check_f0863ea7d5ca_12 x = .allowed ↔ established check_f0863ea7d5ca_12 x :=
  basis_iff check_f0863ea7d5ca_12 x
example : tests check_f0863ea7d5ca_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96165a7f1016168a2d21e0040
原文节选
第五条（节选）　捐资、认建、认养、认管单位或者个人可以享有城市绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_ff74d3ef57ae_5 : Rule := ⟨.may, none, some "捐资、认建、认养、认管单位或者个人", "享有城市绿地、树木一定期限的冠名权"⟩
theorem rule_ff74d3ef57ae_5 (x : Request) :
    basis check_ff74d3ef57ae_5 x = .allowed ↔ established check_ff74d3ef57ae_5 x :=
  basis_iff check_ff74d3ef57ae_5 x
example : tests check_ff74d3ef57ae_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市基层公共卫生服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f2cb95d233f37
原文节选
第十一条（节选）　行政村常住人口一千人以下或者距离乡镇卫生院服务半径一公里内的，可以根据需要统筹设置村卫生室；
条件许可行为
-/
def check_13ec7d6d111d_11 : Rule := ⟨.may, some "行政村常住人口一千人以下或者距离乡镇卫生院服务半径一公里内的", none, "根据需要统筹设置村卫生室"⟩
theorem rule_13ec7d6d111d_11 (x : Request) :
    basis check_13ec7d6d111d_11 x = .allowed ↔ established check_13ec7d6d111d_11 x :=
  basis_iff check_13ec7d6d111d_11 x
example : tests check_13ec7d6d111d_11 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市学前教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612808ba004ab5
原文节选
第四十一条（节选）　学前教育机构为在园儿童提供伙食的，可以收取伙食费。
条件许可行为
-/
def check_7fec29b3729d_41 : Rule := ⟨.may, some "学前教育机构为在园儿童提供伙食的", none, "收取伙食费"⟩
theorem rule_7fec29b3729d_41 (x : Request) :
    basis check_7fec29b3729d_41 x = .allowed ↔ established check_7fec29b3729d_41 x :=
  basis_iff check_7fec29b3729d_41 x
example : tests check_7fec29b3729d_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0173138b16df2b43
原文节选
第四十一条（节选）　市和区县（市）教育行政部门、学校举办者有条件的，可以设立学校安全事故赔偿准备金。
条件许可行为
-/
def check_d0bbd11e06a9_41 : Rule := ⟨.may, some "市和区县（市）教育行政部门、学校举办者有条件的", none, "设立学校安全事故赔偿准备金"⟩
theorem rule_d0bbd11e06a9_41 (x : Request) :
    basis check_d0bbd11e06a9_41 x = .allowed ↔ established check_d0bbd11e06a9_41 x :=
  basis_iff check_d0bbd11e06a9_41 x
example : tests check_d0bbd11e06a9_41 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第四十九条（节选）　责任人可以委托市容环境卫生专业服务单位组织清运、疏通。
主体许可行为
-/
def check_df9634484fae_49 : Rule := ⟨.may, none, some "责任人", "委托市容环境卫生专业服务单位组织清运、疏通"⟩
theorem rule_df9634484fae_49 (x : Request) :
    basis check_df9634484fae_49 x = .allowed ↔ established check_df9634484fae_49 x :=
  basis_iff check_df9634484fae_49 x
example : tests check_df9634484fae_49 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804adfea7a3fdd
原文节选
第四十条（节选）　任何单位和个人有权对违反建筑垃圾管理规定的行为进行投诉、举报。
主体权利行使
-/
def check_4308aac2db1e_40 : Rule := ⟨.right, none, some "任何单位和个人", "对违反建筑垃圾管理规定的行为进行投诉、举报"⟩
theorem rule_4308aac2db1e_40 (x : Request) :
    basis check_4308aac2db1e_40 x = .entitled ↔ established check_4308aac2db1e_40 x :=
  basis_iff check_4308aac2db1e_40 x
example : tests check_4308aac2db1e_40 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第十八条（节选）　被补偿人对征地补偿安置决定、要求履行协议书面决定不服的，可以依法申请行政复议或者提起行政诉讼。
条件许可行为
-/
def check_1c9aab94460e_18 : Rule := ⟨.may, some "被补偿人对征地补偿安置决定、要求履行协议书面决定不服的", none, "依法申请行政复议或者提起行政诉讼"⟩
theorem rule_1c9aab94460e_18 (x : Request) :
    basis check_1c9aab94460e_18 x = .allowed ↔ established check_1c9aab94460e_18 x :=
  basis_iff check_1c9aab94460e_18 x
example : tests check_1c9aab94460e_18 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市征收集体所有土地房屋补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9216b9d34d0d
原文节选
第四十四条（节选）　对被补偿人选择货币补偿方式的，可以按照货币补偿资金的一定比例给予奖励和购房补助。
条件许可行为
-/
def check_1c9aab94460e_44 : Rule := ⟨.may, some "对被补偿人选择货币补偿方式的", none, "按照货币补偿资金的一定比例给予奖励和购房补助"⟩
theorem rule_1c9aab94460e_44 (x : Request) :
    basis check_1c9aab94460e_44 x = .allowed ↔ established check_1c9aab94460e_44 x :=
  basis_iff check_1c9aab94460e_44 x
example : tests check_1c9aab94460e_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017de165e9b10eca
原文节选
第二十四条（节选）　在应对重大自然灾害、事故灾难和公共卫生事件等突发事件时，各级人民政府以及有关部门可以招募志愿者开展相关志愿服务活动。
条件许可行为
-/
def check_47fe2886eb36_24 : Rule := ⟨.may, some "在应对重大自然灾害、事故灾难和公共卫生事件等突发事件时", some "各级人民政府以及有关部门", "招募志愿者开展相关志愿服务活动"⟩
theorem rule_47fe2886eb36_24 (x : Request) :
    basis check_47fe2886eb36_24 x = .allowed ↔ established check_47fe2886eb36_24 x :=
  basis_iff check_47fe2886eb36_24 x
example : tests check_47fe2886eb36_24 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第七条（节选）　慈善组织可以采取基金会、社会团体、社会服务机构等组织形式。
主体许可行为
-/
def check_f432637d663b_7 : Rule := ⟨.may, none, some "慈善组织", "采取基金会、社会团体、社会服务机构等组织形式"⟩
theorem rule_f432637d663b_7 (x : Request) :
    basis check_f432637d663b_7 x = .allowed ↔ established check_f432637d663b_7 x :=
  basis_iff check_f432637d663b_7 x
example : tests check_f432637d663b_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944f4b76ec2bff
原文节选
第十六条（节选）　捐赠财产的价值需要确认的，可以根据捐赠财产的合法有效票据、市场公允价格、折旧等因素综合确认；
条件许可行为
-/
def check_f432637d663b_16 : Rule := ⟨.may, some "捐赠财产的价值需要确认的", none, "根据捐赠财产的合法有效票据、市场公允价格、折旧等因素综合确认"⟩
theorem rule_f432637d663b_16 (x : Request) :
    basis check_f432637d663b_16 x = .allowed ↔ established check_f432637d663b_16 x :=
  basis_iff check_f432637d663b_16 x
example : tests check_f432637d663b_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第七条（节选）　任何单位和个人有权对损害慈城古县城的行为进行劝阻、制止和举报。
主体权利行使
-/
def check_8d7238f19493_7 : Rule := ⟨.right, none, some "任何单位和个人", "对损害慈城古县城的行为进行劝阻、制止和举报"⟩
theorem rule_8d7238f19493_7 (x : Request) :
    basis check_8d7238f19493_7 x = .entitled ↔ established check_8d7238f19493_7 x :=
  basis_iff check_8d7238f19493_7 x
example : tests check_8d7238f19493_7 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市慈城古县城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128080cfe49f8
原文节选
第十四条（节选）　单位和个人自筹资金维护和修缮历史建筑和传统建筑的,江北区人民政府可以根据其维护和修缮的面积和程度给予补助。
主体许可行为
-/
def check_8d7238f19493_14 : Rule := ⟨.may, none, some "单位和个人自筹资金维护和修缮历史建筑和传统建筑的,江北区人民政府", "根据其维护和修缮的面积和程度给予补助"⟩
theorem rule_8d7238f19493_14 (x : Request) :
    basis check_8d7238f19493_14 x = .allowed ↔ established check_8d7238f19493_14 x :=
  basis_iff check_8d7238f19493_14 x
example : tests check_8d7238f19493_14 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市数据应用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdcafb132b95
原文节选
第十四条（节选）　自然人、法人和非法人组织按照约定授权他人采集由其促成产生数据的，可以依法获取或者复制转移相关数据。
条件许可行为
-/
def check_17a0f069791d_14 : Rule := ⟨.may, some "自然人、法人和非法人组织按照约定授权他人采集由其促成产生数据的", none, "依法获取或者复制转移相关数据"⟩
theorem rule_17a0f069791d_14 (x : Request) :
    basis check_17a0f069791d_14 x = .allowed ↔ established check_17a0f069791d_14 x :=
  basis_iff check_17a0f069791d_14 x
example : tests check_17a0f069791d_14 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市施工噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13e1f7f63999
原文节选
第五条（节选）　村（居）民委员会、物业服务人可以利用电子信息技术协助告知。
主体许可行为
-/
def check_ded307e0fa1f_5 : Rule := ⟨.may, none, some "村（居）民委员会、物业服务人", "利用电子信息技术协助告知"⟩
theorem rule_ded307e0fa1f_5 (x : Request) :
    basis check_ded307e0fa1f_5 x = .allowed ↔ established check_ded307e0fa1f_5 x :=
  basis_iff check_ded307e0fa1f_5 x
example : tests check_ded307e0fa1f_5 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市施工噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13e1f7f63999
原文节选
第八条（节选）　劝阻、调解无效的，可以向公安机关报告或者投诉。
条件许可行为
-/
def check_ded307e0fa1f_8 : Rule := ⟨.may, some "劝阻、调解无效的", none, "向公安机关报告或者投诉"⟩
theorem rule_ded307e0fa1f_8 (x : Request) :
    basis check_ded307e0fa1f_8 x = .allowed ↔ established check_ded307e0fa1f_8 x :=
  basis_iff check_ded307e0fa1f_8 x
example : tests check_ded307e0fa1f_8 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市施工噪声污染防治规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13e1f7f63999
原文节选
第十二条（节选）　任何单位和个人有权对造成施工噪声污染的行为进行投诉、举报。
主体权利行使
-/
def check_ded307e0fa1f_12 : Rule := ⟨.right, none, some "任何单位和个人", "对造成施工噪声污染的行为进行投诉、举报"⟩
theorem rule_ded307e0fa1f_12 (x : Request) :
    basis check_ded307e0fa1f_12 x = .entitled ↔ established check_ded307e0fa1f_12 x :=
  basis_iff check_ded307e0fa1f_12 x
example : tests check_ded307e0fa1f_12 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280806ec49f0
原文节选
第二十五条（节选）　单位和个人可以向市或县（市）、区民政、海洋行政主管部门提出无居民海岛命名、更名的建议。
主体许可行为
-/
def check_f9bcf2b6665a_25 : Rule := ⟨.may, none, some "单位和个人", "向市或县（市）、区民政、海洋行政主管部门提出无居民海岛命名、更名的建议"⟩
theorem rule_f9bcf2b6665a_25 (x : Request) :
    basis check_f9bcf2b6665a_25 x = .allowed ↔ established check_f9bcf2b6665a_25 x :=
  basis_iff check_f9bcf2b6665a_25 x
example : tests check_f9bcf2b6665a_25 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第二十七条（节选）　市和县（市）、区人民政府可以依法将公办学校闲置的教育教学设施等国有资产优先出租或转让给民办学校用于办学。
主体许可行为
-/
def check_3ee3c60b51c1_27 : Rule := ⟨.may, none, some "市和县（市）、区人民政府", "依法将公办学校闲置的教育教学设施等国有资产优先出租或转让给民办学校用于办学"⟩
theorem rule_3ee3c60b51c1_27 (x : Request) :
    basis check_3ee3c60b51c1_27 x = .allowed ↔ established check_3ee3c60b51c1_27 x :=
  basis_iff check_3ee3c60b51c1_27 x
example : tests check_3ee3c60b51c1_27 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280aa8334be5
原文节选
第三十二条（节选）　民办学校为了自身发展需要申请贷款的，可以用教育设施以外的财产设定抵押。
条件许可行为
-/
def check_3ee3c60b51c1_32 : Rule := ⟨.may, some "民办学校为了自身发展需要申请贷款的", none, "用教育设施以外的财产设定抵押"⟩
theorem rule_3ee3c60b51c1_32 (x : Request) :
    basis check_3ee3c60b51c1_32 x = .allowed ↔ established check_3ee3c60b51c1_32 x :=
  basis_iff check_3ee3c60b51c1_32 x
example : tests check_3ee3c60b51c1_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市河道管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1e327f3224fe
原文节选
第三十四条（节选）　任何单位和个人有权对违反河道管理法律、法规的行为进行投诉、举报。
主体权利行使
-/
def check_4b613b7f200e_34 : Rule := ⟨.right, none, some "任何单位和个人", "对违反河道管理法律、法规的行为进行投诉、举报"⟩
theorem rule_4b613b7f200e_34 (x : Request) :
    basis check_4b613b7f200e_34 x = .entitled ↔ established check_4b613b7f200e_34 x :=
  basis_iff check_4b613b7f200e_34 x
example : tests check_4b613b7f200e_34 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdafa25e0895
原文节选
第四十四条（节选）　燃气用户和燃气经营者对燃气计量表和加气机的准确度有异议的，可以按照国家规定向计量主管部门申请仲裁检定或者计量调解。
条件许可行为
-/
def check_96e9ff15fea7_44 : Rule := ⟨.may, some "燃气用户和燃气经营者对燃气计量表和加气机的准确度有异议的", none, "按照国家规定向计量主管部门申请仲裁检定或者计量调解"⟩
theorem rule_96e9ff15fea7_44 (x : Request) :
    basis check_96e9ff15fea7_44 x = .allowed ↔ established check_96e9ff15fea7_44 x :=
  basis_iff check_96e9ff15fea7_44 x
example : tests check_96e9ff15fea7_44 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市环境污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9abcd89409e2
原文节选
第十五条（节选）　企业事业单位和其他生产经营者可以委托具有相应能力的第三方机构维护和运营其污染物处理设施或者处理其污染物。
主体许可行为
-/
def check_2acdb610d04e_15 : Rule := ⟨.may, none, some "企业事业单位和其他生产经营者", "委托具有相应能力的第三方机构维护和运营其污染物处理设施或者处理其污染物"⟩
theorem rule_2acdb610d04e_15 (x : Request) :
    basis check_2acdb610d04e_15 x = .allowed ↔ established check_2acdb610d04e_15 x :=
  basis_iff check_2acdb610d04e_15 x
example : tests check_2acdb610d04e_15 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
原文节选
第四十八条（节选）　任何单位和个人有权对违反生活垃圾分类管理规定的行为进行投诉、举报。
主体权利行使
-/
def check_1532cc55f251_48 : Rule := ⟨.right, none, some "任何单位和个人", "对违反生活垃圾分类管理规定的行为进行投诉、举报"⟩
theorem rule_1532cc55f251_48 (x : Request) :
    basis check_1532cc55f251_48 x = .entitled ↔ established check_1532cc55f251_48 x :=
  basis_iff check_1532cc55f251_48 x
example : tests check_1532cc55f251_48 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e0264032f3
原文节选
第八条（节选）　任何单位和个人有权对电动自行车违法充电行为予以劝阻、举报。
主体权利行使
-/
def check_4f342117b5fa_8 : Rule := ⟨.right, none, some "任何单位和个人", "对电动自行车违法充电行为予以劝阻、举报"⟩
theorem rule_4f342117b5fa_8 (x : Request) :
    basis check_4f342117b5fa_8 x = .entitled ↔ established check_4f342117b5fa_8 x :=
  basis_iff check_4f342117b5fa_8 x
example : tests check_4f342117b5fa_8 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01964828f46c199c
原文节选
第十六条（节选）　协议具有给付内容、债权债务关系明确并载明债务人愿意接受强制执行承诺的，可以依法向公证机构申请办理具有强制执行效力的债权文书公证；
条件许可行为
-/
def check_0e4e72e7324c_16 : Rule := ⟨.may, some "协议具有给付内容、债权债务关系明确并载明债务人愿意接受强制执行承诺的", none, "依法向公证机构申请办理具有强制执行效力的债权文书公证"⟩
theorem rule_0e4e72e7324c_16 (x : Request) :
    basis check_0e4e72e7324c_16 x = .allowed ↔ established check_0e4e72e7324c_16 x :=
  basis_iff check_0e4e72e7324c_16 x
example : tests check_0e4e72e7324c_16 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第三十二条（节选）　信用主体认为信用信息存在错误、遗漏或者已经超过法律、法规规定的保存期限以及不符合失信条件而被记入信用档案的，可以向市信用工作机构、信用信息提供单位提出异议申请。
条件许可行为
-/
def check_ad1ef6f1b9bd_32 : Rule := ⟨.may, some "信用主体认为信用信息存在错误、遗漏或者已经超过法律、法规规定的保存期限以及不符合失信条件而被记入信用档案的", none, "向市信用工作机构、信用信息提供单位提出异议申请"⟩
theorem rule_ad1ef6f1b9bd_32 (x : Request) :
    basis check_ad1ef6f1b9bd_32 x = .allowed ↔ established check_ad1ef6f1b9bd_32 x :=
  basis_iff check_ad1ef6f1b9bd_32 x
example : tests check_ad1ef6f1b9bd_32 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市科技创新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601964821c133240c
原文节选
第十八条（节选）　市和区（县、市）人民政府可以采取研发后补助等方式予以支持。
主体许可行为
-/
def check_934c12544aa9_18 : Rule := ⟨.may, none, some "市和区（县、市）人民政府", "采取研发后补助等方式予以支持"⟩
theorem rule_934c12544aa9_18 (x : Request) :
    basis check_934c12544aa9_18 x = .allowed ↔ established check_934c12544aa9_18 x :=
  basis_iff check_934c12544aa9_18 x
example : tests check_934c12544aa9_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第二十九条（节选）　精神障碍者或者其监护人有权了解病情、诊断结论、治疗方案及其可能产生的后果；
主体权利行使
-/
def check_37398e1d1bef_29 : Rule := ⟨.right, none, some "精神障碍者或者其监护人", "了解病情、诊断结论、治疗方案及其可能产生的后果"⟩
theorem rule_37398e1d1bef_29 (x : Request) :
    basis check_37398e1d1bef_29 x = .entitled ↔ established check_37398e1d1bef_29 x :=
  basis_iff check_37398e1d1bef_29 x
example : tests check_37398e1d1bef_29 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285fff421f25
原文节选
第三十八条（节选）　精神障碍者的监护人在履行看护职责时，可以请求具备监护资格的近亲属给予协助。
条件许可行为
-/
def check_37398e1d1bef_38 : Rule := ⟨.may, some "精神障碍者的监护人在履行看护职责时", none, "请求具备监护资格的近亲属给予协助"⟩
theorem rule_37398e1d1bef_38 (x : Request) :
    basis check_37398e1d1bef_38 x = .allowed ↔ established check_37398e1d1bef_38 x :=
  basis_iff check_37398e1d1bef_38 x
example : tests check_37398e1d1bef_38 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文节选
第十二条（节选）　企业可以依照《中华人民共和国劳动合同法》的有关规定与接受专业技术培训的职工约定服务期。
主体许可行为
-/
def check_e16403980e23_12 : Rule := ⟨.may, none, some "企业", "依照《中华人民共和国劳动合同法》的有关规定与接受专业技术培训的职工约定服务期"⟩
theorem rule_e16403980e23_12 (x : Request) :
    basis check_e16403980e23_12 x = .allowed ↔ established check_e16403980e23_12 x :=
  basis_iff check_e16403980e23_12 x
example : tests check_e16403980e23_12 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市遗体捐献条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174cdb722df08d5
原文节选
第十九条（节选）　情节严重的，可以终止委托、责令其停止使用红十字标志。
条件许可行为
-/
def check_9b3b24247644_19 : Rule := ⟨.may, some "情节严重的", none, "终止委托、责令其停止使用红十字标志"⟩
theorem rule_9b3b24247644_19 (x : Request) :
    basis check_9b3b24247644_19 x = .allowed ↔ established check_9b3b24247644_19 x :=
  basis_iff check_9b3b24247644_19 x
example : tests check_9b3b24247644_19 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市防洪条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d1f42cb482527
原文节选
第二十二条（节选）　市和区县（市）人民政府可以根据需要设立城区防汛办事机构。
主体许可行为
-/
def check_80df588a594a_22 : Rule := ⟨.may, none, some "市和区县（市）人民政府", "根据需要设立城区防汛办事机构"⟩
theorem rule_80df588a594a_22 (x : Request) :
    basis check_80df588a594a_22 x = .allowed ↔ established check_80df588a594a_22 x :=
  basis_iff check_80df588a594a_22 x
example : tests check_80df588a594a_22 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第二十条（节选）　相关企业行业主管部门可以对企业负责人实行约谈。
主体许可行为
-/
def check_019cb12078a6_20 : Rule := ⟨.may, none, some "相关企业行业主管部门", "对企业负责人实行约谈"⟩
theorem rule_019cb12078a6_20 (x : Request) :
    basis check_019cb12078a6_20 x = .allowed ↔ established check_019cb12078a6_20 x :=
  basis_iff check_019cb12078a6_20 x
example : tests check_019cb12078a6_20 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c23883ae63515
原文节选
第二十七条（节选）　任何单位和个人有权对非机动车违法行为进行投诉、举报。
主体权利行使
-/
def check_019cb12078a6_27 : Rule := ⟨.right, none, some "任何单位和个人", "对非机动车违法行为进行投诉、举报"⟩
theorem rule_019cb12078a6_27 (x : Request) :
    basis check_019cb12078a6_27 x = .entitled ↔ established check_019cb12078a6_27 x :=
  basis_iff check_019cb12078a6_27 x
example : tests check_019cb12078a6_27 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《宁波市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804ae93097625b
原文节选
第九条（节选）　公民、法人或者其他组织可以向所在地文化主管部门申报代表性项目、项目保护单位和代表性传承人。
主体许可行为
-/
def check_518174251823_9 : Rule := ⟨.may, none, some "公民、法人或者其他组织", "向所在地文化主管部门申报代表性项目、项目保护单位和代表性传承人"⟩
theorem rule_518174251823_9 (x : Request) :
    basis check_518174251823_9 x = .allowed ↔ established check_518174251823_9 x :=
  basis_iff check_518174251823_9 x
example : tests check_518174251823_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
