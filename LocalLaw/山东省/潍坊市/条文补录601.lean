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

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第十八条（节选）　不能即时答复的，应当及时、准确转交承办单位办理。
分句条件义务
-/
def check_fd39b590c43e_18 : Branch := ⟨.d, "不能即时答复的", "", "及时、准确转交承办单位办理", ""⟩
theorem rule_fd39b590c43e_18 (e) :
    evaluate check_fd39b590c43e_18 e = .opposed ↔ Violated check_fd39b590c43e_18 e :=
  conflict_iff _ _
example : tests check_fd39b590c43e_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a5c0ba52738
原文节选
第二十四条（节选）　县（市、区）人民政府在承办热线事项时，应当根据镇人民政府、街道办事处属地管理事项责任清单确定责任主体，不得将县（市、区）人民政府工作部门职责范围内的热线事项交由镇人民政府、街道办事处承担。
条件下的义务与禁止
-/
def check_fd39b590c43e_24 : Branch := ⟨.db, "县（市、区）人民政府在承办热线事项时", "", "根据镇人民政府、街道办事处属地管理事项责任清单确定责任主体", "将县（市、区）人民政府工作部门职责范围内的热线事项交由镇人民政府、街道办事处承担"⟩
theorem rule_fd39b590c43e_24 (e) :
    evaluate check_fd39b590c43e_24 e = .opposed ↔ Violated check_fd39b590c43e_24 e :=
  conflict_iff _ _
example : tests check_fd39b590c43e_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cafb6229f0880
原文节选
第十七条（节选）　因自然灾害、事故灾难或者公共卫生事件等重大突发事件造成市场主体普遍性生产经营困难的，市、县（市、区）人民政府及有关部门应当依法采取救助、补偿、减免等帮扶措施，为市场主体纾困解难。
分句条件义务
-/
def check_a219ed69cdee_17 : Branch := ⟨.d, "因自然灾害、事故灾难或者公共卫生事件等重大突发事件造成市场主体普遍性生产经营困难的", "市、县（市、区）人民政府及有关部门", "依法采取救助、补偿、减免等帮扶措施，为市场主体纾困解难", ""⟩
theorem rule_a219ed69cdee_17 (e) :
    evaluate check_a219ed69cdee_17 e = .opposed ↔ Violated check_a219ed69cdee_17 e :=
  conflict_iff _ _
example : tests check_a219ed69cdee_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第二十条（节选）　临时决定举办的，应当于活动举办三十日前书面告知本级会展业主管部门。
分句条件义务
-/
def check_f2fc287c1390_20 : Branch := ⟨.d, "临时决定举办的", "", "于活动举办三十日前书面告知本级会展业主管部门", ""⟩
theorem rule_f2fc287c1390_20 (e) :
    evaluate check_f2fc287c1390_20 e = .opposed ↔ Violated check_f2fc287c1390_20 e :=
  conflict_iff _ _
example : tests check_f2fc287c1390_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第二十四条（节选）　招展信息发布后，举办单位不得擅自变更会展的名称、主题、范围、时间、地点等事项或者取消会展活动；
分句条件禁止
-/
def check_f2fc287c1390_24 : Branch := ⟨.b, "招展信息发布后", "举办单位", "擅自变更会展的名称、主题、范围、时间、地点等事项或者取消会展活动", ""⟩
theorem rule_f2fc287c1390_24 (e) :
    evaluate check_f2fc287c1390_24 e = .opposed ↔ Violated check_f2fc287c1390_24 e :=
  conflict_iff _ _
example : tests check_f2fc287c1390_24 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市会展业促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016bac5fa3562aed
原文节选
第二十七条（节选）　参展单位应当履行参展合同义务，不得转售、倒卖展位。
义务与禁止
-/
def check_f2fc287c1390_27 : Branch := ⟨.db, "", "参展单位", "履行参展合同义务", "转售、倒卖展位"⟩
theorem rule_f2fc287c1390_27 (e) :
    evaluate check_f2fc287c1390_27 e = .opposed ↔ Violated check_f2fc287c1390_27 e :=
  conflict_iff _ _
example : tests check_f2fc287c1390_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第七条（节选）　确需变更的，应当报原批准机关批准。
分句条件义务
-/
def check_b895a1a5951d_7 : Branch := ⟨.d, "确需变更的", "", "报原批准机关批准", ""⟩
theorem rule_b895a1a5951d_7 (e) :
    evaluate check_b895a1a5951d_7 e = .opposed ↔ Violated check_b895a1a5951d_7 e :=
  conflict_iff _ _
example : tests check_b895a1a5951d_7 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第十七条（节选）　新建民用建筑和既有民用建筑热计量改造时，应当在建筑物热力入口处设置热量表，作为该建筑物采暖耗热量的热量结算点。
分句条件义务
-/
def check_b895a1a5951d_17 : Branch := ⟨.d, "新建民用建筑和既有民用建筑热计量改造时", "", "在建筑物热力入口处设置热量表，作为该建筑物采暖耗热量的热量结算点", ""⟩
theorem rule_b895a1a5951d_17 (e) :
    evaluate check_b895a1a5951d_17 e = .opposed ↔ Violated check_b895a1a5951d_17 e :=
  conflict_iff _ _
example : tests check_b895a1a5951d_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177eca993e70794
原文节选
第三十一条（节选）　不符合相关行业标准和规范的，应当进行改造。
分句条件义务
-/
def check_b895a1a5951d_31 : Branch := ⟨.d, "不符合相关行业标准和规范的", "", "进行改造", ""⟩
theorem rule_b895a1a5951d_31 (e) :
    evaluate check_b895a1a5951d_31 e = .opposed ↔ Violated check_b895a1a5951d_31 e :=
  conflict_iff _ _
example : tests check_b895a1a5951d_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市出租汽车经营服务管理若干规定》
https://flk.npc.gov.cn/detail?id=ff80818182b59eac0182c453e8dd14ff
原文节选
第六条（节选）　无法找到失主的，应当在二十四小时内交给出租汽车经营者或者有关部门处理。
分句条件义务
-/
def check_c545c05869d9_6 : Branch := ⟨.d, "无法找到失主的", "", "在二十四小时内交给出租汽车经营者或者有关部门处理", ""⟩
theorem rule_c545c05869d9_6 (e) :
    evaluate check_c545c05869d9_6 e = .opposed ↔ Violated check_c545c05869d9_6 e :=
  conflict_iff _ _
example : tests check_c545c05869d9_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192c2660d293c24
原文节选
第三十二条（节选）　涉及重大事件的，应当及时向县（市、区）人民政府报告。
分句条件义务
-/
def check_25ca18dd5896_32 : Branch := ⟨.d, "涉及重大事件的", "", "及时向县（市、区）人民政府报告", ""⟩
theorem rule_25ca18dd5896_32 (e) :
    evaluate check_25ca18dd5896_32 e = .opposed ↔ Violated check_25ca18dd5896_32 e :=
  conflict_iff _ _
example : tests check_25ca18dd5896_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市居家和社区养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b3573210a31c0
原文节选
第十五条（节选）　新建的城镇居住区配套社区养老服务设施权属已确定归属政府的，建设单位应当按照约定的移交方式，自竣工验收合格之日起三个月内移交给所在地县（市、区）人民政府民政部门统一管理使用。
分句条件义务
-/
def check_00a3dc253861_15 : Branch := ⟨.d, "新建的城镇居住区配套社区养老服务设施权属已确定归属政府的", "建设单位", "按照约定的移交方式，自竣工验收合格之日起三个月内移交给所在地县（市、区）人民政府民政部门统一管理使用", ""⟩
theorem rule_00a3dc253861_15 (e) :
    evaluate check_00a3dc253861_15 e = .opposed ↔ Violated check_00a3dc253861_15 e :=
  conflict_iff _ _
example : tests check_00a3dc253861_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第二十六条（节选）　确需进行作业的，应当对作业区与生产经营区实行有效防火分隔，并落实相关消防安全防范措施。
条件下的两项义务
-/
def check_7e65bc0b89c6_26 : Branch := ⟨.dd, "确需进行作业的", "", "对作业区与生产经营区实行有效防火分隔", "落实相关消防安全防范措施"⟩
theorem rule_7e65bc0b89c6_26 (e) :
    evaluate check_7e65bc0b89c6_26 e = .opposed ↔ Violated check_7e65bc0b89c6_26 e :=
  conflict_iff _ _
example : tests check_7e65bc0b89c6_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c547d4b5053d1
原文节选
第二十九条（节选）　已经消防设计审查验收或者备案的建设工程发生改建、扩建、改变使用性质等情形的，建设单位应当依法办理相关手续，重新申请消防设计审查验收或者备案。
分句条件义务
-/
def check_7e65bc0b89c6_29 : Branch := ⟨.d, "已经消防设计审查验收或者备案的建设工程发生改建、扩建、改变使用性质等情形的", "建设单位", "依法办理相关手续，重新申请消防设计审查验收或者备案", ""⟩
theorem rule_7e65bc0b89c6_29 (e) :
    evaluate check_7e65bc0b89c6_29 e = .opposed ↔ Violated check_7e65bc0b89c6_29 e :=
  conflict_iff _ _
example : tests check_7e65bc0b89c6_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707625a64a0164
原文节选
第六条（节选）　重大节庆活动需要举办焰火晚会或者焰火燃放活动的，应当按照分级管理的规定，依法向公安机关提出申请。
分句条件义务
-/
def check_ae4d5ca44e71_6 : Branch := ⟨.d, "重大节庆活动需要举办焰火晚会或者焰火燃放活动的", "", "按照分级管理的规定，依法向公安机关提出申请", ""⟩
theorem rule_ae4d5ca44e71_6 (e) :
    evaluate check_ae4d5ca44e71_6 e = .opposed ↔ Violated check_ae4d5ca44e71_6 e :=
  conflict_iff _ _
example : tests check_ae4d5ca44e71_6 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707625a64a0164
原文节选
第十条（节选）　制止无效的，应当及时向公安机关报告。
分句条件义务
-/
def check_ae4d5ca44e71_10 : Branch := ⟨.d, "制止无效的", "", "及时向公安机关报告", ""⟩
theorem rule_ae4d5ca44e71_10 (e) :
    evaluate check_ae4d5ca44e71_10 e = .opposed ↔ Violated check_ae4d5ca44e71_10 e :=
  conflict_iff _ _
example : tests check_ae4d5ca44e71_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第十六条（节选）　尚未充分利用的，不得在物业服务区域内占用业主共有的道路或者其他场地设置规划以外的车位。
分句条件禁止
-/
def check_979647aa11db_16 : Branch := ⟨.b, "尚未充分利用的", "", "在物业服务区域内占用业主共有的道路或者其他场地设置规划以外的车位", ""⟩
theorem rule_979647aa11db_16 (e) :
    evaluate check_979647aa11db_16 e = .opposed ↔ Violated check_979647aa11db_16 e :=
  conflict_iff _ _
example : tests check_979647aa11db_16 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24dadc0e1fc2
原文节选
第六十三条（节选）　房屋转让时，出让人应当告知买受人住宅专项维修资金交存及使用情况；
分句条件义务
-/
def check_979647aa11db_63 : Branch := ⟨.d, "房屋转让时", "出让人", "告知买受人住宅专项维修资金交存及使用情况", ""⟩
theorem rule_979647aa11db_63 (e) :
    evaluate check_979647aa11db_63 e = .opposed ↔ Violated check_979647aa11db_63 e :=
  conflict_iff _ _
example : tests check_979647aa11db_63 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170761777e50097
原文节选
第三十六条（节选）　电梯检验检测机构在实施检验检测活动中发现重大问题或者严重事故隐患的，应当及时书面告知电梯使用单位，并报告电梯所在地特种设备安全监督管理部门。
条件下的两项义务
-/
def check_fc4a37c559f5_36 : Branch := ⟨.dd, "电梯检验检测机构在实施检验检测活动中发现重大问题或者严重事故隐患的", "", "及时书面告知电梯使用单位", "报告电梯所在地特种设备安全监督管理部门"⟩
theorem rule_fc4a37c559f5_36 (e) :
    evaluate check_fc4a37c559f5_36 e = .opposed ↔ Violated check_fc4a37c559f5_36 e :=
  conflict_iff _ _
example : tests check_fc4a37c559f5_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市禁用限用剧毒高毒农药条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101707619a30800c0
原文节选
第十四条（节选）　定点经营单位在采购时，应当查验产品包装、标签、产品质量检验合格证以及有关许可证明文件，不得向未取得农药生产许可证的农药生产企业或者未取得农药经营许可证的其他农药经营者采购剧毒、高毒农药。
条件下的义务与禁止
-/
def check_0f345feee653_14 : Branch := ⟨.db, "定点经营单位在采购时", "", "查验产品包装、标签、产品质量检验合格证以及有关许可证明文件", "向未取得农药生产许可证的农药生产企业或者未取得农药经营许可证的其他农药经营者采购剧毒、高毒农药"⟩
theorem rule_0f345feee653_14 (e) :
    evaluate check_0f345feee653_14 e = .opposed ↔ Violated check_0f345feee653_14 e :=
  conflict_iff _ _
example : tests check_0f345feee653_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市红色文化资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a13eb50060bf6
原文节选
第二十四条（节选）　发生突发事件造成或者可能造成红色文化资源重大损失时，保护责任人应当立即采取救护措施，并及时向所在地人民政府报告。
条件下的两项义务
-/
def check_0aed0c475d80_24 : Branch := ⟨.dd, "发生突发事件造成或者可能造成红色文化资源重大损失时", "保护责任人", "立即采取救护措施", "及时向所在地人民政府报告"⟩
theorem rule_0aed0c475d80_24 (e) :
    evaluate check_0aed0c475d80_24 e = .opposed ↔ Violated check_0aed0c475d80_24 e :=
  conflict_iff _ _
example : tests check_0aed0c475d80_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第十九条（节选）　道路交通安全设施达不到规定标准的，不得通过竣工验收。
分句条件禁止
-/
def check_3b38080ff161_19 : Branch := ⟨.b, "道路交通安全设施达不到规定标准的", "", "通过竣工验收", ""⟩
theorem rule_3b38080ff161_19 (e) :
    evaluate check_3b38080ff161_19 e = .opposed ↔ Violated check_3b38080ff161_19 e :=
  conflict_iff _ _
example : tests check_3b38080ff161_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第二十三条（节选）　尚未拓宽的，应当设置警示灯、警示标志或者安全防护设施。
分句条件义务
-/
def check_3b38080ff161_23 : Branch := ⟨.d, "尚未拓宽的", "", "设置警示灯、警示标志或者安全防护设施", ""⟩
theorem rule_3b38080ff161_23 (e) :
    evaluate check_3b38080ff161_23 e = .opposed ↔ Violated check_3b38080ff161_23 e :=
  conflict_iff _ _
example : tests check_3b38080ff161_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第三十条（节选）　公安机关交通管理部门施划或者调整道路停车泊位时，应当征求周边单位、居民的意见，并向社会公示。
条件下的两项义务
-/
def check_3b38080ff161_30 : Branch := ⟨.dd, "公安机关交通管理部门施划或者调整道路停车泊位时", "", "征求周边单位、居民的意见", "向社会公示"⟩
theorem rule_3b38080ff161_30 (e) :
    evaluate check_3b38080ff161_30 e = .opposed ↔ Violated check_3b38080ff161_30 e :=
  conflict_iff _ _
example : tests check_3b38080ff161_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第五十条（节选）　遇有停车信号时，应当停车等候，不得从路口外绕行。
条件下的义务与禁止
-/
def check_3b38080ff161_50 : Branch := ⟨.db, "遇有停车信号时", "", "停车等候", "从路口外绕行"⟩
theorem rule_3b38080ff161_50 (e) :
    evaluate check_3b38080ff161_50 e = .opposed ↔ Violated check_3b38080ff161_50 e :=
  conflict_iff _ _
example : tests check_3b38080ff161_50 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第五十六条（节选）　医疗机构应当及时抢救道路交通事故中的受伤人员，不得因抢救费用未及时支付而拖延救治。
义务与禁止
-/
def check_3b38080ff161_56 : Branch := ⟨.db, "", "医疗机构", "及时抢救道路交通事故中的受伤人员", "因抢救费用未及时支付而拖延救治"⟩
theorem rule_3b38080ff161_56 (e) :
    evaluate check_3b38080ff161_56 e = .opposed ↔ Violated check_3b38080ff161_56 e :=
  conflict_iff _ _
example : tests check_3b38080ff161_56 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《潍坊市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186a124e87d5f5d
原文节选
第五十七条（节选）　在城市快速路上发生交通事故造成路灯、供电、通讯及其他公共设施损坏的，应当立即报警等候处理；
分句条件义务
-/
def check_3b38080ff161_57 : Branch := ⟨.d, "在城市快速路上发生交通事故造成路灯、供电、通讯及其他公共设施损坏的", "", "立即报警等候处理", ""⟩
theorem rule_3b38080ff161_57 (e) :
    evaluate check_3b38080ff161_57 e = .opposed ↔ Violated check_3b38080ff161_57 e :=
  conflict_iff _ _
example : tests check_3b38080ff161_57 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
