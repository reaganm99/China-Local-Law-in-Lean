import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《武汉东湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0478eb3c2077c
原文节选
第四十三条（节选）　风景区管委会可以根据维护风景区公共秩序的需要，征求社会公众意见，
可选办理方式
-/
def check_423e666bec29_43 : Rule := ⟨"风景区管委会", none, some "根据维护风景区公共秩序的需要", .method, "征求", "社会公众意见"⟩
theorem rule_423e666bec29_43 (e : Evidence) (c : Claim) :
    review check_423e666bec29_43 e c = .supported ↔ supported check_423e666bec29_43 e c :=
  supported_iff check_423e666bec29_43 e c
example : tests check_423e666bec29_43 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市人民代表大会代表议案和建议工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281256d952e8
原文节选
第三十七条（节选）　市人民代表大会常务委员会会议、市人民代表大会常务委员会主任会议认为必要时，可以听取承办单位对议案和建议办理情况的汇报。
可选议事与提交程序
-/
def check_17f5b6d06518_37 : Rule := ⟨"市人民代表大会常务委员会会议、市人民代表大会常务委员会主任会议认为必要时，", none, none, .convene, "听取", "承办单位对议案和建议办理情况的汇报"⟩
theorem rule_17f5b6d06518_37 (e : Evidence) (c : Claim) :
    review check_17f5b6d06518_37 e c = .supported ↔ supported check_17f5b6d06518_37 e c :=
  supported_iff check_17f5b6d06518_37 e c
example : tests check_17f5b6d06518_37 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第七条（节选）　没有自行起草条件的，可以提出制定地方性法规的建议，
可选申请及提议
-/
def check_e5f148387d01_7 : Rule := ⟨"没有自行起草条件的，", none, none, .request, "提出", "制定地方性法规的建议"⟩
theorem rule_e5f148387d01_7 (e : Evidence) (c : Claim) :
    review check_e5f148387d01_7 e c = .supported ↔ supported check_e5f148387d01_7 e c :=
  supported_iff check_e5f148387d01_7 e c
example : tests check_e5f148387d01_7 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第十八条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_e5f148387d01_18 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_e5f148387d01_18 (e : Evidence) (c : Claim) :
    review check_e5f148387d01_18 e c = .supported ↔ supported check_e5f148387d01_18 e c :=
  supported_iff check_e5f148387d01_18 e c
example : tests check_e5f148387d01_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第二十三条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_e5f148387d01_23 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_e5f148387d01_23 (e : Evidence) (c : Claim) :
    review check_e5f148387d01_23 e c = .supported ↔ supported check_e5f148387d01_23 e c :=
  supported_iff check_e5f148387d01_23 e c
example : tests check_e5f148387d01_23 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第二十五条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_e5f148387d01_25 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_e5f148387d01_25 (e : Evidence) (c : Claim) :
    review check_e5f148387d01_25 e c = .supported ↔ supported check_e5f148387d01_25 e c :=
  supported_iff check_e5f148387d01_25 e c
example : tests check_e5f148387d01_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第三十一条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开全体会议，
可选议事与提交程序
-/
def check_e5f148387d01_31 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "全体会议"⟩
theorem rule_e5f148387d01_31 (e : Evidence) (c : Claim) :
    review check_e5f148387d01_31 e c = .supported ↔ supported check_e5f148387d01_31 e c :=
  supported_iff check_e5f148387d01_31 e c
example : tests check_e5f148387d01_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市人民代表大会及其常务委员会制定地方性法规办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e4f984eb6
原文节选
第三十七条（节选）　列入常务委员会会议议程的重要的或者人民群众普遍关心的地方性法规案，主任会议认为必要时，可以决定将地方性法规草案予以公布，
可选决策程序
-/
def check_e5f148387d01_37 : Rule := ⟨"列入常务委员会会议议程的重要的或者人民群众普遍关心的地方性法规案，主任会议认为必要时，", none, none, .decision, "决定", "将地方性法规草案予以公布"⟩
theorem rule_e5f148387d01_37 (e : Evidence) (c : Claim) :
    review check_e5f148387d01_37 e c = .supported ↔ supported check_e5f148387d01_37 e c :=
  supported_iff check_e5f148387d01_37 e c
example : tests check_e5f148387d01_37 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市供水条例》
https://flk.npc.gov.cn/detail?id=ff8081817c26c8b2017c5ec67acc4e46
原文节选
第三十七条（节选）　本市公共供水由政府主导，可以实行特许经营制度。
可选办理方式
-/
def check_91bbf04d9f30_37 : Rule := ⟨"本市公共供水由政府主导，", none, none, .method, "实行", "特许经营制度"⟩
theorem rule_91bbf04d9f30_37 (e : Evidence) (c : Claim) :
    review check_91bbf04d9f30_37 e c = .supported ↔ supported check_91bbf04d9f30_37 e c :=
  supported_iff check_91bbf04d9f30_37 e c
example : tests check_91bbf04d9f30_37 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec01982fffc181531a
原文节选
第三十一条（节选）　体育场馆自用的房产和土地，可以按照国家规定享受有关税收优惠。
可选办理方式
-/
def check_bb68b8c52b37_31 : Rule := ⟨"体育场馆自用的房产和土地，", none, some "按照国家规定", .method, "享受", "有关税收优惠"⟩
theorem rule_bb68b8c52b37_31 (e : Evidence) (c : Claim) :
    review check_bb68b8c52b37_31 e c = .supported ↔ supported check_bb68b8c52b37_31 e c :=
  supported_iff check_bb68b8c52b37_31 e c
example : tests check_bb68b8c52b37_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市城市桥梁隧道安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffe728b655d
原文节选
第六条（节选）　养护人可以通过招标等方式选择养护作业单位。
可选办理方式
-/
def check_3bfa5491c2b0_6 : Rule := ⟨"养护人", none, none, .method, "通过", "招标等方式选择养护作业单位"⟩
theorem rule_3bfa5491c2b0_6 (e : Evidence) (c : Claim) :
    review check_3bfa5491c2b0_6 e c = .supported ↔ supported check_3bfa5491c2b0_6 e c :=
  supported_iff check_3bfa5491c2b0_6 e c
example : tests check_3bfa5491c2b0_6 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=ff808181981b4d9801982ffea7616561
原文节选
第十六条（节选）　工会、共青团、妇女联合会、残疾人联合会、工商业联合会、消费者权益保护协会、法学会和行业协会等可以设立行业性、专业性人民调解组织，
可选组织及规划
-/
def check_a15f76180be2_16 : Rule := ⟨"工会、共青团、妇女联合会、残疾人联合会、工商业联合会、消费者权益保护协会、法学会和行业协会等", none, none, .organization, "设立", "行业性、专业性人民调解组织"⟩
theorem rule_a15f76180be2_16 (e : Evidence) (c : Claim) :
    review check_a15f76180be2_16 e c = .supported ↔ supported check_a15f76180be2_16 e c :=
  supported_iff check_a15f76180be2_16 e c
example : tests check_a15f76180be2_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f23594f84
原文节选
第十三条（节选）　中小企业符合国家产业政策和有关规定的技术改造项目，可以按照国家规定享受国产设备投资抵免企业所得税、免征进口设备关税和进口环节增值税等税收优惠。
可选办理方式
-/
def check_c73a0e131120_13 : Rule := ⟨"中小企业符合国家产业政策和有关规定的技术改造项目，", none, some "按照国家规定", .method, "享受", "国产设备投资抵免企业所得税、免征进口设备关税和进口环节增值税等税收优惠"⟩
theorem rule_c73a0e131120_13 (e : Evidence) (c : Claim) :
    review check_c73a0e131120_13 e c = .supported ↔ supported check_c73a0e131120_13 e c :=
  supported_iff check_c73a0e131120_13 e c
example : tests check_c73a0e131120_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181809e31380180a7ff7cbd4a2a
原文节选
第十五条（节选）　市、区红十字会可以依法进行募捐活动。
可选办理方式
-/
def check_40b5b63a820c_15 : Rule := ⟨"市、区红十字会", none, some "依法", .method, "进行", "募捐活动"⟩
theorem rule_40b5b63a820c_15 (e : Evidence) (c : Claim) :
    review check_40b5b63a820c_15 e c = .supported ↔ supported check_40b5b63a820c_15 e c :=
  supported_iff check_40b5b63a820c_15 e c
example : tests check_40b5b63a820c_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb00b501e
原文节选
第二十二条（节选）　工会可以建立劳动法律监督组织或者设立劳动法律监督员，
可选组织及规划
-/
def check_045fd4103b9f_22 : Rule := ⟨"工会", none, none, .organization, "建立", "劳动法律监督组织或者设立劳动法律监督员"⟩
theorem rule_045fd4103b9f_22 (e : Evidence) (c : Claim) :
    review check_045fd4103b9f_22 e c = .supported ↔ supported check_045fd4103b9f_22 e c :=
  supported_iff check_045fd4103b9f_22 e c
example : tests check_045fd4103b9f_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第十条（节选）　不具有完全民事行为能力人，在其监护人陪同下或者经其监护人同意，可以参加与其年龄、技能、体力和智力状况相适应的志愿服务活动。
可选议事与提交程序
-/
def check_365b5dc7a592_10 : Rule := ⟨"不具有完全民事行为能力人，在其监护人陪同下或者经其监护人同意，", none, none, .convene, "参加", "与其年龄、技能、体力和智力状况相适应的志愿服务活动"⟩
theorem rule_365b5dc7a592_10 (e : Evidence) (c : Claim) :
    review check_365b5dc7a592_10 e c = .supported ↔ supported check_365b5dc7a592_10 e c :=
  supported_iff check_365b5dc7a592_10 e c
example : tests check_365b5dc7a592_10 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第四十八条（节选）　志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，可以自行协商解决或者请求有关组织调解，
可选办理方式
-/
def check_365b5dc7a592_48 : Rule := ⟨"志愿者、志愿服务组织、志愿服务对象在志愿服务活动中发生争议的，", none, some "自行", .method, "协商", "解决或者请求有关组织调解"⟩
theorem rule_365b5dc7a592_48 (e : Evidence) (c : Claim) :
    review check_365b5dc7a592_48 e c = .supported ↔ supported check_365b5dc7a592_48 e c :=
  supported_iff check_365b5dc7a592_48 e c
example : tests check_365b5dc7a592_48 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280abda64bf2
原文节选
第三十条（节选）　涉及房屋共有部分的维修和治理，已缴纳住宅专项维修资金的，可以依法使用住宅专项维修资金。
可选办理方式
-/
def check_de65460be91e_30 : Rule := ⟨"涉及房屋共有部分的维修和治理，已缴纳住宅专项维修资金的，", none, some "依法", .method, "使用", "住宅专项维修资金"⟩
theorem rule_de65460be91e_30 (e : Evidence) (c : Claim) :
    review check_de65460be91e_30 e c = .supported ↔ supported check_de65460be91e_30 e c :=
  supported_iff check_de65460be91e_30 e c
example : tests check_de65460be91e_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第十九条（节选）　积极参加社会志愿服务活动的，有困难时可以申请优先获得志愿服务。
可选申请及提议
-/
def check_5d0326d43d71_19 : Rule := ⟨"积极参加社会志愿服务活动的，有困难时", none, none, .request, "申请", "优先获得志愿服务"⟩
theorem rule_5d0326d43d71_19 (e : Evidence) (c : Claim) :
    review check_5d0326d43d71_19 e c = .supported ↔ supported check_5d0326d43d71_19 e c :=
  supported_iff check_5d0326d43d71_19 e c
example : tests check_5d0326d43d71_19 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181821b2dcc018223741e5926df
原文节选
第二十四条（节选）　对个人文明行为可以给予奖金、荣誉表彰等奖励。
可选办理方式
-/
def check_5d0326d43d71_24 : Rule := ⟨"对个人文明行为", none, none, .method, "给予", "奖金、荣誉表彰等奖励"⟩
theorem rule_5d0326d43d71_24 (e : Evidence) (c : Claim) :
    review check_5d0326d43d71_24 e c = .supported ↔ supported check_5d0326d43d71_24 e c :=
  supported_iff check_5d0326d43d71_24 e c
example : tests check_5d0326d43d71_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0478c26177929
原文节选
第十三条（节选）　市、区人民政府依据重污染天气的预警等级，可以采取限制机动车行驶和非道路移动机械使用的应急措施，
可选办理方式
-/
def check_3e1c0df76e8c_13 : Rule := ⟨"市、区人民政府依据重污染天气的预警等级，", none, none, .method, "采取", "限制机动车行驶和非道路移动机械使用的应急措施"⟩
theorem rule_3e1c0df76e8c_13 (e : Evidence) (c : Claim) :
    review check_3e1c0df76e8c_13 e c = .supported ↔ supported check_3e1c0df76e8c_13 e c :=
  supported_iff check_3e1c0df76e8c_13 e c
example : tests check_3e1c0df76e8c_13 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市爱国卫生促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282e9af27201
原文节选
第三十六条（节选）　市、区爱卫会采取行政监督与社会监督相结合、定期检查与随机抽查相结合、明查与暗访相结合的方式对爱国卫生工作进行监督，可以委托第三方对爱国卫生工作开展情况提供评价意见。
可选委托、授权及邀请
-/
def check_bdb807bda002_36 : Rule := ⟨"市、区爱卫会采取行政监督与社会监督相结合、定期检查与随机抽查相结合、明查与暗访相结合的方式对爱国卫生工作进行监督，", none, none, .entrust, "委托", "第三方对爱国卫生工作开展情况提供评价意见"⟩
theorem rule_bdb807bda002_36 (e : Evidence) (c : Claim) :
    review check_bdb807bda002_36 e c = .supported ↔ supported check_bdb807bda002_36 e c :=
  supported_iff check_bdb807bda002_36 e c
example : tests check_bdb807bda002_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市献血条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101886a41eb2e0122
原文节选
第三条（节选）　既往无献血反应、多次献血的健康个人主动要求再次献血的，献血年龄可以延长至六十周岁。
可选决策程序
-/
def check_6e3473c9354e_3 : Rule := ⟨"既往无献血反应、多次献血的健康个人主动要求再次献血的，献血年龄", none, none, .decision, "延长", "至六十周岁"⟩
theorem rule_6e3473c9354e_3 (e : Evidence) (c : Claim) :
    review check_6e3473c9354e_3 e c = .supported ↔ supported check_6e3473c9354e_3 e c :=
  supported_iff check_6e3473c9354e_3 e c
example : tests check_6e3473c9354e_3 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e1b239cac21bb
原文节选
第二十二条（节选）　利用所在单位的物质技术条件完成的发明创造，单位与发明人或者设计人可以订立合同，
可选办理方式
-/
def check_be4e22bd5afe_22 : Rule := ⟨"利用所在单位的物质技术条件完成的发明创造，单位与发明人或者设计人", none, none, .method, "订立", "合同"⟩
theorem rule_be4e22bd5afe_22 (e : Evidence) (c : Claim) :
    review check_be4e22bd5afe_22 e c = .supported ↔ supported check_be4e22bd5afe_22 e c :=
  supported_iff check_be4e22bd5afe_22 e c
example : tests check_be4e22bd5afe_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a55644baf
原文节选
第二十条（节选）　对非物质文化遗产代表性项目数量集中、特色鲜明、形式和内涵保持完整的村镇、街区或者特定区域，市人民政府可以依法设立文化生态保护村落（街区），
可选组织及规划
-/
def check_4d444733aee1_20 : Rule := ⟨"对非物质文化遗产代表性项目数量集中、特色鲜明、形式和内涵保持完整的村镇、街区或者特定区域，市人民政府", none, some "依法", .organization, "设立", "文化生态保护村落（街区）"⟩
theorem rule_4d444733aee1_20 (e : Evidence) (c : Claim) :
    review check_4d444733aee1_20 e c = .supported ↔ supported check_4d444733aee1_20 e c :=
  supported_iff check_4d444733aee1_20 e c
example : tests check_4d444733aee1_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第十八条（节选）　台湾同胞投资者可以依法申请在本市设立台湾同胞子女学校。
可选申请及提议
-/
def check_22888001b60e_18 : Rule := ⟨"台湾同胞投资者", none, some "依法", .request, "申请", "在本市设立台湾同胞子女学校"⟩
theorem rule_22888001b60e_18 (e : Evidence) (c : Claim) :
    review check_22888001b60e_18 e c = .supported ↔ supported check_22888001b60e_18 e c :=
  supported_iff check_22888001b60e_18 e c
example : tests check_22888001b60e_18 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉市鼓励和保护台湾同胞投资办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804915c4630
原文节选
第十九条（节选）　台湾同胞投资者及其随行眷属，可以按照有关规定申请在本市定居。
可选申请及提议
-/
def check_22888001b60e_19 : Rule := ⟨"台湾同胞投资者及其随行眷属，", none, some "按照有关规定", .request, "申请", "在本市定居"⟩
theorem rule_22888001b60e_19 (e : Evidence) (c : Claim) :
    review check_22888001b60e_19 e c = .supported ↔ supported check_22888001b60e_19 e c :=
  supported_iff check_22888001b60e_19 e c
example : tests check_22888001b60e_19 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《武汉经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178621c60d30770
原文节选
第十二条（节选）　开发区内可以建立会计师事务所、审计事务所、律师事务所和其他咨询、服务机构。
可选组织及规划
-/
def check_159c8e3f5e67_12 : Rule := ⟨"开发区内", none, none, .organization, "建立", "会计师事务所、审计事务所、律师事务所和其他咨询、服务机构"⟩
theorem rule_159c8e3f5e67_12 (e : Evidence) (c : Claim) :
    review check_159c8e3f5e67_12 e c = .supported ↔ supported check_159c8e3f5e67_12 e c :=
  supported_iff check_159c8e3f5e67_12 e c
example : tests check_159c8e3f5e67_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
