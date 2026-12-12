import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第三十条（节选）　根据县级人民代表大会常务委员会的决定，乡镇人民代表大会主席、副主席可以列席县级人民代表大会常务委员会会议。
可选议事与提交程序
-/
def check_337714c0de42_30 : Rule := ⟨"根据县级人民代表大会常务委员会的决定，乡镇人民代表大会主席、副主席", none, none, .convene, "列席", "县级人民代表大会常务委员会会议"⟩
theorem rule_337714c0de42_30 (e : Evidence) (c : Claim) :
    review check_337714c0de42_30 e c = .supported ↔ supported check_337714c0de42_30 e c :=
  supported_iff check_337714c0de42_30 e c
example : tests check_337714c0de42_30 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省人参产业条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e0378b01fe5
原文节选
第二十一条（节选）　用于产品加工的人参，可以按照国家有关规定，使用人参的根、茎、叶、花、果；
可选办理方式
-/
def check_2e4d9cf7473b_21 : Rule := ⟨"用于产品加工的人参，", none, some "按照国家有关规定", .method, "使用", "人参的根、茎、叶、花、果"⟩
theorem rule_2e4d9cf7473b_21 (e : Evidence) (c : Claim) :
    review check_2e4d9cf7473b_21 e c = .supported ↔ supported check_2e4d9cf7473b_21 e c :=
  supported_iff check_2e4d9cf7473b_21 e c
example : tests check_2e4d9cf7473b_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第二十八条（节选）　专门委员会会议由专门委员会主任委员召集并主持，主任委员因故不能出席会议时，可以委托副主任委员召集并主持。
可选委托、授权及邀请
-/
def check_3f7a809d3a08_28 : Rule := ⟨"专门委员会会议由专门委员会主任委员召集并主持，主任委员因故不能出席会议时，", none, none, .entrust, "委托", "副主任委员召集并主持"⟩
theorem rule_3f7a809d3a08_28 (e : Evidence) (c : Claim) :
    review check_3f7a809d3a08_28 e c = .supported ↔ supported check_3f7a809d3a08_28 e c :=
  supported_iff check_3f7a809d3a08_28 e c
example : tests check_3f7a809d3a08_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第二十六条（节选）　对列入常务委员会会议议程的议案，在审议中有重大问题需要进一步研究的，可以提出暂不付表决的建议，
可选申请及提议
-/
def check_896b435b3e96_26 : Rule := ⟨"对列入常务委员会会议议程的议案，在审议中有重大问题需要进一步研究的，", none, none, .request, "提出", "暂不付表决的建议"⟩
theorem rule_896b435b3e96_26 (e : Evidence) (c : Claim) :
    review check_896b435b3e96_26 e c = .supported ↔ supported check_896b435b3e96_26 e c :=
  supported_iff check_896b435b3e96_26 e c
example : tests check_896b435b3e96_26 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第二十七条（节选）　对列入常务委员会会议议程的地方性法规草案或者地方性法规修正草案，常务委员会会议审议后，如果多数组成人员认为法规草案或者法规修正草案比较成熟，可以决定交付常务委员会全体会议表决；
可选决策程序
-/
def check_896b435b3e96_27 : Rule := ⟨"对列入常务委员会会议议程的地方性法规草案或者地方性法规修正草案，常务委员会会议审议后，如果多数组成人员认为法规草案或者法规修正草案比较成熟，", none, none, .decision, "决定", "交付常务委员会全体会议表决"⟩
theorem rule_896b435b3e96_27 (e : Evidence) (c : Claim) :
    review check_896b435b3e96_27 e c = .supported ↔ supported check_896b435b3e96_27 e c :=
  supported_iff check_896b435b3e96_27 e c
example : tests check_896b435b3e96_27 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第三十六条（节选）　在常务委员会闭会期间，根据需要，可以听取省人民政府、省监察委员会、省高级人民法院、省人民检察院的专题工作汇报。
可选议事与提交程序
-/
def check_896b435b3e96_36 : Rule := ⟨"在常务委员会闭会期间，根据需要，", some "根据需要", none, .convene, "听取", "省人民政府、省监察委员会、省高级人民法院、省人民检察院的专题工作汇报"⟩
theorem rule_896b435b3e96_36 (e : Evidence) (c : Claim) :
    review check_896b435b3e96_36 e c = .supported ↔ supported check_896b435b3e96_36 e c :=
  supported_iff check_896b435b3e96_36 e c
example : tests check_896b435b3e96_36 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第九条（节选）　遇有特殊情况，经主任会议决定，可以调整列席人员的范围。
可选决策程序
-/
def check_f38deb8c9401_9 : Rule := ⟨"遇有特殊情况，经主任会议决定，", some "经主任会议决定", none, .decision, "调整", "列席人员的范围"⟩
theorem rule_f38deb8c9401_9 (e : Evidence) (c : Claim) :
    review check_f38deb8c9401_9 e c = .supported ↔ supported check_f38deb8c9401_9 e c :=
  supported_iff check_f38deb8c9401_9 e c
example : tests check_f38deb8c9401_9 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第十五条（节选）　常务委员会举行会议时，可以根据需要召开新闻发布会，
可选议事与提交程序
-/
def check_f38deb8c9401_15 : Rule := ⟨"常务委员会举行会议时，", none, some "根据需要", .convene, "召开", "新闻发布会"⟩
theorem rule_f38deb8c9401_15 (e : Evidence) (c : Claim) :
    review check_f38deb8c9401_15 e c = .supported ↔ supported check_f38deb8c9401_15 e c :=
  supported_iff check_f38deb8c9401_15 e c
example : tests check_f38deb8c9401_15 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第二十一条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_f38deb8c9401_21 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_f38deb8c9401_21 (e : Evidence) (c : Claim) :
    review check_f38deb8c9401_21 e c = .supported ↔ supported check_f38deb8c9401_21 e c :=
  supported_iff check_f38deb8c9401_21 e c
example : tests check_f38deb8c9401_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第三十八条（节选）　事先提出要求，经会议主持人同意，可以延长发言时间。
可选决策程序
-/
def check_f38deb8c9401_38 : Rule := ⟨"事先提出要求，经会议主持人同意，", some "经会议主持人同意", none, .decision, "延长", "发言时间"⟩
theorem rule_f38deb8c9401_38 (e : Evidence) (c : Claim) :
    review check_f38deb8c9401_38 e c = .supported ↔ supported check_f38deb8c9401_38 e c :=
  supported_iff check_f38deb8c9401_38 e c
example : tests check_f38deb8c9401_38 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第二十条（节选）　会议根据情况可以举行新闻发布会、记者会。
可选议事与提交程序
-/
def check_d63fdf5fb53d_20 : Rule := ⟨"会议根据情况", none, none, .convene, "举行", "新闻发布会、记者会"⟩
theorem rule_d63fdf5fb53d_20 (e : Evidence) (c : Claim) :
    review check_d63fdf5fb53d_20 e c = .supported ↔ supported check_d63fdf5fb53d_20 e c :=
  supported_iff check_d63fdf5fb53d_20 e c
example : tests check_d63fdf5fb53d_20 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第十一条（节选）　协商顾问可以参加协商，
可选议事与提交程序
-/
def check_044effc70ce4_11 : Rule := ⟨"协商顾问", none, none, .convene, "参加", "协商"⟩
theorem rule_044effc70ce4_11 (e : Evidence) (c : Claim) :
    review check_044effc70ce4_11 e c = .supported ↔ supported check_044effc70ce4_11 e c :=
  supported_iff check_044effc70ce4_11 e c
example : tests check_044effc70ce4_11 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第三十三条（节选）　乡镇（街道）、村（社区）便民服务中心（站）可以根据实际情况设置对企办事窗口，
可选组织及规划
-/
def check_f3f86511181f_33 : Rule := ⟨"乡镇（街道）、村（社区）便民服务中心（站）", none, some "根据实际情况", .organization, "设置", "对企办事窗口"⟩
theorem rule_f3f86511181f_33 (e : Evidence) (c : Claim) :
    review check_f3f86511181f_33 e c = .supported ↔ supported check_f3f86511181f_33 e c :=
  supported_iff check_f3f86511181f_33 e c
example : tests check_f3f86511181f_33 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第四十九条（节选）　其他担任领导职务的科技人员，是科技成果的主要完成人或者对科技成果转化作出重要贡献的，可以获得现金、股份或者出资比例等奖励和报酬。
可选办理方式
-/
def check_4624ad00a18e_49 : Rule := ⟨"其他担任领导职务的科技人员，是科技成果的主要完成人或者对科技成果转化作出重要贡献的，", none, none, .method, "获得", "现金、股份或者出资比例等奖励和报酬"⟩
theorem rule_4624ad00a18e_49 (e : Evidence) (c : Claim) :
    review check_4624ad00a18e_49 e c = .supported ↔ supported check_4624ad00a18e_49 e c :=
  supported_iff check_4624ad00a18e_49 e c
example : tests check_4624ad00a18e_49 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第十六条（节选）　县级人民政府交通运输主管部门和乡级人民政府，可以聘请技术人员和村民代表参与县道、乡道和村道建设质量的监督。
可选委托、授权及邀请
-/
def check_7a7bb120f123_16 : Rule := ⟨"县级人民政府交通运输主管部门和乡级人民政府，", none, none, .entrust, "聘请", "技术人员和村民代表参与县道、乡道和村道建设质量的监督"⟩
theorem rule_7a7bb120f123_16 (e : Evidence) (c : Claim) :
    review check_7a7bb120f123_16 e c = .supported ↔ supported check_7a7bb120f123_16 e c :=
  supported_iff check_7a7bb120f123_16 e c
example : tests check_7a7bb120f123_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第四十九条（节选）　危及公路正常使用的，可以采取临时安全措施，
可选办理方式
-/
def check_7a7bb120f123_49 : Rule := ⟨"危及公路正常使用的，", none, none, .method, "采取", "临时安全措施"⟩
theorem rule_7a7bb120f123_49 (e : Evidence) (c : Claim) :
    review check_7a7bb120f123_49 e c = .supported ↔ supported check_7a7bb120f123_49 e c :=
  supported_iff check_7a7bb120f123_49 e c
example : tests check_7a7bb120f123_49 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d899476df1048
原文节选
第五十七条（节选）　省人民政府及其有关部门支持保险机构开展种子生产保险和种子使用保险业务，可以通过补贴保险费等措施支持种业发展。
可选办理方式
-/
def check_77ac511e913e_57 : Rule := ⟨"省人民政府及其有关部门支持保险机构开展种子生产保险和种子使用保险业务，", none, none, .method, "通过", "补贴保险费等措施支持种业发展"⟩
theorem rule_77ac511e913e_57 (e : Evidence) (c : Claim) :
    review check_77ac511e913e_57 e c = .supported ↔ supported check_77ac511e913e_57 e c :=
  supported_iff check_77ac511e913e_57 e c
example : tests check_77ac511e913e_57 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第十八条（节选）　县级以上农村审计机构根据工作需要，可以委托具备资质的专业机构或者聘请具有相关专业知识的人员参加审计工作。
可选委托、授权及邀请
-/
def check_533c0384460f_18 : Rule := ⟨"县级以上农村审计机构根据工作需要，", none, none, .entrust, "委托", "具备资质的专业机构或者聘请具有相关专业知识的人员参加审计工作"⟩
theorem rule_533c0384460f_18 (e : Evidence) (c : Claim) :
    review check_533c0384460f_18 e c = .supported ↔ supported check_533c0384460f_18 e c :=
  supported_iff check_533c0384460f_18 e c
example : tests check_533c0384460f_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第四十八条（节选）　承包合同管理机关鉴证承包合同和仲裁承包合同纠纷可以收取鉴证费、仲裁费。
可选办理方式
-/
def check_4d9ebb1a4ac5_48 : Rule := ⟨"承包合同管理机关鉴证承包合同和仲裁承包合同纠纷", none, none, .method, "收取", "鉴证费、仲裁费"⟩
theorem rule_4d9ebb1a4ac5_48 (e : Evidence) (c : Claim) :
    review check_4d9ebb1a4ac5_48 e c = .supported ↔ supported check_4d9ebb1a4ac5_48 e c :=
  supported_iff check_4d9ebb1a4ac5_48 e c
example : tests check_4d9ebb1a4ac5_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第三十条（节选）　对规范性文件进行审查，备案审查工作机构、相关专工委可以要求制定机关书面说明有关情况或者补充有关材料，
可选申请及提议
-/
def check_cb0b626188a9_30 : Rule := ⟨"对规范性文件进行审查，备案审查工作机构、相关专工委", none, none, .request, "要求", "制定机关书面说明有关情况或者补充有关材料"⟩
theorem rule_cb0b626188a9_30 (e : Evidence) (c : Claim) :
    review check_cb0b626188a9_30 e c = .supported ↔ supported check_cb0b626188a9_30 e c :=
  supported_iff check_cb0b626188a9_30 e c
example : tests check_cb0b626188a9_30 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省各级人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff8081818996dd3d0189a0c9d04f0376
原文节选
第七条（节选）　法律、法规未明确规定的，人大常委会认为有必要，可以作出决议、决定。
可选决策程序
-/
def check_f34db8474072_7 : Rule := ⟨"法律、法规未明确规定的，人大常委会认为有必要，", none, none, .decision, "作出", "决议、决定"⟩
theorem rule_f34db8474072_7 (e : Evidence) (c : Claim) :
    review check_f34db8474072_7 e c = .supported ↔ supported check_f34db8474072_7 e c :=
  supported_iff check_f34db8474072_7 e c
example : tests check_f34db8474072_7 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省地方志工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6a5d42113900
原文节选
第十七条（节选）　鼓励单位和个人向方志馆和资料室提供地方文献、资料和实物，提供者可以获得适当报酬。
可选办理方式
-/
def check_c89f8631037f_17 : Rule := ⟨"鼓励单位和个人向方志馆和资料室提供地方文献、资料和实物，提供者", none, none, .method, "获得", "适当报酬"⟩
theorem rule_c89f8631037f_17 (e : Evidence) (c : Claim) :
    review check_c89f8631037f_17 e c = .supported ↔ supported check_c89f8631037f_17 e c :=
  supported_iff check_c89f8631037f_17 e c
example : tests check_c89f8631037f_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第十四条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_cd18224d19e5_14 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_cd18224d19e5_14 (e : Evidence) (c : Claim) :
    review check_cd18224d19e5_14 e c = .supported ↔ supported check_cd18224d19e5_14 e c :=
  supported_iff check_cd18224d19e5_14 e c
example : tests check_cd18224d19e5_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第十五条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的省人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_cd18224d19e5_15 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的省人民代表大会代表参加"⟩
theorem rule_cd18224d19e5_15 (e : Evidence) (c : Claim) :
    review check_cd18224d19e5_15 e c = .supported ↔ supported check_cd18224d19e5_15 e c :=
  supported_iff check_cd18224d19e5_15 e c
example : tests check_cd18224d19e5_15 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第二十条（节选）　列入省人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_cd18224d19e5_20 : Rule := ⟨"列入省人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_cd18224d19e5_20 (e : Evidence) (c : Claim) :
    review check_cd18224d19e5_20 e c = .supported ↔ supported check_cd18224d19e5_20 e c :=
  supported_iff check_cd18224d19e5_20 e c
example : tests check_cd18224d19e5_20 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第三十一条（节选）　法规案经常务委员会会议第一次审议后，主任会议认为有必要的，可以决定交有关的专门委员会进一步审议，
可选决策程序
-/
def check_cd18224d19e5_31 : Rule := ⟨"法规案经常务委员会会议第一次审议后，主任会议认为有必要的，", none, none, .decision, "决定", "交有关的专门委员会进一步审议"⟩
theorem rule_cd18224d19e5_31 (e : Evidence) (c : Claim) :
    review check_cd18224d19e5_31 e c = .supported ↔ supported check_cd18224d19e5_31 e c :=
  supported_iff check_cd18224d19e5_31 e c
example : tests check_cd18224d19e5_31 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第三十二条（节选）　常务委员会审议法规案时，根据需要，主任会议可以决定召开联组会议或者全体会议，
可选决策程序
-/
def check_cd18224d19e5_32 : Rule := ⟨"常务委员会审议法规案时，根据需要，主任会议", some "根据需要", none, .decision, "决定", "召开联组会议或者全体会议"⟩
theorem rule_cd18224d19e5_32 (e : Evidence) (c : Claim) :
    review check_cd18224d19e5_32 e c = .supported ↔ supported check_cd18224d19e5_32 e c :=
  supported_iff check_cd18224d19e5_32 e c
example : tests check_cd18224d19e5_32 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第四十三条（节选）　列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_cd18224d19e5_43 : Rule := ⟨"列入常务委员会会议审议的法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_cd18224d19e5_43 (e : Evidence) (c : Claim) :
    review check_cd18224d19e5_43 e c = .supported ↔ supported check_cd18224d19e5_43 e c :=
  supported_iff check_cd18224d19e5_43 e c
example : tests check_cd18224d19e5_43 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第四十五条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_cd18224d19e5_45 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_cd18224d19e5_45 (e : Evidence) (c : Claim) :
    review check_cd18224d19e5_45 e c = .supported ↔ supported check_cd18224d19e5_45 e c :=
  supported_iff check_cd18224d19e5_45 e c
example : tests check_cd18224d19e5_45 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第二十二条（节选）　市、县人民政府城乡规划主管部门和其他有关主管部门或者镇人民政府可以根据总体规划组织编制专项规划，
可选组织及规划
-/
def check_65f2c8c814b3_22 : Rule := ⟨"市、县人民政府城乡规划主管部门和其他有关主管部门或者镇人民政府", none, some "根据总体规划", .organization, "组织编制", "专项规划"⟩
theorem rule_65f2c8c814b3_22 (e : Evidence) (c : Claim) :
    review check_65f2c8c814b3_22 e c = .supported ↔ supported check_65f2c8c814b3_22 e c :=
  supported_iff check_65f2c8c814b3_22 e c
example : tests check_65f2c8c814b3_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de480e01bf5
原文节选
第三条（节选）　县级以上人民政府城市市容和环境卫生主管部门负责本行政区域内的城市市容和环境卫生管理，具体工作可以委托其所属的城市市容和环境卫生管理机构负责。
可选委托、授权及邀请
-/
def check_fc175734a1ee_3 : Rule := ⟨"县级以上人民政府城市市容和环境卫生主管部门负责本行政区域内的城市市容和环境卫生管理，具体工作", none, none, .entrust, "委托", "其所属的城市市容和环境卫生管理机构负责"⟩
theorem rule_fc175734a1ee_3 (e : Evidence) (c : Claim) :
    review check_fc175734a1ee_3 e c = .supported ↔ supported check_fc175734a1ee_3 e c :=
  supported_iff check_fc175734a1ee_3 e c
example : tests check_fc175734a1ee_3 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601841754c1f72cb7
原文节选
第三十七条（节选）　在严格控制重点大气污染物排放总量的前提下，按照有利于总量减少的原则，根据国家有关规定，可以实行重点大气污染物排污权交易。
可选办理方式
-/
def check_0ca52f429a69_37 : Rule := ⟨"在严格控制重点大气污染物排放总量的前提下，按照有利于总量减少的原则，根据国家有关规定，", none, none, .method, "实行", "重点大气污染物排污权交易"⟩
theorem rule_0ca52f429a69_37 (e : Evidence) (c : Claim) :
    review check_0ca52f429a69_37 e c = .supported ↔ supported check_0ca52f429a69_37 e c :=
  supported_iff check_0ca52f429a69_37 e c
example : tests check_0ca52f429a69_37 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add2017738cd39d242fb
原文节选
第三十四条（节选）　省宗教团体可以邀请以宗教教职人员身份来访的外国人在宗教活动场所讲经、讲道。
可选委托、授权及邀请
-/
def check_60fdad97aa85_34 : Rule := ⟨"省宗教团体", none, none, .entrust, "邀请", "以宗教教职人员身份来访的外国人在宗教活动场所讲经、讲道"⟩
theorem rule_60fdad97aa85_34 (e : Evidence) (c : Claim) :
    review check_60fdad97aa85_34 e c = .supported ↔ supported check_60fdad97aa85_34 e c :=
  supported_iff check_60fdad97aa85_34 e c
example : tests check_60fdad97aa85_34 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168500401150bc1
原文节选
第二十四条（节选）　发生自然灾害时，经县级以上人民政府批准，可以使用警报设施。
可选办理方式
-/
def check_1ad0fbf75278_24 : Rule := ⟨"发生自然灾害时，经县级以上人民政府批准，", some "经县级以上人民政府批准", none, .method, "使用", "警报设施"⟩
theorem rule_1ad0fbf75278_24 (e : Evidence) (c : Claim) :
    review check_1ad0fbf75278_24 e c = .supported ↔ supported check_1ad0fbf75278_24 e c :=
  supported_iff check_1ad0fbf75278_24 e c
example : tests check_1ad0fbf75278_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第八条（节选）　有关专门委员会审议代表议案，必要时，可以邀请提出议案的领衔代表参加，
可选委托、授权及邀请
-/
def check_1ff4c66268bc_8 : Rule := ⟨"有关专门委员会审议代表议案，必要时，", some "必要时", none, .entrust, "邀请", "提出议案的领衔代表参加"⟩
theorem rule_1ff4c66268bc_8 (e : Evidence) (c : Claim) :
    review check_1ff4c66268bc_8 e c = .supported ↔ supported check_1ff4c66268bc_8 e c :=
  supported_iff check_1ff4c66268bc_8 e c
example : tests check_1ff4c66268bc_8 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第十条（节选）　常务委员会听取和审议专项工作报告前，主任会议可以组织常务委员会组成人员、上级和本级人民代表大会代表，
可选组织及规划
-/
def check_8c311be551e7_10 : Rule := ⟨"常务委员会听取和审议专项工作报告前，主任会议", none, none, .organization, "组织", "常务委员会组成人员、上级和本级人民代表大会代表"⟩
theorem rule_8c311be551e7_10 (e : Evidence) (c : Claim) :
    review check_8c311be551e7_10 e c = .supported ↔ supported check_8c311be551e7_10 e c :=
  supported_iff check_8c311be551e7_10 e c
example : tests check_8c311be551e7_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第四十一条（节选）　主任会议认为必要时，可以决定将本级人民政府、人民法院或者人民检察院对审议意见研究处理情况的报告提请常务委员会会议审议，
可选决策程序
-/
def check_8c311be551e7_41 : Rule := ⟨"主任会议认为必要时，", none, none, .decision, "决定", "将本级人民政府、人民法院或者人民检察院对审议意见研究处理情况的报告提请常务委员会会议审议"⟩
theorem rule_8c311be551e7_41 (e : Evidence) (c : Claim) :
    review check_8c311be551e7_41 e c = .supported ↔ supported check_8c311be551e7_41 e c :=
  supported_iff check_8c311be551e7_41 e c
example : tests check_8c311be551e7_41 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第八条（节选）　企业职工较多的乡镇、街道可以建立基层工会的联合会；
可选组织及规划
-/
def check_bef7a32f49c4_8 : Rule := ⟨"企业职工较多的乡镇、街道", none, none, .organization, "建立", "基层工会的联合会"⟩
theorem rule_bef7a32f49c4_8 (e : Evidence) (c : Claim) :
    review check_bef7a32f49c4_8 e c = .supported ↔ supported check_bef7a32f49c4_8 e c :=
  supported_iff check_bef7a32f49c4_8 e c
example : tests check_bef7a32f49c4_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第十六条（节选）　工会代表职工与企业、实行企业化管理的事业单位、社会组织进行平等协商，依法签订集体合同，在协商一致基础上，可以签订劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同。
可选办理方式
-/
def check_bef7a32f49c4_16 : Rule := ⟨"工会代表职工与企业、实行企业化管理的事业单位、社会组织进行平等协商，依法签订集体合同，在协商一致基础上，", none, none, .method, "签订", "劳动安全卫生、女职工权益保护、工资调整机制等专项集体合同"⟩
theorem rule_bef7a32f49c4_16 (e : Evidence) (c : Claim) :
    review check_bef7a32f49c4_16 e c = .supported ↔ supported check_bef7a32f49c4_16 e c :=
  supported_iff check_bef7a32f49c4_16 e c
example : tests check_bef7a32f49c4_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177394a59d143b7
原文节选
第七条（节选）　村民委员会由主任、副主任和委员共三、五或者七人组成，其具体职位数，乡、民族乡、镇的人民政府可以根据各村实际情况提出建议，
可选申请及提议
-/
def check_0b03233960e6_7 : Rule := ⟨"村民委员会由主任、副主任和委员共三、五或者七人组成，其具体职位数，乡、民族乡、镇的人民政府", none, some "根据各村实际情况", .request, "提出", "建议"⟩
theorem rule_0b03233960e6_7 (e : Evidence) (c : Claim) :
    review check_0b03233960e6_7 e c = .supported ↔ supported check_0b03233960e6_7 e c :=
  supported_iff check_0b03233960e6_7 e c
example : tests check_0b03233960e6_7 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4963b13a2
原文节选
第十三条（节选）　各行业根据需要可以建立志愿者联合会，
可选组织及规划
-/
def check_00447b73b3b8_13 : Rule := ⟨"各行业根据需要", none, none, .organization, "建立", "志愿者联合会"⟩
theorem rule_00447b73b3b8_13 (e : Evidence) (c : Claim) :
    review check_00447b73b3b8_13 e c = .supported ↔ supported check_00447b73b3b8_13 e c :=
  supported_iff check_00447b73b3b8_13 e c
example : tests check_00447b73b3b8_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第三十二条（节选）　法人或者其他组织的工作人员在完成本职工作和不侵犯所在单位技术权益及经济利益的前提下，可以利用自己的技术和相关知识在业余时间进行技术开发、技术咨询和技术服务，
可选办理方式
-/
def check_aa89eb196cb2_32 : Rule := ⟨"法人或者其他组织的工作人员在完成本职工作和不侵犯所在单位技术权益及经济利益的前提下，", none, none, .method, "利用", "自己的技术和相关知识在业余时间进行技术开发、技术咨询和技术服务"⟩
theorem rule_aa89eb196cb2_32 (e : Evidence) (c : Claim) :
    review check_aa89eb196cb2_32 e c = .supported ↔ supported check_aa89eb196cb2_32 e c :=
  supported_iff check_aa89eb196cb2_32 e c
example : tests check_aa89eb196cb2_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017738d85273591c
原文节选
第二十五条（节选）　村民小组距离选举大会会场较远的，经村民代表会议决定，可以设立投票站。
可选组织及规划
-/
def check_7844bf58a150_25 : Rule := ⟨"村民小组距离选举大会会场较远的，经村民代表会议决定，", some "经村民代表会议决定", none, .organization, "设立", "投票站"⟩
theorem rule_7844bf58a150_25 (e : Evidence) (c : Claim) :
    review check_7844bf58a150_25 e c = .supported ↔ supported check_7844bf58a150_25 e c :=
  supported_iff check_7844bf58a150_25 e c
example : tests check_7844bf58a150_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省林地保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69dcf4ab38b8
原文节选
第十一条（节选）　国家所有和集体所有的林地，可以依法确定由单位或者个人从事林业生产经营活动。
可选决策程序
-/
def check_ab302f4a14e9_11 : Rule := ⟨"国家所有和集体所有的林地，", none, some "依法", .decision, "确定", "由单位或者个人从事林业生产经营活动"⟩
theorem rule_ab302f4a14e9_11 (e : Evidence) (c : Claim) :
    review check_ab302f4a14e9_11 e c = .supported ↔ supported check_ab302f4a14e9_11 e c :=
  supported_iff check_ab302f4a14e9_11 e c
example : tests check_ab302f4a14e9_11 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省林木种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de626061c03
原文节选
第三十五条（节选）　县级以上人民政府林业和草原主管部门所属的综合执法机构或者受其委托的林木种子管理机构，可以开展林木种子执法相关工作。
可选组织及规划
-/
def check_5ef15016643f_35 : Rule := ⟨"县级以上人民政府林业和草原主管部门所属的综合执法机构或者受其委托的林木种子管理机构，", none, none, .organization, "开展", "林木种子执法相关工作"⟩
theorem rule_5ef15016643f_35 (e : Evidence) (c : Claim) :
    review check_5ef15016643f_35 e c = .supported ↔ supported check_5ef15016643f_35 e c :=
  supported_iff check_5ef15016643f_35 e c
example : tests check_5ef15016643f_35 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第十三条（节选）　为满足本行政区域自然条件、风俗习惯等特殊技术要求，省人民政府标准化主管部门和经其批准的市（州）人民政府标准化主管部门，可以制定地方标准。
可选组织及规划
-/
def check_ba6f621dd53e_13 : Rule := ⟨"为满足本行政区域自然条件、风俗习惯等特殊技术要求，省人民政府标准化主管部门和经其批准的市（州）人民政府标准化主管部门，", none, none, .organization, "制定", "地方标准"⟩
theorem rule_ba6f621dd53e_13 (e : Evidence) (c : Claim) :
    review check_ba6f621dd53e_13 e c = .supported ↔ supported check_ba6f621dd53e_13 e c :=
  supported_iff check_ba6f621dd53e_13 e c
example : tests check_ba6f621dd53e_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d2f77a36b8a
原文节选
第十六条（节选）　省、市（州）人民政府可以设立专项资金或者统筹利用现有相关专项资金，
可选组织及规划
-/
def check_18a634f3a76b_16 : Rule := ⟨"省、市（州）人民政府", none, none, .organization, "设立", "专项资金或者统筹利用现有相关专项资金"⟩
theorem rule_18a634f3a76b_16 (e : Evidence) (c : Claim) :
    review check_18a634f3a76b_16 e c = .supported ↔ supported check_18a634f3a76b_16 e c :=
  supported_iff check_18a634f3a76b_16 e c
example : tests check_18a634f3a76b_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d4fa7626e8c
原文节选
第二十八条（节选）　红十字会可以依法进行募捐活动。
可选办理方式
-/
def check_bdbe34b4f9a2_28 : Rule := ⟨"红十字会", none, some "依法", .method, "进行", "募捐活动"⟩
theorem rule_bdbe34b4f9a2_28 (e : Evidence) (c : Claim) :
    review check_bdbe34b4f9a2_28 e c = .supported ↔ supported check_bdbe34b4f9a2_28 e c :=
  supported_iff check_bdbe34b4f9a2_28 e c
example : tests check_bdbe34b4f9a2_28 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第二十四条（节选）　县级以上人民政府可以通过政府投入、企业支持、社会捐助等多种方式筹措资金支持校企合作，
可选办理方式
-/
def check_0cf2fb8e93ea_24 : Rule := ⟨"县级以上人民政府", none, none, .method, "通过", "政府投入、企业支持、社会捐助等多种方式筹措资金支持校企合作"⟩
theorem rule_0cf2fb8e93ea_24 (e : Evidence) (c : Claim) :
    review check_0cf2fb8e93ea_24 e c = .supported ↔ supported check_0cf2fb8e93ea_24 e c :=
  supported_iff check_0cf2fb8e93ea_24 e c
example : tests check_0cf2fb8e93ea_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6a8ea50e04bf
原文节选
第二十六条（节选）　公办学校可以建立生产性实习实训基地，
可选组织及规划
-/
def check_0cf2fb8e93ea_26 : Rule := ⟨"公办学校", none, none, .organization, "建立", "生产性实习实训基地"⟩
theorem rule_0cf2fb8e93ea_26 (e : Evidence) (c : Claim) :
    review check_0cf2fb8e93ea_26 e c = .supported ↔ supported check_0cf2fb8e93ea_26 e c :=
  supported_iff check_0cf2fb8e93ea_26 e c
example : tests check_0cf2fb8e93ea_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第二十条（节选）　职业学校和职业培训机构的举办者可以采取多种方式依法筹集发展职业教育的经费。
可选办理方式
-/
def check_828c7e744b38_20 : Rule := ⟨"职业学校和职业培训机构的举办者", none, none, .method, "采取", "多种方式依法筹集发展职业教育的经费"⟩
theorem rule_828c7e744b38_20 (e : Evidence) (c : Claim) :
    review check_828c7e744b38_20 e c = .supported ↔ supported check_828c7e744b38_20 e c :=
  supported_iff check_828c7e744b38_20 e c
example : tests check_828c7e744b38_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省职业教育若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e528a2242c
原文节选
第三十二条（节选）　职业学校的专业课教师及实习指导教师可以参加专业技术职称评定。
可选议事与提交程序
-/
def check_828c7e744b38_32 : Rule := ⟨"职业学校的专业课教师及实习指导教师", none, none, .convene, "参加", "专业技术职称评定"⟩
theorem rule_828c7e744b38_32 (e : Evidence) (c : Claim) :
    review check_828c7e744b38_32 e c = .supported ↔ supported check_828c7e744b38_32 e c :=
  supported_iff check_828c7e744b38_32 e c
example : tests check_828c7e744b38_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第二十五条（节选）　对专业性、技术性问题需要鉴定的，当事人可以自行委托鉴定机构进行鉴定，
可选委托、授权及邀请
-/
def check_f7e7571aa064_25 : Rule := ⟨"对专业性、技术性问题需要鉴定的，当事人", none, some "自行", .entrust, "委托", "鉴定机构进行鉴定"⟩
theorem rule_f7e7571aa064_25 (e : Evidence) (c : Claim) :
    review check_f7e7571aa064_25 e c = .supported ↔ supported check_f7e7571aa064_25 e c :=
  supported_iff check_f7e7571aa064_25 e c
example : tests check_f7e7571aa064_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省行政复议条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f5d147ed8
原文节选
第三十三条（节选）　公民、法人或者其他组织认为行政机关的具体行政行为所依据的规范性文件不合法，在对具体行政行为申请行政复议时，可以一并提出对该规范性文件的审查申请。
可选申请及提议
-/
def check_f7e7571aa064_33 : Rule := ⟨"公民、法人或者其他组织认为行政机关的具体行政行为所依据的规范性文件不合法，在对具体行政行为申请行政复议时，", none, some "一并", .request, "提出", "对该规范性文件的审查申请"⟩
theorem rule_f7e7571aa064_33 (e : Evidence) (c : Claim) :
    review check_f7e7571aa064_33 e c = .supported ↔ supported check_f7e7571aa064_33 e c :=
  supported_iff check_f7e7571aa064_33 e c
example : tests check_f7e7571aa064_33 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省集体林业管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c69e065b538cd
原文节选
第十三条（节选）　经营林地的单位和个人在不改变林地用途、不破坏森林资源的情况下，可以利用林地开展林药、林果、林草、林粮间作和进行野生动物的养殖，
可选办理方式
-/
def check_97747815740f_13 : Rule := ⟨"经营林地的单位和个人在不改变林地用途、不破坏森林资源的情况下，", none, none, .method, "利用", "林地开展林药、林果、林草、林粮间作和进行野生动物的养殖"⟩
theorem rule_97747815740f_13 (e : Evidence) (c : Claim) :
    review check_97747815740f_13 e c = .supported ↔ supported check_97747815740f_13 e c :=
  supported_iff check_97747815740f_13 e c
example : tests check_97747815740f_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第五十六条（节选）　必要时，本级人民代表大会常务委员会可以开展专题询问或者组织特定问题调查。
可选组织及规划
-/
def check_18f635aab24a_56 : Rule := ⟨"必要时，本级人民代表大会常务委员会", some "必要时", none, .organization, "开展", "专题询问或者组织特定问题调查"⟩
theorem rule_18f635aab24a_56 (e : Evidence) (c : Claim) :
    review check_18f635aab24a_56 e c = .supported ↔ supported check_18f635aab24a_56 e c :=
  supported_iff check_18f635aab24a_56 e c
example : tests check_18f635aab24a_56 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《吉林省黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15d7e2994743d
原文节选
第五十四条（节选）　对破坏黑土地资源环境、损害社会公共利益的行为，检察机关和符合条件的社会组织可以依照有关法律规定提起公益诉讼。
可选申请及提议
-/
def check_39b7b0810824_54 : Rule := ⟨"对破坏黑土地资源环境、损害社会公共利益的行为，检察机关和符合条件的社会组织", none, some "依照有关法律规定", .request, "提起", "公益诉讼"⟩
theorem rule_39b7b0810824_54 (e : Evidence) (c : Claim) :
    review check_39b7b0810824_54 e c = .supported ↔ supported check_39b7b0810824_54 e c :=
  supported_iff check_39b7b0810824_54 e c
example : tests check_39b7b0810824_54 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
