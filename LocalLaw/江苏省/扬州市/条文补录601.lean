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

/- 《扬州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db40bc1a22
原文节选
第三十六条（节选）　确需更改或者取消的，地名主管部门应当采取听证会、论证会等形式听取意见，并按照相关程序申报。
条件下的两项义务
-/
def check_234192e19514_36 : Branch := ⟨.dd, "确需更改或者取消的", "地名主管部门", "采取听证会、论证会等形式听取意见", "按照相关程序申报"⟩
theorem rule_234192e19514_36 (e) :
    evaluate check_234192e19514_36 e = .opposed ↔ Violated check_234192e19514_36 e :=
  conflict_iff _ _
example : tests check_234192e19514_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第四十二条（节选）　涉及社会公众利益的，应当听取社会公众意见。
分句条件义务
-/
def check_e58a39aaac9d_42 : Branch := ⟨.d, "涉及社会公众利益的", "", "听取社会公众意见", ""⟩
theorem rule_e58a39aaac9d_42 (e) :
    evaluate check_e58a39aaac9d_42 e = .opposed ↔ Violated check_e58a39aaac9d_42 e :=
  conflict_iff _ _
example : tests check_e58a39aaac9d_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第四十八条（节选）　有关部门对采用非强制性手段能够达到行政管理目的的，不得实施行政强制；
分句条件禁止
-/
def check_e58a39aaac9d_48 : Branch := ⟨.b, "有关部门对采用非强制性手段能够达到行政管理目的的", "", "实施行政强制", ""⟩
theorem rule_e58a39aaac9d_48 (e) :
    evaluate check_e58a39aaac9d_48 e = .opposed ↔ Violated check_e58a39aaac9d_48 e :=
  conflict_iff _ _
example : tests check_e58a39aaac9d_48 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901953ad451883fe8
原文节选
第五十六条（节选）　本市各级人民政府和有关部门应当严格履行向市场主体依法作出的政策承诺、依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。
义务与禁止
-/
def check_e58a39aaac9d_56 : Branch := ⟨.db, "", "本市各级人民政府和有关部门", "严格履行向市场主体依法作出的政策承诺、依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约"⟩
theorem rule_e58a39aaac9d_56 (e) :
    evaluate check_e58a39aaac9d_56 e = .opposed ↔ Violated check_e58a39aaac9d_56 e :=
  conflict_iff _ _
example : tests check_e58a39aaac9d_56 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《扬州市住宅小区电动自行车充电安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819150444501919d888931331a
原文节选
第七条（节选）　在室内场所设置的，应当采取防火防烟分隔措施。
分句条件义务
-/
def check_66d0d0cc69d0_7 : Branch := ⟨.d, "在室内场所设置的", "", "采取防火防烟分隔措施", ""⟩
theorem rule_66d0d0cc69d0_7 (e) :
    evaluate check_66d0d0cc69d0_7 e = .opposed ↔ Violated check_66d0d0cc69d0_7 e :=
  conflict_iff _ _
example : tests check_66d0d0cc69d0_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第十八条（节选）　由非业主成员担任的，应当在业主成员中明确一名副主任。
分句条件义务
-/
def check_e2d6534afc19_18 : Branch := ⟨.d, "由非业主成员担任的", "", "在业主成员中明确一名副主任", ""⟩
theorem rule_e2d6534afc19_18 (e) :
    evaluate check_e2d6534afc19_18 e = .opposed ↔ Violated check_e2d6534afc19_18 e :=
  conflict_iff _ _
example : tests check_e2d6534afc19_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第二十二条（节选）　在物业管理活动中，业主大会、业主委员会或者物业管理委员会应当积极配合、支持社区居（村）民委员会开展工作，并接受其指导和监督。
条件下的两项义务
-/
def check_e2d6534afc19_22 : Branch := ⟨.dd, "在物业管理活动中", "业主大会、业主委员会或者物业管理委员会", "积极配合、支持社区居（村）民委员会开展工作", "接受其指导和监督"⟩
theorem rule_e2d6534afc19_22 (e) :
    evaluate check_e2d6534afc19_22 e = .opposed ↔ Violated check_e2d6534afc19_22 e :=
  conflict_iff _ _
example : tests check_e2d6534afc19_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56fcd4ef218a
原文节选
第五十一条（节选）　公共收益由物业服务企业管理的，物业服务企业应当单独列账；
分句条件义务
-/
def check_e2d6534afc19_51 : Branch := ⟨.d, "公共收益由物业服务企业管理的", "物业服务企业", "单独列账", ""⟩
theorem rule_e2d6534afc19_51 (e) :
    evaluate check_e2d6534afc19_51 e = .opposed ↔ Violated check_e2d6534afc19_51 e :=
  conflict_iff _ _
example : tests check_e2d6534afc19_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195414b28b76c08
原文节选
第十七条（节选）　中考、高考期间，有关部门应当在特定区域实施道路交通和噪声管理措施，并提前向社会公告。
条件下的两项义务
-/
def check_f52c6c48e12c_17 : Branch := ⟨.dd, "中考、高考期间", "有关部门", "在特定区域实施道路交通和噪声管理措施", "提前向社会公告"⟩
theorem rule_f52c6c48e12c_17 (e) :
    evaluate check_f52c6c48e12c_17 e = .opposed ↔ Violated check_f52c6c48e12c_17 e :=
  conflict_iff _ _
example : tests check_f52c6c48e12c_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第八条（节选）　市公园体系发展和保护规划经市人民政府批准后，任何单位和个人不得擅自变更；
分句条件禁止
-/
def check_8f2a63b7cb35_8 : Branch := ⟨.b, "市公园体系发展和保护规划经市人民政府批准后", "任何单位和个人", "擅自变更", ""⟩
theorem rule_8f2a63b7cb35_8 (e) :
    evaluate check_8f2a63b7cb35_8 e = .opposed ↔ Violated check_8f2a63b7cb35_8 e :=
  conflict_iff _ _
example : tests check_8f2a63b7cb35_8 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第十四条（节选）　新建、改建、扩建公园的，建设单位应当根据市公园体系发展和保护专项规划，组织编制公园设计方案。
分句条件义务
-/
def check_8f2a63b7cb35_14 : Branch := ⟨.d, "新建、改建、扩建公园的", "建设单位", "根据市公园体系发展和保护专项规划，组织编制公园设计方案", ""⟩
theorem rule_8f2a63b7cb35_14 (e) :
    evaluate check_8f2a63b7cb35_14 e = .opposed ↔ Violated check_8f2a63b7cb35_14 e :=
  conflict_iff _ _
example : tests check_8f2a63b7cb35_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e53b27285d
原文节选
第二十九条（节选）　不予改正的，公园建设单位应当及时变更管护单位。
分句条件义务
-/
def check_8f2a63b7cb35_29 : Branch := ⟨.d, "不予改正的", "公园建设单位", "及时变更管护单位", ""⟩
theorem rule_8f2a63b7cb35_29 (e) :
    evaluate check_8f2a63b7cb35_29 e = .opposed ↔ Violated check_8f2a63b7cb35_29 e :=
  conflict_iff _ _
example : tests check_8f2a63b7cb35_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f61e87fd65a9a
原文节选
第十三条（节选）　提出立法计划项目建议的，应当报送项目建议书和地方性法规建议稿。
分句条件义务
-/
def check_3416fc61315e_13 : Branch := ⟨.d, "提出立法计划项目建议的", "", "报送项目建议书和地方性法规建议稿", ""⟩
theorem rule_3416fc61315e_13 (e) :
    evaluate check_3416fc61315e_13 e = .opposed ↔ Violated check_3416fc61315e_13 e :=
  conflict_iff _ _
example : tests check_3416fc61315e_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a084e4bf9e2852
原文节选
第十四条（节选）　超过三个月的，应当进行绿化、铺装或者遮盖。
分句条件义务
-/
def check_6a78c034ec17_14 : Branch := ⟨.d, "超过三个月的", "", "进行绿化、铺装或者遮盖", ""⟩
theorem rule_6a78c034ec17_14 (e) :
    evaluate check_6a78c034ec17_14 e = .opposed ↔ Violated check_6a78c034ec17_14 e :=
  conflict_iff _ _
example : tests check_6a78c034ec17_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501892a1332c25abb
原文节选
第十八条（节选）　遇有交通警察现场指挥时，应当按照交通警察的指挥通行；
分句条件义务
-/
def check_8833c3937c2f_18 : Branch := ⟨.d, "遇有交通警察现场指挥时", "", "按照交通警察的指挥通行", ""⟩
theorem rule_8833c3937c2f_18 (e) :
    evaluate check_8833c3937c2f_18 e = .opposed ↔ Violated check_8833c3937c2f_18 e :=
  conflict_iff _ _
example : tests check_8833c3937c2f_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d6b0e254036e
原文节选
第四十五条（节选）　未取得质量标准等级的，不得使用质量等级标识进行经营活动，不得使用与质量等级标识相似的文字、符号进行虚假宣传。
条件下的两项禁止
-/
def check_b96a6069c042_45 : Branch := ⟨.bb, "未取得质量标准等级的", "", "使用质量等级标识进行经营活动", "使用与质量等级标识相似的文字、符号进行虚假宣传"⟩
theorem rule_b96a6069c042_45 (e) :
    evaluate check_b96a6069c042_45 e = .opposed ↔ Violated check_b96a6069c042_45 e :=
  conflict_iff _ _
example : tests check_b96a6069c042_45 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第十七条（节选）　雨污分流改造暂不具备条件的，应当采取沿河设置截污管道等有效截污措施。
分句条件义务
-/
def check_dbd6dfd775c8_17 : Branch := ⟨.d, "雨污分流改造暂不具备条件的", "", "采取沿河设置截污管道等有效截污措施", ""⟩
theorem rule_dbd6dfd775c8_17 (e) :
    evaluate check_dbd6dfd775c8_17 e = .opposed ↔ Violated check_dbd6dfd775c8_17 e :=
  conflict_iff _ _
example : tests check_dbd6dfd775c8_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第二十七条（节选）　对不符合国家和省有关规定的，应当依法处理。
分句条件义务
-/
def check_dbd6dfd775c8_27 : Branch := ⟨.d, "对不符合国家和省有关规定的", "", "依法处理", ""⟩
theorem rule_dbd6dfd775c8_27 (e) :
    evaluate check_dbd6dfd775c8_27 e = .opposed ↔ Violated check_dbd6dfd775c8_27 e :=
  conflict_iff _ _
example : tests check_dbd6dfd775c8_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601858531f66a1349
原文节选
第三十五条（节选）　损毁河道及其配套工程设施的，应当负责修复、恢复或者承担代为修复、恢复费用；
分句条件义务
-/
def check_dbd6dfd775c8_35 : Branch := ⟨.d, "损毁河道及其配套工程设施的", "", "负责修复、恢复或者承担代为修复、恢复费用", ""⟩
theorem rule_dbd6dfd775c8_35 (e) :
    evaluate check_dbd6dfd775c8_35 e = .opposed ↔ Violated check_dbd6dfd775c8_35 e :=
  conflict_iff _ _
example : tests check_dbd6dfd775c8_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文节选
第七条（节选）　编制道路、绿地、水系、防洪、排水防涝、山体保护、雨水等专项规划时，应当与海绵城市专项规划相协调；
分句条件义务
-/
def check_1085ac98ba93_7 : Branch := ⟨.d, "编制道路、绿地、水系、防洪、排水防涝、山体保护、雨水等专项规划时", "", "与海绵城市专项规划相协调", ""⟩
theorem rule_1085ac98ba93_7 (e) :
    evaluate check_1085ac98ba93_7 e = .opposed ↔ Violated check_1085ac98ba93_7 e :=
  conflict_iff _ _
example : tests check_1085ac98ba93_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文节选
第十条（节选）　市、县（市、区）自然资源和规划主管部门在供应城市建设用地时，应当将同级住房和城乡建设部门明确的海绵城市建设管控要求纳入土地规划条件；
分句条件义务
-/
def check_1085ac98ba93_10 : Branch := ⟨.d, "市、县（市、区）自然资源和规划主管部门在供应城市建设用地时", "", "将同级住房和城乡建设部门明确的海绵城市建设管控要求纳入土地规划条件", ""⟩
theorem rule_1085ac98ba93_10 (e) :
    evaluate check_1085ac98ba93_10 e = .opposed ↔ Violated check_1085ac98ba93_10 e :=
  conflict_iff _ _
example : tests check_1085ac98ba93_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a56f6a682214a
原文节选
第十七条（节选）　建设项目竣工验收合格的，建设单位应当将海绵城市设施以及相关资料移交运行维护单位；
分句条件义务
-/
def check_1085ac98ba93_17 : Branch := ⟨.d, "建设项目竣工验收合格的", "建设单位", "将海绵城市设施以及相关资料移交运行维护单位", ""⟩
theorem rule_1085ac98ba93_17 (e) :
    evaluate check_1085ac98ba93_17 e = .opposed ↔ Violated check_1085ac98ba93_17 e :=
  conflict_iff _ _
example : tests check_1085ac98ba93_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第二十九条（节选）　存在空间、结构等客观条件限制的，应当符合省住房和城乡建设部门会同有关部门制定的消防技术要点，并不得低于原建造、改造时的国家工程建设消防技术标准。
条件下的义务与禁止
-/
def check_7479e7864e22_29 : Branch := ⟨.db, "存在空间、结构等客观条件限制的", "", "符合省住房和城乡建设部门会同有关部门制定的消防技术要点", "低于原建造、改造时的国家工程建设消防技术标准"⟩
theorem rule_7479e7864e22_29 (e) :
    evaluate check_7479e7864e22_29 e = .opposed ↔ Violated check_7479e7864e22_29 e :=
  conflict_iff _ _
example : tests check_7479e7864e22_29 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c97a5786f4eb3
原文节选
第三十四条（节选）　生产经营性场所使用燃气的，应当安装可燃气体报警装置，并保障其正常使用。
条件下的两项义务
-/
def check_7479e7864e22_34 : Branch := ⟨.dd, "生产经营性场所使用燃气的", "", "安装可燃气体报警装置", "保障其正常使用"⟩
theorem rule_7479e7864e22_34 (e) :
    evaluate check_7479e7864e22_34 e = .opposed ↔ Violated check_7479e7864e22_34 e :=
  conflict_iff _ _
example : tests check_7479e7864e22_34 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084e591d43507
原文节选
第十三条（节选）　已有的生活垃圾分类收集设施不符合建设规范的，应当予以改造；
分句条件义务
-/
def check_de53272b50a8_13 : Branch := ⟨.d, "已有的生活垃圾分类收集设施不符合建设规范的", "", "予以改造", ""⟩
theorem rule_de53272b50a8_13 (e) :
    evaluate check_de53272b50a8_13 e = .opposed ↔ Violated check_de53272b50a8_13 e :=
  conflict_iff _ _
example : tests check_de53272b50a8_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市老年人优待条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b32c95201a38
原文节选
第八条（节选）　需要申请的，应当公示申请条件、程序和需要提供的材料等。
分句条件义务
-/
def check_cf29c02bb1a5_8 : Branch := ⟨.d, "需要申请的", "", "公示申请条件、程序和需要提供的材料等", ""⟩
theorem rule_cf29c02bb1a5_8 (e) :
    evaluate check_cf29c02bb1a5_8 e = .opposed ↔ Violated check_cf29c02bb1a5_8 e :=
  conflict_iff _ _
example : tests check_cf29c02bb1a5_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第九条（节选）　确需对风景名胜区规划的内容进行调整或者修改的，应当依照法定程序进行。
分句条件义务
-/
def check_d20a6d265fb1_9 : Branch := ⟨.d, "确需对风景名胜区规划的内容进行调整或者修改的", "", "依照法定程序进行", ""⟩
theorem rule_d20a6d265fb1_9 (e) :
    evaluate check_d20a6d265fb1_9 e = .opposed ↔ Violated check_d20a6d265fb1_9 e :=
  conflict_iff _ _
example : tests check_d20a6d265fb1_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《扬州市蜀冈-瘦西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b738701800de0
原文节选
第十条（节选）　编制专项规划涉及风景名胜区的，应当与风景名胜区规划相衔接，并征求风景名胜区管委会的意见。
条件下的两项义务
-/
def check_d20a6d265fb1_10 : Branch := ⟨.dd, "编制专项规划涉及风景名胜区的", "", "与风景名胜区规划相衔接", "征求风景名胜区管委会的意见"⟩
theorem rule_d20a6d265fb1_10 (e) :
    evaluate check_d20a6d265fb1_10 e = .opposed ↔ Violated check_d20a6d265fb1_10 e :=
  conflict_iff _ _
example : tests check_d20a6d265fb1_10 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
