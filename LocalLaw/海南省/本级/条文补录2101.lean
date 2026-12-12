import LocalLaw.Authorizations

/- 仅核对所引分句能否作为所询行为的依据。“可以”对应许可，“有权”对应权利。
主体未另列时须从全文核实。范围包括主体资格、地域和例外。前置条件、依据或方式若另列则各自取证。
事项中的目的、选择、并列、对象和后续要求须整体核对，不把每个动作拆成独立授权。
不据此推断必须行使、申请必获批准、后续手续可免除或其他方式被禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Authorizations

/- 《海南热带雨林国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230fa1019c46d9a78b6aa6
原文节选
第三十四条（节选）　国家公园管理机构可以通过与周边社区签订合作保护协议等方式，共同保护海南热带雨林国家公园周边自然资源。
许可条件与方式
-/
def check_498efbd5e64d_34 : Rule := ⟨.may, none, some "国家公园管理机构", .method "通过与周边社区签订合作保护协议等方式", "共同保护海南热带雨林国家公园周边自然资源"⟩
theorem rule_498efbd5e64d_34 (e : Evidence) :
    review check_498efbd5e64d_34 e = .allowed ↔ established check_498efbd5e64d_34 e :=
  established_iff check_498efbd5e64d_34 e
example : tests check_498efbd5e64d_34 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第十五条（节选）　乡镇人民代表大会举行会议时，可以根据实际情况设立预算审查委员会、议案审查委员会，在主席团领导下承担预算决算审查、议案审查的具体工作，提出审查意见，向主席团报告。
许可条件与完整事项
-/
def check_3763467d367c_15 : Rule := ⟨.may, some "乡镇人民代表大会举行会议时", none, .none, "根据实际情况设立预算审查委员会、议案审查委员会，在主席团领导下承担预算决算审查、议案审查的具体工作，提出审查意见，向主席团报告"⟩
theorem rule_3763467d367c_15 (e : Evidence) :
    review check_3763467d367c_15 e = .allowed ↔ established check_3763467d367c_15 e :=
  established_iff check_3763467d367c_15 e
example : tests check_3763467d367c_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《海南省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189f3c2f28a192e
原文节选
第二十条（节选）　乡镇人民代表大会有权罢免乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长。
行使条件与完整事项
-/
def check_3763467d367c_20 : Rule := ⟨.right, none, some "乡镇人民代表大会", .none, "罢免乡镇人民代表大会主席、副主席，乡长、副乡长，镇长、副镇长"⟩
theorem rule_3763467d367c_20 (e : Evidence) :
    review check_3763467d367c_20 e = .entitled ↔ established check_3763467d367c_20 e :=
  established_iff check_3763467d367c_20 e
example : tests check_3763467d367c_20 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《海南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccc1c75f655c7
原文节选
第十四条（节选）　消费者委员会有权受理产品质量投诉，并对投诉事项进行调查、调解；
行使条件与完整事项
-/
def check_817c99c75cae_14 : Rule := ⟨.right, none, some "消费者委员会", .none, "受理产品质量投诉，并对投诉事项进行调查、调解"⟩
theorem rule_817c99c75cae_14 (e : Evidence) :
    review check_817c99c75cae_14 e = .entitled ↔ established check_817c99c75cae_14 e :=
  established_iff check_817c99c75cae_14 e
example : tests check_817c99c75cae_14 =
    [.entitled, .outside, .outside, .entitled, .entitled, .entitled, .entitled, .pending, .outside] := by rfl

/- 《海南省人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806eaab48a8
原文节选
第十八条（节选）　提出建议、批评和意见的代表可以向承办单位了解有关建议、批评和意见的办理情况。
许可条件与完整事项
-/
def check_a51730f02f87_18 : Rule := ⟨.may, none, some "提出建议、批评和意见的代表", .none, "向承办单位了解有关建议、批评和意见的办理情况"⟩
theorem rule_a51730f02f87_18 (e : Evidence) :
    review check_a51730f02f87_18 e = .allowed ↔ established check_a51730f02f87_18 e :=
  established_iff check_a51730f02f87_18 e
example : tests check_a51730f02f87_18 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第九条（节选）　代表团可以分设若干代表小组，代表小组会议推选小组召集人。
许可条件与完整事项
-/
def check_0b5ffb63b6d9_9 : Rule := ⟨.may, none, some "代表团", .none, "分设若干代表小组，代表小组会议推选小组召集人"⟩
theorem rule_0b5ffb63b6d9_9 (e : Evidence) :
    review check_0b5ffb63b6d9_9 e = .allowed ↔ established check_0b5ffb63b6d9_9 e :=
  established_iff check_0b5ffb63b6d9_9 e
example : tests check_0b5ffb63b6d9_9 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第十五条（节选）　主席团可以召开大会全体会议进行大会发言，就议案和有关报告发表意见。
许可条件与完整事项
-/
def check_0b5ffb63b6d9_15 : Rule := ⟨.may, none, some "主席团", .none, "召开大会全体会议进行大会发言，就议案和有关报告发表意见"⟩
theorem rule_0b5ffb63b6d9_15 (e : Evidence) :
    review check_0b5ffb63b6d9_15 e = .allowed ↔ established check_0b5ffb63b6d9_15 e :=
  established_iff check_0b5ffb63b6d9_15 e
example : tests check_0b5ffb63b6d9_15 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818185c967e20185cd086e082c2d
原文节选
第二十一条（节选）　代表团可以组织本代表团代表接受新闻媒体采访。
许可条件与完整事项
-/
def check_0b5ffb63b6d9_21 : Rule := ⟨.may, none, some "代表团", .none, "组织本代表团代表接受新闻媒体采访"⟩
theorem rule_0b5ffb63b6d9_21 (e : Evidence) :
    review check_0b5ffb63b6d9_21 e = .allowed ↔ established check_0b5ffb63b6d9_21 e :=
  established_iff check_0b5ffb63b6d9_21 e
example : tests check_0b5ffb63b6d9_21 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280510c446b9
原文节选
第四十六条（节选）　省总工会可以会同省有关部门制定企业民主管理的具体工作规则。
许可条件与完整事项
-/
def check_3d9a3046d31d_46 : Rule := ⟨.may, none, some "省总工会", .none, "会同省有关部门制定企业民主管理的具体工作规则"⟩
theorem rule_3d9a3046d31d_46 (e : Evidence) :
    review check_3d9a3046d31d_46 e = .allowed ↔ established check_3d9a3046d31d_46 e :=
  established_iff check_3d9a3046d31d_46 e
example : tests check_3d9a3046d31d_46 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280081b941d9
原文节选
第二十二条（节选）　乡镇人民政府可以采取建立群众性养护组织、个人分段承包、委托具有相应资质的养护作业单位等方式，对乡道、村道实施日常养护。
许可条件与方式
-/
def check_d41770e9370c_22 : Rule := ⟨.may, none, some "乡镇人民政府", .method "采取建立群众性养护组织、个人分段承包、委托具有相应资质的养护作业单位等方式", "对乡道、村道实施日常养护"⟩
theorem rule_d41770e9370c_22 (e : Evidence) :
    review check_d41770e9370c_22 e = .allowed ↔ established check_d41770e9370c_22 e :=
  established_iff check_d41770e9370c_22 e
example : tests check_d41770e9370c_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省制定与批准地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d58101d6259b7
原文节选
第六十五条（节选）　省人民政府、省监察委员会、省高级人民法院、省人民检察院和省人大专门委员会以及市、县、自治县人大常委会可以向省人大常委会提出省级地方性法规解释要求。
许可条件与完整事项
-/
def check_f96c7ddec92d_65 : Rule := ⟨.may, none, some "省人民政府、省监察委员会、省高级人民法院、省人民检察院和省人大专门委员会以及市、县、自治县人大常委会", .none, "向省人大常委会提出省级地方性法规解释要求"⟩
theorem rule_f96c7ddec92d_65 (e : Evidence) :
    review check_f96c7ddec92d_65 e = .allowed ↔ established check_f96c7ddec92d_65 e :=
  established_iff check_f96c7ddec92d_65 e
example : tests check_f96c7ddec92d_65 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第七条（节选）　县级以上人民代表大会和政治协商会议可以邀请华侨列席会议。
许可条件与完整事项
-/
def check_ce186ae79d0c_7 : Rule := ⟨.may, none, some "县级以上人民代表大会和政治协商会议", .none, "邀请华侨列席会议"⟩
theorem rule_ce186ae79d0c_7 (e : Evidence) :
    review check_ce186ae79d0c_7 e = .allowed ↔ established check_ce186ae79d0c_7 e :=
  established_iff check_ce186ae79d0c_7 e
example : tests check_ce186ae79d0c_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第十二条（节选）　华侨学生可以按照国家规定报名参加普通高等学校联合招收华侨、香港和澳门特别行政区及台湾地区学生的招生考试。
许可条件与完整事项
-/
def check_ce186ae79d0c_12 : Rule := ⟨.may, none, some "华侨学生", .none, "按照国家规定报名参加普通高等学校联合招收华侨、香港和澳门特别行政区及台湾地区学生的招生考试"⟩
theorem rule_ce186ae79d0c_12 (e : Evidence) :
    review check_ce186ae79d0c_12 e = .allowed ↔ established check_ce186ae79d0c_12 e :=
  established_iff check_ce186ae79d0c_12 e
example : tests check_ce186ae79d0c_12 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301764b9ba21e6ccb
原文节选
第十四条（节选）　华侨在本省灵活就业的，可以凭本人护照，按照有关规定参加社会保险。
许可条件与完整事项
-/
def check_ce186ae79d0c_14 : Rule := ⟨.may, some "华侨在本省灵活就业的", none, .none, "凭本人护照，按照有关规定参加社会保险"⟩
theorem rule_ce186ae79d0c_14 (e : Evidence) :
    review check_ce186ae79d0c_14 e = .allowed ↔ established check_ce186ae79d0c_14 e :=
  established_iff check_ce186ae79d0c_14 e
example : tests check_ce186ae79d0c_14 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第二十三条（节选）　根据区域协调发展的需要，县级以上人大常委会可以建立备案审查协同工作机制，对跨行政区域的规范性文件开展联动监督。
许可条件与完整事项
-/
def check_df5c3177541b_23 : Rule := ⟨.may, some "根据区域协调发展的需要", some "县级以上人大常委会", .none, "建立备案审查协同工作机制，对跨行政区域的规范性文件开展联动监督"⟩
theorem rule_df5c3177541b_23 (e : Evidence) :
    review check_df5c3177541b_23 e = .allowed ↔ established check_df5c3177541b_23 e :=
  established_iff check_df5c3177541b_23 e
example : tests check_df5c3177541b_23 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《海南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019391e4ffe20eb6
原文节选
第四十五条（节选）　县级以上人大常委会可以采取成立备案审查工作领导小组、召开规范性文件备案审查工作会议、举办备案审查工作培训、开展备案审查理论研究和案例交流等形式，定期研究和部署备案审查工作，加强工作联系和指导。
许可条件与方式
-/
def check_df5c3177541b_45 : Rule := ⟨.may, none, some "县级以上人大常委会", .method "采取成立备案审查工作领导小组、召开规范性文件备案审查工作会议、举办备案审查工作培训、开展备案审查理论研究和案例交流等形式", "定期研究和部署备案审查工作，加强工作联系和指导"⟩
theorem rule_df5c3177541b_45 (e : Evidence) :
    review check_df5c3177541b_45 e = .allowed ↔ established check_df5c3177541b_45 e :=
  established_iff check_df5c3177541b_45 e
example : tests check_df5c3177541b_45 =
    [.allowed, .outside, .outside, .allowed, .allowed, .outside, .pending, .pending, .outside] := by rfl

/- 《海南省土地权属确定与争议处理条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a405aac23712
原文节选
第二十九条（节选）　协议书和附图均不清楚的，可以根据实际情况，通过协商确定土地权属界线；
许可条件与依据
-/
def check_21ef2179a007_29 : Rule := ⟨.may, some "协议书和附图均不清楚的", none, .basis "根据实际情况", "通过协商确定土地权属界线"⟩
theorem rule_21ef2179a007_29 (e : Evidence) :
    review check_21ef2179a007_29 e = .allowed ↔ established check_21ef2179a007_29 e :=
  established_iff check_21ef2179a007_29 e
example : tests check_21ef2179a007_29 =
    [.allowed, .outside, .outside, .outside, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《海南省城镇从业人员基本医疗保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101800322ee0f7598
原文节选
第七条（节选）　省人民政府可以根据基本医疗保险基金收支情况，适时调整基本医疗保险缴费费率。
许可条件与依据
-/
def check_42f4603e0bfc_7 : Rule := ⟨.may, none, some "省人民政府", .basis "根据基本医疗保险基金收支情况", "适时调整基本医疗保险缴费费率"⟩
theorem rule_42f4603e0bfc_7 (e : Evidence) :
    review check_42f4603e0bfc_7 e = .allowed ↔ established check_42f4603e0bfc_7 e :=
  established_iff check_42f4603e0bfc_7 e
example : tests check_42f4603e0bfc_7 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《海南省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017330f6deb00ba9
原文节选
第三十四条（节选）　在不违背法律法规、国家政策和公序良俗的情况下，可以依据行业惯例、交易习惯、自治章程和村规民约进行调解。
许可条件与完整事项
-/
def check_efdd6ec6e3bf_34 : Rule := ⟨.may, some "在不违背法律法规、国家政策和公序良俗的情况下", none, .none, "依据行业惯例、交易习惯、自治章程和村规民约进行调解"⟩
theorem rule_efdd6ec6e3bf_34 (e : Evidence) :
    review check_efdd6ec6e3bf_34 e = .allowed ↔ established check_efdd6ec6e3bf_34 e :=
  established_iff check_efdd6ec6e3bf_34 e
example : tests check_efdd6ec6e3bf_34 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d55601733305bd130fd9
原文节选
第二十二条（节选）　有条件的居民委员会、村民委员会、城乡社区服务机构可以为社区内遭受家庭暴力的居民提供应急庇护救助服务。
许可条件与完整事项
-/
def check_e7f397a13336_22 : Rule := ⟨.may, none, some "有条件的居民委员会、村民委员会、城乡社区服务机构", .none, "为社区内遭受家庭暴力的居民提供应急庇护救助服务"⟩
theorem rule_e7f397a13336_22 (e : Evidence) :
    review check_e7f397a13336_22 e = .allowed ↔ established check_e7f397a13336_22 e :=
  established_iff check_e7f397a13336_22 e
example : tests check_e7f397a13336_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd05fd3e07
原文节选
第三十七条（节选）　主任会议可以向本级人大常委会提议组织关于特定问题的调查委员会，提请人大常委会审议。
许可条件与完整事项
-/
def check_2bb9efee1002_37 : Rule := ⟨.may, none, some "主任会议", .none, "向本级人大常委会提议组织关于特定问题的调查委员会，提请人大常委会审议"⟩
theorem rule_2bb9efee1002_37 (e : Evidence) :
    review check_2bb9efee1002_37 e = .allowed ↔ established check_2bb9efee1002_37 e :=
  established_iff check_2bb9efee1002_37 e
example : tests check_2bb9efee1002_37 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国家庭教育促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032f9cafb2c43
原文节选
第二十二条（节选）　居民委员会、村民委员会可以依托城乡社区公共服务设施、新时代文明实践中心、妇女儿童之家等，设立社区家长学校等家庭教育指导服务站点，配合家庭教育指导机构开展家庭教育实践活动、提供家庭教育指导服务、开展家庭教育知识宣传，推动将家庭教育内容纳入居民公约、村规民约。
许可条件与完整事项
-/
def check_99cf8c9b3150_22 : Rule := ⟨.may, none, some "居民委员会、村民委员会", .none, "依托城乡社区公共服务设施、新时代文明实践中心、妇女儿童之家等，设立社区家长学校等家庭教育指导服务站点，配合家庭教育指导机构开展家庭教育实践活动、提供家庭教育指导服务、开展家庭教育知识宣传，推动将家庭教育内容纳入居民公约、村规民约"⟩
theorem rule_99cf8c9b3150_22 (e : Evidence) :
    review check_99cf8c9b3150_22 e = .allowed ↔ established check_99cf8c9b3150_22 e :=
  established_iff check_99cf8c9b3150_22 e
example : tests check_99cf8c9b3150_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第五条（节选）　在劳务派遣工会员接受派遣期间，劳务派遣单位工会可以委托用工单位工会代管。
许可条件与完整事项
-/
def check_b30070b3e33a_5 : Rule := ⟨.may, some "在劳务派遣工会员接受派遣期间", some "劳务派遣单位工会", .none, "委托用工单位工会代管"⟩
theorem rule_b30070b3e33a_5 (e : Evidence) :
    review check_b30070b3e33a_5 e = .allowed ↔ established check_b30070b3e33a_5 e :=
  established_iff check_b30070b3e33a_5 e
example : tests check_b30070b3e33a_5 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国工会法》若干规定》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685863d821dab
原文节选
第十九条（节选）　县级以上地方总工会和具备条件的乡镇、城市街道、产业工会可以向所在地法律援助机构申请设置法律援助工作站或联络点，为所属工会和职工提供无偿法律服务。
许可条件与完整事项
-/
def check_b30070b3e33a_19 : Rule := ⟨.may, none, some "县级以上地方总工会和具备条件的乡镇、城市街道、产业工会", .none, "向所在地法律援助机构申请设置法律援助工作站或联络点，为所属工会和职工提供无偿法律服务"⟩
theorem rule_b30070b3e33a_19 (e : Evidence) :
    review check_b30070b3e33a_19 e = .allowed ↔ established check_b30070b3e33a_19 e :=
  established_iff check_b30070b3e33a_19 e
example : tests check_b30070b3e33a_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第七条（节选）　省、市、县、自治县人民政府可以设立母婴保健医学技术鉴定委员会，负责对有异议的婚前医学检查、遗传病诊断和产前诊断结果等进行医学技术鉴定。
许可条件与完整事项
-/
def check_f3c812443516_7 : Rule := ⟨.may, none, some "省、市、县、自治县人民政府", .none, "设立母婴保健医学技术鉴定委员会，负责对有异议的婚前医学检查、遗传病诊断和产前诊断结果等进行医学技术鉴定"⟩
theorem rule_f3c812443516_7 (e : Evidence) :
    review check_f3c812443516_7 e = .allowed ↔ established check_f3c812443516_7 e :=
  established_iff check_f3c812443516_7 e
example : tests check_f3c812443516_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181841ce5d401841de4fa56039f
原文节选
第二十条（节选）　卫生健康主管部门可以委托妇幼保健机构按照划定的区域，对托育机构、幼儿园卫生保健工作进行业务指导和检查。
许可条件与完整事项
-/
def check_f3c812443516_20 : Rule := ⟨.may, none, some "卫生健康主管部门", .none, "委托妇幼保健机构按照划定的区域，对托育机构、幼儿园卫生保健工作进行业务指导和检查"⟩
theorem rule_f3c812443516_20 (e : Evidence) :
    review check_f3c812443516_20 e = .allowed ↔ established check_f3c812443516_20 e :=
  established_iff check_f3c812443516_20 e
example : tests check_f3c812443516_20 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756987c28c3ab2
原文节选
第四十二条（节选）　文明行为促进工作有关单位可以聘请文明行为公共劝导员、监督员，协助做好文明行为宣传、引导和不文明行为制止、纠正等工作。
许可条件与完整事项
-/
def check_d75aef215379_42 : Rule := ⟨.may, none, some "文明行为促进工作有关单位", .none, "聘请文明行为公共劝导员、监督员，协助做好文明行为宣传、引导和不文明行为制止、纠正等工作"⟩
theorem rule_d75aef215379_42 (e : Evidence) :
    review check_d75aef215379_42 e = .allowed ↔ established check_d75aef215379_42 e :=
  established_iff check_d75aef215379_42 e
example : tests check_d75aef215379_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f01807482111b126b
原文节选
第四十四条（节选）　因国家安全和重大任务需要实行无线电管制的，省人民政府可以依法发布无线电管制命令，实施无线电管制。
许可条件与完整事项
-/
def check_f42452526143_44 : Rule := ⟨.may, some "因国家安全和重大任务需要实行无线电管制的", some "省人民政府", .none, "依法发布无线电管制命令，实施无线电管制"⟩
theorem rule_f42452526143_44 (e : Evidence) :
    review check_f42452526143_44 e = .allowed ↔ established check_f42452526143_44 e :=
  established_iff check_f42452526143_44 e
example : tests check_f42452526143_44 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《海南省机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13483cf097c13
原文节选
第七条（节选）　县级以上人民政府可以根据大气环境质量状况和道路交通发展等情况，科学划定机动车低排放区域和零排放区域，并及时向社会公布。
许可条件与依据
-/
def check_020c32d3a2f5_7 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据大气环境质量状况和道路交通发展等情况", "科学划定机动车低排放区域和零排放区域，并及时向社会公布"⟩
theorem rule_020c32d3a2f5_7 (e : Evidence) :
    review check_020c32d3a2f5_7 e = .allowed ↔ established check_020c32d3a2f5_7 e :=
  established_iff check_020c32d3a2f5_7 e
example : tests check_020c32d3a2f5_7 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《海南省林木种子管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c83601d433e90
原文节选
第四十二条（节选）　县级以上人民政府可以制定林木种子生产保险补助政策，支持保险机构开展林木种子生产保险。
许可条件与完整事项
-/
def check_b74b4ce88ee8_42 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "制定林木种子生产保险补助政策，支持保险机构开展林木种子生产保险"⟩
theorem rule_b74b4ce88ee8_42 (e : Evidence) :
    review check_b74b4ce88ee8_42 e = .allowed ↔ established check_b74b4ce88ee8_42 e :=
  established_iff check_b74b4ce88ee8_42 e
example : tests check_b74b4ce88ee8_42 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第十八条（节选）　市、县、自治县人民政府可以根据当地实际，延长本行政区域的森林防火期和森林高火险期，向社会公布。
许可条件与依据
-/
def check_e9152350f818_18 : Rule := ⟨.may, none, some "市、县、自治县人民政府", .basis "根据当地实际", "延长本行政区域的森林防火期和森林高火险期，向社会公布"⟩
theorem rule_e9152350f818_18 (e : Evidence) :
    review check_e9152350f818_18 e = .allowed ↔ established check_e9152350f818_18 e :=
  established_iff check_e9152350f818_18 e
example : tests check_e9152350f818_18 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第十五条（节选）　省人民政府可以根据水环境保护的需要，对国家水环境质量标准和国家水污染物排放标准中未作规定的项目，制定本省标准；
许可条件与依据
-/
def check_92329498e39f_15 : Rule := ⟨.may, none, some "省人民政府", .basis "根据水环境保护的需要", "对国家水环境质量标准和国家水污染物排放标准中未作规定的项目，制定本省标准"⟩
theorem rule_92329498e39f_15 (e : Evidence) :
    review check_92329498e39f_15 e = .allowed ↔ established check_92329498e39f_15 e :=
  established_iff check_92329498e39f_15 e
example : tests check_92329498e39f_15 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《海南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e11ec716b
原文节选
第四十四条（节选）　县级以上人民政府可以对风景名胜区水体、重要渔业水体和其他具有特殊经济文化价值的水体划定保护区，并采取措施，保证保护区的水质符合规定用途的水环境质量标准。
许可条件与完整事项
-/
def check_92329498e39f_44 : Rule := ⟨.may, none, some "县级以上人民政府", .none, "对风景名胜区水体、重要渔业水体和其他具有特殊经济文化价值的水体划定保护区，并采取措施，保证保护区的水质符合规定用途的水环境质量标准"⟩
theorem rule_92329498e39f_44 (e : Evidence) :
    review check_92329498e39f_44 e = .allowed ↔ established check_92329498e39f_44 e :=
  established_iff check_92329498e39f_44 e
example : tests check_92329498e39f_44 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90b364017ee8
原文节选
第十一条（节选）　县级以上人民政府可以根据湿地生态保护需要，制定湿地周边产业布局、建设强度等方面的管控措施，保障湿地生态功能的完整性和可持续性。
许可条件与依据
-/
def check_5ff4e28f3b90_11 : Rule := ⟨.may, none, some "县级以上人民政府", .basis "根据湿地生态保护需要", "制定湿地周边产业布局、建设强度等方面的管控措施，保障湿地生态功能的完整性和可持续性"⟩
theorem rule_5ff4e28f3b90_11 (e : Evidence) :
    review check_5ff4e28f3b90_11 e = .allowed ↔ established check_5ff4e28f3b90_11 e :=
  established_iff check_5ff4e28f3b90_11 e
example : tests check_5ff4e28f3b90_11 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《海南省综合行政执法条例（试行）》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90a16f742f43
原文节选
第十二条（节选）　综合行政执法部门可以根据工作需要，按照规定聘用辅助人员，实行额度管理。
许可条件与依据
-/
def check_bd65ed9b2f8e_12 : Rule := ⟨.may, none, some "综合行政执法部门", .basis "根据工作需要", "按照规定聘用辅助人员，实行额度管理"⟩
theorem rule_bd65ed9b2f8e_12 (e : Evidence) :
    review check_bd65ed9b2f8e_12 e = .allowed ↔ established check_bd65ed9b2f8e_12 e :=
  established_iff check_bd65ed9b2f8e_12 e
example : tests check_bd65ed9b2f8e_12 =
    [.allowed, .outside, .outside, .allowed, .outside, .allowed, .pending, .pending, .outside] := by rfl

/- 《海南省综合行政执法条例（试行）》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c90a16f742f43
原文节选
第十九条（节选）　综合行政执法部门根据工作需要，可以向执法频率高、专业性强且监管与执法协同要求高的领域业务主管部门和乡镇、街道派驻执法队伍。
许可条件与完整事项
-/
def check_bd65ed9b2f8e_19 : Rule := ⟨.may, some "综合行政执法部门根据工作需要", none, .none, "向执法频率高、专业性强且监管与执法协同要求高的领域业务主管部门和乡镇、街道派驻执法队伍"⟩
theorem rule_bd65ed9b2f8e_19 (e : Evidence) :
    review check_bd65ed9b2f8e_19 e = .allowed ↔ established check_bd65ed9b2f8e_19 e :=
  established_iff check_bd65ed9b2f8e_19 e
example : tests check_bd65ed9b2f8e_19 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《海南省网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d94119de11c9e
原文节选
第五条（节选）　根据工作需要，可以在网格内划分若干微网格。
许可条件与完整事项
-/
def check_60bfad2c2212_5 : Rule := ⟨.may, some "根据工作需要", none, .none, "在网格内划分若干微网格"⟩
theorem rule_60bfad2c2212_5 (e : Evidence) :
    review check_60bfad2c2212_5 e = .allowed ↔ established check_60bfad2c2212_5 e :=
  established_iff check_60bfad2c2212_5 e
example : tests check_60bfad2c2212_5 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《海南省网格化服务管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d94119de11c9e
原文节选
第十九条（节选）　乡镇人民政府、街道办事处可以结合实际，按照有关规定为网格员履行职责办理人身意外伤害等商业保险。
许可条件与完整事项
-/
def check_60bfad2c2212_19 : Rule := ⟨.may, none, some "乡镇人民政府、街道办事处", .none, "结合实际，按照有关规定为网格员履行职责办理人身意外伤害等商业保险"⟩
theorem rule_60bfad2c2212_19 (e : Evidence) :
    review check_60bfad2c2212_19 e = .allowed ↔ established check_60bfad2c2212_19 e :=
  established_iff check_60bfad2c2212_19 e
example : tests check_60bfad2c2212_19 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff80818181951d9b0181a2f4b4e118ea
原文节选
第二十七条（节选）　自然保护区管理机构和有关自然保护区主管部门可以接受国内外组织和个人的捐赠，用于自然保护区的建设和管理。
许可条件与完整事项
-/
def check_91fccf5c65b4_27 : Rule := ⟨.may, none, some "自然保护区管理机构和有关自然保护区主管部门", .none, "接受国内外组织和个人的捐赠，用于自然保护区的建设和管理"⟩
theorem rule_91fccf5c65b4_27 (e : Evidence) :
    review check_91fccf5c65b4_27 e = .allowed ↔ established check_91fccf5c65b4_27 e :=
  established_iff check_91fccf5c65b4_27 e
example : tests check_91fccf5c65b4_27 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南省船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a066a66d8b748a
原文节选
第三十七条（节选）　海上搜救机构因船舶污染事故应急处置的需要，可以依法采取组织清除、打捞、拖航、引航、卸载等必要措施。
许可条件与完整事项
-/
def check_3ea86ae5dc84_37 : Rule := ⟨.may, some "海上搜救机构因船舶污染事故应急处置的需要", none, .none, "依法采取组织清除、打捞、拖航、引航、卸载等必要措施"⟩
theorem rule_3ea86ae5dc84_37 (e : Evidence) :
    review check_3ea86ae5dc84_37 e = .allowed ↔ established check_3ea86ae5dc84_37 e :=
  established_iff check_3ea86ae5dc84_37 e
example : tests check_3ea86ae5dc84_37 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《海南省铁路安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e1010497d3b40
原文节选
第十五条（节选）　情况紧急危及铁路安全的，铁路运输企业可以先行处置，并及时向林业等主管部门报告。
许可条件与完整事项
-/
def check_bdadb3aadfc6_15 : Rule := ⟨.may, some "情况紧急危及铁路安全的", some "铁路运输企业", .none, "先行处置，并及时向林业等主管部门报告"⟩
theorem rule_bdadb3aadfc6_15 (e : Evidence) :
    review check_bdadb3aadfc6_15 e = .allowed ↔ established check_bdadb3aadfc6_15 e :=
  established_iff check_bdadb3aadfc6_15 e
example : tests check_bdadb3aadfc6_15 =
    [.allowed, .outside, .outside, .outside, .allowed, .allowed, .pending, .pending, .outside] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第七条（节选）　取得法定检验授权的船舶检验机构可以开展国际船舶入级检验。
许可条件与完整事项
-/
def check_b4a055744cc3_7 : Rule := ⟨.may, none, some "取得法定检验授权的船舶检验机构", .none, "开展国际船舶入级检验"⟩
theorem rule_b4a055744cc3_7 (e : Evidence) :
    review check_b4a055744cc3_7 e = .allowed ↔ established check_b4a055744cc3_7 e :=
  established_iff check_b4a055744cc3_7 e
example : tests check_b4a055744cc3_7 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

/- 《海南自由贸易港国际船舶条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a6114a69c2c7c
原文节选
第二十二条（节选）　国际船舶登记机构和船舶检验机构可以按照有关规定核发国际船舶电子证书，电子证书与纸质证书具有同等法律效力。
许可条件与完整事项
-/
def check_b4a055744cc3_22 : Rule := ⟨.may, none, some "国际船舶登记机构和船舶检验机构", .none, "按照有关规定核发国际船舶电子证书，电子证书与纸质证书具有同等法律效力"⟩
theorem rule_b4a055744cc3_22 (e : Evidence) :
    review check_b4a055744cc3_22 e = .allowed ↔ established check_b4a055744cc3_22 e :=
  established_iff check_b4a055744cc3_22 e
example : tests check_b4a055744cc3_22 =
    [.allowed, .outside, .outside, .allowed, .allowed, .allowed, .allowed, .pending, .outside] := by rfl

end LocalLaw.Supplement
