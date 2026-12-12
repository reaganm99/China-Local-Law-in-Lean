import LocalLaw.Permissions

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《常州市三星村遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c94051003360f
原文节选
第二十三条（节选）　朱林镇人民政府可以根据需要组织志愿者、村民协助开展三星村遗址巡查保护工作。
主体许可行为
-/
def check_2b711e4313dd_23 : Rule := ⟨.may, none, some "朱林镇人民政府", "根据需要组织志愿者、村民协助开展三星村遗址巡查保护工作"⟩
theorem rule_2b711e4313dd_23 (x : Request) :
    basis check_2b711e4313dd_23 x = .allowed ↔ established check_2b711e4313dd_23 x :=
  basis_iff check_2b711e4313dd_23 x
example : tests check_2b711e4313dd_23 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第四十条（节选）　主任会议认为第三十六条、第三十七条提出的地方性法规案有重大问题需要进一步研究的，可以建议提案人修改完善后再向常务委员会提出。
条件许可行为
-/
def check_35f278c2ae71_40 : Rule := ⟨.may, some "主任会议认为第三十六条、第三十七条提出的地方性法规案有重大问题需要进一步研究的", none, "建议提案人修改完善后再向常务委员会提出"⟩
theorem rule_35f278c2ae71_40 (x : Request) :
    basis check_35f278c2ae71_40 x = .allowed ↔ established check_35f278c2ae71_40 x :=
  basis_iff check_35f278c2ae71_40 x
example : tests check_35f278c2ae71_40 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《常州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f61b6f6435d08
原文节选
第七十三条（节选）　有关专门委员会、常务委员会工作机构可以组织对有关地方性法规及其有关规定进行立法后评估。
主体许可行为
-/
def check_35f278c2ae71_73 : Rule := ⟨.may, none, some "有关专门委员会、常务委员会工作机构", "组织对有关地方性法规及其有关规定进行立法后评估"⟩
theorem rule_35f278c2ae71_73 (x : Request) :
    basis check_35f278c2ae71_73 x = .allowed ↔ established check_35f278c2ae71_73 x :=
  basis_iff check_35f278c2ae71_73 x
example : tests check_35f278c2ae71_73 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《常州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816034f56d0
原文节选
第十四条（节选）　任何单位和个人有权依法查询档案所记载的相关信息。
主体权利行使
-/
def check_b939f66f4944_14 : Rule := ⟨.right, none, some "任何单位和个人", "依法查询档案所记载的相关信息"⟩
theorem rule_b939f66f4944_14 (x : Request) :
    basis check_b939f66f4944_14 x = .entitled ↔ established check_b939f66f4944_14 x :=
  basis_iff check_b939f66f4944_14 x
example : tests check_b939f66f4944_14 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《常州市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d65af0fd010b
原文节选
第七条（节选）　投资、捐赠、认建、认养的单位和个人可以享有绿地、树木一定期限的冠名权。
主体许可行为
-/
def check_262b98132db9_7 : Rule := ⟨.may, none, some "投资、捐赠、认建、认养的单位和个人", "享有绿地、树木一定期限的冠名权"⟩
theorem rule_262b98132db9_7 (x : Request) :
    basis check_262b98132db9_7 x = .allowed ↔ established check_262b98132db9_7 x :=
  basis_iff check_262b98132db9_7 x
example : tests check_262b98132db9_7 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《常州市居民住宅区消防安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eee6abf4f5e41
原文节选
第十七条（节选）　消防设施保修期满后发生故障的，可以适用住宅专项维修资金应急维修程序按照规定开展应急维修。
条件许可行为
-/
def check_245a87d91a38_17 : Rule := ⟨.may, some "消防设施保修期满后发生故障的", none, "适用住宅专项维修资金应急维修程序按照规定开展应急维修"⟩
theorem rule_245a87d91a38_17 (x : Request) :
    basis check_245a87d91a38_17 x = .allowed ↔ established check_245a87d91a38_17 x :=
  basis_iff check_245a87d91a38_17 x
example : tests check_245a87d91a38_17 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《常州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d71c4f7327f
原文节选
第十九条（节选）　行政执法人员查处违法不文明行为时，有权要求行为人提供姓名、联系方式等基本信息。
条件权利行使
-/
def check_7972025b1b45_19 : Rule := ⟨.right, some "行政执法人员查处违法不文明行为时", none, "要求行为人提供姓名、联系方式等基本信息"⟩
theorem rule_7972025b1b45_19 (x : Request) :
    basis check_7972025b1b45_19 x = .entitled ↔ established check_7972025b1b45_19 x :=
  basis_iff check_7972025b1b45_19 x
example : tests check_7972025b1b45_19 =
    [.entitled, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《常州市水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a083f8a4d303b0
原文节选
第五十四条（节选）　市、县级市（区）人民政府可以聘请社会监督员对本级人民政府相关部门和下级人民政府履行水生态环境保护职责情况进行监督和评价。
主体许可行为
-/
def check_16696d088346_54 : Rule := ⟨.may, none, some "市、县级市（区）人民政府", "聘请社会监督员对本级人民政府相关部门和下级人民政府履行水生态环境保护职责情况进行监督和评价"⟩
theorem rule_16696d088346_54 (x : Request) :
    basis check_16696d088346_54 x = .allowed ↔ established check_16696d088346_54 x :=
  basis_iff check_16696d088346_54 x
example : tests check_16696d088346_54 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第十五条（节选）　确有必要的，可以依法利用居住区绿地设置。
条件许可行为
-/
def check_677d81819e91_15 : Rule := ⟨.may, some "确有必要的", none, "依法利用居住区绿地设置"⟩
theorem rule_677d81819e91_15 (x : Request) :
    basis check_677d81819e91_15 x = .allowed ↔ established check_677d81819e91_15 x :=
  basis_iff check_677d81819e91_15 x
example : tests check_677d81819e91_15 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《常州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a083f969171eef
原文节选
第二十二条（节选）　安排分类投放指导员的，可以采用奖补等方式予以引导。
条件许可行为
-/
def check_677d81819e91_22 : Rule := ⟨.may, some "安排分类投放指导员的", none, "采用奖补等方式予以引导"⟩
theorem rule_677d81819e91_22 (x : Request) :
    basis check_677d81819e91_22 x = .allowed ↔ established check_677d81819e91_22 x :=
  basis_iff check_677d81819e91_22 x
example : tests check_677d81819e91_22 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《常州市网络餐饮服务食品安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca41b98003b7a
原文节选
第九条（节选）　市食品安全监督管理部门可以将入网餐饮服务提供者实时公开食品加工制作现场的情况向社会公开。
主体许可行为
-/
def check_83b57a8ffa29_9 : Rule := ⟨.may, none, some "市食品安全监督管理部门", "将入网餐饮服务提供者实时公开食品加工制作现场的情况向社会公开"⟩
theorem rule_83b57a8ffa29_9 (x : Request) :
    basis check_83b57a8ffa29_9 x = .allowed ↔ established check_83b57a8ffa29_9 x :=
  basis_iff check_83b57a8ffa29_9 x
example : tests check_83b57a8ffa29_9 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

/- 《常州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc0e46aa705e4
原文节选
第五十一条（节选）　任何单位和个人有权投诉举报道路交通安全违法行为。
主体权利行使
-/
def check_924585373bff_51 : Rule := ⟨.right, none, some "任何单位和个人", "投诉举报道路交通安全违法行为"⟩
theorem rule_924585373bff_51 (x : Request) :
    basis check_924585373bff_51 x = .entitled ↔ established check_924585373bff_51 x :=
  basis_iff check_924585373bff_51 x
example : tests check_924585373bff_51 =
    [.entitled, .entitled, .entitled, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement
