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

/- 《山西省一枚印章管审批条例》
https://flk.npc.gov.cn/detail?id=ff808181799def980179ad29b81c14b5
原文节选
第二十条（节选）　行政审批事项依据的相关法律、法规和规章发生变化的，省、设区的市人民政府有关部门应当及时以书面形式通知集中审批部门，并提出明确的执行意见；
条件下的两项义务
-/
def check_674456536423_20 : Branch := ⟨.dd, "行政审批事项依据的相关法律、法规和规章发生变化的", "省、设区的市人民政府有关部门", "及时以书面形式通知集中审批部门", "提出明确的执行意见"⟩
theorem rule_674456536423_20 (e) :
    evaluate check_674456536423_20 e = .opposed ↔ Violated check_674456536423_20 e :=
  conflict_iff _ _
example : tests check_674456536423_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省万家寨引黄工程保护条例》
https://flk.npc.gov.cn/detail?id=ff808081774c72b3017766d99eee11b7
原文节选
第十三条（节选）　需要临时使用工程管理范围以外土地的，应当依法签订临时使用土地合同，并按照合同的约定支付临时使用土地补偿费。
条件下的两项义务
-/
def check_8e94426cd2ad_13 : Branch := ⟨.dd, "需要临时使用工程管理范围以外土地的", "", "依法签订临时使用土地合同", "按照合同的约定支付临时使用土地补偿费"⟩
theorem rule_8e94426cd2ad_13 (e) :
    evaluate check_8e94426cd2ad_13 e = .opposed ↔ Violated check_8e94426cd2ad_13 e :=
  conflict_iff _ _
example : tests check_8e94426cd2ad_13 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省专利实施和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f4f98b3b38e7
原文节选
第十三条（节选）　涉及国有资产的，应当按照国有资产管理的有关规定办理。
分句条件义务
-/
def check_917fbf72c0e2_13 : Branch := ⟨.d, "涉及国有资产的", "", "按照国有资产管理的有关规定办理", ""⟩
theorem rule_917fbf72c0e2_13 (e) :
    evaluate check_917fbf72c0e2_13 e = .opposed ↔ Violated check_917fbf72c0e2_13 e :=
  conflict_iff _ _
example : tests check_917fbf72c0e2_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a9e20c973ff
原文节选
第十九条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_adb3eff7335a_19 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_adb3eff7335a_19 (e) :
    evaluate check_adb3eff7335a_19 e = .opposed ↔ Violated check_adb3eff7335a_19 e :=
  conflict_iff _ _
example : tests check_adb3eff7335a_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省五台山文化景观保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190a64c1a3556b3
原文节选
第十九条（节选）　文物建筑已经全部损坏的，应当实施遗址保护，不得在原址重建；
条件下的义务与禁止
-/
def check_92055c2e7f47_19 : Branch := ⟨.db, "文物建筑已经全部损坏的", "", "实施遗址保护", "在原址重建"⟩
theorem rule_92055c2e7f47_19 (e) :
    evaluate check_92055c2e7f47_19 e = .opposed ↔ Violated check_92055c2e7f47_19 e :=
  conflict_iff _ _
example : tests check_92055c2e7f47_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941a979b7465f5
原文节选
第二十七条（节选）　利用高射炮、火箭发射装置实施人工影响天气作业的，应当根据法律、法规的规定和有关标准绘制作业安全射界图，并在安全射界范围内实施作业。
条件下的两项义务
-/
def check_996a88de39fe_27 : Branch := ⟨.dd, "利用高射炮、火箭发射装置实施人工影响天气作业的", "", "根据法律、法规的规定和有关标准绘制作业安全射界图", "在安全射界范围内实施作业"⟩
theorem rule_996a88de39fe_27 (e) :
    evaluate check_996a88de39fe_27 e = .opposed ↔ Violated check_996a88de39fe_27 e :=
  conflict_iff _ _
example : tests check_996a88de39fe_27 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第十九条（节选）　需要两个以上单位共同办理的，应当明确主办单位和协办单位。
分句条件义务
-/
def check_3cdd77cc9c63_19 : Branch := ⟨.d, "需要两个以上单位共同办理的", "", "明确主办单位和协办单位", ""⟩
theorem rule_3cdd77cc9c63_19 (e) :
    evaluate check_3cdd77cc9c63_19 e = .opposed ↔ Violated check_3cdd77cc9c63_19 e :=
  conflict_iff _ _
example : tests check_3cdd77cc9c63_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第三十八条（节选）　需要重点办理的建议、批评和意见由两个以上承办单位共同办理的，主办单位应当主动加强与协办单位的沟通协商；
分句条件义务
-/
def check_3cdd77cc9c63_38 : Branch := ⟨.d, "需要重点办理的建议、批评和意见由两个以上承办单位共同办理的", "主办单位", "主动加强与协办单位的沟通协商", ""⟩
theorem rule_3cdd77cc9c63_38 (e) :
    evaluate check_3cdd77cc9c63_38 e = .opposed ↔ Violated check_3cdd77cc9c63_38 e :=
  conflict_iff _ _
example : tests check_3cdd77cc9c63_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省人民代表大会代表建议、批评和意见的提出和处理办法》
https://flk.npc.gov.cn/detail?id=ff8081817b338e72017b37db7c1f083a
原文节选
第四十四条（节选）　代表要求询问、约见的，人事代表工作委员会应当联系。
分句条件义务
-/
def check_3cdd77cc9c63_44 : Branch := ⟨.d, "代表要求询问、约见的", "人事代表工作委员会", "联系", ""⟩
theorem rule_3cdd77cc9c63_44 (e) :
    evaluate check_3cdd77cc9c63_44 e = .opposed ↔ Violated check_3cdd77cc9c63_44 e :=
  conflict_iff _ _
example : tests check_3cdd77cc9c63_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省人民代表大会及其常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892b2c0494f
原文节选
第十五条（节选）　逾期不报告的，应当予以通报。
分句条件义务
-/
def check_d67a9f2765f5_15 : Branch := ⟨.d, "逾期不报告的", "", "予以通报", ""⟩
theorem rule_d67a9f2765f5_15 (e) :
    evaluate check_d67a9f2765f5_15 e = .opposed ↔ Violated check_d67a9f2765f5_15 e :=
  conflict_iff _ _
example : tests check_d67a9f2765f5_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff80818189611b810189967719ac6396
原文节选
第十六条（节选）　常务委员会组成人员提出询问的，提请机关应当作出答复。
分句条件义务
-/
def check_8e9e37f1adf5_16 : Branch := ⟨.d, "常务委员会组成人员提出询问的", "提请机关", "作出答复", ""⟩
theorem rule_8e9e37f1adf5_16 (e) :
    evaluate check_8e9e37f1adf5_16 e = .opposed ↔ Violated check_8e9e37f1adf5_16 e :=
  conflict_iff _ _
example : tests check_8e9e37f1adf5_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec56893d6295b
原文节选
第十条（节选）　常委会会议举行前，常委会组成人员应当根据会议通知的建议议程进行必要的调查研究，做好审议准备。
分句条件义务
-/
def check_a752b9a72230_10 : Branch := ⟨.d, "常委会会议举行前", "常委会组成人员", "根据会议通知的建议议程进行必要的调查研究，做好审议准备", ""⟩
theorem rule_a752b9a72230_10 (e) :
    evaluate check_a752b9a72230_10 e = .opposed ↔ Violated check_a752b9a72230_10 e :=
  conflict_iff _ _
example : tests check_a752b9a72230_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec56893d6295b
原文节选
第十九条（节选）　常委会组成人员应当正确处理从事个人职业活动与执行职务的关系，不得利用其身份干预执法、干涉具体司法案件或者招标投标等经济活动牟取个人利益。
义务与禁止
-/
def check_a752b9a72230_19 : Branch := ⟨.db, "", "常委会组成人员", "正确处理从事个人职业活动与执行职务的关系", "利用其身份干预执法、干涉具体司法案件或者招标投标等经济活动牟取个人利益"⟩
theorem rule_a752b9a72230_19 (e) :
    evaluate check_a752b9a72230_19 e = .opposed ↔ Violated check_a752b9a72230_19 e :=
  conflict_iff _ _
example : tests check_a752b9a72230_19 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第十一条（节选）　常务委员会举行会议时，省人民政府、省监察委员会、省高级人民法院、省人民检察院的负责人应当列席会议。
分句条件义务
-/
def check_b7c33371cae0_11 : Branch := ⟨.d, "常务委员会举行会议时", "省人民政府、省监察委员会、省高级人民法院、省人民检察院的负责人", "列席会议", ""⟩
theorem rule_b7c33371cae0_11 (e) :
    evaluate check_b7c33371cae0_11 e = .opposed ↔ Violated check_b7c33371cae0_11 e :=
  conflict_iff _ _
example : tests check_b7c33371cae0_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第二十条（节选）　不提请常务委员会会议审议的，应当向常务委员会会议报告或者向提案人说明。
分句条件义务
-/
def check_b7c33371cae0_20 : Branch := ⟨.d, "不提请常务委员会会议审议的", "", "向常务委员会会议报告或者向提案人说明", ""⟩
theorem rule_b7c33371cae0_20 (e) :
    evaluate check_b7c33371cae0_20 e = .opposed ↔ Violated check_b7c33371cae0_20 e :=
  conflict_iff _ _
example : tests check_b7c33371cae0_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818bd2739d018bdc99d9e3396d
原文节选
第四十四条（节选）　质询案以口头答复的，应当由受质询机关的负责人到会答复；
分句条件义务
-/
def check_b7c33371cae0_44 : Branch := ⟨.d, "质询案以口头答复的", "", "由受质询机关的负责人到会答复", ""⟩
theorem rule_b7c33371cae0_44 (e) :
    evaluate check_b7c33371cae0_44 e = .opposed ↔ Violated check_b7c33371cae0_44 e :=
  conflict_iff _ _
example : tests check_b7c33371cae0_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818def527b018e2c7b60683e6b
原文节选
第六十六条（节选）　整改情况的报告在代表大会会议或者常务委员会会议上仍未获得批准的，提出该报告的机关的主要负责人应当辞职。
分句条件义务
-/
def check_0e2a86c0d302_66 : Branch := ⟨.d, "整改情况的报告在代表大会会议或者常务委员会会议上仍未获得批准的", "提出该报告的机关的主要负责人", "辞职", ""⟩
theorem rule_0e2a86c0d302_66 (e) :
    evaluate check_0e2a86c0d302_66 e = .opposed ↔ Violated check_0e2a86c0d302_66 e :=
  conflict_iff _ _
example : tests check_0e2a86c0d302_66 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第十三条（节选）　确需调整的，应当征得本人和企业工会的同意。
分句条件义务
-/
def check_fa111cf5f5b2_13 : Branch := ⟨.d, "确需调整的", "", "征得本人和企业工会的同意", ""⟩
theorem rule_fa111cf5f5b2_13 (e) :
    evaluate check_fa111cf5f5b2_13 e = .opposed ↔ Violated check_fa111cf5f5b2_13 e :=
  conflict_iff _ _
example : tests check_fa111cf5f5b2_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第十五条（节选）　协商代表应当保守在工资集体协商中知悉的企业商业秘密，不得有影响企业正常生产经营秩序的行为。
义务与禁止
-/
def check_fa111cf5f5b2_15 : Branch := ⟨.db, "", "协商代表", "保守在工资集体协商中知悉的企业商业秘密", "有影响企业正常生产经营秩序的行为"⟩
theorem rule_fa111cf5f5b2_15 (e) :
    evaluate check_fa111cf5f5b2_15 e = .opposed ↔ Violated check_fa111cf5f5b2_15 e :=
  conflict_iff _ _
example : tests check_fa111cf5f5b2_15 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a194443f
原文节选
第二十二条（节选）　记录人员应当如实记录，不得泄漏协商内容和企业商业秘密。
义务与禁止
-/
def check_fa111cf5f5b2_22 : Branch := ⟨.db, "", "记录人员", "如实记录", "泄漏协商内容和企业商业秘密"⟩
theorem rule_fa111cf5f5b2_22 (e) :
    evaluate check_fa111cf5f5b2_22 e = .opposed ↔ Violated check_fa111cf5f5b2_22 e :=
  conflict_iff _ _
example : tests check_fa111cf5f5b2_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省企业权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806416547f2
原文节选
第十九条（节选）　企业权益保护工作联席会议办公室受理有关企业权益保护的举报、投诉后，应当及时提出处理意见移交有关部门，并督促、协调有关部门查处侵害企业合法权益的案件。
条件下的两项义务
-/
def check_375bd5577111_19 : Branch := ⟨.dd, "企业权益保护工作联席会议办公室受理有关企业权益保护的举报、投诉后", "", "及时提出处理意见移交有关部门", "督促、协调有关部门查处侵害企业合法权益的案件"⟩
theorem rule_375bd5577111_19 (e) :
    evaluate check_375bd5577111_19 e = .opposed ↔ Violated check_375bd5577111_19 e :=
  conflict_iff _ _
example : tests check_375bd5577111_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第四十六条（节选）　同一部门对市场主体实施的多项行政执法检查能够合并进行的，应当合并进行；
分句条件义务
-/
def check_1d01b2bea735_46 : Branch := ⟨.d, "同一部门对市场主体实施的多项行政执法检查能够合并进行的", "", "合并进行", ""⟩
theorem rule_1d01b2bea735_46 (e) :
    evaluate check_1d01b2bea735_46 e = .opposed ↔ Violated check_1d01b2bea735_46 e :=
  conflict_iff _ _
example : tests check_1d01b2bea735_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017336bdaff81232
原文节选
第五十二条（节选）　各级人民政府和有关部门作为民事主体参与民事活动时，应当依法履行与市场主体签订的合同、协议和在招商引资中以文件、会议纪要等形式作出的合法承诺，不得以政府换届、相关责任人调整等为由不履行、不完全履行或者迟延履行。
条件下的义务与禁止
-/
def check_1d01b2bea735_52 : Branch := ⟨.db, "各级人民政府和有关部门作为民事主体参与民事活动时", "", "依法履行与市场主体签订的合同、协议和在招商引资中以文件、会议纪要等形式作出的合法承诺", "以政府换届、相关责任人调整等为由不履行、不完全履行或者迟延履行"⟩
theorem rule_1d01b2bea735_52 (e) :
    evaluate check_1d01b2bea735_52 e = .opposed ↔ Violated check_1d01b2bea735_52 e :=
  conflict_iff _ _
example : tests check_1d01b2bea735_52 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第八条（节选）　确需变更的，应当报原批准机关批准。
分句条件义务
-/
def check_e238e6cd1021_8 : Branch := ⟨.d, "确需变更的", "", "报原批准机关批准", ""⟩
theorem rule_e238e6cd1021_8 (e) :
    evaluate check_e238e6cd1021_8 e = .opposed ↔ Violated check_e238e6cd1021_8 e :=
  conflict_iff _ _
example : tests check_e238e6cd1021_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省供热管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e814e6586141e
原文节选
第四十条（节选）　建设工程项目施工可能危害供热设施安全的，建设单位应当与供热单位协商制定安全保护施工方案，并采取相应的安全保护措施。
条件下的两项义务
-/
def check_e238e6cd1021_40 : Branch := ⟨.dd, "建设工程项目施工可能危害供热设施安全的", "建设单位", "与供热单位协商制定安全保护施工方案", "采取相应的安全保护措施"⟩
theorem rule_e238e6cd1021_40 (e) :
    evaluate check_e238e6cd1021_40 e = .opposed ↔ Violated check_e238e6cd1021_40 e :=
  conflict_iff _ _
example : tests check_e238e6cd1021_40 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第十二条（节选）　已经在二十五度以上陡坡地开垦种植农作物的，应当依法退耕还林还草，具体办法由省人民政府制定。
分句条件义务
-/
def check_a060a236c9e1_12 : Branch := ⟨.d, "已经在二十五度以上陡坡地开垦种植农作物的", "", "依法退耕还林还草，具体办法由省人民政府制定", ""⟩
theorem rule_a060a236c9e1_12 (e) :
    evaluate check_a060a236c9e1_12 e = .opposed ↔ Violated check_a060a236c9e1_12 e :=
  conflict_iff _ _
example : tests check_a060a236c9e1_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省促进雁门关农牧交错带发展条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172df1a77a7141f
原文节选
第十八条（节选）　未建设畜禽粪污处理设施或者设施不合格的，不得投入生产或者使用。
分句条件禁止
-/
def check_a060a236c9e1_18 : Branch := ⟨.b, "未建设畜禽粪污处理设施或者设施不合格的", "", "投入生产或者使用", ""⟩
theorem rule_a060a236c9e1_18 (e) :
    evaluate check_a060a236c9e1_18 e = .opposed ↔ Violated check_a060a236c9e1_18 e :=
  conflict_iff _ _
example : tests check_a060a236c9e1_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127edfb642dbd
原文节选
第四十四条（节选）　从事安全运行维护管理、风险评估、等级保护等信息安全专业服务活动的，应当符合国家和省有关规定，并接受有关部门监督。
条件下的两项义务
-/
def check_5116096802ad_44 : Branch := ⟨.dd, "从事安全运行维护管理、风险评估、等级保护等信息安全专业服务活动的", "", "符合国家和省有关规定", "接受有关部门监督"⟩
theorem rule_5116096802ad_44 (e) :
    evaluate check_5116096802ad_44 e = .opposed ↔ Violated check_5116096802ad_44 e :=
  conflict_iff _ _
example : tests check_5116096802ad_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8edcfdfb4f9a
原文节选
第二十一条（节选）　选择纳入馆藏的，应当出具捐赠凭证。
分句条件义务
-/
def check_64d1420e8d2b_21 : Branch := ⟨.d, "选择纳入馆藏的", "", "出具捐赠凭证", ""⟩
theorem rule_64d1420e8d2b_21 (e) :
    evaluate check_64d1420e8d2b_21 e = .opposed ↔ Violated check_64d1420e8d2b_21 e :=
  conflict_iff _ _
example : tests check_64d1420e8d2b_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第二十八条（节选）　矿产采掘企业应当依法在批准的范围内实施采掘作业，不得在《公路安全保护条例》规定的范围内采矿。
义务与禁止
-/
def check_42190a381f1e_28 : Branch := ⟨.db, "", "矿产采掘企业", "依法在批准的范围内实施采掘作业", "在《公路安全保护条例》规定的范围内采矿"⟩
theorem rule_42190a381f1e_28 (e) :
    evaluate check_42190a381f1e_28 e = .opposed ↔ Violated check_42190a381f1e_28 e :=
  conflict_iff _ _
example : tests check_42190a381f1e_28 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe404c3f61
原文节选
第五十五条（节选）　跨越、穿越村道修建设施的，应当符合相应的技术标准，并不得低于公路工程技术标准规定的最低值。
条件下的义务与禁止
-/
def check_42190a381f1e_55 : Branch := ⟨.db, "跨越、穿越村道修建设施的", "", "符合相应的技术标准", "低于公路工程技术标准规定的最低值"⟩
theorem rule_42190a381f1e_55 (e) :
    evaluate check_42190a381f1e_55 e = .opposed ↔ Violated check_42190a381f1e_55 e :=
  conflict_iff _ _
example : tests check_42190a381f1e_55 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第二十九条（节选）　经查验不符合农产品质量安全标准的，不得销售。
分句条件禁止
-/
def check_9d0126ff3feb_29 : Branch := ⟨.b, "经查验不符合农产品质量安全标准的", "", "销售", ""⟩
theorem rule_9d0126ff3feb_29 (e) :
    evaluate check_9d0126ff3feb_29 e = .opposed ↔ Violated check_9d0126ff3feb_29 e :=
  conflict_iff _ _
example : tests check_9d0126ff3feb_29 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bdca351ab4430
原文节选
第三十条（节选）　农产品生产经营者通过网络平台销售农产品的，应当对农产品质量安全信息的真实性负责，保证其销售的农产品符合质量安全标准。
分句条件义务
-/
def check_9d0126ff3feb_30 : Branch := ⟨.d, "农产品生产经营者通过网络平台销售农产品的", "", "对农产品质量安全信息的真实性负责，保证其销售的农产品符合质量安全标准", ""⟩
theorem rule_9d0126ff3feb_30 (e) :
    evaluate check_9d0126ff3feb_30 e = .opposed ↔ Violated check_9d0126ff3feb_30 e :=
  conflict_iff _ _
example : tests check_9d0126ff3feb_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第十三条（节选）　未经审定的，不得发布广告、推广、销售。
分句条件禁止
-/
def check_9b896986ddf7_13 : Branch := ⟨.b, "未经审定的", "", "发布广告、推广、销售", ""⟩
theorem rule_9b896986ddf7_13 (e) :
    evaluate check_9b896986ddf7_13 e = .opposed ↔ Violated check_9b896986ddf7_13 e :=
  conflict_iff _ _
example : tests check_9b896986ddf7_13 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a32e18cc244da
原文节选
第二十一条（节选）　未经登记的，不得发布广告、推广，不得以登记品种的名义销售。
条件下的两项禁止
-/
def check_9b896986ddf7_21 : Branch := ⟨.bb, "未经登记的", "", "发布广告、推广", "以登记品种的名义销售"⟩
theorem rule_9b896986ddf7_21 (e) :
    evaluate check_9b896986ddf7_21 e = .opposed ↔ Violated check_9b896986ddf7_21 e :=
  conflict_iff _ _
example : tests check_9b896986ddf7_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d017765d47c2f0fac
原文节选
第五条（节选）　任何单位和个人不得违反法律、法规向农民专业合作社收取任何费用，不得以其他形式增加农民专业合作社负担或者通过农民专业合作社变相增加农民负担。
两项禁止
-/
def check_ea300d78147b_5 : Branch := ⟨.bb, "", "任何单位和个人", "违反法律、法规向农民专业合作社收取任何费用", "以其他形式增加农民专业合作社负担或者通过农民专业合作社变相增加农民负担"⟩
theorem rule_ea300d78147b_5 (e) :
    evaluate check_ea300d78147b_5 e = .opposed ↔ Violated check_ea300d78147b_5 e :=
  conflict_iff _ _
example : tests check_ea300d78147b_5 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省农民工权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e9b3a1dd0
原文节选
第十七条（节选）　用人单位应当以法定货币按月足额将工资直接支付给农民工本人，不得克扣、拖欠农民工工资。
义务与禁止
-/
def check_18d161dd8ce5_17 : Branch := ⟨.db, "", "用人单位", "以法定货币按月足额将工资直接支付给农民工本人", "克扣、拖欠农民工工资"⟩
theorem rule_18d161dd8ce5_17 (e) :
    evaluate check_18d161dd8ce5_17 e = .opposed ↔ Violated check_18d161dd8ce5_17 e :=
  conflict_iff _ _
example : tests check_18d161dd8ce5_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省制造业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f848fd6e02686
原文节选
第四十条（节选）　对重大工作目标任务未完成的，应当约谈设区的市人民政府负责人。
分句条件义务
-/
def check_f217ee8a4972_40 : Branch := ⟨.d, "对重大工作目标任务未完成的", "", "约谈设区的市人民政府负责人", ""⟩
theorem rule_f217ee8a4972_40 (e) :
    evaluate check_f217ee8a4972_40 e = .opposed ↔ Violated check_f217ee8a4972_40 e :=
  conflict_iff _ _
example : tests check_f217ee8a4972_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ddf437130
原文节选
第十九条（节选）　历史文化名城、名镇、名村和街区批准公布后，所在地人民政府应当自批准公布之日起一年内完成保护规划编制，规划编制完成后一年内报送审批和备案。
分句条件义务
-/
def check_19d203796cb7_19 : Branch := ⟨.d, "历史文化名城、名镇、名村和街区批准公布后", "所在地人民政府", "自批准公布之日起一年内完成保护规划编制，规划编制完成后一年内报送审批和备案", ""⟩
theorem rule_19d203796cb7_19 (e) :
    evaluate check_19d203796cb7_19 e = .opposed ↔ Violated check_19d203796cb7_19 e :=
  conflict_iff _ _
example : tests check_19d203796cb7_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省各级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818197ef4d950197f843f3292346
原文节选
第三十条（节选）　选民名单经选举委员会审查确认后，应当在选举日的二十日以前张榜公布，并发给选民证。
条件下的两项义务
-/
def check_4d4f4eb0ccae_30 : Branch := ⟨.dd, "选民名单经选举委员会审查确认后", "", "在选举日的二十日以前张榜公布", "发给选民证"⟩
theorem rule_4d4f4eb0ccae_30 (e) :
    evaluate check_4d4f4eb0ccae_30 e = .opposed ↔ Violated check_4d4f4eb0ccae_30 e :=
  conflict_iff _ _
example : tests check_4d4f4eb0ccae_30 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第九条（节选）　设区的市、县（市、区）人民政府对符合公共利益、确需征收房屋的，应当根据规划用地范围和房屋实际状况确定房屋征收范围，并予以公布。
条件下的两项义务
-/
def check_26b4a3b2de48_9 : Branch := ⟨.dd, "设区的市、县（市、区）人民政府对符合公共利益、确需征收房屋的", "", "根据规划用地范围和房屋实际状况确定房屋征收范围", "予以公布"⟩
theorem rule_26b4a3b2de48_9 (e) :
    evaluate check_26b4a3b2de48_9 e = .opposed ↔ Violated check_26b4a3b2de48_9 e :=
  conflict_iff _ _
example : tests check_26b4a3b2de48_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第十二条（节选）　设区的市、县（市、区）人民政府作出房屋征收决定前，应当就房屋征收可能出现的风险进行社会稳定风险评估，并根据评估结论制定相应的风险防范、处置措施和应急预案。
条件下的两项义务
-/
def check_26b4a3b2de48_12 : Branch := ⟨.dd, "设区的市、县（市、区）人民政府作出房屋征收决定前", "", "就房屋征收可能出现的风险进行社会稳定风险评估", "根据评估结论制定相应的风险防范、处置措施和应急预案"⟩
theorem rule_26b4a3b2de48_12 (e) :
    evaluate check_26b4a3b2de48_12 e = .opposed ↔ Violated check_26b4a3b2de48_12 e :=
  conflict_iff _ _
example : tests check_26b4a3b2de48_12 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第十九条（节选）　房屋征收决定终止的，设区的市、县（市、区）人民政府应当予以公告，并书面告知被征收人。
条件下的两项义务
-/
def check_26b4a3b2de48_19 : Branch := ⟨.dd, "房屋征收决定终止的", "设区的市、县（市、区）人民政府", "予以公告", "书面告知被征收人"⟩
theorem rule_26b4a3b2de48_19 (e) :
    evaluate check_26b4a3b2de48_19 e = .opposed ↔ Violated check_26b4a3b2de48_19 e :=
  conflict_iff _ _
example : tests check_26b4a3b2de48_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第二十五条（节选）　用于社会公益事业的房屋及其附属建筑物、构筑物被征收的，设区的市、县（市、区）人民政府应当依照有关法律、法规和城乡规划的要求征求有关方面意见，并重新规划建设。
条件下的两项义务
-/
def check_26b4a3b2de48_25 : Branch := ⟨.dd, "用于社会公益事业的房屋及其附属建筑物、构筑物被征收的", "设区的市、县（市、区）人民政府", "依照有关法律、法规和城乡规划的要求征求有关方面意见", "重新规划建设"⟩
theorem rule_26b4a3b2de48_25 (e) :
    evaluate check_26b4a3b2de48_25 e = .opposed ↔ Violated check_26b4a3b2de48_25 e :=
  conflict_iff _ _
example : tests check_26b4a3b2de48_25 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第三十条（节选）　被征收人搬迁后，房屋征收部门应当向不动产登记机构提供房屋征收决定、补偿协议或者补偿决定以及被征收房屋清单；
分句条件义务
-/
def check_26b4a3b2de48_30 : Branch := ⟨.d, "被征收人搬迁后", "房屋征收部门", "向不动产登记机构提供房屋征收决定、补偿协议或者补偿决定以及被征收房屋清单", ""⟩
theorem rule_26b4a3b2de48_30 (e) :
    evaluate check_26b4a3b2de48_30 e = .opposed ↔ Violated check_26b4a3b2de48_30 e :=
  conflict_iff _ _
example : tests check_26b4a3b2de48_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e2a1392193
原文节选
第三十二条（节选）　房屋征收补偿工作结束后，房屋征收部门应当按照档案管理有关规定，及时将房屋征收补偿档案移交有关档案管理部门。
分句条件义务
-/
def check_26b4a3b2de48_32 : Branch := ⟨.d, "房屋征收补偿工作结束后", "房屋征收部门", "按照档案管理有关规定，及时将房屋征收补偿档案移交有关档案管理部门", ""⟩
theorem rule_26b4a3b2de48_32 (e) :
    evaluate check_26b4a3b2de48_32 e = .opposed ↔ Violated check_26b4a3b2de48_32 e :=
  conflict_iff _ _
example : tests check_26b4a3b2de48_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省土地整治条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff393c4076
原文节选
第十五条（节选）　确需变更的，应当由确定项目的主管部门批准。
分句条件义务
-/
def check_eda67111f45a_15 : Branch := ⟨.d, "确需变更的", "", "由确定项目的主管部门批准", ""⟩
theorem rule_eda67111f45a_15 (e) :
    evaluate check_eda67111f45a_15 e = .opposed ↔ Violated check_eda67111f45a_15 e :=
  conflict_iff _ _
example : tests check_eda67111f45a_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第十九条（节选）　不能如期完成起草任务的，应当向主任会议提出书面报告。
分句条件义务
-/
def check_5801dd930fe3_19 : Branch := ⟨.d, "不能如期完成起草任务的", "", "向主任会议提出书面报告", ""⟩
theorem rule_5801dd930fe3_19 (e) :
    evaluate check_5801dd930fe3_19 e = .opposed ↔ Violated check_5801dd930fe3_19 e :=
  conflict_iff _ _
example : tests check_5801dd930fe3_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第三十七条（节选）　不列入会议议程的，应当向提案人说明，并向常务委员会报告。
条件下的两项义务
-/
def check_5801dd930fe3_37 : Branch := ⟨.dd, "不列入会议议程的", "", "向提案人说明", "向常务委员会报告"⟩
theorem rule_5801dd930fe3_37 (e) :
    evaluate check_5801dd930fe3_37 e = .opposed ↔ Violated check_5801dd930fe3_37 e :=
  conflict_iff _ _
example : tests check_5801dd930fe3_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第五十条（节选）　专门委员会审议或者常务委员会工作机构研究法规案时，应当召开全体会议；
分句条件义务
-/
def check_5801dd930fe3_50 : Branch := ⟨.d, "专门委员会审议或者常务委员会工作机构研究法规案时", "", "召开全体会议", ""⟩
theorem rule_5801dd930fe3_50 (e) :
    evaluate check_5801dd930fe3_50 e = .opposed ↔ Violated check_5801dd930fe3_50 e :=
  conflict_iff _ _
example : tests check_5801dd930fe3_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189611b8101898c0d2c7813c4
原文节选
第五十八条（节选）　不提请常务委员会会议审议的，应当向提出修正案的组成人员说明，并向常务委员会会议报告。
条件下的两项义务
-/
def check_5801dd930fe3_58 : Branch := ⟨.dd, "不提请常务委员会会议审议的", "", "向提出修正案的组成人员说明", "向常务委员会会议报告"⟩
theorem rule_5801dd930fe3_58 (e) :
    evaluate check_5801dd930fe3_58 e = .opposed ↔ Violated check_5801dd930fe3_58 e :=
  conflict_iff _ _
example : tests check_5801dd930fe3_58 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省城乡环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8080817486163e01748ab5805703b7
原文节选
第四十一条（节选）　机动车辆运载垃圾、渣土、灰浆等易抛洒物和液体的，应当采取覆盖或者密闭措施，不得泄漏抛洒和违规倾倒。
条件下的义务与禁止
-/
def check_6a364033d690_41 : Branch := ⟨.db, "机动车辆运载垃圾、渣土、灰浆等易抛洒物和液体的", "", "采取覆盖或者密闭措施", "泄漏抛洒和违规倾倒"⟩
theorem rule_6a364033d690_41 (e) :
    evaluate check_6a364033d690_41 e = .opposed ↔ Violated check_6a364033d690_41 e :=
  conflict_iff _ _
example : tests check_6a364033d690_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省城市供水和节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941be2b2ec7f1f
原文节选
第二十七条（节选）　用水单位应当保证节约用水设施正常运行，不得擅自停止使用或者拆除。
义务与禁止
-/
def check_30a492a1f802_27 : Branch := ⟨.db, "", "用水单位", "保证节约用水设施正常运行", "擅自停止使用或者拆除"⟩
theorem rule_30a492a1f802_27 (e) :
    evaluate check_30a492a1f802_27 e = .opposed ↔ Violated check_30a492a1f802_27 e :=
  conflict_iff _ _
example : tests check_30a492a1f802_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e81095bb2116c
原文节选
第十三条（节选）　在编制城市更新专项规划、片区策划过程中，应当通过座谈会、论证会、听证会等方式，广泛听取相关单位和利害关系人的意见。
分句条件义务
-/
def check_4f5332f62436_13 : Branch := ⟨.d, "在编制城市更新专项规划、片区策划过程中", "", "通过座谈会、论证会、听证会等方式，广泛听取相关单位和利害关系人的意见", ""⟩
theorem rule_4f5332f62436_13 (e) :
    evaluate check_4f5332f62436_13 e = .opposed ↔ Violated check_4f5332f62436_13 e :=
  conflict_iff _ _
example : tests check_4f5332f62436_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659
原文节选
第十七条（节选）　各级人民政府及有关部门应当履行向外来投资者依法作出的政策承诺以及依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约。
义务与禁止
-/
def check_830139da6ce9_17 : Branch := ⟨.db, "", "各级人民政府及有关部门", "履行向外来投资者依法作出的政策承诺以及依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关责任人更替等为由违约毁约"⟩
theorem rule_830139da6ce9_17 (e) :
    evaluate check_830139da6ce9_17 e = .opposed ↔ Violated check_830139da6ce9_17 e :=
  conflict_iff _ _
example : tests check_830139da6ce9_17 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659
原文节选
第二十一条（节选）　没有法律、法规依据的，不得减损外来投资者的合法权益或者增加其义务，不得设置市场准入和退出条件。
条件下的两项禁止
-/
def check_830139da6ce9_21 : Branch := ⟨.bb, "没有法律、法规依据的", "", "减损外来投资者的合法权益或者增加其义务", "设置市场准入和退出条件"⟩
theorem rule_830139da6ce9_21 (e) :
    evaluate check_830139da6ce9_21 e = .opposed ↔ Violated check_830139da6ce9_21 e :=
  conflict_iff _ _
example : tests check_830139da6ce9_21 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省外来投资促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4da6fdb73659
原文节选
第二十八条（节选）　依法需要与其他部门共享信息的，应当进行保密处理。
分句条件义务
-/
def check_830139da6ce9_28 : Branch := ⟨.d, "依法需要与其他部门共享信息的", "", "进行保密处理", ""⟩
theorem rule_830139da6ce9_28 (e) :
    evaluate check_830139da6ce9_28 e = .opposed ↔ Violated check_830139da6ce9_28 e :=
  conflict_iff _ _
example : tests check_830139da6ce9_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第四十六条（节选）　不能密闭的，应当安装防尘设施或者采取其他抑尘措施。
分句条件义务
-/
def check_224eedd27f0b_46 : Branch := ⟨.d, "不能密闭的", "", "安装防尘设施或者采取其他抑尘措施", ""⟩
theorem rule_224eedd27f0b_46 (e) :
    evaluate check_224eedd27f0b_46 e = .opposed ↔ Violated check_224eedd27f0b_46 e :=
  conflict_iff _ _
example : tests check_224eedd27f0b_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f01d85a83e67
原文节选
第五十四条（节选）　预警信息发布后，县级以上人民政府及其有关部门应当通过电视、广播、网络、短信等途径告知公众采取健康防护措施，指导公众出行和调整其他相关社会活动。
分句条件义务
-/
def check_224eedd27f0b_54 : Branch := ⟨.d, "预警信息发布后", "县级以上人民政府及其有关部门", "通过电视、广播、网络、短信等途径告知公众采取健康防护措施，指导公众出行和调整其他相关社会活动", ""⟩
theorem rule_224eedd27f0b_54 (e) :
    evaluate check_224eedd27f0b_54 e = .opposed ↔ Violated check_224eedd27f0b_54 e :=
  conflict_iff _ _
example : tests check_224eedd27f0b_54 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省女职工劳动保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff47034084
原文节选
第十五条（节选）　产假期满上班的，用人单位应当给予一至二周的适应时间。
分句条件义务
-/
def check_3dd6d638f74d_15 : Branch := ⟨.d, "产假期满上班的", "用人单位", "给予一至二周的适应时间", ""⟩
theorem rule_3dd6d638f74d_15 (e) :
    evaluate check_3dd6d638f74d_15 e = .opposed ↔ Violated check_3dd6d638f74d_15 e :=
  conflict_iff _ _
example : tests check_3dd6d638f74d_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997eee35b85ac5
原文节选
第四十九条（节选）　出现可能影响社会稳定、扰乱社会秩序的虚假、不实信息的，应当及时澄清。
分句条件义务
-/
def check_e27fb7a7b4a1_49 : Branch := ⟨.d, "出现可能影响社会稳定、扰乱社会秩序的虚假、不实信息的", "", "及时澄清", ""⟩
theorem rule_e27fb7a7b4a1_49 (e) :
    evaluate check_e27fb7a7b4a1_49 e = .opposed ↔ Violated check_e27fb7a7b4a1_49 e :=
  conflict_iff _ _
example : tests check_e27fb7a7b4a1_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第二十五条（节选）　违法设置的，应当限期迁出。
分句条件义务
-/
def check_d5ea0dcba52e_25 : Branch := ⟨.d, "违法设置的", "", "限期迁出", ""⟩
theorem rule_d5ea0dcba52e_25 (e) :
    evaluate check_d5ea0dcba52e_25 e = .opposed ↔ Violated check_d5ea0dcba52e_25 e :=
  conflict_iff _ _
example : tests check_d5ea0dcba52e_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第三十五条（节选）　勘察、设计、施工、监理单位应当依法承揽工程，不得转包、违法分包、挂靠或者出借资质。
义务与禁止
-/
def check_d5ea0dcba52e_35 : Branch := ⟨.db, "", "勘察、设计、施工、监理单位", "依法承揽工程", "转包、违法分包、挂靠或者出借资质"⟩
theorem rule_d5ea0dcba52e_35 (e) :
    evaluate check_d5ea0dcba52e_35 e = .opposed ↔ Violated check_d5ea0dcba52e_35 e :=
  conflict_iff _ _
example : tests check_d5ea0dcba52e_35 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第三十八条（节选）　餐饮等行业生产经营单位使用燃气的，应当安装燃气泄漏安全保护装置，并确保装置正常使用。
条件下的两项义务
-/
def check_d5ea0dcba52e_38 : Branch := ⟨.dd, "餐饮等行业生产经营单位使用燃气的", "", "安装燃气泄漏安全保护装置", "确保装置正常使用"⟩
theorem rule_d5ea0dcba52e_38 (e) :
    evaluate check_d5ea0dcba52e_38 e = .opposed ↔ Violated check_d5ea0dcba52e_38 e :=
  conflict_iff _ _
example : tests check_d5ea0dcba52e_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818186024e9601860fc1742e412c
原文节选
第四十三条（节选）　炼钢厂在吊运铁水、钢水或者液渣等高温熔融金属时，应当使用带有固定式龙门钩的冶金铸造起重机；
分句条件义务
-/
def check_d5ea0dcba52e_43 : Branch := ⟨.d, "炼钢厂在吊运铁水、钢水或者液渣等高温熔融金属时", "", "使用带有固定式龙门钩的冶金铸造起重机", ""⟩
theorem rule_d5ea0dcba52e_43 (e) :
    evaluate check_d5ea0dcba52e_43 e = .opposed ↔ Violated check_d5ea0dcba52e_43 e :=
  conflict_iff _ _
example : tests check_d5ea0dcba52e_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第三条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信教公民或者不信教公民。
两项禁止
-/
def check_3db002981768_3 : Branch := ⟨.bb, "", "任何组织或者个人", "强制公民信仰宗教或者不信仰宗教", "歧视信教公民或者不信教公民"⟩
theorem rule_3db002981768_3 (e) :
    evaluate check_3db002981768_3 e = .opposed ↔ Violated check_3db002981768_3 e :=
  conflict_iff _ _
example : tests check_3db002981768_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第八条（节选）　设区的市宗教事务部门作出批准决定后，应当报省宗教事务部门备案。
分句条件义务
-/
def check_3db002981768_8 : Branch := ⟨.d, "设区的市宗教事务部门作出批准决定后", "", "报省宗教事务部门备案", ""⟩
theorem rule_3db002981768_8 (e) :
    evaluate check_3db002981768_8 e = .opposed ↔ Violated check_3db002981768_8 e :=
  conflict_iff _ _
example : tests check_3db002981768_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第二十条（节选）　本省宗教教职人员应邀到省外或者邀请省外宗教教职人员到本省主持宗教活动的，应当经本省全省性宗教团体同意，并报省宗教事务部门备案。
条件下的两项义务
-/
def check_3db002981768_20 : Branch := ⟨.dd, "本省宗教教职人员应邀到省外或者邀请省外宗教教职人员到本省主持宗教活动的", "", "经本省全省性宗教团体同意", "报省宗教事务部门备案"⟩
theorem rule_3db002981768_20 (e) :
    evaluate check_3db002981768_20 e = .opposed ↔ Violated check_3db002981768_20 e :=
  conflict_iff _ _
example : tests check_3db002981768_20 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017409d2494450c3
原文节选
第二十二条（节选）　任何组织或者个人不得参与或者支持违法宗教活动，不得为违法宗教活动提供场所、设施、资金、交通等方面的便利和条件。
两项禁止
-/
def check_3db002981768_22 : Branch := ⟨.bb, "", "任何组织或者个人", "参与或者支持违法宗教活动", "为违法宗教活动提供场所、设施、资金、交通等方面的便利和条件"⟩
theorem rule_3db002981768_22 (e) :
    evaluate check_3db002981768_22 e = .opposed ↔ Violated check_3db002981768_22 e :=
  conflict_iff _ _
example : tests check_3db002981768_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第十八条（节选）　自行实施义务教育的，应当将招生情况、办学条件、师资、经费保障、课程设置和教学计划等，报所在地县（市、区）人民政府教育行政部门批准。
分句条件义务
-/
def check_2a9cad52974b_18 : Branch := ⟨.d, "自行实施义务教育的", "", "将招生情况、办学条件、师资、经费保障、课程设置和教学计划等，报所在地县（市、区）人民政府教育行政部门批准", ""⟩
theorem rule_2a9cad52974b_18 (e) :
    evaluate check_2a9cad52974b_18 e = .opposed ↔ Violated check_2a9cad52974b_18 e :=
  conflict_iff _ _
example : tests check_2a9cad52974b_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b4710e83f09
原文节选
第三十四条（节选）　任何组织和个人不得擅自转让或者变相转让学校土地，不得擅自改变土地用途；
两项禁止
-/
def check_2a9cad52974b_34 : Branch := ⟨.bb, "", "任何组织和个人", "擅自转让或者变相转让学校土地", "擅自改变土地用途"⟩
theorem rule_2a9cad52974b_34 (e) :
    evaluate check_2a9cad52974b_34 e = .opposed ↔ Violated check_2a9cad52974b_34 e :=
  conflict_iff _ _
example : tests check_2a9cad52974b_34 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a9a330e017aacf0944a5ede
原文节选
第四十四条（节选）　代表应当正确处理从事个人职业活动与执行代表职务的关系，不得利用执行代表职务干涉具体司法案件或者招标投标等经济活动牟取个人利益；
义务与禁止
-/
def check_7c3410b654ad_44 : Branch := ⟨.db, "", "代表", "正确处理从事个人职业活动与执行代表职务的关系", "利用执行代表职务干涉具体司法案件或者招标投标等经济活动牟取个人利益"⟩
theorem rule_7c3410b654ad_44 (e) :
    evaluate check_7c3410b654ad_44 e = .opposed ↔ Violated check_7c3410b654ad_44 e :=
  conflict_iff _ _
example : tests check_7c3410b654ad_44 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199614e1101997e829f585561
原文节选
第八条（节选）　承包方应当依法保护和合理利用承包土地，不得破坏农业综合生产能力和农业生态环境；
义务与禁止
-/
def check_75338733373c_8 : Branch := ⟨.db, "", "承包方", "依法保护和合理利用承包土地", "破坏农业综合生产能力和农业生态环境"⟩
theorem rule_75338733373c_8 (e) :
    evaluate check_75338733373c_8 e = .opposed ↔ Violated check_75338733373c_8 e :=
  conflict_iff _ _
example : tests check_75338733373c_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017d028bc8a45407
原文节选
第十三条（节选）　汉语拼音在公共设施中使用时，应当加注在汉字下方，不得单独使用。
条件下的义务与禁止
-/
def check_9d43749ef6bb_13 : Branch := ⟨.db, "汉语拼音在公共设施中使用时", "", "加注在汉字下方", "单独使用"⟩
theorem rule_9d43749ef6bb_13 (e) :
    evaluate check_9d43749ef6bb_13 e = .opposed ↔ Violated check_9d43749ef6bb_13 e :=
  conflict_iff _ _
example : tests check_9d43749ef6bb_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f847252957562
原文节选
第三十二条（节选）　未足额到位的，不得批准征收土地。
分句条件禁止
-/
def check_d2a70db78af1_32 : Branch := ⟨.b, "未足额到位的", "", "批准征收土地", ""⟩
theorem rule_d2a70db78af1_32 (e) :
    evaluate check_d2a70db78af1_32 e = .opposed ↔ Violated check_d2a70db78af1_32 e :=
  conflict_iff _ _
example : tests check_d2a70db78af1_32 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第二十三条（节选）　受到性骚扰的妇女向有关部门投诉、公安机关报案的，有关部门、公安机关应当依法处理，并书面告知处理结果。
条件下的两项义务
-/
def check_fac3b17b4d69_23 : Branch := ⟨.dd, "受到性骚扰的妇女向有关部门投诉、公安机关报案的", "有关部门、公安机关", "依法处理", "书面告知处理结果"⟩
theorem rule_fac3b17b4d69_23 (e) :
    evaluate check_fac3b17b4d69_23 e = .opposed ↔ Violated check_fac3b17b4d69_23 e :=
  conflict_iff _ _
example : tests check_fac3b17b4d69_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第二十九条（节选）　无正当理由不送适龄女性未成年人入学的，乡镇人民政府或者县级人民政府教育行政部门应当对其父母或者其他监护人给予批评教育，依法责令其限期改正。
分句条件义务
-/
def check_fac3b17b4d69_29 : Branch := ⟨.d, "无正当理由不送适龄女性未成年人入学的", "乡镇人民政府或者县级人民政府教育行政部门", "对其父母或者其他监护人给予批评教育，依法责令其限期改正", ""⟩
theorem rule_fac3b17b4d69_29 (e) :
    evaluate check_fac3b17b4d69_29 e = .opposed ↔ Violated check_fac3b17b4d69_29 e :=
  conflict_iff _ _
example : tests check_fac3b17b4d69_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第三十六条（节选）　用人单位应当为女职工提供符合劳动安全、职业卫生要求的生产设施、生活设施和必要的劳动防护用品，不得安排女职工从事法律、法规规定的禁忌劳动。
义务与禁止
-/
def check_fac3b17b4d69_36 : Branch := ⟨.db, "", "用人单位", "为女职工提供符合劳动安全、职业卫生要求的生产设施、生活设施和必要的劳动防护用品", "安排女职工从事法律、法规规定的禁忌劳动"⟩
theorem rule_fac3b17b4d69_36 (e) :
    evaluate check_fac3b17b4d69_36 e = .opposed ↔ Violated check_fac3b17b4d69_36 e :=
  conflict_iff _ _
example : tests check_fac3b17b4d69_36 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第四十三条（节选）　经核实确属错误的，有关机构应当按照有关规定依法办理相应登记手续。
分句条件义务
-/
def check_fac3b17b4d69_43 : Branch := ⟨.d, "经核实确属错误的", "有关机构", "按照有关规定依法办理相应登记手续", ""⟩
theorem rule_fac3b17b4d69_43 (e) :
    evaluate check_fac3b17b4d69_43 e = .opposed ↔ Violated check_fac3b17b4d69_43 e :=
  conflict_iff _ _
example : tests check_fac3b17b4d69_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第四十四条（节选）　街道办事处发现辖区内村（居）民自治章程、村（居）规民约中存在侵害妇女权益内容的，应当及时督促纠正，并报告县级人民政府有关部门依法处理。
条件下的两项义务
-/
def check_fac3b17b4d69_44 : Branch := ⟨.dd, "街道办事处发现辖区内村（居）民自治章程、村（居）规民约中存在侵害妇女权益内容的", "", "及时督促纠正", "报告县级人民政府有关部门依法处理"⟩
theorem rule_fac3b17b4d69_44 (e) :
    evaluate check_fac3b17b4d69_44 e = .opposed ↔ Violated check_fac3b17b4d69_44 e :=
  conflict_iff _ _
example : tests check_fac3b17b4d69_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a1419dc2e667d
原文节选
第五十三条（节选）　符合条件的，有关部门应当依法提供救助。
分句条件义务
-/
def check_fac3b17b4d69_53 : Branch := ⟨.d, "符合条件的", "有关部门", "依法提供救助", ""⟩
theorem rule_fac3b17b4d69_53 (e) :
    evaluate check_fac3b17b4d69_53 e = .opposed ↔ Violated check_fac3b17b4d69_53 e :=
  conflict_iff _ _
example : tests check_fac3b17b4d69_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第三十四条（节选）　企业、事业单位、社会组织给予职工处分时，应当事先征求工会的意见；
分句条件义务
-/
def check_d71271ee31c6_34 : Branch := ⟨.d, "企业、事业单位、社会组织给予职工处分时", "", "事先征求工会的意见", ""⟩
theorem rule_d71271ee31c6_34 (e) :
    evaluate check_d71271ee31c6_34 e = .opposed ↔ Violated check_d71271ee31c6_34 e :=
  conflict_iff _ _
example : tests check_d71271ee31c6_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第四十三条（节选）　任何单位和个人不得平调、挪用其财产，不得干涉其合法的生产经营活动。
两项禁止
-/
def check_d71271ee31c6_43 : Branch := ⟨.bb, "", "任何单位和个人", "平调、挪用其财产", "干涉其合法的生产经营活动"⟩
theorem rule_d71271ee31c6_43 (e) :
    evaluate check_d71271ee31c6_43 e = .opposed ↔ Violated check_d71271ee31c6_43 e :=
  conflict_iff _ _
example : tests check_d71271ee31c6_43 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189b5c3300189d350909a4a16
原文节选
第四十五条（节选）　城乡建设确需对工会所属工人文化宫、俱乐部、工会干部学校等场所设施进行迁建、改建、改变其功能或者用途等的，所在地人民政府或者有关单位应当征求工会意见，并依照有关法律、法规执行。
条件下的两项义务
-/
def check_d71271ee31c6_45 : Branch := ⟨.dd, "城乡建设确需对工会所属工人文化宫、俱乐部、工会干部学校等场所设施进行迁建、改建、改变其功能或者用途等的", "所在地人民政府或者有关单位", "征求工会意见", "依照有关法律、法规执行"⟩
theorem rule_d71271ee31c6_45 (e) :
    evaluate check_d71271ee31c6_45 e = .opposed ↔ Violated check_d71271ee31c6_45 e :=
  conflict_iff _ _
example : tests check_d71271ee31c6_45 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173f046fc253f4b
原文节选
第二十四条（节选）　经查证确有违法行为的，有关人员应当依法承担责任。
分句条件义务
-/
def check_496b186005d9_24 : Branch := ⟨.d, "经查证确有违法行为的", "有关人员", "依法承担责任", ""⟩
theorem rule_496b186005d9_24 (e) :
    evaluate check_496b186005d9_24 e = .opposed ↔ Violated check_496b186005d9_24 e :=
  conflict_iff _ _
example : tests check_496b186005d9_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第二十五条（节选）　民办学校不得违反国家规定收取费用，不得以向学生推销或者变相推销商品、服务等方式谋取利益。
两项禁止
-/
def check_047247a013ef_25 : Branch := ⟨.bb, "", "民办学校", "违反国家规定收取费用", "以向学生推销或者变相推销商品、服务等方式谋取利益"⟩
theorem rule_047247a013ef_25 (e) :
    evaluate check_047247a013ef_25 e = .opposed ↔ Violated check_047247a013ef_25 e :=
  conflict_iff _ _
example : tests check_047247a013ef_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第二十七条（节选）　县级人民政府委托民办学校承担义务教育任务的，应当根据接受义务教育学生的数量和当地实施义务教育的公办学校的生均教育经费标准，向该民办学校拨付相应的教育经费。
分句条件义务
-/
def check_047247a013ef_27 : Branch := ⟨.d, "县级人民政府委托民办学校承担义务教育任务的", "", "根据接受义务教育学生的数量和当地实施义务教育的公办学校的生均教育经费标准，向该民办学校拨付相应的教育经费", ""⟩
theorem rule_047247a013ef_27 (e) :
    evaluate check_047247a013ef_27 e = .opposed ↔ Violated check_047247a013ef_27 e :=
  conflict_iff _ _
example : tests check_047247a013ef_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第三十一条（节选）　人民政府有关部门的执法人员到民办学校履行职务时，应当出示执法证件，并严格依照法律、法规的规定进行。
条件下的两项义务
-/
def check_047247a013ef_31 : Branch := ⟨.dd, "人民政府有关部门的执法人员到民办学校履行职务时", "", "出示执法证件", "严格依照法律、法规的规定进行"⟩
theorem rule_047247a013ef_31 (e) :
    evaluate check_047247a013ef_31 e = .opposed ↔ Violated check_047247a013ef_31 e :=
  conflict_iff _ _
example : tests check_047247a013ef_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878fe413670
原文节选
第二十七条（节选）　经法定程序拆除或者改变用途的，应当按照不低于原有规模和面积的标准补建。
分句条件义务
-/
def check_d192356ce639_27 : Branch := ⟨.d, "经法定程序拆除或者改变用途的", "", "按照不低于原有规模和面积的标准补建", ""⟩
theorem rule_d192356ce639_27 (e) :
    evaluate check_d192356ce639_27 e = .opposed ↔ Violated check_d192356ce639_27 e :=
  conflict_iff _ _
example : tests check_d192356ce639_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第十七条（节选）　登记时，不得收取牌证工本费以外的任何费用。
分句条件禁止
-/
def check_4729a5747ba5_17 : Branch := ⟨.b, "登记时", "", "收取牌证工本费以外的任何费用", ""⟩
theorem rule_4729a5747ba5_17 (e) :
    evaluate check_4729a5747ba5_17 e = .opposed ↔ Violated check_4729a5747ba5_17 e :=
  conflict_iff _ _
example : tests check_4729a5747ba5_17 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第五十二条（节选）　公安机关交通管理部门接到特别重大事故、特大事故或者危险物品运输事故报警时，应当立即采取应急措施，并向县级以上人民政府报告。
条件下的两项义务
-/
def check_4729a5747ba5_52 : Branch := ⟨.dd, "公安机关交通管理部门接到特别重大事故、特大事故或者危险物品运输事故报警时", "", "立即采取应急措施", "向县级以上人民政府报告"⟩
theorem rule_4729a5747ba5_52 (e) :
    evaluate check_4729a5747ba5_52 e = .opposed ↔ Violated check_4729a5747ba5_52 e :=
  conflict_iff _ _
example : tests check_4729a5747ba5_52 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b643237a1
原文节选
第五十三条（节选）　清理时，应当按照道路施工作业的规定实行安全控制。
分句条件义务
-/
def check_4729a5747ba5_53 : Branch := ⟨.d, "清理时", "", "按照道路施工作业的规定实行安全控制", ""⟩
theorem rule_4729a5747ba5_53 (e) :
    evaluate check_4729a5747ba5_53 e = .opposed ↔ Violated check_4729a5747ba5_53 e :=
  conflict_iff _ _
example : tests check_4729a5747ba5_53 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128076f2e4941
原文节选
第十四条（节选）　投标人不得以他人名义参加投标，不得以带资、垫资等手段参加投标。
两项禁止
-/
def check_18b91f7b3923_14 : Branch := ⟨.bb, "", "投标人", "以他人名义参加投标", "以带资、垫资等手段参加投标"⟩
theorem rule_18b91f7b3923_14 (e) :
    evaluate check_18b91f7b3923_14 e = .opposed ↔ Violated check_18b91f7b3923_14 e :=
  conflict_iff _ _
example : tests check_18b91f7b3923_14 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第十条（节选）　未取得施工许可证的，不得开工建设。
分句条件禁止
-/
def check_b7b396a2af4b_10 : Branch := ⟨.b, "未取得施工许可证的", "", "开工建设", ""⟩
theorem rule_b7b396a2af4b_10 (e) :
    evaluate check_b7b396a2af4b_10 e = .opposed ↔ Violated check_b7b396a2af4b_10 e :=
  conflict_iff _ _
example : tests check_b7b396a2af4b_10 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db001920413fa5007d9
原文节选
第二十条（节选）　工程监理单位应当按照合同约定向委托单位负责，不得与被监理工程的承包单位以及建筑材料、建筑构配件和设备供应单位有隶属关系或者其他利害关系。
义务与禁止
-/
def check_b7b396a2af4b_20 : Branch := ⟨.db, "", "工程监理单位", "按照合同约定向委托单位负责", "与被监理工程的承包单位以及建筑材料、建筑构配件和设备供应单位有隶属关系或者其他利害关系"⟩
theorem rule_b7b396a2af4b_20 (e) :
    evaluate check_b7b396a2af4b_20 e = .opposed ↔ Violated check_b7b396a2af4b_20 e :=
  conflict_iff _ _
example : tests check_b7b396a2af4b_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bff0cb2805a0
原文节选
第九条（节选）　未受聘于建设工程勘察、设计单位的，不得从事建设工程勘察、设计活动。
分句条件禁止
-/
def check_b38087747f40_9 : Branch := ⟨.b, "未受聘于建设工程勘察、设计单位的", "", "从事建设工程勘察、设计活动", ""⟩
theorem rule_b38087747f40_9 (e) :
    evaluate check_b38087747f40_9 e = .opposed ↔ Violated check_b38087747f40_9 e :=
  conflict_iff _ _
example : tests check_b38087747f40_9 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第九条（节选）　线路管道等建设工程确实无法避让的，应当进行地震地质灾害评估，并采取预防和保护措施。
条件下的两项义务
-/
def check_638e27c35494_9 : Branch := ⟨.dd, "线路管道等建设工程确实无法避让的", "", "进行地震地质灾害评估", "采取预防和保护措施"⟩
theorem rule_638e27c35494_9 (e) :
    evaluate check_638e27c35494_9 e = .opposed ↔ Violated check_638e27c35494_9 e :=
  conflict_iff _ _
example : tests check_638e27c35494_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第十七条（节选）　建设工程施工图审查机构对施工图审查时，应当将抗震设防列为重要审查内容；
分句条件义务
-/
def check_638e27c35494_17 : Branch := ⟨.d, "建设工程施工图审查机构对施工图审查时", "", "将抗震设防列为重要审查内容", ""⟩
theorem rule_638e27c35494_17 (e) :
    evaluate check_638e27c35494_17 e = .opposed ↔ Violated check_638e27c35494_17 e :=
  conflict_iff _ _
example : tests check_638e27c35494_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第十九条（节选）　未经检测或者检测不合格的，不得进入工程建设的下一道工序。
分句条件禁止
-/
def check_638e27c35494_19 : Branch := ⟨.b, "未经检测或者检测不合格的", "", "进入工程建设的下一道工序", ""⟩
theorem rule_638e27c35494_19 (e) :
    evaluate check_638e27c35494_19 e = .opposed ↔ Violated check_638e27c35494_19 e :=
  conflict_iff _ _
example : tests check_638e27c35494_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第二十条（节选）　建设单位在组织建设工程竣工验收时，应当将建设工程抗震设防要求和抗震设计标准的执行情况纳入竣工验收内容；
分句条件义务
-/
def check_638e27c35494_20 : Branch := ⟨.d, "建设单位在组织建设工程竣工验收时", "", "将建设工程抗震设防要求和抗震设计标准的执行情况纳入竣工验收内容", ""⟩
theorem rule_638e27c35494_20 (e) :
    evaluate check_638e27c35494_20 e = .opposed ↔ Violated check_638e27c35494_20 e :=
  conflict_iff _ _
example : tests check_638e27c35494_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bffb50f305b9
原文节选
第二十五条（节选）　对建筑物进行装修改造时，不得拆除或者破坏梁、柱、承重墙等构件，不得影响建筑结构的抗震性能。
条件下的两项禁止
-/
def check_638e27c35494_25 : Branch := ⟨.bb, "对建筑物进行装修改造时", "", "拆除或者破坏梁、柱、承重墙等构件", "影响建筑结构的抗震性能"⟩
theorem rule_638e27c35494_25 (e) :
    evaluate check_638e27c35494_25 e = .opposed ↔ Violated check_638e27c35494_25 e :=
  conflict_iff _ _
example : tests check_638e27c35494_25 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f89169091b6a
原文节选
第九条（节选）　申请成立志愿服务组织的，应当依法在县级以上人民政府民政部门进行登记，并接受其监督和管理。
条件下的两项义务
-/
def check_ff656b7e3f30_9 : Branch := ⟨.dd, "申请成立志愿服务组织的", "", "依法在县级以上人民政府民政部门进行登记", "接受其监督和管理"⟩
theorem rule_ff656b7e3f30_9 (e) :
    evaluate check_ff656b7e3f30_9 e = .opposed ↔ Violated check_ff656b7e3f30_9 e :=
  conflict_iff _ _
example : tests check_ff656b7e3f30_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
原文节选
第二十三条（节选）　旱情解除后，县级以上人民政府防汛抗旱指挥机构应当及时组织拆除临时取水和截水设施，并通报有关部门。
条件下的两项义务
-/
def check_8f1c61244536_23 : Branch := ⟨.dd, "旱情解除后", "县级以上人民政府防汛抗旱指挥机构", "及时组织拆除临时取水和截水设施", "通报有关部门"⟩
theorem rule_8f1c61244536_23 (e) :
    evaluate check_8f1c61244536_23 e = .opposed ↔ Violated check_8f1c61244536_23 e :=
  conflict_iff _ _
example : tests check_8f1c61244536_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faab923b7f
原文节选
第二十六条（节选）　旱情缓解后，省人民政府防汛抗旱指挥机构应当及时宣布结束紧急抗旱期，并报告国家防汛抗旱总指挥部。
条件下的两项义务
-/
def check_8f1c61244536_26 : Branch := ⟨.dd, "旱情缓解后", "省人民政府防汛抗旱指挥机构", "及时宣布结束紧急抗旱期", "报告国家防汛抗旱总指挥部"⟩
theorem rule_8f1c61244536_26 (e) :
    evaluate check_8f1c61244536_26 e = .opposed ↔ Violated check_8f1c61244536_26 e :=
  conflict_iff _ _
example : tests check_8f1c61244536_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省整沟治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df30186154d87de7e59
原文节选
第十三条（节选）　整沟治理涉及停止使用的尾矿、煤矸石、废石等矿业固体废物贮存设施的，应当按照国家有关环境保护等规定进行封场，防止造成环境污染和生态破坏。
分句条件义务
-/
def check_7fc4d16f0a1f_13 : Branch := ⟨.d, "整沟治理涉及停止使用的尾矿、煤矸石、废石等矿业固体废物贮存设施的", "", "按照国家有关环境保护等规定进行封场，防止造成环境污染和生态破坏", ""⟩
theorem rule_7fc4d16f0a1f_13 (e) :
    evaluate check_7fc4d16f0a1f_13 e = .opposed ↔ Violated check_7fc4d16f0a1f_13 e :=
  conflict_iff _ _
example : tests check_7fc4d16f0a1f_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第二十九条（节选）　在颁发国有建设用地划拨决定书或者签订国有建设用地使用权出让合同前，省人民政府文物行政部门应当按照国家和省有关规定，组织进行考古调查、勘探、发掘等文物保护工作。
分句条件义务
-/
def check_b8ccdbd0218a_29 : Branch := ⟨.d, "在颁发国有建设用地划拨决定书或者签订国有建设用地使用权出让合同前", "省人民政府文物行政部门", "按照国家和省有关规定，组织进行考古调查、勘探、发掘等文物保护工作", ""⟩
theorem rule_b8ccdbd0218a_29 (e) :
    evaluate check_b8ccdbd0218a_29 e = .opposed ↔ Violated check_b8ccdbd0218a_29 e :=
  conflict_iff _ _
example : tests check_b8ccdbd0218a_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第三十六条（节选）　国有文物收藏单位之间交换馆藏文物的，应当经省人民政府文物行政部门批准，并报国务院文物行政部门备案。
条件下的两项义务
-/
def check_b8ccdbd0218a_36 : Branch := ⟨.dd, "国有文物收藏单位之间交换馆藏文物的", "", "经省人民政府文物行政部门批准", "报国务院文物行政部门备案"⟩
theorem rule_b8ccdbd0218a_36 (e) :
    evaluate check_b8ccdbd0218a_36 e = .opposed ↔ Violated check_b8ccdbd0218a_36 e :=
  conflict_iff _ _
example : tests check_b8ccdbd0218a_36 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f0197f890bb952553
原文节选
第三十九条（节选）　文物销售单位不得从事文物拍卖经营活动，不得设立文物拍卖企业。
两项禁止
-/
def check_b8ccdbd0218a_39 : Branch := ⟨.bb, "", "文物销售单位", "从事文物拍卖经营活动", "设立文物拍卖企业"⟩
theorem rule_b8ccdbd0218a_39 (e) :
    evaluate check_b8ccdbd0218a_39 e = .opposed ↔ Violated check_b8ccdbd0218a_39 e :=
  conflict_iff _ _
example : tests check_b8ccdbd0218a_39 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00192042cf66408bc
原文节选
第四十三条（节选）　符合受理条件的，应当及时办理，并将办理结果反馈当事人和12345政务服务便民热线。
条件下的两项义务
-/
def check_42fac611b41c_43 : Branch := ⟨.dd, "符合受理条件的", "", "及时办理", "将办理结果反馈当事人和12345政务服务便民热线"⟩
theorem rule_42fac611b41c_43 (e) :
    evaluate check_42fac611b41c_43 e = .opposed ↔ Violated check_42fac611b41c_43 e :=
  conflict_iff _ _
example : tests check_42fac611b41c_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省旅游条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128038bf44538
原文节选
第五十条（节选）　旅游管理部门发现旅游经营者未履行旅游安全责任或者其服务设施、设备不符合保障旅游者人身、财物安全的要求的，应当通知其立即整改，并向有关部门通报。
条件下的两项义务
-/
def check_d1eefdaebe9d_50 : Branch := ⟨.dd, "旅游管理部门发现旅游经营者未履行旅游安全责任或者其服务设施、设备不符合保障旅游者人身、财物安全的要求的", "", "通知其立即整改", "向有关部门通报"⟩
theorem rule_d1eefdaebe9d_50 (e) :
    evaluate check_d1eefdaebe9d_50 e = .opposed ↔ Violated check_d1eefdaebe9d_50 e :=
  conflict_iff _ _
example : tests check_d1eefdaebe9d_50 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fd977735c
原文节选
第十七条（节选）　无线电台（站）执照有效期届满需要继续使用的，应当在期限届满三十日前，向无线电管理机构申请换领无线电台（站）执照。
分句条件义务
-/
def check_86d81edf253f_17 : Branch := ⟨.d, "无线电台（站）执照有效期届满需要继续使用的", "", "在期限届满三十日前，向无线电管理机构申请换领无线电台（站）执照", ""⟩
theorem rule_86d81edf253f_17 (e) :
    evaluate check_86d81edf253f_17 e = .opposed ↔ Violated check_86d81edf253f_17 e :=
  conflict_iff _ _
example : tests check_86d81edf253f_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第九条（节选）　发现教唆、引诱、胁迫未成年人从事违法犯罪活动的，应当立即向公安机关报告。
分句条件义务
-/
def check_cb49d8ffcad8_9 : Branch := ⟨.d, "发现教唆、引诱、胁迫未成年人从事违法犯罪活动的", "", "立即向公安机关报告", ""⟩
theorem rule_cb49d8ffcad8_9 (e) :
    evaluate check_cb49d8ffcad8_9 e = .opposed ↔ Violated check_cb49d8ffcad8_9 e :=
  conflict_iff _ _
example : tests check_cb49d8ffcad8_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第十四条（节选）　劝返无效的，应当及时向教育行政部门书面报告。
分句条件义务
-/
def check_cb49d8ffcad8_14 : Branch := ⟨.d, "劝返无效的", "", "及时向教育行政部门书面报告", ""⟩
theorem rule_cb49d8ffcad8_14 (e) :
    evaluate check_cb49d8ffcad8_14 e = .opposed ↔ Violated check_cb49d8ffcad8_14 e :=
  conflict_iff _ _
example : tests check_cb49d8ffcad8_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第二十二条（节选）　学校、幼儿园发现对未成年人实施性侵害、性骚扰等违法犯罪行为的，应当立即向公安机关、教育行政部门报告，并对遭受性侵害、性骚扰的未成年人及时采取保护措施。
条件下的两项义务
-/
def check_cb49d8ffcad8_22 : Branch := ⟨.dd, "学校、幼儿园发现对未成年人实施性侵害、性骚扰等违法犯罪行为的", "", "立即向公安机关、教育行政部门报告", "对遭受性侵害、性骚扰的未成年人及时采取保护措施"⟩
theorem rule_cb49d8ffcad8_22 (e) :
    evaluate check_cb49d8ffcad8_22 e = .opposed ↔ Violated check_cb49d8ffcad8_22 e :=
  conflict_iff _ _
example : tests check_cb49d8ffcad8_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第三十条（节选）　对难以判明是否是未成年人的，应当要求其出示身份证件。
分句条件义务
-/
def check_cb49d8ffcad8_30 : Branch := ⟨.d, "对难以判明是否是未成年人的", "", "要求其出示身份证件", ""⟩
theorem rule_cb49d8ffcad8_30 (e) :
    evaluate check_cb49d8ffcad8_30 e = .opposed ↔ Violated check_cb49d8ffcad8_30 e :=
  conflict_iff _ _
example : tests check_cb49d8ffcad8_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190391b03a52919
原文节选
第五十五条（节选）　未成年人的父母或者其他监护人因外出务工等原因在一定期限内不能完全履行监护职责的，应当委托具有照护能力的完全民事行为能力人代为照护；
分句条件义务
-/
def check_cb49d8ffcad8_55 : Branch := ⟨.d, "未成年人的父母或者其他监护人因外出务工等原因在一定期限内不能完全履行监护职责的", "", "委托具有照护能力的完全民事行为能力人代为照护", ""⟩
theorem rule_cb49d8ffcad8_55 (e) :
    evaluate check_cb49d8ffcad8_55 e = .opposed ↔ Violated check_cb49d8ffcad8_55 e :=
  conflict_iff _ _
example : tests check_cb49d8ffcad8_55 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第十七条（节选）　因公共利益需要变更机关用地用途与权属的，应当征求管理该宗地的机关事务管理部门的意见,并依法予以补偿。
分句条件义务
-/
def check_4f43aa8b1966_17 : Branch := ⟨.d, "因公共利益需要变更机关用地用途与权属的", "", "征求管理该宗地的机关事务管理部门的意见,并依法予以补偿", ""⟩
theorem rule_4f43aa8b1966_17 (e) :
    evaluate check_4f43aa8b1966_17 e = .opposed ↔ Violated check_4f43aa8b1966_17 e :=
  conflict_iff _ _
example : tests check_4f43aa8b1966_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f6f1f6b30e17
原文节选
第十九条（节选）　需要收回的，应当依法收回出租的办公用房，统筹调剂使用。
分句条件义务
-/
def check_4f43aa8b1966_19 : Branch := ⟨.d, "需要收回的", "", "依法收回出租的办公用房，统筹调剂使用", ""⟩
theorem rule_4f43aa8b1966_19 (e) :
    evaluate check_4f43aa8b1966_19 e = .opposed ↔ Violated check_4f43aa8b1966_19 e :=
  conflict_iff _ _
example : tests check_4f43aa8b1966_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287c99543828
原文节选
第四十五条（节选）　村民委员会逾期不主持召开村民会议表决罢免要求的，乡（镇）人民政府应当在接到罢免要求满二十日之日起二十日内组织召开村民会议，投票表决罢免要求。
分句条件义务
-/
def check_f0dd1ae32a6b_45 : Branch := ⟨.d, "村民委员会逾期不主持召开村民会议表决罢免要求的", "乡（镇）人民政府", "在接到罢免要求满二十日之日起二十日内组织召开村民会议，投票表决罢免要求", ""⟩
theorem rule_f0dd1ae32a6b_45 (e) :
    evaluate check_f0dd1ae32a6b_45 e = .opposed ↔ Violated check_f0dd1ae32a6b_45 e :=
  conflict_iff _ _
example : tests check_f0dd1ae32a6b_45 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176a70084bf2402
原文节选
第十二条（节选）　尚未组建标准化技术委员会的，应当成立标准化技术专家组承担相关工作。
分句条件义务
-/
def check_53ed42c2849c_12 : Branch := ⟨.d, "尚未组建标准化技术委员会的", "", "成立标准化技术专家组承担相关工作", ""⟩
theorem rule_53ed42c2849c_12 (e) :
    evaluate check_53ed42c2849c_12 e = .opposed ↔ Violated check_53ed42c2849c_12 e :=
  conflict_iff _ _
example : tests check_53ed42c2849c_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第十四条（节选）　经批准设立的森林公园需要更名、分立、合并或者变更地界范围与隶属关系的，应当按照设立程序，报原批准机关批准。
分句条件义务
-/
def check_11f5a6be7026_14 : Branch := ⟨.d, "经批准设立的森林公园需要更名、分立、合并或者变更地界范围与隶属关系的", "", "按照设立程序，报原批准机关批准", ""⟩
theorem rule_11f5a6be7026_14 (e) :
    evaluate check_11f5a6be7026_14 e = .opposed ↔ Violated check_11f5a6be7026_14 e :=
  conflict_iff _ _
example : tests check_11f5a6be7026_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省森林公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fce8253de4
原文节选
第十八条（节选）　森林公园变更地界范围的，应当自批准之日起12个月内完成总体规划修编。
分句条件义务
-/
def check_11f5a6be7026_18 : Branch := ⟨.d, "森林公园变更地界范围的", "", "自批准之日起12个月内完成总体规划修编", ""⟩
theorem rule_11f5a6be7026_18 (e) :
    evaluate check_11f5a6be7026_18 e = .opposed ↔ Violated check_11f5a6be7026_18 e :=
  conflict_iff _ _
example : tests check_11f5a6be7026_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第十六条（节选）　国家机关、事业单位以及国有企业与民营企业在基础设施和公共服务等领域开展合作的，应当明确项目基本情况、民营企业回报机制、风险分担机制等事项，不得对民营企业设置不平等的条件。
条件下的义务与禁止
-/
def check_f5bc3fadea96_16 : Branch := ⟨.db, "国家机关、事业单位以及国有企业与民营企业在基础设施和公共服务等领域开展合作的", "", "明确项目基本情况、民营企业回报机制、风险分担机制等事项", "对民营企业设置不平等的条件"⟩
theorem rule_f5bc3fadea96_16 (e) :
    evaluate check_f5bc3fadea96_16 e = .opposed ↔ Violated check_f5bc3fadea96_16 e :=
  conflict_iff _ _
example : tests check_f5bc3fadea96_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第四十二条（节选）　因国家利益、社会公共利益确实需要改变政策承诺或者合同约定的，应当依照法定权限和程序进行，并依法予以补偿。
条件下的两项义务
-/
def check_f5bc3fadea96_42 : Branch := ⟨.dd, "因国家利益、社会公共利益确实需要改变政策承诺或者合同约定的", "", "依照法定权限和程序进行", "依法予以补偿"⟩
theorem rule_f5bc3fadea96_42 (e) :
    evaluate check_f5bc3fadea96_42 e = .opposed ↔ Violated check_f5bc3fadea96_42 e :=
  conflict_iff _ _
example : tests check_f5bc3fadea96_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd3be6fc056b
原文节选
第四十六条（节选）　因检测、维修、改造等原因需要中断或者停止服务的，应当在中断或者停止服务五日前告知。
分句条件义务
-/
def check_f5bc3fadea96_46 : Branch := ⟨.d, "因检测、维修、改造等原因需要中断或者停止服务的", "", "在中断或者停止服务五日前告知", ""⟩
theorem rule_f5bc3fadea96_46 (e) :
    evaluate check_f5bc3fadea96_46 e = .opposed ↔ Violated check_f5bc3fadea96_46 e :=
  conflict_iff _ _
example : tests check_f5bc3fadea96_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f8e0a53988
原文节选
第十九条（节选）　其他组织和个人不得向社会发布灾害性天气警报、预警信号，不得传播虚假气象灾害信息。
两项禁止
-/
def check_19e7972f0834_19 : Branch := ⟨.bb, "", "其他组织和个人", "向社会发布灾害性天气警报、预警信号", "传播虚假气象灾害信息"⟩
theorem rule_19e7972f0834_19 (e) :
    evaluate check_19e7972f0834_19 e = .opposed ↔ Violated check_19e7972f0834_19 e :=
  conflict_iff _ _
example : tests check_19e7972f0834_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第三十九条（节选）　回灌地下水的，不得恶化地下水水质；
分句条件禁止
-/
def check_13905b1b4cad_39 : Branch := ⟨.b, "回灌地下水的", "", "恶化地下水水质", ""⟩
theorem rule_13905b1b4cad_39 (e) :
    evaluate check_13905b1b4cad_39 e = .opposed ↔ Violated check_13905b1b4cad_39 e :=
  conflict_iff _ _
example : tests check_13905b1b4cad_39 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f88a10281cd9
原文节选
第五十二条（节选）　存在重大防洪隐患的，生态环境主管部门应当征求水行政主管部门意见。
分句条件义务
-/
def check_13905b1b4cad_52 : Branch := ⟨.d, "存在重大防洪隐患的", "生态环境主管部门", "征求水行政主管部门意见", ""⟩
theorem rule_13905b1b4cad_52 (e) :
    evaluate check_13905b1b4cad_52 e = .opposed ↔ Violated check_13905b1b4cad_52 e :=
  conflict_iff _ _
example : tests check_13905b1b4cad_52 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第十九条（节选）　造成水位下降、水源枯竭的，应当采取补救措施；
分句条件义务
-/
def check_1afa8a0a96d5_19 : Branch := ⟨.d, "造成水位下降、水源枯竭的", "", "采取补救措施", ""⟩
theorem rule_1afa8a0a96d5_19 (e) :
    evaluate check_1afa8a0a96d5_19 e = .opposed ↔ Violated check_1afa8a0a96d5_19 e :=
  conflict_iff _ _
example : tests check_1afa8a0a96d5_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第二十二条（节选）　利用水域从事旅游开发的，应当符合水功能区划和水环境保护功能区划的要求，不得污染水体和影响行洪安全。
条件下的义务与禁止
-/
def check_1afa8a0a96d5_22 : Branch := ⟨.db, "利用水域从事旅游开发的", "", "符合水功能区划和水环境保护功能区划的要求", "污染水体和影响行洪安全"⟩
theorem rule_1afa8a0a96d5_22 (e) :
    evaluate check_1afa8a0a96d5_22 e = .opposed ↔ Violated check_1afa8a0a96d5_22 e :=
  conflict_iff _ _
example : tests check_1afa8a0a96d5_22 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第二十六条（节选）　建设项目需要办理取水许可申请的，应当按照国家有关规定进行建设项目水资源论证，编制建设项目水资源论证报告书（表）。
分句条件义务
-/
def check_1afa8a0a96d5_26 : Branch := ⟨.d, "建设项目需要办理取水许可申请的", "", "按照国家有关规定进行建设项目水资源论证，编制建设项目水资源论证报告书（表）", ""⟩
theorem rule_1afa8a0a96d5_26 (e) :
    evaluate check_1afa8a0a96d5_26 e = .opposed ↔ Violated check_1afa8a0a96d5_26 e :=
  conflict_iff _ _
example : tests check_1afa8a0a96d5_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第二十九条（节选）　确需变更的，应当经原批准机关审查同意。
分句条件义务
-/
def check_1afa8a0a96d5_29 : Branch := ⟨.d, "确需变更的", "", "经原批准机关审查同意", ""⟩
theorem rule_1afa8a0a96d5_29 (e) :
    evaluate check_1afa8a0a96d5_29 e = .opposed ↔ Violated check_1afa8a0a96d5_29 e :=
  conflict_iff _ _
example : tests check_1afa8a0a96d5_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第三十六条（节选）　发生故障的，应当及时修复或者更换；
分句条件义务
-/
def check_1afa8a0a96d5_36 : Branch := ⟨.d, "发生故障的", "", "及时修复或者更换", ""⟩
theorem rule_1afa8a0a96d5_36 (e) :
    evaluate check_1afa8a0a96d5_36 e = .opposed ↔ Violated check_1afa8a0a96d5_36 e :=
  conflict_iff _ _
example : tests check_1afa8a0a96d5_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192754e351244ae
原文节选
第三十九条（节选）　已建成的，应当逐步配套再生水设施。
分句条件义务
-/
def check_1afa8a0a96d5_39 : Branch := ⟨.d, "已建成的", "", "逐步配套再生水设施", ""⟩
theorem rule_1afa8a0a96d5_39 (e) :
    evaluate check_1afa8a0a96d5_39 e = .opposed ↔ Violated check_1afa8a0a96d5_39 e :=
  conflict_iff _ _
example : tests check_1afa8a0a96d5_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第九条（节选）　汾河流域市、县（市、区）人民政府每年向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时，应当报告本行政区域内汾河流域水环境质量限期达标规划执行情况，并向社会公开。
条件下的两项义务
-/
def check_65a5093646bd_9 : Branch := ⟨.dd, "汾河流域市、县（市、区）人民政府每年向本级人民代表大会或者其常务委员会报告环境状况和环境保护目标完成情况时", "", "报告本行政区域内汾河流域水环境质量限期达标规划执行情况", "向社会公开"⟩
theorem rule_65a5093646bd_9 (e) :
    evaluate check_65a5093646bd_9 e = .opposed ↔ Violated check_65a5093646bd_9 e :=
  conflict_iff _ _
example : tests check_65a5093646bd_9 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省汾河流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eafe17c793b99
原文节选
第二十八条（节选）　环境保护行政主管部门在接到水污染事故报告后，应当立即向本级人民政府和上一级环境保护行政主管部门报告，并向相邻上游和下游的环境保护行政主管部门和水行政主管部门通报。
条件下的两项义务
-/
def check_65a5093646bd_28 : Branch := ⟨.dd, "环境保护行政主管部门在接到水污染事故报告后", "", "立即向本级人民政府和上一级环境保护行政主管部门报告", "向相邻上游和下游的环境保护行政主管部门和水行政主管部门通报"⟩
theorem rule_65a5093646bd_28 (e) :
    evaluate check_65a5093646bd_28 e = .opposed ↔ Violated check_65a5093646bd_28 e :=
  conflict_iff _ _
example : tests check_65a5093646bd_28 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第十五条（节选）　安排施工时，应当按照水行政主管部门审查批准的位置和界限进行。
分句条件义务
-/
def check_5fd285067b00_15 : Branch := ⟨.d, "安排施工时", "", "按照水行政主管部门审查批准的位置和界限进行", ""⟩
theorem rule_5fd285067b00_15 (e) :
    evaluate check_5fd285067b00_15 e = .opposed ↔ Violated check_5fd285067b00_15 e :=
  conflict_iff _ _
example : tests check_5fd285067b00_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a630a77e4529e
原文节选
第二十一条（节选）　已经围垦的，应当按照国家规定的防洪标准进行治理，有计划地退地还湖。
分句条件义务
-/
def check_5fd285067b00_21 : Branch := ⟨.d, "已经围垦的", "", "按照国家规定的防洪标准进行治理，有计划地退地还湖", ""⟩
theorem rule_5fd285067b00_21 (e) :
    evaluate check_5fd285067b00_21 e = .opposed ↔ Violated check_5fd285067b00_21 e :=
  conflict_iff _ _
example : tests check_5fd285067b00_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ccd5c92b15b57
原文节选
第十九条（节选）　经营者给予折扣、让利的，应当按比例折抵消费，并退还剩余的预付款及其利息。
条件下的两项义务
-/
def check_1e40c6ff9d63_19 : Branch := ⟨.dd, "经营者给予折扣、让利的", "", "按比例折抵消费", "退还剩余的预付款及其利息"⟩
theorem rule_1e40c6ff9d63_19 (e) :
    evaluate check_1e40c6ff9d63_19 e = .opposed ↔ Violated check_1e40c6ff9d63_19 e :=
  conflict_iff _ _
example : tests check_1e40c6ff9d63_19 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《山西省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196adf5aba039f1
原文节选
第二十三条（节选）　任何单位和个人不得埋压、圈占、遮挡消防水泵接合器，不得占用、堵塞、封闭消防取水码头、消防水鹤等公共消防设施。
两项禁止
-/
def check_926a84e4ae54_23 : Branch := ⟨.bb, "", "任何单位和个人", "埋压、圈占、遮挡消防水泵接合器", "占用、堵塞、封闭消防取水码头、消防水鹤等公共消防设施"⟩
theorem rule_926a84e4ae54_23 (e) :
    evaluate check_926a84e4ae54_23 e = .opposed ↔ Violated check_926a84e4ae54_23 e :=
  conflict_iff _ _
example : tests check_926a84e4ae54_23 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement
