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

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第三十三条（节选）　危险性较大的分部分项工程施工结束后，建设单位应当组织勘察、设计、施工、工程监理和工程监测等单位进行施工安全验收，并将验收结果报告建设工程安全监督管理机构。
条件下的两项义务
-/
def check_a0e88c5e36be_33 : Branch := ⟨.dd, "危险性较大的分部分项工程施工结束后", "建设单位", "组织勘察、设计、施工、工程监理和工程监测等单位进行施工安全验收", "将验收结果报告建设工程安全监督管理机构"⟩
theorem rule_a0e88c5e36be_33 (e) :
    evaluate check_a0e88c5e36be_33 e = .opposed ↔ Violated check_a0e88c5e36be_33 e :=
  conflict_iff _ _
example : tests check_a0e88c5e36be_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第十四条（节选）　在建设工程的地基、基础、主体结构和建筑节能工程等不同阶段完工后，施工单位应当通知建设单位进行阶段验收；
分句条件义务
-/
def check_300eb0c46c61_14 : Branch := ⟨.d, "在建设工程的地基、基础、主体结构和建筑节能工程等不同阶段完工后", "施工单位", "通知建设单位进行阶段验收", ""⟩
theorem rule_300eb0c46c61_14 (e) :
    evaluate check_300eb0c46c61_14 e = .opposed ↔ Violated check_300eb0c46c61_14 e :=
  conflict_iff _ _
example : tests check_300eb0c46c61_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c94cee0a2b
原文节选
第十五条（节选）　不一致的，应当修改和补充勘察文件，并及时通报建设单位和设计单位。
条件下的两项义务
-/
def check_300eb0c46c61_15 : Branch := ⟨.dd, "不一致的", "", "修改和补充勘察文件", "及时通报建设单位和设计单位"⟩
theorem rule_300eb0c46c61_15 (e) :
    evaluate check_300eb0c46c61_15 e = .opposed ↔ Violated check_300eb0c46c61_15 e :=
  conflict_iff _ _
example : tests check_300eb0c46c61_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第十八条（节选）　抽查发现不合格人数比例较高的，应当全部进行复查。
分句条件义务
-/
def check_944667664713_18 : Branch := ⟨.d, "抽查发现不合格人数比例较高的", "", "全部进行复查", ""⟩
theorem rule_944667664713_18 (e) :
    evaluate check_944667664713_18 e = .opposed ↔ Violated check_944667664713_18 e :=
  conflict_iff _ _
example : tests check_944667664713_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第二十七条（节选）　退回人员原是机关、团体、企业事业组织工作人员的，原单位应当按照有关规定准予复工、复职；
分句条件义务
-/
def check_944667664713_27 : Branch := ⟨.d, "退回人员原是机关、团体、企业事业组织工作人员的", "原单位", "按照有关规定准予复工、复职", ""⟩
theorem rule_944667664713_27 (e) :
    evaluate check_944667664713_27 e = .opposed ↔ Violated check_944667664713_27 e :=
  conflict_iff _ _
example : tests check_944667664713_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第二十七条（节选）　志愿服务组织因故不能完成志愿服务时，应当及时告知志愿服务对象。
分句条件义务
-/
def check_b53dc4842997_27 : Branch := ⟨.d, "志愿服务组织因故不能完成志愿服务时", "", "及时告知志愿服务对象", ""⟩
theorem rule_b53dc4842997_27 (e) :
    evaluate check_b53dc4842997_27 e = .opposed ↔ Violated check_b53dc4842997_27 e :=
  conflict_iff _ _
example : tests check_b53dc4842997_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f333372a4
原文节选
第三十条（节选）　志愿服务信息平台运营者和管理者应当按照规定管理志愿者、志愿服务组织和志愿服务对象的信息，不得泄露个人隐私和秘密。
义务与禁止
-/
def check_b53dc4842997_30 : Branch := ⟨.db, "", "志愿服务信息平台运营者和管理者", "按照规定管理志愿者、志愿服务组织和志愿服务对象的信息", "泄露个人隐私和秘密"⟩
theorem rule_b53dc4842997_30 (e) :
    evaluate check_b53dc4842997_30 e = .opposed ↔ Violated check_b53dc4842997_30 e :=
  conflict_iff _ _
example : tests check_b53dc4842997_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第二十二条（节选）　从事房地产价格评估、房地产咨询、房地产经纪等中介服务业务的，应当依法设立房地产中介服务机构，取得营业执照。
分句条件义务
-/
def check_fd2c5a07b0f7_22 : Branch := ⟨.d, "从事房地产价格评估、房地产咨询、房地产经纪等中介服务业务的", "", "依法设立房地产中介服务机构，取得营业执照", ""⟩
theorem rule_fd2c5a07b0f7_22 (e) :
    evaluate check_fd2c5a07b0f7_22 e = .opposed ↔ Violated check_fd2c5a07b0f7_22 e :=
  conflict_iff _ _
example : tests check_fd2c5a07b0f7_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第十三条（节选）　因供水、供电、供气、供热、排水、通讯、绿化等需要直接在房屋上施工的，应当向相关房屋所有人、使用人书面告知施工方案；
分句条件义务
-/
def check_e762b438bbcc_13 : Branch := ⟨.d, "因供水、供电、供气、供热、排水、通讯、绿化等需要直接在房屋上施工的", "", "向相关房屋所有人、使用人书面告知施工方案", ""⟩
theorem rule_e762b438bbcc_13 (e) :
    evaluate check_e762b438bbcc_13 e = .opposed ↔ Violated check_e762b438bbcc_13 e :=
  conflict_iff _ _
example : tests check_e762b438bbcc_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第二十二条（节选）　房屋安全鉴定机构在接受房屋所有人、使用人和其他利害关系人对房屋使用安全鉴定的委托后，应当按照国家和本市有关规定、规范和标准对房屋进行查勘、检测、鉴定，出具鉴定报告并加盖房屋安全鉴定专用章。
分句条件义务
-/
def check_e762b438bbcc_22 : Branch := ⟨.d, "房屋安全鉴定机构在接受房屋所有人、使用人和其他利害关系人对房屋使用安全鉴定的委托后", "", "按照国家和本市有关规定、规范和标准对房屋进行查勘、检测、鉴定，出具鉴定报告并加盖房屋安全鉴定专用章", ""⟩
theorem rule_e762b438bbcc_22 (e) :
    evaluate check_e762b438bbcc_22 e = .opposed ↔ Violated check_e762b438bbcc_22 e :=
  conflict_iff _ _
example : tests check_e762b438bbcc_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第二十五条（节选）　经鉴定确认为危险房屋的，房屋安全鉴定机构应当及时通知鉴定委托人，并向房屋安全使用行政主管部门报告。
条件下的两项义务
-/
def check_e762b438bbcc_25 : Branch := ⟨.dd, "经鉴定确认为危险房屋的", "房屋安全鉴定机构", "及时通知鉴定委托人", "向房屋安全使用行政主管部门报告"⟩
theorem rule_e762b438bbcc_25 (e) :
    evaluate check_e762b438bbcc_25 e = .opposed ↔ Violated check_e762b438bbcc_25 e :=
  conflict_iff _ _
example : tests check_e762b438bbcc_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第二十八条（节选）　经鉴定确认为危险房屋需要使用人临时迁出的，房屋所有人应当告知使用人及时迁出，并妥善安排临时避险场所。
条件下的两项义务
-/
def check_e762b438bbcc_28 : Branch := ⟨.dd, "经鉴定确认为危险房屋需要使用人临时迁出的", "房屋所有人", "告知使用人及时迁出", "妥善安排临时避险场所"⟩
theorem rule_e762b438bbcc_28 (e) :
    evaluate check_e762b438bbcc_28 e = .opposed ↔ Violated check_e762b438bbcc_28 e :=
  conflict_iff _ _
example : tests check_e762b438bbcc_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第二十九条（节选）　房屋发生倒塌的，房屋所有人、使用人和房屋管理服务单位应当立即抢险，并及时向房屋所在地的区、县房屋安全使用行政主管部门报告。
条件下的两项义务
-/
def check_e762b438bbcc_29 : Branch := ⟨.dd, "房屋发生倒塌的", "房屋所有人、使用人和房屋管理服务单位", "立即抢险", "及时向房屋所在地的区、县房屋安全使用行政主管部门报告"⟩
theorem rule_e762b438bbcc_29 (e) :
    evaluate check_e762b438bbcc_29 e = .opposed ↔ Violated check_e762b438bbcc_29 e :=
  conflict_iff _ _
example : tests check_e762b438bbcc_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第十一条（节选）　属于国家重点项目的，应当经国家发展和改革部门批准；
分句条件义务
-/
def check_ace1addfd1ec_11 : Branch := ⟨.d, "属于国家重点项目的", "", "经国家发展和改革部门批准", ""⟩
theorem rule_ace1addfd1ec_11 (e) :
    evaluate check_ace1addfd1ec_11 e = .opposed ↔ Violated check_ace1addfd1ec_11 e :=
  conflict_iff _ _
example : tests check_ace1addfd1ec_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第十四条（节选）　招标人不得对招标代理机构提出不符合招标投标法律、法规规定的要求，不得与招标代理机构相互串通损害国家利益、社会公共利益和他人合法权益。
两项禁止
-/
def check_ace1addfd1ec_14 : Branch := ⟨.bb, "", "招标人", "对招标代理机构提出不符合招标投标法律、法规规定的要求", "与招标代理机构相互串通损害国家利益、社会公共利益和他人合法权益"⟩
theorem rule_ace1addfd1ec_14 (e) :
    evaluate check_ace1addfd1ec_14 e = .opposed ↔ Violated check_ace1addfd1ec_14 e :=
  conflict_iff _ _
example : tests check_ace1addfd1ec_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文节选
第二十七条（节选）　国有企业在新招录职工时，应当按照用工需求的适当比例聘用随军家属；
分句条件义务
-/
def check_aa359b6e4a3e_27 : Branch := ⟨.d, "国有企业在新招录职工时", "", "按照用工需求的适当比例聘用随军家属", ""⟩
theorem rule_aa359b6e4a3e_27 (e) :
    evaluate check_aa359b6e4a3e_27 e = .opposed ↔ Violated check_aa359b6e4a3e_27 e :=
  conflict_iff _ _
example : tests check_aa359b6e4a3e_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae853e9a53a03
原文节选
第三十三条（节选）　军人配偶前往部队探亲的，其所在单位应当按照规定安排假期并保障相应的薪酬待遇，不得因其享受探亲假期而辞退、解聘或者解除劳动关系。
条件下的义务与禁止
-/
def check_aa359b6e4a3e_33 : Branch := ⟨.db, "军人配偶前往部队探亲的", "其所在单位", "按照规定安排假期并保障相应的薪酬待遇", "因其享受探亲假期而辞退、解聘或者解除劳动关系"⟩
theorem rule_aa359b6e4a3e_33 (e) :
    evaluate check_aa359b6e4a3e_33 e = .opposed ↔ Violated check_aa359b6e4a3e_33 e :=
  conflict_iff _ _
example : tests check_aa359b6e4a3e_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第三十二条（节选）　拟变更建设地点或者拟对建设规模、建设内容等作较大变更的，应当按照规定的程序报市发展改革部门和有关行业主管部门审批。
分句条件义务
-/
def check_b1a2fea0e82d_32 : Branch := ⟨.d, "拟变更建设地点或者拟对建设规模、建设内容等作较大变更的", "", "按照规定的程序报市发展改革部门和有关行业主管部门审批", ""⟩
theorem rule_b1a2fea0e82d_32 (e) :
    evaluate check_b1a2fea0e82d_32 e = .opposed ↔ Violated check_b1a2fea0e82d_32 e :=
  conflict_iff _ _
example : tests check_b1a2fea0e82d_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文节选
第八条（节选）　存在需要回避情形的，应当回避。
分句条件义务
-/
def check_3335d2aa1361_8 : Branch := ⟨.d, "存在需要回避情形的", "", "回避", ""⟩
theorem rule_3335d2aa1361_8 (e) :
    evaluate check_3335d2aa1361_8 e = .opposed ↔ Violated check_3335d2aa1361_8 e :=
  conflict_iff _ _
example : tests check_3335d2aa1361_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da83d71969
原文节选
第三十条（节选）　外省市文物商店或者文物拍卖企业到本市行政区域内销售、拍卖文物的，应当在销售、拍卖前持所在地文物行政管理部门批准其经营、拍卖文物的许可文件，到市文物行政管理部门备案。
分句条件义务
-/
def check_1168d93fa383_30 : Branch := ⟨.d, "外省市文物商店或者文物拍卖企业到本市行政区域内销售、拍卖文物的", "", "在销售、拍卖前持所在地文物行政管理部门批准其经营、拍卖文物的许可文件，到市文物行政管理部门备案", ""⟩
theorem rule_1168d93fa383_30 (e) :
    evaluate check_1168d93fa383_30 e = .opposed ↔ Violated check_1168d93fa383_30 e :=
  conflict_iff _ _
example : tests check_1168d93fa383_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8b729cb56c0
原文节选
第三十一条（节选）　市无线电管理部门在无线电监督检查中发现涉嫌犯罪行为的，应当将案件线索及时移送公安机关，并配合调查处理。
条件下的两项义务
-/
def check_a9f4e770646b_31 : Branch := ⟨.dd, "市无线电管理部门在无线电监督检查中发现涉嫌犯罪行为的", "", "将案件线索及时移送公安机关", "配合调查处理"⟩
theorem rule_a9f4e770646b_31 (e) :
    evaluate check_a9f4e770646b_31 e = .opposed ↔ Violated check_a9f4e770646b_31 e :=
  conflict_iff _ _
example : tests check_a9f4e770646b_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第二十一条（节选）　劝返无效的，应当及时向教育行政部门书面报告。
分句条件义务
-/
def check_e3984df81cb9_21 : Branch := ⟨.d, "劝返无效的", "", "及时向教育行政部门书面报告", ""⟩
theorem rule_e3984df81cb9_21 (e) :
    evaluate check_e3984df81cb9_21 e = .opposed ↔ Violated check_e3984df81cb9_21 e :=
  conflict_iff _ _
example : tests check_e3984df81cb9_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第四十六条（节选）　任何组织或者个人不得组织、胁迫或者诱骗未成年人表演有害其身心健康的恐怖暴力、淫秽色情、迷信邪教、奢靡浪费、低俗恶搞等节目，不得利用未成年人非法从事营利活动。
两项禁止
-/
def check_e3984df81cb9_46 : Branch := ⟨.bb, "", "任何组织或者个人", "组织、胁迫或者诱骗未成年人表演有害其身心健康的恐怖暴力、淫秽色情、迷信邪教、奢靡浪费、低俗恶搞等节目", "利用未成年人非法从事营利活动"⟩
theorem rule_e3984df81cb9_46 (e) :
    evaluate check_e3984df81cb9_46 e = .opposed ↔ Violated check_e3984df81cb9_46 e :=
  conflict_iff _ _
example : tests check_e3984df81cb9_46 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183cb2c50a8441c
原文节选
第七十七条（节选）　情节严重的，居民委员会、村民委员会应当及时向公安机关报告。
分句条件义务
-/
def check_e3984df81cb9_77 : Branch := ⟨.d, "情节严重的", "居民委员会、村民委员会", "及时向公安机关报告", ""⟩
theorem rule_e3984df81cb9_77 (e) :
    evaluate check_e3984df81cb9_77 e = .opposed ↔ Violated check_e3984df81cb9_77 e :=
  conflict_iff _ _
example : tests check_e3984df81cb9_77 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第十三条（节选）　地方标准制定过程中，应当按照便捷有效的原则，采取多种方式广泛征求利益相关方和社会公众意见。
分句条件义务
-/
def check_59b6e4cc1dc8_13 : Branch := ⟨.d, "地方标准制定过程中", "", "按照便捷有效的原则，采取多种方式广泛征求利益相关方和社会公众意见", ""⟩
theorem rule_59b6e4cc1dc8_13 (e) :
    evaluate check_59b6e4cc1dc8_13 e = .opposed ↔ Violated check_59b6e4cc1dc8_13 e :=
  conflict_iff _ _
example : tests check_59b6e4cc1dc8_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第二十五条（节选）　发现红色档案可能严重损毁的，应当立即采取保护措施，并及时向档案主管部门和有关主管部门报告。
条件下的两项义务
-/
def check_a01d2347a516_25 : Branch := ⟨.dd, "发现红色档案可能严重损毁的", "", "立即采取保护措施", "及时向档案主管部门和有关主管部门报告"⟩
theorem rule_a01d2347a516_25 (e) :
    evaluate check_a01d2347a516_25 e = .opposed ↔ Violated check_a01d2347a516_25 e :=
  conflict_iff _ _
example : tests check_a01d2347a516_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第二十六条（节选）　任何单位和个人不得侵占、挪用国家档案馆的馆舍，不得擅自改变国家档案馆馆舍的功能和用途。
两项禁止
-/
def check_a01d2347a516_26 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、挪用国家档案馆的馆舍", "擅自改变国家档案馆馆舍的功能和用途"⟩
theorem rule_a01d2347a516_26 (e) :
    evaluate check_a01d2347a516_26 e = .opposed ↔ Violated check_a01d2347a516_26 e :=
  conflict_iff _ _
example : tests check_a01d2347a516_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市档案条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d4a1820628
原文节选
第二十八条（节选）　机关、团体、企业事业单位和其他组织向档案馆移交档案时，应当对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作。
分句条件义务
-/
def check_a01d2347a516_28 : Branch := ⟨.d, "机关、团体、企业事业单位和其他组织向档案馆移交档案时", "", "对涉及国家秘密的档案进行审核，依法做好密级变更和解密工作", ""⟩
theorem rule_a01d2347a516_28 (e) :
    evaluate check_a01d2347a516_28 e = .opposed ↔ Violated check_a01d2347a516_28 e :=
  conflict_iff _ _
example : tests check_a01d2347a516_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第十一条（节选）　以货币作为办学出资的，应当有具备相应资格的验资机构出具的验资报告；
分句条件义务
-/
def check_34d0618c519f_11 : Branch := ⟨.d, "以货币作为办学出资的", "", "有具备相应资格的验资机构出具的验资报告", ""⟩
theorem rule_34d0618c519f_11 (e) :
    evaluate check_34d0618c519f_11 e = .opposed ↔ Violated check_34d0618c519f_11 e :=
  conflict_iff _ _
example : tests check_34d0618c519f_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第十四条（节选）　在审批机关管辖区域内变更或者增设办学场所的，应当向审批机关备案。
分句条件义务
-/
def check_34d0618c519f_14 : Branch := ⟨.d, "在审批机关管辖区域内变更或者增设办学场所的", "", "向审批机关备案", ""⟩
theorem rule_34d0618c519f_14 (e) :
    evaluate check_34d0618c519f_14 e = .opposed ↔ Violated check_34d0618c519f_14 e :=
  conflict_iff _ _
example : tests check_34d0618c519f_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第六十一条（节选）　国家机关为履行法定职责需要收集、使用民营经济组织数据的，应当在其履行法定职责的范围内依照法律、行政法规规定的条件和程序进行；
分句条件义务
-/
def check_faf73ea8e947_61 : Branch := ⟨.d, "国家机关为履行法定职责需要收集、使用民营经济组织数据的", "", "在其履行法定职责的范围内依照法律、行政法规规定的条件和程序进行", ""⟩
theorem rule_faf73ea8e947_61 (e) :
    evaluate check_faf73ea8e947_61 e = .opposed ↔ Violated check_faf73ea8e947_61 e :=
  conflict_iff _ _
example : tests check_faf73ea8e947_61 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae83b31f03814
原文节选
第七十条（节选）　民营经济组织诉求事项有明确主管部门的，相应的主管部门应当按照规定时限办理；
分句条件义务
-/
def check_faf73ea8e947_70 : Branch := ⟨.d, "民营经济组织诉求事项有明确主管部门的", "相应的主管部门", "按照规定时限办理", ""⟩
theorem rule_faf73ea8e947_70 (e) :
    evaluate check_faf73ea8e947_70 e = .opposed ↔ Violated check_faf73ea8e947_70 e :=
  conflict_iff _ _
example : tests check_faf73ea8e947_70 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市气象条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4cd7305a3
原文节选
第十一条（节选）　未经该气象台站同意，不得删改；
分句条件禁止
-/
def check_791c271d9640_11 : Branch := ⟨.b, "未经该气象台站同意", "", "删改", ""⟩
theorem rule_791c271d9640_11 (e) :
    evaluate check_791c271d9640_11 e = .opposed ↔ Violated check_791c271d9640_11 e :=
  conflict_iff _ _
example : tests check_791c271d9640_11 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第二十二条（节选）　水污染防治设施因异常情况影响处理效果或者停止运行的，应当立即采取应急措施，并在十二小时内向区生态环境主管部门报告。
条件下的两项义务
-/
def check_6796228f520e_22 : Branch := ⟨.dd, "水污染防治设施因异常情况影响处理效果或者停止运行的", "", "立即采取应急措施", "在十二小时内向区生态环境主管部门报告"⟩
theorem rule_6796228f520e_22 (e) :
    evaluate check_6796228f520e_22 e = .opposed ↔ Violated check_6796228f520e_22 e :=
  conflict_iff _ _
example : tests check_6796228f520e_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第四十九条（节选）　不能接入的，应当自建污水集中处理设施。
分句条件义务
-/
def check_6796228f520e_49 : Branch := ⟨.d, "不能接入的", "", "自建污水集中处理设施", ""⟩
theorem rule_6796228f520e_49 (e) :
    evaluate check_6796228f520e_49 e = .opposed ↔ Violated check_6796228f520e_49 e :=
  conflict_iff _ _
example : tests check_6796228f520e_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第二十四条（节选）　取土占地、砍伐林木的，应当依法向有关部门补办手续。
分句条件义务
-/
def check_1565e1b7abde_24 : Branch := ⟨.d, "取土占地、砍伐林木的", "", "依法向有关部门补办手续", ""⟩
theorem rule_1565e1b7abde_24 (e) :
    evaluate check_1565e1b7abde_24 e = .opposed ↔ Violated check_1565e1b7abde_24 e :=
  conflict_iff _ _
example : tests check_1565e1b7abde_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第十一条（节选）　水行政主管部门进行河道整治涉及航道的，应当兼顾航运需要，并事先征求航道行政管理部门的意见。
条件下的两项义务
-/
def check_f3f9cd133403_11 : Branch := ⟨.dd, "水行政主管部门进行河道整治涉及航道的", "", "兼顾航运需要", "事先征求航道行政管理部门的意见"⟩
theorem rule_f3f9cd133403_11 (e) :
    evaluate check_f3f9cd133403_11 e = .opposed ↔ Violated check_f3f9cd133403_11 e :=
  conflict_iff _ _
example : tests check_f3f9cd133403_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第二十四条（节选）　不符合堤防安全要求的，设施管理单位应当改建或者采取补救措施。
分句条件义务
-/
def check_f3f9cd133403_24 : Branch := ⟨.d, "不符合堤防安全要求的", "设施管理单位", "改建或者采取补救措施", ""⟩
theorem rule_f3f9cd133403_24 (e) :
    evaluate check_f3f9cd133403_24 e = .opposed ↔ Violated check_f3f9cd133403_24 e :=
  conflict_iff _ _
example : tests check_f3f9cd133403_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf27ba30401e
原文节选
第三十六条（节选）　在河道管理范围内兴建建设项目临时占用或者利用河道、堤防、滩地、闸桥的，应当与水行政主管部门协商一致，并给予适当补偿。
条件下的两项义务
-/
def check_f3f9cd133403_36 : Branch := ⟨.dd, "在河道管理范围内兴建建设项目临时占用或者利用河道、堤防、滩地、闸桥的", "", "与水行政主管部门协商一致", "给予适当补偿"⟩
theorem rule_f3f9cd133403_36 (e) :
    evaluate check_f3f9cd133403_36 e = .opposed ↔ Violated check_f3f9cd133403_36 e :=
  conflict_iff _ _
example : tests check_f3f9cd133403_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市测绘条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7ceda650e27
原文节选
第二十三条（节选）　属于基础测绘项目的，应当汇交测绘成果副本；
分句条件义务
-/
def check_fdd73ddfb5d6_23 : Branch := ⟨.d, "属于基础测绘项目的", "", "汇交测绘成果副本", ""⟩
theorem rule_fdd73ddfb5d6_23 (e) :
    evaluate check_fdd73ddfb5d6_23 e = .opposed ↔ Violated check_fdd73ddfb5d6_23 e :=
  conflict_iff _ _
example : tests check_fdd73ddfb5d6_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第二十六条（节选）　擅自减少合同约定项目或者降低服务标准的，应当退还相应费用。
分句条件义务
-/
def check_25aa9dd86caf_26 : Branch := ⟨.d, "擅自减少合同约定项目或者降低服务标准的", "", "退还相应费用", ""⟩
theorem rule_25aa9dd86caf_26 (e) :
    evaluate check_25aa9dd86caf_26 e = .opposed ↔ Violated check_25aa9dd86caf_26 e :=
  conflict_iff _ _
example : tests check_25aa9dd86caf_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第四十三条（节选）　消费者协会及其工作人员不得从事与消费者协会公益性职责相违背的活动，不得向消费者和经营者摊派任何费用。
两项禁止
-/
def check_25aa9dd86caf_43 : Branch := ⟨.bb, "", "消费者协会及其工作人员", "从事与消费者协会公益性职责相违背的活动", "向消费者和经营者摊派任何费用"⟩
theorem rule_25aa9dd86caf_43 (e) :
    evaluate check_25aa9dd86caf_43 e = .opposed ↔ Violated check_25aa9dd86caf_43 e :=
  conflict_iff _ _
example : tests check_25aa9dd86caf_43 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第十六条（节选）　对不听劝阻、制止的，应当立即向乡镇人民政府、街道办事处或者消防救援机构报告。
分句条件义务
-/
def check_cc42897975d9_16 : Branch := ⟨.d, "对不听劝阻、制止的", "", "立即向乡镇人民政府、街道办事处或者消防救援机构报告", ""⟩
theorem rule_cc42897975d9_16 (e) :
    evaluate check_cc42897975d9_16 e = .opposed ↔ Violated check_cc42897975d9_16 e :=
  conflict_iff _ _
example : tests check_cc42897975d9_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c7c7d9e8f0369
原文节选
第十九条（节选）　农村设有生产生活供水管网的，应当设置室外消火栓；
分句条件义务
-/
def check_cc42897975d9_19 : Branch := ⟨.d, "农村设有生产生活供水管网的", "", "设置室外消火栓", ""⟩
theorem rule_cc42897975d9_19 (e) :
    evaluate check_cc42897975d9_19 e = .opposed ↔ Violated check_cc42897975d9_19 e :=
  conflict_iff _ _
example : tests check_cc42897975d9_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c661ed1ae3880
原文节选
第十八条（节选）　涉及一般湿地的，应当征求区湿地保护管理部门的意见；
分句条件义务
-/
def check_39ebd596ca3b_18 : Branch := ⟨.d, "涉及一般湿地的", "", "征求区湿地保护管理部门的意见", ""⟩
theorem rule_39ebd596ca3b_18 (e) :
    evaluate check_39ebd596ca3b_18 e = .opposed ↔ Violated check_39ebd596ca3b_18 e :=
  conflict_iff _ _
example : tests check_39ebd596ca3b_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第三十六条（节选）　燃气居民用户需要改装、迁移或者拆除燃气管道、阀门等户内燃气设施的，应当向燃气经营企业办理相应手续，并委托燃气经营企业进行。
条件下的两项义务
-/
def check_df29656f29ec_36 : Branch := ⟨.dd, "燃气居民用户需要改装、迁移或者拆除燃气管道、阀门等户内燃气设施的", "", "向燃气经营企业办理相应手续", "委托燃气经营企业进行"⟩
theorem rule_df29656f29ec_36 (e) :
    evaluate check_df29656f29ec_36 e = .opposed ↔ Violated check_df29656f29ec_36 e :=
  conflict_iff _ _
example : tests check_df29656f29ec_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第四十一条（节选）　任何单位和个人不得侵占、毁损、擅自拆除或者移动燃气设施，不得毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志。
两项禁止
-/
def check_df29656f29ec_41 : Branch := ⟨.bb, "", "任何单位和个人", "侵占、毁损、擅自拆除或者移动燃气设施", "毁损、覆盖、涂改、擅自拆除或者移动燃气设施安全警示标志"⟩
theorem rule_df29656f29ec_41 (e) :
    evaluate check_df29656f29ec_41 e = .opposed ↔ Violated check_df29656f29ec_41 e :=
  conflict_iff _ _
example : tests check_df29656f29ec_41 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第四十三条（节选）　规划资源部门在核发建设工程规划许可证时，应当按照国家和本市有关规范要求，保障施工范围内原有燃气设施的安全。
分句条件义务
-/
def check_df29656f29ec_43 : Branch := ⟨.d, "规划资源部门在核发建设工程规划许可证时", "", "按照国家和本市有关规范要求，保障施工范围内原有燃气设施的安全", ""⟩
theorem rule_df29656f29ec_43 (e) :
    evaluate check_df29656f29ec_43 e = .opposed ↔ Violated check_df29656f29ec_43 e :=
  conflict_iff _ _
example : tests check_df29656f29ec_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第四十六条（节选）　施工单位拒不停工的，管道燃气经营企业应当向城市管理部门、住房城乡建设部门报告。
分句条件义务
-/
def check_df29656f29ec_46 : Branch := ⟨.d, "施工单位拒不停工的", "管道燃气经营企业", "向城市管理部门、住房城乡建设部门报告", ""⟩
theorem rule_df29656f29ec_46 (e) :
    evaluate check_df29656f29ec_46 e = .opposed ↔ Violated check_df29656f29ec_46 e :=
  conflict_iff _ _
example : tests check_df29656f29ec_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8e7d2a181ceb
原文节选
第四十七条（节选）　建设工程施工损坏地下燃气管线等燃气设施的，施工单位应当立即通知管道燃气经营企业，并协助管道燃气经营企业进行抢修；
条件下的两项义务
-/
def check_df29656f29ec_47 : Branch := ⟨.dd, "建设工程施工损坏地下燃气管线等燃气设施的", "施工单位", "立即通知管道燃气经营企业", "协助管道燃气经营企业进行抢修"⟩
theorem rule_df29656f29ec_47 (e) :
    evaluate check_df29656f29ec_47 e = .opposed ↔ Violated check_df29656f29ec_47 e :=
  conflict_iff _ _
example : tests check_df29656f29ec_47 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf7c76925275
原文节选
第三十三条（节选）　村民在新建住宅时，应当同时建设卫生户厕。
分句条件义务
-/
def check_cdf1fbc5e57d_33 : Branch := ⟨.d, "村民在新建住宅时", "", "同时建设卫生户厕", ""⟩
theorem rule_cdf1fbc5e57d_33 (e) :
    evaluate check_cdf1fbc5e57d_33 e = .opposed ↔ Violated check_cdf1fbc5e57d_33 e :=
  conflict_iff _ _
example : tests check_cdf1fbc5e57d_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第三十九条（节选）　新建物业出售前，开发建设单位应当委托物业服务企业进行前期物业管理，并签订前期物业服务合同。
条件下的两项义务
-/
def check_d020bc3e5b24_39 : Branch := ⟨.dd, "新建物业出售前", "开发建设单位", "委托物业服务企业进行前期物业管理", "签订前期物业服务合同"⟩
theorem rule_d020bc3e5b24_39 (e) :
    evaluate check_d020bc3e5b24_39 e = .opposed ↔ Violated check_d020bc3e5b24_39 e :=
  conflict_iff _ _
example : tests check_d020bc3e5b24_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第四十一条（节选）　开发建设单位出售新建房屋之前，应当制定临时管理规约，并在售房时向购房人明示前期物业服务合同和临时管理规约。
条件下的两项义务
-/
def check_d020bc3e5b24_41 : Branch := ⟨.dd, "开发建设单位出售新建房屋之前", "", "制定临时管理规约", "在售房时向购房人明示前期物业服务合同和临时管理规约"⟩
theorem rule_d020bc3e5b24_41 (e) :
    evaluate check_d020bc3e5b24_41 e = .opposed ↔ Violated check_d020bc3e5b24_41 e :=
  conflict_iff _ _
example : tests check_d020bc3e5b24_41 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8eb6da6420dc
原文节选
第五十二条（节选）　占用物业管理区域内业主共有的道路或者其他场地停放机动车辆的，应当确保消防通道和道路畅通，并征得业主大会同意。
条件下的两项义务
-/
def check_d020bc3e5b24_52 : Branch := ⟨.dd, "占用物业管理区域内业主共有的道路或者其他场地停放机动车辆的", "", "确保消防通道和道路畅通", "征得业主大会同意"⟩
theorem rule_d020bc3e5b24_52 (e) :
    evaluate check_d020bc3e5b24_52 e = .opposed ↔ Violated check_d020bc3e5b24_52 e :=
  conflict_iff _ _
example : tests check_d020bc3e5b24_52 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第二十六条（节选）　按照安全技术规范规定需要办理停用手续的，使用单位应当到原登记部门办理停用手续；
分句条件义务
-/
def check_d171608ee244_26 : Branch := ⟨.d, "按照安全技术规范规定需要办理停用手续的", "使用单位", "到原登记部门办理停用手续", ""⟩
theorem rule_d171608ee244_26 (e) :
    evaluate check_d171608ee244_26 e = .opposed ↔ Violated check_d171608ee244_26 e :=
  conflict_iff _ _
example : tests check_d171608ee244_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第二十八条（节选）　特种设备使用单位变更的，原使用单位应当将安全技术档案完整移交给新的使用单位或者其他合法接收单位；
分句条件义务
-/
def check_d171608ee244_28 : Branch := ⟨.d, "特种设备使用单位变更的", "原使用单位", "将安全技术档案完整移交给新的使用单位或者其他合法接收单位", ""⟩
theorem rule_d171608ee244_28 (e) :
    evaluate check_d171608ee244_28 e = .opposed ↔ Violated check_d171608ee244_28 e :=
  conflict_iff _ _
example : tests check_d171608ee244_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第三十四条（节选）　特种设备在使用过程中发生事故造成人身伤害的，使用单位应当及时救治，并垫付相关费用。
条件下的两项义务
-/
def check_d171608ee244_34 : Branch := ⟨.dd, "特种设备在使用过程中发生事故造成人身伤害的", "使用单位", "及时救治", "垫付相关费用"⟩
theorem rule_d171608ee244_34 (e) :
    evaluate check_d171608ee244_34 e = .opposed ↔ Violated check_d171608ee244_34 e :=
  conflict_iff _ _
example : tests check_d171608ee244_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第四十条（节选）　遇有运行不正常时，应当按照安全指引，有序撤离。
分句条件义务
-/
def check_d171608ee244_40 : Branch := ⟨.d, "遇有运行不正常时", "", "按照安全指引，有序撤离", ""⟩
theorem rule_d171608ee244_40 (e) :
    evaluate check_d171608ee244_40 e = .opposed ↔ Violated check_d171608ee244_40 e :=
  conflict_iff _ _
example : tests check_d171608ee244_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第四十七条（节选）　特种设备安全监督管理部门发现违反特种设备有关法律、法规、规章、安全技术规范的行为或者特种设备存在事故隐患时，应当以书面形式发出特种设备安全监察指令，责令有关单位及时采取措施予以改正或者消除事故隐患。
分句条件义务
-/
def check_d171608ee244_47 : Branch := ⟨.d, "特种设备安全监督管理部门发现违反特种设备有关法律、法规、规章、安全技术规范的行为或者特种设备存在事故隐患时", "", "以书面形式发出特种设备安全监察指令，责令有关单位及时采取措施予以改正或者消除事故隐患", ""⟩
theorem rule_d171608ee244_47 (e) :
    evaluate check_d171608ee244_47 e = .opposed ↔ Violated check_d171608ee244_47 e :=
  conflict_iff _ _
example : tests check_d171608ee244_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166a9ef35ed07c9
原文节选
第五十三条（节选）　特种设备事故发生后，事故发生单位应当及时处置，并同时向事故发生地的区特种设备安全监督管理部门和有关部门报告。
条件下的两项义务
-/
def check_d171608ee244_53 : Branch := ⟨.dd, "特种设备事故发生后", "事故发生单位", "及时处置", "同时向事故发生地的区特种设备安全监督管理部门和有关部门报告"⟩
theorem rule_d171608ee244_53 (e) :
    evaluate check_d171608ee244_53 e = .opposed ↔ Violated check_d171608ee244_53 e :=
  conflict_iff _ _
example : tests check_d171608ee244_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda22702c5cee
原文节选
第二十六条（节选）　对仍不按照规定分类投放的，应当向区城市管理部门报告；
分句条件义务
-/
def check_97e8557f0368_26 : Branch := ⟨.d, "对仍不按照规定分类投放的", "", "向区城市管理部门报告", ""⟩
theorem rule_97e8557f0368_26 (e) :
    evaluate check_97e8557f0368_26 e = .opposed ↔ Violated check_97e8557f0368_26 e :=
  conflict_iff _ _
example : tests check_97e8557f0368_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市电力设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c98bdc0a6a
原文节选
第三十一条（节选）　造成其他单位或者个人人身财产损失的，应当赔偿损失。
分句条件义务
-/
def check_42d4e63e4bc2_31 : Branch := ⟨.d, "造成其他单位或者个人人身财产损失的", "", "赔偿损失", ""⟩
theorem rule_42d4e63e4bc2_31 (e) :
    evaluate check_42d4e63e4bc2_31 e = .opposed ↔ Violated check_42d4e63e4bc2_31 e :=
  conflict_iff _ _
example : tests check_42d4e63e4bc2_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市畜牧条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebad6673e6cce
原文节选
第十一条（节选）　种畜调运时，应当附带个体养殖档案，并在个体养殖档案上注明调出地和调入地。
条件下的两项义务
-/
def check_51f6bbf57ecc_11 : Branch := ⟨.dd, "种畜调运时", "", "附带个体养殖档案", "在个体养殖档案上注明调出地和调入地"⟩
theorem rule_51f6bbf57ecc_11 (e) :
    evaluate check_51f6bbf57ecc_11 e = .opposed ↔ Violated check_51f6bbf57ecc_11 e :=
  conflict_iff _ _
example : tests check_51f6bbf57ecc_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第四十三条（节选）　涉嫌犯罪的，应当依法移送公安机关，同时抄送同级检察机关。
分句条件义务
-/
def check_9845eba9a994_43 : Branch := ⟨.d, "涉嫌犯罪的", "", "依法移送公安机关，同时抄送同级检察机关", ""⟩
theorem rule_9845eba9a994_43 (e) :
    evaluate check_9845eba9a994_43 e = .opposed ↔ Violated check_9845eba9a994_43 e :=
  conflict_iff _ _
example : tests check_9845eba9a994_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第二十九条（节选）　有关单位和个人应当为应急处置、救援提供便利，不得阻挠。
义务与禁止
-/
def check_90dd59f693af_29 : Branch := ⟨.db, "", "有关单位和个人", "为应急处置、救援提供便利", "阻挠"⟩
theorem rule_90dd59f693af_29 (e) :
    evaluate check_90dd59f693af_29 e = .opposed ↔ Violated check_90dd59f693af_29 e :=
  conflict_iff _ _
example : tests check_90dd59f693af_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第三十条（节选）　未经事故调查部门的同意，不得擅自清理、移动事故现场物品。
分句条件禁止
-/
def check_90dd59f693af_30 : Branch := ⟨.b, "未经事故调查部门的同意", "", "擅自清理、移动事故现场物品", ""⟩
theorem rule_90dd59f693af_30 (e) :
    evaluate check_90dd59f693af_30 e = .opposed ↔ Violated check_90dd59f693af_30 e :=
  conflict_iff _ _
example : tests check_90dd59f693af_30 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73c84ba00df5
原文节选
第三十二条（节选）　管道停止运行、封存、报废的，管道企业应当采取必要的安全防护措施，并报管道所在地的区发展改革部门备案；
条件下的两项义务
-/
def check_90dd59f693af_32 : Branch := ⟨.dd, "管道停止运行、封存、报废的", "管道企业", "采取必要的安全防护措施", "报管道所在地的区发展改革部门备案"⟩
theorem rule_90dd59f693af_32 (e) :
    evaluate check_90dd59f693af_32 e = .opposed ↔ Violated check_90dd59f693af_32 e :=
  conflict_iff _ _
example : tests check_90dd59f693af_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第三十一条（节选）　新建建筑具备条件的，应当采用装配式建筑。
分句条件义务
-/
def check_c4127df071bb_31 : Branch := ⟨.d, "新建建筑具备条件的", "", "采用装配式建筑", ""⟩
theorem rule_c4127df071bb_31 (e) :
    evaluate check_c4127df071bb_31 e = .opposed ↔ Violated check_c4127df071bb_31 e :=
  conflict_iff _ _
example : tests check_c4127df071bb_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第四十九条（节选）　已经开工建设的，应当责令停止施工、限期改正；
分句条件义务
-/
def check_c4127df071bb_49 : Branch := ⟨.d, "已经开工建设的", "", "责令停止施工、限期改正", ""⟩
theorem rule_c4127df071bb_49 (e) :
    evaluate check_c4127df071bb_49 e = .opposed ↔ Violated check_c4127df071bb_49 e :=
  conflict_iff _ _
example : tests check_c4127df071bb_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市碳达峰碳中和促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fda23b4a7445c
原文节选
第五十四条（节选）　任何单位和个人不得擅自迁移、砍伐树木，不得占用城市绿化用地。
两项禁止
-/
def check_c4127df071bb_54 : Branch := ⟨.bb, "", "任何单位和个人", "擅自迁移、砍伐树木", "占用城市绿化用地"⟩
theorem rule_c4127df071bb_54 (e) :
    evaluate check_c4127df071bb_54 e = .opposed ↔ Violated check_c4127df071bb_54 e :=
  conflict_iff _ _
example : tests check_c4127df071bb_54 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第十四条（节选）　公共信用信息属于主动公开的政府信息的，各级行政机关、法律法规授权的具有管理公共事务职能的组织应当依照[国家和本市规定]{.mark}，通过政府公报、政府网站或者其他互联网政务媒体、新闻发布会以及报刊、广播、电视等途径予以公开。
分句条件义务
-/
def check_3f085cebdfae_14 : Branch := ⟨.d, "公共信用信息属于主动公开的政府信息的", "各级行政机关、法律法规授权的具有管理公共事务职能的组织", "依照[国家和本市规定]{.mark}，通过政府公报、政府网站或者其他互联网政务媒体、新闻发布会以及报刊、广播、电视等途径予以公开", ""⟩
theorem rule_3f085cebdfae_14 (e) :
    evaluate check_3f085cebdfae_14 e = .opposed ↔ Violated check_3f085cebdfae_14 e :=
  conflict_iff _ _
example : tests check_3f085cebdfae_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c75f84e571f
原文节选
第四十三条（节选）　信用主体向公共信用管理机构申请删除其受到表彰奖励、参加志愿服务和进行慈善捐赠等信息的，公共信用管理机构应当删除该信息，并告知原公共信用信息提供单位。
条件下的两项义务
-/
def check_3f085cebdfae_43 : Branch := ⟨.dd, "信用主体向公共信用管理机构申请删除其受到表彰奖励、参加志愿服务和进行慈善捐赠等信息的", "公共信用管理机构", "删除该信息", "告知原公共信用信息提供单位"⟩
theorem rule_3f085cebdfae_43 (e) :
    evaluate check_3f085cebdfae_43 e = .opposed ↔ Violated check_3f085cebdfae_43 e :=
  conflict_iff _ _
example : tests check_3f085cebdfae_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第十五条（节选）　突发事件应急处置工作结束后，应当向本级人民代表大会常务委员会作出专项工作报告。
分句条件义务
-/
def check_17aebc376d83_15 : Branch := ⟨.d, "突发事件应急处置工作结束后", "", "向本级人民代表大会常务委员会作出专项工作报告", ""⟩
theorem rule_17aebc376d83_15 (e) :
    evaluate check_17aebc376d83_15 e = .opposed ↔ Violated check_17aebc376d83_15 e :=
  conflict_iff _ _
example : tests check_17aebc376d83_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a156a6a14a3ce3
原文节选
第五十三条（节选）　情况紧急的，应当立即组织群众开展自救与互救等先期处置工作。
分句条件义务
-/
def check_17aebc376d83_53 : Branch := ⟨.d, "情况紧急的", "", "立即组织群众开展自救与互救等先期处置工作", ""⟩
theorem rule_17aebc376d83_53 (e) :
    evaluate check_17aebc376d83_53 e = .opposed ↔ Violated check_17aebc376d83_53 e :=
  conflict_iff _ _
example : tests check_17aebc376d83_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市突发公共卫生事件应急管理办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b757aff20183
原文节选
第六条（节选）　负有报告责任的单位和人员应当按照规定及时、准确报告突发公共卫生事件相关信息，不得隐瞒、缓报、谎报或者授意他人隐瞒、缓报、谎报。
义务与禁止
-/
def check_65f63c8970f6_6 : Branch := ⟨.db, "", "负有报告责任的单位和人员", "按照规定及时、准确报告突发公共卫生事件相关信息", "隐瞒、缓报、谎报或者授意他人隐瞒、缓报、谎报"⟩
theorem rule_65f63c8970f6_6 (e) :
    evaluate check_65f63c8970f6_6 e = .opposed ↔ Violated check_65f63c8970f6_6 e :=
  conflict_iff _ _
example : tests check_65f63c8970f6_6 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第五十一条（节选）　从事粮食生产、收购、储存、运输、加工、销售的经营者发现所经营的粮食被污染的，应当立即采取措施防止污染扩大，并及时向有关部门报告。
条件下的两项义务
-/
def check_23a30bbbffe6_51 : Branch := ⟨.dd, "从事粮食生产、收购、储存、运输、加工、销售的经营者发现所经营的粮食被污染的", "", "立即采取措施防止污染扩大", "及时向有关部门报告"⟩
theorem rule_23a30bbbffe6_51 (e) :
    evaluate check_23a30bbbffe6_51 e = .opposed ↔ Violated check_23a30bbbffe6_51 e :=
  conflict_iff _ _
example : tests check_23a30bbbffe6_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143f20f9717f2
原文节选
第五十七条（节选）　粮食应急状态消除后，市和区人民政府应当依法及时终止实施应急处置措施，并恢复应对粮食应急状态的能力。
条件下的两项义务
-/
def check_23a30bbbffe6_57 : Branch := ⟨.dd, "粮食应急状态消除后", "市和区人民政府", "依法及时终止实施应急处置措施", "恢复应对粮食应急状态的能力"⟩
theorem rule_23a30bbbffe6_57 (e) :
    evaluate check_23a30bbbffe6_57 e = .opposed ↔ Violated check_23a30bbbffe6_57 e :=
  conflict_iff _ _
example : tests check_23a30bbbffe6_57 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第二十五条（节选）　对于保护责任人不具备修缮、修复能力的，市和区人民政府应当给予帮助。
分句条件义务
-/
def check_73ae437a02ae_25 : Branch := ⟨.d, "对于保护责任人不具备修缮、修复能力的", "市和区人民政府", "给予帮助", ""⟩
theorem rule_73ae437a02ae_25 (e) :
    evaluate check_73ae437a02ae_25 e = .opposed ↔ Violated check_73ae437a02ae_25 e :=
  conflict_iff _ _
example : tests check_73ae437a02ae_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市红色资源保护与传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e7116017d8e6aa46c1afc
原文节选
第四十一条（节选）　任何组织和个人不得在红色资源保护范围内从事有损环境和氛围的活动，不得对红色资源有亵渎和不文明的言行。
两项禁止
-/
def check_73ae437a02ae_41 : Branch := ⟨.bb, "", "任何组织和个人", "在红色资源保护范围内从事有损环境和氛围的活动", "对红色资源有亵渎和不文明的言行"⟩
theorem rule_73ae437a02ae_41 (e) :
    evaluate check_73ae437a02ae_41 e = .opposed ↔ Violated check_73ae437a02ae_41 e :=
  conflict_iff _ _
example : tests check_73ae437a02ae_41 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第十七条（节选）　任何单位和个人不得利用统计调查窃取国家秘密、损害社会公共利益或者进行欺诈活动，不得侵犯公民、法人和其他组织的合法权益。
两项禁止
-/
def check_4f213ae6c14b_17 : Branch := ⟨.bb, "", "任何单位和个人", "利用统计调查窃取国家秘密、损害社会公共利益或者进行欺诈活动", "侵犯公民、法人和其他组织的合法权益"⟩
theorem rule_4f213ae6c14b_17 (e) :
    evaluate check_4f213ae6c14b_17 e = .opposed ↔ Violated check_4f213ae6c14b_17 e :=
  conflict_iff _ _
example : tests check_4f213ae6c14b_17 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ba819e2f67
原文节选
第二十二条（节选）　需要发表或者对外提供的，应当与统计行政管理部门核对一致，并按照规定履行批准手续。
条件下的两项义务
-/
def check_4f213ae6c14b_22 : Branch := ⟨.dd, "需要发表或者对外提供的", "", "与统计行政管理部门核对一致", "按照规定履行批准手续"⟩
theorem rule_4f213ae6c14b_22 (e) :
    evaluate check_4f213ae6c14b_22 e = .opposed ↔ Violated check_4f213ae6c14b_22 e :=
  conflict_iff _ _
example : tests check_4f213ae6c14b_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第十二条（节选）　城市绿地系统规划、造林绿化规划在报批前，规划的组织编制部门应当予以公示，并采取多种形式征求公众和专家的意见；
条件下的两项义务
-/
def check_99faa2112e8c_12 : Branch := ⟨.dd, "城市绿地系统规划、造林绿化规划在报批前", "规划的组织编制部门", "予以公示", "采取多种形式征求公众和专家的意见"⟩
theorem rule_99faa2112e8c_12 (e) :
    evaluate check_99faa2112e8c_12 e = .opposed ↔ Violated check_99faa2112e8c_12 e :=
  conflict_iff _ _
example : tests check_99faa2112e8c_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市网络安全和信息化条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d763ae3b028eb
原文节选
第二十一条（节选）　任何组织和个人不得利用网络数据从事非法活动，不得从事窃取或者以其他非法方式获取网络数据、非法出售或者非法向他人提供网络数据等非法网络数据处理活动。
两项禁止
-/
def check_b60a6dd5fd31_21 : Branch := ⟨.bb, "", "任何组织和个人", "利用网络数据从事非法活动", "从事窃取或者以其他非法方式获取网络数据、非法出售或者非法向他人提供网络数据等非法网络数据处理活动"⟩
theorem rule_b60a6dd5fd31_21 (e) :
    evaluate check_b60a6dd5fd31_21 e = .opposed ↔ Violated check_b60a6dd5fd31_21 e :=
  conflict_iff _ _
example : tests check_b60a6dd5fd31_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第十二条（节选）　改变成分或者剂型的，应当重新申请登记。
分句条件义务
-/
def check_f226822ee1b4_12 : Branch := ⟨.d, "改变成分或者剂型的", "", "重新申请登记", ""⟩
theorem rule_f226822ee1b4_12 (e) :
    evaluate check_f226822ee1b4_12 e = .opposed ↔ Violated check_f226822ee1b4_12 e :=
  conflict_iff _ _
example : tests check_f226822ee1b4_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第十七条（节选）　以粪便、动植物残体、垃圾、污泥等为原料生产肥料产品的，应当对原料进行无害化处理，并达到国家和本市规定的环境保护要求和卫生安全标准。
条件下的两项义务
-/
def check_f226822ee1b4_17 : Branch := ⟨.dd, "以粪便、动植物残体、垃圾、污泥等为原料生产肥料产品的", "", "对原料进行无害化处理", "达到国家和本市规定的环境保护要求和卫生安全标准"⟩
theorem rule_f226822ee1b4_17 (e) :
    evaluate check_f226822ee1b4_17 e = .opposed ↔ Violated check_f226822ee1b4_17 e :=
  conflict_iff _ _
example : tests check_f226822ee1b4_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第二十条（节选）　有限量成分的，应当标明限量成分的名称、含量及净重；
分句条件义务
-/
def check_f226822ee1b4_20 : Branch := ⟨.d, "有限量成分的", "", "标明限量成分的名称、含量及净重", ""⟩
theorem rule_f226822ee1b4_20 (e) :
    evaluate check_f226822ee1b4_20 e = .opposed ↔ Violated check_f226822ee1b4_20 e :=
  conflict_iff _ _
example : tests check_f226822ee1b4_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市肥料管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cddae60ddd
原文节选
第三十三条（节选）　农业行政主管部门及其土壤肥料管理机构依法进行监督检查、调查取证时，有关单位和个人应当予以配合，不得妨碍或者阻挠。
条件下的义务与禁止
-/
def check_f226822ee1b4_33 : Branch := ⟨.db, "农业行政主管部门及其土壤肥料管理机构依法进行监督检查、调查取证时", "有关单位和个人", "予以配合", "妨碍或者阻挠"⟩
theorem rule_f226822ee1b4_33 (e) :
    evaluate check_f226822ee1b4_33 e = .opposed ↔ Violated check_f226822ee1b4_33 e :=
  conflict_iff _ _
example : tests check_f226822ee1b4_33 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2a435dcf263f
原文节选
第三十一条（节选）　新建宾馆、饭店、公寓、大型文化体育场所和机关、学校用房、民用住宅楼等建筑物在本市利用再生水规划范围内的，应当按规定建设中水管道设施，利用再生水和符合民用标准的生活杂用水。
分句条件义务
-/
def check_4d01c3ceb63c_31 : Branch := ⟨.d, "新建宾馆、饭店、公寓、大型文化体育场所和机关、学校用房、民用住宅楼等建筑物在本市利用再生水规划范围内的", "", "按规定建设中水管道设施，利用再生水和符合民用标准的生活杂用水", ""⟩
theorem rule_4d01c3ceb63c_31 (e) :
    evaluate check_4d01c3ceb63c_31 e = .opposed ↔ Violated check_4d01c3ceb63c_31 e :=
  conflict_iff _ _
example : tests check_4d01c3ceb63c_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第十三条（节选）　市和区、县节能行政主管部门进行节能工作指导监督时，下一级人民政府及本级人民政府有关部门应当提供有关的文件、数据等资料，并对有关问题作出解释和说明；
条件下的两项义务
-/
def check_bd5974a5473a_13 : Branch := ⟨.dd, "市和区、县节能行政主管部门进行节能工作指导监督时", "下一级人民政府及本级人民政府有关部门", "提供有关的文件、数据等资料", "对有关问题作出解释和说明"⟩
theorem rule_bd5974a5473a_13 (e) :
    evaluate check_bd5974a5473a_13 e = .opposed ↔ Violated check_bd5974a5473a_13 e :=
  conflict_iff _ _
example : tests check_bd5974a5473a_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da9e0c1981
原文节选
第二十六条（节选）　市和区、县人民政府及负有节能监督管理职责的部门在制定与节能有关的政策和标准时，应当征询节能服务机构、行业组织和节能社会团体等方面的意见，并组织科学论证。
条件下的两项义务
-/
def check_bd5974a5473a_26 : Branch := ⟨.dd, "市和区、县人民政府及负有节能监督管理职责的部门在制定与节能有关的政策和标准时", "", "征询节能服务机构、行业组织和节能社会团体等方面的意见", "组织科学论证"⟩
theorem rule_bd5974a5473a_26 (e) :
    evaluate check_bd5974a5473a_26 e = .opposed ↔ Violated check_bd5974a5473a_26 e :=
  conflict_iff _ _
example : tests check_bd5974a5473a_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第十条（节选）　尚未开工的，不得开工建设。
分句条件禁止
-/
def check_0445e0254d69_10 : Branch := ⟨.b, "尚未开工的", "", "开工建设", ""⟩
theorem rule_0445e0254d69_10 (e) :
    evaluate check_0445e0254d69_10 e = .opposed ↔ Violated check_0445e0254d69_10 e :=
  conflict_iff _ _
example : tests check_0445e0254d69_10 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市见义勇为人员奖励和保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835c4ef1908fa
原文节选
第十八条（节选）　需要后续治疗的，医疗机构应当提供便利。
分句条件义务
-/
def check_43572fc1f7f1_18 : Branch := ⟨.d, "需要后续治疗的", "医疗机构", "提供便利", ""⟩
theorem rule_43572fc1f7f1_18 (e) :
    evaluate check_43572fc1f7f1_18 e = .opposed ↔ Violated check_43572fc1f7f1_18 e :=
  conflict_iff _ _
example : tests check_43572fc1f7f1_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第二十七条（节选）　没有配备的，不得从事经营活动。
分句条件禁止
-/
def check_7a93d9ae69e7_27 : Branch := ⟨.b, "没有配备的", "", "从事经营活动", ""⟩
theorem rule_7a93d9ae69e7_27 (e) :
    evaluate check_7a93d9ae69e7_27 e = .opposed ↔ Violated check_7a93d9ae69e7_27 e :=
  conflict_iff _ _
example : tests check_7a93d9ae69e7_27 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市计量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf0ca7953bfe
原文节选
第三十四条（节选）　计量监督执法人员在进行监督检查时，应当有两人以上参加，并出示执法证件。
条件下的两项义务
-/
def check_7a93d9ae69e7_34 : Branch := ⟨.dd, "计量监督执法人员在进行监督检查时", "", "有两人以上参加", "出示执法证件"⟩
theorem rule_7a93d9ae69e7_34 (e) :
    evaluate check_7a93d9ae69e7_34 e = .opposed ↔ Violated check_7a93d9ae69e7_34 e :=
  conflict_iff _ _
example : tests check_7a93d9ae69e7_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第十四条（节选）　对于具备正式运营前安全评估条件的，交通运输管理部门应当按照规定组织符合条件的第三方机构进行正式运营前安全评估；
分句条件义务
-/
def check_c1d7edb43805_14 : Branch := ⟨.d, "对于具备正式运营前安全评估条件的", "交通运输管理部门", "按照规定组织符合条件的第三方机构进行正式运营前安全评估", ""⟩
theorem rule_c1d7edb43805_14 (e) :
    evaluate check_c1d7edb43805_14 e = .opposed ↔ Violated check_c1d7edb43805_14 e :=
  conflict_iff _ _
example : tests check_c1d7edb43805_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185859a1ad7151d
原文节选
第二十八条（节选）　轨道交通运营单位进行改建、扩建、设施设备重大养护维修、更新改造或者系统调试等作业的，应当制定安全防护方案，并报告交通运输管理部门；
条件下的两项义务
-/
def check_c1d7edb43805_28 : Branch := ⟨.dd, "轨道交通运营单位进行改建、扩建、设施设备重大养护维修、更新改造或者系统调试等作业的", "", "制定安全防护方案", "报告交通运输管理部门"⟩
theorem rule_c1d7edb43805_28 (e) :
    evaluate check_c1d7edb43805_28 e = .opposed ↔ Violated check_c1d7edb43805_28 e :=
  conflict_iff _ _
example : tests check_c1d7edb43805_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第二十四条（节选）　有关部门在审批道路建设工程设计方案时，应当征求公安机关交通管理部门的意见；
分句条件义务
-/
def check_a97898b6f428_24 : Branch := ⟨.d, "有关部门在审批道路建设工程设计方案时", "", "征求公安机关交通管理部门的意见", ""⟩
theorem rule_a97898b6f428_24 (e) :
    evaluate check_a97898b6f428_24 e = .opposed ↔ Violated check_a97898b6f428_24 e :=
  conflict_iff _ _
example : tests check_a97898b6f428_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第三十一条（节选）　任何单位和个人不得擅自设置道路停车泊位，不得在道路上使用地桩、地锁、锥筒等物体妨碍车辆停放和通行。
两项禁止
-/
def check_a97898b6f428_31 : Branch := ⟨.bb, "", "任何单位和个人", "擅自设置道路停车泊位", "在道路上使用地桩、地锁、锥筒等物体妨碍车辆停放和通行"⟩
theorem rule_a97898b6f428_31 (e) :
    evaluate check_a97898b6f428_31 e = .opposed ↔ Violated check_a97898b6f428_31 e :=
  conflict_iff _ _
example : tests check_a97898b6f428_31 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第三十九条（节选）　通行右侧的隔一个路口时，应当按直行通过；
分句条件义务
-/
def check_a97898b6f428_39 : Branch := ⟨.d, "通行右侧的隔一个路口时", "", "按直行通过", ""⟩
theorem rule_a97898b6f428_39 (e) :
    evaluate check_a97898b6f428_39 e = .opposed ↔ Violated check_a97898b6f428_39 e :=
  conflict_iff _ _
example : tests check_a97898b6f428_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市道路交通安全若干规定》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301763c7045886257
原文节选
第四十七条（节选）　收割机、播种机等农业机械因转场作业、维修、安全检验等需要途经道路的，应当在道路的最右侧行驶；
分句条件义务
-/
def check_a97898b6f428_47 : Branch := ⟨.d, "收割机、播种机等农业机械因转场作业、维修、安全检验等需要途经道路的", "", "在道路的最右侧行驶", ""⟩
theorem rule_a97898b6f428_47 (e) :
    evaluate check_a97898b6f428_47 e = .opposed ↔ Violated check_a97898b6f428_47 e :=
  conflict_iff _ _
example : tests check_a97898b6f428_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第十三条（节选）　道路运输车辆运输旅客的，不得超过核定的人数，不得违反规定载货；
条件下的两项禁止
-/
def check_b31ded5f9ff3_13 : Branch := ⟨.bb, "道路运输车辆运输旅客的", "", "超过核定的人数", "违反规定载货"⟩
theorem rule_b31ded5f9ff3_13 (e) :
    evaluate check_b31ded5f9ff3_13 e = .opposed ↔ Violated check_b31ded5f9ff3_13 e :=
  conflict_iff _ _
example : tests check_b31ded5f9ff3_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d72f66b0e0e7d
原文节选
第十九条（节选）　班线客运经营者取得道路运输经营许可后，应当向公众连续提供运输服务，不得擅自暂停、终止或者转让班线运输。
条件下的义务与禁止
-/
def check_b31ded5f9ff3_19 : Branch := ⟨.db, "班线客运经营者取得道路运输经营许可后", "", "向公众连续提供运输服务", "擅自暂停、终止或者转让班线运输"⟩
theorem rule_b31ded5f9ff3_19 (e) :
    evaluate check_b31ded5f9ff3_19 e = .opposed ↔ Violated check_b31ded5f9ff3_19 e :=
  conflict_iff _ _
example : tests check_b31ded5f9ff3_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第十九条（节选）　不适宜放归的，应当依法妥善处置。
分句条件义务
-/
def check_898ca07b41fa_19 : Branch := ⟨.d, "不适宜放归的", "", "依法妥善处置", ""⟩
theorem rule_898ca07b41fa_19 (e) :
    evaluate check_898ca07b41fa_19 e = .opposed ↔ Violated check_898ca07b41fa_19 e :=
  conflict_iff _ _
example : tests check_898ca07b41fa_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d8cb8bd95753
原文节选
第二十五条（节选）　猎捕有重要生态、科学、社会价值的陆生野生动物和市重点保护野生动物的，应当依法取得野生动物保护主管部门核发的狩猎证，并服从猎捕量限额管理。
条件下的两项义务
-/
def check_898ca07b41fa_25 : Branch := ⟨.dd, "猎捕有重要生态、科学、社会价值的陆生野生动物和市重点保护野生动物的", "", "依法取得野生动物保护主管部门核发的狩猎证", "服从猎捕量限额管理"⟩
theorem rule_898ca07b41fa_25 (e) :
    evaluate check_898ca07b41fa_25 e = .opposed ↔ Violated check_898ca07b41fa_25 e :=
  conflict_iff _ _
example : tests check_898ca07b41fa_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第十五条（节选）　无法绕过的，应当采取挖掘地下通道的方式通过长城；
分句条件义务
-/
def check_64f87b800f49_15 : Branch := ⟨.d, "无法绕过的", "", "采取挖掘地下通道的方式通过长城", ""⟩
theorem rule_64f87b800f49_15 (e) :
    evaluate check_64f87b800f49_15 e = .opposed ↔ Violated check_64f87b800f49_15 e :=
  conflict_iff _ _
example : tests check_64f87b800f49_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市长城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fda07a1a35bd2
原文节选
第二十条（节选）　长城点段已经损毁的，应当实施遗址保护，不得在原址重建。
条件下的义务与禁止
-/
def check_64f87b800f49_20 : Branch := ⟨.db, "长城点段已经损毁的", "", "实施遗址保护", "在原址重建"⟩
theorem rule_64f87b800f49_20 (e) :
    evaluate check_64f87b800f49_20 e = .opposed ↔ Violated check_64f87b800f49_20 e :=
  conflict_iff _ _
example : tests check_64f87b800f49_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市院前医疗急救服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a36fdbf24cb
原文节选
第九条（节选）　拆除或者迁移急救站点的，应当报经市卫生健康主管部门同意，并按照本市院前医疗急救服务发展规划予以补建。
条件下的两项义务
-/
def check_846e66bfed8a_9 : Branch := ⟨.dd, "拆除或者迁移急救站点的", "", "报经市卫生健康主管部门同意", "按照本市院前医疗急救服务发展规划予以补建"⟩
theorem rule_846e66bfed8a_9 (e) :
    evaluate check_846e66bfed8a_9 e = .opposed ↔ Violated check_846e66bfed8a_9 e :=
  conflict_iff _ _
example : tests check_846e66bfed8a_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第十一条（节选）　对确有传承价值的，应当采取有效措施支持传承。
分句条件义务
-/
def check_15cc1f10c5cf_11 : Branch := ⟨.d, "对确有传承价值的", "", "采取有效措施支持传承", ""⟩
theorem rule_15cc1f10c5cf_11 (e) :
    evaluate check_15cc1f10c5cf_11 e = .opposed ↔ Violated check_15cc1f10c5cf_11 e :=
  conflict_iff _ _
example : tests check_15cc1f10c5cf_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第十四条（节选）　推荐或者建议列入名录的，应当深入调研项目的生存状况，并按照有关规定提交项目说明材料。
条件下的两项义务
-/
def check_15cc1f10c5cf_14 : Branch := ⟨.dd, "推荐或者建议列入名录的", "", "深入调研项目的生存状况", "按照有关规定提交项目说明材料"⟩
theorem rule_15cc1f10c5cf_14 (e) :
    evaluate check_15cc1f10c5cf_14 e = .opposed ↔ Violated check_15cc1f10c5cf_14 e :=
  conflict_iff _ _
example : tests check_15cc1f10c5cf_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee796aec4aed
原文节选
第十九条（节选）　非物质文化遗产代表性项目不再呈现活态文化特性或者无法传承的，文化主管部门应当及时组织记录该项目的核心内容和独到技艺，并组织专家进行论证。
条件下的两项义务
-/
def check_15cc1f10c5cf_19 : Branch := ⟨.dd, "非物质文化遗产代表性项目不再呈现活态文化特性或者无法传承的", "文化主管部门", "及时组织记录该项目的核心内容和独到技艺", "组织专家进行论证"⟩
theorem rule_15cc1f10c5cf_19 (e) :
    evaluate check_15cc1f10c5cf_19 e = .opposed ↔ Violated check_15cc1f10c5cf_19 e :=
  conflict_iff _ _
example : tests check_15cc1f10c5cf_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第二十七条（节选）　学校决定对未成年学生采取管理教育措施的，应当及时告知其父母或者其他监护人；
分句条件义务
-/
def check_7748fcb17c58_27 : Branch := ⟨.d, "学校决定对未成年学生采取管理教育措施的", "", "及时告知其父母或者其他监护人", ""⟩
theorem rule_7748fcb17c58_27 (e) :
    evaluate check_7748fcb17c58_27 e = .opposed ↔ Violated check_7748fcb17c58_27 e :=
  conflict_iff _ _
example : tests check_7748fcb17c58_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第二十八条（节选）　无正当理由的，学校和未成年学生的父母或者其他监护人应当督促其返校学习。
分句条件义务
-/
def check_7748fcb17c58_28 : Branch := ⟨.d, "无正当理由的", "学校和未成年学生的父母或者其他监护人", "督促其返校学习", ""⟩
theorem rule_7748fcb17c58_28 (e) :
    evaluate check_7748fcb17c58_28 e = .opposed ↔ Violated check_7748fcb17c58_28 e :=
  conflict_iff _ _
example : tests check_7748fcb17c58_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183cb30145059a0
原文节选
第二十九条（节选）　发现该团伙有违法犯罪嫌疑的，应当立即向公安机关报告。
分句条件义务
-/
def check_7748fcb17c58_29 : Branch := ⟨.d, "发现该团伙有违法犯罪嫌疑的", "", "立即向公安机关报告", ""⟩
theorem rule_7748fcb17c58_29 (e) :
    evaluate check_7748fcb17c58_29 e = .opposed ↔ Violated check_7748fcb17c58_29 e :=
  conflict_iff _ _
example : tests check_7748fcb17c58_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第十五条（节选）　市食品安全监督管理、农业农村等部门以及海关在监督管理工作中发现需要进行食品安全风险评估的，应当向市卫生健康部门提出食品安全风险评估的建议，并提供风险来源、相关检验数据和结论等信息、资料。
条件下的两项义务
-/
def check_19272fb95564_15 : Branch := ⟨.dd, "市食品安全监督管理、农业农村等部门以及海关在监督管理工作中发现需要进行食品安全风险评估的", "", "向市卫生健康部门提出食品安全风险评估的建议", "提供风险来源、相关检验数据和结论等信息、资料"⟩
theorem rule_19272fb95564_15 (e) :
    evaluate check_19272fb95564_15 e = .opposed ↔ Violated check_19272fb95564_15 e :=
  conflict_iff _ _
example : tests check_19272fb95564_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第三十二条（节选）　农药、兽药、饲料和饲料添加剂、肥料等农业投入品的经营者销售农业投入品时，应当向购货者提供说明书，告知其农业投入品的用法、用量、使用范围等信息。
分句条件义务
-/
def check_19272fb95564_32 : Branch := ⟨.d, "农药、兽药、饲料和饲料添加剂、肥料等农业投入品的经营者销售农业投入品时", "", "向购货者提供说明书，告知其农业投入品的用法、用量、使用范围等信息", ""⟩
theorem rule_19272fb95564_32 (e) :
    evaluate check_19272fb95564_32 e = .opposed ↔ Violated check_19272fb95564_32 e :=
  conflict_iff _ _
example : tests check_19272fb95564_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第五十七条（节选）　区食品安全监督管理部门收到备案材料后，应当向食品摊贩发放备案信息公示卡，书面告知从事食品经营的风险控制要点及注意事项。
分句条件义务
-/
def check_19272fb95564_57 : Branch := ⟨.d, "区食品安全监督管理部门收到备案材料后", "", "向食品摊贩发放备案信息公示卡，书面告知从事食品经营的风险控制要点及注意事项", ""⟩
theorem rule_19272fb95564_57 (e) :
    evaluate check_19272fb95564_57 e = .opposed ↔ Violated check_19272fb95564_57 e :=
  conflict_iff _ _
example : tests check_19272fb95564_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c660e621058d0
原文节选
第六十三条（节选）　发现其有严重违法行为的，应当立即停止提供网络交易平台服务。
分句条件义务
-/
def check_19272fb95564_63 : Branch := ⟨.d, "发现其有严重违法行为的", "", "立即停止提供网络交易平台服务", ""⟩
theorem rule_19272fb95564_63 (e) :
    evaluate check_19272fb95564_63 e = .opposed ↔ Violated check_19272fb95564_63 e :=
  conflict_iff _ _
example : tests check_19272fb95564_63 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第二十六条（节选）　园区内的高新技术企业因分立、合并、转业、迁移等需要变更登记事项的，应当报园区管委会审批，并到原登记部门申请办理变更登记。
条件下的两项义务
-/
def check_680d457bf860_26 : Branch := ⟨.dd, "园区内的高新技术企业因分立、合并、转业、迁移等需要变更登记事项的", "", "报园区管委会审批", "到原登记部门申请办理变更登记"⟩
theorem rule_680d457bf860_26 (e) :
    evaluate check_680d457bf860_26 e = .opposed ↔ Violated check_680d457bf860_26 e :=
  conflict_iff _ _
example : tests check_680d457bf860_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《天津港口条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5c1a0199d214da205fec
原文节选
第十七条（节选）　未公布的，不得实施。
分句条件禁止
-/
def check_82fe368a224f_17 : Branch := ⟨.b, "未公布的", "", "实施", ""⟩
theorem rule_82fe368a224f_17 (e) :
    evaluate check_82fe368a224f_17 e = .opposed ↔ Violated check_82fe368a224f_17 e :=
  conflict_iff _ _
example : tests check_82fe368a224f_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
