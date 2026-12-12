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

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第四十条（节选）　文物收藏单位的安全防护和消防基础设施不符合国家有关规定的，应当及时整改，并不得陈列、展示文物。
条件下的义务与禁止
-/
def check_a0463a945a8f_40 : Branch := ⟨.db, "文物收藏单位的安全防护和消防基础设施不符合国家有关规定的", "", "及时整改", "陈列、展示文物"⟩
theorem rule_a0463a945a8f_40 (e) :
    evaluate check_a0463a945a8f_40 e = .opposed ↔ Violated check_a0463a945a8f_40 e :=
  conflict_iff _ _
example : tests check_a0463a945a8f_40 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第九条（节选）　县级以上地方人民政府及其有关部门编制或者调整国民经济和社会发展规划、土地利用总体规划、城乡规划及其他涉及旅游的专项规划时，应当考虑旅游业发展的需求，并征求同级人民政府旅游主管部门的意见。
条件下的两项义务
-/
def check_50df47bf24e8_9 : Branch := ⟨.dd, "县级以上地方人民政府及其有关部门编制或者调整国民经济和社会发展规划、土地利用总体规划、城乡规划及其他涉及旅游的专项规划时", "", "考虑旅游业发展的需求", "征求同级人民政府旅游主管部门的意见"⟩
theorem rule_50df47bf24e8_9 (e) :
    evaluate check_50df47bf24e8_9 e = .opposed ↔ Violated check_50df47bf24e8_9 e :=
  conflict_iff _ _
example : tests check_50df47bf24e8_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第三十四条（节选）　旅行社与旅游者在旅游合同中约定安排付费旅游项目和购物场所的，应当在显著的位置清晰标明；
分句条件义务
-/
def check_50df47bf24e8_34 : Branch := ⟨.d, "旅行社与旅游者在旅游合同中约定安排付费旅游项目和购物场所的", "", "在显著的位置清晰标明", ""⟩
theorem rule_50df47bf24e8_34 (e) :
    evaluate check_50df47bf24e8_34 e = .opposed ↔ Violated check_50df47bf24e8_34 e :=
  conflict_iff _ _
example : tests check_50df47bf24e8_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811443551b5
原文节选
第五十七条（节选）　旅游经营者经营登山、漂流、探险、蹦极、过山车、攀岩、飞行等高风险旅游项目的，应当按照国家有关规定办理审批手续，配备安保人员。
分句条件义务
-/
def check_50df47bf24e8_57 : Branch := ⟨.d, "旅游经营者经营登山、漂流、探险、蹦极、过山车、攀岩、飞行等高风险旅游项目的", "", "按照国家有关规定办理审批手续，配备安保人员", ""⟩
theorem rule_50df47bf24e8_57 (e) :
    evaluate check_50df47bf24e8_57 e = .opposed ↔ Violated check_50df47bf24e8_57 e :=
  conflict_iff _ _
example : tests check_50df47bf24e8_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第七条（节选）　设置、使用除地面公众移动通信终端、单收无线电台、国家无线电管理机构规定的微功率短距离无线电发射设备以外的无线电台的，应当符合《中华人民共和国无线电管理条例》规定的条件，并依法向无线电管理派出机构申请取得无线电台执照。
条件下的两项义务
-/
def check_e46d7b36361b_7 : Branch := ⟨.dd, "设置、使用除地面公众移动通信终端、单收无线电台、国家无线电管理机构规定的微功率短距离无线电发射设备以外的无线电台的", "", "符合《中华人民共和国无线电管理条例》规定的条件", "依法向无线电管理派出机构申请取得无线电台执照"⟩
theorem rule_e46d7b36361b_7 (e) :
    evaluate check_e46d7b36361b_7 e = .opposed ↔ Violated check_e46d7b36361b_7 e :=
  conflict_iff _ _
example : tests check_e46d7b36361b_7 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第十五条（节选）　因频率规划需要调整或者收回频率的，原频率使用单位和个人必须服从，并积极配合。
条件下的两项义务
-/
def check_e46d7b36361b_15 : Branch := ⟨.dd, "因频率规划需要调整或者收回频率的", "原频率使用单位和个人", "服从", "积极配合"⟩
theorem rule_e46d7b36361b_15 (e) :
    evaluate check_e46d7b36361b_15 e = .opposed ↔ Violated check_e46d7b36361b_15 e :=
  conflict_iff _ _
example : tests check_e46d7b36361b_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第二十条（节选）　进行实效发射试验的，必须向省无线电管理机构或其派出机构办理临时设台手续。
分句条件义务
-/
def check_e46d7b36361b_20 : Branch := ⟨.d, "进行实效发射试验的", "", "向省无线电管理机构或其派出机构办理临时设台手续", ""⟩
theorem rule_e46d7b36361b_20 (e) :
    evaluate check_e46d7b36361b_20 e = .opposed ↔ Violated check_e46d7b36361b_20 e :=
  conflict_iff _ _
example : tests check_e46d7b36361b_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第十五条（节选）　经评估风险等级高的，应当及时实施重点帮扶、监护干预等措施。
分句条件义务
-/
def check_db4030f7699c_15 : Branch := ⟨.d, "经评估风险等级高的", "", "及时实施重点帮扶、监护干预等措施", ""⟩
theorem rule_db4030f7699c_15 (e) :
    evaluate check_db4030f7699c_15 e = .opposed ↔ Violated check_db4030f7699c_15 e :=
  conflict_iff _ _
example : tests check_db4030f7699c_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第四十一条（节选）　发现产品和服务内容可能影响、危害未成年人身心健康或者利用网络对未成年人实施违法犯罪行为的，应当依法采取删除、屏蔽、断开链接、停止提供服务、保存记录等必要处置措施，并按照有关规定向网信、公安等部门报告。
条件下的两项义务
-/
def check_db4030f7699c_41 : Branch := ⟨.dd, "发现产品和服务内容可能影响、危害未成年人身心健康或者利用网络对未成年人实施违法犯罪行为的", "", "依法采取删除、屏蔽、断开链接、停止提供服务、保存记录等必要处置措施", "按照有关规定向网信、公安等部门报告"⟩
theorem rule_db4030f7699c_41 (e) :
    evaluate check_db4030f7699c_41 e = .opposed ↔ Violated check_db4030f7699c_41 e :=
  conflict_iff _ _
example : tests check_db4030f7699c_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第五十二条（节选）　任何企业、组织和个人不得违反国家有关规定向未成年人提供文身服务，不得胁迫、引诱、教唆未成年人文身。
两项禁止
-/
def check_db4030f7699c_52 : Branch := ⟨.bb, "", "任何企业、组织和个人", "违反国家有关规定向未成年人提供文身服务", "胁迫、引诱、教唆未成年人文身"⟩
theorem rule_db4030f7699c_52 (e) :
    evaluate check_db4030f7699c_52 e = .opposed ↔ Violated check_db4030f7699c_52 e :=
  conflict_iff _ _
example : tests check_db4030f7699c_52 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第十一条（节选）　有承诺时限的，应当在承诺时限内办结；
分句条件义务
-/
def check_711703063382_11 : Branch := ⟨.d, "有承诺时限的", "", "在承诺时限内办结", ""⟩
theorem rule_711703063382_11 (e) :
    evaluate check_711703063382_11 e = .opposed ↔ Violated check_711703063382_11 e :=
  conflict_iff _ _
example : tests check_711703063382_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省机关效能建设工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f09b0ce84692a
原文节选
第三十三条（节选）　不属实的，应当作出解释说明。
分句条件义务
-/
def check_711703063382_33 : Branch := ⟨.d, "不属实的", "", "作出解释说明", ""⟩
theorem rule_711703063382_33 (e) :
    evaluate check_711703063382_33 e = .opposed ↔ Violated check_711703063382_33 e :=
  conflict_iff _ _
example : tests check_711703063382_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第五条（节选）　以村民会议、村民代表会议方式推选的，应当有过半数有选举权的村民或者三分之二以上的户的代表或者三分之二以上的村民代表会议组成人员参加投票；
分句条件义务
-/
def check_ef70b5ebcc81_5 : Branch := ⟨.d, "以村民会议、村民代表会议方式推选的", "", "有过半数有选举权的村民或者三分之二以上的户的代表或者三分之二以上的村民代表会议组成人员参加投票", ""⟩
theorem rule_ef70b5ebcc81_5 (e) :
    evaluate check_ef70b5ebcc81_5 e = .opposed ↔ Violated check_ef70b5ebcc81_5 e :=
  conflict_iff _ _
example : tests check_ef70b5ebcc81_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第三十二条（节选）　属局部选举无效的，应当就无效环节局部纠正；
分句条件义务
-/
def check_ef70b5ebcc81_32 : Branch := ⟨.d, "属局部选举无效的", "", "就无效环节局部纠正", ""⟩
theorem rule_ef70b5ebcc81_32 (e) :
    evaluate check_ef70b5ebcc81_32 e = .opposed ↔ Violated check_ef70b5ebcc81_32 e :=
  conflict_iff _ _
example : tests check_ef70b5ebcc81_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第十二条（节选）　未经县级以上地方人民政府林业主管部门授权，任何单位和个人不得以任何形式向社会发布预警预报信息。
分句条件禁止
-/
def check_cdf282c000bd_12 : Branch := ⟨.b, "未经县级以上地方人民政府林业主管部门授权", "任何单位和个人", "以任何形式向社会发布预警预报信息", ""⟩
theorem rule_cdf282c000bd_12 (e) :
    evaluate check_cdf282c000bd_12 e = .opposed ↔ Violated check_cdf282c000bd_12 e :=
  conflict_iff _ _
example : tests check_cdf282c000bd_12 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第五条（节选）　对处理决定不服的，应当依法先申请行政复议；
分句条件义务
-/
def check_4d05489d519a_5 : Branch := ⟨.d, "对处理决定不服的", "", "依法先申请行政复议", ""⟩
theorem rule_4d05489d519a_5 (e) :
    evaluate check_4d05489d519a_5 e = .opposed ↔ Violated check_4d05489d519a_5 e :=
  conflict_iff _ _
example : tests check_4d05489d519a_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第七条（节选）　发生毁坏生产和生活设施以及聚众斗殴、故意伤害他人等违法行为的，公安机关应当依法查处。
分句条件义务
-/
def check_4d05489d519a_7 : Branch := ⟨.d, "发生毁坏生产和生活设施以及聚众斗殴、故意伤害他人等违法行为的", "公安机关", "依法查处", ""⟩
theorem rule_4d05489d519a_7 (e) :
    evaluate check_4d05489d519a_7 e = .opposed ↔ Violated check_4d05489d519a_7 e :=
  conflict_iff _ _
example : tests check_4d05489d519a_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第二十一条（节选）　申请处理林木林地权属争议的，应当向有管辖权的地方人民政府递交申请书和有关林木林地权属凭证，并按照被申请人数提交副本。
条件下的两项义务
-/
def check_4d05489d519a_21 : Branch := ⟨.dd, "申请处理林木林地权属争议的", "", "向有管辖权的地方人民政府递交申请书和有关林木林地权属凭证", "按照被申请人数提交副本"⟩
theorem rule_4d05489d519a_21 (e) :
    evaluate check_4d05489d519a_21 e = .opposed ↔ Violated check_4d05489d519a_21 e :=
  conflict_iff _ _
example : tests check_4d05489d519a_21 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第七条（节选）　对申请材料不齐全或者不符合法定形式的，应当当场或者在五日内一次告知申请人需要补正的全部内容；
分句条件义务
-/
def check_b1c0ba6a5e92_7 : Branch := ⟨.d, "对申请材料不齐全或者不符合法定形式的", "", "当场或者在五日内一次告知申请人需要补正的全部内容", ""⟩
theorem rule_b1c0ba6a5e92_7 (e) :
    evaluate check_b1c0ba6a5e92_7 e = .opposed ↔ Violated check_b1c0ba6a5e92_7 e :=
  conflict_iff _ _
example : tests check_b1c0ba6a5e92_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第二十五条（节选）　无法收回的，应当在林权登记簿上注明，并予以公告。
条件下的两项义务
-/
def check_b1c0ba6a5e92_25 : Branch := ⟨.dd, "无法收回的", "", "在林权登记簿上注明", "予以公告"⟩
theorem rule_b1c0ba6a5e92_25 (e) :
    evaluate check_b1c0ba6a5e92_25 e = .opposed ↔ Violated check_b1c0ba6a5e92_25 e :=
  conflict_iff _ _
example : tests check_b1c0ba6a5e92_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省林权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128026bb34407
原文节选
第二十八条（节选）　无法收回的，应当在林权登记簿上注明，并予以公告。
条件下的两项义务
-/
def check_b1c0ba6a5e92_28 : Branch := ⟨.dd, "无法收回的", "", "在林权登记簿上注明", "予以公告"⟩
theorem rule_b1c0ba6a5e92_28 (e) :
    evaluate check_b1c0ba6a5e92_28 e = .opposed ↔ Violated check_b1c0ba6a5e92_28 e :=
  conflict_iff _ _
example : tests check_b1c0ba6a5e92_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第二十五条（节选）　乡（镇）人民政府接到森林火情报告后，应当采取相应的扑救措施，并按照有关规定上报。
条件下的两项义务
-/
def check_7241dc953955_25 : Branch := ⟨.dd, "乡（镇）人民政府接到森林火情报告后", "", "采取相应的扑救措施", "按照有关规定上报"⟩
theorem rule_7241dc953955_25 (e) :
    evaluate check_7241dc953955_25 e = .opposed ↔ Violated check_7241dc953955_25 e :=
  conflict_iff _ _
example : tests check_7241dc953955_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第二十七条（节选）　武警福建省森林部队执行森林火灾扑救任务时，应当接受火灾发生地县级以上地方人民政府森林防火指挥机构的统一指挥；
分句条件义务
-/
def check_7241dc953955_27 : Branch := ⟨.d, "武警福建省森林部队执行森林火灾扑救任务时", "", "接受火灾发生地县级以上地方人民政府森林防火指挥机构的统一指挥", ""⟩
theorem rule_7241dc953955_27 (e) :
    evaluate check_7241dc953955_27 e = .opposed ↔ Violated check_7241dc953955_27 e :=
  conflict_iff _ _
example : tests check_7241dc953955_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f5532e3580
原文节选
第二十九条（节选）　森林火灾扑灭后，县级以上地方人民政府林业主管部门应当会同有关行政管理部门对森林火灾发生原因、肇事者、事故责任和森林火灾损失等情况进行调查和评估，并向火灾发生地县级人民政府提出调查报告；
条件下的两项义务
-/
def check_7241dc953955_29 : Branch := ⟨.dd, "森林火灾扑灭后", "县级以上地方人民政府林业主管部门", "会同有关行政管理部门对森林火灾发生原因、肇事者、事故责任和森林火灾损失等情况进行调查和评估", "向火灾发生地县级人民政府提出调查报告"⟩
theorem rule_7241dc953955_29 (e) :
    evaluate check_7241dc953955_29 e = .opposed ↔ Violated check_7241dc953955_29 e :=
  conflict_iff _ _
example : tests check_7241dc953955_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第八条（节选）　保护规划和详细规划经批准公布后，必须严格执行，不得擅自更改；
条件下的义务与禁止
-/
def check_0bc4ca759e9e_8 : Branch := ⟨.db, "保护规划和详细规划经批准公布后", "", "严格执行", "擅自更改"⟩
theorem rule_0bc4ca759e9e_8 (e) :
    evaluate check_0bc4ca759e9e_8 e = .opposed ↔ Violated check_0bc4ca759e9e_8 e :=
  conflict_iff _ _
example : tests check_0bc4ca759e9e_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省武夷山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f328955ed1834
原文节选
第十九条（节选）　在其他区域发现文物遗迹的，应当采取措施保护现场，并立即报告当地文化行政管理部门。
条件下的两项义务
-/
def check_0bc4ca759e9e_19 : Branch := ⟨.dd, "在其他区域发现文物遗迹的", "", "采取措施保护现场", "立即报告当地文化行政管理部门"⟩
theorem rule_0bc4ca759e9e_19 (e) :
    evaluate check_0bc4ca759e9e_19 e = .opposed ↔ Violated check_0bc4ca759e9e_19 e :=
  conflict_iff _ _
example : tests check_0bc4ca759e9e_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第四十四条（节选）　对发现存在截留、挪用行为的，有关主管部门应当责令限期改正，并依法追究负有责任的领导人员和直接责任人员的法律责任。
条件下的两项义务
-/
def check_7598e0f34fdd_44 : Branch := ⟨.dd, "对发现存在截留、挪用行为的", "有关主管部门", "责令限期改正", "依法追究负有责任的领导人员和直接责任人员的法律责任"⟩
theorem rule_7598e0f34fdd_44 (e) :
    evaluate check_7598e0f34fdd_44 e = .opposed ↔ Violated check_7598e0f34fdd_44 e :=
  conflict_iff _ _
example : tests check_7598e0f34fdd_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第六十条（节选）　地方各级人民政府及其有关部门应当履行依法作出的政策承诺和签订的合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由不履行承诺或者违反约定。
义务与禁止
-/
def check_7598e0f34fdd_60 : Branch := ⟨.db, "", "地方各级人民政府及其有关部门", "履行依法作出的政策承诺和签订的合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由不履行承诺或者违反约定"⟩
theorem rule_7598e0f34fdd_60 (e) :
    evaluate check_7598e0f34fdd_60 e = .opposed ↔ Violated check_7598e0f34fdd_60 e :=
  conflict_iff _ _
example : tests check_7598e0f34fdd_60 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第六十三条（节选）　任何单位和个人不得对民营经济组织收取清单之外的涉企行政事业性收费和政府定价经营服务性收费，不得擅自提高收费标准、扩大收费范围。
两项禁止
-/
def check_7598e0f34fdd_63 : Branch := ⟨.bb, "", "任何单位和个人", "对民营经济组织收取清单之外的涉企行政事业性收费和政府定价经营服务性收费", "擅自提高收费标准、扩大收费范围"⟩
theorem rule_7598e0f34fdd_63 (e) :
    evaluate check_7598e0f34fdd_63 e = .opposed ↔ Violated check_7598e0f34fdd_63 e :=
  conflict_iff _ _
example : tests check_7598e0f34fdd_63 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第七十条（节选）　有关国家机关依法将民营经济组织列入失信名单时，应当主动告知信用修复程序和条件；
分句条件义务
-/
def check_7598e0f34fdd_70 : Branch := ⟨.d, "有关国家机关依法将民营经济组织列入失信名单时", "", "主动告知信用修复程序和条件", ""⟩
theorem rule_7598e0f34fdd_70 (e) :
    evaluate check_7598e0f34fdd_70 e = .opposed ↔ Violated check_7598e0f34fdd_70 e :=
  conflict_iff _ _
example : tests check_7598e0f34fdd_70 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第七十二条（节选）　行政机关依法委托中介服务机构开展技术性服务的，应当自行承担服务费用，不得转嫁给民营经济组织承担。
条件下的义务与禁止
-/
def check_7598e0f34fdd_72 : Branch := ⟨.db, "行政机关依法委托中介服务机构开展技术性服务的", "", "自行承担服务费用", "转嫁给民营经济组织承担"⟩
theorem rule_7598e0f34fdd_72 (e) :
    evaluate check_7598e0f34fdd_72 e = .opposed ↔ Violated check_7598e0f34fdd_72 e :=
  conflict_iff _ _
example : tests check_7598e0f34fdd_72 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第七十三条（节选）　诉求事项无法明确部门或者涉及多个部门的，应当提请本级地方人民政府指定相关部门办理。
分句条件义务
-/
def check_7598e0f34fdd_73 : Branch := ⟨.d, "诉求事项无法明确部门或者涉及多个部门的", "", "提请本级地方人民政府指定相关部门办理", ""⟩
theorem rule_7598e0f34fdd_73 (e) :
    evaluate check_7598e0f34fdd_73 e = .opposed ↔ Violated check_7598e0f34fdd_73 e :=
  conflict_iff _ _
example : tests check_7598e0f34fdd_73 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省气候资源保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc8473c0507d
原文节选
第十条（节选）　其他组织或者个人需要通过建立探测站点开展气候资源探测活动的，应当在投入运行后三个月内，依法将相关信息报探测活动所在地设区的市级以上气象主管机构备案；
分句条件义务
-/
def check_2f2ccac6d2cf_10 : Branch := ⟨.d, "其他组织或者个人需要通过建立探测站点开展气候资源探测活动的", "", "在投入运行后三个月内，依法将相关信息报探测活动所在地设区的市级以上气象主管机构备案", ""⟩
theorem rule_2f2ccac6d2cf_10 (e) :
    evaluate check_2f2ccac6d2cf_10 e = .opposed ↔ Violated check_2f2ccac6d2cf_10 e :=
  conflict_iff _ _
example : tests check_2f2ccac6d2cf_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第九条（节选）　调整国土空间规划涉及气象探测环境保护范围的，应当组织气象主管机构参加。
分句条件义务
-/
def check_3ff2f7382de5_9 : Branch := ⟨.d, "调整国土空间规划涉及气象探测环境保护范围的", "", "组织气象主管机构参加", ""⟩
theorem rule_3ff2f7382de5_9 (e) :
    evaluate check_3ff2f7382de5_9 e = .opposed ↔ Violated check_3ff2f7382de5_9 e :=
  conflict_iff _ _
example : tests check_3ff2f7382de5_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第十五条（节选）　确需改变播发时间的，应当事先征得发布该气象预报的气象台站同意；
分句条件义务
-/
def check_3ff2f7382de5_15 : Branch := ⟨.d, "确需改变播发时间的", "", "事先征得发布该气象预报的气象台站同意", ""⟩
theorem rule_3ff2f7382de5_15 (e) :
    evaluate check_3ff2f7382de5_15 e = .opposed ↔ Violated check_3ff2f7382de5_15 e :=
  conflict_iff _ _
example : tests check_3ff2f7382de5_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c679531dd68df
原文节选
第十八条（节选）　水利工程管理范围和保护范围与其他重要设施保护区交叉重叠的，应当协商解决；
分句条件义务
-/
def check_9d12f80c5e90_18 : Branch := ⟨.d, "水利工程管理范围和保护范围与其他重要设施保护区交叉重叠的", "", "协商解决", ""⟩
theorem rule_9d12f80c5e90_18 (e) :
    evaluate check_9d12f80c5e90_18 e = .opposed ↔ Violated check_9d12f80c5e90_18 e :=
  conflict_iff _ _
example : tests check_9d12f80c5e90_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第十九条（节选）　征占地面积在五千平方米以上、不满五公顷或者挖填土石方总量在一千立方米以上、不满五万立方米的，应当编制水土保持方案报告表；
分句条件义务
-/
def check_2b2492101078_19 : Branch := ⟨.d, "征占地面积在五千平方米以上、不满五公顷或者挖填土石方总量在一千立方米以上、不满五万立方米的", "", "编制水土保持方案报告表", ""⟩
theorem rule_2b2492101078_19 (e) :
    evaluate check_2b2492101078_19 e = .opposed ↔ Violated check_2b2492101078_19 e :=
  conflict_iff _ _
example : tests check_2b2492101078_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第二十三条（节选）　不能综合利用的，应当堆放在水土保持方案确定的专门存放地，并采取措施保证不产生新的危害；
条件下的两项义务
-/
def check_2b2492101078_23 : Branch := ⟨.dd, "不能综合利用的", "", "堆放在水土保持方案确定的专门存放地", "采取措施保证不产生新的危害"⟩
theorem rule_2b2492101078_23 (e) :
    evaluate check_2b2492101078_23 e = .opposed ↔ Violated check_2b2492101078_23 e :=
  conflict_iff _ _
example : tests check_2b2492101078_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省水政监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128719cf62fae
原文节选
第十三条（节选）　在作出处罚决定之前，应当告知当事人有要求举行听证的权利；
分句条件义务
-/
def check_5bae0adced72_13 : Branch := ⟨.d, "在作出处罚决定之前", "", "告知当事人有要求举行听证的权利", ""⟩
theorem rule_5bae0adced72_13 (e) :
    evaluate check_5bae0adced72_13 e = .opposed ↔ Violated check_5bae0adced72_13 e :=
  conflict_iff _ _
example : tests check_5bae0adced72_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省水政监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128719cf62fae
原文节选
第十九条（节选）　水政监察人员在水政监察活动中侵犯公民、法人和其他组织合法权益的，水行政主管部门应当及时予以纠正；
分句条件义务
-/
def check_5bae0adced72_19 : Branch := ⟨.d, "水政监察人员在水政监察活动中侵犯公民、法人和其他组织合法权益的", "水行政主管部门", "及时予以纠正", ""⟩
theorem rule_5bae0adced72_19 (e) :
    evaluate check_5bae0adced72_19 e = .opposed ↔ Violated check_5bae0adced72_19 e :=
  conflict_iff _ _
example : tests check_5bae0adced72_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第十二条（节选）　未达到水生态环境保护规划确定的水环境质量改善目标要求的，设区的市、县（市、区）人民政府应当编制限期达标规划；
分句条件义务
-/
def check_b68f96ee18c7_12 : Branch := ⟨.d, "未达到水生态环境保护规划确定的水环境质量改善目标要求的", "设区的市、县（市、区）人民政府", "编制限期达标规划", ""⟩
theorem rule_b68f96ee18c7_12 (e) :
    evaluate check_b68f96ee18c7_12 e = .opposed ↔ Violated check_b68f96ee18c7_12 e :=
  conflict_iff _ _
example : tests check_b68f96ee18c7_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第十五条（节选）　未取得排污许可证的，不得排放水污染物。
分句条件禁止
-/
def check_b68f96ee18c7_15 : Branch := ⟨.b, "未取得排污许可证的", "", "排放水污染物", ""⟩
theorem rule_b68f96ee18c7_15 (e) :
    evaluate check_b68f96ee18c7_15 e = .opposed ↔ Violated check_b68f96ee18c7_15 e :=
  conflict_iff _ _
example : tests check_b68f96ee18c7_15 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第二十一条（节选）　建设单位在江河、湖泊新建、改建或者扩大入河湖排污口的，应当经生态环境主管部门同意；
分句条件义务
-/
def check_b68f96ee18c7_21 : Branch := ⟨.d, "建设单位在江河、湖泊新建、改建或者扩大入河湖排污口的", "", "经生态环境主管部门同意", ""⟩
theorem rule_b68f96ee18c7_21 (e) :
    evaluate check_b68f96ee18c7_21 e = .opposed ↔ Violated check_b68f96ee18c7_21 e :=
  conflict_iff _ _
example : tests check_b68f96ee18c7_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第三十五条（节选）　对不符合要求的，生态环境主管部门应当暂停审批该建筑饰面石材集中加工区域内建设项目的环境影响评价文件，并督促其整改。
条件下的两项义务
-/
def check_b68f96ee18c7_35 : Branch := ⟨.dd, "对不符合要求的", "生态环境主管部门", "暂停审批该建筑饰面石材集中加工区域内建设项目的环境影响评价文件", "督促其整改"⟩
theorem rule_b68f96ee18c7_35 (e) :
    evaluate check_b68f96ee18c7_35 e = .opposed ↔ Violated check_b68f96ee18c7_35 e :=
  conflict_iff _ _
example : tests check_b68f96ee18c7_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046ba8499283f
原文节选
第五十三条（节选）　生态环境主管部门接到报告后，应当及时向本级人民政府报告，并抄送水行政、应急管理等有关部门。
条件下的两项义务
-/
def check_b68f96ee18c7_53 : Branch := ⟨.dd, "生态环境主管部门接到报告后", "", "及时向本级人民政府报告", "抄送水行政、应急管理等有关部门"⟩
theorem rule_b68f96ee18c7_53 (e) :
    evaluate check_b68f96ee18c7_53 e = .opposed ↔ Violated check_b68f96ee18c7_53 e :=
  conflict_iff _ _
example : tests check_b68f96ee18c7_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第二十四条（节选）　无法通过上述方式告知的，应当通过政府部门门户网站依法公告的方式告知。
分句条件义务
-/
def check_a068e8f87dec_24 : Branch := ⟨.d, "无法通过上述方式告知的", "", "通过政府部门门户网站依法公告的方式告知", ""⟩
theorem rule_a068e8f87dec_24 (e) :
    evaluate check_a068e8f87dec_24 e = .opposed ↔ Violated check_a068e8f87dec_24 e :=
  conflict_iff _ _
example : tests check_a068e8f87dec_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第二十九条（节选）　未经审核或者经审核不符合要求的，不得作为证据。
分句条件禁止
-/
def check_a068e8f87dec_29 : Branch := ⟨.b, "未经审核或者经审核不符合要求的", "", "作为证据", ""⟩
theorem rule_a068e8f87dec_29 (e) :
    evaluate check_a068e8f87dec_29 e = .opposed ↔ Violated check_a068e8f87dec_29 e :=
  conflict_iff _ _
example : tests check_a068e8f87dec_29 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省治理公路货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a214e42310d94
原文节选
第四十二条（节选）　造成当事人直接经济损失的，应当依法予以赔偿。
分句条件义务
-/
def check_a068e8f87dec_42 : Branch := ⟨.d, "造成当事人直接经济损失的", "", "依法予以赔偿", ""⟩
theorem rule_a068e8f87dec_42 (e) :
    evaluate check_a068e8f87dec_42 e = .opposed ↔ Violated check_a068e8f87dec_42 e :=
  conflict_iff _ _
example : tests check_a068e8f87dec_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省沿海防护林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcd4f2704b4e
原文节选
第八条（节选）　确需变更的，应当经原批准机关批准，并报省、设区的市人民政府林业主管部门备案。
条件下的两项义务
-/
def check_dadd7591e1dd_8 : Branch := ⟨.dd, "确需变更的", "", "经原批准机关批准", "报省、设区的市人民政府林业主管部门备案"⟩
theorem rule_dadd7591e1dd_8 (e) :
    evaluate check_dadd7591e1dd_8 e = .opposed ↔ Violated check_dadd7591e1dd_8 e :=
  conflict_iff _ _
example : tests check_dadd7591e1dd_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5f866f78
原文节选
第九条（节选）　地方性法规、规章的制定机关在立法过程中，应当向社会广泛征求意见，增强社会公众对立法精神的理解；
分句条件义务
-/
def check_a256317e1ab8_9 : Branch := ⟨.d, "地方性法规、规章的制定机关在立法过程中", "", "向社会广泛征求意见，增强社会公众对立法精神的理解", ""⟩
theorem rule_a256317e1ab8_9 (e) :
    evaluate check_a256317e1ab8_9 e = .opposed ↔ Violated check_a256317e1ab8_9 e :=
  conflict_iff _ _
example : tests check_a256317e1ab8_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5f866f78
原文节选
第十条（节选）　司法机关在办案过程中，应当通过以案释法等形式向诉讼参与人宣讲相关法律法规，及时答疑解惑。
分句条件义务
-/
def check_a256317e1ab8_10 : Branch := ⟨.d, "司法机关在办案过程中", "", "通过以案释法等形式向诉讼参与人宣讲相关法律法规，及时答疑解惑", ""⟩
theorem rule_a256317e1ab8_10 (e) :
    evaluate check_a256317e1ab8_10 e = .opposed ↔ Violated check_a256317e1ab8_10 e :=
  conflict_iff _ _
example : tests check_a256317e1ab8_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第二十四条（节选）　项目的发包单位不得向不具有相应测绘资质等级的单位发包，不得让测绘单位低于测绘成本中标。
两项禁止
-/
def check_5ca802163610_24 : Branch := ⟨.bb, "", "项目的发包单位", "向不具有相应测绘资质等级的单位发包", "让测绘单位低于测绘成本中标"⟩
theorem rule_5ca802163610_24 (e) :
    evaluate check_5ca802163610_24 e = .opposed ↔ Violated check_5ca802163610_24 e :=
  conflict_iff _ _
example : tests check_5ca802163610_24 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第四十九条（节选）　设置测绘地理信息基础设施需要占用土地的，设置单位应当依法办理用地手续；
分句条件义务
-/
def check_5ca802163610_49 : Branch := ⟨.d, "设置测绘地理信息基础设施需要占用土地的", "设置单位", "依法办理用地手续", ""⟩
theorem rule_5ca802163610_49 (e) :
    evaluate check_5ca802163610_49 e = .opposed ↔ Violated check_5ca802163610_49 e :=
  conflict_iff _ _
example : tests check_5ca802163610_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第二十七条（节选）　确需退出的，应当经海上搜救中心同意。
分句条件义务
-/
def check_f310a655a25c_27 : Branch := ⟨.d, "确需退出的", "", "经海上搜救中心同意", ""⟩
theorem rule_f310a655a25c_27 (e) :
    evaluate check_f310a655a25c_27 e = .opposed ↔ Violated check_f310a655a25c_27 e :=
  conflict_iff _ _
example : tests check_f310a655a25c_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第十二条（节选）　对建议批准用海有异议的，应当进行复核。
分句条件义务
-/
def check_5d90097a694d_12 : Branch := ⟨.d, "对建议批准用海有异议的", "", "进行复核", ""⟩
theorem rule_5d90097a694d_12 (e) :
    evaluate check_5d90097a694d_12 e = .opposed ↔ Violated check_5d90097a694d_12 e :=
  conflict_iff _ _
example : tests check_5d90097a694d_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第十五条（节选）　列入国家基本建设管理程序的项目需要使用海域的，有关项目审批机关应当在审批、审核或者核准前征求同级海洋行政主管部门的意见；
分句条件义务
-/
def check_5d90097a694d_15 : Branch := ⟨.d, "列入国家基本建设管理程序的项目需要使用海域的", "有关项目审批机关", "在审批、审核或者核准前征求同级海洋行政主管部门的意见", ""⟩
theorem rule_5d90097a694d_15 (e) :
    evaluate check_5d90097a694d_15 e = .opposed ↔ Violated check_5d90097a694d_15 e :=
  conflict_iff _ _
example : tests check_5d90097a694d_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第三十三条（节选）　有关地方人民政府不收回的，其上级人民政府应当责令其限期收回；
分句条件义务
-/
def check_5d90097a694d_33 : Branch := ⟨.d, "有关地方人民政府不收回的", "其上级人民政府", "责令其限期收回", ""⟩
theorem rule_5d90097a694d_33 (e) :
    evaluate check_5d90097a694d_33 e = .opposed ↔ Violated check_5d90097a694d_33 e :=
  conflict_iff _ _
example : tests check_5d90097a694d_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第四十一条（节选）　有关部门应当及时处理，不得推诿。
义务与禁止
-/
def check_f2574a4b8563_41 : Branch := ⟨.db, "", "有关部门", "及时处理", "推诿"⟩
theorem rule_f2574a4b8563_41 (e) :
    evaluate check_f2574a4b8563_41 e = .opposed ↔ Violated check_f2574a4b8563_41 e :=
  conflict_iff _ _
example : tests check_f2574a4b8563_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省海岸带保护与利用管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282843616b17
原文节选
第四十五条（节选）　对海岸带生态造成破坏的，应当责令开展生态修复。
分句条件义务
-/
def check_f2574a4b8563_45 : Branch := ⟨.d, "对海岸带生态造成破坏的", "", "责令开展生态修复", ""⟩
theorem rule_f2574a4b8563_45 (e) :
    evaluate check_f2574a4b8563_45 e = .opposed ↔ Violated check_f2574a4b8563_45 e :=
  conflict_iff _ _
example : tests check_f2574a4b8563_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第十三条（节选）　在海岸举办集会、旅游、娱乐、体育等群众聚集性活动的，应当按照国家和本省有关规定制订安全等工作方案，依法办理相关审批、备案手续；
分句条件义务
-/
def check_2a297d8fe7c6_13 : Branch := ⟨.d, "在海岸举办集会、旅游、娱乐、体育等群众聚集性活动的", "", "按照国家和本省有关规定制订安全等工作方案，依法办理相关审批、备案手续", ""⟩
theorem rule_2a297d8fe7c6_13 (e) :
    evaluate check_2a297d8fe7c6_13 e = .opposed ↔ Violated check_2a297d8fe7c6_13 e :=
  conflict_iff _ _
example : tests check_2a297d8fe7c6_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bb53d06acd
原文节选
第十三条（节选）　不属于其职责范围的，应当及时将有关情况转交有管理职责的部门，并告知当事人。
条件下的两项义务
-/
def check_827a225daf50_13 : Branch := ⟨.dd, "不属于其职责范围的", "", "及时将有关情况转交有管理职责的部门", "告知当事人"⟩
theorem rule_827a225daf50_13 (e) :
    evaluate check_827a225daf50_13 e = .opposed ↔ Violated check_827a225daf50_13 e :=
  conflict_iff _ _
example : tests check_827a225daf50_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第二十八条（节选）　使用、营业期间，应当确保疏散通道畅通。
分句条件义务
-/
def check_ef8e53219b83_28 : Branch := ⟨.d, "使用、营业期间", "", "确保疏散通道畅通", ""⟩
theorem rule_ef8e53219b83_28 (e) :
    evaluate check_ef8e53219b83_28 e = .opposed ↔ Violated check_ef8e53219b83_28 e :=
  conflict_iff _ _
example : tests check_ef8e53219b83_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第三十三条（节选）　渔业船舶之间或者渔港水域内船舶发生碰撞事故或者产生作业纠纷时，应当互通船名、国籍和船籍港，并按照有关规定向渔政渔港监督机构报告。
条件下的两项义务
-/
def check_e15f6fdb746a_33 : Branch := ⟨.dd, "渔业船舶之间或者渔港水域内船舶发生碰撞事故或者产生作业纠纷时", "", "互通船名、国籍和船籍港", "按照有关规定向渔政渔港监督机构报告"⟩
theorem rule_e15f6fdb746a_33 (e) :
    evaluate check_e15f6fdb746a_33 e = .opposed ↔ Violated check_e15f6fdb746a_33 e :=
  conflict_iff _ _
example : tests check_e15f6fdb746a_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第二十二条（节选）　港口设施建设项目竣工后，应当按照国家有关规定进行竣工验收；
分句条件义务
-/
def check_5ab1fd097ab2_22 : Branch := ⟨.d, "港口设施建设项目竣工后", "", "按照国家有关规定进行竣工验收", ""⟩
theorem rule_5ab1fd097ab2_22 (e) :
    evaluate check_5ab1fd097ab2_22 e = .opposed ↔ Violated check_5ab1fd097ab2_22 e :=
  conflict_iff _ _
example : tests check_5ab1fd097ab2_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第十六条（节选）　没有条件恢复、重建的，应当按照国家有关规定缴纳湿地恢复费。
分句条件义务
-/
def check_34bc449f8e32_16 : Branch := ⟨.d, "没有条件恢复、重建的", "", "按照国家有关规定缴纳湿地恢复费", ""⟩
theorem rule_34bc449f8e32_16 (e) :
    evaluate check_34bc449f8e32_16 e = .opposed ↔ Violated check_34bc449f8e32_16 e :=
  conflict_iff _ _
example : tests check_34bc449f8e32_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第十七条（节选）　涉及一般湿地的，应当按照管理权限，征求县级人民政府授权部门的意见。
分句条件义务
-/
def check_34bc449f8e32_17 : Branch := ⟨.d, "涉及一般湿地的", "", "按照管理权限，征求县级人民政府授权部门的意见", ""⟩
theorem rule_34bc449f8e32_17 (e) :
    evaluate check_34bc449f8e32_17 e = .opposed ↔ Violated check_34bc449f8e32_17 e :=
  conflict_iff _ _
example : tests check_34bc449f8e32_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第十七条（节选）　有效期届满需要继续经营的，应当依法申请燃气经营许可证。
分句条件义务
-/
def check_1289ae3a3fe4_17 : Branch := ⟨.d, "有效期届满需要继续经营的", "", "依法申请燃气经营许可证", ""⟩
theorem rule_1289ae3a3fe4_17 (e) :
    evaluate check_1289ae3a3fe4_17 e = .opposed ↔ Violated check_1289ae3a3fe4_17 e :=
  conflict_iff _ _
example : tests check_1289ae3a3fe4_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第二十三条（节选）　燃气经营者应当依法保障用户获得安全、持续、可靠的供气服务，不得擅自提高价格、违法违规收取费用、减少或者限制供气。
义务与禁止
-/
def check_1289ae3a3fe4_23 : Branch := ⟨.db, "", "燃气经营者", "依法保障用户获得安全、持续、可靠的供气服务", "擅自提高价格、违法违规收取费用、减少或者限制供气"⟩
theorem rule_1289ae3a3fe4_23 (e) :
    evaluate check_1289ae3a3fe4_23 e = .opposed ↔ Violated check_1289ae3a3fe4_23 e :=
  conflict_iff _ _
example : tests check_1289ae3a3fe4_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第五十条（节选）　建设单位或者个人在开工前，应当查明建设工程施工范围内地下燃气管线的相关情况；
分句条件义务
-/
def check_1289ae3a3fe4_50 : Branch := ⟨.d, "建设单位或者个人在开工前", "", "查明建设工程施工范围内地下燃气管线的相关情况", ""⟩
theorem rule_1289ae3a3fe4_50 (e) :
    evaluate check_1289ae3a3fe4_50 e = .opposed ↔ Violated check_1289ae3a3fe4_50 e :=
  conflict_iff _ _
example : tests check_1289ae3a3fe4_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第二十一条（节选）　委托父母、配偶或者成年子女参加业主委员会委员选举的，应当以委托人名义参选。
分句条件义务
-/
def check_52156570acf2_21 : Branch := ⟨.d, "委托父母、配偶或者成年子女参加业主委员会委员选举的", "", "以委托人名义参选", ""⟩
theorem rule_52156570acf2_21 (e) :
    evaluate check_52156570acf2_21 e = .opposed ↔ Violated check_52156570acf2_21 e :=
  conflict_iff _ _
example : tests check_52156570acf2_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第三十五条（节选）　建设单位在出售物业前，应当制定临时管理规约，并报物业所在地县（市、区）人民政府物业管理主管部门备案。
条件下的两项义务
-/
def check_52156570acf2_35 : Branch := ⟨.dd, "建设单位在出售物业前", "", "制定临时管理规约", "报物业所在地县（市、区）人民政府物业管理主管部门备案"⟩
theorem rule_52156570acf2_35 (e) :
    evaluate check_52156570acf2_35 e = .opposed ↔ Violated check_52156570acf2_35 e :=
  conflict_iff _ _
example : tests check_52156570acf2_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第四十五条（节选）　任何单位和个人不得擅自变更用途，也不得占用、转让、抵押。
两项禁止
-/
def check_52156570acf2_45 : Branch := ⟨.bb, "", "任何单位和个人", "擅自变更用途", "占用、转让、抵押"⟩
theorem rule_52156570acf2_45 (e) :
    evaluate check_52156570acf2_45 e = .opposed ↔ Violated check_52156570acf2_45 e :=
  conflict_iff _ _
example : tests check_52156570acf2_45 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第四十九条（节选）　供水、供电、供气、通信、有线电视等单位不得强制物业服务企业代收费用，不得因物业服务企业拒绝代收有关费用而停止提供服务。
两项禁止
-/
def check_52156570acf2_49 : Branch := ⟨.bb, "", "供水、供电、供气、通信、有线电视等单位", "强制物业服务企业代收费用", "因物业服务企业拒绝代收有关费用而停止提供服务"⟩
theorem rule_52156570acf2_49 (e) :
    evaluate check_52156570acf2_49 e = .opposed ↔ Violated check_52156570acf2_49 e :=
  conflict_iff _ _
example : tests check_52156570acf2_49 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第十二条（节选）　牲畜定点屠宰厂（场）不再从事牲畜屠宰活动的，应当向原发证机关申请注销牲畜定点屠宰证书，并交回牲畜定点屠宰标志牌。
条件下的两项义务
-/
def check_f61940fa982d_12 : Branch := ⟨.dd, "牲畜定点屠宰厂（场）不再从事牲畜屠宰活动的", "", "向原发证机关申请注销牲畜定点屠宰证书", "交回牲畜定点屠宰标志牌"⟩
theorem rule_f61940fa982d_12 (e) :
    evaluate check_f61940fa982d_12 e = .opposed ↔ Violated check_f61940fa982d_12 e :=
  conflict_iff _ _
example : tests check_f61940fa982d_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第十三条（节选）　牲畜定点屠宰厂（场）变更名称、法定代表人（负责人）的，应当按照规定办理变更牲畜定点屠宰证书手续；
分句条件义务
-/
def check_f61940fa982d_13 : Branch := ⟨.d, "牲畜定点屠宰厂（场）变更名称、法定代表人（负责人）的", "", "按照规定办理变更牲畜定点屠宰证书手续", ""⟩
theorem rule_f61940fa982d_13 (e) :
    evaluate check_f61940fa982d_13 e = .opposed ↔ Violated check_f61940fa982d_13 e :=
  conflict_iff _ _
example : tests check_f61940fa982d_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省牲畜屠宰管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed5413415395d
原文节选
第十五条（节选）　同意设置的，应当报设区的市人民政府和省人民政府农业农村主管部门备案。
分句条件义务
-/
def check_f61940fa982d_15 : Branch := ⟨.d, "同意设置的", "", "报设区的市人民政府和省人民政府农业农村主管部门备案", ""⟩
theorem rule_f61940fa982d_15 (e) :
    evaluate check_f61940fa982d_15 e = .opposed ↔ Violated check_f61940fa982d_15 e :=
  conflict_iff _ _
example : tests check_f61940fa982d_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第三十五条（节选）　企业事业单位或者其他生产经营者造成生态环境损害的，应当按照有关规定承担生态环境损害赔偿责任，并对受损的生态环境进行修复。
条件下的两项义务
-/
def check_476cf185ee3b_35 : Branch := ⟨.dd, "企业事业单位或者其他生产经营者造成生态环境损害的", "", "按照有关规定承担生态环境损害赔偿责任", "对受损的生态环境进行修复"⟩
theorem rule_476cf185ee3b_35 (e) :
    evaluate check_476cf185ee3b_35 e = .opposed ↔ Violated check_476cf185ee3b_35 e :=
  conflict_iff _ _
example : tests check_476cf185ee3b_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第三十七条（节选）　未取得排污许可证的，不得排放污染物。
分句条件禁止
-/
def check_476cf185ee3b_37 : Branch := ⟨.b, "未取得排污许可证的", "", "排放污染物", ""⟩
theorem rule_476cf185ee3b_37 (e) :
    evaluate check_476cf185ee3b_37 e = .opposed ↔ Violated check_476cf185ee3b_37 e :=
  conflict_iff _ _
example : tests check_476cf185ee3b_37 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第六条（节选）　任何单位和个人不得阻碍和破坏依法进行的电信设施建设，不得以侵占、哄抢、破坏、损毁、盗窃以及其他方式危害电信设施安全。
两项禁止
-/
def check_fdf5f53d1ffe_6 : Branch := ⟨.bb, "", "任何单位和个人", "阻碍和破坏依法进行的电信设施建设", "以侵占、哄抢、破坏、损毁、盗窃以及其他方式危害电信设施安全"⟩
theorem rule_fdf5f53d1ffe_6 (e) :
    evaluate check_fdf5f53d1ffe_6 e = .opposed ↔ Violated check_fdf5f53d1ffe_6 e :=
  conflict_iff _ _
example : tests check_fdf5f53d1ffe_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第十五条（节选）　住宅小区、商住楼、办公楼等民用建筑的开发者、所有者或者管理者应当为电信业务经营者使用区域内的配套公用电信设施提供平等的接入和使用条件，不得收取接入费、使用费等性质类似的相关费用。
义务与禁止
-/
def check_fdf5f53d1ffe_15 : Branch := ⟨.db, "", "住宅小区、商住楼、办公楼等民用建筑的开发者、所有者或者管理者", "为电信业务经营者使用区域内的配套公用电信设施提供平等的接入和使用条件", "收取接入费、使用费等性质类似的相关费用"⟩
theorem rule_fdf5f53d1ffe_15 (e) :
    evaluate check_fdf5f53d1ffe_15 e = .opposed ↔ Violated check_fdf5f53d1ffe_15 e :=
  conflict_iff _ _
example : tests check_fdf5f53d1ffe_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第十八条（节选）　需使用城市规划区内绿地的，应当依法向县级以上地方人民政府城市园林绿化行政管理部门申请办理使用绿地的相关手续，并依法缴纳相关费用。
条件下的两项义务
-/
def check_e3195043a382_18 : Branch := ⟨.dd, "需使用城市规划区内绿地的", "", "依法向县级以上地方人民政府城市园林绿化行政管理部门申请办理使用绿地的相关手续", "依法缴纳相关费用"⟩
theorem rule_e3195043a382_18 (e) :
    evaluate check_e3195043a382_18 e = .opposed ↔ Violated check_e3195043a382_18 e :=
  conflict_iff _ _
example : tests check_e3195043a382_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第三十二条（节选）　竣工检验合格的，应当按照规定时限予以供电；
分句条件义务
-/
def check_e3195043a382_32 : Branch := ⟨.d, "竣工检验合格的", "", "按照规定时限予以供电", ""⟩
theorem rule_e3195043a382_32 (e) :
    evaluate check_e3195043a382_32 e = .opposed ↔ Violated check_e3195043a382_32 e :=
  conflict_iff _ _
example : tests check_e3195043a382_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第十五条（节选）　电梯交付使用前，建设单位或者电梯安装单位应当采取措施防止电梯被其他单位或者个人使用；
分句条件义务
-/
def check_28cf3d04b0e9_15 : Branch := ⟨.d, "电梯交付使用前", "建设单位或者电梯安装单位", "采取措施防止电梯被其他单位或者个人使用", ""⟩
theorem rule_28cf3d04b0e9_15 (e) :
    evaluate check_28cf3d04b0e9_15 e = .opposed ↔ Violated check_28cf3d04b0e9_15 e :=
  conflict_iff _ _
example : tests check_28cf3d04b0e9_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第三十二条（节选）　省外企业在本省行政区域内从事电梯维护保养业务和本省企业在省内跨设区的市从事电梯维护保养业务的，应当在业务所在地设区的市设有固定的经营场所，并书面告知所在地设区的市特种设备安全监督管理部门。
条件下的两项义务
-/
def check_28cf3d04b0e9_32 : Branch := ⟨.dd, "省外企业在本省行政区域内从事电梯维护保养业务和本省企业在省内跨设区的市从事电梯维护保养业务的", "", "在业务所在地设区的市设有固定的经营场所", "书面告知所在地设区的市特种设备安全监督管理部门"⟩
theorem rule_28cf3d04b0e9_32 (e) :
    evaluate check_28cf3d04b0e9_32 e = .opposed ↔ Violated check_28cf3d04b0e9_32 e :=
  conflict_iff _ _
example : tests check_28cf3d04b0e9_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第二十五条（节选）　知识产权管理部门在查处涉嫌知识产权违法行为时，当事人应当予以协助、配合，不得拒绝、阻挠。
条件下的义务与禁止
-/
def check_1a181ee11d8c_25 : Branch := ⟨.db, "知识产权管理部门在查处涉嫌知识产权违法行为时", "当事人", "予以协助、配合", "拒绝、阻挠"⟩
theorem rule_1a181ee11d8c_25 (e) :
    evaluate check_1a181ee11d8c_25 e = .opposed ↔ Violated check_1a181ee11d8c_25 e :=
  conflict_iff _ _
example : tests check_1a181ee11d8c_25 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省知识产权保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198df5425e21adf
原文节选
第三十二条（节选）　发现场内经营者有侵犯、假冒他人知识产权的违法行为的，应当及时制止，并报告所在地负有知识产权保护职责的部门。
条件下的两项义务
-/
def check_1a181ee11d8c_32 : Branch := ⟨.dd, "发现场内经营者有侵犯、假冒他人知识产权的违法行为的", "", "及时制止", "报告所在地负有知识产权保护职责的部门"⟩
theorem rule_1a181ee11d8c_32 (e) :
    evaluate check_1a181ee11d8c_32 e = .opposed ↔ Violated check_1a181ee11d8c_32 e :=
  conflict_iff _ _
example : tests check_1a181ee11d8c_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第十九条（节选）　依法公开自然人公共信用信息的，应当进行脱敏处理，并采取安全保护措施。
条件下的两项义务
-/
def check_57dff31da651_19 : Branch := ⟨.dd, "依法公开自然人公共信用信息的", "", "进行脱敏处理", "采取安全保护措施"⟩
theorem rule_57dff31da651_19 (e) :
    evaluate check_57dff31da651_19 e = .opposed ↔ Violated check_57dff31da651_19 e :=
  conflict_iff _ _
example : tests check_57dff31da651_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第三十一条（节选）　任何单位不得在法律、法规或者党中央、国务院规范性文件规定之外增设惩戒措施或者加重惩戒，不得擅自扩大惩戒对象范围。
两项禁止
-/
def check_57dff31da651_31 : Branch := ⟨.bb, "", "任何单位", "在法律、法规或者党中央、国务院规范性文件规定之外增设惩戒措施或者加重惩戒", "擅自扩大惩戒对象范围"⟩
theorem rule_57dff31da651_31 (e) :
    evaluate check_57dff31da651_31 e = .opposed ↔ Violated check_57dff31da651_31 e :=
  conflict_iff _ _
example : tests check_57dff31da651_31 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第三十五条（节选）　科学技术研究开发机构、高等学校的科学技术人员被选派到企业或者农村开展技术服务期间，原单位应当保留其职务（岗位）和工资福利；
分句条件义务
-/
def check_4463078aba46_35 : Branch := ⟨.d, "科学技术研究开发机构、高等学校的科学技术人员被选派到企业或者农村开展技术服务期间", "原单位", "保留其职务（岗位）和工资福利", ""⟩
theorem rule_4463078aba46_35 (e) :
    evaluate check_4463078aba46_35 e = .opposed ↔ Violated check_4463078aba46_35 e :=
  conflict_iff _ _
example : tests check_4463078aba46_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第四十条（节选）　对无法提供产品合格证明或者检验报告的，应当按照国家粮食质量安全标准以及有关规定进行检验，并建立粮食质量安全档案。
条件下的两项义务
-/
def check_3eec6a90b5bc_40 : Branch := ⟨.dd, "对无法提供产品合格证明或者检验报告的", "", "按照国家粮食质量安全标准以及有关规定进行检验", "建立粮食质量安全档案"⟩
theorem rule_3eec6a90b5bc_40 (e) :
    evaluate check_3eec6a90b5bc_40 e = .opposed ↔ Violated check_3eec6a90b5bc_40 e :=
  conflict_iff _ _
example : tests check_3eec6a90b5bc_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b3a5f9c30ebb
原文节选
第四十九条（节选）　粮食应急预案启动后，有关部门应当按照要求及时采取相应措施，保证粮食供应。
分句条件义务
-/
def check_3eec6a90b5bc_49 : Branch := ⟨.d, "粮食应急预案启动后", "有关部门", "按照要求及时采取相应措施，保证粮食供应", ""⟩
theorem rule_3eec6a90b5bc_49 (e) :
    evaluate check_3eec6a90b5bc_49 e = .opposed ↔ Violated check_3eec6a90b5bc_49 e :=
  conflict_iff _ _
example : tests check_3eec6a90b5bc_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省统计条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a2158b4230ab1
原文节选
第四条（节选）　地方各级人民政府应当保障统计机构、统计人员依法独立行使统计调查、统计报告和统计监督的职权，不得将政府统计机构作为完成地方经济社会发展目标的责任单位。
义务与禁止
-/
def check_94ec5413429e_4 : Branch := ⟨.db, "", "地方各级人民政府", "保障统计机构、统计人员依法独立行使统计调查、统计报告和统计监督的职权", "将政府统计机构作为完成地方经济社会发展目标的责任单位"⟩
theorem rule_94ec5413429e_4 (e) :
    evaluate check_94ec5413429e_4 e = .opposed ↔ Violated check_94ec5413429e_4 e :=
  conflict_iff _ _
example : tests check_94ec5413429e_4 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第十二条（节选）　建设单位在开展项目咨询、设计、施工、监理、材料设备购置以及相关招标活动时，应当明确建设工程的绿色建筑等级要求，并组织实施。
条件下的两项义务
-/
def check_86fe564a3c5e_12 : Branch := ⟨.dd, "建设单位在开展项目咨询、设计、施工、监理、材料设备购置以及相关招标活动时", "", "明确建设工程的绿色建筑等级要求", "组织实施"⟩
theorem rule_86fe564a3c5e_12 (e) :
    evaluate check_86fe564a3c5e_12 e = .opposed ↔ Violated check_86fe564a3c5e_12 e :=
  conflict_iff _ _
example : tests check_86fe564a3c5e_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b61206b1801f0
原文节选
第十六条（节选）　建设单位组织工程竣工验收时，应当对建筑是否符合绿色建筑等级要求进行专项查验，并提出查验意见；
条件下的两项义务
-/
def check_86fe564a3c5e_16 : Branch := ⟨.dd, "建设单位组织工程竣工验收时", "", "对建筑是否符合绿色建筑等级要求进行专项查验", "提出查验意见"⟩
theorem rule_86fe564a3c5e_16 (e) :
    evaluate check_86fe564a3c5e_16 e = .opposed ↔ Violated check_86fe564a3c5e_16 e :=
  conflict_iff _ _
example : tests check_86fe564a3c5e_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第十五条（节选）　对较长时间未探望老年人的，赡养人所在的工作单位、村（居）民委员会或者养老机构应当督促其探望。
分句条件义务
-/
def check_852b3b54a213_15 : Branch := ⟨.d, "对较长时间未探望老年人的", "赡养人所在的工作单位、村（居）民委员会或者养老机构", "督促其探望", ""⟩
theorem rule_852b3b54a213_15 (e) :
    evaluate check_852b3b54a213_15 e = .opposed ↔ Violated check_852b3b54a213_15 e :=
  conflict_iff _ _
example : tests check_852b3b54a213_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第十九条（节选）　养老保险经办机构和有关组织应当按时足额支付老年人依法享有的养老金，不得拖欠、克扣或者挪用。
义务与禁止
-/
def check_852b3b54a213_19 : Branch := ⟨.db, "", "养老保险经办机构和有关组织", "按时足额支付老年人依法享有的养老金", "拖欠、克扣或者挪用"⟩
theorem rule_852b3b54a213_19 (e) :
    evaluate check_852b3b54a213_19 e = .opposed ↔ Violated check_852b3b54a213_19 e :=
  conflict_iff _ _
example : tests check_852b3b54a213_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第二十三条（节选）　医疗卫生机构应当为老年人特别是高龄、重病、半失能、失能老年人诊疗提供优先就诊、取药、结算等便利条件，不得拒绝诊治。
义务与禁止
-/
def check_852b3b54a213_23 : Branch := ⟨.db, "", "医疗卫生机构", "为老年人特别是高龄、重病、半失能、失能老年人诊疗提供优先就诊、取药、结算等便利条件", "拒绝诊治"⟩
theorem rule_852b3b54a213_23 (e) :
    evaluate check_852b3b54a213_23 e = .opposed ↔ Violated check_852b3b54a213_23 e :=
  conflict_iff _ _
example : tests check_852b3b54a213_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第三十九条（节选）　同一宗养老服务机构用地有两个或者两个以上用地者的，应当采取招拍挂方式出让土地。
分句条件义务
-/
def check_852b3b54a213_39 : Branch := ⟨.d, "同一宗养老服务机构用地有两个或者两个以上用地者的", "", "采取招拍挂方式出让土地", ""⟩
theorem rule_852b3b54a213_39 (e) :
    evaluate check_852b3b54a213_39 e = .opposed ↔ Violated check_852b3b54a213_39 e :=
  conflict_iff _ _
example : tests check_852b3b54a213_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第五十七条（节选）　老城区和已建成住宅区无养老服务设施或者现有设施未达到标准的，当地政府应当按照每百户不少于十五平方米的标准通过购置、置换、租赁等方式配备养老服务设施。
分句条件义务
-/
def check_852b3b54a213_57 : Branch := ⟨.d, "老城区和已建成住宅区无养老服务设施或者现有设施未达到标准的", "当地政府", "按照每百户不少于十五平方米的标准通过购置、置换、租赁等方式配备养老服务设施", ""⟩
theorem rule_852b3b54a213_57 (e) :
    evaluate check_852b3b54a213_57 e = .opposed ↔ Violated check_852b3b54a213_57 e :=
  conflict_iff _ _
example : tests check_852b3b54a213_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第七十条（节选）　拒不改正的，当地人民政府应当通报批评，并督促其改正。
条件下的两项义务
-/
def check_852b3b54a213_70 : Branch := ⟨.dd, "拒不改正的", "当地人民政府", "通报批评", "督促其改正"⟩
theorem rule_852b3b54a213_70 (e) :
    evaluate check_852b3b54a213_70 e = .opposed ↔ Violated check_852b3b54a213_70 e :=
  conflict_iff _ _
example : tests check_852b3b54a213_70 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第十八条（节选）　涉及水上交通安全的，航道主管部门应当通报辖区海事管理机构。
分句条件义务
-/
def check_8279be21f511_18 : Branch := ⟨.d, "涉及水上交通安全的", "航道主管部门", "通报辖区海事管理机构", ""⟩
theorem rule_8279be21f511_18 (e) :
    evaluate check_8279be21f511_18 e = .opposed ↔ Violated check_8279be21f511_18 e :=
  conflict_iff _ _
example : tests check_8279be21f511_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第三十九条（节选）　公民、法人和其他组织按照要求补正的，应当予以受理；
分句条件义务
-/
def check_10af3cef6da8_39 : Branch := ⟨.d, "公民、法人和其他组织按照要求补正的", "", "予以受理", ""⟩
theorem rule_10af3cef6da8_39 (e) :
    evaluate check_10af3cef6da8_39 e = .opposed ↔ Violated check_10af3cef6da8_39 e :=
  conflict_iff _ _
example : tests check_10af3cef6da8_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第十九条（节选）　不成立而不予采纳的，应当说明理由。
分句条件义务
-/
def check_bb9214469b24_19 : Branch := ⟨.d, "不成立而不予采纳的", "", "说明理由", ""⟩
theorem rule_bb9214469b24_19 (e) :
    evaluate check_bb9214469b24_19 e = .opposed ↔ Violated check_bb9214469b24_19 e :=
  conflict_iff _ _
example : tests check_bb9214469b24_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第二十条（节选）　违法建设当事人收到限期拆除决定后，应当在决定载明的期限内自行拆除违法建筑；
分句条件义务
-/
def check_bb9214469b24_20 : Branch := ⟨.d, "违法建设当事人收到限期拆除决定后", "", "在决定载明的期限内自行拆除违法建筑", ""⟩
theorem rule_bb9214469b24_20 (e) :
    evaluate check_bb9214469b24_20 e = .opposed ↔ Violated check_bb9214469b24_20 e :=
  conflict_iff _ _
example : tests check_bb9214469b24_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第二十三条（节选）　当事人不到场的，应当在公证机构公证或者无利害关系的第三方见证下，实施强制拆除。
分句条件义务
-/
def check_bb9214469b24_23 : Branch := ⟨.d, "当事人不到场的", "", "在公证机构公证或者无利害关系的第三方见证下，实施强制拆除", ""⟩
theorem rule_bb9214469b24_23 (e) :
    evaluate check_bb9214469b24_23 e = .opposed ↔ Violated check_bb9214469b24_23 e :=
  conflict_iff _ _
example : tests check_bb9214469b24_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省违法建设处置若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dec785f38
原文节选
第二十五条（节选）　对当事人合法权益造成损害的，应当依法予以赔偿。
分句条件义务
-/
def check_bb9214469b24_25 : Branch := ⟨.d, "对当事人合法权益造成损害的", "", "依法予以赔偿", ""⟩
theorem rule_bb9214469b24_25 (e) :
    evaluate check_bb9214469b24_25 e = .opposed ↔ Violated check_bb9214469b24_25 e :=
  conflict_iff _ _
example : tests check_bb9214469b24_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第三十七条（节选）　新建、改建、扩建县乡公路的，应当将农村客运站、候车亭、招呼站等设施统一规划，同步设计、同步建设、同步验收。
分句条件义务
-/
def check_5a4237eca946_37 : Branch := ⟨.d, "新建、改建、扩建县乡公路的", "", "将农村客运站、候车亭、招呼站等设施统一规划，同步设计、同步建设、同步验收", ""⟩
theorem rule_5a4237eca946_37 (e) :
    evaluate check_5a4237eca946_37 e = .opposed ↔ Violated check_5a4237eca946_37 e :=
  conflict_iff _ _
example : tests check_5a4237eca946_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第四十三条（节选）　造成道路交通责任事故的，应当依法承担法律责任。
分句条件义务
-/
def check_5a4237eca946_43 : Branch := ⟨.d, "造成道路交通责任事故的", "", "依法承担法律责任", ""⟩
theorem rule_5a4237eca946_43 (e) :
    evaluate check_5a4237eca946_43 e = .opposed ↔ Violated check_5a4237eca946_43 e :=
  conflict_iff _ _
example : tests check_5a4237eca946_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第十六条（节选）　在利用遗体时，应当举行仪式表示对遗体的尊重和对捐献人的敬意，不得有侮辱遗体的行为；
条件下的义务与禁止
-/
def check_4c08378a8bc7_16 : Branch := ⟨.db, "在利用遗体时", "", "举行仪式表示对遗体的尊重和对捐献人的敬意", "有侮辱遗体的行为"⟩
theorem rule_4c08378a8bc7_16 (e) :
    evaluate check_4c08378a8bc7_16 e = .opposed ↔ Violated check_4c08378a8bc7_16 e :=
  conflict_iff _ _
example : tests check_4c08378a8bc7_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省重要水生动物苗种和亲体管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612871977f2fa9
原文节选
第十六条（节选）　给他人造成损失的，应当承担赔偿责任。
分句条件义务
-/
def check_5620425e5eb3_16 : Branch := ⟨.d, "给他人造成损失的", "", "承担赔偿责任", ""⟩
theorem rule_5620425e5eb3_16 (e) :
    evaluate check_5620425e5eb3_16 e = .opposed ↔ Violated check_5620425e5eb3_16 e :=
  conflict_iff _ _
example : tests check_5620425e5eb3_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省闽台关系档案保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916e1f640542ea
原文节选
第十七条（节选）　非国有收藏机构和个人发现所持有的闽台关系档案存在安全隐患的，应当及时采取补救措施；
分句条件义务
-/
def check_ed8422b99659_17 : Branch := ⟨.d, "非国有收藏机构和个人发现所持有的闽台关系档案存在安全隐患的", "", "及时采取补救措施", ""⟩
theorem rule_ed8422b99659_17 (e) :
    evaluate check_ed8422b99659_17 e = .opposed ↔ Violated check_ed8422b99659_17 e :=
  conflict_iff _ _
example : tests check_ed8422b99659_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第十一条（节选）　批准前，应当征求省人民政府交通行政主管部门和国土资源行政主管部门的意见。
分句条件义务
-/
def check_f0948cd3f72e_11 : Branch := ⟨.d, "批准前", "", "征求省人民政府交通行政主管部门和国土资源行政主管部门的意见", ""⟩
theorem rule_f0948cd3f72e_11 (e) :
    evaluate check_f0948cd3f72e_11 e = .opposed ↔ Violated check_f0948cd3f72e_11 e :=
  conflict_iff _ _
example : tests check_f0948cd3f72e_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第二十四条（节选）　已经围垦的，应当按照国家规定的防洪标准进行治理。
分句条件义务
-/
def check_f0948cd3f72e_24 : Branch := ⟨.d, "已经围垦的", "", "按照国家规定的防洪标准进行治理", ""⟩
theorem rule_f0948cd3f72e_24 (e) :
    evaluate check_f0948cd3f72e_24 e = .opposed ↔ Violated check_f0948cd3f72e_24 e :=
  conflict_iff _ _
example : tests check_f0948cd3f72e_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第三十六条（节选）　水库管理单位应当采取先放示警流量然后逐步加大流量的方法开闸泄洪，并应当按照规定提前通知有关部门和单位。
两项明确义务
-/
def check_f0948cd3f72e_36 : Branch := ⟨.dd, "", "水库管理单位", "采取先放示警流量然后逐步加大流量的方法开闸泄洪", "按照规定提前通知有关部门和单位"⟩
theorem rule_f0948cd3f72e_36 (e) :
    evaluate check_f0948cd3f72e_36 e = .opposed ↔ Violated check_f0948cd3f72e_36 e :=
  conflict_iff _ _
example : tests check_f0948cd3f72e_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第二十三条（节选）　任何单位和个人不得向社会散布地震预报意见及其评审结果，不得制造、散布地震谣言。
两项禁止
-/
def check_184ed64d7549_23 : Branch := ⟨.bb, "", "任何单位和个人", "向社会散布地震预报意见及其评审结果", "制造、散布地震谣言"⟩
theorem rule_184ed64d7549_23 (e) :
    evaluate check_184ed64d7549_23 e = .opposed ↔ Violated check_184ed64d7549_23 e :=
  conflict_iff _ _
example : tests check_184ed64d7549_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第二十二条（节选）　县级以上人民代表大会批准本级预算后，本级人民政府财政部门应当按照预算法规定的时限批复各部门预算和下级政府转移支付预算，并将批复的部门预算和下级政府转移支付预算抄送本级人大财经委、常委会有关工作机构。
条件下的两项义务
-/
def check_d4eef2272051_22 : Branch := ⟨.dd, "县级以上人民代表大会批准本级预算后", "本级人民政府财政部门", "按照预算法规定的时限批复各部门预算和下级政府转移支付预算", "将批复的部门预算和下级政府转移支付预算抄送本级人大财经委、常委会有关工作机构"⟩
theorem rule_d4eef2272051_22 (e) :
    evaluate check_d4eef2272051_22 e = .opposed ↔ Violated check_d4eef2272051_22 e :=
  conflict_iff _ _
example : tests check_d4eef2272051_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0427f6044548f
原文节选
第六条（节选）　发现未成年人实施不良行为或者严重不良行为的，应当及时转介有关部门依法处理；
分句条件义务
-/
def check_9e5c80193a1b_6 : Branch := ⟨.d, "发现未成年人实施不良行为或者严重不良行为的", "", "及时转介有关部门依法处理", ""⟩
theorem rule_9e5c80193a1b_6 (e) :
    evaluate check_9e5c80193a1b_6 e = .opposed ↔ Violated check_9e5c80193a1b_6 e :=
  conflict_iff _ _
example : tests check_9e5c80193a1b_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第十一条（节选）　风景名胜区经批准设立并公布后，风景名胜区管理机构应当在主要入口建立标志并按照批准的范围立桩，标明区界。
分句条件义务
-/
def check_73e408255b19_11 : Branch := ⟨.d, "风景名胜区经批准设立并公布后", "风景名胜区管理机构", "在主要入口建立标志并按照批准的范围立桩，标明区界", ""⟩
theorem rule_73e408255b19_11 (e) :
    evaluate check_73e408255b19_11 e = .opposed ↔ Violated check_73e408255b19_11 e :=
  conflict_iff _ _
example : tests check_73e408255b19_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800531641a1
原文节选
第二十二条（节选）　已经建成的，风景名胜区所在地设区的市、县级人民政府应当按照风景名胜区规划依法限期拆除或者逐步迁出。
分句条件义务
-/
def check_73e408255b19_22 : Branch := ⟨.d, "已经建成的", "风景名胜区所在地设区的市、县级人民政府", "按照风景名胜区规划依法限期拆除或者逐步迁出", ""⟩
theorem rule_73e408255b19_22 (e) :
    evaluate check_73e408255b19_22 e = .opposed ↔ Violated check_73e408255b19_22 e :=
  conflict_iff _ _
example : tests check_73e408255b19_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第二十条（节选）　食品生产经营者应当积极配合食品安全监督管理部门采取电子数据备案、网络数据检查、电子信息采集等信息化手段实施监督管理，不得无故推诿拒绝。
义务与禁止
-/
def check_13c31f72871c_20 : Branch := ⟨.db, "", "食品生产经营者", "积极配合食品安全监督管理部门采取电子数据备案、网络数据检查、电子信息采集等信息化手段实施监督管理", "无故推诿拒绝"⟩
theorem rule_13c31f72871c_20 (e) :
    evaluate check_13c31f72871c_20 e = .opposed ↔ Violated check_13c31f72871c_20 e :=
  conflict_iff _ _
example : tests check_13c31f72871c_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第三十条（节选）　餐饮服务提供者对外配送食品的，应当使用专用、封闭、符合保证食品安全所需的温度、湿度等要求的箱（包），并定期清洁、消毒；
条件下的两项义务
-/
def check_13c31f72871c_30 : Branch := ⟨.dd, "餐饮服务提供者对外配送食品的", "", "使用专用、封闭、符合保证食品安全所需的温度、湿度等要求的箱（包）", "定期清洁、消毒"⟩
theorem rule_13c31f72871c_30 (e) :
    evaluate check_13c31f72871c_30 e = .opposed ↔ Violated check_13c31f72871c_30 e :=
  conflict_iff _ _
example : tests check_13c31f72871c_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第四十三条（节选）　在进入批发、零售市场或者生产加工企业之后的，应当向卸货地县级人民政府食品安全监督管理部门报告。
分句条件义务
-/
def check_13c31f72871c_43 : Branch := ⟨.d, "在进入批发、零售市场或者生产加工企业之后的", "", "向卸货地县级人民政府食品安全监督管理部门报告", ""⟩
theorem rule_13c31f72871c_43 (e) :
    evaluate check_13c31f72871c_43 e = .opposed ↔ Violated check_13c31f72871c_43 e :=
  conflict_iff _ _
example : tests check_13c31f72871c_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第八十八条（节选）　有发生食品安全事故的潜在风险的，应当责令立即停止生产经营活动。
分句条件义务
-/
def check_13c31f72871c_88 : Branch := ⟨.d, "有发生食品安全事故的潜在风险的", "", "责令立即停止生产经营活动", ""⟩
theorem rule_13c31f72871c_88 (e) :
    evaluate check_13c31f72871c_88 e = .opposed ↔ Violated check_13c31f72871c_88 e :=
  conflict_iff _ _
example : tests check_13c31f72871c_88 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
