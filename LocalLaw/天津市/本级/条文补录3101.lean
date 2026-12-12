import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《中国（天津）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183cb0c674e6ffe
原文节选
第六十六条（节选）　自贸试验区建立综合评估机制，对自贸试验区试点政策执行情况进行综合和专项评估，必要时可以委托第三方机构进行独立评估。
可选委托、授权及邀请
-/
def check_fa197034e485_66 : Rule := ⟨"自贸试验区建立综合评估机制，对自贸试验区试点政策执行情况进行综合和专项评估，必要时", some "必要时", none, .entrust, "委托", "第三方机构进行独立评估"⟩
theorem rule_fa197034e485_66 (e : Evidence) (c : Claim) :
    review check_fa197034e485_66 e c = .supported ↔ supported check_fa197034e485_66 e c :=
  supported_iff check_fa197034e485_66 e c
example : tests check_fa197034e485_66 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市专业技术人员和管理人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7296b0800
原文节选
第十四条（节选）　继续教育的师资可以聘请具有较高理论水平、实践经验丰富的专家和具有高中级专业技术职称的人员担任，
可选委托、授权及邀请
-/
def check_3045d1dfb912_14 : Rule := ⟨"继续教育的师资", none, none, .entrust, "聘请", "具有较高理论水平、实践经验丰富的专家和具有高中级专业技术职称的人员担任"⟩
theorem rule_3045d1dfb912_14 (e : Evidence) (c : Claim) :
    review check_3045d1dfb912_14 e c = .supported ↔ supported check_3045d1dfb912_14 e c :=
  supported_iff check_3045d1dfb912_14 e c
example : tests check_3045d1dfb912_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第三十二条（节选）　企业开展研发活动实际发生的符合条件的研发费用，可以按照国家有关规定享受研发费用加计扣除优惠。
可选办理方式
-/
def check_2e1a026705c4_32 : Rule := ⟨"企业开展研发活动实际发生的符合条件的研发费用，", none, some "按照国家有关规定", .method, "享受", "研发费用加计扣除优惠"⟩
theorem rule_2e1a026705c4_32 (e : Evidence) (c : Claim) :
    review check_2e1a026705c4_32 e c = .supported ↔ supported check_2e1a026705c4_32 e c :=
  supported_iff check_2e1a026705c4_32 e c
example : tests check_2e1a026705c4_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市乡、民族乡、镇人民代表大会工作若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348cf93627d2b
原文节选
第十一条（节选）　其他有关机关、团体负责人，经主席团决定，可以列席会议；
可选议事与提交程序
-/
def check_97138df545c7_11 : Rule := ⟨"其他有关机关、团体负责人，经主席团决定，", some "经主席团决定", none, .convene, "列席", "会议"⟩
theorem rule_97138df545c7_11 (e : Evidence) (c : Claim) :
    review check_97138df545c7_11 e c = .supported ↔ supported check_97138df545c7_11 e c :=
  supported_iff check_97138df545c7_11 e c
example : tests check_97138df545c7_11 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第十七条（节选）　生前未明示不捐献人体器官的人身故后，其配偶、成年子女、父母可以以书面形式共同表示同意捐献该死者的人体器官。
可选办理方式
-/
def check_d49b3a6daff5_17 : Rule := ⟨"生前未明示不捐献人体器官的人身故后，其配偶、成年子女、父母", none, none, .method, "以书面形式", "共同表示同意捐献该死者的人体器官"⟩
theorem rule_d49b3a6daff5_17 (e : Evidence) (c : Claim) :
    review check_d49b3a6daff5_17 e c = .supported ↔ supported check_d49b3a6daff5_17 e c :=
  supported_iff check_d49b3a6daff5_17 e c
example : tests check_d49b3a6daff5_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市人体器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d78a741684
原文节选
第二十三条（节选）　市红十字会可以设立人体器官捐献救助基金，
可选组织及规划
-/
def check_d49b3a6daff5_23 : Rule := ⟨"市红十字会", none, none, .organization, "设立", "人体器官捐献救助基金"⟩
theorem rule_d49b3a6daff5_23 (e : Evidence) (c : Claim) :
    review check_d49b3a6daff5_23 e c = .supported ↔ supported check_d49b3a6daff5_23 e c :=
  supported_iff check_d49b3a6daff5_23 e c
example : tests check_d49b3a6daff5_23 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第十三条（节选）　企业事业组织、居民委员会、村民委员会以及流动人口聚集的地区可以建立计划生育协会，
可选组织及规划
-/
def check_a0fc0b3c2f55_13 : Rule := ⟨"企业事业组织、居民委员会、村民委员会以及流动人口聚集的地区", none, none, .organization, "建立", "计划生育协会"⟩
theorem rule_a0fc0b3c2f55_13 (e : Evidence) (c : Claim) :
    review check_a0fc0b3c2f55_13 e c = .supported ↔ supported check_a0fc0b3c2f55_13 e c :=
  supported_iff check_a0fc0b3c2f55_13 e c
example : tests check_a0fc0b3c2f55_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e5bbc4a1a8f
原文节选
第三十九条（节选）　公民、法人或者其他组织认为行政机关在实施计划生育管理过程中侵犯其合法权益，可以依法申请行政复议或者提起行政诉讼。
可选申请及提议
-/
def check_a0fc0b3c2f55_39 : Rule := ⟨"公民、法人或者其他组织认为行政机关在实施计划生育管理过程中侵犯其合法权益，", none, some "依法", .request, "申请", "行政复议或者提起行政诉讼"⟩
theorem rule_a0fc0b3c2f55_39 (e : Evidence) (c : Claim) :
    review check_a0fc0b3c2f55_39 e c = .supported ↔ supported check_a0fc0b3c2f55_39 e c :=
  supported_iff check_a0fc0b3c2f55_39 e c
example : tests check_a0fc0b3c2f55_39 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第十四条（节选）　在市人民代表大会闭会期间，市人大常委会可以决定撤销市人民政府个别副市长的职务，
可选决策程序
-/
def check_989fe93b7488_14 : Rule := ⟨"在市人民代表大会闭会期间，市人大常委会", none, none, .decision, "决定", "撤销市人民政府个别副市长的职务"⟩
theorem rule_989fe93b7488_14 (e : Evidence) (c : Claim) :
    review check_989fe93b7488_14 e c = .supported ↔ supported check_989fe93b7488_14 e c :=
  supported_iff check_989fe93b7488_14 e c
example : tests check_989fe93b7488_14 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市人民代表大会常务委员会公示地方性法规案办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7ed2c08cb
原文节选
第五条（节选）　通过《天津日报》、《今晚报》、北方网向社会公示法规草案，其他报刊、电台、电视台、网络媒体可以利用各自特点和优势刊登、摘登法规草案，
可选办理方式
-/
def check_732543c7aafd_5 : Rule := ⟨"通过《天津日报》、《今晚报》、北方网向社会公示法规草案，其他报刊、电台、电视台、网络媒体", none, none, .method, "利用", "各自特点和优势刊登、摘登法规草案"⟩
theorem rule_732543c7aafd_5 (e : Evidence) (c : Claim) :
    review check_732543c7aafd_5 e c = .supported ↔ supported check_732543c7aafd_5 e c :=
  supported_iff check_732543c7aafd_5 e c
example : tests check_732543c7aafd_5 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市人民代表大会常务委员会公示地方性法规案办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7ed2c08cb
原文节选
第八条（节选）　对公示的法规草案，公民、法人和其他组织可以通过网上留言、电子邮件、信件、电话等方式提出意见。
可选办理方式
-/
def check_732543c7aafd_8 : Rule := ⟨"对公示的法规草案，公民、法人和其他组织", none, none, .method, "通过", "网上留言、电子邮件、信件、电话等方式提出意见"⟩
theorem rule_732543c7aafd_8 (e : Evidence) (c : Claim) :
    review check_732543c7aafd_8 e c = .supported ↔ supported check_732543c7aafd_8 e c :=
  supported_iff check_732543c7aafd_8 e c
example : tests check_732543c7aafd_8 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第六条（节选）　纳入年度监督工作计划的听取和审议专项工作报告议题可以根据实际需要作出适当调整。
可选决策程序
-/
def check_cbb8d993db2b_6 : Rule := ⟨"纳入年度监督工作计划的听取和审议专项工作报告议题", none, some "根据实际需要", .decision, "作出", "适当调整"⟩
theorem rule_cbb8d993db2b_6 (e : Evidence) (c : Claim) :
    review check_cbb8d993db2b_6 e c = .supported ↔ supported check_cbb8d993db2b_6 e c :=
  supported_iff check_cbb8d993db2b_6 e c
example : tests check_cbb8d993db2b_6 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第七条（节选）　人大常委会听取和审议专项工作报告前，主任会议可以组织本级人大常委会组成人员和本级人大代表，
可选组织及规划
-/
def check_cbb8d993db2b_7 : Rule := ⟨"人大常委会听取和审议专项工作报告前，主任会议", none, none, .organization, "组织", "本级人大常委会组成人员和本级人大代表"⟩
theorem rule_cbb8d993db2b_7 (e : Evidence) (c : Claim) :
    review check_cbb8d993db2b_7 e c = .supported ↔ supported check_cbb8d993db2b_7 e c :=
  supported_iff check_cbb8d993db2b_7 e c
example : tests check_cbb8d993db2b_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第十六条（节选）　主任会议可以决定将审议意见研究处理情况或者执行决议情况的报告提请人大常委会审议。
可选决策程序
-/
def check_cbb8d993db2b_16 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将审议意见研究处理情况或者执行决议情况的报告提请人大常委会审议"⟩
theorem rule_cbb8d993db2b_16 (e : Evidence) (c : Claim) :
    review check_cbb8d993db2b_16 e c = .supported ↔ supported check_cbb8d993db2b_16 e c :=
  supported_iff check_cbb8d993db2b_16 e c
example : tests check_cbb8d993db2b_16 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第八条（节选）　纳入年度监督工作计划的执法检查议题可以根据实际需要作出适当调整。
可选决策程序
-/
def check_9b878f7b56ad_8 : Rule := ⟨"纳入年度监督工作计划的执法检查议题", none, some "根据实际需要", .decision, "作出", "适当调整"⟩
theorem rule_9b878f7b56ad_8 (e : Evidence) (c : Claim) :
    review check_9b878f7b56ad_8 e c = .supported ↔ supported check_9b878f7b56ad_8 e c :=
  supported_iff check_9b878f7b56ad_8 e c
example : tests check_9b878f7b56ad_8 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第二十条（节选）　根据需要，执法检查组可以委托有关机构进行社会调查或者检验、检测。
可选委托、授权及邀请
-/
def check_9b878f7b56ad_20 : Rule := ⟨"根据需要，执法检查组", some "根据需要", none, .entrust, "委托", "有关机构进行社会调查或者检验、检测"⟩
theorem rule_9b878f7b56ad_20 (e : Evidence) (c : Claim) :
    review check_9b878f7b56ad_20 e c = .supported ↔ supported check_9b878f7b56ad_20 e c :=
  supported_iff check_9b878f7b56ad_20 e c
example : tests check_9b878f7b56ad_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第三十二条（节选）　主任会议可以决定将市人民政府、市监察委员会、市高级人民法院或者市人民检察院对执法检查报告及审议意见研究处理情况或者执行决议情况的报告提请市人大常委会会议审议。
可选决策程序
-/
def check_9b878f7b56ad_32 : Rule := ⟨"主任会议", none, none, .decision, "决定", "将市人民政府、市监察委员会、市高级人民法院或者市人民检察院对执法检查报告及审议意见研究处理情况或者执行决议情况的报告提请市人大常委会会议审议"⟩
theorem rule_9b878f7b56ad_32 (e : Evidence) (c : Claim) :
    review check_9b878f7b56ad_32 e c = .supported ↔ supported check_9b878f7b56ad_32 e c :=
  supported_iff check_9b878f7b56ad_32 e c
example : tests check_9b878f7b56ad_32 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第十五条（节选）　市人大常委会讨论、决定重大事项，根据法律法规和实际情况，可以作出决议、决定，
可选决策程序
-/
def check_d4c2df3fc5cd_15 : Rule := ⟨"市人大常委会讨论、决定重大事项，根据法律法规和实际情况，", none, none, .decision, "作出", "决议、决定"⟩
theorem rule_d4c2df3fc5cd_15 (e : Evidence) (c : Claim) :
    review check_d4c2df3fc5cd_15 e c = .supported ↔ supported check_d4c2df3fc5cd_15 e c :=
  supported_iff check_d4c2df3fc5cd_15 e c
example : tests check_d4c2df3fc5cd_15 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第十三条（节选）　市人民代表大会常务委员会主任会议根据各代表团提出的意见，可以提出调整意见，
可选申请及提议
-/
def check_afc2181346ad_13 : Rule := ⟨"市人民代表大会常务委员会主任会议根据各代表团提出的意见，", none, none, .request, "提出", "调整意见"⟩
theorem rule_afc2181346ad_13 (e : Evidence) (c : Claim) :
    review check_afc2181346ad_13 e c = .supported ↔ supported check_afc2181346ad_13 e c :=
  supported_iff check_afc2181346ad_13 e c
example : tests check_afc2181346ad_13 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第十六条（节选）　根据需要，秘书处可以设立若干工作组。
可选组织及规划
-/
def check_afc2181346ad_16 : Rule := ⟨"根据需要，秘书处", some "根据需要", none, .organization, "设立", "若干工作组"⟩
theorem rule_afc2181346ad_16 (e : Evidence) (c : Claim) :
    review check_afc2181346ad_16 e c = .supported ↔ supported check_afc2181346ad_16 e c :=
  supported_iff check_afc2181346ad_16 e c
example : tests check_afc2181346ad_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第二十条（节选）　主席团可以听取秘书处或者有关专门委员会关于议案和有关报告审议、审查情况的报告，
可选议事与提交程序
-/
def check_afc2181346ad_20 : Rule := ⟨"主席团", none, none, .convene, "听取", "秘书处或者有关专门委员会关于议案和有关报告审议、审查情况的报告"⟩
theorem rule_afc2181346ad_20 (e : Evidence) (c : Claim) :
    review check_afc2181346ad_20 e c = .supported ↔ supported check_afc2181346ad_20 e c :=
  supported_iff check_afc2181346ad_20 e c
example : tests check_afc2181346ad_20 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第八条（节选）　工会主席因故不能参加协商的,可以书面委托本方其他协商代表代理。
可选委托、授权及邀请
-/
def check_47fa301e08d2_8 : Rule := ⟨"工会主席因故不能参加协商的,", none, some "书面", .entrust, "委托", "本方其他协商代表代理"⟩
theorem rule_47fa301e08d2_8 (e : Evidence) (c : Claim) :
    review check_47fa301e08d2_8 e c = .supported ↔ supported check_47fa301e08d2_8 e c :=
  supported_iff check_47fa301e08d2_8 e c
example : tests check_47fa301e08d2_8 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第二十八条（节选）　工资集体协议履行过程中发生争议，协商双方当事人协商解决不成的，可以依法申请仲裁、提起诉讼。
可选申请及提议
-/
def check_47fa301e08d2_28 : Rule := ⟨"工资集体协议履行过程中发生争议，协商双方当事人协商解决不成的，", none, some "依法", .request, "申请", "仲裁、提起诉讼"⟩
theorem rule_47fa301e08d2_28 (e : Evidence) (c : Claim) :
    review check_47fa301e08d2_28 e c = .supported ↔ supported check_47fa301e08d2_28 e c :=
  supported_iff check_47fa301e08d2_28 e c
example : tests check_47fa301e08d2_28 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a2a994d3fa8
原文节选
第六十五条（节选）　市政务服务部门按照有关规定可以聘请人大代表、政协委员、专家学者、企业家代表等担任监督员，
可选委托、授权及邀请
-/
def check_f1fa9058ea0b_65 : Rule := ⟨"市政务服务部门按照有关规定", none, none, .entrust, "聘请", "人大代表、政协委员、专家学者、企业家代表等担任监督员"⟩
theorem rule_f1fa9058ea0b_65 (e : Evidence) (c : Claim) :
    review check_f1fa9058ea0b_65 e c = .supported ↔ supported check_f1fa9058ea0b_65 e c :=
  supported_iff check_f1fa9058ea0b_65 e c
example : tests check_f1fa9058ea0b_65 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6249d06f1
原文节选
第二十七条（节选）　政府有关部门依照有关规定认定的科技型中小企业，可以享受资金扶持、人员培训、科技政策、金融服务、市场开拓、公共技术服务等方面政策优惠和信息支持。
可选办理方式
-/
def check_fd08311c2ccb_27 : Rule := ⟨"政府有关部门依照有关规定认定的科技型中小企业，", none, none, .method, "享受", "资金扶持、人员培训、科技政策、金融服务、市场开拓、公共技术服务等方面政策优惠和信息支持"⟩
theorem rule_fd08311c2ccb_27 (e : Evidence) (c : Claim) :
    review check_fd08311c2ccb_27 e c = .supported ↔ supported check_fd08311c2ccb_27 e c :=
  supported_iff check_fd08311c2ccb_27 e c
example : tests check_fd08311c2ccb_27 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第十八条（节选）　研究开发机构、高等院校可以设置一定比例的流动岗位，
可选组织及规划
-/
def check_6fa23c517bf7_18 : Rule := ⟨"研究开发机构、高等院校", none, none, .organization, "设置", "一定比例的流动岗位"⟩
theorem rule_6fa23c517bf7_18 (e : Evidence) (c : Claim) :
    review check_6fa23c517bf7_18 e c = .supported ↔ supported check_6fa23c517bf7_18 e c :=
  supported_iff check_6fa23c517bf7_18 e c
example : tests check_6fa23c517bf7_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ea884aa2085
原文节选
第三十三条（节选）　企业为采用新技术、新工艺、新材料、新服务和生产新产品，可以委托专业服务机构征集其所需的科技成果或者征寻科技成果转化的合作者。
可选委托、授权及邀请
-/
def check_6fa23c517bf7_33 : Rule := ⟨"企业为采用新技术、新工艺、新材料、新服务和生产新产品，", none, none, .entrust, "委托", "专业服务机构征集其所需的科技成果或者征寻科技成果转化的合作者"⟩
theorem rule_6fa23c517bf7_33 (e : Evidence) (c : Claim) :
    review check_6fa23c517bf7_33 e c = .supported ↔ supported check_6fa23c517bf7_33 e c :=
  supported_iff check_6fa23c517bf7_33 e c
example : tests check_6fa23c517bf7_33 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第四十一条（节选）　市和区人民政府可以通过政府购买服务的方式组织开展全民健身赛事、指导和培训等活动，
可选办理方式
-/
def check_ccea61a72eec_41 : Rule := ⟨"市和区人民政府", none, none, .method, "通过", "政府购买服务的方式组织开展全民健身赛事、指导和培训等活动"⟩
theorem rule_ccea61a72eec_41 (e : Evidence) (c : Claim) :
    review check_ccea61a72eec_41 e c = .supported ↔ supported check_ccea61a72eec_41 e c :=
  supported_iff check_ccea61a72eec_41 e c
example : tests check_ccea61a72eec_41 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市农民专业合作社促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c407a404ee
原文节选
第二十六条（节选）　符合条件的农民专业合作社，依照国家和本市有关规定可以组织本社成员开展内部封闭运行的资金互助，
可选组织及规划
-/
def check_d0155772349b_26 : Rule := ⟨"符合条件的农民专业合作社，依照国家和本市有关规定", none, none, .organization, "组织", "本社成员开展内部封闭运行的资金互助"⟩
theorem rule_d0155772349b_26 (e : Evidence) (c : Claim) :
    review check_d0155772349b_26 e c = .supported ↔ supported check_d0155772349b_26 e c :=
  supported_iff check_d0155772349b_26 e c
example : tests check_d0155772349b_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第二条（节选）　市人民代表大会专门委员会和市人民代表大会常务委员会有关工作机构在起草、审议地方性法规草案或者对法规草案提出修改意见的工作过程中，可以召开听证会，
可选议事与提交程序
-/
def check_e57897d929e7_2 : Rule := ⟨"市人民代表大会专门委员会和市人民代表大会常务委员会有关工作机构在起草、审议地方性法规草案或者对法规草案提出修改意见的工作过程中，", none, none, .convene, "召开", "听证会"⟩
theorem rule_e57897d929e7_2 (e : Evidence) (c : Claim) :
    review check_e57897d929e7_2 e c = .supported ↔ supported check_e57897d929e7_2 e c :=
  supported_iff check_e57897d929e7_2 e c
example : tests check_e57897d929e7_2 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第十三条（节选）　主持人认为必要时，可以要求列席听证会的人员就有关问题作出说明。
可选申请及提议
-/
def check_e57897d929e7_13 : Rule := ⟨"主持人认为必要时，", none, none, .request, "要求", "列席听证会的人员就有关问题作出说明"⟩
theorem rule_e57897d929e7_13 (e : Evidence) (c : Claim) :
    review check_e57897d929e7_13 e c = .supported ↔ supported check_e57897d929e7_13 e c :=
  supported_iff check_e57897d929e7_13 e c
example : tests check_e57897d929e7_13 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市制定地方性法规听证办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128384d1877c6
原文节选
第二十三条（节选）　在常务委员会审议法规草案之前可以举行会议，
可选议事与提交程序
-/
def check_e57897d929e7_23 : Rule := ⟨"在常务委员会审议法规草案之前", none, none, .convene, "举行", "会议"⟩
theorem rule_e57897d929e7_23 (e : Evidence) (c : Claim) :
    review check_e57897d929e7_23 e c = .supported ↔ supported check_e57897d929e7_23 e c :=
  supported_iff check_e57897d929e7_23 e c
example : tests check_e57897d929e7_23 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第十二条（节选）　人大街道工委召开工委会议或者组织人大代表开展活动，根据需要，可以邀请区人大专门委员会、常委会办事机构和工作机构的负责人、街道办事处和区其他国家机关派驻街道工作机构的负责人、辖区群众代表列席或者参加。
可选委托、授权及邀请
-/
def check_ce5d489fbbe3_12 : Rule := ⟨"人大街道工委召开工委会议或者组织人大代表开展活动，根据需要，", some "根据需要", none, .entrust, "邀请", "区人大专门委员会、常委会办事机构和工作机构的负责人、街道办事处和区其他国家机关派驻街道工作机构的负责人、辖区群众代表列席或者参加"⟩
theorem rule_ce5d489fbbe3_12 (e : Evidence) (c : Claim) :
    review check_ce5d489fbbe3_12 e c = .supported ↔ supported check_ce5d489fbbe3_12 e c :=
  supported_iff check_ce5d489fbbe3_12 e c
example : tests check_ce5d489fbbe3_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市区人民代表大会常务委员会街道工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201829023a7455dc5
原文节选
第十六条（节选）　人大街道工委可以组织人大代表听取和反映群众对街道工作的意见和建议，
可选组织及规划
-/
def check_ce5d489fbbe3_16 : Rule := ⟨"人大街道工委", none, none, .organization, "组织", "人大代表听取和反映群众对街道工作的意见和建议"⟩
theorem rule_ce5d489fbbe3_16 (e : Evidence) (c : Claim) :
    review check_ce5d489fbbe3_16 e c = .supported ↔ supported check_ce5d489fbbe3_16 e c :=
  supported_iff check_ce5d489fbbe3_16 e c
example : tests check_ce5d489fbbe3_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第二十六条（节选）　华侨回国创新创业，可以按照国家和本市有关规定参与本市人才创新创业类计划，
可选组织及规划
-/
def check_afcb3a1cbe7d_26 : Rule := ⟨"华侨回国创新创业，", none, some "按照国家和本市有关规定", .organization, "参与", "本市人才创新创业类计划"⟩
theorem rule_afcb3a1cbe7d_26 (e : Evidence) (c : Claim) :
    review check_afcb3a1cbe7d_26 e c = .supported ↔ supported check_afcb3a1cbe7d_26 e c :=
  supported_iff check_afcb3a1cbe7d_26 e c
example : tests check_afcb3a1cbe7d_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第二十七条（节选）　华侨在本市从事专业技术工作的，可以参加专业技术职务任职资格评审，
可选议事与提交程序
-/
def check_afcb3a1cbe7d_27 : Rule := ⟨"华侨在本市从事专业技术工作的，", none, none, .convene, "参加", "专业技术职务任职资格评审"⟩
theorem rule_afcb3a1cbe7d_27 (e : Evidence) (c : Claim) :
    review check_afcb3a1cbe7d_27 e c = .supported ↔ supported check_afcb3a1cbe7d_27 e c :=
  supported_iff check_afcb3a1cbe7d_27 e c
example : tests check_afcb3a1cbe7d_27 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a156974ced439f
原文节选
第二十条（节选）　在调查中发现并经专家论证认为具有保护价值的历史文化资源，可以组织实施预先保护。
可选组织及规划
-/
def check_cb0a147a2168_20 : Rule := ⟨"在调查中发现并经专家论证认为具有保护价值的历史文化资源，", none, none, .organization, "组织实施", "预先保护"⟩
theorem rule_cb0a147a2168_20 (e : Evidence) (c : Claim) :
    review check_cb0a147a2168_20 e c = .supported ↔ supported check_cb0a147a2168_20 e c :=
  supported_iff check_cb0a147a2168_20 e c
example : tests check_cb0a147a2168_20 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第五十四条（节选）　人均土地少、不能保障一户拥有一处宅基地的地区，区人民政府在充分尊重农村村民意愿的基础上，可以统一规划建设村民住宅，
可选组织及规划
-/
def check_a4b35057b5bb_54 : Rule := ⟨"人均土地少、不能保障一户拥有一处宅基地的地区，区人民政府在充分尊重农村村民意愿的基础上，", none, some "统一", .organization, "规划", "建设村民住宅"⟩
theorem rule_a4b35057b5bb_54 (e : Evidence) (c : Claim) :
    review check_a4b35057b5bb_54 e c = .supported ↔ supported check_a4b35057b5bb_54 e c :=
  supported_iff check_a4b35057b5bb_54 e c
example : tests check_a4b35057b5bb_54 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第二十八条（节选）　市和区人民政府及其有关部门可以根据实际情况组织实施土壤污染风险管控和修复，
可选组织及规划
-/
def check_3edf90c2581f_28 : Rule := ⟨"市和区人民政府及其有关部门", none, some "根据实际情况", .organization, "组织实施", "土壤污染风险管控和修复"⟩
theorem rule_3edf90c2581f_28 (e : Evidence) (c : Claim) :
    review check_3edf90c2581f_28 e c = .supported ↔ supported check_3edf90c2581f_28 e c :=
  supported_iff check_3edf90c2581f_28 e c
example : tests check_3edf90c2581f_28 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadc4da116f8
原文节选
第五十一条（节选）　对《中华人民共和国土壤污染防治法》实施之前产生的，并且土壤污染责任人无法认定的污染地块，土地使用权人实际承担土壤污染风险管控和修复的，可以申请土壤污染防治基金，
可选申请及提议
-/
def check_3edf90c2581f_51 : Rule := ⟨"对《中华人民共和国土壤污染防治法》实施之前产生的，并且土壤污染责任人无法认定的污染地块，土地使用权人实际承担土壤污染风险管控和修复的，", none, none, .request, "申请", "土壤污染防治基金"⟩
theorem rule_3edf90c2581f_51 (e : Evidence) (c : Claim) :
    review check_3edf90c2581f_51 e c = .supported ↔ supported check_3edf90c2581f_51 e c :=
  supported_iff check_3edf90c2581f_51 e c
example : tests check_3edf90c2581f_51 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第十二条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_2f5eb3d9452c_12 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_2f5eb3d9452c_12 (e : Evidence) (c : Claim) :
    review check_2f5eb3d9452c_12 e c = .supported ↔ supported check_2f5eb3d9452c_12 e c :=
  supported_iff check_2f5eb3d9452c_12 e c
example : tests check_2f5eb3d9452c_12 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第十七条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_2f5eb3d9452c_17 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_2f5eb3d9452c_17 (e : Evidence) (c : Claim) :
    review check_2f5eb3d9452c_17 e c = .supported ↔ supported check_2f5eb3d9452c_17 e c :=
  supported_iff check_2f5eb3d9452c_17 e c
example : tests check_2f5eb3d9452c_17 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第十九条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_2f5eb3d9452c_19 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_2f5eb3d9452c_19 (e : Evidence) (c : Claim) :
    review check_2f5eb3d9452c_19 e c = .supported ↔ supported check_2f5eb3d9452c_19 e c :=
  supported_iff check_2f5eb3d9452c_19 e c
example : tests check_2f5eb3d9452c_19 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第三十一条（节选）　根据需要可以邀请常务委员会工作机构负责人、市人民代表大会代表和有关专家列席会议，
可选委托、授权及邀请
-/
def check_2f5eb3d9452c_31 : Rule := ⟨"根据需要", some "根据需要", none, .entrust, "邀请", "常务委员会工作机构负责人、市人民代表大会代表和有关专家列席会议"⟩
theorem rule_2f5eb3d9452c_31 (e : Evidence) (c : Claim) :
    review check_2f5eb3d9452c_31 e c = .supported ↔ supported check_2f5eb3d9452c_31 e c :=
  supported_iff check_2f5eb3d9452c_31 e c
example : tests check_2f5eb3d9452c_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第三十八条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议可以决定终止审议，
可选决策程序
-/
def check_2f5eb3d9452c_38 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_2f5eb3d9452c_38 (e : Evidence) (c : Claim) :
    review check_2f5eb3d9452c_38 e c = .supported ↔ supported check_2f5eb3d9452c_38 e c :=
  supported_iff check_2f5eb3d9452c_38 e c
example : tests check_2f5eb3d9452c_38 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第四十条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_2f5eb3d9452c_40 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_2f5eb3d9452c_40 (e : Evidence) (c : Claim) :
    review check_2f5eb3d9452c_40 e c = .supported ↔ supported check_2f5eb3d9452c_40 e c :=
  supported_iff check_2f5eb3d9452c_40 e c
example : tests check_2f5eb3d9452c_40 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第五十七条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用地方性法规的部分规定。
可选决策程序
-/
def check_2f5eb3d9452c_57 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用地方性法规的部分规定"⟩
theorem rule_2f5eb3d9452c_57 (e : Evidence) (c : Claim) :
    review check_2f5eb3d9452c_57 e c = .supported ↔ supported check_2f5eb3d9452c_57 e c :=
  supported_iff check_2f5eb3d9452c_57 e c
example : tests check_2f5eb3d9452c_57 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93ff5019ae84adbe23ab5
原文节选
第三十五条（节选）　城市更新中利用闲置用房等存量房屋建设公共服务设施以及运营国家支持发展产业的，在不改变用地主体和规划条件的前提下，根据国家有关规定，可以享受按照原用途和土地权利类型使用土地的过渡期政策。
可选办理方式
-/
def check_b8083ba54a43_35 : Rule := ⟨"城市更新中利用闲置用房等存量房屋建设公共服务设施以及运营国家支持发展产业的，在不改变用地主体和规划条件的前提下，根据国家有关规定，", none, none, .method, "享受", "按照原用途和土地权利类型使用土地的过渡期政策"⟩
theorem rule_b8083ba54a43_35 (e : Evidence) (c : Claim) :
    review check_b8083ba54a43_35 e c = .supported ↔ supported check_b8083ba54a43_35 e c :=
  supported_iff check_b8083ba54a43_35 e c
example : tests check_b8083ba54a43_35 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第十四条（节选）　经市人民政府批准，城市道路可以实行有偿使用。
可选办理方式
-/
def check_8bb03f697d33_14 : Rule := ⟨"经市人民政府批准，城市道路", some "经市人民政府批准", none, .method, "实行", "有偿使用"⟩
theorem rule_8bb03f697d33_14 (e : Evidence) (c : Claim) :
    review check_8bb03f697d33_14 e c = .supported ↔ supported check_8bb03f697d33_14 e c :=
  supported_iff check_8bb03f697d33_14 e c
example : tests check_8bb03f697d33_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第九条（节选）　市人民政府可以根据实际需要调整基本养老保险费的缴纳标准，
可选决策程序
-/
def check_8f06f2d45a09_9 : Rule := ⟨"市人民政府", none, some "根据实际需要", .decision, "调整", "基本养老保险费的缴纳标准"⟩
theorem rule_8f06f2d45a09_9 (e : Evidence) (c : Claim) :
    review check_8f06f2d45a09_9 e c = .supported ↔ supported check_8f06f2d45a09_9 e c :=
  supported_iff check_8f06f2d45a09_9 e c
example : tests check_8f06f2d45a09_9 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第十一条（节选）　市人民政府对国家大气环境质量标准和污染物排放标准中未作规定的项目，可以制定本市地方标准；
可选组织及规划
-/
def check_9a0d228dba15_11 : Rule := ⟨"市人民政府对国家大气环境质量标准和污染物排放标准中未作规定的项目，", none, none, .organization, "制定", "本市地方标准"⟩
theorem rule_9a0d228dba15_11 (e : Evidence) (c : Claim) :
    review check_9a0d228dba15_11 e c = .supported ↔ supported check_9a0d228dba15_11 e c :=
  supported_iff check_9a0d228dba15_11 e c
example : tests check_9a0d228dba15_11 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad264c46bd7
原文节选
第五条（节选）　市人民政府可以根据实际需要调整失业保险费的缴纳标准，
可选决策程序
-/
def check_e62550966361_5 : Rule := ⟨"市人民政府", none, some "根据实际需要", .decision, "调整", "失业保险费的缴纳标准"⟩
theorem rule_e62550966361_5 (e : Evidence) (c : Claim) :
    review check_e62550966361_5 e c = .supported ↔ supported check_e62550966361_5 e c :=
  supported_iff check_e62550966361_5 e c
example : tests check_e62550966361_5 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b101752add86eb049a
原文节选
第四十七条（节选）　学校发生学生伤害事故引起争议的，当事人可以协商解决，
可选办理方式
-/
def check_3812ede41d41_47 : Rule := ⟨"学校发生学生伤害事故引起争议的，当事人", none, none, .method, "协商", "解决"⟩
theorem rule_3812ede41d41_47 (e : Evidence) (c : Claim) :
    review check_3812ede41d41_47 e c = .supported ↔ supported check_3812ede41d41_47 e c :=
  supported_iff check_3812ede41d41_47 e c
example : tests check_3812ede41d41_47 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第六十条（节选）　发生生产安全事故后，市或者区人民政府认为有必要的，可以设立应急救援现场指挥部，
可选组织及规划
-/
def check_7628bfb9f148_60 : Rule := ⟨"发生生产安全事故后，市或者区人民政府认为有必要的，", none, none, .organization, "设立", "应急救援现场指挥部"⟩
theorem rule_7628bfb9f148_60 (e : Evidence) (c : Claim) :
    review check_7628bfb9f148_60 e c = .supported ↔ supported check_7628bfb9f148_60 e c :=
  supported_iff check_7628bfb9f148_60 e c
example : tests check_7628bfb9f148_60 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c019279ba0c5f5017
原文节选
第六十一条（节选）　事故调查具体工作可以授权市应急管理部门组织有关部门进行。
可选委托、授权及邀请
-/
def check_7628bfb9f148_61 : Rule := ⟨"事故调查具体工作", none, none, .entrust, "授权", "市应急管理部门组织有关部门进行"⟩
theorem rule_7628bfb9f148_61 (e : Evidence) (c : Claim) :
    review check_7628bfb9f148_61 e c = .supported ↔ supported check_7628bfb9f148_61 e c :=
  supported_iff check_7628bfb9f148_61 e c
example : tests check_7628bfb9f148_61 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第四十六条（节选）　宗教团体、宗教院校、宗教活动场所可以选择房屋产权调换、重建或者货币补偿。
可选办理方式
-/
def check_8b3b780d39d7_46 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所", none, none, .method, "选择", "房屋产权调换、重建或者货币补偿"⟩
theorem rule_8b3b780d39d7_46 (e : Evidence) (c : Claim) :
    review check_8b3b780d39d7_46 e c = .supported ↔ supported check_8b3b780d39d7_46 e c :=
  supported_iff check_8b3b780d39d7_46 e c
example : tests check_8b3b780d39d7_46 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cf2f37c6a
原文节选
第三十五条（节选）　从事农业技术推广服务活动的单位和个人，可以按照国家和本市规定享受财政扶持、税收、信贷、保险等方面的优惠。
可选办理方式
-/
def check_dbe5e9489fa4_35 : Rule := ⟨"从事农业技术推广服务活动的单位和个人，", none, some "按照国家和本市规定", .method, "享受", "财政扶持、税收、信贷、保险等方面的优惠"⟩
theorem rule_dbe5e9489fa4_35 (e : Evidence) (c : Claim) :
    review check_dbe5e9489fa4_35 e c = .supported ↔ supported check_dbe5e9489fa4_35 e c :=
  supported_iff check_dbe5e9489fa4_35 e c
example : tests check_dbe5e9489fa4_35 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文节选
第五条（节选）　台湾同胞投资者可以委托亲友作为其投资代理人。
可选委托、授权及邀请
-/
def check_4b8fd15e81d3_5 : Rule := ⟨"台湾同胞投资者", none, none, .entrust, "委托", "亲友作为其投资代理人"⟩
theorem rule_4b8fd15e81d3_5 (e : Evidence) (c : Claim) :
    review check_4b8fd15e81d3_5 e c = .supported ↔ supported check_4b8fd15e81d3_5 e c :=
  supported_iff check_4b8fd15e81d3_5 e c
example : tests check_4b8fd15e81d3_5 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文节选
第七条（节选）　在特殊情况下，根据社会公共利益的需要，对台湾同胞投资者的投资可以依照法律程序实行征收，
可选办理方式
-/
def check_4b8fd15e81d3_7 : Rule := ⟨"在特殊情况下，根据社会公共利益的需要，对台湾同胞投资者的投资", none, some "依照法律程序", .method, "实行", "征收"⟩
theorem rule_4b8fd15e81d3_7 (e : Evidence) (c : Claim) :
    review check_4b8fd15e81d3_7 e c = .supported ↔ supported check_4b8fd15e81d3_7 e c :=
  supported_iff check_4b8fd15e81d3_7 e c
example : tests check_4b8fd15e81d3_7 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7f1afaf0076
原文节选
第十四条（节选）　台湾同胞投资者可以依法成立台湾同胞投资企业协会。
可选组织及规划
-/
def check_4b8fd15e81d3_14 : Rule := ⟨"台湾同胞投资者", none, some "依法", .organization, "成立", "台湾同胞投资企业协会"⟩
theorem rule_4b8fd15e81d3_14 (e : Evidence) (c : Claim) :
    review check_4b8fd15e81d3_14 e c = .supported ↔ supported check_4b8fd15e81d3_14 e c :=
  supported_iff check_4b8fd15e81d3_14 e c
example : tests check_4b8fd15e81d3_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第二十五条（节选）　其家属聚居区可以单独成立家属委员会，
可选组织及规划
-/
def check_20c636b1e497_25 : Rule := ⟨"其家属聚居区", none, some "单独", .organization, "成立", "家属委员会"⟩
theorem rule_20c636b1e497_25 (e : Evidence) (c : Claim) :
    review check_20c636b1e497_25 e c = .supported ↔ supported check_20c636b1e497_25 e c :=
  supported_iff check_20c636b1e497_25 e c
example : tests check_20c636b1e497_25 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c78834096c
原文节选
第九条（节选）　市和区建立总工会，具备条件的乡镇、街道可以建立总工会。
可选组织及规划
-/
def check_e3ecc4fc9aeb_9 : Rule := ⟨"市和区建立总工会，具备条件的乡镇、街道", none, none, .organization, "建立", "总工会"⟩
theorem rule_e3ecc4fc9aeb_9 (e : Evidence) (c : Claim) :
    review check_e3ecc4fc9aeb_9 e c = .supported ↔ supported check_e3ecc4fc9aeb_9 e c :=
  supported_iff check_e3ecc4fc9aeb_9 e c
example : tests check_e3ecc4fc9aeb_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第三十一条（节选）　达到市林业行政主管部门规定规模的人工商品林经营者，可以单独编制年采伐限额。
可选组织及规划
-/
def check_2e2c415bb730_31 : Rule := ⟨"达到市林业行政主管部门规定规模的人工商品林经营者，", none, some "单独", .organization, "编制", "年采伐限额"⟩
theorem rule_2e2c415bb730_31 (e : Evidence) (c : Claim) :
    review check_2e2c415bb730_31 e c = .supported ↔ supported check_2e2c415bb730_31 e c :=
  supported_iff check_2e2c415bb730_31 e c
example : tests check_2e2c415bb730_31 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第三十六条（节选）　农业、林业主管部门依据各自职责查处品种权侵权案件，根据当事人自愿的原则，对侵权所造成的损害赔偿可以进行调解。
可选办理方式
-/
def check_cde4d7109e23_36 : Rule := ⟨"农业、林业主管部门依据各自职责查处品种权侵权案件，根据当事人自愿的原则，对侵权所造成的损害赔偿", none, none, .method, "进行", "调解"⟩
theorem rule_cde4d7109e23_36 (e : Evidence) (c : Claim) :
    review check_cde4d7109e23_36 e c = .supported ↔ supported check_cde4d7109e23_36 e c :=
  supported_iff check_cde4d7109e23_36 e c
example : tests check_cde4d7109e23_36 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第三十八条（节选）　农业、林业主管部门所属的综合执法机构或者受其委托的种子管理机构，可以开展种子执法相关工作。
可选组织及规划
-/
def check_cde4d7109e23_38 : Rule := ⟨"农业、林业主管部门所属的综合执法机构或者受其委托的种子管理机构，", none, none, .organization, "开展", "种子执法相关工作"⟩
theorem rule_cde4d7109e23_38 (e : Evidence) (c : Claim) :
    review check_cde4d7109e23_38 e c = .supported ↔ supported check_cde4d7109e23_38 e c :=
  supported_iff check_cde4d7109e23_38 e c
example : tests check_cde4d7109e23_38 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第十五条（节选）　主管机关认为按照申请的时间、地点、路线举行集会、游行、示威，将对交通秩序和社会秩序造成严重影响的，在决定许可时或者决定许可后，可以变更举行集会、游行、示威的时间、地点、路线，
可选决策程序
-/
def check_630fae7820ff_15 : Rule := ⟨"主管机关认为按照申请的时间、地点、路线举行集会、游行、示威，将对交通秩序和社会秩序造成严重影响的，在决定许可时或者决定许可后，", none, none, .decision, "变更", "举行集会、游行、示威的时间、地点、路线"⟩
theorem rule_630fae7820ff_15 (e : Evidence) (c : Claim) :
    review check_630fae7820ff_15 e c = .supported ↔ supported check_630fae7820ff_15 e c :=
  supported_iff check_630fae7820ff_15 e c
example : tests check_630fae7820ff_15 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市审计监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc2e241af8
原文节选
第八条（节选）　审计机关对政府投资或者以政府投资为主的建设项目，可以实施全过程跟踪审计。
可选办理方式
-/
def check_6a4c89ac941f_8 : Rule := ⟨"审计机关对政府投资或者以政府投资为主的建设项目，", none, none, .method, "实施", "全过程跟踪审计"⟩
theorem rule_6a4c89ac941f_8 (e : Evidence) (c : Claim) :
    review check_6a4c89ac941f_8 e c = .supported ↔ supported check_6a4c89ac941f_8 e c :=
  supported_iff check_6a4c89ac941f_8 e c
example : tests check_6a4c89ac941f_8 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第二十七条（节选）　在建设工程合同履行过程中发生争议的，经双方同意，可以申请建设行政主管部门调解。
可选申请及提议
-/
def check_11269947277d_27 : Rule := ⟨"在建设工程合同履行过程中发生争议的，经双方同意，", some "经双方同意", none, .request, "申请", "建设行政主管部门调解"⟩
theorem rule_11269947277d_27 (e : Evidence) (c : Claim) :
    review check_11269947277d_27 e c = .supported ↔ supported check_11269947277d_27 e c :=
  supported_iff check_11269947277d_27 e c
example : tests check_11269947277d_27 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市建筑节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0350571720e
原文节选
第十条（节选）　市建设行政主管部门依据有关法律、法规、规章和标准，可以组织制定新建、改建、扩建建筑节能和既有建筑节能改造、可再生能源的建筑应用、建筑用能系统运行等地方标准。
可选组织及规划
-/
def check_733c1a1fa6bb_10 : Rule := ⟨"市建设行政主管部门依据有关法律、法规、规章和标准，", none, none, .organization, "组织", "制定新建、改建、扩建建筑节能和既有建筑节能改造、可再生能源的建筑应用、建筑用能系统运行等地方标准"⟩
theorem rule_733c1a1fa6bb_10 (e : Evidence) (c : Claim) :
    review check_733c1a1fa6bb_10 e c = .supported ↔ supported check_733c1a1fa6bb_10 e c :=
  supported_iff check_733c1a1fa6bb_10 e c
example : tests check_733c1a1fa6bb_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第三条（节选）　市建设行政主管部门负责全市建设工程质量的监督管理工作，可以委托市建设工程质量监督机构具体组织实施。
可选委托、授权及邀请
-/
def check_300eb0c46c61_3 : Rule := ⟨"市建设行政主管部门负责全市建设工程质量的监督管理工作，", none, none, .entrust, "委托", "市建设工程质量监督机构具体组织实施"⟩
theorem rule_300eb0c46c61_3 (e : Evidence) (c : Claim) :
    review check_300eb0c46c61_3 e c = .supported ↔ supported check_300eb0c46c61_3 e c :=
  supported_iff check_300eb0c46c61_3 e c
example : tests check_300eb0c46c61_3 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第三十三条（节选）　市建设行政主管部门根据本市建设工程质量管理需要，可以组织编制高于国家标准的地方工程建设标准和技术规范，
可选组织及规划
-/
def check_300eb0c46c61_33 : Rule := ⟨"市建设行政主管部门根据本市建设工程质量管理需要，", none, none, .organization, "组织编制", "高于国家标准的地方工程建设标准和技术规范"⟩
theorem rule_300eb0c46c61_33 (e : Evidence) (c : Claim) :
    review check_300eb0c46c61_33 e c = .supported ↔ supported check_300eb0c46c61_33 e c :=
  supported_iff check_300eb0c46c61_33 e c
example : tests check_300eb0c46c61_33 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第二十二条（节选）　志愿者可以参与志愿服务组织开展的志愿服务活动，
可选组织及规划
-/
def check_b53dc4842997_22 : Rule := ⟨"志愿者", none, none, .organization, "参与", "志愿服务组织开展的志愿服务活动"⟩
theorem rule_b53dc4842997_22 (e : Evidence) (c : Claim) :
    review check_b53dc4842997_22 e c = .supported ↔ supported check_b53dc4842997_22 e c :=
  supported_iff check_b53dc4842997_22 e c
example : tests check_b53dc4842997_22 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第二十四条（节选）　志愿者、志愿服务组织、志愿服务对象可以根据需要签订协议，
可选办理方式
-/
def check_b53dc4842997_24 : Rule := ⟨"志愿者、志愿服务组织、志愿服务对象", none, some "根据需要", .method, "签订", "协议"⟩
theorem rule_b53dc4842997_24 (e : Evidence) (c : Claim) :
    review check_b53dc4842997_24 e c = .supported ↔ supported check_b53dc4842997_24 e c :=
  supported_iff check_b53dc4842997_24 e c
example : tests check_b53dc4842997_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第三十一条（节选）　需要志愿服务的单位和个人，可以通过志愿服务信息平台提出需求。
可选办理方式
-/
def check_b53dc4842997_31 : Rule := ⟨"需要志愿服务的单位和个人，", none, none, .method, "通过", "志愿服务信息平台提出需求"⟩
theorem rule_b53dc4842997_31 (e : Evidence) (c : Claim) :
    review check_b53dc4842997_31 e c = .supported ↔ supported check_b53dc4842997_31 e c :=
  supported_iff check_b53dc4842997_31 e c
example : tests check_b53dc4842997_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第二十条（节选）　评标专家参加评标活动可以依法取得劳务报酬。
可选办理方式
-/
def check_ace1addfd1ec_20 : Rule := ⟨"评标专家参加评标活动", none, some "依法", .method, "取得", "劳务报酬"⟩
theorem rule_ace1addfd1ec_20 (e : Evidence) (c : Claim) :
    review check_ace1addfd1ec_20 e c = .supported ↔ supported check_ace1addfd1ec_20 e c :=
  supported_iff check_ace1addfd1ec_20 e c
example : tests check_ace1addfd1ec_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703e2f34c5574d
原文节选
第十一条（节选）　市人民政府根据重污染天气应急预案，可以采取限制部分机动车行驶、限制部分非道路移动机械使用等应急措施，
可选办理方式
-/
def check_2f951d25b636_11 : Rule := ⟨"市人民政府根据重污染天气应急预案，", none, none, .method, "采取", "限制部分机动车行驶、限制部分非道路移动机械使用等应急措施"⟩
theorem rule_2f951d25b636_11 (e : Evidence) (c : Claim) :
    review check_2f951d25b636_11 e c = .supported ↔ supported check_2f951d25b636_11 e c :=
  supported_iff check_2f951d25b636_11 e c
example : tests check_2f951d25b636_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第三十四条（节选）　单位和个人持有身份证、护照、工作证、介绍信等合法证明，可以依法利用档案馆已经开放的档案。
可选办理方式
-/
def check_a01d2347a516_34 : Rule := ⟨"单位和个人持有身份证、护照、工作证、介绍信等合法证明，", none, some "依法", .method, "利用", "档案馆已经开放的档案"⟩
theorem rule_a01d2347a516_34 (e : Evidence) (c : Claim) :
    review check_a01d2347a516_34 e c = .supported ↔ supported check_a01d2347a516_34 e c :=
  supported_iff check_a01d2347a516_34 e c
example : tests check_a01d2347a516_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cabda10b2f
原文节选
第三十八条（节选）　符合本市有关规定条件的残疾人，可以享受居家托养服务补贴。
可选办理方式
-/
def check_f1feda06fcc4_38 : Rule := ⟨"符合本市有关规定条件的残疾人，", none, none, .method, "享受", "居家托养服务补贴"⟩
theorem rule_f1feda06fcc4_38 (e : Evidence) (c : Claim) :
    review check_f1feda06fcc4_38 e c = .supported ↔ supported check_f1feda06fcc4_38 e c :=
  supported_iff check_f1feda06fcc4_38 e c
example : tests check_f1feda06fcc4_38 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第二十五条（节选）　举办者可以依照法律、法规规定取得合理回报。
可选办理方式
-/
def check_34d0618c519f_25 : Rule := ⟨"举办者", none, some "依照法律、法规规定", .method, "取得", "合理回报"⟩
theorem rule_34d0618c519f_25 (e : Evidence) (c : Claim) :
    review check_34d0618c519f_25 e c = .supported ↔ supported check_34d0618c519f_25 e c :=
  supported_iff check_34d0618c519f_25 e c
example : tests check_34d0618c519f_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第十三条（节选）　气象台站在确保公益性气象无偿服务的前提下，可以依法开展气象有偿服务。
可选组织及规划
-/
def check_791c271d9640_13 : Rule := ⟨"气象台站在确保公益性气象无偿服务的前提下，", none, some "依法", .organization, "开展", "气象有偿服务"⟩
theorem rule_791c271d9640_13 (e : Evidence) (c : Claim) :
    review check_791c271d9640_13 e c = .supported ↔ supported check_791c271d9640_13 e c :=
  supported_iff check_791c271d9640_13 e c
example : tests check_791c271d9640_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第十二条（节选）　市人民政府对国家水环境质量标准和水污染物排放标准中未作规定的项目，可以制定本市地方标准；
可选组织及规划
-/
def check_6796228f520e_12 : Rule := ⟨"市人民政府对国家水环境质量标准和水污染物排放标准中未作规定的项目，", none, none, .organization, "制定", "本市地方标准"⟩
theorem rule_6796228f520e_12 (e : Evidence) (c : Claim) :
    review check_6796228f520e_12 e c = .supported ↔ supported check_6796228f520e_12 e c :=
  supported_iff check_6796228f520e_12 e c
example : tests check_6796228f520e_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第十五条（节选）　对超过重点水污染物排放总量控制指标的乡镇（街道）、工业园区，区生态环境主管部门可以暂停审批其新增重点水污染物排放总量的建设项目的环境影响评价文件。
可选决策程序
-/
def check_6796228f520e_15 : Rule := ⟨"对超过重点水污染物排放总量控制指标的乡镇（街道）、工业园区，区生态环境主管部门", none, none, .decision, "暂停", "审批其新增重点水污染物排放总量的建设项目的环境影响评价文件"⟩
theorem rule_6796228f520e_15 (e : Evidence) (c : Claim) :
    review check_6796228f520e_15 e c = .supported ↔ supported check_6796228f520e_15 e c :=
  supported_iff check_6796228f520e_15 e c
example : tests check_6796228f520e_15 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第五十六条（节选）　本市就涉及永定河流域水污染物排放地方标准加强与北京市、河北省的沟通协商，对国家水污染物排放标准中未作规定的项目，可以制定地方水污染物排放标准；
可选组织及规划
-/
def check_1565e1b7abde_56 : Rule := ⟨"本市就涉及永定河流域水污染物排放地方标准加强与北京市、河北省的沟通协商，对国家水污染物排放标准中未作规定的项目，", none, none, .organization, "制定", "地方水污染物排放标准"⟩
theorem rule_1565e1b7abde_56 (e : Evidence) (c : Claim) :
    review check_1565e1b7abde_56 e c = .supported ↔ supported check_1565e1b7abde_56 e c :=
  supported_iff check_1565e1b7abde_56 e c
example : tests check_1565e1b7abde_56 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第十四条（节选）　对行动不便的老年人、残疾人以及其他有特殊困难的当事人，可以提供上门服务。
可选办理方式
-/
def check_8a4910fa2c92_14 : Rule := ⟨"对行动不便的老年人、残疾人以及其他有特殊困难的当事人，", none, none, .method, "提供", "上门服务"⟩
theorem rule_8a4910fa2c92_14 (e : Evidence) (c : Claim) :
    review check_8a4910fa2c92_14 e c = .supported ↔ supported check_8a4910fa2c92_14 e c :=
  supported_iff check_8a4910fa2c92_14 e c
example : tests check_8a4910fa2c92_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189aaccee435966
原文节选
第三十一条（节选）　评估时，可以委托第三方机构就普法责任制落实情况、法治宣传教育效果等进行评估，
可选委托、授权及邀请
-/
def check_aac27703cae1_31 : Rule := ⟨"评估时，", none, none, .entrust, "委托", "第三方机构就普法责任制落实情况、法治宣传教育效果等进行评估"⟩
theorem rule_aac27703cae1_31 (e : Evidence) (c : Claim) :
    review check_aac27703cae1_31 e c = .supported ↔ supported check_aac27703cae1_31 e c :=
  supported_iff check_aac27703cae1_31 e c
example : tests check_aac27703cae1_31 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第二十四条（节选）　以保护湿地生态系统、合理利用湿地资源、开展湿地宣传教育和科学研究为目的的湿地，可以设立市级湿地公园。
可选组织及规划
-/
def check_39ebd596ca3b_24 : Rule := ⟨"以保护湿地生态系统、合理利用湿地资源、开展湿地宣传教育和科学研究为目的的湿地，", none, none, .organization, "设立", "市级湿地公园"⟩
theorem rule_39ebd596ca3b_24 (e : Evidence) (c : Claim) :
    review check_39ebd596ca3b_24 e c = .supported ↔ supported check_39ebd596ca3b_24 e c :=
  supported_iff check_39ebd596ca3b_24 e c
example : tests check_39ebd596ca3b_24 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第十四条（节选）　对国家环境质量标准和国家污染物排放标准中未作规定的项目，本市可以制定地方标准；
可选组织及规划
-/
def check_bff3b40f8659_14 : Rule := ⟨"对国家环境质量标准和国家污染物排放标准中未作规定的项目，本市", none, none, .organization, "制定", "地方标准"⟩
theorem rule_bff3b40f8659_14 (e : Evidence) (c : Claim) :
    review check_bff3b40f8659_14 e c = .supported ↔ supported check_bff3b40f8659_14 e c :=
  supported_iff check_bff3b40f8659_14 e c
example : tests check_bff3b40f8659_14 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第二十一条（节选）　知识产权主管部门和知识产权管理部门可以选聘专家作为技术调查员，
可选委托、授权及邀请
-/
def check_9845eba9a994_21 : Rule := ⟨"知识产权主管部门和知识产权管理部门", none, none, .entrust, "选聘", "专家作为技术调查员"⟩
theorem rule_9845eba9a994_21 (e : Evidence) (c : Claim) :
    review check_9845eba9a994_21 e c = .supported ↔ supported check_9845eba9a994_21 e c :=
  supported_iff check_9845eba9a994_21 e c
example : tests check_9845eba9a994_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第三十六条（节选）　知识产权主管部门和知识产权管理部门依当事人请求，依法对知识产权纠纷进行调解，调解不成的，当事人可以依法提起民事诉讼。
可选申请及提议
-/
def check_9845eba9a994_36 : Rule := ⟨"知识产权主管部门和知识产权管理部门依当事人请求，依法对知识产权纠纷进行调解，调解不成的，当事人", none, some "依法", .request, "提起", "民事诉讼"⟩
theorem rule_9845eba9a994_36 (e : Evidence) (c : Claim) :
    review check_9845eba9a994_36 e c = .supported ↔ supported check_9845eba9a994_36 e c :=
  supported_iff check_9845eba9a994_36 e c
example : tests check_9845eba9a994_36 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第四十条（节选）　对跨区侵犯同一知识产权的案件可以依法请求市知识产权主管部门和市知识产权管理部门处理。
可选申请及提议
-/
def check_9845eba9a994_40 : Rule := ⟨"对跨区侵犯同一知识产权的案件", none, some "依法", .request, "请求", "市知识产权主管部门和市知识产权管理部门处理"⟩
theorem rule_9845eba9a994_40 (e : Evidence) (c : Claim) :
    review check_9845eba9a994_40 e c = .supported ↔ supported check_9845eba9a994_40 e c :=
  supported_iff check_9845eba9a994_40 e c
example : tests check_9845eba9a994_40 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第二十三条（节选）　本市有关国家机关、法律法规授权的具有管理公共事务职能的组织[依据法律、法规和国家有关规定]{.mark}，可以建立本行业、本领域信用评价机制，
可选组织及规划
-/
def check_3f085cebdfae_23 : Rule := ⟨"本市有关国家机关、法律法规授权的具有管理公共事务职能的组织[依据法律、法规和国家有关规定]{.mark}，", none, none, .organization, "建立", "本行业、本领域信用评价机制"⟩
theorem rule_3f085cebdfae_23 (e : Evidence) (c : Claim) :
    review check_3f085cebdfae_23 e c = .supported ↔ supported check_3f085cebdfae_23 e c :=
  supported_iff check_3f085cebdfae_23 e c
example : tests check_3f085cebdfae_23 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市科学技术进步促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859d092f1531
原文节选
第三十六条（节选）　新型研究开发机构在承担政府项目、专业技术职务评审、引进和培养人才、申请建设用地、投资融资服务等方面可以适用科研事业单位相关优惠政策。
可选办理方式
-/
def check_31d3ab42cd18_36 : Rule := ⟨"新型研究开发机构在承担政府项目、专业技术职务评审、引进和培养人才、申请建设用地、投资融资服务等方面", none, none, .method, "适用", "科研事业单位相关优惠政策"⟩
theorem rule_31d3ab42cd18_36 (e : Evidence) (c : Claim) :
    review check_31d3ab42cd18_36 e c = .supported ↔ supported check_31d3ab42cd18_36 e c :=
  supported_iff check_31d3ab42cd18_36 e c
example : tests check_31d3ab42cd18_36 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第十一条（节选）　突发事件应急指挥机构在突发事件应对过程中可以依法发布有关突发事件应对的决定、命令、措施。
可选办理方式
-/
def check_17aebc376d83_11 : Rule := ⟨"突发事件应急指挥机构在突发事件应对过程中", none, some "依法", .method, "发布", "有关突发事件应对的决定、命令、措施"⟩
theorem rule_17aebc376d83_11 (e : Evidence) (c : Claim) :
    review check_17aebc376d83_11 e c = .supported ↔ supported check_17aebc376d83_11 e c :=
  supported_iff check_17aebc376d83_11 e c
example : tests check_17aebc376d83_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第五十二条（节选）　突发事件发生后，履行统一领导职责或者组织处置突发事件的人民政府在必要时可以设立现场指挥部，
可选组织及规划
-/
def check_17aebc376d83_52 : Rule := ⟨"突发事件发生后，履行统一领导职责或者组织处置突发事件的人民政府在必要时", none, none, .organization, "设立", "现场指挥部"⟩
theorem rule_17aebc376d83_52 (e : Evidence) (c : Claim) :
    review check_17aebc376d83_52 e c = .supported ↔ supported check_17aebc376d83_52 e c :=
  supported_iff check_17aebc376d83_52 e c
example : tests check_17aebc376d83_52 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第十四条（节选）　对不具备划定自然保护地条件的，市和区人民政府根据本市野生动物资源状况，可以采取划定禁猎（渔）区、规定禁猎（渔）期等措施予以保护。
可选办理方式
-/
def check_898ca07b41fa_14 : Rule := ⟨"对不具备划定自然保护地条件的，市和区人民政府根据本市野生动物资源状况，", none, none, .method, "采取", "划定禁猎（渔）区、规定禁猎（渔）期等措施予以保护"⟩
theorem rule_898ca07b41fa_14 (e : Evidence) (c : Claim) :
    review check_898ca07b41fa_14 e c = .supported ↔ supported check_898ca07b41fa_14 e c :=
  supported_iff check_898ca07b41fa_14 e c
example : tests check_898ca07b41fa_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第十六条（节选）　园区内可以设立人才交流、培训、信息、保险、法律、公证、金融、会计等服务机构，
可选组织及规划
-/
def check_680d457bf860_16 : Rule := ⟨"园区内", none, none, .organization, "设立", "人才交流、培训、信息、保险、法律、公证、金融、会计等服务机构"⟩
theorem rule_680d457bf860_16 (e : Evidence) (c : Claim) :
    review check_680d457bf860_16 e c = .supported ↔ supported check_680d457bf860_16 e c :=
  supported_iff check_680d457bf860_16 e c
example : tests check_680d457bf860_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
