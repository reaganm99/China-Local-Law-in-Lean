import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第十条（节选）　乡镇人民代表大会召开会议期间，可以设立议案审查委员会、预算审查委员会，在主席团的领导下开展工作，提出审查意见。
许可条件与完整事项
-/
def check_337714c0de42_10 : Rule := ⟨.may, some "乡镇人民代表大会召开会议期间", none, .none, "设立议案审查委员会、预算审查委员会，在主席团的领导下开展工作，提出审查意见"⟩
theorem rule_337714c0de42_10 (e : Evidence) :
    review check_337714c0de42_10 e = .allowed ↔ established check_337714c0de42_10 e :=
  established_iff check_337714c0de42_10 e
example : tests check_337714c0de42_10 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818996d8fa0189a0cbfbd20fac
原文节选
第二十六条（节选）　主席因特殊原因不能履行职责时，可以由副主席代理工作。
许可条件与完整事项
-/
def check_337714c0de42_26 : Rule := ⟨.may, some "主席因特殊原因不能履行职责时", none, .none, "由副主席代理工作"⟩
theorem rule_337714c0de42_26 (e : Evidence) :
    review check_337714c0de42_26 e = .allowed ↔ established check_337714c0de42_26 e :=
  established_iff check_337714c0de42_26 e
example : tests check_337714c0de42_26 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省乡镇和街道综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81feafe11a0a
原文节选
第三十九条（节选）　乡镇人民政府和街道办事处可以根据综合行政执法的需要，按照规定程序和权限合理配置行政执法辅助人员。
许可条件与依据
-/
def check_d04c90d55be5_39 : Rule := ⟨.may, none, some "乡镇人民政府和街道办事处", .basis "根据综合行政执法的需要", "按照规定程序和权限合理配置行政执法辅助人员"⟩
theorem rule_d04c90d55be5_39 (e : Evidence) :
    review check_d04c90d55be5_39 e = .allowed ↔ established check_d04c90d55be5_39 e :=
  established_iff check_d04c90d55be5_39 e
example : tests check_d04c90d55be5_39 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198eabdefa74129
原文节选
第十一条（节选）　专门委员会中不是常务委员会委员的组成人员可以列席省人民代表大会常务委员会会议，发表意见。
许可条件与完整事项
-/
def check_3f7a809d3a08_11 : Rule := ⟨.may, none, some "专门委员会中不是常务委员会委员的组成人员", .none, "列席省人民代表大会常务委员会会议，发表意见"⟩
theorem rule_3f7a809d3a08_11 (e : Evidence) :
    review check_3f7a809d3a08_11 e = .allowed ↔ established check_3f7a809d3a08_11 e :=
  established_iff check_3f7a809d3a08_11 e
example : tests check_3f7a809d3a08_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省人民代表大会常务委员会主任会议工作规则》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a2bee08b33950
原文节选
第二十二条（节选）　在省人民代表大会闭会期间，可以提出任免专门委员会的个别副主任委员和部分委员人选名单草案，提请常务委员会会议通过。
许可条件与完整事项
-/
def check_896b435b3e96_22 : Rule := ⟨.may, some "在省人民代表大会闭会期间", none, .none, "提出任免专门委员会的个别副主任委员和部分委员人选名单草案，提请常务委员会会议通过"⟩
theorem rule_896b435b3e96_22 (e : Evidence) :
    review check_896b435b3e96_22 e = .allowed ↔ established check_896b435b3e96_22 e :=
  established_iff check_896b435b3e96_22 e
example : tests check_896b435b3e96_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2becf2b53e5e
原文节选
第十九条（节选）　主任会议根据工作需要，可以委托常务委员会办事机构、工作机构代主任会议拟订议案草案，并向常务委员会会议作说明。
许可条件与完整事项
-/
def check_f38deb8c9401_19 : Rule := ⟨.may, some "主任会议根据工作需要", none, .none, "委托常务委员会办事机构、工作机构代主任会议拟订议案草案，并向常务委员会会议作说明"⟩
theorem rule_f38deb8c9401_19 (e : Evidence) :
    review check_f38deb8c9401_19 e = .allowed ↔ established check_f38deb8c9401_19 e :=
  established_iff check_f38deb8c9401_19 e
example : tests check_f38deb8c9401_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第九条（节选）　代表团可以分设若干代表小组。
许可条件与完整事项
-/
def check_d63fdf5fb53d_9 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组"⟩
theorem rule_d63fdf5fb53d_9 (e : Evidence) :
    review check_d63fdf5fb53d_9 e = .allowed ↔ established check_d63fdf5fb53d_9 e :=
  established_iff check_d63fdf5fb53d_9 e
example : tests check_d63fdf5fb53d_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第十六条（节选）　主席团可以召开大会全体会议进行大会发言，就各项议案、报告和其他议题发表意见。
许可条件与完整事项
-/
def check_d63fdf5fb53d_16 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就各项议案、报告和其他议题发表意见"⟩
theorem rule_d63fdf5fb53d_16 (e : Evidence) :
    review check_d63fdf5fb53d_16 e = .allowed ↔ established check_d63fdf5fb53d_16 e :=
  established_iff check_d63fdf5fb53d_16 e
example : tests check_d63fdf5fb53d_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabdb536617e
原文节选
第十七条（节选）　主席团会议可以对会议日程作必要的调整。
许可条件与完整事项
-/
def check_d63fdf5fb53d_17 : Rule := ⟨.may, none, some "主席团会议", .none, "对会议日程作必要的调整"⟩
theorem rule_d63fdf5fb53d_17 (e : Evidence) :
    review check_d63fdf5fb53d_17 e = .allowed ↔ established check_d63fdf5fb53d_17 e :=
  established_iff check_d63fdf5fb53d_17 e
example : tests check_d63fdf5fb53d_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c148ac9e0569
原文节选
第四十三条（节选）　尚未组建区域性、行业性工会的，可以由上一级工会代行协商。
许可条件与完整事项
-/
def check_044effc70ce4_43 : Rule := ⟨.may, some "尚未组建区域性、行业性工会的", none, .none, "由上一级工会代行协商"⟩
theorem rule_044effc70ce4_43 (e : Evidence) :
    review check_044effc70ce4_43 e = .allowed ↔ established check_044effc70ce4_43 e :=
  established_iff check_044effc70ce4_43 e
example : tests check_044effc70ce4_43 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第九十四条（节选）　县级以上人民代表大会常务委员会可以采取听取和审议专项工作报告、执法检查、规范性文件备案审查、询问、质询、代表视察等方式，加强营商环境监督。
许可条件与方式
-/
def check_f3f86511181f_94 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", .method "采取听取和审议专项工作报告、执法检查、规范性文件备案审查、询问、质询、代表视察等方式", "加强营商环境监督"⟩
theorem rule_f3f86511181f_94 (e : Evidence) :
    review check_f3f86511181f_94 e = .allowed ↔ established check_f3f86511181f_94 e :=
  established_iff check_f3f86511181f_94 e
example : tests check_f3f86511181f_94 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6e09d7952097
原文节选
第九十五条（节选）　县级以上人民政府及其营商环境建设主管部门可以聘请人大代表、政协委员、民主党派成员、企业代表、媒体记者、行业协会负责人、商会负责人和群众代表，担任营商环境监督员，对营商环境进行监督。
许可条件与完整事项
-/
def check_f3f86511181f_95 : Rule := ⟨.may, none, some "县级以上人民政府及其营商环境建设主管部门", .none, "聘请人大代表、政协委员、民主党派成员、企业代表、媒体记者、行业协会负责人、商会负责人和群众代表，担任营商环境监督员，对营商环境进行监督"⟩
theorem rule_f3f86511181f_95 (e : Evidence) :
    review check_f3f86511181f_95 e = .allowed ↔ established check_f3f86511181f_95 e :=
  established_iff check_f3f86511181f_95 e
example : tests check_f3f86511181f_95 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第十七条（节选）　政策性金融机构可以与商业银行、贷款担保机构建立合作机制，采取投贷联动等多种形式，为中小企业提供金融服务。
许可条件与完整事项
-/
def check_29f2b5dcb97a_17 : Rule := ⟨.may, none, some "政策性金融机构", .none, "与商业银行、贷款担保机构建立合作机制，采取投贷联动等多种形式，为中小企业提供金融服务"⟩
theorem rule_29f2b5dcb97a_17 (e : Evidence) :
    review check_29f2b5dcb97a_17 e = .allowed ↔ established check_29f2b5dcb97a_17 e :=
  established_iff check_29f2b5dcb97a_17 e
example : tests check_29f2b5dcb97a_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282968796c3f
原文节选
第五十二条（节选）　中小企业有权要求拖欠方支付拖欠款，并要求对拖欠造成的损失进行赔偿。
行使条件与完整事项
-/
def check_29f2b5dcb97a_52 : Rule := ⟨.right, none, some "中小企业", .none, "要求拖欠方支付拖欠款，并要求对拖欠造成的损失进行赔偿"⟩
theorem rule_29f2b5dcb97a_52 (e : Evidence) :
    review check_29f2b5dcb97a_52 e = .entitled ↔ established check_29f2b5dcb97a_52 e :=
  established_iff check_29f2b5dcb97a_52 e
example : tests check_29f2b5dcb97a_52 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《吉林省促进科技企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f2ed4632d2
原文节选
第十四条（节选）　各级人民政府可以根据本地实际情况，制定扶持科技企业发展的相关政策。
许可条件与依据
-/
def check_8abb7fa66e9d_14 : Rule := ⟨.may, none, some "各级人民政府", .basis "根据本地实际情况", "制定扶持科技企业发展的相关政策"⟩
theorem rule_8abb7fa66e9d_14 (e : Evidence) :
    review check_8abb7fa66e9d_14 e = .allowed ↔ established check_8abb7fa66e9d_14 e :=
  established_iff check_8abb7fa66e9d_14 e
example : tests check_8abb7fa66e9d_14 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第八条（节选）　县级以上人民政府可以按照国家和省有关规定，对在科技成果转化活动中做出重要贡献的单位、个人给予表彰奖励。
许可条件与依据
-/
def check_4624ad00a18e_8 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "按照国家和省有关规定", "对在科技成果转化活动中做出重要贡献的单位、个人给予表彰奖励"⟩
theorem rule_4624ad00a18e_8 (e : Evidence) :
    review check_4624ad00a18e_8 e = .allowed ↔ established check_4624ad00a18e_8 e :=
  established_iff check_4624ad00a18e_8 e
example : tests check_4624ad00a18e_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881f2e2a6f5df9
原文节选
第三十五条（节选）　县级以上人民政府可以通过风险补偿、贷款贴息等方式，鼓励和支持银行业金融机构开展知识产权质押贷款等金融业务，为科技成果转化提供金融支持。
许可条件与方式
-/
def check_4624ad00a18e_35 : Rule := ⟨.may, none, some "县级以上人民政府", .method "通过风险补偿、贷款贴息等方式", "鼓励和支持银行业金融机构开展知识产权质押贷款等金融业务，为科技成果转化提供金融支持"⟩
theorem rule_4624ad00a18e_35 (e : Evidence) :
    review check_4624ad00a18e_35 e = .allowed ↔ established check_4624ad00a18e_35 e :=
  established_iff check_4624ad00a18e_35 e
example : tests check_4624ad00a18e_35 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省公民旁听省人大常委会会议办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabc4f6f6163
原文节选
第四条（节选）　公民可以根据公布的旁听事项，在规定的时间内向省人大常委会办公厅提出旁听申请。
许可条件与完整事项
-/
def check_e500dd9fbc16_4 : Rule := ⟨.may, none, some "公民", .none, "根据公布的旁听事项，在规定的时间内向省人大常委会办公厅提出旁听申请"⟩
theorem rule_e500dd9fbc16_4 (e : Evidence) :
    review check_e500dd9fbc16_4 e = .allowed ↔ established check_e500dd9fbc16_4 e :=
  established_iff check_e500dd9fbc16_4 e
example : tests check_e500dd9fbc16_4 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省公民旁听省人大常委会会议办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eabc4f6f6163
原文节选
第五条（节选）　省人大各专门委员会、常委会各办事机构和工作机构可以根据需要，邀请有关国家机关、群团组织、企业事业单位和基层组织的人员旁听会议。
许可条件与完整事项
-/
def check_e500dd9fbc16_5 : Rule := ⟨.may, none, some "省人大各专门委员会、常委会各办事机构和工作机构", .none, "根据需要，邀请有关国家机关、群团组织、企业事业单位和基层组织的人员旁听会议"⟩
theorem rule_e500dd9fbc16_5 (e : Evidence) :
    review check_e500dd9fbc16_5 e = .allowed ↔ established check_e500dd9fbc16_5 e :=
  established_iff check_e500dd9fbc16_5 e
example : tests check_e500dd9fbc16_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省公路条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fe00eb742e9
原文节选
第二十七条（节选）　乡级人民政府可以采取建立群众性和专业性养护相结合的方式，对乡道、村道进行养护。
许可条件与方式
-/
def check_7a7bb120f123_27 : Rule := ⟨.may, none, some "乡级人民政府", .method "采取建立群众性和专业性养护相结合的方式", "对乡道、村道进行养护"⟩
theorem rule_7a7bb120f123_27 (e : Evidence) :
    review check_7a7bb120f123_27 e = .allowed ↔ established check_7a7bb120f123_27 e :=
  established_iff check_7a7bb120f123_27 e
example : tests check_7a7bb120f123_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第十五条（节选）　农村审计机构可以对非村民委员会成员的农村集体经济组织负责人、行使农村集体经济组织及村民委员会财务审批权的人员，进行任期和离任经济责任审计。
许可条件与完整事项
-/
def check_533c0384460f_15 : Rule := ⟨.may, none, some "农村审计机构", .none, "对非村民委员会成员的农村集体经济组织负责人、行使农村集体经济组织及村民委员会财务审批权的人员，进行任期和离任经济责任审计"⟩
theorem rule_533c0384460f_15 (e : Evidence) :
    review check_533c0384460f_15 e = .allowed ↔ established check_533c0384460f_15 e :=
  established_iff check_533c0384460f_15 e
example : tests check_533c0384460f_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省农村审计条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319e1dd215aa
原文节选
第十六条（节选）　农村审计机构可以对接受专项扶持资金的农民专业合作社，就扶持资金的使用情况进行专项审计。
许可条件与完整事项
-/
def check_533c0384460f_16 : Rule := ⟨.may, none, some "农村审计机构", .none, "对接受专项扶持资金的农民专业合作社，就扶持资金的使用情况进行专项审计"⟩
theorem rule_533c0384460f_16 (e : Evidence) :
    review check_533c0384460f_16 e = .allowed ↔ established check_533c0384460f_16 e :=
  established_iff check_533c0384460f_16 e
example : tests check_533c0384460f_16 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2ffe121ff
原文节选
第四十三条（节选）　项目主管部门根据需要，可以进行复验和抽检。
许可条件与完整事项
-/
def check_60469e0e59da_43 : Rule := ⟨.may, some "项目主管部门根据需要", none, .none, "进行复验和抽检"⟩
theorem rule_60469e0e59da_43 (e : Evidence) :
    review check_60469e0e59da_43 e = .allowed ↔ established check_60469e0e59da_43 e :=
  established_iff check_60469e0e59da_43 e
example : tests check_60469e0e59da_43 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省农村集体经济组织承包合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2e96e21e4
原文节选
第八条（节选）　该组织自行组织发包有困难的，可以由上级组织或乡（镇）承包合同管理机构协助其组织发包。
许可条件与完整事项
-/
def check_4d9ebb1a4ac5_8 : Rule := ⟨.may, some "该组织自行组织发包有困难的", none, .none, "由上级组织或乡（镇）承包合同管理机构协助其组织发包"⟩
theorem rule_4d9ebb1a4ac5_8 (e : Evidence) :
    review check_4d9ebb1a4ac5_8 e = .allowed ↔ established check_4d9ebb1a4ac5_8 e :=
  established_iff check_4d9ebb1a4ac5_8 e
example : tests check_4d9ebb1a4ac5_8 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f61ffdc6fde
原文节选
第十二条（节选）　上级劳动保障主管部门根据工作需要，可以调查处理下级劳动保障主管部门管辖的案件。
许可条件与完整事项
-/
def check_83574a9fca6b_12 : Rule := ⟨.may, some "上级劳动保障主管部门根据工作需要", none, .none, "调查处理下级劳动保障主管部门管辖的案件"⟩
theorem rule_83574a9fca6b_12 (e : Evidence) :
    review check_83574a9fca6b_12 e = .allowed ↔ established check_83574a9fca6b_12 e :=
  established_iff check_83574a9fca6b_12 e
example : tests check_83574a9fca6b_12 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0137129f7156e
原文节选
第四十二条（节选）　历史建筑保护责任人可以在确保建筑安全、保持原有外观风貌和典型构件的基础上，按照国家有关规定报请批准后，通过加建、改建和添加设施等方式使历史建筑适应现代生活需要。
许可条件与完整事项
-/
def check_cb72b751a051_42 : Rule := ⟨.may, none, some "历史建筑保护责任人", .none, "在确保建筑安全、保持原有外观风貌和典型构件的基础上，按照国家有关规定报请批准后，通过加建、改建和添加设施等方式使历史建筑适应现代生活需要"⟩
theorem rule_cb72b751a051_42 (e : Evidence) :
    review check_cb72b751a051_42 e = .allowed ↔ established check_cb72b751a051_42 e :=
  established_iff check_cb72b751a051_42 e
example : tests check_cb72b751a051_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017452590e600d71
原文节选
第二十四条（节选）　人民调解组织对自愿达成调解协议的，可以制作调解协议书，做好调查记录、调解笔录以及归档工作。
许可条件与完整事项
-/
def check_11c9488d5318_24 : Rule := ⟨.may, some "人民调解组织对自愿达成调解协议的", none, .none, "制作调解协议书，做好调查记录、调解笔录以及归档工作"⟩
theorem rule_11c9488d5318_24 (e : Evidence) :
    review check_11c9488d5318_24 e = .allowed ↔ established check_11c9488d5318_24 e :=
  established_iff check_11c9488d5318_24 e
example : tests check_11c9488d5318_24 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第二十二条（节选）　根据工作需要，可以对规范性文件进行联合审查。
许可条件与完整事项
-/
def check_cb0b626188a9_22 : Rule := ⟨.may, some "根据工作需要", none, .none, "对规范性文件进行联合审查"⟩
theorem rule_cb0b626188a9_22 (e : Evidence) :
    review check_cb0b626188a9_22 e = .allowed ↔ established check_cb0b626188a9_22 e :=
  established_iff check_cb0b626188a9_22 e
example : tests check_cb0b626188a9_22 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190c8859c534c34
原文节选
第四十三条（节选）　人大常委会可以采取召开备案审查工作会议、举办备案审查工作培训、开展备案审查案例交流和理论研究等形式，定期研究和部署备案审查工作，加强工作联系和指导。
许可条件与方式
-/
def check_cb0b626188a9_43 : Rule := ⟨.may, none, some "人大常委会", .method "采取召开备案审查工作会议、举办备案审查工作培训、开展备案审查案例交流和理论研究等形式", "定期研究和部署备案审查工作，加强工作联系和指导"⟩
theorem rule_cb0b626188a9_43 (e : Evidence) :
    review check_cb0b626188a9_43 e = .allowed ↔ established check_cb0b626188a9_43 e :=
  established_iff check_cb0b626188a9_43 e
example : tests check_cb0b626188a9_43 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018600a3d75e0db5
原文节选
第四十二条（节选）　县级以上人民政府可以根据国家规定编制土地储备规划和计划，实施土地储备。
许可条件与依据
-/
def check_818527fe48c0_42 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据国家规定编制土地储备规划和计划", "实施土地储备"⟩
theorem rule_818527fe48c0_42 (e : Evidence) :
    review check_818527fe48c0_42 e = .allowed ↔ established check_818527fe48c0_42 e :=
  established_iff check_818527fe48c0_42 e
example : tests check_818527fe48c0_42 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第三十四条（节选）　有关的专门委员会审议法规案时，可以邀请其他专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_cd18224d19e5_34 : Rule := ⟨.may, some "有关的专门委员会审议法规案时", none, .none, "邀请其他专门委员会的成员列席会议，发表意见"⟩
theorem rule_cd18224d19e5_34 (e : Evidence) :
    review check_cd18224d19e5_34 e = .allowed ↔ established check_cd18224d19e5_34 e :=
  established_iff check_cd18224d19e5_34 e
example : tests check_cd18224d19e5_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第五十三条（节选）　法制委员会审议时，可以邀请有关的专门委员会的成员列席会议，发表意见。
许可条件与完整事项
-/
def check_cd18224d19e5_53 : Rule := ⟨.may, some "法制委员会审议时", none, .none, "邀请有关的专门委员会的成员列席会议，发表意见"⟩
theorem rule_cd18224d19e5_53 (e : Evidence) :
    review check_cd18224d19e5_53 e = .allowed ↔ established check_cd18224d19e5_53 e :=
  established_iff check_cd18224d19e5_53 e
example : tests check_cd18224d19e5_53 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b991013e9f
原文节选
第五十九条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院和省人民代表大会各专门委员会以及设区的市、自治州的人民代表大会常务委员会可以向省人民代表大会常务委员会提出对地方性法规解释的要求。
许可条件与完整事项
-/
def check_cd18224d19e5_59 : Rule := ⟨.may, none, some "省人民政府、省监察委员会、省高级人民法院、省人民检察院和省人民代表大会各专门委员会以及设区的市、自治州的人民代表大会常务委员会", .none, "向省人民代表大会常务委员会提出对地方性法规解释的要求"⟩
theorem rule_cd18224d19e5_59 (e : Evidence) :
    review check_cd18224d19e5_59 e = .allowed ↔ established check_cd18224d19e5_59 e :=
  established_iff check_cd18224d19e5_59 e
example : tests check_cd18224d19e5_59 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d441431356
原文节选
第二十一条（节选）　设区城市人民政府的城乡规划主管部门可以在总体规划基础上，编制分区规划，控制和确定不同地段的土地用途、范围和容量，协调各项基础设施和公共设施建设。
许可条件与完整事项
-/
def check_65f2c8c814b3_21 : Rule := ⟨.may, none, some "设区城市人民政府的城乡规划主管部门", .none, "在总体规划基础上，编制分区规划，控制和确定不同地段的土地用途、范围和容量，协调各项基础设施和公共设施建设"⟩
theorem rule_65f2c8c814b3_21 (e : Evidence) :
    review check_65f2c8c814b3_21 e = .allowed ↔ established check_65f2c8c814b3_21 e :=
  established_iff check_65f2c8c814b3_21 e
example : tests check_65f2c8c814b3_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省城镇饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7badfb719b
原文节选
第十四条（节选）　省人民政府根据保护城镇饮用水水源的实际需要，可以调整城镇饮用水水源保护区的范围，确保城镇饮用水安全。
许可条件与完整事项
-/
def check_38d11e89674b_14 : Rule := ⟨.may, some "省人民政府根据保护城镇饮用水水源的实际需要", none, .none, "调整城镇饮用水水源保护区的范围，确保城镇饮用水安全"⟩
theorem rule_38d11e89674b_14 (e : Evidence) :
    review check_38d11e89674b_14 e = .allowed ↔ established check_38d11e89674b_14 e :=
  established_iff check_38d11e89674b_14 e
example : tests check_38d11e89674b_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第十二条（节选）　乡、镇人民代表大会代表有权依照法定程序，书面提出对本级人民政府的质询案。
行使条件与依据
-/
def check_1ff4c66268bc_12 : Rule := ⟨.right, none, some "乡、镇人民代表大会代表", .basis "依照法定程序", "书面提出对本级人民政府的质询案"⟩
theorem rule_1ff4c66268bc_12 (e : Evidence) :
    review check_1ff4c66268bc_12 e = .entitled ↔ established check_1ff4c66268bc_12 e :=
  established_iff check_1ff4c66268bc_12 e
example : tests check_1ff4c66268bc_12 =
    [.entitled, .outside, .outside, .entitled, .outside, .entitled, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第十五条（节选）　罢免案在交付大会全体会议表决前，提出罢免案的代表可以撤回所提罢免案。
许可条件与完整事项
-/
def check_1ff4c66268bc_15 : Rule := ⟨.may, some "罢免案在交付大会全体会议表决前", some "提出罢免案的代表", .none, "撤回所提罢免案"⟩
theorem rule_1ff4c66268bc_15 (e : Evidence) :
    review check_1ff4c66268bc_15 e = .allowed ↔ established check_1ff4c66268bc_15 e :=
  established_iff check_1ff4c66268bc_15 e
example : tests check_1ff4c66268bc_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f271883245
原文节选
第三十四条（节选）　县级以上地方各级人民代表大会代表可以应邀列席本级人民代表大会常务委员会会议，并发表意见。
许可条件与完整事项
-/
def check_1ff4c66268bc_34 : Rule := ⟨.may, none, some "县级以上地方各级人民代表大会代表", .none, "应邀列席本级人民代表大会常务委员会会议，并发表意见"⟩
theorem rule_1ff4c66268bc_34 (e : Evidence) :
    review check_1ff4c66268bc_34 e = .allowed ↔ established check_1ff4c66268bc_34 e :=
  established_iff check_1ff4c66268bc_34 e
example : tests check_1ff4c66268bc_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288c95604306
原文节选
第十八条（节选）　农业技术推广机构、农业科研单位和有关学校根据农村经济发展的需要，可以开展技术指导与物资供应相结合等多种形式的经营服务。
许可条件与完整事项
-/
def check_d713a09afa9a_18 : Rule := ⟨.may, some "农业技术推广机构、农业科研单位和有关学校根据农村经济发展的需要", none, .none, "开展技术指导与物资供应相结合等多种形式的经营服务"⟩
theorem rule_d713a09afa9a_18 (e : Evidence) :
    review check_d713a09afa9a_18 e = .allowed ↔ established check_d713a09afa9a_18 e :=
  established_iff check_d713a09afa9a_18 e
example : tests check_d713a09afa9a_18 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第三十五条（节选）　省人民代表大会常务委员会根据需要，可以委托设区的市、自治州人民代表大会常务委员会，在本行政区域内进行执法检查。
许可条件与完整事项
-/
def check_8c311be551e7_35 : Rule := ⟨.may, some "省人民代表大会常务委员会根据需要", none, .none, "委托设区的市、自治州人民代表大会常务委员会，在本行政区域内进行执法检查"⟩
theorem rule_8c311be551e7_35 (e : Evidence) :
    review check_8c311be551e7_35 e = .allowed ↔ established check_8c311be551e7_35 e :=
  established_iff check_8c311be551e7_35 e
example : tests check_8c311be551e7_35 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第三十六条（节选）　执法检查组根据实际情况，可以综合运用社会公示、听取汇报、座谈走访、抽样调查、实地考察等多种方式，开展执法检查。
许可条件与完整事项
-/
def check_8c311be551e7_36 : Rule := ⟨.may, some "执法检查组根据实际情况", none, .none, "综合运用社会公示、听取汇报、座谈走访、抽样调查、实地考察等多种方式，开展执法检查"⟩
theorem rule_8c311be551e7_36 (e : Evidence) :
    review check_8c311be551e7_36 e = .allowed ↔ established check_8c311be551e7_36 e :=
  established_iff check_8c311be551e7_36 e
example : tests check_8c311be551e7_36 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第五十六条（节选）　在有关专门委员会会议上答复的，提出质询案的常务委员会组成人员有权列席会议，发表意见。
行使条件与完整事项
-/
def check_8c311be551e7_56 : Rule := ⟨.right, some "在有关专门委员会会议上答复的", some "提出质询案的常务委员会组成人员", .none, "列席会议，发表意见"⟩
theorem rule_8c311be551e7_56 (e : Evidence) :
    review check_8c311be551e7_56 e = .entitled ↔ established check_8c311be551e7_56 e :=
  established_iff check_8c311be551e7_56 e
example : tests check_8c311be551e7_56 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第六十条（节选）　主任会议可以向本级人民代表大会常务委员会提议组织关于特定问题的调查委员会，提请常务委员会会议审议。
许可条件与完整事项
-/
def check_8c311be551e7_60 : Rule := ⟨.may, none, some "主任会议", .none, "向本级人民代表大会常务委员会提议组织关于特定问题的调查委员会，提请常务委员会会议审议"⟩
theorem rule_8c311be551e7_60 (e : Evidence) :
    review check_8c311be551e7_60 e = .allowed ↔ established check_8c311be551e7_60 e :=
  established_iff check_8c311be551e7_60 e
example : tests check_8c311be551e7_60 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d33ebd1274
原文节选
第六十九条（节选）　各级人民代表大会常务委员会根据实际情况，可以决定公布的内容和形式。
许可条件与完整事项
-/
def check_8c311be551e7_69 : Rule := ⟨.may, some "各级人民代表大会常务委员会根据实际情况", none, .none, "决定公布的内容和形式"⟩
theorem rule_8c311be551e7_69 (e : Evidence) :
    review check_8c311be551e7_69 e = .allowed ↔ established check_8c311be551e7_69 e :=
  established_iff check_8c311be551e7_69 e
example : tests check_8c311be551e7_69 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a01377d55b15b2
原文节选
第四条（节选）　县级以上地方总工会可以参加同级国家机关组织的劳动法律法规监督活动。
许可条件与完整事项
-/
def check_bef7a32f49c4_4 : Rule := ⟨.may, none, some "县级以上地方总工会", .none, "参加同级国家机关组织的劳动法律法规监督活动"⟩
theorem rule_bef7a32f49c4_4 (e : Evidence) :
    review check_bef7a32f49c4_4 e = .allowed ↔ established check_bef7a32f49c4_4 e :=
  established_iff check_bef7a32f49c4_4 e
example : tests check_bef7a32f49c4_4 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128804ac93a10
原文节选
第十三条（节选）　经产权单位同意，可以按照当地房改规定优先购买原有住房。
许可条件与完整事项
-/
def check_76896c41a232_13 : Rule := ⟨.may, some "经产权单位同意", none, .none, "按照当地房改规定优先购买原有住房"⟩
theorem rule_76896c41a232_13 (e : Evidence) :
    review check_76896c41a232_13 e = .allowed ↔ established check_76896c41a232_13 e :=
  established_iff check_76896c41a232_13 e
example : tests check_76896c41a232_13 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d45eac86da2
原文节选
第九条（节选）　档案主管部门可以根据工作实际，与同级综合档案馆建立工作协同机制，研究档案工作重大事项，实现资源力量统筹整合。
许可条件与依据
-/
def check_beb67fa0e75a_9 : Rule := ⟨.may, none, some "档案主管部门", .basis "根据工作实际", "与同级综合档案馆建立工作协同机制，研究档案工作重大事项，实现资源力量统筹整合"⟩
theorem rule_beb67fa0e75a_9 (e : Evidence) :
    review check_beb67fa0e75a_9 e = .allowed ↔ established check_beb67fa0e75a_9 e :=
  established_iff check_beb67fa0e75a_9 e
example : tests check_beb67fa0e75a_9 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省技术市场条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166bec2895a09be
原文节选
第二十七条（节选）　县级以上人民政府科学技术行政部门可以根据技术合同交易额，对技术交易受让方和技术交易服务机构给予奖励性补助。
许可条件与完整事项
-/
def check_aa89eb196cb2_27 : Rule := ⟨.may, none, some "县级以上人民政府科学技术行政部门", .none, "根据技术合同交易额，对技术交易受让方和技术交易服务机构给予奖励性补助"⟩
theorem rule_aa89eb196cb2_27 (e : Evidence) :
    review check_aa89eb196cb2_27 e = .allowed ↔ established check_aa89eb196cb2_27 e :=
  established_iff check_aa89eb196cb2_27 e
example : tests check_aa89eb196cb2_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941f6336b27495
原文节选
第五十七条（节选）　省和边境市（州）、县（市）人民政府可以按照有关规定，组织开展与接壤国的边境旅游合作与交流，开发和建设跨境旅游项目和线路。
许可条件与依据
-/
def check_919056f00d1e_57 : Rule := ⟨.may, none, some "省和边境市（州）、县（市）人民政府", .basis "按照有关规定", "组织开展与接壤国的边境旅游合作与交流，开发和建设跨境旅游项目和线路"⟩
theorem rule_919056f00d1e_57 (e : Evidence) :
    review check_919056f00d1e_57 e = .allowed ↔ established check_919056f00d1e_57 e :=
  established_iff check_919056f00d1e_57 e
example : tests check_919056f00d1e_57 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941f5f25176fcc
原文节选
第三十三条（节选）　经省人民政府批准，无线电管理机构可以在本行政区域内设立无线电电磁环境临时保护区。
许可条件与完整事项
-/
def check_f7d5f7ad694b_33 : Rule := ⟨.may, some "经省人民政府批准", some "无线电管理机构", .none, "在本行政区域内设立无线电电磁环境临时保护区"⟩
theorem rule_f7d5f7ad694b_33 (e : Evidence) :
    review check_f7d5f7ad694b_33 e = .allowed ↔ established check_f7d5f7ad694b_33 e :=
  established_iff check_f7d5f7ad694b_33 e
example : tests check_f7d5f7ad694b_33 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第八条（节选）　市、州人民政府可以根据城市规划和大气污染防治的需要，合理控制燃油机动车保有量。
许可条件与依据
-/
def check_d42be48565b9_8 : Rule := ⟨.may, none, some "市、州人民政府", .basis "根据城市规划和大气污染防治的需要", "合理控制燃油机动车保有量"⟩
theorem rule_d42be48565b9_8 (e : Evidence) :
    review check_d42be48565b9_8 e = .allowed ↔ established check_d42be48565b9_8 e :=
  established_iff check_d42be48565b9_8 e
example : tests check_d42be48565b9_8 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301841886bc7c3bfa
原文节选
第十五条（节选）　县级以上人民政府可以按照国家和省有关规定，鼓励和支持高排放机动车、非道路移动机械提前报废。
许可条件与依据
-/
def check_d42be48565b9_15 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "按照国家和省有关规定", "鼓励和支持高排放机动车、非道路移动机械提前报废"⟩
theorem rule_d42be48565b9_15 (e : Evidence) :
    review check_d42be48565b9_15 e = .allowed ↔ established check_d42be48565b9_15 e :=
  established_iff check_d42be48565b9_15 e
example : tests check_d42be48565b9_15 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省松花江流域水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199033b33a63fd7
原文节选
第三十七条（节选）　松花江流域县级以上人民政府可以因地制宜在城镇污水处理厂尾水排污口后入河前以及其他有条件的区域开展人工湿地建设，减轻污染负荷，改善河流水质。
许可条件与完整事项
-/
def check_d30df981da4e_37 : Rule := ⟨.may, none, some "松花江流域县级以上人民政府", .none, "因地制宜在城镇污水处理厂尾水排污口后入河前以及其他有条件的区域开展人工湿地建设，减轻污染负荷，改善河流水质"⟩
theorem rule_d30df981da4e_37 (e : Evidence) :
    review check_d30df981da4e_37 e = .allowed ↔ established check_d30df981da4e_37 e :=
  established_iff check_d30df981da4e_37 e
example : tests check_d30df981da4e_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001881f344c0c3fd5
原文节选
第十一条（节选）　省人民政府科学技术主管部门可以将创造显著经济效益、社会效益、生态效益的标准科技成果，纳入本省科学技术奖励的评奖范围。
许可条件与完整事项
-/
def check_ba6f621dd53e_11 : Rule := ⟨.may, none, some "省人民政府科学技术主管部门", .none, "将创造显著经济效益、社会效益、生态效益的标准科技成果，纳入本省科学技术奖励的评奖范围"⟩
theorem rule_ba6f621dd53e_11 (e : Evidence) :
    review check_ba6f621dd53e_11 e = .allowed ↔ established check_ba6f621dd53e_11 e :=
  established_iff check_ba6f621dd53e_11 e
example : tests check_ba6f621dd53e_11 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第三十二条（节选）　对婚前医学检查、遗传病诊断和产前诊断有异议的，可以申请母婴保健医学技术鉴定，取得医学技术鉴定证明。
许可条件与完整事项
-/
def check_ef929c25537b_32 : Rule := ⟨.may, some "对婚前医学检查、遗传病诊断和产前诊断有异议的", none, .none, "申请母婴保健医学技术鉴定，取得医学技术鉴定证明"⟩
theorem rule_ef929c25537b_32 (e : Evidence) :
    review check_ef929c25537b_32 e = .allowed ↔ established check_ef929c25537b_32 e :=
  established_iff check_ef929c25537b_32 e
example : tests check_ef929c25537b_32 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e88b8d27cc
原文节选
第三十四条（节选）　当事人对鉴定结论有异议的，可以在收到鉴定结论之日起１５日内，向上一级母婴保健医学技术鉴定组织申请重新鉴定。
许可条件与完整事项
-/
def check_ef929c25537b_34 : Rule := ⟨.may, some "当事人对鉴定结论有异议的", none, .none, "在收到鉴定结论之日起１５日内，向上一级母婴保健医学技术鉴定组织申请重新鉴定"⟩
theorem rule_ef929c25537b_34 (e : Evidence) :
    review check_ef929c25537b_34 e = .allowed ↔ established check_ef929c25537b_34 e :=
  established_iff check_ef929c25537b_34 e
example : tests check_ef929c25537b_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省水能资源开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea50bc29ca
原文节选
第十八条（节选）　延边朝鲜族自治州水行政主管部门可以根据本州实际情况，对装机容量在2000千瓦以下的自行确定，报省人民政府水行政主管部门备案。
许可条件与依据
-/
def check_a85a2dc4d327_18 : Rule := ⟨.may, none, some "延边朝鲜族自治州水行政主管部门", .basis "根据本州实际情况", "对装机容量在2000千瓦以下的自行确定，报省人民政府水行政主管部门备案"⟩
theorem rule_a85a2dc4d327_18 (e : Evidence) :
    review check_a85a2dc4d327_18 e = .allowed ↔ established check_a85a2dc4d327_18 e :=
  established_iff check_a85a2dc4d327_18 e
example : tests check_a85a2dc4d327_18 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省河湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bbaa9e8ae2cee
原文节选
第二十五条（节选）　县级以上人民政府可以聘请社会监督员，对本级人民政府、河湖长及河湖长制成员单位履行河湖管理保护职责的情况进行监督。
许可条件与完整事项
-/
def check_9a0e18412545_25 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "聘请社会监督员，对本级人民政府、河湖长及河湖长制成员单位履行河湖管理保护职责的情况进行监督"⟩
theorem rule_9a0e18412545_25 (e : Evidence) :
    review check_9a0e18412545_25 e = .allowed ↔ established check_9a0e18412545_25 e :=
  established_iff check_9a0e18412545_25 e
example : tests check_9a0e18412545_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ac3a6dc017ac6a163930a5b
原文节选
第四十六条（节选）　县级以上人民政府水行政主管部门可以运用卫星遥感、无人机、移动互联网、监控视频等方式，加强对河道采砂的管理和监督检查。
许可条件与完整事项
-/
def check_01dab53e3469_46 : Rule := ⟨.may, none, some "县级以上人民政府水行政主管部门", .none, "运用卫星遥感、无人机、移动互联网、监控视频等方式，加强对河道采砂的管理和监督检查"⟩
theorem rule_01dab53e3469_46 (e : Evidence) :
    review check_01dab53e3469_46 e = .allowed ↔ established check_01dab53e3469_46 e :=
  established_iff check_01dab53e3469_46 e
example : tests check_01dab53e3469_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第五条（节选）　县级以上人民政府可以采取购买服务的方式引入优质法律资源，为法律援助有效纳入公共法律服务提供保障。
许可条件与完整事项
-/
def check_b04da6b8ebff_5 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "采取购买服务的方式引入优质法律资源，为法律援助有效纳入公共法律服务提供保障"⟩
theorem rule_b04da6b8ebff_5 (e : Evidence) :
    review check_b04da6b8ebff_5 e = .allowed ↔ established check_b04da6b8ebff_5 e :=
  established_iff check_b04da6b8ebff_5 e
example : tests check_b04da6b8ebff_5 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f4c56b0c3d
原文节选
第十二条（节选）　省人民政府可以根据国家有关要求和本省经济发展状况以及法律援助事业的发展需要，对公民申请法律援助的经济困难标准予以调整。
许可条件与依据
-/
def check_b04da6b8ebff_12 : Rule := ⟨.may, none, some "省人民政府", .basis "根据国家有关要求和本省经济发展状况以及法律援助事业的发展需要", "对公民申请法律援助的经济困难标准予以调整"⟩
theorem rule_b04da6b8ebff_12 (e : Evidence) :
    review check_b04da6b8ebff_12 e = .allowed ↔ established check_b04da6b8ebff_12 e :=
  established_iff check_b04da6b8ebff_12 e
example : tests check_b04da6b8ebff_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017084f06ec50c05
原文节选
第五十一条（节选）　消费者协会可以根据需要设立专门工作机构，开展日常工作。
许可条件与完整事项
-/
def check_e9cd50e8c94a_51 : Rule := ⟨.may, none, some "消费者协会", .none, "根据需要设立专门工作机构，开展日常工作"⟩
theorem rule_e9cd50e8c94a_51 (e : Evidence) :
    review check_e9cd50e8c94a_51 e = .allowed ↔ established check_e9cd50e8c94a_51 e :=
  established_iff check_e9cd50e8c94a_51 e
example : tests check_e9cd50e8c94a_51 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0136bf4e47fb3
原文节选
第十四条（节选）　县级以上人民政府林业草原主管部门可以根据实际需要，会同有关部门，依据本级国土空间规划、生态环境保护规划和上一级湿地保护规划编制本行政区域湿地保护规划，报同级人民政府批准后组织实施。
许可条件与依据
-/
def check_09d8848d4898_14 : Rule := ⟨.may, none, some "县级以上人民政府林业草原主管部门", .basis "根据实际需要", "会同有关部门，依据本级国土空间规划、生态环境保护规划和上一级湿地保护规划编制本行政区域湿地保护规划，报同级人民政府批准后组织实施"⟩
theorem rule_09d8848d4898_14 (e : Evidence) :
    review check_09d8848d4898_14 e = .allowed ↔ established check_09d8848d4898_14 e :=
  established_iff check_09d8848d4898_14 e
example : tests check_09d8848d4898_14 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030184175f05e136f1
原文节选
第三十二条（节选）　各级人民政府和有关部门可以通过政府购买服务的方式，委托社会组织和社会力量提供禁毒宣传教育、戒毒康复指导、吸毒人员心理干预等专业服务。
许可条件与方式
-/
def check_d544f69c1a05_32 : Rule := ⟨.may, none, some "各级人民政府和有关部门", .method "通过政府购买服务的方式", "委托社会组织和社会力量提供禁毒宣传教育、戒毒康复指导、吸毒人员心理干预等专业服务"⟩
theorem rule_d544f69c1a05_32 (e : Evidence) :
    review check_d544f69c1a05_32 e = .allowed ↔ established check_d544f69c1a05_32 e :=
  established_iff check_d544f69c1a05_32 e
example : tests check_d544f69c1a05_32 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《吉林省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176892232b60968
原文节选
第十七条（节选）　行政执法监督机关可以针对人大代表建议、政协委员提案、司法建议、新闻媒体反映的热点问题，开展行政执法监督。
许可条件与完整事项
-/
def check_bf93147cfd79_17 : Rule := ⟨.may, none, some "行政执法监督机关", .none, "针对人大代表建议、政协委员提案、司法建议、新闻媒体反映的热点问题，开展行政执法监督"⟩
theorem rule_bf93147cfd79_17 (e : Evidence) :
    review check_bf93147cfd79_17 e = .allowed ↔ established check_bf93147cfd79_17 e :=
  established_iff check_bf93147cfd79_17 e
example : tests check_bf93147cfd79_17 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省财会监督条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175a85bbf4ead
原文节选
第十七条（节选）　财政部门可以根据日常监督、专项监督和投诉举报情况，组织协调有关部门、各单位和行业协会按照各自职责范围开展财会监督工作。
许可条件与依据
-/
def check_1dc403572e10_17 : Rule := ⟨.may, none, some "财政部门", .basis "根据日常监督、专项监督和投诉举报情况", "组织协调有关部门、各单位和行业协会按照各自职责范围开展财会监督工作"⟩
theorem rule_1dc403572e10_17 (e : Evidence) :
    review check_1dc403572e10_17 e = .allowed ↔ established check_1dc403572e10_17 e :=
  established_iff check_1dc403572e10_17 e
example : tests check_1dc403572e10_17 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed1d222cdb
原文节选
第二十七条（节选）　辐射项目实施单位可以根据防护需要，配备相应的辐射环境监测仪器和设备，对辐射环境进行监测，建立监测档案。
许可条件与依据
-/
def check_480a04fad682_27 : Rule := ⟨.may, none, some "辐射项目实施单位", .basis "根据防护需要", "配备相应的辐射环境监测仪器和设备，对辐射环境进行监测，建立监测档案"⟩
theorem rule_480a04fad682_27 (e : Evidence) :
    review check_480a04fad682_27 e = .allowed ↔ established check_480a04fad682_27 e :=
  established_iff check_480a04fad682_27 e
example : tests check_480a04fad682_27 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第十四条（节选）　省人民政府可以根据流域水污染防治的需求，确定执行行业特别排放限值。
许可条件与依据
-/
def check_219ff7648ca9_14 : Rule := ⟨.may, none, some "省人民政府", .basis "根据流域水污染防治的需求", "确定执行行业特别排放限值"⟩
theorem rule_219ff7648ca9_14 (e : Evidence) :
    review check_219ff7648ca9_14 e = .allowed ↔ established check_219ff7648ca9_14 e :=
  established_iff check_219ff7648ca9_14 e
example : tests check_219ff7648ca9_14 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省辽河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4697326c8a
原文节选
第七十三条（节选）　县级以上人民政府可以因地制宜加大人工湿地建设力度，在城市污水处理厂尾水入河前以及其他有条件的区域开展人工湿地建设，净化减轻污染负荷，改善河流水质。
许可条件与完整事项
-/
def check_219ff7648ca9_73 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "因地制宜加大人工湿地建设力度，在城市污水处理厂尾水入河前以及其他有条件的区域开展人工湿地建设，净化减轻污染负荷，改善河流水质"⟩
theorem rule_219ff7648ca9_73 (e : Evidence) :
    review check_219ff7648ca9_73 e = .allowed ↔ established check_219ff7648ca9_73 e :=
  established_iff check_219ff7648ca9_73 e
example : tests check_219ff7648ca9_73 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b6de33b3e1bd1
原文节选
第四十七条（节选）　经营者没有条件安排改乘的，交通运输主管部门可以安排旅客改乘，改乘的费用由超载运输旅客的经营者承担；
许可条件与完整事项
-/
def check_116a26f32e0c_47 : Rule := ⟨.may, some "经营者没有条件安排改乘的", some "交通运输主管部门", .none, "安排旅客改乘，改乘的费用由超载运输旅客的经营者承担"⟩
theorem rule_116a26f32e0c_47 (e : Evidence) :
    review check_116a26f32e0c_47 e = .allowed ↔ established check_116a26f32e0c_47 e :=
  established_iff check_116a26f32e0c_47 e
example : tests check_116a26f32e0c_47 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941087763f5635
原文节选
第二十五条（节选）　各级人民政府及其有关部门可以结合当地实际对邮政普遍服务进行适当补贴，支持乡镇邮政局（所）提供邮政普遍服务。
许可条件与完整事项
-/
def check_efd5e265efff_25 : Rule := ⟨.may, none, some "各级人民政府及其有关部门", .none, "结合当地实际对邮政普遍服务进行适当补贴，支持乡镇邮政局（所）提供邮政普遍服务"⟩
theorem rule_efd5e265efff_25 (e : Evidence) :
    review check_efd5e265efff_25 e = .allowed ↔ established check_efd5e265efff_25 e :=
  established_iff check_efd5e265efff_25 e
example : tests check_efd5e265efff_25 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b7264954
原文节选
第三十三条（节选）　汛情紧急时，各级防汛指挥机构有权使用管辖范围内各部门的通信工具，优先为防汛抗洪服务。
行使条件与完整事项
-/
def check_b7f3355d82a7_33 : Rule := ⟨.right, some "汛情紧急时", some "各级防汛指挥机构", .none, "使用管辖范围内各部门的通信工具，优先为防汛抗洪服务"⟩
theorem rule_b7f3355d82a7_33 (e : Evidence) :
    review check_b7f3355d82a7_33 e = .entitled ↔ established check_b7f3355d82a7_33 e :=
  established_iff check_b7f3355d82a7_33 e
example : tests check_b7f3355d82a7_33 =
    [.entitled, .outside, .outside, .outside, .entitled, .entitled, .pending, .pending, .outside] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第三十八条（节选）　县级以上人民政府及其有关部门可以组织企业、事业单位、社会团体组建地震灾害救援志愿者队伍，开展应急救援培训和演练。
许可条件与完整事项
-/
def check_2d817a16367d_38 : Rule := ⟨.may, none, some "县级以上人民政府及其有关部门", .none, "组织企业、事业单位、社会团体组建地震灾害救援志愿者队伍，开展应急救援培训和演练"⟩
theorem rule_2d817a16367d_38 (e : Evidence) :
    review check_2d817a16367d_38 e = .allowed ↔ established check_2d817a16367d_38 e :=
  established_iff check_2d817a16367d_38 e
example : tests check_2d817a16367d_38 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dd593934813ab
原文节选
第三十九条（节选）　地震预报发布后，省人民政府可以宣布有关区域进入临震应急期，并确定临震应急期的起止时间。
许可条件与完整事项
-/
def check_2d817a16367d_39 : Rule := ⟨.may, some "地震预报发布后", some "省人民政府", .none, "宣布有关区域进入临震应急期，并确定临震应急期的起止时间"⟩
theorem rule_2d817a16367d_39 (e : Evidence) :
    review check_2d817a16367d_39 e = .allowed ↔ established check_2d817a16367d_39 e :=
  established_iff check_2d817a16367d_39 e
example : tests check_2d817a16367d_39 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《吉林省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e4901618841d70101c5
原文节选
第五十九条（节选）　县级以上人民代表大会常务委员会可以对审计整改情况进行满意度测评，测评结果的处理由本级人民代表大会常务委员会决定。
许可条件与完整事项
-/
def check_18f635aab24a_59 : Rule := ⟨.may, none, some "县级以上人民代表大会常务委员会", .none, "对审计整改情况进行满意度测评，测评结果的处理由本级人民代表大会常务委员会决定"⟩
theorem rule_18f635aab24a_59 (e : Evidence) :
    review check_18f635aab24a_59 e = .allowed ↔ established check_18f635aab24a_59 e :=
  established_iff check_18f635aab24a_59 e
example : tests check_18f635aab24a_59 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《吉林长白山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3b4b2a3a6d0a
原文节选
第三十七条（节选）　法律规定的机关和社会组织可以对破坏、损害保护区自然环境和自然资源的行为，依法提起公益诉讼。
许可条件与完整事项
-/
def check_9c86af92abd7_37 : Rule := ⟨.may, none, some "法律规定的机关和社会组织", .none, "对破坏、损害保护区自然环境和自然资源的行为，依法提起公益诉讼"⟩
theorem rule_9c86af92abd7_37 (e : Evidence) :
    review check_9c86af92abd7_37 e = .allowed ↔ established check_9c86af92abd7_37 e :=
  established_iff check_9c86af92abd7_37 e
example : tests check_9c86af92abd7_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《长春经济技术开发区管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b5f792797520b
原文节选
第七条（节选）　开发区内的企业、事业单位的职工有权依法成立工会组织，开展工会活动。
行使条件与完整事项
-/
def check_5cb5a7048bcc_7 : Rule := ⟨.right, none, some "开发区内的企业、事业单位的职工", .none, "依法成立工会组织，开展工会活动"⟩
theorem rule_5cb5a7048bcc_7 (e : Evidence) :
    review check_5cb5a7048bcc_7 e = .entitled ↔ established check_5cb5a7048bcc_7 e :=
  established_iff check_5cb5a7048bcc_7 e
example : tests check_5cb5a7048bcc_7 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

end LocalLaw.Supplement
