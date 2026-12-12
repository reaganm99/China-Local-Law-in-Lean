import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《青岛市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b62887b3a090c
原文节选
第三十一条（节选）　测评、评估应当将代表建议、批评和意见落实率以及代表满意度作为重要指标，并强化落实率权重。
同案两步履行核对
-/
def check_7c242b95790f_31 : Rule :=
  ⟨"测评、评估应当", "将代表建议、批评和意见落实率以及代表满意度作为重要指标", "并", "强化落实率权重", .must⟩
theorem rule_7c242b95790f_31 (e : Evidence) :
    review check_7c242b95790f_31 e = .met ↔ complete check_7c242b95790f_31 e :=
  met_iff check_7c242b95790f_31 e
example : tests check_7c242b95790f_31 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177ec92c0780738
原文节选
第五十一条（节选）　评价结果应当公开，并建立问题整改和反馈机制。
同案两步履行核对
-/
def check_b9ee649dd88f_51 : Rule :=
  ⟨"评价结果应当", "公开", "并", "建立问题整改和反馈机制", .must⟩
theorem rule_b9ee649dd88f_51 (e : Evidence) :
    review check_b9ee649dd88f_51 e = .met ↔ complete check_b9ee649dd88f_51 e :=
  met_iff check_b9ee649dd88f_51 e
example : tests check_b9ee649dd88f_51 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第二十二条（节选）　以工业余热或者可再生能源、清洁能源实施供热的企业，应当对项目的节能减排水平、技术方案、供热保障能力、供热安全性等进行预评估，并将评估报告报送供热行政主管部门。
同案两步履行核对
-/
def check_9ebeece0cf03_22 : Rule :=
  ⟨"以工业余热或者可再生能源、清洁能源实施供热的企业，应当", "对项目的节能减排水平、技术方案、供热保障能力、供热安全性等进行预评估", "并", "将评估报告报送供热行政主管部门", .must⟩
theorem rule_9ebeece0cf03_22 (e : Evidence) :
    review check_9ebeece0cf03_22 e = .met ↔ complete check_9ebeece0cf03_22 e :=
  met_iff check_9ebeece0cf03_22 e
example : tests check_9ebeece0cf03_22 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e254972142
原文节选
第十二条（节选）　从事犬只寄养、美容、交易等经营活动的，经营场所应当设有独立的出入口，不得与同一建筑物的其他用户共用通道。
同案履行及禁止核对
-/
def check_6c7afb5ef876_12 : Rule :=
  ⟨"从事犬只寄养、美容、交易等经营活动的，经营场所应当", "设有独立的出入口", "不得", "与同一建筑物的其他用户共用通道", .mustNot⟩
theorem rule_6c7afb5ef876_12 (e : Evidence) :
    review check_6c7afb5ef876_12 e = .met ↔ complete check_6c7afb5ef876_12 e :=
  met_iff check_6c7afb5ef876_12 e
example : tests check_6c7afb5ef876_12 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第十三条（节选）　市或者区（市）人民政府应当根据征求意见和听证会的情况修改征收补偿方案，并将根据公众意见和听证会意见进行修改的情况在拟征收房屋范围内公布。
同案两步履行核对
-/
def check_a5073362bb07_13 : Rule :=
  ⟨"市或者区（市）人民政府应当", "根据征求意见和听证会的情况修改征收补偿方案", "并", "将根据公众意见和听证会意见进行修改的情况在拟征收房屋范围内公布", .must⟩
theorem rule_a5073362bb07_13 (e : Evidence) :
    review check_a5073362bb07_13 e = .met ↔ complete check_a5073362bb07_13 e :=
  met_iff check_a5073362bb07_13 e
example : tests check_a5073362bb07_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第十三条（节选）　深层地下空间应当作为远期开发资源加以保护，并预留开发利用条件。
同案两步履行核对
-/
def check_6ec6308781b3_13 : Rule :=
  ⟨"深层地下空间应当", "作为远期开发资源加以保护", "并", "预留开发利用条件", .must⟩
theorem rule_6ec6308781b3_13 (e : Evidence) :
    review check_6ec6308781b3_13 e = .met ↔ complete check_6ec6308781b3_13 e :=
  met_iff check_6ec6308781b3_13 e
example : tests check_6ec6308781b3_13 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市地下空间开发利用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d6b5be83a27
原文节选
第三十二条（节选）　平战结合的地下空间管理维护人应当保证各项防护设施的状态良好，并确保战时能迅速投入使用。
同案两步履行核对
-/
def check_6ec6308781b3_32 : Rule :=
  ⟨"平战结合的地下空间管理维护人应当", "保证各项防护设施的状态良好", "并", "确保战时能迅速投入使用", .must⟩
theorem rule_6ec6308781b3_32 (e : Evidence) :
    review check_6ec6308781b3_32 e = .met ↔ complete check_6ec6308781b3_32 e :=
  met_iff check_6ec6308781b3_32 e
example : tests check_6ec6308781b3_32 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128473a0c064f
原文节选
第十八条（节选）　公文、报刊、书籍、广播、影视、地图、广告、标牌等应当使用经批准公布的地名，不得擅自更改。
同案履行及禁止核对
-/
def check_757790bf5f3e_18 : Rule :=
  ⟨"公文、报刊、书籍、广播、影视、地图、广告、标牌等应当", "使用经批准公布的地名", "不得", "擅自更改", .mustNot⟩
theorem rule_757790bf5f3e_18 (e : Evidence) :
    review check_757790bf5f3e_18 e = .met ↔ complete check_757790bf5f3e_18 e :=
  met_iff check_757790bf5f3e_18 e
example : tests check_757790bf5f3e_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第二十四条（节选）　建设单位或者个人申请规划许可，应当提供真实、合法的材料，并对材料的真实性负责。
同案两步履行核对
-/
def check_01de1bcc0d36_24 : Rule :=
  ⟨"建设单位或者个人申请规划许可，应当", "提供真实、合法的材料", "并", "对材料的真实性负责", .must⟩
theorem rule_01de1bcc0d36_24 (e : Evidence) :
    review check_01de1bcc0d36_24 e = .met ↔ complete check_01de1bcc0d36_24 e :=
  met_iff check_01de1bcc0d36_24 e
example : tests check_01de1bcc0d36_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市城市风貌保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e06f401f5a
原文节选
第二十五条（节选）　海岸带及其临近区域内的建设项目，应当在审批时进行视线景观分析，不得对海滨形成封闭式遮挡。
同案履行及禁止核对
-/
def check_f8e0212388ad_25 : Rule :=
  ⟨"海岸带及其临近区域内的建设项目，应当", "在审批时进行视线景观分析", "不得", "对海滨形成封闭式遮挡", .mustNot⟩
theorem rule_f8e0212388ad_25 (e : Evidence) :
    review check_f8e0212388ad_25 e = .met ↔ complete check_f8e0212388ad_25 e :=
  met_iff check_f8e0212388ad_25 e
example : tests check_f8e0212388ad_25 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0234b268a74f2
原文节选
第二十四条（节选）　畜禽养殖场、定点屠宰企业等的选址、建设和管理应当符合法律、法规规定，并采取措施防治恶臭或者其他物质污染环境。
同案两步履行核对
-/
def check_1f8d1c09cb9c_24 : Rule :=
  ⟨"畜禽养殖场、定点屠宰企业等的选址、建设和管理应当", "符合法律、法规规定", "并", "采取措施防治恶臭或者其他物质污染环境", .must⟩
theorem rule_1f8d1c09cb9c_24 (e : Evidence) :
    review check_1f8d1c09cb9c_24 e = .met ↔ complete check_1f8d1c09cb9c_24 e :=
  met_iff check_1f8d1c09cb9c_24 e
example : tests check_1f8d1c09cb9c_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市学前教育条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4d2a1f03c5
原文节选
第五十一条（节选）　幼儿园应当按月或者按学期收取保育教育费、住宿费，不得跨学期收取。
同案履行及禁止核对
-/
def check_a2ace94286c2_51 : Rule :=
  ⟨"幼儿园应当", "按月或者按学期收取保育教育费、住宿费", "不得", "跨学期收取", .mustNot⟩
theorem rule_a2ace94286c2_51 (e : Evidence) :
    review check_a2ace94286c2_51 e = .met ↔ complete check_a2ace94286c2_51 e :=
  met_iff check_a2ace94286c2_51 e
example : tests check_a2ace94286c2_51 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市实施《中华人民共和国献血法》若干规定》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f03d9bf83e9c
原文节选
第二十一条（节选）　献血者获得表彰奖励的，有关部门应当将其受表彰奖励情况记入个人档案或者个人信用记录，并纳入公共信用信息平台。
同案两步履行核对
-/
def check_64e46ae96f62_21 : Rule :=
  ⟨"献血者获得表彰奖励的，有关部门应当", "将其受表彰奖励情况记入个人档案或者个人信用记录", "并", "纳入公共信用信息平台", .must⟩
theorem rule_64e46ae96f62_21 (e : Evidence) :
    review check_64e46ae96f62_21 e = .met ↔ complete check_64e46ae96f62_21 e :=
  met_iff check_64e46ae96f62_21 e
example : tests check_64e46ae96f62_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第二十一条（节选）　风景区的地形地貌、海岸、沙滩、岩石、岛屿、水体、植被、古树名木等自然景观和特色建筑、文物古迹、摩崖石刻等人文景观及其所处环境等风景名胜资源，应当严格保护，不得破坏或者擅自改变。
同案履行及禁止核对
-/
def check_2825c2053589_21 : Rule :=
  ⟨"风景区的地形地貌、海岸、沙滩、岩石、岛屿、水体、植被、古树名木等自然景观和特色建筑、文物古迹、摩崖石刻等人文景观及其所处环境等风景名胜资源，应当", "严格保护", "不得", "破坏或者擅自改变", .mustNot⟩
theorem rule_2825c2053589_21 (e : Evidence) :
    review check_2825c2053589_21 e = .met ↔ complete check_2825c2053589_21 e :=
  met_iff check_2825c2053589_21 e
example : tests check_2825c2053589_21 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第二十四条（节选）　对典型冰川遗迹、珍稀岩石、珍稀植物品种等的集中区域，风景区管理机构应当划定保护范围，设置保护标识和必要的保护设施。
并列行动分别核对
-/
def check_2825c2053589_24 : Rule :=
  ⟨"对典型冰川遗迹、珍稀岩石、珍稀植物品种等的集中区域，风景区管理机构应当", "划定保护范围", "", "设置保护标识和必要的保护设施", .must⟩
theorem rule_2825c2053589_24 (e : Evidence) :
    review check_2825c2053589_24 e = .met ↔ complete check_2825c2053589_24 e :=
  met_iff check_2825c2053589_24 e
example : tests check_2825c2053589_24 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第六条（节选）　建设单位编制的项目可行性研究报告或者项目申请报告，应当包含建筑废弃物减量、分类和资源化利用的内容，并将相关费用列入投资预算。
同案两步履行核对
-/
def check_47a0a6bebe7d_6 : Rule :=
  ⟨"建设单位编制的项目可行性研究报告或者项目申请报告，应当", "包含建筑废弃物减量、分类和资源化利用的内容", "并", "将相关费用列入投资预算", .must⟩
theorem rule_47a0a6bebe7d_6 (e : Evidence) :
    review check_47a0a6bebe7d_6 e = .met ↔ complete check_47a0a6bebe7d_6 e :=
  met_iff check_47a0a6bebe7d_6 e
example : tests check_47a0a6bebe7d_6 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第十四条（节选）　房屋装修应当按照装修安全登记事项组织施工，不得超出装修安全登记事项范围。
同案履行及禁止核对
-/
def check_967f3f687f43_14 : Rule :=
  ⟨"房屋装修应当", "按照装修安全登记事项组织施工", "不得", "超出装修安全登记事项范围", .mustNot⟩
theorem rule_967f3f687f43_14 (e : Evidence) :
    review check_967f3f687f43_14 e = .met ↔ complete check_967f3f687f43_14 e :=
  met_iff check_967f3f687f43_14 e
example : tests check_967f3f687f43_14 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市房屋使用安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e1811fbc
原文节选
第十九条（节选）　必要时，应当委托鉴定单位对周边区域房屋进行鉴定，并将有关情况报送房屋使用安全责任人以及所在地的区（市）房屋行政主管部门或者镇人民政府、街道办事处。
同案两步履行核对
-/
def check_967f3f687f43_19 : Rule :=
  ⟨"必要时，应当", "委托鉴定单位对周边区域房屋进行鉴定", "并", "将有关情况报送房屋使用安全责任人以及所在地的区（市）房屋行政主管部门或者镇人民政府、街道办事处", .must⟩
theorem rule_967f3f687f43_19 (e : Evidence) :
    review check_967f3f687f43_19 e = .met ↔ complete check_967f3f687f43_19 e :=
  met_iff check_967f3f687f43_19 e
example : tests check_967f3f687f43_19 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第二十一条（节选）　对本行政区域内管辖的学校，教育督导机构应当每三至五年实施一次综合督导，并根据需要就教育普遍性问题和重点工作等开展专项督导。
同案两步履行核对
-/
def check_b1ab4f580d0f_21 : Rule :=
  ⟨"对本行政区域内管辖的学校，教育督导机构应当", "每三至五年实施一次综合督导", "并", "根据需要就教育普遍性问题和重点工作等开展专项督导", .must⟩
theorem rule_b1ab4f580d0f_21 (e : Evidence) :
    review check_b1ab4f580d0f_21 e = .met ↔ complete check_b1ab4f580d0f_21 e :=
  met_iff check_b1ab4f580d0f_21 e
example : tests check_b1ab4f580d0f_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第二十五条（节选）　教育督导机构实施综合督导、专项督导，应当征求公众对被督导单位的意见，并采取召开座谈会、发放问卷或者其他形式听取学生及其家长和教师等有关人员的意见。
同案两步履行核对
-/
def check_b1ab4f580d0f_25 : Rule :=
  ⟨"教育督导机构实施综合督导、专项督导，应当", "征求公众对被督导单位的意见", "并", "采取召开座谈会、发放问卷或者其他形式听取学生及其家长和教师等有关人员的意见", .must⟩
theorem rule_b1ab4f580d0f_25 (e : Evidence) :
    review check_b1ab4f580d0f_25 e = .met ↔ complete check_b1ab4f580d0f_25 e :=
  met_iff check_b1ab4f580d0f_25 e
example : tests check_b1ab4f580d0f_25 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db9443b824df0
原文节选
第三十一条（节选）　旅行社、景区以及为旅游者提供交通、住宿、购物、餐饮、娱乐等服务的旅游经营者及其从业人员，应当依法经营、诚实守信、公平竞争，不得损害旅游者和其他旅游经营者的合法权益。
同案履行及禁止核对
-/
def check_bf7935d78eee_31 : Rule :=
  ⟨"旅行社、景区以及为旅游者提供交通、住宿、购物、餐饮、娱乐等服务的旅游经营者及其从业人员，应当", "依法经营、诚实守信、公平竞争", "不得", "损害旅游者和其他旅游经营者的合法权益", .mustNot⟩
theorem rule_bf7935d78eee_31 (e : Evidence) :
    review check_bf7935d78eee_31 e = .met ↔ complete check_bf7935d78eee_31 e :=
  met_iff check_bf7935d78eee_31 e
example : tests check_bf7935d78eee_31 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24c090190850
原文节选
第二十一条（节选）　对属于历史优秀建筑的民用建筑进行节能改造，其建设单位应当组织论证，并经市城市规划委员会审议。
同案两步履行核对
-/
def check_f571ba7bf12b_21 : Rule :=
  ⟨"对属于历史优秀建筑的民用建筑进行节能改造，其建设单位应当", "组织论证", "并", "经市城市规划委员会审议", .must⟩
theorem rule_f571ba7bf12b_21 (e : Evidence) :
    review check_f571ba7bf12b_21 e = .met ↔ complete check_f571ba7bf12b_21 e :=
  met_iff check_f571ba7bf12b_21 e
example : tests check_f571ba7bf12b_21 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0235260065cfa
原文节选
第八条（节选）　河道整治规划应当服从流域综合规划和防洪规划，并与水资源保护、环境保护、水土保持、供水、灌溉等规划相协调。
同案两步履行核对
-/
def check_a4849ce809c9_8 : Rule :=
  ⟨"河道整治规划应当", "服从流域综合规划和防洪规划", "并", "与水资源保护、环境保护、水土保持、供水、灌溉等规划相协调", .must⟩
theorem rule_a4849ce809c9_8 (e : Evidence) :
    review check_a4849ce809c9_8 e = .met ↔ complete check_a4849ce809c9_8 e :=
  met_iff check_a4849ce809c9_8 e
example : tests check_a4849ce809c9_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市海洋牧场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f20f69f017f24ca98523f64
原文节选
第九条（节选）　海洋牧场建设应当符合海洋牧场规划、海洋环境保护规划和环境保护标准，不得影响海洋生态环境质量或者损害相邻海域的功能。
同案履行及禁止核对
-/
def check_639bd327ba7c_9 : Rule :=
  ⟨"海洋牧场建设应当", "符合海洋牧场规划、海洋环境保护规划和环境保护标准", "不得", "影响海洋生态环境质量或者损害相邻海域的功能", .mustNot⟩
theorem rule_639bd327ba7c_9 (e : Evidence) :
    review check_639bd327ba7c_9 e = .met ↔ complete check_639bd327ba7c_9 e :=
  met_iff check_639bd327ba7c_9 e
example : tests check_639bd327ba7c_9 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《青岛市职业教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0462b1f35
原文节选
第二十三条（节选）　普通中学应当引导和帮助学生合理选择职业学校和专业，不得限制其填报考试志愿。
同案履行及禁止核对
-/
def check_7b4a8b7eb0a5_23 : Rule :=
  ⟨"普通中学应当", "引导和帮助学生合理选择职业学校和专业", "不得", "限制其填报考试志愿", .mustNot⟩
theorem rule_7b4a8b7eb0a5_23 (e : Evidence) :
    review check_7b4a8b7eb0a5_23 e = .met ↔ complete check_7b4a8b7eb0a5_23 e :=
  met_iff check_7b4a8b7eb0a5_23 e
example : tests check_7b4a8b7eb0a5_23 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
