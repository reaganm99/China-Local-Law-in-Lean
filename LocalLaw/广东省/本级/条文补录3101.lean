import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第二十五条（节选）　境外货物进入广州南沙保税港区、深圳前海湾保税港区、珠海横琴新区片区（以下统称围网区域），可以实行先入围网区域、再报关的通关模式，
可选办理方式
-/
def check_15853e7aa7af_25 : Rule := ⟨"境外货物进入广州南沙保税港区、深圳前海湾保税港区、珠海横琴新区片区（以下统称围网区域），", none, none, .method, "实行", "先入围网区域、再报关的通关模式"⟩
theorem rule_15853e7aa7af_25 (e : Evidence) (c : Claim) :
    review check_15853e7aa7af_25 e c = .supported ↔ supported check_15853e7aa7af_25 e c :=
  supported_iff check_15853e7aa7af_25 e c
example : tests check_15853e7aa7af_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a4905d1390435
原文节选
第三十四条（节选）　情况复杂需要延长期限的，经本部门负责人批准，可以延长三个月。
可选决策程序
-/
def check_507b1c70ffe5_34 : Rule := ⟨"情况复杂需要延长期限的，经本部门负责人批准，", some "经本部门负责人批准", none, .decision, "延长", "三个月"⟩
theorem rule_507b1c70ffe5_34 (e : Evidence) (c : Claim) :
    review check_507b1c70ffe5_34 e c = .supported ↔ supported check_507b1c70ffe5_34 e c :=
  supported_iff check_507b1c70ffe5_34 e c
example : tests check_507b1c70ffe5_34 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第三十八条（节选）　县级以上人民政府按照有关规定经报批可以制定人才荣誉和奖励政策，
可选组织及规划
-/
def check_e065a9c9c60c_38 : Rule := ⟨"县级以上人民政府按照有关规定经报批", none, none, .organization, "制定", "人才荣誉和奖励政策"⟩
theorem rule_e065a9c9c60c_38 (e : Evidence) (c : Claim) :
    review check_e065a9c9c60c_38 e c = .supported ↔ supported check_e065a9c9c60c_38 e c :=
  supported_iff check_e065a9c9c60c_38 e c
example : tests check_e065a9c9c60c_38 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省人才发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167ba2b6c41254d
原文节选
第四十一条（节选）　科技成果可以通过协议定价、技术市场挂牌交易、拍卖等方式转让转化。
可选办理方式
-/
def check_e065a9c9c60c_41 : Rule := ⟨"科技成果", none, none, .method, "通过", "协议定价、技术市场挂牌交易、拍卖等方式转让转化"⟩
theorem rule_e065a9c9c60c_41 (e : Evidence) (c : Claim) :
    review check_e065a9c9c60c_41 e c = .supported ↔ supported check_e065a9c9c60c_41 e c :=
  supported_iff check_e065a9c9c60c_41 e c
example : tests check_e065a9c9c60c_41 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第十一条（节选）　主任可以委托副主任主持会议。
可选委托、授权及邀请
-/
def check_b244498400a5_11 : Rule := ⟨"主任", none, none, .entrust, "委托", "副主任主持会议"⟩
theorem rule_b244498400a5_11 (e : Evidence) (c : Claim) :
    review check_b244498400a5_11 e c = .supported ↔ supported check_b244498400a5_11 e c :=
  supported_iff check_b244498400a5_11 e c
example : tests check_b244498400a5_11 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818774f54101878ce3207024fb
原文节选
第二十三条（节选）　内容相关联的议案可以合并说明。
可选办理方式
-/
def check_b244498400a5_23 : Rule := ⟨"内容相关联的议案", none, none, .method, "合并", "说明"⟩
theorem rule_b244498400a5_23 (e : Evidence) (c : Claim) :
    review check_b244498400a5_23 e c = .supported ↔ supported check_b244498400a5_23 e c :=
  supported_iff check_b244498400a5_23 e c
example : tests check_b244498400a5_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第十四条（节选）　秘书处可以设立若干会务组，
可选组织及规划
-/
def check_716516e12e56_14 : Rule := ⟨"秘书处", none, none, .organization, "设立", "若干会务组"⟩
theorem rule_716516e12e56_14 (e : Evidence) (c : Claim) :
    review check_716516e12e56_14 e c = .supported ↔ supported check_716516e12e56_14 e c :=
  supported_iff check_716516e12e56_14 e c
example : tests check_716516e12e56_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017ee173276a5fc5
原文节选
第二十八条（节选）　列入会议议程的议案，在审议中有重大问题需要进一步研究的，由主席团提议经大会全体会议决定，可以授权省人民代表大会常务委员会审议决定，
可选委托、授权及邀请
-/
def check_716516e12e56_28 : Rule := ⟨"列入会议议程的议案，在审议中有重大问题需要进一步研究的，由主席团提议经大会全体会议决定，", none, none, .entrust, "授权", "省人民代表大会常务委员会审议决定"⟩
theorem rule_716516e12e56_28 (e : Evidence) (c : Claim) :
    review check_716516e12e56_28 e c = .supported ↔ supported check_716516e12e56_28 e c :=
  supported_iff check_716516e12e56_28 e c
example : tests check_716516e12e56_28 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第二十五条（节选）　集体协商未达成一致意见的，经双方同意，可以中止协商并商定恢复协商的时间。
可选决策程序
-/
def check_bc12a371715c_25 : Rule := ⟨"集体协商未达成一致意见的，经双方同意，", some "经双方同意", none, .decision, "中止", "协商并商定恢复协商的时间"⟩
theorem rule_bc12a371715c_25 (e : Evidence) (c : Claim) :
    review check_bc12a371715c_25 e c = .supported ↔ supported check_bc12a371715c_25 e c :=
  supported_iff check_bc12a371715c_25 e c
example : tests check_bc12a371715c_25 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837cf697754
原文节选
第三十八条（节选）　因履行集体合同发生争议，经协商解决不成的，工会或者企业可以依法申请仲裁、提起诉讼。
可选申请及提议
-/
def check_bc12a371715c_38 : Rule := ⟨"因履行集体合同发生争议，经协商解决不成的，工会或者企业", none, some "依法", .request, "申请", "仲裁、提起诉讼"⟩
theorem rule_bc12a371715c_38 (e : Evidence) (c : Claim) :
    review check_bc12a371715c_38 e c = .supported ↔ supported check_bc12a371715c_38 e c :=
  supported_iff check_bc12a371715c_38 e c
example : tests check_bc12a371715c_38 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec461599e2002
原文节选
第二十条（节选）　市、县、区人民政府可以根据实际情况，设立中小企业发展基金或者创业引导基金。
可选组织及规划
-/
def check_319a5831a2b3_20 : Rule := ⟨"市、县、区人民政府", none, some "根据实际情况", .organization, "设立", "中小企业发展基金或者创业引导基金"⟩
theorem rule_319a5831a2b3_20 (e : Evidence) (c : Claim) :
    review check_319a5831a2b3_20 e c = .supported ↔ supported check_319a5831a2b3_20 e c :=
  supported_iff check_319a5831a2b3_20 e c
example : tests check_319a5831a2b3_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省促进港澳青年在粤港澳大湾区内地九市就业创业条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915507419e07c1
原文节选
第二十六条（节选）　在内地九市创业或者灵活就业的港澳青年可以按照规定参加职工基本养老保险、职工基本医疗保险和失业保险。
可选议事与提交程序
-/
def check_7f7d8a5744a6_26 : Rule := ⟨"在内地九市创业或者灵活就业的港澳青年", none, some "按照规定", .convene, "参加", "职工基本养老保险、职工基本医疗保险和失业保险"⟩
theorem rule_7f7d8a5744a6_26 (e : Evidence) (c : Claim) :
    review check_7f7d8a5744a6_26 e c = .supported ↔ supported check_7f7d8a5744a6_26 e c :=
  supported_iff check_7f7d8a5744a6_26 e c
example : tests check_7f7d8a5744a6_26 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f215e010e1a6b
原文节选
第四十二条（节选）　科技人员面向企业、事业单位和其他生产经营者开展技术开发、技术咨询、技术服务、技术培训等促进科技成果转化的合作活动，可以按照《中华人民共和国促进科技成果转化法》等有关规定给予奖励和报酬。
可选办理方式
-/
def check_2f3252d08cc9_42 : Rule := ⟨"科技人员面向企业、事业单位和其他生产经营者开展技术开发、技术咨询、技术服务、技术培训等促进科技成果转化的合作活动，", none, some "按照《中华人民共和国促进科技成果转化法》等有关规定", .method, "给予", "奖励和报酬"⟩
theorem rule_2f3252d08cc9_42 (e : Evidence) (c : Claim) :
    review check_2f3252d08cc9_42 e c = .supported ↔ supported check_2f3252d08cc9_42 e c :=
  supported_iff check_2f3252d08cc9_42 e c
example : tests check_2f3252d08cc9_42 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省促进粤港澳大湾区内地九市轨道交通发展条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a48d8f0217182
原文节选
第十六条（节选）　因自然灾害、恶劣气象条件、重大安全事故等突发事件危及轨道交通安全的，轨道交通运营单位可以暂停线路运营或者部分区段运营，
可选决策程序
-/
def check_aa3c24ee55fb_16 : Rule := ⟨"因自然灾害、恶劣气象条件、重大安全事故等突发事件危及轨道交通安全的，轨道交通运营单位", none, none, .decision, "暂停", "线路运营或者部分区段运营"⟩
theorem rule_aa3c24ee55fb_16 (e : Evidence) (c : Claim) :
    review check_aa3c24ee55fb_16 e c = .supported ↔ supported check_aa3c24ee55fb_16 e c :=
  supported_iff check_aa3c24ee55fb_16 e c
example : tests check_aa3c24ee55fb_16 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d2c313532d3
原文节选
第三十二条（节选）　省人民政府交通主管部门对本行政区域内的政府还贷公路，可以实行统一管理、统一贷款、统一还款。
可选办理方式
-/
def check_98c9515980b5_32 : Rule := ⟨"省人民政府交通主管部门对本行政区域内的政府还贷公路，", none, none, .method, "实行", "统一管理、统一贷款、统一还款"⟩
theorem rule_98c9515980b5_32 (e : Evidence) (c : Claim) :
    review check_98c9515980b5_32 e c = .supported ↔ supported check_98c9515980b5_32 e c :=
  supported_iff check_98c9515980b5_32 e c
example : tests check_98c9515980b5_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省养老服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f90762126a4a
原文节选
第五十九条（节选）　社会力量设立的公益性养老机构、医养结合机构与政府设立的养老机构、医养结合机构享受相同的土地使用政策，可以依法使用国有划拨土地或者农民集体所有的土地；
可选办理方式
-/
def check_5097f06455cc_59 : Rule := ⟨"社会力量设立的公益性养老机构、医养结合机构与政府设立的养老机构、医养结合机构享受相同的土地使用政策，", none, some "依法", .method, "使用", "国有划拨土地或者农民集体所有的土地"⟩
theorem rule_5097f06455cc_59 (e : Evidence) (c : Claim) :
    review check_5097f06455cc_59 e c = .supported ↔ supported check_5097f06455cc_59 e c :=
  supported_iff check_5097f06455cc_59 e c
example : tests check_5097f06455cc_59 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省农村公路条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b457286df1db2
原文节选
第二十五条（节选）　建设单位可以组织设计、施工单位将符合农村公路规划的施工便道按照公路工程技术标准进行建设，
可选组织及规划
-/
def check_03304b9e1c24_25 : Rule := ⟨"建设单位", none, none, .organization, "组织", "设计、施工单位将符合农村公路规划的施工便道按照公路工程技术标准进行建设"⟩
theorem rule_03304b9e1c24_25 (e : Evidence) (c : Claim) :
    review check_03304b9e1c24_25 e c = .supported ↔ supported check_03304b9e1c24_25 e c :=
  supported_iff check_03304b9e1c24_25 e c
example : tests check_03304b9e1c24_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285733a81686
原文节选
第二十七条（节选）　可行性研究可以委托具备法定资质的第三方进行。
可选委托、授权及邀请
-/
def check_4726bd58a5b3_27 : Rule := ⟨"可行性研究", none, none, .entrust, "委托", "具备法定资质的第三方进行"⟩
theorem rule_4726bd58a5b3_27 (e : Evidence) (c : Claim) :
    review check_4726bd58a5b3_27 e c = .supported ↔ supported check_4726bd58a5b3_27 e c :=
  supported_iff check_4726bd58a5b3_27 e c
example : tests check_4726bd58a5b3_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b4575badb1e08
原文节选
第三十一条（节选）　下级人力资源社会保障行政部门认为案情重大的案件，可以提请上级人力资源社会保障行政部门办理。
可选议事与提交程序
-/
def check_65bb8addd3c0_31 : Rule := ⟨"下级人力资源社会保障行政部门认为案情重大的案件，", none, none, .convene, "提请", "上级人力资源社会保障行政部门办理"⟩
theorem rule_65bb8addd3c0_31 (e : Evidence) (c : Claim) :
    review check_65bb8addd3c0_31 e c = .supported ↔ supported check_65bb8addd3c0_31 e c :=
  supported_iff check_65bb8addd3c0_31 e c
example : tests check_65bb8addd3c0_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191550208ce078e
原文节选
第二十二条（节选）　在开展依申请审查、主动审查、移送审查过程中，发现其他规范性文件存在共性问题的，可以一并进行专项审查。
可选办理方式
-/
def check_b392c501fc4c_22 : Rule := ⟨"在开展依申请审查、主动审查、移送审查过程中，发现其他规范性文件存在共性问题的，", none, some "一并", .method, "进行", "专项审查"⟩
theorem rule_b392c501fc4c_22 (e : Evidence) (c : Claim) :
    review check_b392c501fc4c_22 e c = .supported ↔ supported check_b392c501fc4c_22 e c :=
  supported_iff check_b392c501fc4c_22 e c
example : tests check_b392c501fc4c_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省各级人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161289156234800
原文节选
第十六条（节选）　人大常委会对提请讨论、决定的重大事项，根据法律、法规和实际情况，可以依法作出决定决议或者在地方性法规中作出规定，
可选决策程序
-/
def check_5feec32a7dcd_16 : Rule := ⟨"人大常委会对提请讨论、决定的重大事项，根据法律、法规和实际情况，", none, some "依法", .decision, "作出", "决定决议或者在地方性法规中作出规定"⟩
theorem rule_5feec32a7dcd_16 (e : Evidence) (c : Claim) :
    review check_5feec32a7dcd_16 e c = .supported ↔ supported check_5feec32a7dcd_16 e c :=
  supported_iff check_5feec32a7dcd_16 e c
example : tests check_5feec32a7dcd_16 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612846d5c605f2
原文节选
第十二条（节选）　不设区的市、市辖区、县、自治县人民代表大会和乡、民族乡、镇人民代表大会同时换届选举时，不设区的市、市辖区、县、自治县选举委员会可以委托乡、民族乡、镇选举委员会办理人民代表大会代表的选举工作，
可选委托、授权及邀请
-/
def check_de57a38d7235_12 : Rule := ⟨"不设区的市、市辖区、县、自治县人民代表大会和乡、民族乡、镇人民代表大会同时换届选举时，不设区的市、市辖区、县、自治县选举委员会", none, none, .entrust, "委托", "乡、民族乡、镇选举委员会办理人民代表大会代表的选举工作"⟩
theorem rule_de57a38d7235_12 (e : Evidence) (c : Claim) :
    review check_de57a38d7235_12 e c = .supported ↔ supported check_de57a38d7235_12 e c :=
  supported_iff check_de57a38d7235_12 e c
example : tests check_de57a38d7235_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第三十一条（节选）　补偿登记办理过程，可以采用邀请公证机构现场公证等形式进行记录。
可选办理方式
-/
def check_1495b88b4382_31 : Rule := ⟨"补偿登记办理过程，", none, none, .method, "采用", "邀请公证机构现场公证等形式进行记录"⟩
theorem rule_1495b88b4382_31 (e : Evidence) (c : Claim) :
    review check_1495b88b4382_31 e c = .supported ↔ supported check_1495b88b4382_31 e c :=
  supported_iff check_1495b88b4382_31 e c
example : tests check_1495b88b4382_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb0181709149613fb6
原文节选
第四十三条（节选）　对进城落户的农村村民，可以通过多种方式鼓励其依法自愿有偿退出宅基地。
可选办理方式
-/
def check_1495b88b4382_43 : Rule := ⟨"对进城落户的农村村民，", none, none, .method, "通过", "多种方式鼓励其依法自愿有偿退出宅基地"⟩
theorem rule_1495b88b4382_43 (e : Evidence) (c : Claim) :
    review check_1495b88b4382_43 e c = .supported ↔ supported check_1495b88b4382_43 e c :=
  supported_iff check_1495b88b4382_43 e c
example : tests check_1495b88b4382_43 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第二十七条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的省人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_a9ef6a47ad76_27 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的省人民代表大会代表参加"⟩
theorem rule_a9ef6a47ad76_27 (e : Evidence) (c : Claim) :
    review check_a9ef6a47ad76_27 e c = .supported ↔ supported check_a9ef6a47ad76_27 e c :=
  supported_iff check_a9ef6a47ad76_27 e c
example : tests check_a9ef6a47ad76_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第三十四条（节选）　列入省人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_a9ef6a47ad76_34 : Rule := ⟨"列入省人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_a9ef6a47ad76_34 (e : Evidence) (c : Claim) :
    review check_a9ef6a47ad76_34 e c = .supported ↔ supported check_a9ef6a47ad76_34 e c :=
  supported_iff check_a9ef6a47ad76_34 e c
example : tests check_a9ef6a47ad76_34 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第三十六条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_a9ef6a47ad76_36 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_a9ef6a47ad76_36 (e : Evidence) (c : Claim) :
    review check_a9ef6a47ad76_36 e c = .supported ↔ supported check_a9ef6a47ad76_36 e c :=
  supported_iff check_a9ef6a47ad76_36 e c
example : tests check_a9ef6a47ad76_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第五十二条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_a9ef6a47ad76_52 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_a9ef6a47ad76_52 (e : Evidence) (c : Claim) :
    review check_a9ef6a47ad76_52 e c = .supported ↔ supported check_a9ef6a47ad76_52 e c :=
  supported_iff check_a9ef6a47ad76_52 e c
example : tests check_a9ef6a47ad76_52 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第六十二条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_a9ef6a47ad76_62 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对该法规草案的必要性、可行性和合法性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_a9ef6a47ad76_62 (e : Evidence) (c : Claim) :
    review check_a9ef6a47ad76_62 e c = .supported ↔ supported check_a9ef6a47ad76_62 e c :=
  supported_iff check_a9ef6a47ad76_62 e c
example : tests check_a9ef6a47ad76_62 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第六十四条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_a9ef6a47ad76_64 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_a9ef6a47ad76_64 (e : Evidence) (c : Claim) :
    review check_a9ef6a47ad76_64 e c = .supported ↔ supported check_a9ef6a47ad76_64 e c :=
  supported_iff check_a9ef6a47ad76_64 e c
example : tests check_a9ef6a47ad76_64 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第六十五条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_a9ef6a47ad76_65 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_a9ef6a47ad76_65 (e : Evidence) (c : Claim) :
    review check_a9ef6a47ad76_65 e c = .supported ↔ supported check_a9ef6a47ad76_65 e c :=
  supported_iff check_a9ef6a47ad76_65 e c
example : tests check_a9ef6a47ad76_65 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第七十一条（节选）　地方性法规案的论证、评估和地方性法规的立法后评估，可以根据实际需要，委托有关专家、教学科研单位、社会组织等进行，
可选委托、授权及邀请
-/
def check_a9ef6a47ad76_71 : Rule := ⟨"地方性法规案的论证、评估和地方性法规的立法后评估，", none, some "根据实际需要", .entrust, "委托", "有关专家、教学科研单位、社会组织等进行"⟩
theorem rule_a9ef6a47ad76_71 (e : Evidence) (c : Claim) :
    review check_a9ef6a47ad76_71 e c = .supported ↔ supported check_a9ef6a47ad76_71 e c :=
  supported_iff check_a9ef6a47ad76_71 e c
example : tests check_a9ef6a47ad76_71 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第七十五条（节选）　设区的市可以建立区域协同立法工作机制。
可选组织及规划
-/
def check_a9ef6a47ad76_75 : Rule := ⟨"设区的市", none, none, .organization, "建立", "区域协同立法工作机制"⟩
theorem rule_a9ef6a47ad76_75 (e : Evidence) (c : Claim) :
    review check_a9ef6a47ad76_75 e c = .supported ↔ supported check_a9ef6a47ad76_75 e c :=
  supported_iff check_a9ef6a47ad76_75 e c
example : tests check_a9ef6a47ad76_75 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37b0b2101ee0
原文节选
第一百零四条（节选）　省人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用省的地方性法规的部分规定。
可选决策程序
-/
def check_a9ef6a47ad76_104 : Rule := ⟨"省人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用省的地方性法规的部分规定"⟩
theorem rule_a9ef6a47ad76_104 (e : Evidence) (c : Claim) :
    review check_a9ef6a47ad76_104 e c = .supported ↔ supported check_a9ef6a47ad76_104 e c :=
  supported_iff check_a9ef6a47ad76_104 e c
example : tests check_a9ef6a47ad76_104 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194831e24d97a56
原文节选
第二十三条（节选）　领取失业保险金期间的失业人员以及参加失业保险的职工，可以按照国家和省有关规定领取失业保险职业技能提升补贴。
可选办理方式
-/
def check_9a248f14b8e5_23 : Rule := ⟨"领取失业保险金期间的失业人员以及参加失业保险的职工，", none, some "按照国家和省有关规定", .method, "领取", "失业保险职业技能提升补贴"⟩
theorem rule_9a248f14b8e5_23 (e : Evidence) (c : Claim) :
    review check_9a248f14b8e5_23 e c = .supported ↔ supported check_9a248f14b8e5_23 e c :=
  supported_iff check_9a248f14b8e5_23 e c
example : tests check_9a248f14b8e5_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省安全生产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128928ec4492d
原文节选
第四十三条（节选）　负责事故调查的人民政府可以直接组织事故调查组进行调查，
可选组织及规划
-/
def check_030df7071791_43 : Rule := ⟨"负责事故调查的人民政府", none, some "直接", .organization, "组织", "事故调查组进行调查"⟩
theorem rule_030df7071791_43 (e : Evidence) (c : Claim) :
    review check_030df7071791_43 e c = .supported ↔ supported check_030df7071791_43 e c :=
  supported_iff check_030df7071791_43 e c
example : tests check_030df7071791_43 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b696903bf3a22
原文节选
第四十一条（节选）　宗教团体、宗教院校或者宗教活动场所可以选择货币补偿，
可选办理方式
-/
def check_64a6d65d61f0_41 : Rule := ⟨"宗教团体、宗教院校或者宗教活动场所", none, none, .method, "选择", "货币补偿"⟩
theorem rule_64a6d65d61f0_41 (e : Evidence) (c : Claim) :
    review check_64a6d65d61f0_41 e c = .supported ↔ supported check_64a6d65d61f0_41 e c :=
  supported_iff check_64a6d65d61f0_41 e c
example : tests check_64a6d65d61f0_41 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省实施《中华人民共和国人民调解法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e754b42680
原文节选
第八条（节选）　乡镇、街道、企业事业单位、社会团体或者其他组织根据需要可以设立人民调解委员会。
可选组织及规划
-/
def check_7bba3c8420ee_8 : Rule := ⟨"乡镇、街道、企业事业单位、社会团体或者其他组织根据需要", none, none, .organization, "设立", "人民调解委员会"⟩
theorem rule_7bba3c8420ee_8 (e : Evidence) (c : Claim) :
    review check_7bba3c8420ee_8 e c = .supported ↔ supported check_7bba3c8420ee_8 e c :=
  supported_iff check_7bba3c8420ee_8 e c
example : tests check_7bba3c8420ee_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017409e098d450d8
原文节选
第三十六条（节选）　在涉及家庭暴力民事诉讼中，家庭暴力受害人因客观原因不能自行收集证据的，可以委托律师依法调查收集相关证据。
可选委托、授权及邀请
-/
def check_ba712d508c39_36 : Rule := ⟨"在涉及家庭暴力民事诉讼中，家庭暴力受害人因客观原因不能自行收集证据的，", none, none, .entrust, "委托", "律师依法调查收集相关证据"⟩
theorem rule_ba712d508c39_36 (e : Evidence) (c : Claim) :
    review check_ba712d508c39_36 e c = .supported ↔ supported check_ba712d508c39_36 e c :=
  supported_iff check_ba712d508c39_36 e c
example : tests check_ba712d508c39_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ff63b7f73
原文节选
第二十二条（节选）　台湾同胞投资企业集中的市，可以依法成立台湾同胞投资企业协会。
可选组织及规划
-/
def check_96c1fcec6903_22 : Rule := ⟨"台湾同胞投资企业集中的市，", none, some "依法", .organization, "成立", "台湾同胞投资企业协会"⟩
theorem rule_96c1fcec6903_22 (e : Evidence) (c : Claim) :
    review check_96c1fcec6903_22 e c = .supported ↔ supported check_96c1fcec6903_22 e c :=
  supported_iff check_96c1fcec6903_22 e c
example : tests check_96c1fcec6903_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c5d1e4fad31b8
原文节选
第七条（节选）　乡镇（街道）以及企业或者职工较多的村（社区）可以建立基层工会的联合会。
可选组织及规划
-/
def check_9aa041a76dfb_7 : Rule := ⟨"乡镇（街道）以及企业或者职工较多的村（社区）", none, none, .organization, "建立", "基层工会的联合会"⟩
theorem rule_9aa041a76dfb_7 (e : Evidence) (c : Claim) :
    review check_9aa041a76dfb_7 e c = .supported ↔ supported check_9aa041a76dfb_7 e c :=
  supported_iff check_9aa041a76dfb_7 e c
example : tests check_9aa041a76dfb_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167f90f274268e4
原文节选
第十条（节选）　招标人具有与招标项目规模和复杂程度相适应的经济、工程技术、概预算、财务和管理等方面的专业人员，以及三名以上具有同类项目招标经历的人员，可以自行办理招标事宜。
可选组织及规划
-/
def check_5a53884468f0_10 : Rule := ⟨"招标人具有与招标项目规模和复杂程度相适应的经济、工程技术、概预算、财务和管理等方面的专业人员，以及三名以上具有同类项目招标经历的人员，", none, some "自行", .organization, "办理", "招标事宜"⟩
theorem rule_5a53884468f0_10 (e : Evidence) (c : Claim) :
    review check_5a53884468f0_10 e c = .supported ↔ supported check_5a53884468f0_10 e c :=
  supported_iff check_5a53884468f0_10 e c
example : tests check_5a53884468f0_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195fac2954b3fcd
原文节选
第二十二条（节选）　县级以上人民政府可以结合当地实际情况和需要，通过政府购买服务或者依托高等学校、青少年宫等途径和方式确定家庭教育指导机构。
可选办理方式
-/
def check_b7f049e921a7_22 : Rule := ⟨"县级以上人民政府", none, some "结合当地实际情况和需要", .method, "通过", "政府购买服务或者依托高等学校、青少年宫等途径和方式确定家庭教育指导机构"⟩
theorem rule_b7f049e921a7_22 (e : Evidence) (c : Claim) :
    review check_b7f049e921a7_22 e c = .supported ↔ supported check_b7f049e921a7_22 e c :=
  supported_iff check_b7f049e921a7_22 e c
example : tests check_b7f049e921a7_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省归侨侨眷权益保护实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284fe24c0faf
原文节选
第五条（节选）　各级归国华侨联合会可以依法推荐归侨、侨眷代表候选人。
可选申请及提议
-/
def check_a17c065ff8c9_5 : Rule := ⟨"各级归国华侨联合会", none, some "依法", .request, "推荐", "归侨、侨眷代表候选人"⟩
theorem rule_a17c065ff8c9_5 (e : Evidence) (c : Claim) :
    review check_a17c065ff8c9_5 e c = .supported ↔ supported check_a17c065ff8c9_5 e c :=
  supported_iff check_a17c065ff8c9_5 e c
example : tests check_a17c065ff8c9_5 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第十四条（节选）　少数民族学生较多的小学，经县级以上教育行政主管部门批准，可以设立民族小学。
可选组织及规划
-/
def check_6476eff2df5f_14 : Rule := ⟨"少数民族学生较多的小学，经县级以上教育行政主管部门批准，", some "经县级以上教育行政主管部门批准", none, .organization, "设立", "民族小学"⟩
theorem rule_6476eff2df5f_14 (e : Evidence) (c : Claim) :
    review check_6476eff2df5f_14 e c = .supported ↔ supported check_6476eff2df5f_14 e c :=
  supported_iff check_6476eff2df5f_14 e c
example : tests check_6476eff2df5f_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055ab37e78eb
原文节选
第十七条（节选）　家庭经济困难的散居少数民族学生，可以按照国家和省有关规定享受学生资助政策。
可选办理方式
-/
def check_6476eff2df5f_17 : Rule := ⟨"家庭经济困难的散居少数民族学生，", none, some "按照国家和省有关规定", .method, "享受", "学生资助政策"⟩
theorem rule_6476eff2df5f_17 (e : Evidence) (c : Claim) :
    review check_6476eff2df5f_17 e c = .supported ↔ supported check_6476eff2df5f_17 e c :=
  supported_iff check_6476eff2df5f_17 e c
example : tests check_6476eff2df5f_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省机动车排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533f105753c14
原文节选
第十六条（节选）　省生态环境主管部门和省市场监督管理部门可以根据国家有关规定，选择适合本省实际的机动车排气污染检测方法，
可选办理方式
-/
def check_648788fd1c7e_16 : Rule := ⟨"省生态环境主管部门和省市场监督管理部门", none, some "根据国家有关规定", .method, "选择", "适合本省实际的机动车排气污染检测方法"⟩
theorem rule_648788fd1c7e_16 (e : Evidence) (c : Claim) :
    review check_648788fd1c7e_16 e c = .supported ↔ supported check_648788fd1c7e_16 e c :=
  supported_iff check_648788fd1c7e_16 e c
example : tests check_648788fd1c7e_16 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第九条（节选）　村民选举委员会成员可以通过召开村民会议或者村民代表会议无记名投票推选产生，
可选办理方式
-/
def check_d7af62f10d57_9 : Rule := ⟨"村民选举委员会成员", none, none, .method, "通过", "召开村民会议或者村民代表会议无记名投票推选产生"⟩
theorem rule_d7af62f10d57_9 (e : Evidence) (c : Claim) :
    review check_d7af62f10d57_9 e c = .supported ↔ supported check_d7af62f10d57_9 e c :=
  supported_iff check_d7af62f10d57_9 e c
example : tests check_d7af62f10d57_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695b683c3819
原文节选
第十条（节选）　村民选举委员会成员的分工可以通过内部协商或者投票决定，
可选办理方式
-/
def check_d7af62f10d57_10 : Rule := ⟨"村民选举委员会成员的分工", none, none, .method, "通过", "内部协商或者投票决定"⟩
theorem rule_d7af62f10d57_10 (e : Evidence) (c : Claim) :
    review check_d7af62f10d57_10 e c = .supported ↔ supported check_d7af62f10d57_10 e c :=
  supported_iff check_d7af62f10d57_10 e c
example : tests check_d7af62f10d57_10 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省林木林地权属争议调解处理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d73256c4111dd
原文节选
第四十一条（节选）　人民政府作出行政裁决前，调处机构可以组织质证，
可选组织及规划
-/
def check_49b213a3db02_41 : Rule := ⟨"人民政府作出行政裁决前，调处机构", none, none, .organization, "组织", "质证"⟩
theorem rule_49b213a3db02_41 (e : Evidence) (c : Claim) :
    review check_49b213a3db02_41 e c = .supported ↔ supported check_49b213a3db02_41 e c :=
  supported_iff check_49b213a3db02_41 e c
example : tests check_49b213a3db02_41 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第八条（节选）　地级以上人民政府所属行政部门，经同级档案行政管理部门同意，并报同级人民政府批准，可以设置部门档案馆，
可选组织及规划
-/
def check_a0809deadbb0_8 : Rule := ⟨"地级以上人民政府所属行政部门，经同级档案行政管理部门同意，并报同级人民政府批准，", some "经同级档案行政管理部门同意", none, .organization, "设置", "部门档案馆"⟩
theorem rule_a0809deadbb0_8 (e : Evidence) (c : Claim) :
    review check_a0809deadbb0_8 e c = .supported ↔ supported check_a0809deadbb0_8 e c :=
  supported_iff check_a0809deadbb0_8 e c
example : tests check_a0809deadbb0_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第九条（节选）　有条件的乡、镇，可以设置综合档案馆。
可选组织及规划
-/
def check_a0809deadbb0_9 : Rule := ⟨"有条件的乡、镇，", none, none, .organization, "设置", "综合档案馆"⟩
theorem rule_a0809deadbb0_9 (e : Evidence) (c : Claim) :
    review check_a0809deadbb0_9 e c = .supported ↔ supported check_a0809deadbb0_9 e c :=
  supported_iff check_a0809deadbb0_9 e c
example : tests check_a0809deadbb0_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省档案条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284e29fa0cdb
原文节选
第三十二条（节选）　单位和个人凭有效证件，可以利用已经开放的档案。
可选办理方式
-/
def check_a0809deadbb0_32 : Rule := ⟨"单位和个人凭有效证件，", none, none, .method, "利用", "已经开放的档案"⟩
theorem rule_a0809deadbb0_32 (e : Evidence) (c : Claim) :
    review check_a0809deadbb0_32 e c = .supported ↔ supported check_a0809deadbb0_32 e c :=
  supported_iff check_a0809deadbb0_32 e c
example : tests check_a0809deadbb0_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第十六条（节选）　县级以上人民政府可以根据实际需要决定提前进入或者延后结束森林特别防护期，
可选决策程序
-/
def check_c93d9065b1c4_16 : Rule := ⟨"县级以上人民政府", none, some "根据实际需要", .decision, "决定", "提前进入或者延后结束森林特别防护期"⟩
theorem rule_c93d9065b1c4_16 (e : Evidence) (c : Claim) :
    review check_c93d9065b1c4_16 e c = .supported ↔ supported check_c93d9065b1c4_16 e c :=
  supported_iff check_c93d9065b1c4_16 e c
example : tests check_c93d9065b1c4_16 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第二十八条（节选）　在森林高火险区、森林高火险期内，县级以上人民政府可以发布命令，
可选办理方式
-/
def check_c93d9065b1c4_28 : Rule := ⟨"在森林高火险区、森林高火险期内，县级以上人民政府", none, none, .method, "发布", "命令"⟩
theorem rule_c93d9065b1c4_28 (e : Evidence) (c : Claim) :
    review check_c93d9065b1c4_28 e c = .supported ↔ supported check_c93d9065b1c4_28 e c :=
  supported_iff check_c93d9065b1c4_28 e c
example : tests check_c93d9065b1c4_28 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185055d2b7b78f8
原文节选
第二十三条（节选）　尚不具备建立湿地自然保护区和湿地公园条件的湿地，对生态区位重要、生态功能明显的区域，县级以上人民政府可以设立湿地保护小区。
可选组织及规划
-/
def check_282842e0aa2d_23 : Rule := ⟨"尚不具备建立湿地自然保护区和湿地公园条件的湿地，对生态区位重要、生态功能明显的区域，县级以上人民政府", none, none, .organization, "设立", "湿地保护小区"⟩
theorem rule_282842e0aa2d_23 (e : Evidence) (c : Claim) :
    review check_282842e0aa2d_23 e c = .supported ↔ supported check_282842e0aa2d_23 e c :=
  supported_iff check_282842e0aa2d_23 e c
example : tests check_282842e0aa2d_23 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第十条（节选）　企业事业组织及有关团体可以依法申请参加红十字会，
可选申请及提议
-/
def check_fc2036c8f60a_10 : Rule := ⟨"企业事业组织及有关团体", none, some "依法", .request, "申请", "参加红十字会"⟩
theorem rule_fc2036c8f60a_10 (e : Evidence) (c : Claim) :
    review check_fc2036c8f60a_10 e c = .supported ↔ supported check_fc2036c8f60a_10 e c :=
  supported_iff check_fc2036c8f60a_10 e c
example : tests check_fc2036c8f60a_10 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省红十字会条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a2a7ebaf900f4
原文节选
第二十七条（节选）　省红十字会依法可以设立红十字基金会，
可选组织及规划
-/
def check_fc2036c8f60a_27 : Rule := ⟨"省红十字会依法", none, none, .organization, "设立", "红十字基金会"⟩
theorem rule_fc2036c8f60a_27 (e : Evidence) (c : Claim) :
    review check_fc2036c8f60a_27 e c = .supported ↔ supported check_fc2036c8f60a_27 e c :=
  supported_iff check_fc2036c8f60a_27 e c
example : tests check_fc2036c8f60a_27 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第十一条（节选）　职业培训主要由职业学校、职业培训机构实施，其他学校或者教育机构可以根据自身条件，开展面向社会的、多种形式的职业培训。
可选组织及规划
-/
def check_dcad5e46f835_11 : Rule := ⟨"职业培训主要由职业学校、职业培训机构实施，其他学校或者教育机构", none, some "根据自身条件", .organization, "开展", "面向社会的、多种形式的职业培训"⟩
theorem rule_dcad5e46f835_11 (e : Evidence) (c : Claim) :
    review check_dcad5e46f835_11 e c = .supported ↔ supported check_dcad5e46f835_11 e c :=
  supported_iff check_dcad5e46f835_11 e c
example : tests check_dcad5e46f835_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省职业教育条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ee6b0e060d4
原文节选
第二十五条（节选）　职业学校教育可以实行全日制与非全日制教育，
可选办理方式
-/
def check_dcad5e46f835_25 : Rule := ⟨"职业学校教育", none, none, .method, "实行", "全日制与非全日制教育"⟩
theorem rule_dcad5e46f835_25 (e : Evidence) (c : Claim) :
    review check_dcad5e46f835_25 e c = .supported ↔ supported check_dcad5e46f835_25 e c :=
  supported_iff check_dcad5e46f835_25 e c
example : tests check_dcad5e46f835_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省股份合作企业条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bc8180a9b
原文节选
第十九条（节选）　企业经营管理发生严重困难，继续存续会使股东利益受到重大损失，通过其他途径不能解决的，持有股份合计超过企业股份总额百分之五十一的股东可以申请人民法院解散企业。
可选申请及提议
-/
def check_6cddcc966663_19 : Rule := ⟨"企业经营管理发生严重困难，继续存续会使股东利益受到重大损失，通过其他途径不能解决的，持有股份合计超过企业股份总额百分之五十一的股东", none, none, .request, "申请", "人民法院解散企业"⟩
theorem rule_6cddcc966663_19 (e : Evidence) (c : Claim) :
    review check_6cddcc966663_19 e c = .supported ↔ supported check_6cddcc966663_19 e c :=
  supported_iff check_6cddcc966663_19 e c
example : tests check_6cddcc966663_19 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《广东省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128520c9211c2
原文节选
第三十三条（节选）　县（区）节能行政主管部门可以根据本地区实际，确定节能重点监控的用能单位名单，
可选决策程序
-/
def check_50409fafc431_33 : Rule := ⟨"县（区）节能行政主管部门", none, some "根据本地区实际", .decision, "确定", "节能重点监控的用能单位名单"⟩
theorem rule_50409fafc431_33 (e : Evidence) (c : Claim) :
    review check_50409fafc431_33 e c = .supported ↔ supported check_50409fafc431_33 e c :=
  supported_iff check_50409fafc431_33 e c
example : tests check_50409fafc431_33 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
