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

/- 《池州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b2db21e6987
原文节选
第二十二条（节选）　因国家利益、社会公共利益需要改变承诺、合同约定的，应当依照法定权限和程序进行，并依法对市场主体受到的损失予以补偿。
条件下的两项义务
-/
def check_61756dabb70e_22 : Branch := ⟨.dd, "因国家利益、社会公共利益需要改变承诺、合同约定的", "", "依照法定权限和程序进行", "依法对市场主体受到的损失予以补偿"⟩
theorem rule_61756dabb70e_22 (e) :
    evaluate check_61756dabb70e_22 e = .opposed ↔ Violated check_61756dabb70e_22 e :=
  conflict_iff _ _
example : tests check_61756dabb70e_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第三十九条（节选）　实行政府指导价的，发展改革部门应当会同住房和城乡建设主管部门根据当地经济发展水平以及人均收入等制定收费标准，并向社会公布。
条件下的两项义务
-/
def check_d5f2004d02a6_39 : Branch := ⟨.dd, "实行政府指导价的", "发展改革部门", "会同住房和城乡建设主管部门根据当地经济发展水平以及人均收入等制定收费标准", "向社会公布"⟩
theorem rule_d5f2004d02a6_39 (e) :
    evaluate check_d5f2004d02a6_39 e = .opposed ↔ Violated check_d5f2004d02a6_39 e :=
  conflict_iff _ _
example : tests check_d5f2004d02a6_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第四十四条（节选）　决定续聘物业服务企业的，业主委员会应当在物业服务合同期限届满前与物业服务企业续签物业服务合同；
分句条件义务
-/
def check_d5f2004d02a6_44 : Branch := ⟨.d, "决定续聘物业服务企业的", "业主委员会", "在物业服务合同期限届满前与物业服务企业续签物业服务合同", ""⟩
theorem rule_d5f2004d02a6_44 (e) :
    evaluate check_d5f2004d02a6_44 e = .opposed ↔ Violated check_d5f2004d02a6_44 e :=
  conflict_iff _ _
example : tests check_d5f2004d02a6_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第四十七条（节选）　对拒不改正的，物业服务企业应当立即报告有关部门。
分句条件义务
-/
def check_d5f2004d02a6_47 : Branch := ⟨.d, "对拒不改正的", "物业服务企业", "立即报告有关部门", ""⟩
theorem rule_d5f2004d02a6_47 (e) :
    evaluate check_d5f2004d02a6_47 e = .opposed ↔ Violated check_d5f2004d02a6_47 e :=
  conflict_iff _ _
example : tests check_d5f2004d02a6_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《池州市住宅电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0f6f2832823
原文节选
第十六条（节选）　维护保养单位不得采用更改软件程序、变动硬件设施等方式设置技术障碍，不得将不符合安全技术规范的零部件用于维护保养。
两项禁止
-/
def check_2f5904455293_16 : Branch := ⟨.bb, "", "维护保养单位", "采用更改软件程序、变动硬件设施等方式设置技术障碍", "将不符合安全技术规范的零部件用于维护保养"⟩
theorem rule_2f5904455293_16 (e) :
    evaluate check_2f5904455293_16 e = .opposed ↔ Violated check_2f5904455293_16 e :=
  conflict_iff _ _
example : tests check_2f5904455293_16 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第二十二条（节选）　携带未在本市行政区域内登记的犬只进入本市行政区域的，应当持有效的犬只狂犬病免疫证，并遵守养犬管理规定；
条件下的两项义务
-/
def check_97f30cab418c_22 : Branch := ⟨.dd, "携带未在本市行政区域内登记的犬只进入本市行政区域的", "", "持有效的犬只狂犬病免疫证", "遵守养犬管理规定"⟩
theorem rule_97f30cab418c_22 (e) :
    evaluate check_97f30cab418c_22 e = .opposed ↔ Violated check_97f30cab418c_22 e :=
  conflict_iff _ _
example : tests check_97f30cab418c_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《池州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01844fc3af1f70c1
原文节选
第二十五条（节选）　犬只伤害他人的，养犬人或者犬只经营机构应当积极履行救助义务，并依法承担相应的法律责任。
条件下的两项义务
-/
def check_97f30cab418c_25 : Branch := ⟨.dd, "犬只伤害他人的", "养犬人或者犬只经营机构", "积极履行救助义务", "依法承担相应的法律责任"⟩
theorem rule_97f30cab418c_25 (e) :
    evaluate check_97f30cab418c_25 e = .opposed ↔ Violated check_97f30cab418c_25 e :=
  conflict_iff _ _
example : tests check_97f30cab418c_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文节选
第十一条（节选）　农村供水工程竣工后，应当按照国家和省有关规定进行验收；
分句条件义务
-/
def check_6ff258f3d1be_11 : Branch := ⟨.d, "农村供水工程竣工后", "", "按照国家和省有关规定进行验收", ""⟩
theorem rule_6ff258f3d1be_11 (e) :
    evaluate check_6ff258f3d1be_11 e = .opposed ↔ Violated check_6ff258f3d1be_11 e :=
  conflict_iff _ _
example : tests check_6ff258f3d1be_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文节选
第十三条（节选）　用水户发现水表异常时，应当及时告知供水单位；
分句条件义务
-/
def check_6ff258f3d1be_13 : Branch := ⟨.d, "用水户发现水表异常时", "", "及时告知供水单位", ""⟩
theorem rule_6ff258f3d1be_13 (e) :
    evaluate check_6ff258f3d1be_13 e = .opposed ↔ Violated check_6ff258f3d1be_13 e :=
  conflict_iff _ _
example : tests check_6ff258f3d1be_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《池州市古建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283644017d2b649a9f0459
原文节选
第三十四条（节选）　不符合保护图则规定使用要求的，文化旅游主管部门和住房城乡建设部门应当按照行业指导要求予以规范，并分别抄告市场监督管理部门。
条件下的两项义务
-/
def check_d8df5b731ae0_34 : Branch := ⟨.dd, "不符合保护图则规定使用要求的", "文化旅游主管部门和住房城乡建设部门", "按照行业指导要求予以规范", "分别抄告市场监督管理部门"⟩
theorem rule_d8df5b731ae0_34 (e) :
    evaluate check_d8df5b731ae0_34 e = .opposed ↔ Violated check_d8df5b731ae0_34 e :=
  conflict_iff _ _
example : tests check_d8df5b731ae0_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第十三条（节选）　确需变更的，应当依照法定程序进行。
分句条件义务
-/
def check_9ddf1a8e5ec8_13 : Branch := ⟨.d, "确需变更的", "", "依照法定程序进行", ""⟩
theorem rule_9ddf1a8e5ec8_13 (e) :
    evaluate check_9ddf1a8e5ec8_13 e = .opposed ↔ Violated check_9ddf1a8e5ec8_13 e :=
  conflict_iff _ _
example : tests check_9ddf1a8e5ec8_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第二十四条（节选）　任何单位和个人在河道采砂过程中发现文物或者文化遗址、遗迹的，应当立即停止作业、保护现场，并报告当地文物管理部门；
条件下的两项义务
-/
def check_5d04df693b27_24 : Branch := ⟨.dd, "任何单位和个人在河道采砂过程中发现文物或者文化遗址、遗迹的", "", "立即停止作业、保护现场", "报告当地文物管理部门"⟩
theorem rule_5d04df693b27_24 (e) :
    evaluate check_5d04df693b27_24 e = .opposed ↔ Violated check_5d04df693b27_24 e :=
  conflict_iff _ _
example : tests check_5d04df693b27_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第二十七条（节选）　市或者县、区人民政府水行政主管部门应当委派监督管理人员在采砂现场核签河道砂石合法来源单证，并不得收取费用。
义务与禁止
-/
def check_5d04df693b27_27 : Branch := ⟨.db, "", "市或者县、区人民政府水行政主管部门", "委派监督管理人员在采砂现场核签河道砂石合法来源单证", "收取费用"⟩
theorem rule_5d04df693b27_27 (e) :
    evaluate check_5d04df693b27_27 e = .opposed ↔ Violated check_5d04df693b27_27 e :=
  conflict_iff _ _
example : tests check_5d04df693b27_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第二十八条（节选）　采砂船舶确需在禁采区滞留的，应当拆除采砂设备，并将采砂设备、工具集中放置在县、区人民政府指定的地点。
条件下的两项义务
-/
def check_5d04df693b27_28 : Branch := ⟨.dd, "采砂船舶确需在禁采区滞留的", "", "拆除采砂设备", "将采砂设备、工具集中放置在县、区人民政府指定的地点"⟩
theorem rule_5d04df693b27_28 (e) :
    evaluate check_5d04df693b27_28 e = .opposed ↔ Violated check_5d04df693b27_28 e :=
  conflict_iff _ _
example : tests check_5d04df693b27_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第三十条（节选）　任何单位和个人不得干扰监管设备的运行，不得破坏或者擅自拆除监管设备、设施。
两项禁止
-/
def check_5d04df693b27_30 : Branch := ⟨.bb, "", "任何单位和个人", "干扰监管设备的运行", "破坏或者擅自拆除监管设备、设施"⟩
theorem rule_5d04df693b27_30 (e) :
    evaluate check_5d04df693b27_30 e = .opposed ↔ Violated check_5d04df693b27_30 e :=
  conflict_iff _ _
example : tests check_5d04df693b27_30 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《池州市海绵城市建设和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f410b993d135a
原文节选
第十条（节选）　市和县、区人民政府自然资源和规划行政主管部门供应城市建设用地时，应当明确海绵城市建设内容和指标要求，并纳入建设项目选址意见书、建设用地规划许可证、建设工程规划许可证。
条件下的两项义务
-/
def check_6f9b970f7a58_10 : Branch := ⟨.dd, "市和县、区人民政府自然资源和规划行政主管部门供应城市建设用地时", "", "明确海绵城市建设内容和指标要求", "纳入建设项目选址意见书、建设用地规划许可证、建设工程规划许可证"⟩
theorem rule_6f9b970f7a58_10 (e) :
    evaluate check_6f9b970f7a58_10 e = .opposed ↔ Violated check_6f9b970f7a58_10 e :=
  conflict_iff _ _
example : tests check_6f9b970f7a58_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《池州市燃放经营烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f626f41b1369
原文节选
第十四条（节选）　劝阻无效的，应当及时向公安机关举报。
分句条件义务
-/
def check_1295ef560f3e_14 : Branch := ⟨.d, "劝阻无效的", "", "及时向公安机关举报", ""⟩
theorem rule_1295ef560f3e_14 (e) :
    evaluate check_1295ef560f3e_14 e = .opposed ↔ Violated check_1295ef560f3e_14 e :=
  conflict_iff _ _
example : tests check_1295ef560f3e_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
