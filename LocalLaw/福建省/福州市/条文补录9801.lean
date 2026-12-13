import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第十条（节选）　交市人民政府办理的代表建议、批评和意见，由市人民政府办公厅确定具体承办单位办理。
办理事项与权限核对
-/
def check_a35e949f4005_10 : Rule :=
  ⟨"交市人民政府办理的代表建议、批评和意见，", "市人民政府办公厅", none, "确定具体承办单位办理", false⟩
theorem rule_a35e949f4005_10 (e : Evidence) :
    review check_a35e949f4005_10 e = seen check_a35e949f4005_10 ↔
    e.scope check_a35e949f4005_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a35e949f4005_10.principal = .yes ∧ e.competent check_a35e949f4005_10.principal check_a35e949f4005_10.act = .yes ∧
    partnerStatus check_a35e949f4005_10 e = .yes ∧ e.recorded check_a35e949f4005_10.act = .yes :=
  seen_iff check_a35e949f4005_10 e
example : tests check_a35e949f4005_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福州市人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807e70949c9
原文节选
第二十六条（节选）　代表对承办单位办理结果不满意，要求约见承办单位领导或者承办人员的，由市人大常委会代表工作机构负责联系承办单位安排接谈。
办理事项与权限核对
-/
def check_a35e949f4005_26 : Rule :=
  ⟨"代表对承办单位办理结果不满意，要求约见承办单位领导或者承办人员的，", "市人大常委会代表工作机构", none, "负责联系承办单位安排接谈", false⟩
theorem rule_a35e949f4005_26 (e : Evidence) :
    review check_a35e949f4005_26 e = seen check_a35e949f4005_26 ↔
    e.scope check_a35e949f4005_26.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a35e949f4005_26.principal = .yes ∧ e.competent check_a35e949f4005_26.principal check_a35e949f4005_26.act = .yes ∧
    partnerStatus check_a35e949f4005_26 e = .yes ∧ e.recorded check_a35e949f4005_26.act = .yes :=
  seen_iff check_a35e949f4005_26 e
example : tests check_a35e949f4005_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666ba2eb74c11
原文节选
第十三条（节选）　有关专门委员会提出的法规草案，由有关专门委员会负责起草或者组织有关单位起草。
办理事项与权限核对
-/
def check_9a18f0e06cd7_13 : Rule :=
  ⟨"有关专门委员会提出的法规草案，", "有关专门委员会", none, "负责起草或者组织有关单位起草", false⟩
theorem rule_9a18f0e06cd7_13 (e : Evidence) :
    review check_9a18f0e06cd7_13 e = seen check_9a18f0e06cd7_13 ↔
    e.scope check_9a18f0e06cd7_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9a18f0e06cd7_13.principal = .yes ∧ e.competent check_9a18f0e06cd7_13.principal check_9a18f0e06cd7_13.act = .yes ∧
    partnerStatus check_9a18f0e06cd7_13 e = .yes ∧ e.recorded check_9a18f0e06cd7_13.act = .yes :=
  seen_iff check_9a18f0e06cd7_13 e
example : tests check_9a18f0e06cd7_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第三十四条（节选）　市人民代表大会每年举行会议时，常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出的工作报告，由各代表团进行审议。
办理事项与权限核对
-/
def check_89354d4785b3_34 : Rule :=
  ⟨"市人民代表大会每年举行会议时，常务委员会、市人民政府、市中级人民法院、市人民检察院向会议提出的工作报告，", "各代表团", none, "进行审议", false⟩
theorem rule_89354d4785b3_34 (e : Evidence) :
    review check_89354d4785b3_34 e = seen check_89354d4785b3_34 ↔
    e.scope check_89354d4785b3_34.context = .yes ∧ e.linked = .yes ∧
    e.actor check_89354d4785b3_34.principal = .yes ∧ e.competent check_89354d4785b3_34.principal check_89354d4785b3_34.act = .yes ∧
    partnerStatus check_89354d4785b3_34 e = .yes ∧ e.recorded check_89354d4785b3_34.act = .yes :=
  seen_iff check_89354d4785b3_34 e
example : tests check_89354d4785b3_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福州市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bca3d44752c4
原文节选
第四十条（节选）　工作报告、计划报告和预算报告未获市人民代表大会会议表决通过的，处理办法由主席团研究决定。
办理事项与权限核对
-/
def check_89354d4785b3_40 : Rule :=
  ⟨"工作报告、计划报告和预算报告未获市人民代表大会会议表决通过的，处理办法", "主席团", none, "研究决定", false⟩
theorem rule_89354d4785b3_40 (e : Evidence) :
    review check_89354d4785b3_40 e = seen check_89354d4785b3_40 ↔
    e.scope check_89354d4785b3_40.context = .yes ∧ e.linked = .yes ∧
    e.actor check_89354d4785b3_40.principal = .yes ∧ e.competent check_89354d4785b3_40.principal check_89354d4785b3_40.act = .yes ∧
    partnerStatus check_89354d4785b3_40 e = .yes ∧ e.recorded check_89354d4785b3_40.act = .yes :=
  seen_iff check_89354d4785b3_40 e
example : tests check_89354d4785b3_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福州市住宅专项维修资金管理办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198dfbd87141c7e
原文节选
第二十五条（节选）　业主住宅专项维修资金分户账账面余额不足以支付所分摊费用的，不足部分由该业主承担。
办理事项与权限核对
-/
def check_a7b399073dfb_25 : Rule :=
  ⟨"业主住宅专项维修资金分户账账面余额不足以支付所分摊费用的，不足部分", "该业主", none, "承担", false⟩
theorem rule_a7b399073dfb_25 (e : Evidence) :
    review check_a7b399073dfb_25 e = seen check_a7b399073dfb_25 ↔
    e.scope check_a7b399073dfb_25.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a7b399073dfb_25.principal = .yes ∧ e.competent check_a7b399073dfb_25.principal check_a7b399073dfb_25.act = .yes ∧
    partnerStatus check_a7b399073dfb_25 e = .yes ∧ e.recorded check_a7b399073dfb_25.act = .yes :=
  seen_iff check_a7b399073dfb_25 e
example : tests check_a7b399073dfb_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福州市地下热水(温泉)管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ecef872ca7
原文节选
第六条（节选）　在温泉勘查、保护、科学技术研究和节约使用等方面成绩显著的单位、个人，由福州市人民政府给予表彰和奖励。
办理事项与权限核对
-/
def check_dd06532b5e90_6 : Rule :=
  ⟨"在温泉勘查、保护、科学技术研究和节约使用等方面成绩显著的单位、个人，", "福州市人民政府", none, "给予表彰和奖励", false⟩
theorem rule_dd06532b5e90_6 (e : Evidence) :
    review check_dd06532b5e90_6 e = seen check_dd06532b5e90_6 ↔
    e.scope check_dd06532b5e90_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_dd06532b5e90_6.principal = .yes ∧ e.competent check_dd06532b5e90_6.principal check_dd06532b5e90_6.act = .yes ∧
    partnerStatus check_dd06532b5e90_6 e = .yes ∧ e.recorded check_dd06532b5e90_6.act = .yes :=
  seen_iff check_dd06532b5e90_6 e
example : tests check_dd06532b5e90_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福州市城市公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864a98b239a
原文节选
第十八条（节选）　公园内的古树名木、文物古迹和优秀近现代建筑物，由公园管理单位依照有关法律、法规严格保护。
办理事项与权限核对
-/
def check_db2744900f6b_18 : Rule :=
  ⟨"公园内的古树名木、文物古迹和优秀近现代建筑物，", "公园管理单位", none, "依照有关法律、法规严格保护", false⟩
theorem rule_db2744900f6b_18 (e : Evidence) :
    review check_db2744900f6b_18 e = seen check_db2744900f6b_18 ↔
    e.scope check_db2744900f6b_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_db2744900f6b_18.principal = .yes ∧ e.competent check_db2744900f6b_18.principal check_db2744900f6b_18.act = .yes ∧
    partnerStatus check_db2744900f6b_18 e = .yes ∧ e.recorded check_db2744900f6b_18.act = .yes :=
  seen_iff check_db2744900f6b_18 e
example : tests check_db2744900f6b_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福州市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17fffefbb0e24
原文节选
第二十六条（节选）　道路两侧和居民区的公共厕所由环境卫生管理部门负责修建、管理。
办理事项与权限核对
-/
def check_37220ab34002_26 : Rule :=
  ⟨"道路两侧和居民区的公共厕所", "环境卫生管理部门", none, "负责修建、管理", false⟩
theorem rule_37220ab34002_26 (e : Evidence) :
    review check_37220ab34002_26 e = seen check_37220ab34002_26 ↔
    e.scope check_37220ab34002_26.context = .yes ∧ e.linked = .yes ∧
    e.actor check_37220ab34002_26.principal = .yes ∧ e.competent check_37220ab34002_26.principal check_37220ab34002_26.act = .yes ∧
    partnerStatus check_37220ab34002_26 e = .yes ∧ e.recorded check_37220ab34002_26.act = .yes :=
  seen_iff check_37220ab34002_26 e
example : tests check_37220ab34002_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文节选
第十四条（节选）　居民住宅除四害由房屋使用人、所有人负责。
办理事项与权限核对
-/
def check_d4bce5fd1a53_14 : Rule :=
  ⟨"居民住宅除四害", "房屋使用人、所有人", none, "负责", false⟩
theorem rule_d4bce5fd1a53_14 (e : Evidence) :
    review check_d4bce5fd1a53_14 e = seen check_d4bce5fd1a53_14 ↔
    e.scope check_d4bce5fd1a53_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d4bce5fd1a53_14.principal = .yes ∧ e.competent check_d4bce5fd1a53_14.principal check_d4bce5fd1a53_14.act = .yes ∧
    partnerStatus check_d4bce5fd1a53_14 e = .yes ∧ e.recorded check_d4bce5fd1a53_14.act = .yes :=
  seen_iff check_d4bce5fd1a53_14 e
example : tests check_d4bce5fd1a53_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《福州市除四害条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9b7d03a77
原文节选
第十五条（节选）　城市公共道路、公共绿地、风景名胜区、公园、内河除四害责任由其管理单位负责。
办理事项与权限核对
-/
def check_d4bce5fd1a53_15 : Rule :=
  ⟨"城市公共道路、公共绿地、风景名胜区、公园、内河除四害责任", "其管理单位", none, "负责", false⟩
theorem rule_d4bce5fd1a53_15 (e : Evidence) :
    review check_d4bce5fd1a53_15 e = seen check_d4bce5fd1a53_15 ↔
    e.scope check_d4bce5fd1a53_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d4bce5fd1a53_15.principal = .yes ∧ e.competent check_d4bce5fd1a53_15.principal check_d4bce5fd1a53_15.act = .yes ∧
    partnerStatus check_d4bce5fd1a53_15 e = .yes ∧ e.recorded check_d4bce5fd1a53_15.act = .yes :=
  seen_iff check_d4bce5fd1a53_15 e
example : tests check_d4bce5fd1a53_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
