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

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第十三条（节选）　未达到标准的，县（市、区）人民政府应当通过购置、置换、租赁等方式保证达标配置。
分句条件义务
-/
def check_d74f3835b931_13 : Branch := ⟨.d, "未达到标准的", "县（市、区）人民政府", "通过购置、置换、租赁等方式保证达标配置", ""⟩
theorem rule_d74f3835b931_13 (e) :
    evaluate check_d74f3835b931_13 e = .opposed ↔ Violated check_d74f3835b931_13 e :=
  conflict_iff _ _
example : tests check_d74f3835b931_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第九条（节选）　确需修改的，应当报经原批准机关批准。
分句条件义务
-/
def check_1a48c0d79d73_9 : Branch := ⟨.d, "确需修改的", "", "报经原批准机关批准", ""⟩
theorem rule_1a48c0d79d73_9 (e) :
    evaluate check_1a48c0d79d73_9 e = .opposed ↔ Violated check_1a48c0d79d73_9 e :=
  conflict_iff _ _
example : tests check_1a48c0d79d73_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第二十三条（节选）　在专利申请公布或者公告之前，不得泄露被代理人的发明创造内容。
分句条件禁止
-/
def check_cb3d125c8f0f_23 : Branch := ⟨.b, "在专利申请公布或者公告之前", "", "泄露被代理人的发明创造内容", ""⟩
theorem rule_cb3d125c8f0f_23 (e) :
    evaluate check_cb3d125c8f0f_23 e = .opposed ↔ Violated check_cb3d125c8f0f_23 e :=
  conflict_iff _ _
example : tests check_cb3d125c8f0f_23 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第三十条（节选）　管理专利工作的部门依法行使前两款规定的职权时，有关单位和个人应当予以协助、配合，不得拒绝、阻挠。
条件下的义务与禁止
-/
def check_cb3d125c8f0f_30 : Branch := ⟨.db, "管理专利工作的部门依法行使前两款规定的职权时", "有关单位和个人", "予以协助、配合", "拒绝、阻挠"⟩
theorem rule_cb3d125c8f0f_30 (e) :
    evaluate check_cb3d125c8f0f_30 e = .opposed ↔ Violated check_cb3d125c8f0f_30 e :=
  conflict_iff _ _
example : tests check_cb3d125c8f0f_30 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04618ccd06ffe
原文节选
第三十一条（节选）　侵权产品已经入境的，不得销售、使用该产品，并不得以任何形式将该产品投放市场；
条件下的两项禁止
-/
def check_cb3d125c8f0f_31 : Branch := ⟨.bb, "侵权产品已经入境的", "", "销售、使用该产品", "以任何形式将该产品投放市场"⟩
theorem rule_cb3d125c8f0f_31 (e) :
    evaluate check_cb3d125c8f0f_31 e = .opposed ↔ Violated check_cb3d125c8f0f_31 e :=
  conflict_iff _ _
example : tests check_cb3d125c8f0f_31 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第十一条（节选）　学校不得采取考试或者变相考试的方式选拔招收学生，不得以各类竞赛证书或者考级证书作为招生入学和学生编班的依据。
两项禁止
-/
def check_6d460a97e7f6_11 : Branch := ⟨.bb, "", "学校", "采取考试或者变相考试的方式选拔招收学生", "以各类竞赛证书或者考级证书作为招生入学和学生编班的依据"⟩
theorem rule_6d460a97e7f6_11 (e) :
    evaluate check_6d460a97e7f6_11 e = .opposed ↔ Violated check_6d460a97e7f6_11 e :=
  conflict_iff _ _
example : tests check_6d460a97e7f6_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第十七条（节选）　村（居）民委员会发现适龄儿童、少年未依法接受义务教育的，应当及时向乡镇人民政府、街道办事处报告，并协助做好复学工作。
条件下的两项义务
-/
def check_6d460a97e7f6_17 : Branch := ⟨.dd, "村（居）民委员会发现适龄儿童、少年未依法接受义务教育的", "", "及时向乡镇人民政府、街道办事处报告", "协助做好复学工作"⟩
theorem rule_6d460a97e7f6_17 (e) :
    evaluate check_6d460a97e7f6_17 e = .opposed ↔ Violated check_6d460a97e7f6_17 e :=
  conflict_iff _ _
example : tests check_6d460a97e7f6_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第二十二条（节选）　未经依法批准，不得改变学校土地使用性质，不得擅自将校舍、场地和教育教学设施设备转让、出租或者改变用途。
条件下的两项禁止
-/
def check_6d460a97e7f6_22 : Branch := ⟨.bb, "未经依法批准", "", "改变学校土地使用性质", "擅自将校舍、场地和教育教学设施设备转让、出租或者改变用途"⟩
theorem rule_6d460a97e7f6_22 (e) :
    evaluate check_6d460a97e7f6_22 e = .opposed ↔ Violated check_6d460a97e7f6_22 e :=
  conflict_iff _ _
example : tests check_6d460a97e7f6_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第二十八条（节选）　未经县级人民政府教育行政部门批准，不得抽调、借用在职教师。
分句条件禁止
-/
def check_6d460a97e7f6_28 : Branch := ⟨.b, "未经县级人民政府教育行政部门批准", "", "抽调、借用在职教师", ""⟩
theorem rule_6d460a97e7f6_28 (e) :
    evaluate check_6d460a97e7f6_28 e = .opposed ↔ Violated check_6d460a97e7f6_28 e :=
  conflict_iff _ _
example : tests check_6d460a97e7f6_28 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第四十八条（节选）　学校应当均衡编班，不得以任何名义分设或者变相分设重点班、非重点班。
义务与禁止
-/
def check_6d460a97e7f6_48 : Branch := ⟨.db, "", "学校", "均衡编班", "以任何名义分设或者变相分设重点班、非重点班"⟩
theorem rule_6d460a97e7f6_48 (e) :
    evaluate check_6d460a97e7f6_48 e = .opposed ↔ Violated check_6d460a97e7f6_48 e :=
  conflict_iff _ _
example : tests check_6d460a97e7f6_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第六十条（节选）　任何组织和个人不得侵占、挪用义务教育经费，不得向学校非法收取或者摊派费用。
两项禁止
-/
def check_6d460a97e7f6_60 : Branch := ⟨.bb, "", "任何组织和个人", "侵占、挪用义务教育经费", "向学校非法收取或者摊派费用"⟩
theorem rule_6d460a97e7f6_60 (e) :
    evaluate check_6d460a97e7f6_60 e = .opposed ↔ Violated check_6d460a97e7f6_60 e :=
  conflict_iff _ _
example : tests check_6d460a97e7f6_60 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第十六条（节选）　委托他人代理的，应当向人事争议仲裁委员会提交有委托人签名（盖章）的授权委托书，并明确委托事项和权限。
条件下的两项义务
-/
def check_5182caef76ce_16 : Branch := ⟨.dd, "委托他人代理的", "", "向人事争议仲裁委员会提交有委托人签名（盖章）的授权委托书", "明确委托事项和权限"⟩
theorem rule_5182caef76ce_16 (e) :
    evaluate check_5182caef76ce_16 e = .opposed ↔ Violated check_5182caef76ce_16 e :=
  conflict_iff _ _
example : tests check_5182caef76ce_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第十八条（节选）　确需修改的，应当按照国家和本省有关规定执行。
分句条件义务
-/
def check_88fe87251209_18 : Branch := ⟨.d, "确需修改的", "", "按照国家和本省有关规定执行", ""⟩
theorem rule_88fe87251209_18 (e) :
    evaluate check_88fe87251209_18 e = .opposed ↔ Violated check_88fe87251209_18 e :=
  conflict_iff _ _
example : tests check_88fe87251209_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第二十条（节选）　施工单位在工程施工前，应当根据交通建设工程规模、技术复杂程度等实际情况，编制实施性施工组织设计文件。
分句条件义务
-/
def check_88fe87251209_20 : Branch := ⟨.d, "施工单位在工程施工前", "", "根据交通建设工程规模、技术复杂程度等实际情况，编制实施性施工组织设计文件", ""⟩
theorem rule_88fe87251209_20 (e) :
    evaluate check_88fe87251209_20 e = .opposed ↔ Violated check_88fe87251209_20 e :=
  conflict_iff _ _
example : tests check_88fe87251209_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第二十四条（节选）　未经检验或者检验不合格的，不得使用。
分句条件禁止
-/
def check_88fe87251209_24 : Branch := ⟨.b, "未经检验或者检验不合格的", "", "使用", ""⟩
theorem rule_88fe87251209_24 (e) :
    evaluate check_88fe87251209_24 e = .opposed ↔ Violated check_88fe87251209_24 e :=
  conflict_iff _ _
example : tests check_88fe87251209_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第三十条（节选）　对不符合工程质量安全要求的，不得确认。
分句条件禁止
-/
def check_88fe87251209_30 : Branch := ⟨.b, "对不符合工程质量安全要求的", "", "确认", ""⟩
theorem rule_88fe87251209_30 (e) :
    evaluate check_88fe87251209_30 e = .opposed ↔ Violated check_88fe87251209_30 e :=
  conflict_iff _ _
example : tests check_88fe87251209_30 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第三十一条（节选）　情节严重的，应当要求暂时停工整改，并及时书面报告建设单位；
条件下的两项义务
-/
def check_88fe87251209_31 : Branch := ⟨.dd, "情节严重的", "", "要求暂时停工整改", "及时书面报告建设单位"⟩
theorem rule_88fe87251209_31 (e) :
    evaluate check_88fe87251209_31 e = .opposed ↔ Violated check_88fe87251209_31 e :=
  conflict_iff _ _
example : tests check_88fe87251209_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第三十二条（节选）　用人单位、人力资源服务机构应当向劳动者提供平等的就业机会和公平的就业条件，不得实施就业歧视。
义务与禁止
-/
def check_863a85107256_32 : Branch := ⟨.db, "", "用人单位、人力资源服务机构", "向劳动者提供平等的就业机会和公平的就业条件", "实施就业歧视"⟩
theorem rule_863a85107256_32 (e) :
    evaluate check_863a85107256_32 e = .opposed ↔ Violated check_863a85107256_32 e :=
  conflict_iff _ _
example : tests check_863a85107256_32 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f7c7c3d853bd
原文节选
第三十七条（节选）　通过互联网开展人力资源服务的，应当依照有关规定公示相关信息。
分句条件义务
-/
def check_863a85107256_37 : Branch := ⟨.d, "通过互联网开展人力资源服务的", "", "依照有关规定公示相关信息", ""⟩
theorem rule_863a85107256_37 (e) :
    evaluate check_863a85107256_37 e = .opposed ↔ Violated check_863a85107256_37 e :=
  conflict_iff _ _
example : tests check_863a85107256_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198dfaf4ee1019d
原文节选
第十二条（节选）　任何组织和个人不得侵占人工影响天气作业场地，不得损毁、擅自移动人工影响天气作业设施、设备。
两项禁止
-/
def check_a6343aa00a7a_12 : Branch := ⟨.bb, "", "任何组织和个人", "侵占人工影响天气作业场地", "损毁、擅自移动人工影响天气作业设施、设备"⟩
theorem rule_a6343aa00a7a_12 (e) :
    evaluate check_a6343aa00a7a_12 e = .opposed ↔ Violated check_a6343aa00a7a_12 e :=
  conflict_iff _ _
example : tests check_a6343aa00a7a_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省人民代表大会代表建议、批评和意见办理工作规定》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665a338f06ddb
原文节选
第三十一条（节选）　省人大常委会在组织代表评议省人民政府及其有关部门和省高级人民法院、省人民检察院工作时，应当把代表建议、批评和意见办理情况作为评议的内容；
分句条件义务
-/
def check_99fcf72dac5d_31 : Branch := ⟨.d, "省人大常委会在组织代表评议省人民政府及其有关部门和省高级人民法院、省人民检察院工作时", "", "把代表建议、批评和意见办理情况作为评议的内容", ""⟩
theorem rule_99fcf72dac5d_31 (e) :
    evaluate check_99fcf72dac5d_31 e = .opposed ↔ Violated check_99fcf72dac5d_31 e :=
  conflict_iff _ _
example : tests check_99fcf72dac5d_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第二十条（节选）　常务委员会会议审议法规案时，应当邀请有关的省人民代表大会代表列席会议；
分句条件义务
-/
def check_a8dc95d80edd_20 : Branch := ⟨.d, "常务委员会会议审议法规案时", "", "邀请有关的省人民代表大会代表列席会议", ""⟩
theorem rule_a8dc95d80edd_20 (e) :
    evaluate check_a8dc95d80edd_20 e = .opposed ↔ Violated check_a8dc95d80edd_20 e :=
  conflict_iff _ _
example : tests check_a8dc95d80edd_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d7c893b7a267a
原文节选
第六十条（节选）　审议意见建议修改、废止地方性法规的，专门委员会、常务委员会工作机构应当组织研究；
分句条件义务
-/
def check_a8dc95d80edd_60 : Branch := ⟨.d, "审议意见建议修改、废止地方性法规的", "专门委员会、常务委员会工作机构", "组织研究", ""⟩
theorem rule_a8dc95d80edd_60 (e) :
    evaluate check_a8dc95d80edd_60 e = .opposed ↔ Violated check_a8dc95d80edd_60 e :=
  conflict_iff _ _
example : tests check_a8dc95d80edd_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第二十九条（节选）　受警告、记过、记大过、降级处分的，处理机关应当报省人大常委会备案。
分句条件义务
-/
def check_810702b3ed5d_29 : Branch := ⟨.d, "受警告、记过、记大过、降级处分的", "处理机关", "报省人大常委会备案", ""⟩
theorem rule_810702b3ed5d_29 (e) :
    evaluate check_810702b3ed5d_29 e = .opposed ↔ Violated check_810702b3ed5d_29 e :=
  conflict_iff _ _
example : tests check_810702b3ed5d_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省人民代表大会常务委员会关于加强对法律法规执行情况检查监督的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f97d7e3a39
原文节选
第十六条（节选）　在执法检查监督中发现设立在本行政区域内负有执法责任而又不属于本级人民政府管理的国家机关和有关组织存在问题的，省人大常委会应当向其上级主管部门通报情况，提出处理建议。
分句条件义务
-/
def check_7567bd1001b7_16 : Branch := ⟨.d, "在执法检查监督中发现设立在本行政区域内负有执法责任而又不属于本级人民政府管理的国家机关和有关组织存在问题的", "省人大常委会", "向其上级主管部门通报情况，提出处理建议", ""⟩
theorem rule_7567bd1001b7_16 (e) :
    evaluate check_7567bd1001b7_16 e = .opposed ↔ Violated check_7567bd1001b7_16 e :=
  conflict_iff _ _
example : tests check_7567bd1001b7_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc58ba49075e
原文节选
第八条（节选）　常委会组成人员在常委会会议举行前，应当就会议议题做好审议准备；
分句条件义务
-/
def check_fca926bf7974_8 : Branch := ⟨.d, "常委会组成人员在常委会会议举行前", "", "就会议议题做好审议准备", ""⟩
theorem rule_fca926bf7974_8 (e) :
    evaluate check_fca926bf7974_8 e = .opposed ↔ Violated check_fca926bf7974_8 e :=
  conflict_iff _ _
example : tests check_fca926bf7974_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188dcfcb1ee56e9
原文节选
第十五条（节选）　因健康或者其他特殊原因不能出席常务委员会会议的，应当提前通过常务委员会办公厅书面向常务委员会主任或者主持日常工作的副主任请假。
分句条件义务
-/
def check_4a0f2003a56d_15 : Branch := ⟨.d, "因健康或者其他特殊原因不能出席常务委员会会议的", "", "提前通过常务委员会办公厅书面向常务委员会主任或者主持日常工作的副主任请假", ""⟩
theorem rule_4a0f2003a56d_15 (e) :
    evaluate check_4a0f2003a56d_15 e = .opposed ↔ Violated check_4a0f2003a56d_15 e :=
  conflict_iff _ _
example : tests check_4a0f2003a56d_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第五十六条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_5c39907991c8_56 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_5c39907991c8_56 (e) :
    evaluate check_5c39907991c8_56 e = .opposed ↔ Violated check_5c39907991c8_56 e :=
  conflict_iff _ _
example : tests check_5c39907991c8_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第三十一条（节选）　确因城市建设需要拆除的，拆除单位必须报经县级以上地方人民政府人民防空主管部门批准，并承担相应的拆除和重建经费。
条件下的两项义务
-/
def check_2dcc2e042df1_31 : Branch := ⟨.dd, "确因城市建设需要拆除的", "拆除单位", "报经县级以上地方人民政府人民防空主管部门批准", "承担相应的拆除和重建经费"⟩
theorem rule_2dcc2e042df1_31 (e) :
    evaluate check_2dcc2e042df1_31 e = .opposed ↔ Violated check_2dcc2e042df1_31 e :=
  conflict_iff _ _
example : tests check_2dcc2e042df1_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c67666e7409f3
原文节选
第十三条（节选）　行政机关应当依照法定的权限、范围、条件、程序实施行政许可，不得违法设定前置条件；
义务与禁止
-/
def check_88be323fca16_13 : Branch := ⟨.db, "", "行政机关", "依照法定的权限、范围、条件、程序实施行政许可", "违法设定前置条件"⟩
theorem rule_88be323fca16_13 (e) :
    evaluate check_88be323fca16_13 e = .opposed ↔ Violated check_88be323fca16_13 e :=
  conflict_iff _ _
example : tests check_88be323fca16_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第十六条（节选）　在集体协商期间，企业及其职工应当维护企业正常的生产、工作秩序；
分句条件义务
-/
def check_4f4d54f4ee91_16 : Branch := ⟨.d, "在集体协商期间", "企业及其职工", "维护企业正常的生产、工作秩序", ""⟩
theorem rule_4f4d54f4ee91_16 (e) :
    evaluate check_4f4d54f4ee91_16 e = .opposed ↔ Violated check_4f4d54f4ee91_16 e :=
  conflict_iff _ _
example : tests check_4f4d54f4ee91_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第二十五条（节选）　因国家利益、社会公共利益需要改变政策承诺、合同约定的，应当依照法定权限和程序进行；
分句条件义务
-/
def check_4cd3ec951b68_25 : Branch := ⟨.d, "因国家利益、社会公共利益需要改变政策承诺、合同约定的", "", "依照法定权限和程序进行", ""⟩
theorem rule_4cd3ec951b68_25 (e) :
    evaluate check_4cd3ec951b68_25 e = .opposed ↔ Violated check_4cd3ec951b68_25 e :=
  conflict_iff _ _
example : tests check_4cd3ec951b68_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804621985335d5
原文节选
第二十六条（节选）　国家机关、事业单位应当履行在招商引资、政府与社会资本合作等活动中依法签订的各类合同，不得违反合同约定拖欠市场主体的货物、工程、服务等账款。
义务与禁止
-/
def check_4cd3ec951b68_26 : Branch := ⟨.db, "", "国家机关、事业单位", "履行在招商引资、政府与社会资本合作等活动中依法签订的各类合同", "违反合同约定拖欠市场主体的货物、工程、服务等账款"⟩
theorem rule_4cd3ec951b68_26 (e) :
    evaluate check_4cd3ec951b68_26 e = .opposed ↔ Violated check_4cd3ec951b68_26 e :=
  conflict_iff _ _
example : tests check_4cd3ec951b68_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省促进散装水泥发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed909b6545b52
原文节选
第十二条（节选）　散装水泥专用汽车、混凝土搅拌运输车、混凝土泵车、预拌砂浆运输车、流动罐自装卸运输车在运行过程中，应当符合安全和环境保护的要求；
分句条件义务
-/
def check_c40d9fef15ef_12 : Branch := ⟨.d, "散装水泥专用汽车、混凝土搅拌运输车、混凝土泵车、预拌砂浆运输车、流动罐自装卸运输车在运行过程中", "", "符合安全和环境保护的要求", ""⟩
theorem rule_c40d9fef15ef_12 (e) :
    evaluate check_c40d9fef15ef_12 e = .opposed ↔ Violated check_c40d9fef15ef_12 e :=
  conflict_iff _ _
example : tests check_c40d9fef15ef_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第二十二条（节选）　因紧急事件需要出入境的，应当予以优先办理。
分句条件义务
-/
def check_52a10519b3e4_22 : Branch := ⟨.d, "因紧急事件需要出入境的", "", "予以优先办理", ""⟩
theorem rule_52a10519b3e4_22 (e) :
    evaluate check_52a10519b3e4_22 e = .opposed ↔ Violated check_52a10519b3e4_22 e :=
  conflict_iff _ _
example : tests check_52a10519b3e4_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省保障企业职工民主参与权利规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805207446c9
原文节选
第五条（节选）　制定涉及职工权益的劳动规章制度时，应当与职工代表或者工会平等协商。
分句条件义务
-/
def check_2adbb8a66a25_5 : Branch := ⟨.d, "制定涉及职工权益的劳动规章制度时", "", "与职工代表或者工会平等协商", ""⟩
theorem rule_2adbb8a66a25_5 (e) :
    evaluate check_2adbb8a66a25_5 e = .opposed ↔ Violated check_2adbb8a66a25_5 e :=
  conflict_iff _ _
example : tests check_2adbb8a66a25_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9862501804611eced351a
原文节选
第二十八条（节选）　已建成但未配建全民健身设施的，应当因地制宜予以补建。
分句条件义务
-/
def check_5c63d7728e3c_28 : Branch := ⟨.d, "已建成但未配建全民健身设施的", "", "因地制宜予以补建", ""⟩
theorem rule_5c63d7728e3c_28 (e) :
    evaluate check_5c63d7728e3c_28 e = .opposed ↔ Violated check_5c63d7728e3c_28 e :=
  conflict_iff _ _
example : tests check_5c63d7728e3c_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f979e73a34
原文节选
第二十八条（节选）　造成公路损害的，应当承担赔偿责任。
分句条件义务
-/
def check_aafcd7199ffd_28 : Branch := ⟨.d, "造成公路损害的", "", "承担赔偿责任", ""⟩
theorem rule_aafcd7199ffd_28 (e) :
    evaluate check_aafcd7199ffd_28 e = .opposed ↔ Violated check_aafcd7199ffd_28 e :=
  conflict_iff _ _
example : tests check_aafcd7199ffd_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第七条（节选）　因销售的产品质量不合格给用户造成损失的，应当依法赔偿损失。
分句条件义务
-/
def check_258f51bbffcd_7 : Branch := ⟨.d, "因销售的产品质量不合格给用户造成损失的", "", "依法赔偿损失", ""⟩
theorem rule_258f51bbffcd_7 (e) :
    evaluate check_258f51bbffcd_7 e = .opposed ↔ Violated check_258f51bbffcd_7 e :=
  conflict_iff _ _
example : tests check_258f51bbffcd_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第二十七条（节选）　抢险救灾结束后，应当根据农业机械损坏程度给予适当经济补偿。
分句条件义务
-/
def check_258f51bbffcd_27 : Branch := ⟨.d, "抢险救灾结束后", "", "根据农业机械损坏程度给予适当经济补偿", ""⟩
theorem rule_258f51bbffcd_27 (e) :
    evaluate check_258f51bbffcd_27 e = .opposed ↔ Violated check_258f51bbffcd_27 e :=
  conflict_iff _ _
example : tests check_258f51bbffcd_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第三十三条（节选）　造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_258f51bbffcd_33 : Branch := ⟨.d, "造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_258f51bbffcd_33 (e) :
    evaluate check_258f51bbffcd_33 e = .opposed ↔ Violated check_258f51bbffcd_33 e :=
  conflict_iff _ _
example : tests check_258f51bbffcd_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966639b9c174a6
原文节选
第三十四条（节选）　严重影响农业生产造成损失的，应当依法承担赔偿责任。
分句条件义务
-/
def check_258f51bbffcd_34 : Branch := ⟨.d, "严重影响农业生产造成损失的", "", "依法承担赔偿责任", ""⟩
theorem rule_258f51bbffcd_34 (e) :
    evaluate check_258f51bbffcd_34 e = .opposed ↔ Violated check_258f51bbffcd_34 e :=
  conflict_iff _ _
example : tests check_258f51bbffcd_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a046c47c8b2887
原文节选
第二十五条（节选）　严重超标的，应当责令销毁。
分句条件义务
-/
def check_c793095b1b84_25 : Branch := ⟨.d, "严重超标的", "", "责令销毁", ""⟩
theorem rule_c793095b1b84_25 (e) :
    evaluate check_c793095b1b84_25 e = .opposed ↔ Violated check_c793095b1b84_25 e :=
  conflict_iff _ _
example : tests check_c793095b1b84_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第二十三条（节选）　食用农产品生产经营者委托运输食用农产品的，应当对承运人的食品安全保障能力进行审核，并监督承运人加强运输过程管理。
条件下的两项义务
-/
def check_7638779670e2_23 : Branch := ⟨.dd, "食用农产品生产经营者委托运输食用农产品的", "", "对承运人的食品安全保障能力进行审核", "监督承运人加强运输过程管理"⟩
theorem rule_7638779670e2_23 (e) :
    evaluate check_7638779670e2_23 e = .opposed ↔ Violated check_7638779670e2_23 e :=
  conflict_iff _ _
example : tests check_7638779670e2_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第二十五条（节选）　农产品生产企业、农民专业合作社、已办理市场主体登记的家庭农场销售农产品时，应当根据质量安全控制、检测结果等开具承诺达标合格证，开具记录至少保存二年。
分句条件义务
-/
def check_7638779670e2_25 : Branch := ⟨.d, "农产品生产企业、农民专业合作社、已办理市场主体登记的家庭农场销售农产品时", "", "根据质量安全控制、检测结果等开具承诺达标合格证，开具记录至少保存二年", ""⟩
theorem rule_7638779670e2_25 (e) :
    evaluate check_7638779670e2_25 e = .opposed ↔ Violated check_7638779670e2_25 e :=
  conflict_iff _ _
example : tests check_7638779670e2_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第三十一条（节选）　农产品生产经营者通过网络交易平台销售农产品的，应当对农产品质量安全信息的真实性负责，保证其销售的农产品符合质量安全标准。
分句条件义务
-/
def check_7638779670e2_31 : Branch := ⟨.d, "农产品生产经营者通过网络交易平台销售农产品的", "", "对农产品质量安全信息的真实性负责，保证其销售的农产品符合质量安全标准", ""⟩
theorem rule_7638779670e2_31 (e) :
    evaluate check_7638779670e2_31 e = .opposed ↔ Violated check_7638779670e2_31 e :=
  conflict_iff _ _
example : tests check_7638779670e2_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019665b96ed87065
原文节选
第四十二条（节选）　有关部门接到举报后，应当依法及时处理，并为举报人保密。
条件下的两项义务
-/
def check_7638779670e2_42 : Branch := ⟨.dd, "有关部门接到举报后", "", "依法及时处理", "为举报人保密"⟩
theorem rule_7638779670e2_42 (e) :
    evaluate check_7638779670e2_42 e = .opposed ↔ Violated check_7638779670e2_42 e :=
  conflict_iff _ _
example : tests check_7638779670e2_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省华侨捐赠兴办公益事业管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287420b2320b
原文节选
第十八条（节选）　受赠人接受捐赠人的捐赠文书和捐赠财产后，应当向捐赠人出具合法有效的凭据；
分句条件义务
-/
def check_6549541c9c36_18 : Branch := ⟨.d, "受赠人接受捐赠人的捐赠文书和捐赠财产后", "", "向捐赠人出具合法有效的凭据", ""⟩
theorem rule_6549541c9c36_18 (e) :
    evaluate check_6549541c9c36_18 e = .opposed ↔ Violated check_6549541c9c36_18 e :=
  conflict_iff _ _
example : tests check_6549541c9c36_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第三十六条（节选）　已经实施开发的，应当加强保护。
分句条件义务
-/
def check_87beb5c038b7_36 : Branch := ⟨.d, "已经实施开发的", "", "加强保护", ""⟩
theorem rule_87beb5c038b7_36 (e) :
    evaluate check_87beb5c038b7_36 e = .opposed ↔ Violated check_87beb5c038b7_36 e :=
  conflict_iff _ _
example : tests check_87beb5c038b7_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省反走私综合治理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979ca0582a6bdc
原文节选
第二十六条（节选）　无法查明权利人的，应当在本级人民政府门户网站和当地主要新闻媒体上发布协助调查公告，公告期限为六十日。
分句条件义务
-/
def check_3f50f37c1f6e_26 : Branch := ⟨.d, "无法查明权利人的", "", "在本级人民政府门户网站和当地主要新闻媒体上发布协助调查公告，公告期限为六十日", ""⟩
theorem rule_3f50f37c1f6e_26 (e) :
    evaluate check_3f50f37c1f6e_26 e = .opposed ↔ Violated check_3f50f37c1f6e_26 e :=
  conflict_iff _ _
example : tests check_3f50f37c1f6e_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第二十七条（节选）　向公安机关、行业主管部门、村（居）民委员会等机关、组织举报的，相关机关、组织应当立即移送国家安全机关处理。
分句条件义务
-/
def check_d97fede34703_27 : Branch := ⟨.d, "向公安机关、行业主管部门、村（居）民委员会等机关、组织举报的", "相关机关、组织", "立即移送国家安全机关处理", ""⟩
theorem rule_d97fede34703_27 (e) :
    evaluate check_d97fede34703_27 e = .opposed ↔ Violated check_d97fede34703_27 e :=
  conflict_iff _ _
example : tests check_d97fede34703_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省台湾船舶停泊点管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016545f89fc202cf
原文节选
第八条（节选）　台湾船舶和台湾居民在停泊点发生事故或者险情的，停泊点所在地县级以上地方人民政府有关部门应当简化相关手续，并按照各自职责及时给予救援、帮助。
条件下的两项义务
-/
def check_bc1610477d42_8 : Branch := ⟨.dd, "台湾船舶和台湾居民在停泊点发生事故或者险情的", "停泊点所在地县级以上地方人民政府有关部门", "简化相关手续", "按照各自职责及时给予救援、帮助"⟩
theorem rule_bc1610477d42_8 (e) :
    evaluate check_bc1610477d42_8 e = .opposed ↔ Violated check_bc1610477d42_8 e :=
  conflict_iff _ _
example : tests check_bc1610477d42_8 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省台湾船舶停泊点管理办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016545f89fc202cf
原文节选
第十四条（节选）　台湾居民遗失《台湾居民登陆证》《台湾居民来往大陆通行证》的，应当向原发证部门报失；
分句条件义务
-/
def check_bc1610477d42_14 : Branch := ⟨.d, "台湾居民遗失《台湾居民登陆证》《台湾居民来往大陆通行证》的", "", "向原发证部门报失", ""⟩
theorem rule_bc1610477d42_14 (e) :
    evaluate check_bc1610477d42_14 e = .opposed ↔ Violated check_bc1610477d42_14 e :=
  conflict_iff _ _
example : tests check_bc1610477d42_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第四十一条（节选）　处置设施服役期满不再继续运行的，医疗废物集中处置单位应当在运行期限届满前一年分别向所在地生态环境主管部门和卫生健康主管部门报告，做好医疗废物处置衔接工作。
分句条件义务
-/
def check_6ab292aad60d_41 : Branch := ⟨.d, "处置设施服役期满不再继续运行的", "医疗废物集中处置单位", "在运行期限届满前一年分别向所在地生态环境主管部门和卫生健康主管部门报告，做好医疗废物处置衔接工作", ""⟩
theorem rule_6ab292aad60d_41 (e) :
    evaluate check_6ab292aad60d_41 e = .opposed ↔ Violated check_6ab292aad60d_41 e :=
  conflict_iff _ _
example : tests check_6ab292aad60d_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第四十八条（节选）　属于危险废物的，应当交由具有危险废物经营许可证单位或者具备条件的废铅蓄电池收集单位集中收集，不得擅自倾倒、堆放、丢弃。
条件下的义务与禁止
-/
def check_6ab292aad60d_48 : Branch := ⟨.db, "属于危险废物的", "", "交由具有危险废物经营许可证单位或者具备条件的废铅蓄电池收集单位集中收集", "擅自倾倒、堆放、丢弃"⟩
theorem rule_6ab292aad60d_48 (e) :
    evaluate check_6ab292aad60d_48 e = .opposed ↔ Violated check_6ab292aad60d_48 e :=
  conflict_iff _ _
example : tests check_6ab292aad60d_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第五十三条（节选）　县级以上地方人民政府有关部门和海关按照职责依法处理违禁品、假冒伪劣商品以及其他违法物品的，应当采取符合生态环境保护要求的方式进行资源化利用或者无害化处置；
分句条件义务
-/
def check_6ab292aad60d_53 : Branch := ⟨.d, "县级以上地方人民政府有关部门和海关按照职责依法处理违禁品、假冒伪劣商品以及其他违法物品的", "", "采取符合生态环境保护要求的方式进行资源化利用或者无害化处置", ""⟩
theorem rule_6ab292aad60d_53 (e) :
    evaluate check_6ab292aad60d_53 e = .opposed ↔ Violated check_6ab292aad60d_53 e :=
  conflict_iff _ _
example : tests check_6ab292aad60d_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省土地登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801a8f1432d
原文节选
第十七条（节选）　当事人对土地登记簿（册）的记载有异议的，登记部门应当查核原始凭证，并以有效的原始凭证为准。
条件下的两项义务
-/
def check_2e6325da2d62_17 : Branch := ⟨.dd, "当事人对土地登记簿（册）的记载有异议的", "登记部门", "查核原始凭证", "以有效的原始凭证为准"⟩
theorem rule_2e6325da2d62_17 (e) :
    evaluate check_2e6325da2d62_17 e = .opposed ↔ Violated check_2e6325da2d62_17 e :=
  conflict_iff _ _
example : tests check_2e6325da2d62_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第二十六条（节选）　非农业建设经批准使用国有农、林、牧、果、茶、渔场的土地或者征收、征用集体所有土地的，应当依照省人民政府规定的征地补偿标准，支付补偿安置费用。
分句条件义务
-/
def check_a6764ba02342_26 : Branch := ⟨.d, "非农业建设经批准使用国有农、林、牧、果、茶、渔场的土地或者征收、征用集体所有土地的", "", "依照省人民政府规定的征地补偿标准，支付补偿安置费用", ""⟩
theorem rule_a6764ba02342_26 (e) :
    evaluate check_a6764ba02342_26 e = .opposed ↔ Violated check_a6764ba02342_26 e :=
  conflict_iff _ _
example : tests check_a6764ba02342_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第二十九条（节选）　建设项目可行性研究报告、申请报告报批时，应当附具自然资源主管部门出具的建设项目用地预审与选址意见书；
分句条件义务
-/
def check_a6764ba02342_29 : Branch := ⟨.d, "建设项目可行性研究报告、申请报告报批时", "", "附具自然资源主管部门出具的建设项目用地预审与选址意见书", ""⟩
theorem rule_a6764ba02342_29 (e) :
    evaluate check_a6764ba02342_29 e = .opposed ↔ Violated check_a6764ba02342_29 e :=
  conflict_iff _ _
example : tests check_a6764ba02342_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第四十条（节选）　任何组织和个人不得破坏或者阻挠有关部门或者单位依法开展土壤污染状况调查、风险评估、风险管控和修复等活动，不得损毁、移动、侵占土壤污染状况监测设施、设备、标志、标识。
两项禁止
-/
def check_6460a94dc013_40 : Branch := ⟨.bb, "", "任何组织和个人", "破坏或者阻挠有关部门或者单位依法开展土壤污染状况调查、风险评估、风险管控和修复等活动", "损毁、移动、侵占土壤污染状况监测设施、设备、标志、标识"⟩
theorem rule_6460a94dc013_40 (e) :
    evaluate check_6460a94dc013_40 e = .opposed ↔ Violated check_6460a94dc013_40 e :=
  conflict_iff _ _
example : tests check_6460a94dc013_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第十八条（节选）　地方金融组织解散、破产或者在规定期限内未开展相关金融业务的，审批机关应当依法注销经营许可或者取消业务资质，将相关信息通报市场监督管理部门并予以公告。
分句条件义务
-/
def check_1559be5bd051_18 : Branch := ⟨.d, "地方金融组织解散、破产或者在规定期限内未开展相关金融业务的", "审批机关", "依法注销经营许可或者取消业务资质，将相关信息通报市场监督管理部门并予以公告", ""⟩
theorem rule_1559be5bd051_18 (e) :
    evaluate check_1559be5bd051_18 e = .opposed ↔ Violated check_1559be5bd051_18 e :=
  conflict_iff _ _
example : tests check_1559be5bd051_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第十八条（节选）　县级以上地方人民政府生态环境、水行政主管部门在饮用水水源发生影响供水安全的突发事件时，应当立即向当地人民政府报告，并通知有关部门和相关供水单位。
条件下的两项义务
-/
def check_0188c5294eeb_18 : Branch := ⟨.dd, "县级以上地方人民政府生态环境、水行政主管部门在饮用水水源发生影响供水安全的突发事件时", "", "立即向当地人民政府报告", "通知有关部门和相关供水单位"⟩
theorem rule_0188c5294eeb_18 (e) :
    evaluate check_0188c5294eeb_18 e = .opposed ↔ Violated check_0188c5294eeb_18 e :=
  conflict_iff _ _
example : tests check_0188c5294eeb_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第三十一条（节选）　新建、改建、扩建城乡道路时，应当将公共供水设施和公共消防用水设施纳入项目总投资，同时设计、同时建设、同时改造。
分句条件义务
-/
def check_0188c5294eeb_31 : Branch := ⟨.d, "新建、改建、扩建城乡道路时", "", "将公共供水设施和公共消防用水设施纳入项目总投资，同时设计、同时建设、同时改造", ""⟩
theorem rule_0188c5294eeb_31 (e) :
    evaluate check_0188c5294eeb_31 e = .opposed ↔ Violated check_0188c5294eeb_31 e :=
  conflict_iff _ _
example : tests check_0188c5294eeb_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第四十九条（节选）　任何单位和个人不得擅自拆除、改装、迁移、毁损、掩埋、占压城乡公共供水设施、设备，不得擅自开关公共供水闸门。
两项禁止
-/
def check_0188c5294eeb_49 : Branch := ⟨.bb, "", "任何单位和个人", "擅自拆除、改装、迁移、毁损、掩埋、占压城乡公共供水设施、设备", "擅自开关公共供水闸门"⟩
theorem rule_0188c5294eeb_49 (e) :
    evaluate check_0188c5294eeb_49 e = .opposed ↔ Violated check_0188c5294eeb_49 e :=
  conflict_iff _ _
example : tests check_0188c5294eeb_49 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第三十八条（节选）　收集、运输单位发现交付的生活垃圾不符合分类要求的，应当要求生活垃圾分类投放管理责任人改正；
分句条件义务
-/
def check_d29a035b8004_38 : Branch := ⟨.d, "收集、运输单位发现交付的生活垃圾不符合分类要求的", "", "要求生活垃圾分类投放管理责任人改正", ""⟩
theorem rule_d29a035b8004_38 (e) :
    evaluate check_d29a035b8004_38 e = .opposed ↔ Violated check_d29a035b8004_38 e :=
  conflict_iff _ _
example : tests check_d29a035b8004_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省城乡生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c2a61e6b07
原文节选
第四十一条（节选）　处置单位发现交付的生活垃圾不符合分类要求的，应当要求收集、运输单位改正；
分句条件义务
-/
def check_d29a035b8004_41 : Branch := ⟨.d, "处置单位发现交付的生活垃圾不符合分类要求的", "", "要求收集、运输单位改正", ""⟩
theorem rule_d29a035b8004_41 (e) :
    evaluate check_d29a035b8004_41 e = .opposed ↔ Violated check_d29a035b8004_41 e :=
  conflict_iff _ _
example : tests check_d29a035b8004_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第十一条（节选）　城市规划行政主管部门在核发建设工程规划许可证时，应当按第九条规定的比例核实园林绿化规划面积；
分句条件义务
-/
def check_437065f75dd8_11 : Branch := ⟨.d, "城市规划行政主管部门在核发建设工程规划许可证时", "", "按第九条规定的比例核实园林绿化规划面积", ""⟩
theorem rule_437065f75dd8_11 (e) :
    evaluate check_437065f75dd8_11 e = .opposed ↔ Violated check_437065f75dd8_11 e :=
  conflict_iff _ _
example : tests check_437065f75dd8_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省城市建设监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800aaba420c
原文节选
第十五条（节选）　城建监察人员执行公务时，必须出示省人民政府制作的《行政执法检查证》，并佩戴行政执法标志。
条件下的两项义务
-/
def check_f3cf5c86687a_15 : Branch := ⟨.dd, "城建监察人员执行公务时", "", "出示省人民政府制作的《行政执法检查证》", "佩戴行政执法标志"⟩
theorem rule_f3cf5c86687a_15 (e) :
    evaluate check_f3cf5c86687a_15 e = .opposed ↔ Violated check_f3cf5c86687a_15 e :=
  conflict_iff _ _
example : tests check_f3cf5c86687a_15 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第七条（节选）　委托代理人申请登记的，应当出具委托书。
分句条件义务
-/
def check_ce545c71258e_7 : Branch := ⟨.d, "委托代理人申请登记的", "", "出具委托书", ""⟩
theorem rule_ce545c71258e_7 (e) :
    evaluate check_ce545c71258e_7 e = .opposed ↔ Violated check_ce545c71258e_7 e :=
  conflict_iff _ _
example : tests check_ce545c71258e_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第三十五条（节选）　给房屋产权人造成损失的，登记部门应当赔偿损失。
分句条件义务
-/
def check_ce545c71258e_35 : Branch := ⟨.d, "给房屋产权人造成损失的", "登记部门", "赔偿损失", ""⟩
theorem rule_ce545c71258e_35 (e) :
    evaluate check_ce545c71258e_35 e = .opposed ↔ Violated check_ce545c71258e_35 e :=
  conflict_iff _ _
example : tests check_ce545c71258e_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第十五条（节选）　基本农田保护区划定后，县级以上地方人民政府应当与下一级人民政府签订基本农田保护责任书；
分句条件义务
-/
def check_bd5961d96c6d_15 : Branch := ⟨.d, "基本农田保护区划定后", "县级以上地方人民政府", "与下一级人民政府签订基本农田保护责任书", ""⟩
theorem rule_bd5961d96c6d_15 (e) :
    evaluate check_bd5961d96c6d_15 e = .opposed ↔ Violated check_bd5961d96c6d_15 e :=
  conflict_iff _ _
example : tests check_bd5961d96c6d_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第十九条（节选）　经国务院批准占用基本农田的，建设项目所在的设区的市、县（市、区）、乡（镇）人民政府应当根据国务院的批准文件修改土地利用总体规划，补充划入数量与质量相当的基本农田。
分句条件义务
-/
def check_bd5961d96c6d_19 : Branch := ⟨.d, "经国务院批准占用基本农田的", "建设项目所在的设区的市、县（市、区）、乡（镇）人民政府", "根据国务院的批准文件修改土地利用总体规划，补充划入数量与质量相当的基本农田", ""⟩
theorem rule_bd5961d96c6d_19 (e) :
    evaluate check_bd5961d96c6d_19 e = .opposed ↔ Violated check_bd5961d96c6d_19 e :=
  conflict_iff _ _
example : tests check_bd5961d96c6d_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第二十四条（节选）　发现纠纷有可能激化的，应当及时采取预防措施。
分句条件义务
-/
def check_9f21feb486e4_24 : Branch := ⟨.d, "发现纠纷有可能激化的", "", "及时采取预防措施", ""⟩
theorem rule_9f21feb486e4_24 (e) :
    evaluate check_9f21feb486e4_24 e = .opposed ↔ Violated check_9f21feb486e4_24 e :=
  conflict_iff _ _
example : tests check_9f21feb486e4_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第三十六条（节选）　调解不成的，应当引导当事人通过其他途径解决纠纷。
分句条件义务
-/
def check_9f21feb486e4_36 : Branch := ⟨.d, "调解不成的", "", "引导当事人通过其他途径解决纠纷", ""⟩
theorem rule_9f21feb486e4_36 (e) :
    evaluate check_9f21feb486e4_36 e = .opposed ↔ Violated check_9f21feb486e4_36 e :=
  conflict_iff _ _
example : tests check_9f21feb486e4_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第五十五条（节选）　当事人在纠纷解决过程中符合法律援助条件的，法律援助机构应当依法提供援助；
分句条件义务
-/
def check_9f21feb486e4_55 : Branch := ⟨.d, "当事人在纠纷解决过程中符合法律援助条件的", "法律援助机构", "依法提供援助", ""⟩
theorem rule_9f21feb486e4_55 (e) :
    evaluate check_9f21feb486e4_55 e = .opposed ↔ Violated check_9f21feb486e4_55 e :=
  conflict_iff _ _
example : tests check_9f21feb486e4_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第十一条（节选）　已达到国家大气环境质量标准的，设区的市、县（市、区）人民政府应当按照国家和本省大气污染防治目标要求，编制并实施大气环境质量持续改善计划。
分句条件义务
-/
def check_451fcd34a361_11 : Branch := ⟨.d, "已达到国家大气环境质量标准的", "设区的市、县（市、区）人民政府", "按照国家和本省大气污染防治目标要求，编制并实施大气环境质量持续改善计划", ""⟩
theorem rule_451fcd34a361_11 (e) :
    evaluate check_451fcd34a361_11 e = .opposed ↔ Violated check_451fcd34a361_11 e :=
  conflict_iff _ _
example : tests check_451fcd34a361_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第十七条（节选）　县级以上地方人民政府每年在向本级人民代表大会或者其常务委员会报告环境质量状况和环境保护目标完成情况时，应当报告大气环境质量达标或改善情况，并向社会公开。
条件下的两项义务
-/
def check_451fcd34a361_17 : Branch := ⟨.dd, "县级以上地方人民政府每年在向本级人民代表大会或者其常务委员会报告环境质量状况和环境保护目标完成情况时", "", "报告大气环境质量达标或改善情况", "向社会公开"⟩
theorem rule_451fcd34a361_17 (e) :
    evaluate check_451fcd34a361_17 e = .opposed ↔ Violated check_451fcd34a361_17 e :=
  conflict_iff _ _
example : tests check_451fcd34a361_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第二十八条（节选）　有关部门接到举报、投诉后，应当依法及时处理，并将结果告知举报、投诉人。
条件下的两项义务
-/
def check_451fcd34a361_28 : Branch := ⟨.dd, "有关部门接到举报、投诉后", "", "依法及时处理", "将结果告知举报、投诉人"⟩
theorem rule_451fcd34a361_28 (e) :
    evaluate check_451fcd34a361_28 e = .opposed ↔ Violated check_451fcd34a361_28 e :=
  conflict_iff _ _
example : tests check_451fcd34a361_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第三十七条（节选）　工业生产企业排放大气污染物的，应当执行国家和本省有关排放标准；
分句条件义务
-/
def check_451fcd34a361_37 : Branch := ⟨.d, "工业生产企业排放大气污染物的", "", "执行国家和本省有关排放标准", ""⟩
theorem rule_451fcd34a361_37 (e) :
    evaluate check_451fcd34a361_37 e = .opposed ↔ Violated check_451fcd34a361_37 e :=
  conflict_iff _ _
example : tests check_451fcd34a361_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第五十条（节选）　超过三个月的，应当进行绿化、透水铺装或者遮盖。
分句条件义务
-/
def check_451fcd34a361_50 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、透水铺装或者遮盖", ""⟩
theorem rule_451fcd34a361_50 (e) :
    evaluate check_451fcd34a361_50 e = .opposed ↔ Violated check_451fcd34a361_50 e :=
  conflict_iff _ _
example : tests check_451fcd34a361_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第五十三条（节选）　采矿权人在采矿过程中以及停止开采或者关闭矿山前，应当按照规定处置矿山开采废弃物，防止扬尘污染。
分句条件义务
-/
def check_451fcd34a361_53 : Branch := ⟨.d, "采矿权人在采矿过程中以及停止开采或者关闭矿山前", "", "按照规定处置矿山开采废弃物，防止扬尘污染", ""⟩
theorem rule_451fcd34a361_53 (e) :
    evaluate check_451fcd34a361_53 e = .opposed ↔ Violated check_451fcd34a361_53 e :=
  conflict_iff _ _
example : tests check_451fcd34a361_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第五十七条（节选）　未经检验合格的，公安机关交通管理部门不得核发安全技术检验合格标志。
分句条件禁止
-/
def check_451fcd34a361_57 : Branch := ⟨.b, "未经检验合格的", "公安机关交通管理部门", "核发安全技术检验合格标志", ""⟩
theorem rule_451fcd34a361_57 (e) :
    evaluate check_451fcd34a361_57 e = .opposed ↔ Violated check_451fcd34a361_57 e :=
  conflict_iff _ _
example : tests check_451fcd34a361_57 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第六十条（节选）　超过排放标准的，应当进行维修；
分句条件义务
-/
def check_451fcd34a361_60 : Branch := ⟨.d, "超过排放标准的", "", "进行维修", ""⟩
theorem rule_451fcd34a361_60 (e) :
    evaluate check_451fcd34a361_60 e = .opposed ↔ Violated check_451fcd34a361_60 e :=
  conflict_iff _ _
example : tests check_451fcd34a361_60 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第七十一条（节选）　大气污染突发环境事件应急处置工作结束后，有关地方人民政府应当立即组织评估事件造成的环境影响和损失，并及时将评估结果向社会公布。
条件下的两项义务
-/
def check_451fcd34a361_71 : Branch := ⟨.dd, "大气污染突发环境事件应急处置工作结束后", "有关地方人民政府", "立即组织评估事件造成的环境影响和损失", "及时将评估结果向社会公布"⟩
theorem rule_451fcd34a361_71 (e) :
    evaluate check_451fcd34a361_71 e = .opposed ↔ Violated check_451fcd34a361_71 e :=
  conflict_iff _ _
example : tests check_451fcd34a361_71 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181615df5880a38
原文节选
第十八条（节选）　对不符合享受失业保险待遇条件的，应当书面告知并退回有关材料。
分句条件义务
-/
def check_0bf2f3cfdc27_18 : Branch := ⟨.d, "对不符合享受失业保险待遇条件的", "", "书面告知并退回有关材料", ""⟩
theorem rule_0bf2f3cfdc27_18 (e) :
    evaluate check_0bf2f3cfdc27_18 e = .opposed ↔ Violated check_0bf2f3cfdc27_18 e :=
  conflict_iff _ _
example : tests check_0bf2f3cfdc27_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第十八条（节选）　在处理女职工性骚扰投诉时，应当依法保护女职工的个人隐私。
分句条件义务
-/
def check_6c1afcf18f76_18 : Branch := ⟨.d, "在处理女职工性骚扰投诉时", "", "依法保护女职工的个人隐私", ""⟩
theorem rule_6c1afcf18f76_18 (e) :
    evaluate check_6c1afcf18f76_18 e = .opposed ↔ Violated check_6c1afcf18f76_18 e :=
  conflict_iff _ _
example : tests check_6c1afcf18f76_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第二十一条（节选）　对女职工合法权益造成损害的，用人单位应当依法赔偿。
分句条件义务
-/
def check_6c1afcf18f76_21 : Branch := ⟨.d, "对女职工合法权益造成损害的", "用人单位", "依法赔偿", ""⟩
theorem rule_6c1afcf18f76_21 (e) :
    evaluate check_6c1afcf18f76_21 e = .opposed ↔ Violated check_6c1afcf18f76_21 e :=
  conflict_iff _ _
example : tests check_6c1afcf18f76_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第十六条（节选）　村（居）民委员会组织制定或者修改村规民约、居民公约等以及协商议事活动时，应当组织妇女参与；
分句条件义务
-/
def check_6b6067f62677_16 : Branch := ⟨.d, "村（居）民委员会组织制定或者修改村规民约、居民公约等以及协商议事活动时", "", "组织妇女参与", ""⟩
theorem rule_6b6067f62677_16 (e) :
    evaluate check_6b6067f62677_16 e = .opposed ↔ Violated check_6b6067f62677_16 e :=
  conflict_iff _ _
example : tests check_6b6067f62677_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第二十二条（节选）　密切接触女性未成年人的单位在招聘和管理工作人员时，应当依法向公安机关、人民检察院查询应聘者、在职者是否具有性侵害、虐待、拐卖、暴力伤害等违法犯罪记录；
分句条件义务
-/
def check_6b6067f62677_22 : Branch := ⟨.d, "密切接触女性未成年人的单位在招聘和管理工作人员时", "", "依法向公安机关、人民检察院查询应聘者、在职者是否具有性侵害、虐待、拐卖、暴力伤害等违法犯罪记录", ""⟩
theorem rule_6b6067f62677_22 (e) :
    evaluate check_6b6067f62677_22 e = .opposed ↔ Violated check_6b6067f62677_22 e :=
  conflict_iff _ _
example : tests check_6b6067f62677_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第二十九条（节选）　导致延缓入学或者休学的情形消失的，应当及时入学或者复学。
分句条件义务
-/
def check_6b6067f62677_29 : Branch := ⟨.d, "导致延缓入学或者休学的情形消失的", "", "及时入学或者复学", ""⟩
theorem rule_6b6067f62677_29 (e) :
    evaluate check_6b6067f62677_29 e = .opposed ↔ Violated check_6b6067f62677_29 e :=
  conflict_iff _ _
example : tests check_6b6067f62677_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f08997f453e1b
原文节选
第五十三条（节选）　有关部门接到控告或者检举后，应当依法及时处理，并为控告人、检举人保密。
条件下的两项义务
-/
def check_6b6067f62677_53 : Branch := ⟨.dd, "有关部门接到控告或者检举后", "", "依法及时处理", "为控告人、检举人保密"⟩
theorem rule_6b6067f62677_53 (e) :
    evaluate check_6b6067f62677_53 e = .opposed ↔ Violated check_6b6067f62677_53 e :=
  conflict_iff _ _
example : tests check_6b6067f62677_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第十三条（节选）　教职工应当遵守学校安全管理规定，不得有侮辱、体罚或者变相体罚学生等侵害学生合法权益的行为。
义务与禁止
-/
def check_b5496b09eb24_13 : Branch := ⟨.db, "", "教职工", "遵守学校安全管理规定", "有侮辱、体罚或者变相体罚学生等侵害学生合法权益的行为"⟩
theorem rule_b5496b09eb24_13 (e) :
    evaluate check_b5496b09eb24_13 e = .opposed ↔ Violated check_b5496b09eb24_13 e :=
  conflict_iff _ _
example : tests check_b5496b09eb24_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第三十五条（节选）　对擅自设置上述场所或者租赁手机、电子游戏设备的，县级以上地方人民政府文化和旅游、公安、市场监督管理等有关行政部门应当依法予以查处。
分句条件义务
-/
def check_b5496b09eb24_35 : Branch := ⟨.d, "对擅自设置上述场所或者租赁手机、电子游戏设备的", "县级以上地方人民政府文化和旅游、公安、市场监督管理等有关行政部门", "依法予以查处", ""⟩
theorem rule_b5496b09eb24_35 (e) :
    evaluate check_b5496b09eb24_35 e = .opposed ↔ Violated check_b5496b09eb24_35 e :=
  conflict_iff _ _
example : tests check_b5496b09eb24_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第三十九条（节选）　涉及违反治安管理或者涉嫌犯罪的，应当及时向公安机关、学校主管部门报告，并配合相关部门依法处理。
条件下的两项义务
-/
def check_b5496b09eb24_39 : Branch := ⟨.dd, "涉及违反治安管理或者涉嫌犯罪的", "", "及时向公安机关、学校主管部门报告", "配合相关部门依法处理"⟩
theorem rule_b5496b09eb24_39 (e) :
    evaluate check_b5496b09eb24_39 e = .opposed ↔ Violated check_b5496b09eb24_39 e :=
  conflict_iff _ _
example : tests check_b5496b09eb24_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第十五条（节选）　从业人员不满一百人的，应当配备一名以上专职安全生产管理人员。
分句条件义务
-/
def check_9fd29a9da5cc_15 : Branch := ⟨.d, "从业人员不满一百人的", "", "配备一名以上专职安全生产管理人员", ""⟩
theorem rule_9fd29a9da5cc_15 (e) :
    evaluate check_9fd29a9da5cc_15 e = .opposed ↔ Violated check_9fd29a9da5cc_15 e :=
  conflict_iff _ _
example : tests check_9fd29a9da5cc_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第十九条（节选）　用于生产、储存、装卸危险物品的建设项目和矿山、金属冶炼建设项目竣工投入生产或者使用前，建设单位应当按照规定组织安全设施验收，并形成书面验收报告备查；
条件下的两项义务
-/
def check_9fd29a9da5cc_19 : Branch := ⟨.dd, "用于生产、储存、装卸危险物品的建设项目和矿山、金属冶炼建设项目竣工投入生产或者使用前", "建设单位", "按照规定组织安全设施验收", "形成书面验收报告备查"⟩
theorem rule_9fd29a9da5cc_19 (e) :
    evaluate check_9fd29a9da5cc_19 e = .opposed ↔ Violated check_9fd29a9da5cc_19 e :=
  conflict_iff _ _
example : tests check_9fd29a9da5cc_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第三十条（节选）　在城镇人口密集区从事易燃易爆物品、危险化学品经营的，应当按照相关法律、法规规定，采取必要的安全保障措施。
分句条件义务
-/
def check_9fd29a9da5cc_30 : Branch := ⟨.d, "在城镇人口密集区从事易燃易爆物品、危险化学品经营的", "", "按照相关法律、法规规定，采取必要的安全保障措施", ""⟩
theorem rule_9fd29a9da5cc_30 (e) :
    evaluate check_9fd29a9da5cc_30 e = .opposed ↔ Violated check_9fd29a9da5cc_30 e :=
  conflict_iff _ _
example : tests check_9fd29a9da5cc_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第六十二条（节选）　事故发生单位在不同行政区域的，应当依法通知其所在地人民政府派员参加。
分句条件义务
-/
def check_9fd29a9da5cc_62 : Branch := ⟨.d, "事故发生单位在不同行政区域的", "", "依法通知其所在地人民政府派员参加", ""⟩
theorem rule_9fd29a9da5cc_62 (e) :
    evaluate check_9fd29a9da5cc_62 e = .opposed ↔ Violated check_9fd29a9da5cc_62 e :=
  conflict_iff _ _
example : tests check_9fd29a9da5cc_62 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第三条（节选）　任何组织和个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下简称信教公民）或者不信仰宗教的公民（以下简称不信教公民）。
两项禁止
-/
def check_ac423f2b220e_3 : Branch := ⟨.bb, "", "任何组织和个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民（以下简称信教公民）或者不信仰宗教的公民（以下简称不信教公民）"⟩
theorem rule_ac423f2b220e_3 (e) :
    evaluate check_ac423f2b220e_3 e = .opposed ↔ Violated check_ac423f2b220e_3 e :=
  conflict_iff _ _
example : tests check_ac423f2b220e_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第三十二条（节选）　提供经营性餐饮服务和食品销售服务的，应当依法办理营业执照和食品经营许可证，并符合食品安全相关法律、法规要求和国家食品安全标准。
条件下的两项义务
-/
def check_ac423f2b220e_32 : Branch := ⟨.dd, "提供经营性餐饮服务和食品销售服务的", "", "依法办理营业执照和食品经营许可证", "符合食品安全相关法律、法规要求和国家食品安全标准"⟩
theorem rule_ac423f2b220e_32 (e) :
    evaluate check_ac423f2b220e_32 e = .opposed ↔ Violated check_ac423f2b220e_32 e :=
  conflict_iff _ _
example : tests check_ac423f2b220e_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第十二条（节选）　清查中发现账簿记录与实物、款项不符的，应当及时查明原因，并根据国家统一的会计制度的规定进行相应的会计处理。
条件下的两项义务
-/
def check_f07590512103_12 : Branch := ⟨.dd, "清查中发现账簿记录与实物、款项不符的", "", "及时查明原因", "根据国家统一的会计制度的规定进行相应的会计处理"⟩
theorem rule_f07590512103_12 (e) :
    evaluate check_f07590512103_12 e = .opposed ↔ Violated check_f07590512103_12 e :=
  conflict_iff _ _
example : tests check_f07590512103_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省实施《中华人民共和国会计法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460d7c5f1f70
原文节选
第十八条（节选）　各单位应当依法如实提供会计凭证、会计账簿、财务会计报告和其他会计资料以及有关情况，不得拒绝、隐匿、谎报。
义务与禁止
-/
def check_f07590512103_18 : Branch := ⟨.db, "", "各单位", "依法如实提供会计凭证、会计账簿、财务会计报告和其他会计资料以及有关情况", "拒绝、隐匿、谎报"⟩
theorem rule_f07590512103_18 (e) :
    evaluate check_f07590512103_18 e = .opposed ↔ Violated check_f07590512103_18 e :=
  conflict_iff _ _
example : tests check_f07590512103_18 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第二十四条（节选）　因特殊原因不能与代表见面的，应当委托其他负责人员参加，并说明情况。
条件下的两项义务
-/
def check_79188b42c64e_24 : Branch := ⟨.dd, "因特殊原因不能与代表见面的", "", "委托其他负责人员参加", "说明情况"⟩
theorem rule_79188b42c64e_24 (e) :
    evaluate check_79188b42c64e_24 e = .opposed ↔ Violated check_79188b42c64e_24 e :=
  conflict_iff _ _
example : tests check_79188b42c64e_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第三十四条（节选）　组织代表跨原选举单位开展活动的，应当报本级人民代表大会常务委员会同意。
分句条件义务
-/
def check_79188b42c64e_34 : Branch := ⟨.d, "组织代表跨原选举单位开展活动的", "", "报本级人民代表大会常务委员会同意", ""⟩
theorem rule_79188b42c64e_34 (e) :
    evaluate check_79188b42c64e_34 e = .opposed ↔ Violated check_79188b42c64e_34 e :=
  conflict_iff _ _
example : tests check_79188b42c64e_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801bc834340
原文节选
第十条（节选）　县级以下农业技术推广机构开展技术指导与提供农业生产资料相结合等多种形式经营服务的，应当经县级农业技术推广行政部门批准，并向当地工商行政管理部门申请办理营业执照。
条件下的两项义务
-/
def check_80597f834cfb_10 : Branch := ⟨.dd, "县级以下农业技术推广机构开展技术指导与提供农业生产资料相结合等多种形式经营服务的", "", "经县级农业技术推广行政部门批准", "向当地工商行政管理部门申请办理营业执照"⟩
theorem rule_80597f834cfb_10 (e) :
    evaluate check_80597f834cfb_10 e = .opposed ↔ Violated check_80597f834cfb_10 e :=
  conflict_iff _ _
example : tests check_80597f834cfb_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17cc0a14c3b39
原文节选
第二十五条（节选）　国民经济和社会发展年度计划、预算需要作部分调整的，县级以上地方人民政府应当依照本级人民代表大会常务委员会规定的时间，将调整方案提请本级人民代表大会常务委员会审查和批准。
分句条件义务
-/
def check_0b08bedcdc43_25 : Branch := ⟨.d, "国民经济和社会发展年度计划、预算需要作部分调整的", "县级以上地方人民政府", "依照本级人民代表大会常务委员会规定的时间，将调整方案提请本级人民代表大会常务委员会审查和批准", ""⟩
theorem rule_0b08bedcdc43_25 (e) :
    evaluate check_0b08bedcdc43_25 e = .opposed ↔ Violated check_0b08bedcdc43_25 e :=
  conflict_iff _ _
example : tests check_0b08bedcdc43_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第十四条（节选）　城市、县人民政府在审批城乡规划主管部门组织编制的专项规划时，应当征求其他有关部门的意见；
分句条件义务
-/
def check_8bb9819fece5_14 : Branch := ⟨.d, "城市、县人民政府在审批城乡规划主管部门组织编制的专项规划时", "", "征求其他有关部门的意见", ""⟩
theorem rule_8bb9819fece5_14 (e) :
    evaluate check_8bb9819fece5_14 e = .opposed ↔ Violated check_8bb9819fece5_14 e :=
  conflict_iff _ _
example : tests check_8bb9819fece5_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第四十条（节选）　在乡、村庄规划区内使用国有土地进行工程建设的，应当按照城市、镇规划区内国有土地工程建设规划许可的程序，依据乡、村庄规划或者专项规划办理规划许可手续。
分句条件义务
-/
def check_8bb9819fece5_40 : Branch := ⟨.d, "在乡、村庄规划区内使用国有土地进行工程建设的", "", "按照城市、镇规划区内国有土地工程建设规划许可的程序，依据乡、村庄规划或者专项规划办理规划许可手续", ""⟩
theorem rule_8bb9819fece5_40 (e) :
    evaluate check_8bb9819fece5_40 e = .opposed ↔ Violated check_8bb9819fece5_40 e :=
  conflict_iff _ _
example : tests check_8bb9819fece5_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第五十条（节选）　修改省域城镇体系规划、城市总体规划、镇总体规划、乡规划前，组织编制机关应当对原规划的实施情况进行评估，并向原审批机关报告。
条件下的两项义务
-/
def check_8bb9819fece5_50 : Branch := ⟨.dd, "修改省域城镇体系规划、城市总体规划、镇总体规划、乡规划前", "组织编制机关", "对原规划的实施情况进行评估", "向原审批机关报告"⟩
theorem rule_8bb9819fece5_50 (e) :
    evaluate check_8bb9819fece5_50 e = .opposed ↔ Violated check_8bb9819fece5_50 e :=
  conflict_iff _ _
example : tests check_8bb9819fece5_50 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第五十九条（节选）　在乡、村庄规划区内的，镇、乡人民政府应当依法查处；
分句条件义务
-/
def check_8bb9819fece5_59 : Branch := ⟨.d, "在乡、村庄规划区内的", "镇、乡人民政府", "依法查处", ""⟩
theorem rule_8bb9819fece5_59 (e) :
    evaluate check_8bb9819fece5_59 e = .opposed ↔ Violated check_8bb9819fece5_59 e :=
  conflict_iff _ _
example : tests check_8bb9819fece5_59 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第三条（节选）　村民委员会建制需要调整的，应当根据乡村振兴和城乡融合发展的需要，充分尊重群众意愿并依法办理。
分句条件义务
-/
def check_e013f4ca8f2e_3 : Branch := ⟨.d, "村民委员会建制需要调整的", "", "根据乡村振兴和城乡融合发展的需要，充分尊重群众意愿并依法办理", ""⟩
theorem rule_e013f4ca8f2e_3 (e) :
    evaluate check_e013f4ca8f2e_3 e = .opposed ↔ Violated check_e013f4ca8f2e_3 e :=
  conflict_iff _ _
example : tests check_e013f4ca8f2e_3 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第二十七条（节选）　经查证确有违法行为的，有关人员应当依法承担责任。
分句条件义务
-/
def check_e013f4ca8f2e_27 : Branch := ⟨.d, "经查证确有违法行为的", "有关人员", "依法承担责任", ""⟩
theorem rule_e013f4ca8f2e_27 (e) :
    evaluate check_e013f4ca8f2e_27 e = .opposed ↔ Violated check_e013f4ca8f2e_27 e :=
  conflict_iff _ _
example : tests check_e013f4ca8f2e_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第二十一条（节选）　经营者提供可能危及人身、财产安全的商品或者服务的，应当在销售或者服务前，向消费者说明正确使用商品、接受服务的方法以及防止危害发生的办法。
分句条件义务
-/
def check_daa5c4dc28a9_21 : Branch := ⟨.d, "经营者提供可能危及人身、财产安全的商品或者服务的", "", "在销售或者服务前，向消费者说明正确使用商品、接受服务的方法以及防止危害发生的办法", ""⟩
theorem rule_daa5c4dc28a9_21 (e) :
    evaluate check_daa5c4dc28a9_21 e = .opposed ↔ Violated check_daa5c4dc28a9_21 e :=
  conflict_iff _ _
example : tests check_daa5c4dc28a9_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第二十四条（节选）　不能即时出具的，应当按照与消费者约定的时间、地点送交消费者，消费者由此产生的合理费用由经营者承担。
分句条件义务
-/
def check_daa5c4dc28a9_24 : Branch := ⟨.d, "不能即时出具的", "", "按照与消费者约定的时间、地点送交消费者，消费者由此产生的合理费用由经营者承担", ""⟩
theorem rule_daa5c4dc28a9_24 (e) :
    evaluate check_daa5c4dc28a9_24 e = .opposed ↔ Violated check_daa5c4dc28a9_24 e :=
  conflict_iff _ _
example : tests check_daa5c4dc28a9_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第二十九条（节选）　经营者以邮购、电视（电话）、互联网等方式销售商品的，应当保证商品的外观、质量及性能等与广告宣传相一致，并按照与消费者承诺的时限提供商品。
条件下的两项义务
-/
def check_daa5c4dc28a9_29 : Branch := ⟨.dd, "经营者以邮购、电视（电话）、互联网等方式销售商品的", "", "保证商品的外观、质量及性能等与广告宣传相一致", "按照与消费者承诺的时限提供商品"⟩
theorem rule_daa5c4dc28a9_29 (e) :
    evaluate check_daa5c4dc28a9_29 e = .opposed ↔ Violated check_daa5c4dc28a9_29 e :=
  conflict_iff _ _
example : tests check_daa5c4dc28a9_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第十二条（节选）　单位和个人使用养殖规划确定用于养殖业的海域和全民所有的内陆水域从事养殖生产的，应当依法取得养殖证，并按照养殖证核定的内容进行生产。
条件下的两项义务
-/
def check_8324ad2d5752_12 : Branch := ⟨.dd, "单位和个人使用养殖规划确定用于养殖业的海域和全民所有的内陆水域从事养殖生产的", "", "依法取得养殖证", "按照养殖证核定的内容进行生产"⟩
theorem rule_8324ad2d5752_12 (e) :
    evaluate check_8324ad2d5752_12 e = .opposed ↔ Violated check_8324ad2d5752_12 e :=
  conflict_iff _ _
example : tests check_8324ad2d5752_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第四十条（节选）　任何单位和个人不得向无渔业船名、无船籍港、无相应渔业船舶证书从事捕捞作业及其辅助活动的船舶和禁渔期内违禁作业的渔船供油、供冰，不得代冻、收购、销售、运输非法捕捞的渔获物。
两项禁止
-/
def check_8324ad2d5752_40 : Branch := ⟨.bb, "", "任何单位和个人", "向无渔业船名、无船籍港、无相应渔业船舶证书从事捕捞作业及其辅助活动的船舶和禁渔期内违禁作业的渔船供油、供冰", "代冻、收购、销售、运输非法捕捞的渔获物"⟩
theorem rule_8324ad2d5752_40 (e) :
    evaluate check_8324ad2d5752_40 e = .opposed ↔ Violated check_8324ad2d5752_40 e :=
  conflict_iff _ _
example : tests check_8324ad2d5752_40 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第四十三条（节选）　对渔业资源及渔业生态环境有严重影响的，建设单位应当建造过鱼设施或者采取其他补救措施。
分句条件义务
-/
def check_8324ad2d5752_43 : Branch := ⟨.d, "对渔业资源及渔业生态环境有严重影响的", "建设单位", "建造过鱼设施或者采取其他补救措施", ""⟩
theorem rule_8324ad2d5752_43 (e) :
    evaluate check_8324ad2d5752_43 e = .opposed ↔ Violated check_8324ad2d5752_43 e :=
  conflict_iff _ _
example : tests check_8324ad2d5752_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第二十六条（节选）　验收不合格的，不得交付使用。
分句条件禁止
-/
def check_cfc84faa2a5f_26 : Branch := ⟨.b, "验收不合格的", "", "交付使用", ""⟩
theorem rule_cfc84faa2a5f_26 (e) :
    evaluate check_cfc84faa2a5f_26 e = .opposed ↔ Violated check_cfc84faa2a5f_26 e :=
  conflict_iff _ _
example : tests check_cfc84faa2a5f_26 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第十三条（节选）　民族补助款任何单位和个人不得扣减、挪用、截留，不得替代正常经费。
两项禁止
-/
def check_1c6b2fd5b196_13 : Branch := ⟨.bb, "", "民族补助款任何单位和个人", "扣减、挪用、截留", "替代正常经费"⟩
theorem rule_1c6b2fd5b196_13 (e) :
    evaluate check_1c6b2fd5b196_13 e = .opposed ↔ Violated check_1c6b2fd5b196_13 e :=
  conflict_iff _ _
example : tests check_1c6b2fd5b196_13 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128052fd346d3
原文节选
第十四条（节选）　在每年编制财政预算时，应当安排一定的财力用于扶持民族乡发展经济和社会事业；
分句条件义务
-/
def check_1c6b2fd5b196_14 : Branch := ⟨.d, "在每年编制财政预算时", "", "安排一定的财力用于扶持民族乡发展经济和社会事业", ""⟩
theorem rule_1c6b2fd5b196_14 (e) :
    evaluate check_1c6b2fd5b196_14 e = .opposed ↔ Violated check_1c6b2fd5b196_14 e :=
  conflict_iff _ _
example : tests check_1c6b2fd5b196_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第三十一条（节选）　属局部选举无效的，应当就无效环节局部纠正；
分句条件义务
-/
def check_0e1c11fbaba7_31 : Branch := ⟨.d, "属局部选举无效的", "", "就无效环节局部纠正", ""⟩
theorem rule_0e1c11fbaba7_31 (e) :
    evaluate check_0e1c11fbaba7_31 e = .opposed ↔ Violated check_0e1c11fbaba7_31 e :=
  conflict_iff _ _
example : tests check_0e1c11fbaba7_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第十七条（节选）　用人单位应当为工会劳动法律监督员依法履职提供必要的条件，不得通过扣减工资福利、降低职级、免除职务、解除劳动合同等方式对工会劳动法律监督员进行打击报复。
义务与禁止
-/
def check_65c6174df4a3_17 : Branch := ⟨.db, "", "用人单位", "为工会劳动法律监督员依法履职提供必要的条件", "通过扣减工资福利、降低职级、免除职务、解除劳动合同等方式对工会劳动法律监督员进行打击报复"⟩
theorem rule_65c6174df4a3_17 (e) :
    evaluate check_65c6174df4a3_17 e = .opposed ↔ Violated check_65c6174df4a3_17 e :=
  conflict_iff _ _
example : tests check_65c6174df4a3_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《福建省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f7ec572f7
原文节选
第二十二条（节选）　工会劳动法律监督委员会进行调查时，应当听取用人单位和职工的意见；
分句条件义务
-/
def check_65c6174df4a3_22 : Branch := ⟨.d, "工会劳动法律监督委员会进行调查时", "", "听取用人单位和职工的意见", ""⟩
theorem rule_65c6174df4a3_22 (e) :
    evaluate check_65c6174df4a3_22 e = .opposed ↔ Violated check_65c6174df4a3_22 e :=
  conflict_iff _ _
example : tests check_65c6174df4a3_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第五十一条（节选）　法律法规没有规定的，平安建设主管机构或者相关主管部门应当予以通报，并责令限期整改。
条件下的两项义务
-/
def check_55dd285e32aa_51 : Branch := ⟨.dd, "法律法规没有规定的", "平安建设主管机构或者相关主管部门", "予以通报", "责令限期整改"⟩
theorem rule_55dd285e32aa_51 (e) :
    evaluate check_55dd285e32aa_51 e = .opposed ↔ Violated check_55dd285e32aa_51 e :=
  conflict_iff _ _
example : tests check_55dd285e32aa_51 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文节选
第十八条（节选）　经调查核实的，应当通知有关广播电视设施管理单位，并督促其整改。
条件下的两项义务
-/
def check_568a48b678f6_18 : Branch := ⟨.dd, "经调查核实的", "", "通知有关广播电视设施管理单位", "督促其整改"⟩
theorem rule_568a48b678f6_18 (e) :
    evaluate check_568a48b678f6_18 e = .opposed ↔ Violated check_568a48b678f6_18 e :=
  conflict_iff _ _
example : tests check_568a48b678f6_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第三十四条（节选）　县级以上地方人民政府建设行政主管部门或者交通、水利等有关行政主管部门发现建设单位将不合格的建设工程按照合格建设工程验收的，应当责令建设单位停止使用，并进行整改后重新组织竣工验收。
条件下的两项义务
-/
def check_e9cdd2da3691_34 : Branch := ⟨.dd, "县级以上地方人民政府建设行政主管部门或者交通、水利等有关行政主管部门发现建设单位将不合格的建设工程按照合格建设工程验收的", "", "责令建设单位停止使用", "进行整改后重新组织竣工验收"⟩
theorem rule_e9cdd2da3691_34 (e) :
    evaluate check_e9cdd2da3691_34 e = .opposed ↔ Violated check_e9cdd2da3691_34 e :=
  conflict_iff _ _
example : tests check_e9cdd2da3691_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127feb89c3fea
原文节选
第四十三条（节选）　建设工程发生质量事故时，建设单位应当组织勘察、设计、施工、监理等单位提出处理质量事故的技术处理方案，并按照有关规定组织实施。
条件下的两项义务
-/
def check_e9cdd2da3691_43 : Branch := ⟨.dd, "建设工程发生质量事故时", "建设单位", "组织勘察、设计、施工、监理等单位提出处理质量事故的技术处理方案", "按照有关规定组织实施"⟩
theorem rule_e9cdd2da3691_43 (e) :
    evaluate check_e9cdd2da3691_43 e = .opposed ↔ Violated check_e9cdd2da3691_43 e :=
  conflict_iff _ _
example : tests check_e9cdd2da3691_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第十一条（节选）　对未办理兵役登记的，应当督促其履行登记手续，并通知兵役机关。
条件下的两项义务
-/
def check_39a786f2b6fd_11 : Branch := ⟨.dd, "对未办理兵役登记的", "", "督促其履行登记手续", "通知兵役机关"⟩
theorem rule_39a786f2b6fd_11 (e) :
    evaluate check_39a786f2b6fd_11 e = .opposed ↔ Violated check_39a786f2b6fd_11 e :=
  conflict_iff _ _
example : tests check_39a786f2b6fd_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第二十条（节选）　原是机关、团体、企业事业单位职工的，原单位应当给予办理复工、复职手续；
分句条件义务
-/
def check_39a786f2b6fd_20 : Branch := ⟨.d, "原是机关、团体、企业事业单位职工的", "原单位", "给予办理复工、复职手续", ""⟩
theorem rule_39a786f2b6fd_20 (e) :
    evaluate check_39a786f2b6fd_20 e = .opposed ↔ Violated check_39a786f2b6fd_20 e :=
  conflict_iff _ _
example : tests check_39a786f2b6fd_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第二十七条（节选）　入伍前是机关、团体、事业单位和国有企业职工的应征公民退出现役后，原单位应当给予办理复工、复职；
分句条件义务
-/
def check_39a786f2b6fd_27 : Branch := ⟨.d, "入伍前是机关、团体、事业单位和国有企业职工的应征公民退出现役后", "原单位", "给予办理复工、复职", ""⟩
theorem rule_39a786f2b6fd_27 (e) :
    evaluate check_39a786f2b6fd_27 e = .opposed ↔ Violated check_39a786f2b6fd_27 e :=
  conflict_iff _ _
example : tests check_39a786f2b6fd_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第十九条（节选）　志愿服务组织收到申请的，应当对有关信息进行核实，并及时答复。
条件下的两项义务
-/
def check_6a930fcade2b_19 : Branch := ⟨.dd, "志愿服务组织收到申请的", "", "对有关信息进行核实", "及时答复"⟩
theorem rule_6a930fcade2b_19 (e) :
    evaluate check_6a930fcade2b_19 e = .opposed ↔ Violated check_6a930fcade2b_19 e :=
  conflict_iff _ _
example : tests check_6a930fcade2b_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第三十三条（节选）　志愿者在志愿服务过程中受到意外伤害的，民政、应急管理、卫生健康等有关部门应当及时协调相关机构进行救助，并协助做好保险理赔。
条件下的两项义务
-/
def check_6a930fcade2b_33 : Branch := ⟨.dd, "志愿者在志愿服务过程中受到意外伤害的", "民政、应急管理、卫生健康等有关部门", "及时协调相关机构进行救助", "协助做好保险理赔"⟩
theorem rule_6a930fcade2b_33 (e) :
    evaluate check_6a930fcade2b_33 e = .opposed ↔ Violated check_6a930fcade2b_33 e :=
  conflict_iff _ _
example : tests check_6a930fcade2b_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第二十二条（节选）　进行房屋装饰装修的，应当按照规定告知物业服务人；
分句条件义务
-/
def check_acc8978a5a84_22 : Branch := ⟨.d, "进行房屋装饰装修的", "", "按照规定告知物业服务人", ""⟩
theorem rule_acc8978a5a84_22 (e) :
    evaluate check_acc8978a5a84_22 e = .opposed ↔ Violated check_acc8978a5a84_22 e :=
  conflict_iff _ _
example : tests check_acc8978a5a84_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第二十五条（节选）　既有房屋改造为应急建筑或者场所的，应当在改造前委托房屋安全鉴定机构对房屋安全及抗震情况进行鉴定，并根据鉴定报告进行改造和验收。
条件下的两项义务
-/
def check_acc8978a5a84_25 : Branch := ⟨.dd, "既有房屋改造为应急建筑或者场所的", "", "在改造前委托房屋安全鉴定机构对房屋安全及抗震情况进行鉴定", "根据鉴定报告进行改造和验收"⟩
theorem rule_acc8978a5a84_25 (e) :
    evaluate check_acc8978a5a84_25 e = .opposed ↔ Violated check_acc8978a5a84_25 e :=
  conflict_iff _ _
example : tests check_acc8978a5a84_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第二十七条（节选）　招标文件中提出履约保证金要求的，应当明确规定向中标人提供工程款支付担保。
分句条件义务
-/
def check_e6718b0a6d5c_27 : Branch := ⟨.d, "招标文件中提出履约保证金要求的", "", "明确规定向中标人提供工程款支付担保", ""⟩
theorem rule_e6718b0a6d5c_27 (e) :
    evaluate check_e6718b0a6d5c_27 e = .opposed ↔ Violated check_e6718b0a6d5c_27 e :=
  conflict_iff _ _
example : tests check_e6718b0a6d5c_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第七十二条（节选）　导致招标人从其他中标候选人中重新确定中标人的，应当向招标人赔偿中标差价等损失；
分句条件义务
-/
def check_e6718b0a6d5c_72 : Branch := ⟨.d, "导致招标人从其他中标候选人中重新确定中标人的", "", "向招标人赔偿中标差价等损失", ""⟩
theorem rule_e6718b0a6d5c_72 (e) :
    evaluate check_e6718b0a6d5c_72 e = .opposed ↔ Violated check_e6718b0a6d5c_72 e :=
  conflict_iff _ _
example : tests check_e6718b0a6d5c_72 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第三十条（节选）　国有企业在新招聘职工时，应当按照用工需求，安排一定名额用于招聘随军的军人配偶。
分句条件义务
-/
def check_e28281b09d7b_30 : Branch := ⟨.d, "国有企业在新招聘职工时", "", "按照用工需求，安排一定名额用于招聘随军的军人配偶", ""⟩
theorem rule_e28281b09d7b_30 (e) :
    evaluate check_e28281b09d7b_30 e = .opposed ↔ Violated check_e28281b09d7b_30 e :=
  conflict_iff _ _
example : tests check_e28281b09d7b_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第十九条（节选）　保护规划经批准公布后，必须严格执行，不得擅自修改；
条件下的义务与禁止
-/
def check_a0463a945a8f_19 : Branch := ⟨.db, "保护规划经批准公布后", "", "严格执行", "擅自修改"⟩
theorem rule_a0463a945a8f_19 (e) :
    evaluate check_a0463a945a8f_19 e = .opposed ↔ Violated check_a0463a945a8f_19 e :=
  conflict_iff _ _
example : tests check_a0463a945a8f_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第二十四条（节选）　有关部门接到举报后，应当立即处理；
分句条件义务
-/
def check_a0463a945a8f_24 : Branch := ⟨.d, "有关部门接到举报后", "", "立即处理", ""⟩
theorem rule_a0463a945a8f_24 (e) :
    evaluate check_a0463a945a8f_24 e = .opposed ↔ Violated check_a0463a945a8f_24 e :=
  conflict_iff _ _
example : tests check_a0463a945a8f_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
