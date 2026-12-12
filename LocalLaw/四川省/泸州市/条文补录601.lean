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

/- 《泸州市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017dda8a324c1dd8
原文节选
第四十二条（节选）　利害关系人要求听证的，应当及时举行听证。
分句条件义务
-/
def check_05671ee0ffd9_42 : Branch := ⟨.d, "利害关系人要求听证的", "", "及时举行听证", ""⟩
theorem rule_05671ee0ffd9_42 (e) :
    evaluate check_05671ee0ffd9_42 e = .opposed ↔ Violated check_05671ee0ffd9_42 e :=
  conflict_iff _ _
example : tests check_05671ee0ffd9_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第十四条（节选）　建设单位向城乡规划主管部门报送建设工程设计方案时，应当提供按照市容标准设置防盗窗、防护网、遮阳（雨）棚、空调外箱等的设计图纸；
分句条件义务
-/
def check_e4c724de63d9_14 : Branch := ⟨.d, "建设单位向城乡规划主管部门报送建设工程设计方案时", "", "提供按照市容标准设置防盗窗、防护网、遮阳（雨）棚、空调外箱等的设计图纸", ""⟩
theorem rule_e4c724de63d9_14 (e) :
    evaluate check_e4c724de63d9_14 e = .opposed ↔ Violated check_e4c724de63d9_14 e :=
  conflict_iff _ _
example : tests check_e4c724de63d9_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第三十六条（节选）　处置建筑垃圾的单位在运输建筑垃圾时，应当对运输车辆采取全密闭措施，不得丢弃、遗撒。
条件下的义务与禁止
-/
def check_e4c724de63d9_36 : Branch := ⟨.db, "处置建筑垃圾的单位在运输建筑垃圾时", "", "对运输车辆采取全密闭措施", "丢弃、遗撒"⟩
theorem rule_e4c724de63d9_36 (e) :
    evaluate check_e4c724de63d9_36 e = .opposed ↔ Violated check_e4c724de63d9_36 e :=
  conflict_iff _ _
example : tests check_e4c724de63d9_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第四十三条（节选）　粪便外溢时，责任人应当及时处理；
分句条件义务
-/
def check_e4c724de63d9_43 : Branch := ⟨.d, "粪便外溢时", "责任人", "及时处理", ""⟩
theorem rule_e4c724de63d9_43 (e) :
    evaluate check_e4c724de63d9_43 e = .opposed ↔ Violated check_e4c724de63d9_43 e :=
  conflict_iff _ _
example : tests check_e4c724de63d9_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第四十五条（节选）　当事人不在场的，行政执法机关应当在事后立即通知当事人，并依法作出处理。
条件下的两项义务
-/
def check_e4c724de63d9_45 : Branch := ⟨.dd, "当事人不在场的", "行政执法机关", "在事后立即通知当事人", "依法作出处理"⟩
theorem rule_e4c724de63d9_45 (e) :
    evaluate check_e4c724de63d9_45 e = .opposed ↔ Violated check_e4c724de63d9_45 e :=
  conflict_iff _ _
example : tests check_e4c724de63d9_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泸州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc0e1646339c
原文节选
第七十三条（节选）　造成损失的，应当承担赔偿责任。
分句条件义务
-/
def check_e4c724de63d9_73 : Branch := ⟨.d, "造成损失的", "", "承担赔偿责任", ""⟩
theorem rule_e4c724de63d9_73 (e) :
    evaluate check_e4c724de63d9_73 e = .opposed ↔ Violated check_e4c724de63d9_73 e :=
  conflict_iff _ _
example : tests check_e4c724de63d9_73 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第三十二条（节选）　公民聚餐时，应当使用公筷公勺或者实行分餐；
分句条件义务
-/
def check_7271edafc76c_32 : Branch := ⟨.d, "公民聚餐时", "", "使用公筷公勺或者实行分餐", ""⟩
theorem rule_7271edafc76c_32 (e) :
    evaluate check_7271edafc76c_32 e = .opposed ↔ Violated check_7271edafc76c_32 e :=
  conflict_iff _ _
example : tests check_7271edafc76c_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泸州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837cc97a1c33b8
原文节选
第十四条（节选）　设计单位开展规划方案设计、初步设计和施工图设计时，应当按照海绵城市技术标准和规范，同步编制海绵城市建设设计专篇。
分句条件义务
-/
def check_23566d75acb0_14 : Branch := ⟨.d, "设计单位开展规划方案设计、初步设计和施工图设计时", "", "按照海绵城市技术标准和规范，同步编制海绵城市建设设计专篇", ""⟩
theorem rule_23566d75acb0_14 (e) :
    evaluate check_23566d75acb0_14 e = .opposed ↔ Violated check_23566d75acb0_14 e :=
  conflict_iff _ _
example : tests check_23566d75acb0_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第二十四条（节选）　物业服务人代收后未及时交付专业经营单位的，专业经营单位应当依法向物业服务人追收，不得采取停水、停电、停气等影响已交费业主和物业使用人正常生活的方式追收。
条件下的义务与禁止
-/
def check_a28ed77b1bf1_24 : Branch := ⟨.db, "物业服务人代收后未及时交付专业经营单位的", "专业经营单位", "依法向物业服务人追收", "采取停水、停电、停气等影响已交费业主和物业使用人正常生活的方式追收"⟩
theorem rule_a28ed77b1bf1_24 (e) :
    evaluate check_a28ed77b1bf1_24 e = .opposed ↔ Violated check_a28ed77b1bf1_24 e :=
  conflict_iff _ _
example : tests check_a28ed77b1bf1_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第二十六条（节选）　经供电专业经营单位确认符合电力容量、安装条件和用电安全的，物业服务人、业主委员会应当予以配合。
分句条件义务
-/
def check_a28ed77b1bf1_26 : Branch := ⟨.d, "经供电专业经营单位确认符合电力容量、安装条件和用电安全的", "物业服务人、业主委员会", "予以配合", ""⟩
theorem rule_a28ed77b1bf1_26 (e) :
    evaluate check_a28ed77b1bf1_26 e = .opposed ↔ Violated check_a28ed77b1bf1_26 e :=
  conflict_iff _ _
example : tests check_a28ed77b1bf1_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第二十九条（节选）　新建物业未出售的，建设单位应当在办理不动产权登记前，按照相关规定交存首期维修资金。
分句条件义务
-/
def check_a28ed77b1bf1_29 : Branch := ⟨.d, "新建物业未出售的", "建设单位", "在办理不动产权登记前，按照相关规定交存首期维修资金", ""⟩
theorem rule_a28ed77b1bf1_29 (e) :
    evaluate check_a28ed77b1bf1_29 e = .opposed ↔ Violated check_a28ed77b1bf1_29 e :=
  conflict_iff _ _
example : tests check_a28ed77b1bf1_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第十四条（节选）　未经市人民政府文化主管部门同意，不得移动泸州市白酒历史文化遗产保护标志；
分句条件禁止
-/
def check_98c468a8704c_14 : Branch := ⟨.b, "未经市人民政府文化主管部门同意", "", "移动泸州市白酒历史文化遗产保护标志", ""⟩
theorem rule_98c468a8704c_14 (e) :
    evaluate check_98c468a8704c_14 e = .opposed ↔ Violated check_98c468a8704c_14 e :=
  conflict_iff _ _
example : tests check_98c468a8704c_14 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第二十六条（节选）　有关单位和个人需要对红色物质资源进行修缮、修复的，应当根据红色资源的级别向市、县（区）人民政府文化和旅游部门提出申请，依法取得批准。
分句条件义务
-/
def check_4236045c0ac9_26 : Branch := ⟨.d, "有关单位和个人需要对红色物质资源进行修缮、修复的", "", "根据红色资源的级别向市、县（区）人民政府文化和旅游部门提出申请，依法取得批准", ""⟩
theorem rule_4236045c0ac9_26 (e) :
    evaluate check_4236045c0ac9_26 e = .opposed ↔ Violated check_4236045c0ac9_26 e :=
  conflict_iff _ _
example : tests check_4236045c0ac9_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泸州市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a15395eb373a38
原文节选
第三十五条（节选）　市、县（区）人民政府及公安、民政、自然资源和规划、住房城乡建设、交通运输、文化和旅游等部门开发公众服务平台、建设公共交通站台、设置旅游交通标识时，应当包含不可移动红色资源标识；
分句条件义务
-/
def check_4236045c0ac9_35 : Branch := ⟨.d, "市、县（区）人民政府及公安、民政、自然资源和规划、住房城乡建设、交通运输、文化和旅游等部门开发公众服务平台、建设公共交通站台、设置旅游交通标识时", "", "包含不可移动红色资源标识", ""⟩
theorem rule_4236045c0ac9_35 (e) :
    evaluate check_4236045c0ac9_35 e = .opposed ↔ Violated check_4236045c0ac9_35 e :=
  conflict_iff _ _
example : tests check_4236045c0ac9_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第十五条（节选）　市、县（区）人民政府住房和城乡建设行政主管部门在建设工程综合竣工验收备案时，应当听取查处机关、乡（镇）人民政府、街道办事处对建设工程是否附有违法建构（筑）物的意见，并进行核实。
条件下的两项义务
-/
def check_c33ddbb2cd12_15 : Branch := ⟨.dd, "市、县（区）人民政府住房和城乡建设行政主管部门在建设工程综合竣工验收备案时", "", "听取查处机关、乡（镇）人民政府、街道办事处对建设工程是否附有违法建构（筑）物的意见", "进行核实"⟩
theorem rule_c33ddbb2cd12_15 (e) :
    evaluate check_c33ddbb2cd12_15 e = .opposed ↔ Violated check_c33ddbb2cd12_15 e :=
  conflict_iff _ _
example : tests check_c33ddbb2cd12_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
