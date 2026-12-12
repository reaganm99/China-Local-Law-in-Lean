import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文节选
第二十二条（节选）　没有规定的，应当按照省人民政府药品监督管理部门的规定执行。
分句条件义务
-/
def check_d4b8ae194634_22 : Branch := ⟨.d, "没有规定的", "", "按照省人民政府药品监督管理部门的规定执行", ""⟩
theorem rule_d4b8ae194634_22 (e) :
    evaluate check_d4b8ae194634_22 e = .opposed ↔ Violated check_d4b8ae194634_22 e :=
  conflict_iff _ _
example : tests check_d4b8ae194634_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第五十五条（节选）　县级以上人民政府及其有关部门制定市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等与中小企业生产经营活动密切相关的规章、规范性文件和其他政策措施前，应当采取座谈会、听证会等方式听取中小企业、行业组织、商会的意见，并按照国家和本省有关规定进行公平竞争审查。
条件下的两项义务
-/
def check_8d41e432a84e_55 : Branch := ⟨.dd, "县级以上人民政府及其有关部门制定市场准入、产业发展、招商引资、招标投标、政府采购、经营行为规范、资质标准等与中小企业生产经营活动密切相关的规章、规范性文件和其他政策措施前", "", "采取座谈会、听证会等方式听取中小企业、行业组织、商会的意见", "按照国家和本省有关规定进行公平竞争审查"⟩
theorem rule_8d41e432a84e_55 (e) :
    evaluate check_8d41e432a84e_55 e = .opposed ↔ Violated check_8d41e432a84e_55 e :=
  conflict_iff _ _
example : tests check_8d41e432a84e_55 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第五十六条（节选）　各级人民政府及其有关部门应当履行向中小企业依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。
义务与禁止
-/
def check_8d41e432a84e_56 : Branch := ⟨.db, "", "各级人民政府及其有关部门", "履行向中小企业依法作出的政策承诺以及依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约"⟩
theorem rule_8d41e432a84e_56 (e) :
    evaluate check_8d41e432a84e_56 e = .opposed ↔ Violated check_8d41e432a84e_56 e :=
  conflict_iff _ _
example : tests check_8d41e432a84e_56 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省中小企业促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe018315ff485b296a
原文节选
第六十条（节选）　同一部门对中小企业实施的多项监督检查能够合并进行的，应当合并进行；
分句条件义务
-/
def check_8d41e432a84e_60 : Branch := ⟨.d, "同一部门对中小企业实施的多项监督检查能够合并进行的", "", "合并进行", ""⟩
theorem rule_8d41e432a84e_60 (e) :
    evaluate check_8d41e432a84e_60 e = .opposed ↔ Violated check_8d41e432a84e_60 e :=
  conflict_iff _ _
example : tests check_8d41e432a84e_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第二十六条（节选）　经营性人力资源服务机构从事职业中介活动的，应当依法取得人力资源服务许可证，并在许可范围内开展活动。
条件下的两项义务
-/
def check_5e84e09d7002_26 : Branch := ⟨.dd, "经营性人力资源服务机构从事职业中介活动的", "", "依法取得人力资源服务许可证", "在许可范围内开展活动"⟩
theorem rule_5e84e09d7002_26 (e) :
    evaluate check_5e84e09d7002_26 e = .opposed ↔ Violated check_5e84e09d7002_26 e :=
  conflict_iff _ _
example : tests check_5e84e09d7002_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第三十六条（节选）　用人单位、人力资源服务机构应当提供平等的就业机会和公平的就业条件，不得实施就业歧视。
义务与禁止
-/
def check_5e84e09d7002_36 : Branch := ⟨.db, "", "用人单位、人力资源服务机构", "提供平等的就业机会和公平的就业条件", "实施就业歧视"⟩
theorem rule_5e84e09d7002_36 (e) :
    evaluate check_5e84e09d7002_36 e = .opposed ↔ Violated check_5e84e09d7002_36 e :=
  conflict_iff _ _
example : tests check_5e84e09d7002_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407fa1c9b754f
原文节选
第四十二条（节选）　经营性人力资源服务机构接受用人单位委托提供人力资源服务外包的，不得改变用人单位与个人的劳动关系，不得与用人单位串通侵害个人合法权益。
条件下的两项禁止
-/
def check_5e84e09d7002_42 : Branch := ⟨.bb, "经营性人力资源服务机构接受用人单位委托提供人力资源服务外包的", "", "改变用人单位与个人的劳动关系", "与用人单位串通侵害个人合法权益"⟩
theorem rule_5e84e09d7002_42 (e) :
    evaluate check_5e84e09d7002_42 e = .opposed ↔ Violated check_5e84e09d7002_42 e :=
  conflict_iff _ _
example : tests check_5e84e09d7002_42 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301762636778853a6
原文节选
第三十四条（节选）　省人大常委会代表工作机构在省人民代表大会召开前，应当将代表建议、批评和意见办理情况向省人大常委会报告，并印发省人民代表大会。
条件下的两项义务
-/
def check_4a7ff8c618e2_34 : Branch := ⟨.dd, "省人大常委会代表工作机构在省人民代表大会召开前", "", "将代表建议、批评和意见办理情况向省人大常委会报告", "印发省人民代表大会"⟩
theorem rule_4a7ff8c618e2_34 (e) :
    evaluate check_4a7ff8c618e2_34 e = .opposed ↔ Violated check_4a7ff8c618e2_34 e :=
  conflict_iff _ _
example : tests check_4a7ff8c618e2_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd27b26018bdaea46642a9a
原文节选
第二十一条（节选）　常务委员会会议审议人事任免案时，有关机关应当安排工作人员到会听取意见，并回答询问。
条件下的两项义务
-/
def check_ed6cacded8fd_21 : Branch := ⟨.dd, "常务委员会会议审议人事任免案时", "有关机关", "安排工作人员到会听取意见", "回答询问"⟩
theorem rule_ed6cacded8fd_21 (e) :
    evaluate check_ed6cacded8fd_21 e = .opposed ↔ Violated check_ed6cacded8fd_21 e :=
  conflict_iff _ _
example : tests check_ed6cacded8fd_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第十二条（节选）　不能及时清运的，应当采用遮盖等防尘措施。
分句条件义务
-/
def check_0f9c5f9df0f8_12 : Branch := ⟨.d, "不能及时清运的", "", "采用遮盖等防尘措施", ""⟩
theorem rule_0f9c5f9df0f8_12 (e) :
    evaluate check_0f9c5f9df0f8_12 e = .opposed ↔ Violated check_0f9c5f9df0f8_12 e :=
  conflict_iff _ _
example : tests check_0f9c5f9df0f8_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第十五条（节选）　超过三个月的，应当采取绿化、铺装等防尘措施。
分句条件义务
-/
def check_0f9c5f9df0f8_15 : Branch := ⟨.d, "超过三个月的", "", "采取绿化、铺装等防尘措施", ""⟩
theorem rule_0f9c5f9df0f8_15 (e) :
    evaluate check_0f9c5f9df0f8_15 e = .opposed ↔ Violated check_0f9c5f9df0f8_15 e :=
  conflict_iff _ _
example : tests check_0f9c5f9df0f8_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省人民代表大会常务委员会关于加强扬尘污染防治的决定》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a754f2ad08de
原文节选
第二十四条（节选）　对于工作不力的，应当给予通报批评；
分句条件义务
-/
def check_0f9c5f9df0f8_24 : Branch := ⟨.d, "对于工作不力的", "", "给予通报批评", ""⟩
theorem rule_0f9c5f9df0f8_24 (e) :
    evaluate check_0f9c5f9df0f8_24 e = .opposed ↔ Violated check_0f9c5f9df0f8_24 e :=
  conflict_iff _ _
example : tests check_0f9c5f9df0f8_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省人民代表大会常务委员会关于提高地方立法质量的若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b016188e5827a02a4
原文节选
第十八条（节选）　法规草案中涉及政府部门职责等重大事项修改的，应当与省政府法制工作机构协调研究决定；
分句条件义务
-/
def check_1d20e7b2c661_18 : Branch := ⟨.d, "法规草案中涉及政府部门职责等重大事项修改的", "", "与省政府法制工作机构协调研究决定", ""⟩
theorem rule_1d20e7b2c661_18 (e) :
    evaluate check_1d20e7b2c661_18 e = .opposed ↔ Violated check_1d20e7b2c661_18 e :=
  conflict_iff _ _
example : tests check_1d20e7b2c661_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第七条（节选）　常务委员会全体组成人员半数以上对专项工作报告不满意的，司法机关应当对专项工作进行整改，并向常务委员会重新报告。
条件下的两项义务
-/
def check_65abac0ec069_7 : Branch := ⟨.dd, "常务委员会全体组成人员半数以上对专项工作报告不满意的", "司法机关", "对专项工作进行整改", "向常务委员会重新报告"⟩
theorem rule_65abac0ec069_7 (e) :
    evaluate check_65abac0ec069_7 e = .opposed ↔ Violated check_65abac0ec069_7 e :=
  conflict_iff _ _
example : tests check_65abac0ec069_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文节选
第十八条（节选）　省人民代表大会常务委员会作出重大事项决议、决定后，应当发布公告予以公布，并及时在省人民代表大会常务委员会公报、河北日报、河北广播电视台以及河北人大网刊载和播出。
条件下的两项义务
-/
def check_f9c78d68042c_18 : Branch := ⟨.dd, "省人民代表大会常务委员会作出重大事项决议、决定后", "", "发布公告予以公布", "及时在省人民代表大会常务委员会公报、河北日报、河北广播电视台以及河北人大网刊载和播出"⟩
theorem rule_f9c78d68042c_18 (e) :
    evaluate check_f9c78d68042c_18 e = .opposed ↔ Violated check_f9c78d68042c_18 e :=
  conflict_iff _ _
example : tests check_f9c78d68042c_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第十七条（节选）　主任不能出席的，应当委托副主任召集并主持。
分句条件义务
-/
def check_e331197abdc3_17 : Branch := ⟨.d, "主任不能出席的", "", "委托副主任召集并主持", ""⟩
theorem rule_e331197abdc3_17 (e) :
    evaluate check_e331197abdc3_17 e = .opposed ↔ Violated check_e331197abdc3_17 e :=
  conflict_iff _ _
example : tests check_e331197abdc3_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5ebf13283309
原文节选
第二十九条（节选）　会议期间，应当在会议规定的提出议案截止时间前提出。
分句条件义务
-/
def check_e331197abdc3_29 : Branch := ⟨.d, "会议期间", "", "在会议规定的提出议案截止时间前提出", ""⟩
theorem rule_e331197abdc3_29 (e) :
    evaluate check_e331197abdc3_29 e = .opposed ↔ Violated check_e331197abdc3_29 e :=
  conflict_iff _ _
example : tests check_e331197abdc3_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省人民防空工程维护与使用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5d3053611
原文节选
第十七条（节选）　经批准拆除人民防空工程的，拆除单位应当按人民防空主管部门和城市规划行政主管部门规定的期限和位置，予以补建。
分句条件义务
-/
def check_a0f76a8a81c4_17 : Branch := ⟨.d, "经批准拆除人民防空工程的", "拆除单位", "按人民防空主管部门和城市规划行政主管部门规定的期限和位置，予以补建", ""⟩
theorem rule_a0f76a8a81c4_17 (e) :
    evaluate check_a0f76a8a81c4_17 e = .opposed ↔ Violated check_a0f76a8a81c4_17 e :=
  conflict_iff _ _
example : tests check_a0f76a8a81c4_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2542cd13bf5
原文节选
第五十一条（节选）　因国家利益、社会公共利益等确需改变政策承诺、合同约定的，应当依照法定权限和程序进行，并对经营主体因此受到的损失依法予以公平、合理、及时的补偿。
条件下的两项义务
-/
def check_3fa898fd068d_51 : Branch := ⟨.dd, "因国家利益、社会公共利益等确需改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "对经营主体因此受到的损失依法予以公平、合理、及时的补偿"⟩
theorem rule_3fa898fd068d_51 (e) :
    evaluate check_3fa898fd068d_51 e = .opposed ↔ Violated check_3fa898fd068d_51 e :=
  conflict_iff _ _
example : tests check_3fa898fd068d_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第八条（节选）　需要接入供热管网的，用热项目的建设单位应当在项目开工前向相关供热企业提出用热报装，实现与主体工程同步设计、同步建设、同步竣工验收后直接接入。
分句条件义务
-/
def check_cd7fc4f3f073_8 : Branch := ⟨.d, "需要接入供热管网的", "用热项目的建设单位", "在项目开工前向相关供热企业提出用热报装，实现与主体工程同步设计、同步建设、同步竣工验收后直接接入", ""⟩
theorem rule_cd7fc4f3f073_8 (e) :
    evaluate check_cd7fc4f3f073_8 e = .opposed ↔ Violated check_cd7fc4f3f073_8 e :=
  conflict_iff _ _
example : tests check_cd7fc4f3f073_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省供热用热管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d903018407f33d977529
原文节选
第十二条（节选）　供热企业应当按照设区的市、县级人民政府确定的时间供热，不得擅自变更。
义务与禁止
-/
def check_cd7fc4f3f073_12 : Branch := ⟨.db, "", "供热企业", "按照设区的市、县级人民政府确定的时间供热", "擅自变更"⟩
theorem rule_cd7fc4f3f073_12 (e) :
    evaluate check_cd7fc4f3f073_12 e = .opposed ↔ Violated check_cd7fc4f3f073_12 e :=
  conflict_iff _ _
example : tests check_cd7fc4f3f073_12 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第九条（节选）　在组织实施应用类科技项目时，应当明确项目承担者的科技成果转化义务，并将科技成果转化和知识产权创造、运用作为立项和验收的重要内容和依据。
条件下的两项义务
-/
def check_71bf86719977_9 : Branch := ⟨.dd, "在组织实施应用类科技项目时", "", "明确项目承担者的科技成果转化义务", "将科技成果转化和知识产权创造、运用作为立项和验收的重要内容和依据"⟩
theorem rule_71bf86719977_9 (e) :
    evaluate check_71bf86719977_9 e = .opposed ↔ Violated check_71bf86719977_9 e :=
  conflict_iff _ _
example : tests check_71bf86719977_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第四十五条（节选）　单位制定相关的奖励和报酬规定时，应当听取本单位科技人员的意见，并在本单位予以公开。
条件下的两项义务
-/
def check_71bf86719977_45 : Branch := ⟨.dd, "单位制定相关的奖励和报酬规定时", "", "听取本单位科技人员的意见", "在本单位予以公开"⟩
theorem rule_71bf86719977_45 (e) :
    evaluate check_71bf86719977_45 e = .opposed ↔ Violated check_71bf86719977_45 e :=
  conflict_iff _ _
example : tests check_71bf86719977_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第十四条（节选）　在开展咨询、设计、施工、监理、材料设备购置以及相关招标活动时，应当向相关单位明示建设工程的绿色建筑等级要求并组织实施。
分句条件义务
-/
def check_a3771ea957b4_14 : Branch := ⟨.d, "在开展咨询、设计、施工、监理、材料设备购置以及相关招标活动时", "", "向相关单位明示建设工程的绿色建筑等级要求并组织实施", ""⟩
theorem rule_a3771ea957b4_14 (e) :
    evaluate check_a3771ea957b4_14 e = .opposed ↔ Violated check_a3771ea957b4_14 e :=
  conflict_iff _ _
example : tests check_a3771ea957b4_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省保护公民举报权利条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe866c3fb1
原文节选
第七条（节选）　对不属于受理范围的，应当告知举报人去何处举报；
分句条件义务
-/
def check_d731baccf2d4_7 : Branch := ⟨.d, "对不属于受理范围的", "", "告知举报人去何处举报", ""⟩
theorem rule_d731baccf2d4_7 (e) :
    evaluate check_d731baccf2d4_7 e = .opposed ↔ Violated check_d731baccf2d4_7 e :=
  conflict_iff _ _
example : tests check_d731baccf2d4_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省信息化条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906dd66495b23
原文节选
第十一条（节选）　确需变更的，应当按照原程序办理。
分句条件义务
-/
def check_c9b994ca9f88_11 : Branch := ⟨.d, "确需变更的", "", "按照原程序办理", ""⟩
theorem rule_c9b994ca9f88_11 (e) :
    evaluate check_c9b994ca9f88_11 e = .opposed ↔ Violated check_c9b994ca9f88_11 e :=
  conflict_iff _ _
example : tests check_c9b994ca9f88_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第十五条（节选）　任何单位和个人不得侵占、破坏公共体育设施，不得擅自改变公共体育设施的功能、用途。
两项禁止
-/
def check_0ddd2fef7141_15 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、破坏公共体育设施", "擅自改变公共体育设施的功能、用途"⟩
theorem rule_0ddd2fef7141_15 (e) :
    evaluate check_0ddd2fef7141_15 e = .opposed ↔ Violated check_0ddd2fef7141_15 e :=
  conflict_iff _ _
example : tests check_0ddd2fef7141_15 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb32a2845c63
原文节选
第二十三条（节选）　对符合条件拟录用为辅警的，应当通过依法签订劳动合同形式确定双方的权利和义务，明确职责要求、工作条件、试用期限、服务年限和工资、福利、保险待遇以及终止合同的情形、违约责任等内容。
分句条件义务
-/
def check_b4cb86695b0f_23 : Branch := ⟨.d, "对符合条件拟录用为辅警的", "", "通过依法签订劳动合同形式确定双方的权利和义务，明确职责要求、工作条件、试用期限、服务年限和工资、福利、保险待遇以及终止合同的情形、违约责任等内容", ""⟩
theorem rule_b4cb86695b0f_23 (e) :
    evaluate check_b4cb86695b0f_23 e = .opposed ↔ Violated check_b4cb86695b0f_23 e :=
  conflict_iff _ _
example : tests check_b4cb86695b0f_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6004bab12666
原文节选
第十八条（节选）　任何单位和个人不得擅自改变养老服务设施建设用地用途或者依法建设的养老服务设施使用性质，不得侵占、损坏或者擅自拆除养老服务设施。
两项禁止
-/
def check_12d8829bab6e_18 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变养老服务设施建设用地用途或者依法建设的养老服务设施使用性质", "侵占、损坏或者擅自拆除养老服务设施"⟩
theorem rule_12d8829bab6e_18 (e) :
    evaluate check_12d8829bab6e_18 e = .opposed ↔ Violated check_12d8829bab6e_18 e :=
  conflict_iff _ _
example : tests check_12d8829bab6e_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第十八条（节选）　任何组织和个人不得强迫或者妨碍承包方依法流转土地承包经营权，不得截留、扣缴承包方的流转收益。
两项禁止
-/
def check_178af47c225c_18 : Branch := ⟨.bb, "", "任何组织和个人", "强迫或者妨碍承包方依法流转土地承包经营权", "截留、扣缴承包方的流转收益"⟩
theorem rule_178af47c225c_18 (e) :
    evaluate check_178af47c225c_18 e = .opposed ↔ Violated check_178af47c225c_18 e :=
  conflict_iff _ _
example : tests check_178af47c225c_18 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193afb7d867548b
原文节选
第三十二条（节选）　对于边远山区、坝上地区以及畜禽养殖户自行处理零星病死畜禽的，设区的市人民政府农业农村主管部门应当根据本省制定的相关技术规范确定处理范围和方式，并报省人民政府农业农村主管部门备案。
条件下的两项义务
-/
def check_91cccdceef71_32 : Branch := ⟨.dd, "对于边远山区、坝上地区以及畜禽养殖户自行处理零星病死畜禽的", "设区的市人民政府农业农村主管部门", "根据本省制定的相关技术规范确定处理范围和方式", "报省人民政府农业农村主管部门备案"⟩
theorem rule_91cccdceef71_32 (e) :
    evaluate check_91cccdceef71_32 e = .opposed ↔ Violated check_91cccdceef71_32 e :=
  conflict_iff _ _
example : tests check_91cccdceef71_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第二十四条（节选）　发生医疗纠纷需要封存、启封病历资料的，应当在医患双方在场的情况下，共同对病历资料进行确认。
分句条件义务
-/
def check_fe38963de0b1_24 : Branch := ⟨.d, "发生医疗纠纷需要封存、启封病历资料的", "", "在医患双方在场的情况下，共同对病历资料进行确认", ""⟩
theorem rule_fe38963de0b1_24 (e) :
    evaluate check_fe38963de0b1_24 e = .opposed ↔ Violated check_fe38963de0b1_24 e :=
  conflict_iff _ _
example : tests check_fe38963de0b1_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第二十五条（节选）　需要检验的，应当由医患双方共同委托依法具有检验资质的检验机构进行检验；
分句条件义务
-/
def check_fe38963de0b1_25 : Branch := ⟨.d, "需要检验的", "", "由医患双方共同委托依法具有检验资质的检验机构进行检验", ""⟩
theorem rule_fe38963de0b1_25 (e) :
    evaluate check_fe38963de0b1_25 e = .opposed ↔ Violated check_fe38963de0b1_25 e :=
  conflict_iff _ _
example : tests check_fe38963de0b1_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第三十六条（节选）　未经医患双方同意，医调委、卫生健康主管部门不得公开进行调解，也不得公开调解协议内容。
条件下的两项禁止
-/
def check_fe38963de0b1_36 : Branch := ⟨.bb, "未经医患双方同意", "医调委、卫生健康主管部门", "公开进行调解", "公开调解协议内容"⟩
theorem rule_fe38963de0b1_36 (e) :
    evaluate check_fe38963de0b1_36 e = .opposed ↔ Violated check_fe38963de0b1_36 e :=
  conflict_iff _ _
example : tests check_fe38963de0b1_36 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第十条（节选）　任何单位和个人不得擅自进入隔离区域，不得破坏安全隔离设施。
两项禁止
-/
def check_2d3df403292f_10 : Branch := ⟨.bb, "", "任何单位和个人", "擅自进入隔离区域", "破坏安全隔离设施"⟩
theorem rule_2d3df403292f_10 (e) :
    evaluate check_2d3df403292f_10 e = .opposed ↔ Violated check_2d3df403292f_10 e :=
  conflict_iff _ _
example : tests check_2d3df403292f_10 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第十五条（节选）　建设配套工程涉及征收和临时占地的，应当按照国家相关法律法规予以补偿；
分句条件义务
-/
def check_2d3df403292f_15 : Branch := ⟨.d, "建设配套工程涉及征收和临时占地的", "", "按照国家相关法律法规予以补偿", ""⟩
theorem rule_2d3df403292f_15 (e) :
    evaluate check_2d3df403292f_15 e = .opposed ↔ Violated check_2d3df403292f_15 e :=
  conflict_iff _ _
example : tests check_2d3df403292f_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省南水北调配套工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196f5bb13d84
原文节选
第二十七条（节选）　月水量调度方案无法实施的，配套工程运行机构应当商受水区设区的市人民政府水行政主管部门及时调整，并报告省人民政府水行政主管部门。
条件下的两项义务
-/
def check_2d3df403292f_27 : Branch := ⟨.dd, "月水量调度方案无法实施的", "配套工程运行机构", "商受水区设区的市人民政府水行政主管部门及时调整", "报告省人民政府水行政主管部门"⟩
theorem rule_2d3df403292f_27 (e) :
    evaluate check_2d3df403292f_27 e = .opposed ↔ Violated check_2d3df403292f_27 e :=
  conflict_iff _ _
example : tests check_2d3df403292f_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第三十五条（节选）　选举时，应当设有秘密写票处。
分句条件义务
-/
def check_8cc259167bfe_35 : Branch := ⟨.d, "选举时", "", "设有秘密写票处", ""⟩
theorem rule_8cc259167bfe_35 (e) :
    evaluate check_8cc259167bfe_35 e = .opposed ↔ Violated check_8cc259167bfe_35 e :=
  conflict_iff _ _
example : tests check_8cc259167bfe_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01857622869d1410
原文节选
第三十条（节选）　人民法院受理申请后，应当在七十二小时内作出人身安全保护令或者驳回申请；
分句条件义务
-/
def check_5afa12e380ba_30 : Branch := ⟨.d, "人民法院受理申请后", "", "在七十二小时内作出人身安全保护令或者驳回申请", ""⟩
theorem rule_5afa12e380ba_30 (e) :
    evaluate check_5afa12e380ba_30 e = .opposed ↔ Violated check_5afa12e380ba_30 e :=
  conflict_iff _ _
example : tests check_5afa12e380ba_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第三十四条（节选）　不可回收利用或者维修再用的，应当进行再生利用；
分句条件义务
-/
def check_7403c2f65118_34 : Branch := ⟨.d, "不可回收利用或者维修再用的", "", "进行再生利用", ""⟩
theorem rule_7403c2f65118_34 (e) :
    evaluate check_7403c2f65118_34 e = .opposed ↔ Violated check_7403c2f65118_34 e :=
  conflict_iff _ _
example : tests check_7403c2f65118_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省发展循环经济条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1536146163842
原文节选
第三十七条（节选）　不具备综合利用条件的，应当委托具备条件的生产经营者制作新型墙体材料、高性能再生混凝土、混凝土砌块等进行综合利用和无害化处理。
分句条件义务
-/
def check_7403c2f65118_37 : Branch := ⟨.d, "不具备综合利用条件的", "", "委托具备条件的生产经营者制作新型墙体材料、高性能再生混凝土、混凝土砌块等进行综合利用和无害化处理", ""⟩
theorem rule_7403c2f65118_37 (e) :
    evaluate check_7403c2f65118_37 e = .opposed ↔ Violated check_7403c2f65118_37 e :=
  conflict_iff _ _
example : tests check_7403c2f65118_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第十七条（节选）　任何单位和个人不得伪造或者冒用他人的商品条码，也不得在商品包装或标签上以条码形式标识组织机构代码。
两项禁止
-/
def check_a64179e8574b_17 : Branch := ⟨.bb, "", "任何单位和个人", "伪造或者冒用他人的商品条码", "在商品包装或标签上以条码形式标识组织机构代码"⟩
theorem rule_a64179e8574b_17 (e) :
    evaluate check_a64179e8574b_17 e = .opposed ↔ Violated check_a64179e8574b_17 e :=
  conflict_iff _ _
example : tests check_a64179e8574b_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省商品条码管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24fd04a1dbb
原文节选
第二十三条（节选）　期满需要保留印刷资格的，应当在期满前九十日内，向省人民政府技术监督部门申请复审。
分句条件义务
-/
def check_a64179e8574b_23 : Branch := ⟨.d, "期满需要保留印刷资格的", "", "在期满前九十日内，向省人民政府技术监督部门申请复审", ""⟩
theorem rule_a64179e8574b_23 (e) :
    evaluate check_a64179e8574b_23 e = .opposed ↔ Violated check_a64179e8574b_23 e :=
  conflict_iff _ _
example : tests check_a64179e8574b_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第十九条（节选）　举报人举报所在单位的，该单位不得以解除、变更劳动合同或者其他方式对举报人进行打击报复。
分句条件禁止
-/
def check_9283ed4b6456_19 : Branch := ⟨.b, "举报人举报所在单位的", "该单位", "以解除、变更劳动合同或者其他方式对举报人进行打击报复", ""⟩
theorem rule_9283ed4b6456_19 (e) :
    evaluate check_9283ed4b6456_19 e = .opposed ↔ Violated check_9283ed4b6456_19 e :=
  conflict_iff _ _
example : tests check_9283ed4b6456_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第二十六条（节选）　产生、收集、贮存、利用、处置工业固体废物的单位和其他生产经营者终止或者发生变更的，应当按照国家有关规定处置工业固体废物，防止污染环境。
分句条件义务
-/
def check_9283ed4b6456_26 : Branch := ⟨.d, "产生、收集、贮存、利用、处置工业固体废物的单位和其他生产经营者终止或者发生变更的", "", "按照国家有关规定处置工业固体废物，防止污染环境", ""⟩
theorem rule_9283ed4b6456_26 (e) :
    evaluate check_9283ed4b6456_26 e = .opposed ↔ Violated check_9283ed4b6456_26 e :=
  conflict_iff _ _
example : tests check_9283ed4b6456_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535edfb1349b
原文节选
第三十条（节选）　确有必要关闭、闲置或者拆除的，应当经所在地的市、县级人民政府环境卫生主管部门商所在地生态环境主管部门同意后核准，并采取防止污染环境的措施。
条件下的两项义务
-/
def check_9283ed4b6456_30 : Branch := ⟨.dd, "确有必要关闭、闲置或者拆除的", "", "经所在地的市、县级人民政府环境卫生主管部门商所在地生态环境主管部门同意后核准", "采取防止污染环境的措施"⟩
theorem rule_9283ed4b6456_30 (e) :
    evaluate check_9283ed4b6456_30 e = .opposed ↔ Violated check_9283ed4b6456_30 e :=
  conflict_iff _ _
example : tests check_9283ed4b6456_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省国土保护和治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281add3b5bea
原文节选
第五十五条（节选）　造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_205d0eab00a0_55 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_205d0eab00a0_55 (e) :
    evaluate check_205d0eab00a0_55 e = .opposed ↔ Violated check_205d0eab00a0_55 e :=
  conflict_iff _ _
example : tests check_205d0eab00a0_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第二十六条（节选）　各级人民政府制定土地利用年度计划时，应当在新增建设用地指标中安排不少于国家和省规定比例的土地用于乡村重点产业和项目用地，保障乡村振兴战略实施。
分句条件义务
-/
def check_ee9f3207d4c1_26 : Branch := ⟨.d, "各级人民政府制定土地利用年度计划时", "", "在新增建设用地指标中安排不少于国家和省规定比例的土地用于乡村重点产业和项目用地，保障乡村振兴战略实施", ""⟩
theorem rule_ee9f3207d4c1_26 (e) :
    evaluate check_ee9f3207d4c1_26 e = .opposed ↔ Violated check_ee9f3207d4c1_26 e :=
  conflict_iff _ _
example : tests check_ee9f3207d4c1_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第三十三条（节选）　多数被征地的农村集体经济组织成员认为征地补偿安置方案不符合法律、法规规定的，县级以上人民政府应当组织召开听证会，并根据法律、法规的规定和听证会情况修改方案。
条件下的两项义务
-/
def check_ee9f3207d4c1_33 : Branch := ⟨.dd, "多数被征地的农村集体经济组织成员认为征地补偿安置方案不符合法律、法规规定的", "县级以上人民政府", "组织召开听证会", "根据法律、法规的规定和听证会情况修改方案"⟩
theorem rule_ee9f3207d4c1_33 (e) :
    evaluate check_ee9f3207d4c1_33 e = .opposed ↔ Violated check_ee9f3207d4c1_33 e :=
  conflict_iff _ _
example : tests check_ee9f3207d4c1_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180641f88018068eead877c31
原文节选
第四十三条（节选）　建设单位使用国有土地的，应当按照土地使用权出让等有偿使用合同的约定或者土地使用权划拨批准文件的规定使用土地；
分句条件义务
-/
def check_ee9f3207d4c1_43 : Branch := ⟨.d, "建设单位使用国有土地的", "", "按照土地使用权出让等有偿使用合同的约定或者土地使用权划拨批准文件的规定使用土地", ""⟩
theorem rule_ee9f3207d4c1_43 (e) :
    evaluate check_ee9f3207d4c1_43 e = .opposed ↔ Violated check_ee9f3207d4c1_43 e :=
  conflict_iff _ _
example : tests check_ee9f3207d4c1_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第二十六条（节选）　对不符合法律、法规和相关标准要求的，应当根据监测结果，要求相关设施运营单位采取相应改进措施。
分句条件义务
-/
def check_81c1a6dd6b79_26 : Branch := ⟨.d, "对不符合法律、法规和相关标准要求的", "", "根据监测结果，要求相关设施运营单位采取相应改进措施", ""⟩
theorem rule_81c1a6dd6b79_26 (e) :
    evaluate check_81c1a6dd6b79_26 e = .opposed ↔ Violated check_81c1a6dd6b79_26 e :=
  conflict_iff _ _
example : tests check_81c1a6dd6b79_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第五十二条（节选）　风险管控、修复活动完成后，土壤污染责任人应当另行委托有关单位对风险管控效果、修复效果进行评估，并将效果评估报告报所在地农业农村、林业草原主管部门备案。
条件下的两项义务
-/
def check_81c1a6dd6b79_52 : Branch := ⟨.dd, "风险管控、修复活动完成后", "土壤污染责任人", "另行委托有关单位对风险管控效果、修复效果进行评估", "将效果评估报告报所在地农业农村、林业草原主管部门备案"⟩
theorem rule_81c1a6dd6b79_52 (e) :
    evaluate check_81c1a6dd6b79_52 e = .opposed ↔ Violated check_81c1a6dd6b79_52 e :=
  conflict_iff _ _
example : tests check_81c1a6dd6b79_52 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第六十条（节选）　风险管控、修复活动完成后，土壤污染责任人应当另行委托有关单位对风险管控效果、修复效果进行评估，并将效果评估报告报所在地生态环境主管部门备案。
条件下的两项义务
-/
def check_81c1a6dd6b79_60 : Branch := ⟨.dd, "风险管控、修复活动完成后", "土壤污染责任人", "另行委托有关单位对风险管控效果、修复效果进行评估", "将效果评估报告报所在地生态环境主管部门备案"⟩
theorem rule_81c1a6dd6b79_60 (e) :
    evaluate check_81c1a6dd6b79_60 e = .opposed ↔ Violated check_81c1a6dd6b79_60 e :=
  conflict_iff _ _
example : tests check_81c1a6dd6b79_60 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第六十一条（节选）　已经开工建设的，应当立即停止施工。
分句条件义务
-/
def check_81c1a6dd6b79_61 : Branch := ⟨.d, "已经开工建设的", "", "立即停止施工", ""⟩
theorem rule_81c1a6dd6b79_61 (e) :
    evaluate check_81c1a6dd6b79_61 e = .opposed ↔ Violated check_81c1a6dd6b79_61 e :=
  conflict_iff _ _
example : tests check_81c1a6dd6b79_61 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第十三条（节选）　多层地下水的含水层水质差异大的，应当分层开采；
分句条件义务
-/
def check_128de23a49b2_13 : Branch := ⟨.d, "多层地下水的含水层水质差异大的", "", "分层开采", ""⟩
theorem rule_128de23a49b2_13 (e) :
    evaluate check_128de23a49b2_13 e = .opposed ↔ Violated check_128de23a49b2_13 e :=
  conflict_iff _ _
example : tests check_128de23a49b2_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第二十条（节选）　新建、改建、扩建建设项目申请取用地下水的，建设单位应当按照有关要求进行建设项目水资源论证，提交水资源论证报告书。
分句条件义务
-/
def check_128de23a49b2_20 : Branch := ⟨.d, "新建、改建、扩建建设项目申请取用地下水的", "建设单位", "按照有关要求进行建设项目水资源论证，提交水资源论证报告书", ""⟩
theorem rule_128de23a49b2_20 (e) :
    evaluate check_128de23a49b2_20 e = .opposed ↔ Violated check_128de23a49b2_20 e :=
  conflict_iff _ _
example : tests check_128de23a49b2_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第二十二条（节选）　取水井主体工程竣工并试运行满三十日的，取用水单位或者个人应当向省人民政府水行政主管部门申请验收，并按照国家有关规定报送相关材料。
条件下的两项义务
-/
def check_128de23a49b2_22 : Branch := ⟨.dd, "取水井主体工程竣工并试运行满三十日的", "取用水单位或者个人", "向省人民政府水行政主管部门申请验收", "按照国家有关规定报送相关材料"⟩
theorem rule_128de23a49b2_22 (e) :
    evaluate check_128de23a49b2_22 e = .opposed ↔ Violated check_128de23a49b2_22 e :=
  conflict_iff _ _
example : tests check_128de23a49b2_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15360dec634b6
原文节选
第四十四条（节选）　未能全部利用的，应当在处理达标后排放；
分句条件义务
-/
def check_128de23a49b2_44 : Branch := ⟨.d, "未能全部利用的", "", "在处理达标后排放", ""⟩
theorem rule_128de23a49b2_44 (e) :
    evaluate check_128de23a49b2_44 e = .opposed ↔ Violated check_128de23a49b2_44 e :=
  conflict_iff _ _
example : tests check_128de23a49b2_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第四十四条（节选）　对有关的专门委员会的审议意见没有采纳的，应当向有关的专门委员会反馈。
分句条件义务
-/
def check_acb76ce5812d_44 : Branch := ⟨.d, "对有关的专门委员会的审议意见没有采纳的", "", "向有关的专门委员会反馈", ""⟩
theorem rule_acb76ce5812d_44 (e) :
    evaluate check_acb76ce5812d_44 e = .opposed ↔ Violated check_acb76ce5812d_44 e :=
  conflict_iff _ _
example : tests check_acb76ce5812d_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第九条（节选）　确需修改的，应当依照地方铁路发展规划的编制程序，报原批准机关批准。
分句条件义务
-/
def check_7f664a7cd69b_9 : Branch := ⟨.d, "确需修改的", "", "依照地方铁路发展规划的编制程序，报原批准机关批准", ""⟩
theorem rule_7f664a7cd69b_9 (e) :
    evaluate check_7f664a7cd69b_9 e = .opposed ↔ Violated check_7f664a7cd69b_9 e :=
  conflict_iff _ _
example : tests check_7f664a7cd69b_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省地方铁路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286835b826e7
原文节选
第三十二条（节选）　发生生产安全事故后，应当立即启动事故处理应急预案，并及时报告有关情况。
条件下的两项义务
-/
def check_7f664a7cd69b_32 : Branch := ⟨.dd, "发生生产安全事故后", "", "立即启动事故处理应急预案", "及时报告有关情况"⟩
theorem rule_7f664a7cd69b_32 (e) :
    evaluate check_7f664a7cd69b_32 e = .opposed ↔ Violated check_7f664a7cd69b_32 e :=
  conflict_iff _ _
example : tests check_7f664a7cd69b_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省地热资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa1e773ae3
原文节选
第七条（节选）　确需变更的，应当报原批准机关批准。
分句条件义务
-/
def check_a3371e1abf57_7 : Branch := ⟨.d, "确需变更的", "", "报原批准机关批准", ""⟩
theorem rule_a3371e1abf57_7 (e) :
    evaluate check_a3371e1abf57_7 e = .opposed ↔ Violated check_a3371e1abf57_7 e :=
  conflict_iff _ _
example : tests check_a3371e1abf57_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第六条（节选）　任何单位和个人不得干扰和妨碍地质勘查活动，不得损坏地质勘查设施和标志。
两项禁止
-/
def check_edd9a7f1d50c_6 : Branch := ⟨.bb, "", "任何单位和个人", "干扰和妨碍地质勘查活动", "损坏地质勘查设施和标志"⟩
theorem rule_edd9a7f1d50c_6 (e) :
    evaluate check_edd9a7f1d50c_6 e = .opposed ↔ Violated check_edd9a7f1d50c_6 e :=
  conflict_iff _ _
example : tests check_edd9a7f1d50c_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第十二条（节选）　在本省行政区域内从事地质勘查活动的，应当按照国家有关规定向省以上人民政府地质矿产主管部门申请办理地质调查或者地质勘查登记手续，领取地质调查证或者勘查许可证。
分句条件义务
-/
def check_edd9a7f1d50c_12 : Branch := ⟨.d, "在本省行政区域内从事地质勘查活动的", "", "按照国家有关规定向省以上人民政府地质矿产主管部门申请办理地质调查或者地质勘查登记手续，领取地质调查证或者勘查许可证", ""⟩
theorem rule_edd9a7f1d50c_12 (e) :
    evaluate check_edd9a7f1d50c_12 e = .opposed ↔ Violated check_edd9a7f1d50c_12 e :=
  conflict_iff _ _
example : tests check_edd9a7f1d50c_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第三十条（节选）　不按照规定汇交的，不得申请采矿权，不得转让探矿权。
条件下的两项禁止
-/
def check_edd9a7f1d50c_30 : Branch := ⟨.bb, "不按照规定汇交的", "", "申请采矿权", "转让探矿权"⟩
theorem rule_edd9a7f1d50c_30 (e) :
    evaluate check_edd9a7f1d50c_30 e = .opposed ↔ Violated check_edd9a7f1d50c_30 e :=
  conflict_iff _ _
example : tests check_edd9a7f1d50c_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省地质勘查管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873b2be31a8
原文节选
第三十一条（节选）　未经评审、认定的，不得作为矿山建设设计依据。
分句条件禁止
-/
def check_edd9a7f1d50c_31 : Branch := ⟨.b, "未经评审、认定的", "", "作为矿山建设设计依据", ""⟩
theorem rule_edd9a7f1d50c_31 (e) :
    evaluate check_edd9a7f1d50c_31 e = .opposed ↔ Violated check_edd9a7f1d50c_31 e :=
  conflict_iff _ _
example : tests check_edd9a7f1d50c_31 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省地震安全性评价管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cde65178b
原文节选
第十二条（节选）　建设单位提交的建设工程地震安全性评价报告不符合国家有关标准规定的，省人民政府地震工作主管部门应当责成建设单位重新进行地震安全性评价，并另行提出评价报告审定申请。
条件下的两项义务
-/
def check_55fbc00c655a_12 : Branch := ⟨.dd, "建设单位提交的建设工程地震安全性评价报告不符合国家有关标准规定的", "省人民政府地震工作主管部门", "责成建设单位重新进行地震安全性评价", "另行提出评价报告审定申请"⟩
theorem rule_55fbc00c655a_12 (e) :
    evaluate check_55fbc00c655a_12 e = .opposed ↔ Violated check_55fbc00c655a_12 e :=
  conflict_iff _ _
example : tests check_55fbc00c655a_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第十七条（节选）　确有必要关闭、闲置、拆除的，应当依法核准，并采取防止污染环境的措施。
条件下的两项义务
-/
def check_8b9a2175b1ed_17 : Branch := ⟨.dd, "确有必要关闭、闲置、拆除的", "", "依法核准", "采取防止污染环境的措施"⟩
theorem rule_8b9a2175b1ed_17 (e) :
    evaluate check_8b9a2175b1ed_17 e = .opposed ↔ Violated check_8b9a2175b1ed_17 e :=
  conflict_iff _ _
example : tests check_8b9a2175b1ed_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省城乡生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153600f8d34aa
原文节选
第五十三条（节选）　发现违法行为涉及其他行政主管部门职责的，应当及时通报相关行政主管部门进行处理。
分句条件义务
-/
def check_8b9a2175b1ed_53 : Branch := ⟨.d, "发现违法行为涉及其他行政主管部门职责的", "", "及时通报相关行政主管部门进行处理", ""⟩
theorem rule_8b9a2175b1ed_53 (e) :
    evaluate check_8b9a2175b1ed_53 e = .opposed ↔ Violated check_8b9a2175b1ed_53 e :=
  conflict_iff _ _
example : tests check_8b9a2175b1ed_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第十条（节选）　确实需要修改的，应当依照法定程序和权限进行。
分句条件义务
-/
def check_0713ee63705a_10 : Branch := ⟨.d, "确实需要修改的", "", "依照法定程序和权限进行", ""⟩
theorem rule_0713ee63705a_10 (e) :
    evaluate check_0713ee63705a_10 e = .opposed ↔ Violated check_0713ee63705a_10 e :=
  conflict_iff _ _
example : tests check_0713ee63705a_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第十二条（节选）　城市地下管线工程占用尚未形成的城市道路或者城市道路以外用地的，应当依据城市地下管网综合规划，并征得土地权属单位同意后再办理建设工程规划许可证。
条件下的两项义务
-/
def check_18369956bb4f_12 : Branch := ⟨.dd, "城市地下管线工程占用尚未形成的城市道路或者城市道路以外用地的", "", "依据城市地下管网综合规划", "征得土地权属单位同意后再办理建设工程规划许可证"⟩
theorem rule_18369956bb4f_12 (e) :
    evaluate check_18369956bb4f_12 e = .opposed ↔ Violated check_18369956bb4f_12 e :=
  conflict_iff _ _
example : tests check_18369956bb4f_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第十四条（节选）　城市地下管线工程开工前，建设单位应当委托具有相应资质的测绘单位进行放线，并接受所在地人民政府城乡规划主管部门的监督检查。
条件下的两项义务
-/
def check_18369956bb4f_14 : Branch := ⟨.dd, "城市地下管线工程开工前", "建设单位", "委托具有相应资质的测绘单位进行放线", "接受所在地人民政府城乡规划主管部门的监督检查"⟩
theorem rule_18369956bb4f_14 (e) :
    evaluate check_18369956bb4f_14 e = .opposed ↔ Violated check_18369956bb4f_14 e :=
  conflict_iff _ _
example : tests check_18369956bb4f_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第十五条（节选）　进行农业结构调整涉及基本农田的，应当保护基本农田的耕作条件，不得破坏基本农田的基础设施。
条件下的义务与禁止
-/
def check_701435618c7e_15 : Branch := ⟨.db, "进行农业结构调整涉及基本农田的", "", "保护基本农田的耕作条件", "破坏基本农田的基础设施"⟩
theorem rule_701435618c7e_15 (e) :
    evaluate check_701435618c7e_15 e = .opposed ↔ Violated check_701435618c7e_15 e :=
  conflict_iff _ _
example : tests check_701435618c7e_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第十九条（节选）　因挖损、塌陷、压占等造成基本农田破坏的，责任单位和责任人应当依法负责复垦；
分句条件义务
-/
def check_701435618c7e_19 : Branch := ⟨.d, "因挖损、塌陷、压占等造成基本农田破坏的", "责任单位和责任人", "依法负责复垦", ""⟩
theorem rule_701435618c7e_19 (e) :
    evaluate check_701435618c7e_19 e = .opposed ↔ Violated check_701435618c7e_19 e :=
  conflict_iff _ _
example : tests check_701435618c7e_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第二十八条（节选）　各化解纠纷主体收到当事人化解纠纷申请后，应当按照职责及时处理；
分句条件义务
-/
def check_e8c1c5396bf2_28 : Branch := ⟨.d, "各化解纠纷主体收到当事人化解纠纷申请后", "", "按照职责及时处理", ""⟩
theorem rule_e8c1c5396bf2_28 (e) :
    evaluate check_e8c1c5396bf2_28 e = .opposed ↔ Violated check_e8c1c5396bf2_28 e :=
  conflict_iff _ _
example : tests check_e8c1c5396bf2_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第三十六条（节选）　发现纠纷有可能激化的，应当及时采取预防措施。
分句条件义务
-/
def check_e8c1c5396bf2_36 : Branch := ⟨.d, "发现纠纷有可能激化的", "", "及时采取预防措施", ""⟩
theorem rule_e8c1c5396bf2_36 (e) :
    evaluate check_e8c1c5396bf2_36 e = .opposed ↔ Violated check_e8c1c5396bf2_36 e :=
  conflict_iff _ _
example : tests check_e8c1c5396bf2_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第三十九条（节选）　调解不成的，应当依法及时作出行政复议决定，并告知当事人救济途径。
条件下的两项义务
-/
def check_e8c1c5396bf2_39 : Branch := ⟨.dd, "调解不成的", "", "依法及时作出行政复议决定", "告知当事人救济途径"⟩
theorem rule_e8c1c5396bf2_39 (e) :
    evaluate check_e8c1c5396bf2_39 e = .opposed ↔ Violated check_e8c1c5396bf2_39 e :=
  conflict_iff _ _
example : tests check_e8c1c5396bf2_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc7a80cb67a3
原文节选
第五十六条（节选）　纠纷当事人符合司法救助条件的，人民法院、人民检察院、公安机关应当依法提供司法救助；
分句条件义务
-/
def check_e8c1c5396bf2_56 : Branch := ⟨.d, "纠纷当事人符合司法救助条件的", "人民法院、人民检察院、公安机关", "依法提供司法救助", ""⟩
theorem rule_e8c1c5396bf2_56 (e) :
    evaluate check_e8c1c5396bf2_56 e = .opposed ↔ Violated check_e8c1c5396bf2_56 e :=
  conflict_iff _ _
example : tests check_e8c1c5396bf2_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第三十二条（节选）　无法密闭的，应当采取措施减少废气排放。
分句条件义务
-/
def check_72943cdb3206_32 : Branch := ⟨.d, "无法密闭的", "", "采取措施减少废气排放", ""⟩
theorem rule_72943cdb3206_32 (e) :
    evaluate check_72943cdb3206_32 e = .opposed ↔ Violated check_72943cdb3206_32 e :=
  conflict_iff _ _
example : tests check_72943cdb3206_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第三十七条（节选）　超过三个月未开工的，应当采取临时绿化等防尘措施；
分句条件义务
-/
def check_72943cdb3206_37 : Branch := ⟨.d, "超过三个月未开工的", "", "采取临时绿化等防尘措施", ""⟩
theorem rule_72943cdb3206_37 (e) :
    evaluate check_72943cdb3206_37 e = .opposed ↔ Violated check_72943cdb3206_37 e :=
  conflict_iff _ _
example : tests check_72943cdb3206_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第十七条（节选）　用人单位在招聘员工时，应当保障妇女享有与男子平等的就业机会和职业待遇，不得以性别为由拒绝录用妇女或者提高对妇女的录用标准。
条件下的义务与禁止
-/
def check_efb3addc320f_17 : Branch := ⟨.db, "用人单位在招聘员工时", "", "保障妇女享有与男子平等的就业机会和职业待遇", "以性别为由拒绝录用妇女或者提高对妇女的录用标准"⟩
theorem rule_efb3addc320f_17 (e) :
    evaluate check_efb3addc320f_17 e = .opposed ↔ Violated check_efb3addc320f_17 e :=
  conflict_iff _ _
example : tests check_efb3addc320f_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第二十二条（节选）　村民会议、村民代表会议、村民委员会在讨论决定土地承包经营、集体经济组织收益分配、土地征收或者征用补偿费使用、宅基地使用、集体资产折股量化等事项时，不得以妇女未婚、结婚、离婚、丧偶等为由，侵害妇女享有的与男子平等的权益。
分句条件禁止
-/
def check_efb3addc320f_22 : Branch := ⟨.b, "村民会议、村民代表会议、村民委员会在讨论决定土地承包经营、集体经济组织收益分配、土地征收或者征用补偿费使用、宅基地使用、集体资产折股量化等事项时", "", "以妇女未婚、结婚、离婚、丧偶等为由，侵害妇女享有的与男子平等的权益", ""⟩
theorem rule_efb3addc320f_22 (e) :
    evaluate check_efb3addc320f_22 e = .opposed ↔ Violated check_efb3addc320f_22 e :=
  conflict_iff _ _
example : tests check_efb3addc320f_22 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第四十二条（节选）　一方为不能辨认或者不能完全辨认自己行为的妇女的，离婚时男方、亲属以及有关单位应当妥善安排该妇女的生活、治疗和监护，并安排好其未成年子女的生活和学习。
条件下的两项义务
-/
def check_efb3addc320f_42 : Branch := ⟨.dd, "一方为不能辨认或者不能完全辨认自己行为的妇女的", "离婚时男方、亲属以及有关单位", "妥善安排该妇女的生活、治疗和监护", "安排好其未成年子女的生活和学习"⟩
theorem rule_efb3addc320f_42 (e) :
    evaluate check_efb3addc320f_42 e = .opposed ↔ Violated check_efb3addc320f_42 e :=
  conflict_iff _ _
example : tests check_efb3addc320f_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第五十一条（节选）　幼儿园、中小学校位于住宅小区内且易发生交通拥堵的，住宅小区物业管理单位应当在学生上下学时段，安排专人负责维护学校周边交通秩序。
分句条件义务
-/
def check_e731cc5329d4_51 : Branch := ⟨.d, "幼儿园、中小学校位于住宅小区内且易发生交通拥堵的", "住宅小区物业管理单位", "在学生上下学时段，安排专人负责维护学校周边交通秩序", ""⟩
theorem rule_e731cc5329d4_51 (e) :
    evaluate check_e731cc5329d4_51 e = .opposed ↔ Violated check_e731cc5329d4_51 e :=
  conflict_iff _ _
example : tests check_e731cc5329d4_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第四十七条（节选）　建设工程施工涉及燃气设施的，应当按照有关规定采取相应的安全保护措施，不得破坏燃气管道及其附属设施。
条件下的义务与禁止
-/
def check_16c5d607e5bb_47 : Branch := ⟨.db, "建设工程施工涉及燃气设施的", "", "按照有关规定采取相应的安全保护措施", "破坏燃气管道及其附属设施"⟩
theorem rule_16c5d607e5bb_47 (e) :
    evaluate check_16c5d607e5bb_47 e = .opposed ↔ Violated check_16c5d607e5bb_47 e :=
  conflict_iff _ _
example : tests check_16c5d607e5bb_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ea50d7a430125
原文节选
第三条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民(以下称信教公民)或者不信仰宗教的公民(以下称不信教公民)。
两项禁止
-/
def check_111af4b3a8ea_3 : Branch := ⟨.bb, "", "任何组织或者个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民(以下称信教公民)或者不信仰宗教的公民(以下称不信教公民)"⟩
theorem rule_111af4b3a8ea_3 (e) :
    evaluate check_111af4b3a8ea_3 e = .opposed ↔ Violated check_111af4b3a8ea_3 e :=
  conflict_iff _ _
example : tests check_111af4b3a8ea_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第十四条（节选）　自行实施义务教育的，应当经县级以上人民政府教育行政部门批准。
分句条件义务
-/
def check_f9114d1f9da8_14 : Branch := ⟨.d, "自行实施义务教育的", "", "经县级以上人民政府教育行政部门批准", ""⟩
theorem rule_f9114d1f9da8_14 (e) :
    evaluate check_f9114d1f9da8_14 e = .opposed ↔ Violated check_f9114d1f9da8_14 e :=
  conflict_iff _ _
example : tests check_f9114d1f9da8_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第四十二条（节选）　县级以上人民政府及其教育行政部门不得向初中学校下达升学指标，不得将升学率作为评价学校和教师教育教学质量的唯一标准。
两项禁止
-/
def check_f9114d1f9da8_42 : Branch := ⟨.bb, "", "县级以上人民政府及其教育行政部门", "向初中学校下达升学指标", "将升学率作为评价学校和教师教育教学质量的唯一标准"⟩
theorem rule_f9114d1f9da8_42 (e) :
    evaluate check_f9114d1f9da8_42 e = .opposed ↔ Violated check_f9114d1f9da8_42 e :=
  conflict_iff _ _
example : tests check_f9114d1f9da8_42 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819c7b45aad
原文节选
第五十一条（节选）　县级以上人民政府应当保证预算安排的各项义务教育经费按时足额拨付到位，不得挤占、截留或者挪用。
义务与禁止
-/
def check_f9114d1f9da8_51 : Branch := ⟨.db, "", "县级以上人民政府", "保证预算安排的各项义务教育经费按时足额拨付到位", "挤占、截留或者挪用"⟩
theorem rule_f9114d1f9da8_51 (e) :
    evaluate check_f9114d1f9da8_51 e = .opposed ↔ Violated check_f9114d1f9da8_51 e :=
  conflict_iff _ _
example : tests check_f9114d1f9da8_51 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5
原文节选
第八条（节选）　各级人民政府不得随意撤销、合并农业技术推广机构，不得随意抽调农业技术推广人员做其他日常工作。
两项禁止
-/
def check_f2771b2e03d4_8 : Branch := ⟨.bb, "", "各级人民政府", "随意撤销、合并农业技术推广机构", "随意抽调农业技术推广人员做其他日常工作"⟩
theorem rule_f2771b2e03d4_8 (e) :
    evaluate check_f2771b2e03d4_8 e = .opposed ↔ Violated check_f2771b2e03d4_8 e :=
  conflict_iff _ _
example : tests check_f2771b2e03d4_8 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875c21633a5
原文节选
第二十条（节选）　各级人民政府应当在财政预算内保障农业技术推广机构用于推广农业技术和人员所需的资金，并应当使该资金逐年增长。
两项明确义务
-/
def check_f2771b2e03d4_20 : Branch := ⟨.dd, "", "各级人民政府", "在财政预算内保障农业技术推广机构用于推广农业技术和人员所需的资金", "使该资金逐年增长"⟩
theorem rule_f2771b2e03d4_20 (e) :
    evaluate check_f2771b2e03d4_20 e = .opposed ↔ Violated check_f2771b2e03d4_20 e :=
  conflict_iff _ _
example : tests check_f2771b2e03d4_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4edd866c5710
原文节选
第十三条（节选）　常务委员会全体组成人员半数以上对专项工作报告不满意的，本级人民政府、人民法院、人民检察院应当整改，并向常务委员会会议重新报告。
条件下的两项义务
-/
def check_8d5e0ad5b425_13 : Branch := ⟨.dd, "常务委员会全体组成人员半数以上对专项工作报告不满意的", "本级人民政府、人民法院、人民检察院", "整改", "向常务委员会会议重新报告"⟩
theorem rule_8d5e0ad5b425_13 (e) :
    evaluate check_8d5e0ad5b425_13 e = .opposed ↔ Violated check_8d5e0ad5b425_13 e :=
  conflict_iff _ _
example : tests check_8d5e0ad5b425_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128093f6b4b28
原文节选
第十八条（节选）　职业中介机构和用人单位在介绍或者录用人员时，应当实行公平竞争、择优选用，不得实行就业歧视。
条件下的义务与禁止
-/
def check_72cbf271705b_18 : Branch := ⟨.db, "职业中介机构和用人单位在介绍或者录用人员时", "", "实行公平竞争、择优选用", "实行就业歧视"⟩
theorem rule_72cbf271705b_18 (e) :
    evaluate check_72cbf271705b_18 e = .opposed ↔ Violated check_72cbf271705b_18 e :=
  conflict_iff _ _
example : tests check_72cbf271705b_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第六条（节选）　用人单位有会员二十五人以上的，应当建立基层工会委员会；
分句条件义务
-/
def check_a3679e52960b_6 : Branch := ⟨.d, "用人单位有会员二十五人以上的", "", "建立基层工会委员会", ""⟩
theorem rule_a3679e52960b_6 (e) :
    evaluate check_a3679e52960b_6 e = .opposed ↔ Violated check_a3679e52960b_6 e :=
  conflict_iff _ _
example : tests check_a3679e52960b_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第十五条（节选）　招标代理机构超越代理权限给招标人造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_8362e02d1fea_15 : Branch := ⟨.d, "招标代理机构超越代理权限给招标人造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_8362e02d1fea_15 (e) :
    evaluate check_8362e02d1fea_15 e = .opposed ↔ Violated check_8362e02d1fea_15 e :=
  conflict_iff _ _
example : tests check_8362e02d1fea_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第十七条（节选）　招标公告或者招标预审公告没有载明数量范围的，招标人不得限制通过资格预审的投标人进行投标。
分句条件禁止
-/
def check_8362e02d1fea_17 : Branch := ⟨.b, "招标公告或者招标预审公告没有载明数量范围的", "招标人", "限制通过资格预审的投标人进行投标", ""⟩
theorem rule_8362e02d1fea_17 (e) :
    evaluate check_8362e02d1fea_17 e = .opposed ↔ Violated check_8362e02d1fea_17 e :=
  conflict_iff _ _
example : tests check_8362e02d1fea_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第十九条（节选）　需要编制标底的，应当由招标人组织编制。
分句条件义务
-/
def check_8362e02d1fea_19 : Branch := ⟨.d, "需要编制标底的", "", "由招标人组织编制", ""⟩
theorem rule_8362e02d1fea_19 (e) :
    evaluate check_8362e02d1fea_19 e = .opposed ↔ Violated check_8362e02d1fea_19 e :=
  conflict_iff _ _
example : tests check_8362e02d1fea_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第二十一条（节选）　投标人将投标文件按照招标文件规定的时间、地点送达后，招标人应当签收，并出具收到书面证明。
条件下的两项义务
-/
def check_8362e02d1fea_21 : Branch := ⟨.dd, "投标人将投标文件按照招标文件规定的时间、地点送达后", "招标人", "签收", "出具收到书面证明"⟩
theorem rule_8362e02d1fea_21 (e) :
    evaluate check_8362e02d1fea_21 e = .opposed ↔ Violated check_8362e02d1fea_21 e :=
  conflict_iff _ _
example : tests check_8362e02d1fea_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdbe6c395c00
原文节选
第三十四条（节选）　评标委员会完成评标后，应当向招标人提出书面评标报告，并抄送有关行政监督部门。
条件下的两项义务
-/
def check_8362e02d1fea_34 : Branch := ⟨.dd, "评标委员会完成评标后", "", "向招标人提出书面评标报告", "抄送有关行政监督部门"⟩
theorem rule_8362e02d1fea_34 (e) :
    evaluate check_8362e02d1fea_34 e = .opposed ↔ Violated check_8362e02d1fea_34 e :=
  conflict_iff _ _
example : tests check_8362e02d1fea_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第三十九条（节选）　违反本办法第九条规定的，必须向教育行政部门交纳培养费；
分句条件义务
-/
def check_63b1c111e238_39 : Branch := ⟨.d, "违反本办法第九条规定的", "", "向教育行政部门交纳培养费", ""⟩
theorem rule_63b1c111e238_39 (e) :
    evaluate check_63b1c111e238_39 e = .opposed ↔ Violated check_63b1c111e238_39 e :=
  conflict_iff _ _
example : tests check_63b1c111e238_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第二十九条（节选）　文物行政主管部门接到报告后，应当按照法律规定的时限赶赴现场，提出处理意见；
分句条件义务
-/
def check_b2b559d2d279_29 : Branch := ⟨.d, "文物行政主管部门接到报告后", "", "按照法律规定的时限赶赴现场，提出处理意见", ""⟩
theorem rule_b2b559d2d279_29 (e) :
    evaluate check_b2b559d2d279_29 e = .opposed ↔ Violated check_b2b559d2d279_29 e :=
  conflict_iff _ _
example : tests check_b2b559d2d279_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb1d393150b6
原文节选
第四十条（节选）　需要借用国有馆藏二级、三级文物的，应当报省人民政府文物行政主管部门备案；
分句条件义务
-/
def check_b2b559d2d279_40 : Branch := ⟨.d, "需要借用国有馆藏二级、三级文物的", "", "报省人民政府文物行政主管部门备案", ""⟩
theorem rule_b2b559d2d279_40 (e) :
    evaluate check_b2b559d2d279_40 e = .opposed ↔ Violated check_b2b559d2d279_40 e :=
  conflict_iff _ _
example : tests check_b2b559d2d279_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第十五条（节选）　经医疗卫生和计划生育服务机构确诊患有可能造成下一代出现严重缺陷或者严重遗传性疾病的，应当向当事人或者监护人说明情况，提出医学意见。
分句条件义务
-/
def check_cfdf99c13294_15 : Branch := ⟨.d, "经医疗卫生和计划生育服务机构确诊患有可能造成下一代出现严重缺陷或者严重遗传性疾病的", "", "向当事人或者监护人说明情况，提出医学意见", ""⟩
theorem rule_cfdf99c13294_15 (e) :
    evaluate check_cfdf99c13294_15 e = .opposed ↔ Violated check_cfdf99c13294_15 e :=
  conflict_iff _ _
example : tests check_cfdf99c13294_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第三十四条（节选）　达不到规定比例的，应当按照差额人数缴纳残疾人就业保障金。
分句条件义务
-/
def check_cfdf99c13294_34 : Branch := ⟨.d, "达不到规定比例的", "", "按照差额人数缴纳残疾人就业保障金", ""⟩
theorem rule_cfdf99c13294_34 (e) :
    evaluate check_cfdf99c13294_34 e = .opposed ↔ Violated check_cfdf99c13294_34 e :=
  conflict_iff _ _
example : tests check_cfdf99c13294_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第六十二条（节选）　有关部门和产权单位应当加强对无障碍设施的维护和管理，不得毁损、擅自占用无障碍设施或者改变无障碍设施的用途。
义务与禁止
-/
def check_cfdf99c13294_62 : Branch := ⟨.db, "", "有关部门和产权单位", "加强对无障碍设施的维护和管理", "毁损、擅自占用无障碍设施或者改变无障碍设施的用途"⟩
theorem rule_cfdf99c13294_62 (e) :
    evaluate check_cfdf99c13294_62 e = .opposed ↔ Violated check_cfdf99c13294_62 e :=
  conflict_iff _ _
example : tests check_cfdf99c13294_62 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535faa3a34a2
原文节选
第二十五条（节选）　因疏干排水导致地下水水位下降、水体污染、水源枯竭或者地面塌陷的，采矿权人或者建设单位应当及时采取补救措施；
分句条件义务
-/
def check_68cbbe0d7045_25 : Branch := ⟨.d, "因疏干排水导致地下水水位下降、水体污染、水源枯竭或者地面塌陷的", "采矿权人或者建设单位", "及时采取补救措施", ""⟩
theorem rule_68cbbe0d7045_25 (e) :
    evaluate check_68cbbe0d7045_25 e = .opposed ↔ Violated check_68cbbe0d7045_25 e :=
  conflict_iff _ _
example : tests check_68cbbe0d7045_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第七条（节选）　未经劳动行政主管部门参加或者经审查不符合矿山安全规程和行业技术规范的，矿山企业主管部门不得批准设计文件。
分句条件禁止
-/
def check_c27ae4528192_7 : Branch := ⟨.b, "未经劳动行政主管部门参加或者经审查不符合矿山安全规程和行业技术规范的", "矿山企业主管部门", "批准设计文件", ""⟩
theorem rule_c27ae4528192_7 (e) :
    evaluate check_c27ae4528192_7 e = .opposed ↔ Violated check_c27ae4528192_7 e :=
  conflict_iff _ _
example : tests check_c27ae4528192_7 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第十条（节选）　未经劳动行政主管部门参加或者经验收不符合矿山安全规程和行业技术规范的，矿山企业主管部门不得批准投入生产。
分句条件禁止
-/
def check_c27ae4528192_10 : Branch := ⟨.b, "未经劳动行政主管部门参加或者经验收不符合矿山安全规程和行业技术规范的", "矿山企业主管部门", "批准投入生产", ""⟩
theorem rule_c27ae4528192_10 (e) :
    evaluate check_c27ae4528192_10 e = .opposed ↔ Violated check_c27ae4528192_10 e :=
  conflict_iff _ _
example : tests check_c27ae4528192_10 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e65292ca5
原文节选
第十四条（节选）　未经安全教育、培训或者经考核不合格的，不得上岗作业。
分句条件禁止
-/
def check_c27ae4528192_14 : Branch := ⟨.b, "未经安全教育、培训或者经考核不合格的", "", "上岗作业", ""⟩
theorem rule_c27ae4528192_14 (e) :
    evaluate check_c27ae4528192_14 e = .opposed ↔ Violated check_c27ae4528192_14 e :=
  conflict_iff _ _
example : tests check_c27ae4528192_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第七条（节选）　报废机动车回收企业在回收报废机动车时，应当登记报废机动车所有人的身份证明和机动车的号牌号码、发动机号码、车驾号码等信息，并向机动车所有人出具报废汽车回收证明。
条件下的两项义务
-/
def check_50416c5d08e1_7 : Branch := ⟨.dd, "报废机动车回收企业在回收报废机动车时", "", "登记报废机动车所有人的身份证明和机动车的号牌号码、发动机号码、车驾号码等信息", "向机动车所有人出具报废汽车回收证明"⟩
theorem rule_50416c5d08e1_7 (e) :
    evaluate check_50416c5d08e1_7 e = .opposed ↔ Violated check_50416c5d08e1_7 e :=
  conflict_iff _ _
example : tests check_50416c5d08e1_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第十八条（节选）　因工程建设需要中断高速公路、国道、省道交通的，应当征得省公安机关交通管理部门同意；
分句条件义务
-/
def check_50416c5d08e1_18 : Branch := ⟨.d, "因工程建设需要中断高速公路、国道、省道交通的", "", "征得省公安机关交通管理部门同意", ""⟩
theorem rule_50416c5d08e1_18 (e) :
    evaluate check_50416c5d08e1_18 e = .opposed ↔ Violated check_50416c5d08e1_18 e :=
  conflict_iff _ _
example : tests check_50416c5d08e1_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第二十三条（节选）　没有人行道的，应当靠路边行走。
分句条件义务
-/
def check_50416c5d08e1_23 : Branch := ⟨.d, "没有人行道的", "", "靠路边行走", ""⟩
theorem rule_50416c5d08e1_23 (e) :
    evaluate check_50416c5d08e1_23 e = .opposed ↔ Violated check_50416c5d08e1_23 e :=
  conflict_iff _ _
example : tests check_50416c5d08e1_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第四十二条（节选）　采取交通管制措施时，应当及时向有关部门通报情况，并设置交通标志、发布公告。
条件下的两项义务
-/
def check_50416c5d08e1_42 : Branch := ⟨.dd, "采取交通管制措施时", "", "及时向有关部门通报情况", "设置交通标志、发布公告"⟩
theorem rule_50416c5d08e1_42 (e) :
    evaluate check_50416c5d08e1_42 e = .opposed ↔ Violated check_50416c5d08e1_42 e :=
  conflict_iff _ _
example : tests check_50416c5d08e1_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第五十二条（节选）　需要启动当地道路交通事故应急预案的，应当按规定程序启动，并采取相应的应急处置措施。
条件下的两项义务
-/
def check_50416c5d08e1_52 : Branch := ⟨.dd, "需要启动当地道路交通事故应急预案的", "", "按规定程序启动", "采取相应的应急处置措施"⟩
theorem rule_50416c5d08e1_52 (e) :
    evaluate check_50416c5d08e1_52 e = .opposed ↔ Violated check_50416c5d08e1_52 e :=
  conflict_iff _ _
example : tests check_50416c5d08e1_52 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第六十二条（节选）　交通警察执行职务时，应当严格执法、文明执法，不得违法查车、罚款、收费。
条件下的义务与禁止
-/
def check_50416c5d08e1_62 : Branch := ⟨.db, "交通警察执行职务时", "", "严格执法、文明执法", "违法查车、罚款、收费"⟩
theorem rule_50416c5d08e1_62 (e) :
    evaluate check_50416c5d08e1_62 e = .opposed ↔ Violated check_50416c5d08e1_62 e :=
  conflict_iff _ _
example : tests check_50416c5d08e1_62 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca90ab26f0360
原文节选
第二十六条（节选）　暂未迁出的，应当按照防御洪水方案，做好就地避险和安全转移的准备工作。
分句条件义务
-/
def check_b1dc87ef592f_26 : Branch := ⟨.d, "暂未迁出的", "", "按照防御洪水方案，做好就地避险和安全转移的准备工作", ""⟩
theorem rule_b1dc87ef592f_26 (e) :
    evaluate check_b1dc87ef592f_26 e = .opposed ↔ Violated check_b1dc87ef592f_26 e :=
  conflict_iff _ _
example : tests check_b1dc87ef592f_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省封山育林条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c48b35b8
原文节选
第十一条（节选）　采取股份制、股份合作制、承包制等形式封山育林的，当事人应当依法制定章程或者订立合同，明确权利、义务和责任。
分句条件义务
-/
def check_d9a14071480b_11 : Branch := ⟨.d, "采取股份制、股份合作制、承包制等形式封山育林的", "当事人", "依法制定章程或者订立合同，明确权利、义务和责任", ""⟩
theorem rule_d9a14071480b_11 (e) :
    evaluate check_d9a14071480b_11 e = .opposed ↔ Violated check_d9a14071480b_11 e :=
  conflict_iff _ _
example : tests check_d9a14071480b_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第十二条（节选）　招标人应当有进行招标项目的相应资金或者资金来源已经落实，并应当在招标文件中如实载明。
两项明确义务
-/
def check_71241f330ea1_12 : Branch := ⟨.dd, "", "招标人", "有进行招标项目的相应资金或者资金来源已经落实", "在招标文件中如实载明"⟩
theorem rule_71241f330ea1_12 (e) :
    evaluate check_71241f330ea1_12 e = .opposed ↔ Violated check_71241f330ea1_12 e :=
  conflict_iff _ _
example : tests check_71241f330ea1_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第六十一条（节选）　拒不改正的，不得投入使用。
分句条件禁止
-/
def check_71241f330ea1_61 : Branch := ⟨.b, "拒不改正的", "", "投入使用", ""⟩
theorem rule_71241f330ea1_61 (e) :
    evaluate check_71241f330ea1_61 e = .opposed ↔ Violated check_71241f330ea1_61 e :=
  conflict_iff _ _
example : tests check_71241f330ea1_61 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第十条（节选）　兵役机关和有关部门及其工作人员应当对收集的个人信息依法予以保密，不得泄露或者向他人非法提供。
义务与禁止
-/
def check_e6db9c955604_10 : Branch := ⟨.db, "", "兵役机关和有关部门及其工作人员", "对收集的个人信息依法予以保密", "泄露或者向他人非法提供"⟩
theorem rule_e6db9c955604_10 (e) :
    evaluate check_e6db9c955604_10 e = .opposed ↔ Violated check_e6db9c955604_10 e :=
  conflict_iff _ _
example : tests check_e6db9c955604_10 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第三十条（节选）　抽查发现不合格人数比例较高的，应当全部复查。
分句条件义务
-/
def check_e6db9c955604_30 : Branch := ⟨.d, "抽查发现不合格人数比例较高的", "", "全部复查", ""⟩
theorem rule_e6db9c955604_30 (e) :
    evaluate check_e6db9c955604_30 e = .opposed ↔ Violated check_e6db9c955604_30 e :=
  conflict_iff _ _
example : tests check_e6db9c955604_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第四十七条（节选）　退回人员原是机关、团体、企业事业组织工作人员的，原单位应当按照有关规定准予复工、复职；
分句条件义务
-/
def check_e6db9c955604_47 : Branch := ⟨.d, "退回人员原是机关、团体、企业事业组织工作人员的", "原单位", "按照有关规定准予复工、复职", ""⟩
theorem rule_e6db9c955604_47 (e) :
    evaluate check_e6db9c955604_47 e = .opposed ↔ Violated check_e6db9c955604_47 e :=
  conflict_iff _ _
example : tests check_e6db9c955604_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第十三条（节选）　不能当时安排的，应当说明情况，并保证辩护律师在四十八小时以内会见到在押犯罪嫌疑人、被告人。
条件下的两项义务
-/
def check_bc4e25ffa328_13 : Branch := ⟨.dd, "不能当时安排的", "", "说明情况", "保证辩护律师在四十八小时以内会见到在押犯罪嫌疑人、被告人"⟩
theorem rule_bc4e25ffa328_13 (e) :
    evaluate check_bc4e25ffa328_13 e = .opposed ↔ Violated check_bc4e25ffa328_13 e :=
  conflict_iff _ _
example : tests check_bc4e25ffa328_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第十八条（节选）　律师进入人民法院参与诉讼确需安全检查的，应当与出庭履行职务的检察人员同等对待。
分句条件义务
-/
def check_bc4e25ffa328_18 : Branch := ⟨.d, "律师进入人民法院参与诉讼确需安全检查的", "", "与出庭履行职务的检察人员同等对待", ""⟩
theorem rule_bc4e25ffa328_18 (e) :
    evaluate check_bc4e25ffa328_18 e = .opposed ↔ Violated check_bc4e25ffa328_18 e :=
  conflict_iff _ _
example : tests check_bc4e25ffa328_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第二十条（节选）　辩护律师书面申请变更或者解除犯罪嫌疑人、被告人强制措施的，办案机关应当在收到申请后三日以内作出决定并告知辩护律师；
分句条件义务
-/
def check_bc4e25ffa328_20 : Branch := ⟨.d, "辩护律师书面申请变更或者解除犯罪嫌疑人、被告人强制措施的", "办案机关", "在收到申请后三日以内作出决定并告知辩护律师", ""⟩
theorem rule_bc4e25ffa328_20 (e) :
    evaluate check_bc4e25ffa328_20 e = .opposed ↔ Violated check_bc4e25ffa328_20 e :=
  conflict_iff _ _
example : tests check_bc4e25ffa328_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第二十二条（节选）　辩护律师提出召开庭前会议、回避、补充鉴定或者重新鉴定以及证人、鉴定人出庭等申请的，人民法院应当及时审查作出决定，并告知辩护律师。
条件下的两项义务
-/
def check_bc4e25ffa328_22 : Branch := ⟨.dd, "辩护律师提出召开庭前会议、回避、补充鉴定或者重新鉴定以及证人、鉴定人出庭等申请的", "人民法院", "及时审查作出决定", "告知辩护律师"⟩
theorem rule_bc4e25ffa328_22 (e) :
    evaluate check_bc4e25ffa328_22 e = .opposed ↔ Violated check_bc4e25ffa328_22 e :=
  conflict_iff _ _
example : tests check_bc4e25ffa328_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb0541834ea7
原文节选
第十八条（节选）　技术合同认定登记后，有关部门应当按照国家和本省有关规定，给予当事人税收、信贷等方面的优惠待遇。
分句条件义务
-/
def check_e3ca36c8df5f_18 : Branch := ⟨.d, "技术合同认定登记后", "有关部门", "按照国家和本省有关规定，给予当事人税收、信贷等方面的优惠待遇", ""⟩
theorem rule_e3ca36c8df5f_18 (e) :
    evaluate check_e3ca36c8df5f_18 e = .opposed ↔ Violated check_e3ca36c8df5f_18 e :=
  conflict_iff _ _
example : tests check_e3ca36c8df5f_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818a9f0aa46015
原文节选
第二十七条（节选）　国家机关、法律法规授权的具有管理公共事务职能的组织为履行法定职责需要收集、使用数据的，应当在其履行法定职责的范围内依照法律、行政法规规定的条件和程序进行；
分句条件义务
-/
def check_85c95cf21135_27 : Branch := ⟨.d, "国家机关、法律法规授权的具有管理公共事务职能的组织为履行法定职责需要收集、使用数据的", "", "在其履行法定职责的范围内依照法律、行政法规规定的条件和程序进行", ""⟩
theorem rule_85c95cf21135_27 (e) :
    evaluate check_85c95cf21135_27 e = .opposed ↔ Violated check_85c95cf21135_27 e :=
  conflict_iff _ _
example : tests check_85c95cf21135_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第二十三条（节选）　未经有关部门同意，不得介入和报道正在侦查、审理的案件，不得公开报道未公开审理的案件。
条件下的两项禁止
-/
def check_8a75f6250797_23 : Branch := ⟨.bb, "未经有关部门同意", "", "介入和报道正在侦查、审理的案件", "公开报道未公开审理的案件"⟩
theorem rule_8a75f6250797_23 (e) :
    evaluate check_8a75f6250797_23 e = .opposed ↔ Violated check_8a75f6250797_23 e :=
  conflict_iff _ _
example : tests check_8a75f6250797_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第三十一条（节选）　经核对未失实的，应当说明不予更正的理由。
分句条件义务
-/
def check_8a75f6250797_31 : Branch := ⟨.d, "经核对未失实的", "", "说明不予更正的理由", ""⟩
theorem rule_8a75f6250797_31 (e) :
    evaluate check_8a75f6250797_31 e = .opposed ↔ Violated check_8a75f6250797_31 e :=
  conflict_iff _ _
example : tests check_8a75f6250797_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第二十条（节选）　已经建成的，应当逐步拆除、迁移或者改建。
分句条件义务
-/
def check_a2d6edecef1c_20 : Branch := ⟨.d, "已经建成的", "", "逐步拆除、迁移或者改建", ""⟩
theorem rule_a2d6edecef1c_20 (e) :
    evaluate check_a2d6edecef1c_20 e = .opposed ↔ Violated check_a2d6edecef1c_20 e :=
  conflict_iff _ _
example : tests check_a2d6edecef1c_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第二十二条（节选）　任何单位和个人不得在旅游景区采石、开矿、挖砂、建坟、取土、伐木、烧荒、捕猎、倾倒固体废弃物、排放污水和有害气体，不得建设污染、损害环境的生产设施或者建设毁坏景区景观的经营设施。
两项禁止
-/
def check_a2d6edecef1c_22 : Branch := ⟨.bb, "", "任何单位和个人", "在旅游景区采石、开矿、挖砂、建坟、取土、伐木、烧荒、捕猎、倾倒固体废弃物、排放污水和有害气体", "建设污染、损害环境的生产设施或者建设毁坏景区景观的经营设施"⟩
theorem rule_a2d6edecef1c_22 (e) :
    evaluate check_a2d6edecef1c_22 e = .opposed ↔ Violated check_a2d6edecef1c_22 e :=
  conflict_iff _ _
example : tests check_a2d6edecef1c_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河北省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281edc3b603e
原文节选
第三十条（节选）　旅行社违反旅游合同约定损害旅游者利益经调查情况属实的，县级以上人民政府旅游主管部门应当根据旅游者的实际损失，责令旅行社予以赔偿；
分句条件义务
-/
def check_a2d6edecef1c_30 : Branch := ⟨.d, "旅行社违反旅游合同约定损害旅游者利益经调查情况属实的", "县级以上人民政府旅游主管部门", "根据旅游者的实际损失，责令旅行社予以赔偿", ""⟩
theorem rule_a2d6edecef1c_30 (e) :
    evaluate check_a2d6edecef1c_30 e = .opposed ↔ Violated check_a2d6edecef1c_30 e :=
  conflict_iff _ _
example : tests check_a2d6edecef1c_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第八条（节选）　查证属实的，生态环境、交通运输等有关部门应当按照规定给予奖励，并对举报人信息予以保密。
条件下的两项义务
-/
def check_a72f1bb9e6b2_8 : Branch := ⟨.dd, "查证属实的", "生态环境、交通运输等有关部门", "按照规定给予奖励", "对举报人信息予以保密"⟩
theorem rule_a72f1bb9e6b2_8 (e) :
    evaluate check_a72f1bb9e6b2_8 e = .opposed ↔ Violated check_a72f1bb9e6b2_8 e :=
  conflict_iff _ _
example : tests check_a72f1bb9e6b2_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a153607f7e34b2
原文节选
第二十一条（节选）　排放不合格的，不得使用。
分句条件禁止
-/
def check_a72f1bb9e6b2_21 : Branch := ⟨.b, "排放不合格的", "", "使用", ""⟩
theorem rule_a72f1bb9e6b2_21 (e) :
    evaluate check_a72f1bb9e6b2_21 e = .opposed ↔ Violated check_a72f1bb9e6b2_21 e :=
  conflict_iff _ _
example : tests check_a72f1bb9e6b2_21 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省村务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4a6fd34c4
原文节选
第十条（节选）　多数村民对公开事项不同意的，应当予以纠正，并重新公开。
条件下的两项义务
-/
def check_d9248bd9d7f8_10 : Branch := ⟨.dd, "多数村民对公开事项不同意的", "", "予以纠正", "重新公开"⟩
theorem rule_d9248bd9d7f8_10 (e) :
    evaluate check_d9248bd9d7f8_10 e = .opposed ↔ Violated check_d9248bd9d7f8_10 e :=
  conflict_iff _ _
example : tests check_d9248bd9d7f8_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b99e5520bf8
原文节选
第十七条（节选）　由村民选举委员会召集选民的，应当实行当场唱票、计票、公布投票结果，并按得票多少的顺序确定候选人；
条件下的两项义务
-/
def check_861609c9625e_17 : Branch := ⟨.dd, "由村民选举委员会召集选民的", "", "实行当场唱票、计票、公布投票结果", "按得票多少的顺序确定候选人"⟩
theorem rule_861609c9625e_17 (e) :
    evaluate check_861609c9625e_17 e = .opposed ↔ Violated check_861609c9625e_17 e :=
  conflict_iff _ _
example : tests check_861609c9625e_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第二十六条（节选）　个别人口少的行政村需由主要负责人担任财会人员时，必须经乡级人民政府批准。
分句条件义务
-/
def check_59bcded3f42a_26 : Branch := ⟨.d, "个别人口少的行政村需由主要负责人担任财会人员时", "", "经乡级人民政府批准", ""⟩
theorem rule_59bcded3f42a_26 (e) :
    evaluate check_59bcded3f42a_26 e = .opposed ↔ Violated check_59bcded3f42a_26 e :=
  conflict_iff _ _
example : tests check_59bcded3f42a_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第二十三条（节选）　移交档案时，应当将方志年鉴、资料汇编等档案开发利用成果一并移交。
分句条件义务
-/
def check_eba6ccc7c2d7_23 : Branch := ⟨.d, "移交档案时", "", "将方志年鉴、资料汇编等档案开发利用成果一并移交", ""⟩
theorem rule_eba6ccc7c2d7_23 (e) :
    evaluate check_eba6ccc7c2d7_23 e = .opposed ↔ Violated check_eba6ccc7c2d7_23 e :=
  conflict_iff _ _
example : tests check_eba6ccc7c2d7_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河北省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168856d1a304d
原文节选
第四十一条（节选）　没有约定的，应当征得档案所有者的同意。
分句条件义务
-/
def check_eba6ccc7c2d7_41 : Branch := ⟨.d, "没有约定的", "", "征得档案所有者的同意", ""⟩
theorem rule_eba6ccc7c2d7_41 (e) :
    evaluate check_eba6ccc7c2d7_41 e = .opposed ↔ Violated check_eba6ccc7c2d7_41 e :=
  conflict_iff _ _
example : tests check_eba6ccc7c2d7_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
