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

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第十九条（节选）　涉及其他有关方面事项的，应当征求有关机关和组织的意见。
分句条件义务
-/
def check_9a8ce6c14dde_19 : Branch := ⟨.d, "涉及其他有关方面事项的", "", "征求有关机关和组织的意见", ""⟩
theorem rule_9a8ce6c14dde_19 (e) :
    evaluate check_9a8ce6c14dde_19 e = .opposed ↔ Violated check_9a8ce6c14dde_19 e :=
  conflict_iff _ _
example : tests check_9a8ce6c14dde_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190955350d70556
原文节选
第三十三条（节选）　常务委员会组成人员在常务委员会会议审议地方性法规案之前，应当对地方性法规案进行研究，准备审议意见。
分句条件义务
-/
def check_9a8ce6c14dde_33 : Branch := ⟨.d, "常务委员会组成人员在常务委员会会议审议地方性法规案之前", "", "对地方性法规案进行研究，准备审议意见", ""⟩
theorem rule_9a8ce6c14dde_33 (e) :
    evaluate check_9a8ce6c14dde_33 e = .opposed ↔ Violated check_9a8ce6c14dde_33 e :=
  conflict_iff _ _
example : tests check_9a8ce6c14dde_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第九条（节选）　已建成的住宅区未配套建设养老服务设施或者养老服务设施未达到建设规划标准的，所在地旗区人民政府应当按照每百户不少于20平方米建筑面积的标准，通过新建、改建、购置、置换、租赁等方式进行配置。
分句条件义务
-/
def check_9f28d338bd12_9 : Branch := ⟨.d, "已建成的住宅区未配套建设养老服务设施或者养老服务设施未达到建设规划标准的", "所在地旗区人民政府", "按照每百户不少于20平方米建筑面积的标准，通过新建、改建、购置、置换、租赁等方式进行配置", ""⟩
theorem rule_9f28d338bd12_9 (e) :
    evaluate check_9f28d338bd12_9 e = .opposed ↔ Violated check_9f28d338bd12_9 e :=
  conflict_iff _ _
example : tests check_9f28d338bd12_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a289ecad409a7
原文节选
第三十六条（节选）　养老机构内部设置诊所、卫生所（室）、医务室或者护理站的，应当按照国家医养结合机构审批登记相关规定向卫生健康部门备案，符合条件的纳入基本医疗保险定点范围。
分句条件义务
-/
def check_9f28d338bd12_36 : Branch := ⟨.d, "养老机构内部设置诊所、卫生所（室）、医务室或者护理站的", "", "按照国家医养结合机构审批登记相关规定向卫生健康部门备案，符合条件的纳入基本医疗保险定点范围", ""⟩
theorem rule_9f28d338bd12_36 (e) :
    evaluate check_9f28d338bd12_36 e = .opposed ↔ Violated check_9f28d338bd12_36 e :=
  conflict_iff _ _
example : tests check_9f28d338bd12_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市农村牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05722454f47b3
原文节选
第二十八条（节选）　农村牧区污水实行集中处理的，应当保证出水水质符合国家和地方规定的排放标准，不得排放不达标污水。
条件下的义务与禁止
-/
def check_1a31f5ffe9b1_28 : Branch := ⟨.db, "农村牧区污水实行集中处理的", "", "保证出水水质符合国家和地方规定的排放标准", "排放不达标污水"⟩
theorem rule_1a31f5ffe9b1_28 (e) :
    evaluate check_1a31f5ffe9b1_28 e = .opposed ↔ Violated check_1a31f5ffe9b1_28 e :=
  conflict_iff _ _
example : tests check_1a31f5ffe9b1_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a325550a52ee6
原文节选
第二十四条（节选）　在城市规划区范围内取得建设土地使用权后半年内不能开工建设的，建设单位应当在绿化季节实施临时绿化，满足以植物覆盖裸露土地、防止扬尘的要求。
分句条件义务
-/
def check_0e45be31b32d_24 : Branch := ⟨.d, "在城市规划区范围内取得建设土地使用权后半年内不能开工建设的", "建设单位", "在绿化季节实施临时绿化，满足以植物覆盖裸露土地、防止扬尘的要求", ""⟩
theorem rule_0e45be31b32d_24 (e) :
    evaluate check_0e45be31b32d_24 e = .opposed ↔ Violated check_0e45be31b32d_24 e :=
  conflict_iff _ _
example : tests check_0e45be31b32d_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市天然气开发生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a057246051480b
原文节选
第十五条（节选）　气田采出水确需回注的，应当处理达标后回注已批复的回注井，并实施在线监控。
条件下的两项义务
-/
def check_f22cbfba19cb_15 : Branch := ⟨.dd, "气田采出水确需回注的", "", "处理达标后回注已批复的回注井", "实施在线监控"⟩
theorem rule_f22cbfba19cb_15 (e) :
    evaluate check_f22cbfba19cb_15 e = .opposed ↔ Violated check_f22cbfba19cb_15 e :=
  conflict_iff _ _
example : tests check_f22cbfba19cb_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf5d49474dfa
原文节选
第二十五条（节选）　共用消防设施的维护、更新和改造期间，物业服务人应当采取确保消防安全的有效措施，并在物业服务区域内的显著位置告知。
条件下的两项义务
-/
def check_15495d608bd7_25 : Branch := ⟨.dd, "共用消防设施的维护、更新和改造期间", "物业服务人", "采取确保消防安全的有效措施", "在物业服务区域内的显著位置告知"⟩
theorem rule_15495d608bd7_25 (e) :
    evaluate check_15495d608bd7_25 e = .opposed ↔ Violated check_15495d608bd7_25 e :=
  conflict_iff _ _
example : tests check_15495d608bd7_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第八条（节选）　未经批准，任何单位和个人不得改变防沙治沙规划。
分句条件禁止
-/
def check_d1405020d9d6_8 : Branch := ⟨.b, "未经批准", "任何单位和个人", "改变防沙治沙规划", ""⟩
theorem rule_d1405020d9d6_8 (e) :
    evaluate check_d1405020d9d6_8 e = .opposed ↔ Violated check_d1405020d9d6_8 e :=
  conflict_iff _ _
example : tests check_d1405020d9d6_8 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市库布其沙漠毛乌素沙地治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed98f10ac4f26
原文节选
第十三条（节选）　在库布其沙漠毛乌素沙地建设公路时，建设单位应当通过在道路两侧合理设置网格沙障、种植固沙植物等方式，建设生物防沙阻隔带。
分句条件义务
-/
def check_d1405020d9d6_13 : Branch := ⟨.d, "在库布其沙漠毛乌素沙地建设公路时", "建设单位", "通过在道路两侧合理设置网格沙障、种植固沙植物等方式，建设生物防沙阻隔带", ""⟩
theorem rule_d1405020d9d6_13 (e) :
    evaluate check_d1405020d9d6_13 e = .opposed ↔ Violated check_d1405020d9d6_13 e :=
  conflict_iff _ _
example : tests check_d1405020d9d6_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第十九条（节选）　行政许可权相对集中后，原行政机关应当依法履行政策标准制定、行业管理、事中事后监管等职责，配合承担工作协调、业务指导、人员培训、政策解读、信息共享、文件及数据推送等相关工作。
分句条件义务
-/
def check_6e673c210492_19 : Branch := ⟨.d, "行政许可权相对集中后", "原行政机关", "依法履行政策标准制定、行业管理、事中事后监管等职责，配合承担工作协调、业务指导、人员培训、政策解读、信息共享、文件及数据推送等相关工作", ""⟩
theorem rule_6e673c210492_19 (e) :
    evaluate check_6e673c210492_19 e = .opposed ↔ Violated check_6e673c210492_19 e :=
  conflict_iff _ _
example : tests check_6e673c210492_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d997fdfa154b0
原文节选
第三十七条（节选）　重大自然灾害、公共卫生等突发事件应对期间，政务服务管理部门应当通过专栏办理、专窗服务等方式，集中统一办理相关政务服务事项。
分句条件义务
-/
def check_6e673c210492_37 : Branch := ⟨.d, "重大自然灾害、公共卫生等突发事件应对期间", "政务服务管理部门", "通过专栏办理、专窗服务等方式，集中统一办理相关政务服务事项", ""⟩
theorem rule_6e673c210492_37 (e) :
    evaluate check_6e673c210492_37 e = .opposed ↔ Violated check_6e673c210492_37 e :=
  conflict_iff _ _
example : tests check_6e673c210492_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b495526357047
原文节选
第四十四条（节选）　造成人身伤亡的，应当立即抢救受伤人员并报警。
分句条件义务
-/
def check_f34818534d4b_44 : Branch := ⟨.d, "造成人身伤亡的", "", "立即抢救受伤人员并报警", ""⟩
theorem rule_f34818534d4b_44 (e) :
    evaluate check_f34818534d4b_44 e = .opposed ↔ Violated check_f34818534d4b_44 e :=
  conflict_iff _ _
example : tests check_f34818534d4b_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第十九条（节选）　确因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行，并依法予以补偿。
条件下的两项义务
-/
def check_031a5ec38e46_19 : Branch := ⟨.dd, "确因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", "依法予以补偿"⟩
theorem rule_031a5ec38e46_19 (e) :
    evaluate check_031a5ec38e46_19 e = .opposed ↔ Violated check_031a5ec38e46_19 e :=
  conflict_iff _ _
example : tests check_031a5ec38e46_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1cdc2737bea
原文节选
第二十三条（节选）　民营经济组织依法委托中介服务机构实施中介服务的，行政机关不得利用职权指定或者变相指定中介服务机构；
分句条件禁止
-/
def check_031a5ec38e46_23 : Branch := ⟨.b, "民营经济组织依法委托中介服务机构实施中介服务的", "行政机关", "利用职权指定或者变相指定中介服务机构", ""⟩
theorem rule_031a5ec38e46_23 (e) :
    evaluate check_031a5ec38e46_23 e = .opposed ↔ Violated check_031a5ec38e46_23 e :=
  conflict_iff _ _
example : tests check_031a5ec38e46_23 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第二十一条（节选）　任何单位和个人不得侵占、毁坏或者擅自移动监测设施设备及其标志，不得篡改、伪造监测数据。
两项禁止
-/
def check_50b22565abb8_21 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、毁坏或者擅自移动监测设施设备及其标志", "篡改、伪造监测数据"⟩
theorem rule_50b22565abb8_21 (e) :
    evaluate check_50b22565abb8_21 e = .opposed ↔ Violated check_50b22565abb8_21 e :=
  conflict_iff _ _
example : tests check_50b22565abb8_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第二十八条（节选）　年取用地表水和再生水20万立方米以上的、年取用地下水和疏干水5万立方米以上的，应当安装合格的在线计量设施，并将计量数据接入水资源管理信息系统。
条件下的两项义务
-/
def check_50b22565abb8_28 : Branch := ⟨.dd, "年取用地表水和再生水20万立方米以上的、年取用地下水和疏干水5万立方米以上的", "", "安装合格的在线计量设施", "将计量数据接入水资源管理信息系统"⟩
theorem rule_50b22565abb8_28 (e) :
    evaluate check_50b22565abb8_28 e = .opposed ↔ Violated check_50b22565abb8_28 e :=
  conflict_iff _ _
example : tests check_50b22565abb8_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b5110c76f4c5f
原文节选
第四十六条（节选）　超过强制性用水定额的，应当限期实施节水技术改造。
分句条件义务
-/
def check_50b22565abb8_46 : Branch := ⟨.d, "超过强制性用水定额的", "", "限期实施节水技术改造", ""⟩
theorem rule_50b22565abb8_46 (e) :
    evaluate check_50b22565abb8_46 e = .opposed ↔ Violated check_50b22565abb8_46 e :=
  conflict_iff _ _
example : tests check_50b22565abb8_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018caf3de1c12563
原文节选
第十三条（节选）　主体工程进行改造的，应当将海绵城市设施纳入计划，同步改造。
分句条件义务
-/
def check_3c3d3079b2da_13 : Branch := ⟨.d, "主体工程进行改造的", "", "将海绵城市设施纳入计划，同步改造", ""⟩
theorem rule_3c3d3079b2da_13 (e) :
    evaluate check_3c3d3079b2da_13 e = .opposed ↔ Violated check_3c3d3079b2da_13 e :=
  conflict_iff _ _
example : tests check_3c3d3079b2da_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第二十七条（节选）　不具备处置、利用条件的，应当送交有资质的单位处理。
分句条件义务
-/
def check_acf0f3999ed2_27 : Branch := ⟨.d, "不具备处置、利用条件的", "", "送交有资质的单位处理", ""⟩
theorem rule_acf0f3999ed2_27 (e) :
    evaluate check_acf0f3999ed2_27 e = .opposed ↔ Violated check_acf0f3999ed2_27 e :=
  conflict_iff _ _
example : tests check_acf0f3999ed2_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05721d74947aa
原文节选
第四十七条（节选）　确需排放的，必须经过净化处理，不得超过规定标准排放。
条件下的义务与禁止
-/
def check_acf0f3999ed2_47 : Branch := ⟨.db, "确需排放的", "", "经过净化处理", "超过规定标准排放"⟩
theorem rule_acf0f3999ed2_47 (e) :
    evaluate check_acf0f3999ed2_47 e = .opposed ↔ Violated check_acf0f3999ed2_47 e :=
  conflict_iff _ _
example : tests check_acf0f3999ed2_47 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第十二条（节选）　电梯交付使用前，建设单位或者电梯安装单位应当采取措施防止电梯被其他单位或者个人使用；
分句条件义务
-/
def check_7071c553e9c2_12 : Branch := ⟨.d, "电梯交付使用前", "建设单位或者电梯安装单位", "采取措施防止电梯被其他单位或者个人使用", ""⟩
theorem rule_7071c553e9c2_12 (e) :
    evaluate check_7071c553e9c2_12 e = .opposed ↔ Violated check_7071c553e9c2_12 e :=
  conflict_iff _ _
example : tests check_7071c553e9c2_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018092079fe85aa9
原文节选
第十四条（节选）　电梯经营单位销售电梯时，应当验明电梯的设计文件、产品质量合格证明、安装及使用维修说明、主要部件型式试验报告和监督检验证明等文件，并建立检查验收和销售记录。
条件下的两项义务
-/
def check_7071c553e9c2_14 : Branch := ⟨.dd, "电梯经营单位销售电梯时", "", "验明电梯的设计文件、产品质量合格证明、安装及使用维修说明、主要部件型式试验报告和监督检验证明等文件", "建立检查验收和销售记录"⟩
theorem rule_7071c553e9c2_14 (e) :
    evaluate check_7071c553e9c2_14 e = .opposed ↔ Violated check_7071c553e9c2_14 e :=
  conflict_iff _ _
example : tests check_7071c553e9c2_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《鄂尔多斯市绿色矿山建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05723a07347cc
原文节选
第二十二条（节选）　能够分区、分期修复的，应当分区、分期修复；
分句条件义务
-/
def check_4a2dd4f781f3_22 : Branch := ⟨.d, "能够分区、分期修复的", "", "分区、分期修复", ""⟩
theorem rule_4a2dd4f781f3_22 (e) :
    evaluate check_4a2dd4f781f3_22 e = .opposed ↔ Violated check_4a2dd4f781f3_22 e :=
  conflict_iff _ _
example : tests check_4a2dd4f781f3_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
