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

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第十三条（节选）　未提请审议立法项目的，提案人或者起草单位应当书面报请主任会议决定。
分句条件义务
-/
def check_650a97aa7304_13 : Branch := ⟨.d, "未提请审议立法项目的", "提案人或者起草单位", "书面报请主任会议决定", ""⟩
theorem rule_650a97aa7304_13 (e) :
    evaluate check_650a97aa7304_13 e = .opposed ↔ Violated check_650a97aa7304_13 e :=
  conflict_iff _ _
example : tests check_650a97aa7304_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第十七条（节选）　设定行政强制、行政处罚、行政许可、行政收费以及涉及社会公众切身利益等内容的，应当通过座谈会、论证会、听证会等方式，广泛听取各方面的意见建议。
分句条件义务
-/
def check_650a97aa7304_17 : Branch := ⟨.d, "设定行政强制、行政处罚、行政许可、行政收费以及涉及社会公众切身利益等内容的", "", "通过座谈会、论证会、听证会等方式，广泛听取各方面的意见建议", ""⟩
theorem rule_650a97aa7304_17 (e) :
    evaluate check_650a97aa7304_17 e = .opposed ↔ Violated check_650a97aa7304_17 e :=
  conflict_iff _ _
example : tests check_650a97aa7304_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第三十四条（节选）　常务委员会会议审议法规案时，应当邀请有关的市人民代表大会代表列席会议；
分句条件义务
-/
def check_650a97aa7304_34 : Branch := ⟨.d, "常务委员会会议审议法规案时", "", "邀请有关的市人民代表大会代表列席会议", ""⟩
theorem rule_650a97aa7304_34 (e) :
    evaluate check_650a97aa7304_34 e = .opposed ↔ Violated check_650a97aa7304_34 e :=
  conflict_iff _ _
example : tests check_650a97aa7304_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f828a03d6439
原文节选
第六十五条（节选）　市人民代表大会及其常务委员会通过的地方性法规授权市人民政府制定实施性配套规定的，市人民政府应当自地方性法规公布之日起一年内制定、公布并报送常务委员会备案；
分句条件义务
-/
def check_650a97aa7304_65 : Branch := ⟨.d, "市人民代表大会及其常务委员会通过的地方性法规授权市人民政府制定实施性配套规定的", "市人民政府", "自地方性法规公布之日起一年内制定、公布并报送常务委员会备案", ""⟩
theorem rule_650a97aa7304_65 (e) :
    evaluate check_650a97aa7304_65 e = .opposed ↔ Violated check_650a97aa7304_65 e :=
  conflict_iff _ _
example : tests check_650a97aa7304_65 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第十一条（节选）　不符合技术规范和配建标准的，不得核发建设工程规划许可证；
分句条件禁止
-/
def check_c885bab9d078_11 : Branch := ⟨.b, "不符合技术规范和配建标准的", "", "核发建设工程规划许可证", ""⟩
theorem rule_c885bab9d078_11 (e) :
    evaluate check_c885bab9d078_11 e = .opposed ↔ Violated check_c885bab9d078_11 e :=
  conflict_iff _ _
example : tests check_c885bab9d078_11 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第十四条（节选）　业主要求承租车位、车库的，建设单位应当予以出租。
分句条件义务
-/
def check_c885bab9d078_14 : Branch := ⟨.d, "业主要求承租车位、车库的", "建设单位", "予以出租", ""⟩
theorem rule_c885bab9d078_14 (e) :
    evaluate check_c885bab9d078_14 e = .opposed ↔ Violated check_c885bab9d078_14 e :=
  conflict_iff _ _
example : tests check_c885bab9d078_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第十七条（节选）　依法利用现有道路、广场、绿地等资源的地下空间建设停车场的，不得影响其使用功能，不得损害建设用地已设立的用益物权。
条件下的两项禁止
-/
def check_c885bab9d078_17 : Branch := ⟨.bb, "依法利用现有道路、广场、绿地等资源的地下空间建设停车场的", "", "影响其使用功能", "损害建设用地已设立的用益物权"⟩
theorem rule_c885bab9d078_17 (e) :
    evaluate check_c885bab9d078_17 e = .opposed ↔ Violated check_c885bab9d078_17 e :=
  conflict_iff _ _
example : tests check_c885bab9d078_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市停车场建设和管理办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175727862a64398
原文节选
第二十五条（节选）　实行市场调节价的，应当参照类似地段政府定价收费标准合理浮动确定，并做好明码标价工作。
条件下的两项义务
-/
def check_c885bab9d078_25 : Branch := ⟨.dd, "实行市场调节价的", "", "参照类似地段政府定价收费标准合理浮动确定", "做好明码标价工作"⟩
theorem rule_c885bab9d078_25 (e) :
    evaluate check_c885bab9d078_25 e = .opposed ↔ Violated check_c885bab9d078_25 e :=
  conflict_iff _ _
example : tests check_c885bab9d078_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市城市绿地管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6754640a76
原文节选
第七条（节选）　任何单位和个人不得擅自改变绿线内用地的性质、用途，不得破坏绿线内用地的地形、地貌、水体和植被。
两项禁止
-/
def check_fb5617368fec_7 : Branch := ⟨.bb, "", "任何单位和个人", "擅自改变绿线内用地的性质、用途", "破坏绿线内用地的地形、地貌、水体和植被"⟩
theorem rule_fb5617368fec_7 (e) :
    evaluate check_fb5617368fec_7 e = .opposed ↔ Violated check_fb5617368fec_7 e :=
  conflict_iff _ _
example : tests check_fb5617368fec_7 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第十五条（节选）　确需修改的，应当按照原审批程序报送审批。
分句条件义务
-/
def check_1d6a08926a99_15 : Branch := ⟨.d, "确需修改的", "", "按照原审批程序报送审批", ""⟩
theorem rule_1d6a08926a99_15 (e) :
    evaluate check_1d6a08926a99_15 e = .opposed ↔ Violated check_1d6a08926a99_15 e :=
  conflict_iff _ _
example : tests check_1d6a08926a99_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市城市防洪排涝管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c67ded1146b69
原文节选
第二十条（节选）　在地下设立建设用地使用权的，应当优先保障城市排涝设施建设；
分句条件义务
-/
def check_1d6a08926a99_20 : Branch := ⟨.d, "在地下设立建设用地使用权的", "", "优先保障城市排涝设施建设", ""⟩
theorem rule_1d6a08926a99_20 (e) :
    evaluate check_1d6a08926a99_20 e = .opposed ↔ Violated check_1d6a08926a99_20 e :=
  conflict_iff _ _
example : tests check_1d6a08926a99_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第二十条（节选）　因公共利益需要临时占用道路、桥梁、广场、地下通道以及其他公共场地的，应当按照有关规定报经所在地的县（市、区）市容和环境卫生行政主管部门批准；
分句条件义务
-/
def check_0d5594b6f57e_20 : Branch := ⟨.d, "因公共利益需要临时占用道路、桥梁、广场、地下通道以及其他公共场地的", "", "按照有关规定报经所在地的县（市、区）市容和环境卫生行政主管部门批准", ""⟩
theorem rule_0d5594b6f57e_20 (e) :
    evaluate check_0d5594b6f57e_20 e = .opposed ↔ Violated check_0d5594b6f57e_20 e :=
  conflict_iff _ _
example : tests check_0d5594b6f57e_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b65652a0b38
原文节选
第二十一条（节选）　单位和个人不得擅自设置道路路缘接坡，不得擅自在人行道设置隔离墩、车位锁等障碍物。
两项禁止
-/
def check_0d5594b6f57e_21 : Branch := ⟨.bb, "", "单位和个人", "擅自设置道路路缘接坡", "擅自在人行道设置隔离墩、车位锁等障碍物"⟩
theorem rule_0d5594b6f57e_21 (e) :
    evaluate check_0d5594b6f57e_21 e = .opposed ↔ Violated check_0d5594b6f57e_21 e :=
  conflict_iff _ _
example : tests check_0d5594b6f57e_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南平市廊桥保护管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88ac5701dde
原文节选
第十五条（节选）　确需使用明火的，应当在廊桥桥体外的安全区域设置专属的用火设施并指定专人看管。
分句条件义务
-/
def check_9abaa1212eef_15 : Branch := ⟨.d, "确需使用明火的", "", "在廊桥桥体外的安全区域设置专属的用火设施并指定专人看管", ""⟩
theorem rule_9abaa1212eef_15 (e) :
    evaluate check_9abaa1212eef_15 e = .opposed ↔ Violated check_9abaa1212eef_15 e :=
  conflict_iff _ _
example : tests check_9abaa1212eef_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市建瓯历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05fd8aa774d0
原文节选
第三十二条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当将维护、修缮等方案报建瓯历史文化名城保护主管部门批准，依法办理相关手续。
分句条件义务
-/
def check_9db674fea313_32 : Branch := ⟨.d, "对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "", "将维护、修缮等方案报建瓯历史文化名城保护主管部门批准，依法办理相关手续", ""⟩
theorem rule_9db674fea313_32 (e) :
    evaluate check_9db674fea313_32 e = .opposed ↔ Violated check_9db674fea313_32 e :=
  conflict_iff _ _
example : tests check_9db674fea313_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文节选
第十一条（节选）　确需变更的，应当按照原编制程序办理变更手续。
分句条件义务
-/
def check_2d0f699c5cce_11 : Branch := ⟨.d, "确需变更的", "", "按照原编制程序办理变更手续", ""⟩
theorem rule_2d0f699c5cce_11 (e) :
    evaluate check_2d0f699c5cce_11 e = .opposed ↔ Violated check_2d0f699c5cce_11 e :=
  conflict_iff _ _
example : tests check_2d0f699c5cce_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市户外广告设施和招牌设置管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd3c8d6a4da1
原文节选
第二十五条（节选）　经维修不能排除安全隐患的，应当及时拆除。
分句条件义务
-/
def check_2d0f699c5cce_25 : Branch := ⟨.d, "经维修不能排除安全隐患的", "", "及时拆除", ""⟩
theorem rule_2d0f699c5cce_25 (e) :
    evaluate check_2d0f699c5cce_25 e = .opposed ↔ Violated check_2d0f699c5cce_25 e :=
  conflict_iff _ _
example : tests check_2d0f699c5cce_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804631136936a2
原文节选
第三十五条（节选）　对其中属于违法行为的，应当及时告知行政执法部门，并协助调查。
条件下的两项义务
-/
def check_f5323bec3bc2_35 : Branch := ⟨.dd, "对其中属于违法行为的", "", "及时告知行政执法部门", "协助调查"⟩
theorem rule_f5323bec3bc2_35 (e) :
    evaluate check_f5323bec3bc2_35 e = .opposed ↔ Violated check_f5323bec3bc2_35 e :=
  conflict_iff _ _
example : tests check_f5323bec3bc2_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第十八条（节选）　进行项目建设和工程施工时，应当保证朱子文化遗存的完整、安全，不得破坏其历史风貌。
条件下的义务与禁止
-/
def check_e2baa7a7ae66_18 : Branch := ⟨.db, "进行项目建设和工程施工时", "", "保证朱子文化遗存的完整、安全", "破坏其历史风貌"⟩
theorem rule_e2baa7a7ae66_18 (e) :
    evaluate check_e2baa7a7ae66_18 e = .opposed ↔ Violated check_e2baa7a7ae66_18 e :=
  conflict_iff _ _
example : tests check_e2baa7a7ae66_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市朱子文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128290a956bdc
原文节选
第二十三条（节选）　不可移动的朱子文化遗存已经全部毁坏的，应当实施遗址保护，不得擅自在原址上重建。
条件下的义务与禁止
-/
def check_e2baa7a7ae66_23 : Branch := ⟨.db, "不可移动的朱子文化遗存已经全部毁坏的", "", "实施遗址保护", "擅自在原址上重建"⟩
theorem rule_e2baa7a7ae66_23 (e) :
    evaluate check_e2baa7a7ae66_23 e = .opposed ↔ Violated check_e2baa7a7ae66_23 e :=
  conflict_iff _ _
example : tests check_e2baa7a7ae66_23 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市河岸生态地保护规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c583698f30c7
原文节选
第七条（节选）　确需变更的，应当按照批准程序执行。
分句条件义务
-/
def check_bbaf48241c89_7 : Branch := ⟨.d, "确需变更的", "", "按照批准程序执行", ""⟩
theorem rule_bbaf48241c89_7 (e) :
    evaluate check_bbaf48241c89_7 e = .opposed ↔ Violated check_bbaf48241c89_7 e :=
  conflict_iff _ _
example : tests check_bbaf48241c89_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第二十条（节选）　尚未外迁的，应当采取措施对生活垃圾和污水进行收集处理。
分句条件义务
-/
def check_a11bec652210_20 : Branch := ⟨.d, "尚未外迁的", "", "采取措施对生活垃圾和污水进行收集处理", ""⟩
theorem rule_a11bec652210_20 (e) :
    evaluate check_a11bec652210_20 e = .opposed ↔ Violated check_a11bec652210_20 e :=
  conflict_iff _ _
example : tests check_a11bec652210_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第二十二条（节选）　确实无法避开的，应当依照国务院《危险化学品安全管理条例》的有关规定执行。
分句条件义务
-/
def check_a11bec652210_22 : Branch := ⟨.d, "确实无法避开的", "", "依照国务院《危险化学品安全管理条例》的有关规定执行", ""⟩
theorem rule_a11bec652210_22 (e) :
    evaluate check_a11bec652210_22 e = .opposed ↔ Violated check_a11bec652210_22 e :=
  conflict_iff _ _
example : tests check_a11bec652210_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《南平市饮用水水源保护办法》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b6693c00a73
原文节选
第二十五条（节选）　饮用水水源受到污染可能威胁供水安全的，生态环境主管部门应当责令有关企业事业单位和其他生产经营者采取停止排放水污染物等措施，并通报饮用水供水单位和供水、卫生健康、水行政等部门；
条件下的两项义务
-/
def check_a11bec652210_25 : Branch := ⟨.dd, "饮用水水源受到污染可能威胁供水安全的", "生态环境主管部门", "责令有关企业事业单位和其他生产经营者采取停止排放水污染物等措施", "通报饮用水供水单位和供水、卫生健康、水行政等部门"⟩
theorem rule_a11bec652210_25 (e) :
    evaluate check_a11bec652210_25 e = .opposed ↔ Violated check_a11bec652210_25 e :=
  conflict_iff _ _
example : tests check_a11bec652210_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
