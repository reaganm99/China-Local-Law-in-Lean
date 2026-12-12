import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《中国（福建）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f7b554fe4
原文节选
第四十六条（节选）　自贸试验区制定重大监管规则时，应当通过影响分析、专家论证、征求利益相关人意见以及公开征求意见等方式听取各方意见。
阶段义务
-/
def check_8238a70eabf2_46 : Clause := .duty "自贸试验区制定重大监管规则时" "" "通过影响分析、专家论证、征求利益相关人意见以及公开征求意见等方式听取各方意见"
theorem rule_8238a70eabf2_46 (f : Key → Fact) :
    evaluate check_8238a70eabf2_46 f = .opposed ↔ Opposed check_8238a70eabf2_46 f :=
  opposed_iff _ _
example : probes check_8238a70eabf2_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第五十条（节选）　医疗机构在按照规定书写和保存医疗文书时，应当为就诊的台湾地区居民提供符合台湾地区健保机构核退费用要求的医疗文书。
阶段义务
-/
def check_f566009be44a_50 : Clause := .duty "医疗机构在按照规定书写和保存医疗文书时" "" "为就诊的台湾地区居民提供符合台湾地区健保机构核退费用要求的医疗文书"
theorem rule_f566009be44a_50 (f : Key → Fact) :
    evaluate check_f566009be44a_50 f = .opposed ↔ Opposed check_f566009be44a_50 f :=
  opposed_iff _ _
example : probes check_f566009be44a_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第十六条（节选）　配套建设的居家养老服务设施经验收合格后，建设单位应当按照国有建设用地使用权出让合同等约定移交给乡（镇）人民政府、街道办事处使用。
阶段义务
-/
def check_d74f3835b931_16 : Clause := .duty "配套建设的居家养老服务设施经验收合格后" "建设单位" "按照国有建设用地使用权出让合同等约定移交给乡（镇）人民政府、街道办事处使用"
theorem rule_d74f3835b931_16 (f : Key → Fact) :
    evaluate check_d74f3835b931_16 f = .opposed ↔ Opposed check_d74f3835b931_16 f :=
  opposed_iff _ _
example : probes check_d74f3835b931_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省“福建土楼”世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b8c0f4c66
原文节选
第二十三条（节选）　省人民政府及其文物行政主管部门接到报告后，应当及时决定处理办法并负责组织实施。
阶段义务
-/
def check_1a48c0d79d73_23 : Clause := .duty "省人民政府及其文物行政主管部门接到报告后" "" "及时决定处理办法并负责组织实施"
theorem rule_1a48c0d79d73_23 (f : Key → Fact) :
    evaluate check_1a48c0d79d73_23 f = .opposed ↔ Opposed check_1a48c0d79d73_23 f :=
  opposed_iff _ _
example : probes check_1a48c0d79d73_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第八条（节选）　调解书送达双方当事人后，双方当事人应当自觉履行。
阶段义务
-/
def check_5182caef76ce_8 : Clause := .duty "调解书送达双方当事人后" "双方当事人" "自觉履行"
theorem rule_5182caef76ce_8 (f : Key → Fact) :
    evaluate check_5182caef76ce_8 f = .opposed ↔ Opposed check_5182caef76ce_8 f :=
  opposed_iff _ _
example : probes check_5182caef76ce_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省交通建设工程质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ec4235410f6
原文节选
第二十三条（节选）　隐蔽工程在隐蔽前，施工单位应当在自检合格后经监理单位检查验收。
阶段义务
-/
def check_88fe87251209_23 : Clause := .duty "隐蔽工程在隐蔽前" "施工单位" "在自检合格后经监理单位检查验收"
theorem rule_88fe87251209_23 (f : Key → Fact) :
    evaluate check_88fe87251209_23 f = .opposed ↔ Opposed check_88fe87251209_23 f :=
  opposed_iff _ _
example : probes check_88fe87251209_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第八条（节选）　律师担任省人大常委会组成人员、专门委员会成员期间，不得从事诉讼代理或者辩护业务。
阶段禁止
-/
def check_810702b3ed5d_8 : Clause := .ban "律师担任省人大常委会组成人员、专门委员会成员期间" "" "从事诉讼代理或者辩护业务"
theorem rule_810702b3ed5d_8 (f : Key → Fact) :
    evaluate check_810702b3ed5d_8 f = .opposed ↔ Opposed check_810702b3ed5d_8 f :=
  opposed_iff _ _
example : probes check_810702b3ed5d_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b01804628737a18ca
原文节选
第二十五条（节选）　任免案通过后，省人大常委会应当书面通知提名人机关。
阶段义务
-/
def check_810702b3ed5d_25 : Clause := .duty "任免案通过后" "省人大常委会" "书面通知提名人机关"
theorem rule_810702b3ed5d_25 (f : Key → Fact) :
    evaluate check_810702b3ed5d_25 f = .opposed ↔ Opposed check_810702b3ed5d_25 f :=
  opposed_iff _ _
example : probes check_810702b3ed5d_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第三十七条（节选）　财政经济委员会进行初步审查时，应当邀请省人民代表大会代表参加。
阶段义务
-/
def check_5c39907991c8_37 : Clause := .duty "财政经济委员会进行初步审查时" "" "邀请省人民代表大会代表参加"
theorem rule_5c39907991c8_37 (f : Key → Fact) :
    evaluate check_5c39907991c8_37 f = .opposed ↔ Opposed check_5c39907991c8_37 f :=
  opposed_iff _ _
example : probes check_5c39907991c8_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第十八条（节选）　建设单位在报送人民防空主管部门防护设计审核时，应当提供具有施工图审查资格的单位出具的人民防空工程施工图设计文件审查报告。
阶段义务
-/
def check_2dcc2e042df1_18 : Clause := .duty "建设单位在报送人民防空主管部门防护设计审核时" "" "提供具有施工图审查资格的单位出具的人民防空工程施工图设计文件审查报告"
theorem rule_2dcc2e042df1_18 (f : Key → Fact) :
    evaluate check_2dcc2e042df1_18 f = .opposed ↔ Opposed check_2dcc2e042df1_18 f :=
  opposed_iff _ _
example : probes check_2dcc2e042df1_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612868f925279e
原文节选
第三十二条（节选）　人民防空工程竣工验收后，建设单位应当按照有关规定悬挂人民防空工程标牌。
阶段义务
-/
def check_2dcc2e042df1_32 : Clause := .duty "人民防空工程竣工验收后" "建设单位" "按照有关规定悬挂人民防空工程标牌"
theorem rule_2dcc2e042df1_32 (f : Key → Fact) :
    evaluate check_2dcc2e042df1_32 f = .opposed ↔ Opposed check_2dcc2e042df1_32 f :=
  opposed_iff _ _
example : probes check_2dcc2e042df1_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc01233cf5
原文节选
第十七条（节选）　价格总水平基本稳定后，应当及时解除干预措施。
阶段义务
-/
def check_888be99381b8_17 : Clause := .duty "价格总水平基本稳定后" "" "及时解除干预措施"
theorem rule_888be99381b8_17 (f : Key → Fact) :
    evaluate check_888be99381b8_17 f = .opposed ↔ Opposed check_888be99381b8_17 f :=
  opposed_iff _ _
example : probes check_888be99381b8_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省传统风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa812017a2dbee0b5405c
原文节选
第二十二条（节选）　设区的市、县（市、区）人民政府实施旧城改造和乡村建设前，应当提出相关区域内传统风貌建筑的保护方案。
阶段义务
-/
def check_541ff0189d65_22 : Clause := .duty "设区的市、县（市、区）人民政府实施旧城改造和乡村建设前" "" "提出相关区域内传统风貌建筑的保护方案"
theorem rule_541ff0189d65_22 (f : Key → Fact) :
    evaluate check_541ff0189d65_22 f = .opposed ↔ Opposed check_541ff0189d65_22 f :=
  opposed_iff _ _
example : probes check_541ff0189d65_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省促进茶产业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a2dd83d712edc
原文节选
第十九条（节选）　政府及有关部门在制定茶产业发展规划和行业标准时，应当听取茶叶行业协会等各类茶业社团组织意见。
阶段义务
-/
def check_f3dcf22360fa_19 : Clause := .duty "政府及有关部门在制定茶产业发展规划和行业标准时" "" "听取茶叶行业协会等各类茶业社团组织意见"
theorem rule_f3dcf22360fa_19 (f : Key → Fact) :
    evaluate check_f3dcf22360fa_19 f = .opposed ↔ Opposed check_f3dcf22360fa_19 f :=
  opposed_iff _ _
example : probes check_f3dcf22360fa_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省保障企业职工民主参与权利规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805207446c9
原文节选
第九条（节选）　制定涉及职工权益的地方性法规、政府规章和规范性文件时，必须征求同级工会意见。
阶段义务
-/
def check_2adbb8a66a25_9 : Clause := .duty "制定涉及职工权益的地方性法规、政府规章和规范性文件时" "" "征求同级工会意见"
theorem rule_2adbb8a66a25_9 (f : Key → Fact) :
    evaluate check_2adbb8a66a25_9 f = .opposed ↔ Opposed check_2adbb8a66a25_9 f :=
  opposed_iff _ _
example : probes check_2adbb8a66a25_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第二十条（节选）　各级农民负担监督管理部门和监察、审计、司法机关接到投诉或举报后，应当及时组织力量进行查处。
阶段义务
-/
def check_0e82387f850e_20 : Clause := .duty "各级农民负担监督管理部门和监察、审计、司法机关接到投诉或举报后" "" "及时组织力量进行查处"
theorem rule_0e82387f850e_20 (f : Key → Fact) :
    evaluate check_0e82387f850e_20 f = .opposed ↔ Opposed check_0e82387f850e_20 f :=
  opposed_iff _ _
example : probes check_0e82387f850e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文节选
第十八条（节选）　城市卫生技术人员在晋升主治医师、副主任医师之前，必须到县或乡镇卫生机构工作半年至一年。
阶段义务
-/
def check_476a402fd75c_18 : Clause := .duty "城市卫生技术人员在晋升主治医师、副主任医师之前" "" "到县或乡镇卫生机构工作半年至一年"
theorem rule_476a402fd75c_18 (f : Key → Fact) :
    evaluate check_476a402fd75c_18 f = .opposed ↔ Opposed check_476a402fd75c_18 f :=
  opposed_iff _ _
example : probes check_476a402fd75c_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省华侨历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db43932325326
原文节选
第十四条（节选）　设区的市人民政府侨务主管部门收到认定申请后，应当会同同级人民政府相关部门进行审核并组织专家评审。
阶段义务
-/
def check_b7c73e090ffa_14 : Clause := .duty "设区的市人民政府侨务主管部门收到认定申请后" "" "会同同级人民政府相关部门进行审核并组织专家评审"
theorem rule_b7c73e090ffa_14 (f : Key → Fact) :
    evaluate check_b7c73e090ffa_14 f = .opposed ↔ Opposed check_b7c73e090ffa_14 f :=
  opposed_iff _ _
example : probes check_b7c73e090ffa_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ced0e4d67
原文节选
第三十一条（节选）　华侨的合法权益受到侵害时，地方各级人民政府及其有关部门、司法机关应当依法处理。
阶段义务
-/
def check_adcfa1acd905_31 : Clause := .duty "华侨的合法权益受到侵害时" "地方各级人民政府及其有关部门、司法机关" "依法处理"
theorem rule_adcfa1acd905_31 (f : Key → Fact) :
    evaluate check_adcfa1acd905_31 f = .opposed ↔ Opposed check_adcfa1acd905_31 f :=
  opposed_iff _ _
example : probes check_adcfa1acd905_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省县、乡两级人民代表大会代表直接选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768ee4463b1212
原文节选
第三十七条（节选）　选民在写票时，流动票箱的工作人员应当回避。
阶段义务
-/
def check_27c48bbf3fdd_37 : Clause := .duty "选民在写票时" "流动票箱的工作人员" "回避"
theorem rule_27c48bbf3fdd_37 (f : Key → Fact) :
    evaluate check_27c48bbf3fdd_37 f = .opposed ↔ Opposed check_27c48bbf3fdd_37 f :=
  opposed_iff _ _
example : probes check_27c48bbf3fdd_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第二十九条（节选）　自然资源部门或者乡镇人民政府办理涉及国家安全事项的建设工程规划许可证、乡村建设规划许可证时，应当及时告知申请人向国家安全机关同步申请涉及国家安全事项的建设项目许可。
阶段义务
-/
def check_d97fede34703_29 : Clause := .duty "自然资源部门或者乡镇人民政府办理涉及国家安全事项的建设工程规划许可证、乡村建设规划许可证时" "" "及时告知申请人向国家安全机关同步申请涉及国家安全事项的建设项目许可"
theorem rule_d97fede34703_29 (f : Key → Fact) :
    evaluate check_d97fede34703_29 f = .opposed ↔ Opposed check_d97fede34703_29 f :=
  opposed_iff _ _
example : probes check_d97fede34703_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省反间谍工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547b132a539e
原文节选
第三十四条（节选）　涉及国家安全事项的建设项目投入使用后，国家安全机关应当对被许可人落实安全防范措施和履行《维护国家安全事项责任书》的情况进行监督检查。
阶段义务
-/
def check_d97fede34703_34 : Clause := .duty "涉及国家安全事项的建设项目投入使用后" "国家安全机关" "对被许可人落实安全防范措施和履行《维护国家安全事项责任书》的情况进行监督检查"
theorem rule_d97fede34703_34 (f : Key → Fact) :
    evaluate check_d97fede34703_34 f = .opposed ↔ Opposed check_d97fede34703_34 f :=
  opposed_iff _ _
example : probes check_d97fede34703_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第二十条（节选）　县级以上地方人民政府有关部门在对列入目录的建设项目审批、核准和重要产品设计定型时，应当按照规定征求军事机关的意见。
阶段义务
-/
def check_d3a595e3c30e_20 : Clause := .duty "县级以上地方人民政府有关部门在对列入目录的建设项目审批、核准和重要产品设计定型时" "" "按照规定征求军事机关的意见"
theorem rule_d3a595e3c30e_20 (f : Key → Fact) :
    evaluate check_d3a595e3c30e_20 f = .opposed ↔ Opposed check_d3a595e3c30e_20 f :=
  opposed_iff _ _
example : probes check_d3a595e3c30e_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第四十三条（节选）　国家决定实施国防动员后，县级以上地方人民政府应当充分利用预定疏散地域、人防工程和应急避难场所组织人员疏散、隐蔽和物资转移。
阶段义务
-/
def check_d3a595e3c30e_43 : Clause := .duty "国家决定实施国防动员后" "县级以上地方人民政府" "充分利用预定疏散地域、人防工程和应急避难场所组织人员疏散、隐蔽和物资转移"
theorem rule_d3a595e3c30e_43 (f : Key → Fact) :
    evaluate check_d3a595e3c30e_43 f = .opposed ↔ Opposed check_d3a595e3c30e_43 f :=
  opposed_iff _ _
example : probes check_d3a595e3c30e_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省国防动员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128113f3351b0
原文节选
第四十五条（节选）　县级以上地方人民政府将征用的民用资源交付使用单位时，应当办理交接手续。
阶段义务
-/
def check_d3a595e3c30e_45 : Clause := .duty "县级以上地方人民政府将征用的民用资源交付使用单位时" "" "办理交接手续"
theorem rule_d3a595e3c30e_45 (f : Key → Fact) :
    evaluate check_d3a595e3c30e_45 f = .opposed ↔ Opposed check_d3a595e3c30e_45 f :=
  opposed_iff _ _
example : probes check_d3a595e3c30e_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第三十二条（节选）　土地管理部门行使土地监察权时，应当使用规范的土地执法文书。
阶段义务
-/
def check_358088361cfc_32 : Clause := .duty "土地管理部门行使土地监察权时" "" "使用规范的土地执法文书"
theorem rule_358088361cfc_32 (f : Key → Fact) :
    evaluate check_358088361cfc_32 f = .opposed ↔ Opposed check_358088361cfc_32 f :=
  opposed_iff _ _
example : probes check_358088361cfc_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f6760a871945
原文节选
第三十一条（节选）　未经批准，不得擅自转让、占用国有建设用地和国有未利用地。
批准或同意等前提
-/
def check_a6764ba02342_31 : Clause := .ban "未经批准" "" "擅自转让、占用国有建设用地和国有未利用地"
theorem rule_a6764ba02342_31 (f : Key → Fact) :
    evaluate check_a6764ba02342_31 f = .opposed ↔ Opposed check_a6764ba02342_31 f :=
  opposed_iff _ _
example : probes check_a6764ba02342_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046bc29707841
原文节选
第三十三条（节选）　在实施土壤污染风险管控、修复活动前，应当按照规定要求采取移除污染源、防止污染扩散等措施。
阶段义务
-/
def check_6460a94dc013_33 : Clause := .duty "在实施土壤污染风险管控、修复活动前" "" "按照规定要求采取移除污染源、防止污染扩散等措施"
theorem rule_6460a94dc013_33 (f : Key → Fact) :
    evaluate check_6460a94dc013_33 f = .opposed ↔ Opposed check_6460a94dc013_33 f :=
  opposed_iff _ _
example : probes check_6460a94dc013_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第十四条（节选）　未经批准，任何单位和个人不得从事或者变相从事地方金融组织业务活动。
批准或同意等前提
-/
def check_1559be5bd051_14 : Clause := .ban "未经批准" "任何单位和个人" "从事或者变相从事地方金融组织业务活动"
theorem rule_1559be5bd051_14 (f : Key → Fact) :
    evaluate check_1559be5bd051_14 f = .opposed ↔ Opposed check_1559be5bd051_14 f :=
  opposed_iff _ _
example : probes check_1559be5bd051_14 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c1520181614a137c05ae
原文节选
第三十六条（节选）　地方金融监管部门收到地方金融组织的报告后，应当立即开展风险研判、评估。
阶段义务
-/
def check_1559be5bd051_36 : Clause := .duty "地方金融监管部门收到地方金融组织的报告后" "" "立即开展风险研判、评估"
theorem rule_1559be5bd051_36 (f : Key → Fact) :
    evaluate check_1559be5bd051_36 f = .opposed ↔ Opposed check_1559be5bd051_36 f :=
  opposed_iff _ _
example : probes check_1559be5bd051_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第二十八条（节选）　城镇供水设施隐蔽工程隐蔽前，应当经建设单位、设计单位、施工单位、监理单位、供水单位检查合格。
阶段义务
-/
def check_0188c5294eeb_28 : Clause := .duty "城镇供水设施隐蔽工程隐蔽前" "" "经建设单位、设计单位、施工单位、监理单位、供水单位检查合格"
theorem rule_0188c5294eeb_28 (f : Key → Fact) :
    evaluate check_0188c5294eeb_28 f = .opposed ↔ Opposed check_0188c5294eeb_28 f :=
  opposed_iff _ _
example : probes check_0188c5294eeb_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第四十条（节选）　用户足额补交水费后，供水单位应当在接到告知之时起十二小时内恢复供水。
阶段义务
-/
def check_0188c5294eeb_40 : Clause := .duty "用户足额补交水费后" "供水单位" "在接到告知之时起十二小时内恢复供水"
theorem rule_0188c5294eeb_40 (f : Key → Fact) :
    evaluate check_0188c5294eeb_40 f = .opposed ↔ Opposed check_0188c5294eeb_40 f :=
  opposed_iff _ _
example : probes check_0188c5294eeb_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第五十条（节选）　已建城镇住宅供水设施移交供水单位维护管理前，产权人或者原管理单位应当将竣工总平面图、结构设备竣工图、地下管网工程竣工图、设备的安装使用及维护保养等设施档案及图文资料一并移交。
阶段义务
-/
def check_0188c5294eeb_50 : Clause := .duty "已建城镇住宅供水设施移交供水单位维护管理前" "产权人或者原管理单位" "将竣工总平面图、结构设备竣工图、地下管网工程竣工图、设备的安装使用及维护保养等设施档案及图文资料一并移交"
theorem rule_0188c5294eeb_50 (f : Key → Fact) :
    evaluate check_0188c5294eeb_50 f = .opposed ↔ Opposed check_0188c5294eeb_50 f :=
  opposed_iff _ _
example : probes check_0188c5294eeb_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省城市房屋产权登记条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe11c03f2b
原文节选
第十七条（节选）　换发房屋产权证书后，应当将原房屋产权证书注销归档。
阶段义务
-/
def check_ce545c71258e_17 : Clause := .duty "换发房屋产权证书后" "" "将原房屋产权证书注销归档"
theorem rule_ce545c71258e_17 (f : Key → Fact) :
    evaluate check_ce545c71258e_17 f = .opposed ↔ Opposed check_ce545c71258e_17 f :=
  opposed_iff _ _
example : probes check_ce545c71258e_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文节选
第八条（节选）　外商投资企业研究决定有关工资、福利、职工奖惩、劳动安全卫生、社会保险等涉及职工利益的问题时，必须有工会代表参加。
阶段义务
-/
def check_397580c0f0a6_8 : Clause := .duty "外商投资企业研究决定有关工资、福利、职工奖惩、劳动安全卫生、社会保险等涉及职工利益的问题时" "" "有工会代表参加"
theorem rule_397580c0f0a6_8 (f : Key → Fact) :
    evaluate check_397580c0f0a6_8 f = .opposed ↔ Opposed check_397580c0f0a6_8 f :=
  opposed_iff _ _
example : probes check_397580c0f0a6_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省外商投资企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128631cca2229
原文节选
第十六条（节选）　外商投资企业工会主席、副主席任期未满时，企业不得随意调动其工作。
阶段禁止
-/
def check_397580c0f0a6_16 : Clause := .ban "外商投资企业工会主席、副主席任期未满时" "企业" "随意调动其工作"
theorem rule_397580c0f0a6_16 (f : Key → Fact) :
    evaluate check_397580c0f0a6_16 f = .opposed ↔ Opposed check_397580c0f0a6_16 f :=
  opposed_iff _ _
example : probes check_397580c0f0a6_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省多元化解纠纷条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828aac46b77
原文节选
第三十九条（节选）　各类纠纷化解组织收到当事人纠纷化解申请后，应当及时处理。
阶段义务
-/
def check_9f21feb486e4_39 : Clause := .duty "各类纠纷化解组织收到当事人纠纷化解申请后" "" "及时处理"
theorem rule_9f21feb486e4_39 (f : Key → Fact) :
    evaluate check_9f21feb486e4_39 f = .opposed ↔ Opposed check_9f21feb486e4_39 f :=
  opposed_iff _ _
example : probes check_9f21feb486e4_39 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b8d00c6ac6
原文节选
第二十四条（节选）　企业事业单位和其他生产经营者在生产经营以及排放大气污染物过程中，应当保证污染防治设施正常运行。
阶段义务
-/
def check_451fcd34a361_24 : Clause := .duty "企业事业单位和其他生产经营者在生产经营以及排放大气污染物过程中" "" "保证污染防治设施正常运行"
theorem rule_451fcd34a361_24 (f : Key → Fact) :
    evaluate check_451fcd34a361_24 f = .opposed ↔ Opposed check_451fcd34a361_24 f :=
  opposed_iff _ _
example : probes check_451fcd34a361_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第四条（节选）　用人单位在录（聘）用、定岗、晋职、晋级、评聘专业技术职务和裁员时，不得以任何理由和方式歧视女性。
阶段禁止
-/
def check_6c1afcf18f76_4 : Clause := .ban "用人单位在录（聘）用、定岗、晋职、晋级、评聘专业技术职务和裁员时" "" "以任何理由和方式歧视女性"
theorem rule_6c1afcf18f76_4 (f : Key → Fact) :
    evaluate check_6c1afcf18f76_4 f = .opposed ↔ Opposed check_6c1afcf18f76_4 f :=
  opposed_iff _ _
example : probes check_6c1afcf18f76_4 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718711c594629a
原文节选
第十九条（节选）　劳务派遣单位在与用工单位签订劳务派遣协议时，应当明确规定女职工劳动保护的管理责任。
阶段义务
-/
def check_6c1afcf18f76_19 : Clause := .duty "劳务派遣单位在与用工单位签订劳务派遣协议时" "" "明确规定女职工劳动保护的管理责任"
theorem rule_6c1afcf18f76_19 (f : Key → Fact) :
    evaluate check_6c1afcf18f76_19 f = .opposed ↔ Opposed check_6c1afcf18f76_19 f :=
  opposed_iff _ _
example : probes check_6c1afcf18f76_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768eca91611120
原文节选
第三十一条（节选）　县级以上地方人民政府自然资源、住房和城乡建设、文化和旅游等部门在办理宗教活动场所建筑修复、修缮、养护、加固等工程审批时，应当依法提供便利。
阶段义务
-/
def check_ac423f2b220e_31 : Clause := .duty "县级以上地方人民政府自然资源、住房和城乡建设、文化和旅游等部门在办理宗教活动场所建筑修复、修缮、养护、加固等工程审批时" "" "依法提供便利"
theorem rule_ac423f2b220e_31 (f : Key → Fact) :
    evaluate check_ac423f2b220e_31 f = .opposed ↔ Opposed check_ac423f2b220e_31 f :=
  opposed_iff _ _
example : probes check_ac423f2b220e_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed53847e60d19
原文节选
第三十八条（节选）　身体残疾或者其他行动不便的代表执行代表职务时，有关部门应当根据需要给予必要的帮助和照顾。
阶段义务
-/
def check_79188b42c64e_38 : Clause := .duty "身体残疾或者其他行动不便的代表执行代表职务时" "有关部门" "根据需要给予必要的帮助和照顾"
theorem rule_79188b42c64e_38 (f : Key → Fact) :
    evaluate check_79188b42c64e_38 f = .opposed ↔ Opposed check_79188b42c64e_38 f :=
  opposed_iff _ _
example : probes check_79188b42c64e_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第十二条（节选）　镇、乡人民政府组织编制的村庄规划在报送审批前，应当依法经村民会议或者村民代表会议讨论同意。
阶段义务
-/
def check_8bb9819fece5_12 : Clause := .duty "镇、乡人民政府组织编制的村庄规划在报送审批前" "" "依法经村民会议或者村民代表会议讨论同意"
theorem rule_8bb9819fece5_12 (f : Key → Fact) :
    evaluate check_8bb9819fece5_12 f = .opposed ↔ Opposed check_8bb9819fece5_12 f :=
  opposed_iff _ _
example : probes check_8bb9819fece5_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc6bcbdf54dd
原文节选
第三十七条（节选）　发生因工伤亡或者职业病危害事故时，用人单位应当立即报告有关部门和同级地方工会。
阶段义务
-/
def check_e6a3cf3b0c02_37 : Clause := .duty "发生因工伤亡或者职业病危害事故时" "用人单位" "立即报告有关部门和同级地方工会"
theorem rule_e6a3cf3b0c02_37 (f : Key → Fact) :
    evaluate check_e6a3cf3b0c02_37 f = .opposed ↔ Opposed check_e6a3cf3b0c02_37 f :=
  opposed_iff _ _
example : probes check_e6a3cf3b0c02_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288027c439ff
原文节选
第八条（节选）　未经县级以上教育行政部门批准，任何单位不得借用中小学教师从事非教育教学工作。
批准或同意等前提
-/
def check_cff8c7c62e58_8 : Clause := .ban "未经县级以上教育行政部门批准" "任何单位" "借用中小学教师从事非教育教学工作"
theorem rule_cff8c7c62e58_8 (f : Key → Fact) :
    evaluate check_cff8c7c62e58_8 f = .opposed ↔ Opposed check_cff8c7c62e58_8 f :=
  opposed_iff _ _
example : probes check_cff8c7c62e58_8 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db816a6df6136
原文节选
第十一条（节选）　换届选举前，村民选举委员会应当将评议村民委员会成员工作情况向村民公布。
阶段义务
-/
def check_e013f4ca8f2e_11 : Clause := .duty "换届选举前" "村民选举委员会" "将评议村民委员会成员工作情况向村民公布"
theorem rule_e013f4ca8f2e_11 (f : Key → Fact) :
    evaluate check_e013f4ca8f2e_11 f = .opposed ↔ Opposed check_e013f4ca8f2e_11 f :=
  opposed_iff _ _
example : probes check_e013f4ca8f2e_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第六条（节选）　男女双方在办理结婚登记前，应当到一方户籍所在地婚前医学检查机构进行婚前医学检查。
阶段义务
-/
def check_66e0ce365311_6 : Clause := .duty "男女双方在办理结婚登记前" "" "到一方户籍所在地婚前医学检查机构进行婚前医学检查"
theorem rule_66e0ce365311_6 (f : Key → Fact) :
    evaluate check_66e0ce365311_6 f = .opposed ↔ Opposed check_66e0ce365311_6 f :=
  opposed_iff _ _
example : probes check_66e0ce365311_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第四十三条（节选）　县级以上地方各级人民政府在制定或者调整关系群众切身利益的公用事业、公益服务和自然垄断经营商品的价格前，应当依法举行听证会。
阶段义务
-/
def check_daa5c4dc28a9_43 : Clause := .duty "县级以上地方各级人民政府在制定或者调整关系群众切身利益的公用事业、公益服务和自然垄断经营商品的价格前" "" "依法举行听证会"
theorem rule_daa5c4dc28a9_43 (f : Key → Fact) :
    evaluate check_daa5c4dc28a9_43 f = .opposed ↔ Opposed check_daa5c4dc28a9_43 f :=
  opposed_iff _ _
example : probes check_daa5c4dc28a9_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第三十一条（节选）　防抗台风等自然灾害应急期间，渔业船舶的所有者、经营者和船长以及养殖渔排等设施上的人员应当服从各级人民政府及防汛抗旱指挥部的撤离、转移上岸等统一决定和命令。
阶段义务
-/
def check_8324ad2d5752_31 : Clause := .duty "防抗台风等自然灾害应急期间" "渔业船舶的所有者、经营者和船长以及养殖渔排等设施上的人员" "服从各级人民政府及防汛抗旱指挥部的撤离、转移上岸等统一决定和命令"
theorem rule_8324ad2d5752_31 (f : Key → Fact) :
    evaluate check_8324ad2d5752_31 f = .opposed ↔ Opposed check_8324ad2d5752_31 f :=
  opposed_iff _ _
example : probes check_8324ad2d5752_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第五十六条（节选）　当事人要求查阅其道路交通安全违法行为的交通技术监控资料时，公安机关交通管理部门应当允许免费查阅并提供方便。
阶段义务
-/
def check_cfc84faa2a5f_56 : Clause := .duty "当事人要求查阅其道路交通安全违法行为的交通技术监控资料时" "公安机关交通管理部门" "允许免费查阅并提供方便"
theorem rule_cfc84faa2a5f_56 (f : Key → Fact) :
    evaluate check_cfc84faa2a5f_56 f = .opposed ↔ Opposed check_cfc84faa2a5f_56 f :=
  opposed_iff _ _
example : probes check_cfc84faa2a5f_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第十八条（节选）　居民选举委员会确认候选人提名有效并进行资格审查后，应当于选举日的十日前按姓氏笔画顺序公布所有被提名的候选人名单。
阶段义务
-/
def check_0e1c11fbaba7_18 : Clause := .duty "居民选举委员会确认候选人提名有效并进行资格审查后" "" "于选举日的十日前按姓氏笔画顺序公布所有被提名的候选人名单"
theorem rule_0e1c11fbaba7_18 (f : Key → Fact) :
    evaluate check_0e1c11fbaba7_18 f = .opposed ↔ Opposed check_0e1c11fbaba7_18 f :=
  opposed_iff _ _
example : probes check_0e1c11fbaba7_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第二十六条（节选）　投票结束后，应当当场当众密封票箱、作废未发出的选票。
阶段义务
-/
def check_0e1c11fbaba7_26 : Clause := .duty "投票结束后" "" "当场当众密封票箱、作废未发出的选票"
theorem rule_0e1c11fbaba7_26 (f : Key → Fact) :
    evaluate check_0e1c11fbaba7_26 f = .opposed ↔ Opposed check_0e1c11fbaba7_26 f :=
  opposed_iff _ _
example : probes check_0e1c11fbaba7_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省居民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed530ca793849
原文节选
第三十五条（节选）　居民委员会成员因罢免、辞职、职务自行终止等原因出现缺额时，应当在二个月内进行补选。
阶段义务
-/
def check_0e1c11fbaba7_35 : Clause := .duty "居民委员会成员因罢免、辞职、职务自行终止等原因出现缺额时" "" "在二个月内进行补选"
theorem rule_0e1c11fbaba7_35 (f : Key → Fact) :
    evaluate check_0e1c11fbaba7_35 f = .opposed ↔ Opposed check_0e1c11fbaba7_35 f :=
  opposed_iff _ _
example : probes check_0e1c11fbaba7_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第二十一条（节选）　志愿服务组织、志愿者开展应对重大自然灾害、事故灾难和公共卫生事件等突发事件的志愿服务活动时，应当接受有关人民政府设立的应急指挥机构的统一指挥和协调。
阶段义务
-/
def check_6a930fcade2b_21 : Clause := .duty "志愿服务组织、志愿者开展应对重大自然灾害、事故灾难和公共卫生事件等突发事件的志愿服务活动时" "" "接受有关人民政府设立的应急指挥机构的统一指挥和协调"
theorem rule_6a930fcade2b_21 (f : Key → Fact) :
    evaluate check_6a930fcade2b_21 f = .opposed ↔ Opposed check_6a930fcade2b_21 f :=
  opposed_iff _ _
example : probes check_6a930fcade2b_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第三十二条（节选）　志愿服务组织安排志愿者参与可能发生人身危险的志愿服务活动前，应当为志愿者购买相应的人身意外伤害保险。
阶段义务
-/
def check_6a930fcade2b_32 : Clause := .duty "志愿服务组织安排志愿者参与可能发生人身危险的志愿服务活动前" "" "为志愿者购买相应的人身意外伤害保险"
theorem rule_6a930fcade2b_32 (f : Key → Fact) :
    evaluate check_6a930fcade2b_32 f = .opposed ↔ Opposed check_6a930fcade2b_32 f :=
  opposed_iff _ _
example : probes check_6a930fcade2b_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第十五条（节选）　新建房屋交付使用前，建设单位应当书面告知受让人房屋使用安全事项。
阶段义务
-/
def check_acc8978a5a84_15 : Clause := .duty "新建房屋交付使用前" "建设单位" "书面告知受让人房屋使用安全事项"
theorem rule_acc8978a5a84_15 (f : Key → Fact) :
    evaluate check_acc8978a5a84_15 f = .opposed ↔ Opposed check_acc8978a5a84_15 f :=
  opposed_iff _ _
example : probes check_acc8978a5a84_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第四十一条（节选）　在评标委员会的评标专家到达开标现场前，招标人不得将评标项目及相关内容泄露给评标专家。
阶段禁止
-/
def check_e6718b0a6d5c_41 : Clause := .ban "在评标委员会的评标专家到达开标现场前" "招标人" "将评标项目及相关内容泄露给评标专家"
theorem rule_e6718b0a6d5c_41 (f : Key → Fact) :
    evaluate check_e6718b0a6d5c_41 f = .opposed ↔ Opposed check_e6718b0a6d5c_41 f :=
  opposed_iff _ _
example : probes check_e6718b0a6d5c_41 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省拥军优属条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0428620e46154
原文节选
第二十二条（节选）　清明节、烈士纪念日或者其他重要纪念日期间，地方各级人民政府应当组织开展英雄烈士纪念活动。
阶段义务
-/
def check_e28281b09d7b_22 : Clause := .duty "清明节、烈士纪念日或者其他重要纪念日期间" "地方各级人民政府" "组织开展英雄烈士纪念活动"
theorem rule_e28281b09d7b_22 (f : Key → Fact) :
    evaluate check_e28281b09d7b_22 f = .opposed ↔ Opposed check_e28281b09d7b_22 f :=
  opposed_iff _ _
example : probes check_e28281b09d7b_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第四十七条（节选）　未经省人民政府文物行政主管部门同意，任何单位和个人不得向境外提供未公开发表的文物照片和有关文物资料。
批准或同意等前提
-/
def check_a0463a945a8f_47 : Clause := .ban "未经省人民政府文物行政主管部门同意" "任何单位和个人" "向境外提供未公开发表的文物照片和有关文物资料"
theorem rule_a0463a945a8f_47 (f : Key → Fact) :
    evaluate check_a0463a945a8f_47 f = .opposed ↔ Opposed check_a0463a945a8f_47 f :=
  opposed_iff _ _
example : probes check_a0463a945a8f_47 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第六十六条（节选）　公安机关、人民检察院、人民法院在首次接触被限制人身自由的人员时，应当主动询问其是否有未成年人需要照顾。
阶段义务
-/
def check_db4030f7699c_66 : Clause := .duty "公安机关、人民检察院、人民法院在首次接触被限制人身自由的人员时" "" "主动询问其是否有未成年人需要照顾"
theorem rule_db4030f7699c_66 (f : Key → Fact) :
    evaluate check_db4030f7699c_66 f = .opposed ↔ Opposed check_db4030f7699c_66 f :=
  opposed_iff _ _
example : probes check_db4030f7699c_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第十条（节选）　村民委员会选举前，应当对村民委员会成员进行离任经济责任审计。
阶段义务
-/
def check_ef70b5ebcc81_10 : Clause := .duty "村民委员会选举前" "" "对村民委员会成员进行离任经济责任审计"
theorem rule_ef70b5ebcc81_10 (f : Key → Fact) :
    evaluate check_ef70b5ebcc81_10 f = .opposed ↔ Opposed check_ef70b5ebcc81_10 f :=
  opposed_iff _ _
example : probes check_ef70b5ebcc81_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819db9d932019db9ded7400047
原文节选
第二十一条（节选）　投票选举时，应当召开选举大会。
阶段义务
-/
def check_ef70b5ebcc81_21 : Clause := .duty "投票选举时" "" "召开选举大会"
theorem rule_ef70b5ebcc81_21 (f : Key → Fact) :
    evaluate check_ef70b5ebcc81_21 f = .opposed ↔ Opposed check_ef70b5ebcc81_21 f :=
  opposed_iff _ _
example : probes check_ef70b5ebcc81_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第十四条（节选）　县级以上地方人民政府农业农村、住房和城乡建设、交通运输以及其他有关部门和口岸动植物检疫机关发现危害或者可能危害林业植物的有害生物时，应当及时通报同级人民政府林业主管部门。
阶段义务
-/
def check_cdf282c000bd_14 : Clause := .duty "县级以上地方人民政府农业农村、住房和城乡建设、交通运输以及其他有关部门和口岸动植物检疫机关发现危害或者可能危害林业植物的有害生物时" "" "及时通报同级人民政府林业主管部门"
theorem rule_cdf282c000bd_14 (f : Key → Fact) :
    evaluate check_cdf282c000bd_14 f = .opposed ↔ Opposed check_cdf282c000bd_14 f :=
  opposed_iff _ _
example : probes check_cdf282c000bd_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第二十条（节选）　林木种子、苗木和其他繁殖材料在生产期间或者调运前，其所属的繁育单位或者个人应当向所在地县级林业防治检疫机构申请产地检疫。
阶段义务
-/
def check_cdf282c000bd_20 : Clause := .duty "林木种子、苗木和其他繁殖材料在生产期间或者调运前" "其所属的繁育单位或者个人" "向所在地县级林业防治检疫机构申请产地检疫"
theorem rule_cdf282c000bd_20 (f : Key → Fact) :
    evaluate check_cdf282c000bd_20 f = .opposed ↔ Opposed check_cdf282c000bd_20 f :=
  opposed_iff _ _
example : probes check_cdf282c000bd_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第三十四条（节选）　发生突发林业有害生物事件时，所在地林业主管部门应当立即报告所在地县级人民政府并逐级报送至省人民政府林业主管部门。
阶段义务
-/
def check_cdf282c000bd_34 : Clause := .duty "发生突发林业有害生物事件时" "所在地林业主管部门" "立即报告所在地县级人民政府并逐级报送至省人民政府林业主管部门"
theorem rule_cdf282c000bd_34 (f : Key → Fact) :
    evaluate check_cdf282c000bd_34 f = .opposed ↔ Opposed check_cdf282c000bd_34 f :=
  opposed_iff _ _
example : probes check_cdf282c000bd_34 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省林业有害生物防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c57250a82fef
原文节选
第三十六条（节选）　发生林业有害生物疫情时，省人民政府应当按照有关规定划定疫区或者保护区。
阶段义务
-/
def check_cdf282c000bd_36 : Clause := .duty "发生林业有害生物疫情时" "省人民政府" "按照有关规定划定疫区或者保护区"
theorem rule_cdf282c000bd_36 (f : Key → Fact) :
    evaluate check_cdf282c000bd_36 f = .opposed ↔ Opposed check_cdf282c000bd_36 f :=
  opposed_iff _ _
example : probes check_cdf282c000bd_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第六条（节选）　林木林地权属争议发生后，当事人所在地人民政府必须采取有效措施防止事态扩大。
阶段义务
-/
def check_4d05489d519a_6 : Clause := .duty "林木林地权属争议发生后" "当事人所在地人民政府" "采取有效措施防止事态扩大"
theorem rule_4d05489d519a_6 (f : Key → Fact) :
    evaluate check_4d05489d519a_6 f = .opposed ↔ Opposed check_4d05489d519a_6 f :=
  opposed_iff _ _
example : probes check_4d05489d519a_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第四十六条（节选）　游客以及其他人员接受救助后，应当支付应由个人承担的费用。
阶段义务
-/
def check_3111ea86d4ef_46 : Clause := .duty "游客以及其他人员接受救助后" "" "支付应由个人承担的费用"
theorem rule_3111ea86d4ef_46 (f : Key → Fact) :
    evaluate check_3111ea86d4ef_46 f = .opposed ↔ Opposed check_3111ea86d4ef_46 f :=
  opposed_iff _ _
example : probes check_3111ea86d4ef_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第十二条（节选）　市场监督管理部门接到举报后，应当及时处理或者转送有关部门处理。
阶段义务
-/
def check_7598e0f34fdd_12 : Clause := .duty "市场监督管理部门接到举报后" "" "及时处理或者转送有关部门处理"
theorem rule_7598e0f34fdd_12 (f : Key → Fact) :
    evaluate check_7598e0f34fdd_12 f = .opposed ↔ Opposed check_7598e0f34fdd_12 f :=
  opposed_iff _ _
example : probes check_7598e0f34fdd_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第四十一条（节选）　发布与经营主体生产经营活动密切相关的政策时，应当同步公布操作指南或者政策解读。
阶段义务
-/
def check_7598e0f34fdd_41 : Clause := .duty "发布与经营主体生产经营活动密切相关的政策时" "" "同步公布操作指南或者政策解读"
theorem rule_7598e0f34fdd_41 (f : Key → Fact) :
    evaluate check_7598e0f34fdd_41 f = .opposed ↔ Opposed check_7598e0f34fdd_41 f :=
  opposed_iff _ _
example : probes check_7598e0f34fdd_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第二十条（节选）　县级以上地方人民政府及其有关部门采取气象灾害应急处置措施时，有关单位和个人应当予以配合。
阶段义务
-/
def check_3ff2f7382de5_20 : Clause := .duty "县级以上地方人民政府及其有关部门采取气象灾害应急处置措施时" "有关单位和个人" "予以配合"
theorem rule_3ff2f7382de5_20 (f : Key → Fact) :
    evaluate check_3ff2f7382de5_20 f = .opposed ↔ Opposed check_3ff2f7382de5_20 f :=
  opposed_iff _ _
example : probes check_3ff2f7382de5_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第二十七条（节选）　气象主管机构在履行雷电防护装置设计审核、竣工验收等监督管理职责时，不得为行政管理相对人指定雷电防护装置检测机构。
阶段禁止
-/
def check_3ff2f7382de5_27 : Clause := .ban "气象主管机构在履行雷电防护装置设计审核、竣工验收等监督管理职责时" "" "为行政管理相对人指定雷电防护装置检测机构"
theorem rule_3ff2f7382de5_27 (f : Key → Fact) :
    evaluate check_3ff2f7382de5_27 f = .opposed ↔ Opposed check_3ff2f7382de5_27 f :=
  opposed_iff _ _
example : probes check_3ff2f7382de5_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省水土保持条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181616140090a6c
原文节选
第三十一条（节选）　生产建设活动结束后，应当及时在存放地的裸露土地上植树种草、恢复植被。
阶段义务
-/
def check_2b2492101078_31 : Clause := .duty "生产建设活动结束后" "" "及时在存放地的裸露土地上植树种草、恢复植被"
theorem rule_2b2492101078_31 (f : Key → Fact) :
    evaluate check_2b2492101078_31 f = .opposed ↔ Opposed check_2b2492101078_31 f :=
  opposed_iff _ _
example : probes check_2b2492101078_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省河道保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c1d7086af2
原文节选
第十六条（节选）　航道港口、水力发电、水产增养殖、湿地保护、城乡规划等相关规划在编制过程中，规划的组织编制部门应当征求同级人民政府水行政主管部门的意见。
阶段义务
-/
def check_798fa7fb70fa_16 : Clause := .duty "航道港口、水力发电、水产增养殖、湿地保护、城乡规划等相关规划在编制过程中" "规划的组织编制部门" "征求同级人民政府水行政主管部门的意见"
theorem rule_798fa7fb70fa_16 (f : Key → Fact) :
    evaluate check_798fa7fb70fa_16 f = .opposed ↔ Opposed check_798fa7fb70fa_16 f :=
  opposed_iff _ _
example : probes check_798fa7fb70fa_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c5f866f78
原文节选
第八条（节选）　每年十二月四日国家宪法日期间，各单位、各部门应当开展以宪法为主题的宣传教育活动。
阶段义务
-/
def check_a256317e1ab8_8 : Clause := .duty "每年十二月四日国家宪法日期间" "各单位、各部门" "开展以宪法为主题的宣传教育活动"
theorem rule_a256317e1ab8_8 (f : Key → Fact) :
    evaluate check_a256317e1ab8_8 f = .opposed ↔ Opposed check_a256317e1ab8_8 f :=
  opposed_iff _ _
example : probes check_a256317e1ab8_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省测绘地理信息条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a05b8dcaf7263
原文节选
第二十二条（节选）　测绘人员进行测绘地理信息活动时，应当持有测绘作业证件。
阶段义务
-/
def check_5ca802163610_22 : Clause := .duty "测绘人员进行测绘地理信息活动时" "" "持有测绘作业证件"
theorem rule_5ca802163610_22 (f : Key → Fact) :
    evaluate check_5ca802163610_22 f = .opposed ↔ Opposed check_5ca802163610_22 f :=
  opposed_iff _ _
example : probes check_5ca802163610_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第二十条（节选）　海上搜救中心接到海上险情报告后，应当立即核实海上搜寻救助行动所需的相关信息。
阶段义务
-/
def check_f310a655a25c_20 : Clause := .duty "海上搜救中心接到海上险情报告后" "" "立即核实海上搜寻救助行动所需的相关信息"
theorem rule_f310a655a25c_20 (f : Key → Fact) :
    evaluate check_f310a655a25c_20 f = .opposed ↔ Opposed check_f310a655a25c_20 f :=
  opposed_iff _ _
example : probes check_f310a655a25c_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第二十四条（节选）　上述情形消失时，应当恢复海上搜寻救助行动。
阶段义务
-/
def check_f310a655a25c_24 : Clause := .duty "上述情形消失时" "" "恢复海上搜寻救助行动"
theorem rule_f310a655a25c_24 (f : Key → Fact) :
    evaluate check_f310a655a25c_24 f = .opposed ↔ Opposed check_f310a655a25c_24 f :=
  opposed_iff _ _
example : probes check_f310a655a25c_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第八条（节选）　建设项目经核准、备案后，申请人应当将核准、备案文件提交有关海洋行政主管部门依法申请海域使用。
阶段义务
-/
def check_5d90097a694d_8 : Clause := .duty "建设项目经核准、备案后" "申请人" "将核准、备案文件提交有关海洋行政主管部门依法申请海域使用"
theorem rule_5d90097a694d_8 (f : Key → Fact) :
    evaluate check_5d90097a694d_8 f = .opposed ↔ Opposed check_5d90097a694d_8 f :=
  opposed_iff _ _
example : probes check_5d90097a694d_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c02f486adb
原文节选
第二十八条（节选）　沿海县级以上地方人民政府海洋行政主管部门接到报告后，应当及时调查处理。
阶段义务
-/
def check_5d90097a694d_28 : Clause := .duty "沿海县级以上地方人民政府海洋行政主管部门接到报告后" "" "及时调查处理"
theorem rule_5d90097a694d_28 (f : Key → Fact) :
    evaluate check_5d90097a694d_28 f = .opposed ↔ Opposed check_5d90097a694d_28 f :=
  opposed_iff _ _
example : probes check_5d90097a694d_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第二十七条（节选）　公众聚集场所投入使用、营业前，建设单位或者使用单位应当依法向场所所在地的县级以上地方人民政府消防救援机构申请消防安全检查。
阶段义务
-/
def check_ef8e53219b83_27 : Clause := .duty "公众聚集场所投入使用、营业前" "建设单位或者使用单位" "依法向场所所在地的县级以上地方人民政府消防救援机构申请消防安全检查"
theorem rule_ef8e53219b83_27 (f : Key → Fact) :
    evaluate check_ef8e53219b83_27 f = .opposed ↔ Opposed check_ef8e53219b83_27 f :=
  opposed_iff _ _
example : probes check_ef8e53219b83_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第九条（节选）　港口行政管理部门在编制港口总体规划、港区控制性详细规划时，应当征求港口所在地县级人民政府的意见。
阶段义务
-/
def check_5ab1fd097ab2_9 : Clause := .duty "港口行政管理部门在编制港口总体规划、港区控制性详细规划时" "" "征求港口所在地县级人民政府的意见"
theorem rule_5ab1fd097ab2_9 (f : Key → Fact) :
    evaluate check_5ab1fd097ab2_9 f = .opposed ↔ Opposed check_5ab1fd097ab2_9 f :=
  opposed_iff _ _
example : probes check_5ab1fd097ab2_9 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第二十八条（节选）　林业主管部门在批准修复方案前，应当征求同级人民政府自然资源、水行政、住房城乡建设、海洋与渔业、生态环境、农业农村等有关部门的意见。
阶段义务
-/
def check_34bc449f8e32_28 : Clause := .duty "林业主管部门在批准修复方案前" "" "征求同级人民政府自然资源、水行政、住房城乡建设、海洋与渔业、生态环境、农业农村等有关部门的意见"
theorem rule_34bc449f8e32_28 (f : Key → Fact) :
    evaluate check_34bc449f8e32_28 f = .opposed ↔ Opposed check_34bc449f8e32_28 f :=
  opposed_iff _ _
example : probes check_34bc449f8e32_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第二十一条（节选）　实施临时管理期间，设区的市、县（市）人民政府应当采取有效措施保证燃气供应和服务的连续性、稳定性。
阶段义务
-/
def check_1289ae3a3fe4_21 : Clause := .duty "实施临时管理期间" "设区的市、县（市）人民政府" "采取有效措施保证燃气供应和服务的连续性、稳定性"
theorem rule_1289ae3a3fe4_21 (f : Key → Fact) :
    evaluate check_1289ae3a3fe4_21 f = .opposed ↔ Opposed check_1289ae3a3fe4_21 f :=
  opposed_iff _ _
example : probes check_1289ae3a3fe4_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301979c95a1c86bbf
原文节选
第五十三条（节选）　管道燃气经营者在接到建设单位或者施工单位配合要求时，应当及时派员进行现场指导、组织抢修抢险。
阶段义务
-/
def check_1289ae3a3fe4_53 : Clause := .duty "管道燃气经营者在接到建设单位或者施工单位配合要求时" "" "及时派员进行现场指导、组织抢修抢险"
theorem rule_1289ae3a3fe4_53 (f : Key → Fact) :
    evaluate check_1289ae3a3fe4_53 f = .opposed ↔ Opposed check_1289ae3a3fe4_53 f :=
  opposed_iff _ _
example : probes check_1289ae3a3fe4_53 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612803a8c64552
原文节选
第五条（节选）　在爱国卫生月期间，应当结合实际解决当地突出的社会卫生问题。
阶段义务
-/
def check_25d68d00f837_5 : Clause := .duty "在爱国卫生月期间" "" "结合实际解决当地突出的社会卫生问题"
theorem rule_25d68d00f837_5 (f : Key → Fact) :
    evaluate check_25d68d00f837_5 f = .opposed ↔ Opposed check_25d68d00f837_5 f :=
  opposed_iff _ _
example : probes check_25d68d00f837_5 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省献血条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21764d2e0c4c
原文节选
第十一条（节选）　对献血点未作出妥善安排前，不得拆除、迁移。
阶段禁止
-/
def check_87af5dab2e76_11 : Clause := .ban "对献血点未作出妥善安排前" "" "拆除、迁移"
theorem rule_87af5dab2e76_11 (f : Key → Fact) :
    evaluate check_87af5dab2e76_11 f = .opposed ↔ Opposed check_87af5dab2e76_11 f :=
  opposed_iff _ _
example : probes check_87af5dab2e76_11 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801315442a3
原文节选
第三十条（节选）　抢修完毕后，应当按照不低于施工路段原有技术标准予以修复。
阶段义务
-/
def check_fdf5f53d1ffe_30 : Clause := .duty "抢修完毕后" "" "按照不低于施工路段原有技术标准予以修复"
theorem rule_fdf5f53d1ffe_30 (f : Key → Fact) :
    evaluate check_fdf5f53d1ffe_30 f = .opposed ↔ Opposed check_fdf5f53d1ffe_30 f :=
  opposed_iff _ _
example : probes check_fdf5f53d1ffe_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第十四条（节选）　电力电缆建设项目竣工验收前，建设单位应当依法提请城建档案管理机构对管线工程档案进行预验收。
阶段义务
-/
def check_e3195043a382_14 : Clause := .duty "电力电缆建设项目竣工验收前" "建设单位" "依法提请城建档案管理机构对管线工程档案进行预验收"
theorem rule_e3195043a382_14 (f : Key → Fact) :
    evaluate check_e3195043a382_14 f = .opposed ↔ Opposed check_e3195043a382_14 f :=
  opposed_iff _ _
example : probes check_e3195043a382_14 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第三十七条（节选）　因突发事件、抢险救灾需要紧急供电时，供电企业应当及时提供电力供应。
阶段义务
-/
def check_e3195043a382_37 : Clause := .duty "因突发事件、抢险救灾需要紧急供电时" "供电企业" "及时提供电力供应"
theorem rule_e3195043a382_37 (f : Key → Fact) :
    evaluate check_e3195043a382_37 f = .opposed ↔ Opposed check_e3195043a382_37 f :=
  opposed_iff _ _
example : probes check_e3195043a382_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c73c9654b3bf0
原文节选
第十二条（节选）　安装视频监控设施时，电梯的安装、改造、修理或者维护保养单位应当予以配合。
阶段义务
-/
def check_28cf3d04b0e9_12 : Clause := .duty "安装视频监控设施时" "电梯的安装、改造、修理或者维护保养单位" "予以配合"
theorem rule_28cf3d04b0e9_12 (f : Key → Fact) :
    evaluate check_28cf3d04b0e9_12 f = .opposed ↔ Opposed check_28cf3d04b0e9_12 f :=
  opposed_iff _ _
example : probes check_28cf3d04b0e9_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省矿产资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460e1fb01f7b
原文节选
第十三条（节选）　探矿权人完成勘查项目后，必须编写勘查报告。
阶段义务
-/
def check_db10386e0afb_13 : Clause := .duty "探矿权人完成勘查项目后" "" "编写勘查报告"
theorem rule_db10386e0afb_13 (f : Key → Fact) :
    evaluate check_db10386e0afb_13 f = .opposed ↔ Opposed check_db10386e0afb_13 f :=
  opposed_iff _ _
example : probes check_db10386e0afb_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第二十条（节选）　行业领域信用管理部门、企业事业单位、信用服务机构、行业协会商会等在使用信用信息共享平台公示的公共信用信息时，应当确保内容相同、期限一致。
阶段义务
-/
def check_57dff31da651_20 : Clause := .duty "行业领域信用管理部门、企业事业单位、信用服务机构、行业协会商会等在使用信用信息共享平台公示的公共信用信息时" "" "确保内容相同、期限一致"
theorem rule_57dff31da651_20 (f : Key → Fact) :
    evaluate check_57dff31da651_20 f = .opposed ↔ Opposed check_57dff31da651_20 f :=
  opposed_iff _ _
example : probes check_57dff31da651_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第十六条（节选）　未经授权，红十字会基层组织不得以红十字会名义开展募捐和接受捐赠。
批准或同意等前提
-/
def check_73a95ddf73e6_16 : Clause := .ban "未经授权" "红十字会基层组织" "以红十字会名义开展募捐和接受捐赠"
theorem rule_73a95ddf73e6_16 (f : Key → Fact) :
    evaluate check_73a95ddf73e6_16 f = .opposed ↔ Opposed check_73a95ddf73e6_16 f :=
  opposed_iff _ _
example : probes check_73a95ddf73e6_16 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第二十八条（节选）　地方各级人民政府在实施农村危旧房屋改造时，应当优先帮助符合条件的老年人家庭进行改造。
阶段义务
-/
def check_852b3b54a213_28 : Clause := .duty "地方各级人民政府在实施农村危旧房屋改造时" "" "优先帮助符合条件的老年人家庭进行改造"
theorem rule_852b3b54a213_28 (f : Key → Fact) :
    evaluate check_852b3b54a213_28 f = .opposed ↔ Opposed check_852b3b54a213_28 f :=
  opposed_iff _ _
example : probes check_852b3b54a213_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128072d0848f4
原文节选
第五十条（节选）　未经批准，不得擅自暂停或者终止服务。
批准或同意等前提
-/
def check_852b3b54a213_50 : Clause := .ban "未经批准" "" "擅自暂停或者终止服务"
theorem rule_852b3b54a213_50 (f : Key → Fact) :
    evaluate check_852b3b54a213_50 f = .opposed ↔ Opposed check_852b3b54a213_50 f :=
  opposed_iff _ _
example : probes check_852b3b54a213_50 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第二十三条（节选）　建设期间，建设单位应当负责修建临时过船设施或者驳运设施供过往船舶使用。
阶段义务
-/
def check_8279be21f511_23 : Clause := .duty "建设期间" "建设单位" "负责修建临时过船设施或者驳运设施供过往船舶使用"
theorem rule_8279be21f511_23 (f : Key → Fact) :
    evaluate check_8279be21f511_23 f = .opposed ↔ Opposed check_8279be21f511_23 f :=
  opposed_iff _ _
example : probes check_8279be21f511_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第三十三条（节选）　航道主管部门及其执法人员执行职务时，应当自觉接受社会和公民的监督。
阶段义务
-/
def check_8279be21f511_33 : Clause := .duty "航道主管部门及其执法人员执行职务时" "" "自觉接受社会和公民的监督"
theorem rule_8279be21f511_33 (f : Key → Fact) :
    evaluate check_8279be21f511_33 f = .opposed ↔ Opposed check_8279be21f511_33 f :=
  opposed_iff _ _
example : probes check_8279be21f511_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第十五条（节选）　省人民政府及其财政、价格主管部门设立行政事业性收费项目时，应当通过座谈会、论证会、书面征求意见或者听证会等形式听取社会意见。
阶段义务
-/
def check_f3d71c1a3787_15 : Clause := .duty "省人民政府及其财政、价格主管部门设立行政事业性收费项目时" "" "通过座谈会、论证会、书面征求意见或者听证会等形式听取社会意见"
theorem rule_f3d71c1a3787_15 (f : Key → Fact) :
    evaluate check_f3d71c1a3787_15 f = .opposed ↔ Opposed check_f3d71c1a3787_15 f :=
  opposed_iff _ _
example : probes check_f3d71c1a3787_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第二十三条（节选）　医师从捐献人遗体摘取器官后，应当对摘取部位予以妥善处理。
阶段义务
-/
def check_4c08378a8bc7_23 : Clause := .duty "医师从捐献人遗体摘取器官后" "" "对摘取部位予以妥善处理"
theorem rule_4c08378a8bc7_23 (f : Key → Fact) :
    evaluate check_4c08378a8bc7_23 f = .opposed ↔ Opposed check_4c08378a8bc7_23 f :=
  opposed_iff _ _
example : probes check_4c08378a8bc7_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b42299b045e97
原文节选
第四十五条（节选）　县级以上地方人民政府审计机关在研究下一年度审计监督重点内容和重点项目时，应当征求本级人大财经委、常委会有关工作机构的意见建议。
阶段义务
-/
def check_d4eef2272051_45 : Clause := .duty "县级以上地方人民政府审计机关在研究下一年度审计监督重点内容和重点项目时" "" "征求本级人大财经委、常委会有关工作机构的意见建议"
theorem rule_d4eef2272051_45 (f : Key → Fact) :
    evaluate check_d4eef2272051_45 f = .opposed ↔ Opposed check_d4eef2272051_45 f :=
  opposed_iff _ _
example : probes check_d4eef2272051_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第十一条（节选）　相关部门接到通报后，应当开展调查并将调查结果报告本级人民政府。
阶段义务
-/
def check_13c31f72871c_11 : Clause := .duty "相关部门接到通报后" "" "开展调查并将调查结果报告本级人民政府"
theorem rule_13c31f72871c_11 (f : Key → Fact) :
    evaluate check_13c31f72871c_11 f = .opposed ↔ Opposed check_13c31f72871c_11 f :=
  opposed_iff _ _
example : probes check_13c31f72871c_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《福建省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dd315de2e90
原文节选
第六十三条（节选）　食品摊贩从事食品经营活动时，应当佩戴信息登记公示卡。
阶段义务
-/
def check_13c31f72871c_63 : Clause := .duty "食品摊贩从事食品经营活动时" "" "佩戴信息登记公示卡"
theorem rule_13c31f72871c_63 (f : Key → Fact) :
    evaluate check_13c31f72871c_63 f = .opposed ↔ Opposed check_13c31f72871c_63 f :=
  opposed_iff _ _
example : probes check_13c31f72871c_63 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
