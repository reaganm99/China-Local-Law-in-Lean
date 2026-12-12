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

/- 《中国（河南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01798e1229320262
原文节选
第十六条（节选）　发现在负面清单之外对外商投资实施或者变相实施准入特别管理措施的，应当要求实施部门依法取消或者终止。
分句条件义务
-/
def check_47349151b751_16 : Branch := ⟨.d, "发现在负面清单之外对外商投资实施或者变相实施准入特别管理措施的", "", "要求实施部门依法取消或者终止", ""⟩
theorem rule_47349151b751_16 (e) :
    evaluate check_47349151b751_16 e = .opposed ↔ Violated check_47349151b751_16 e :=
  conflict_iff _ _
example : tests check_47349151b751_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第十条（节选）　主管机关接到集会、游行、示威申请书后，应当在申请举行日期的二日前，将许可或者不许可的决定书面通知其负责人。
分句条件义务
-/
def check_8fdd60fcc0de_10 : Branch := ⟨.d, "主管机关接到集会、游行、示威申请书后", "", "在申请举行日期的二日前，将许可或者不许可的决定书面通知其负责人", ""⟩
theorem rule_8fdd60fcc0de_10 (e) :
    evaluate check_8fdd60fcc0de_10 e = .opposed ↔ Violated check_8fdd60fcc0de_10 e :=
  conflict_iff _ _
example : tests check_8fdd60fcc0de_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省《中华人民共和国集会游行示威法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837464776c6
原文节选
第十五条（节选）　参加人已经集合的，应当负责解散。
分句条件义务
-/
def check_8fdd60fcc0de_15 : Branch := ⟨.d, "参加人已经集合的", "", "负责解散", ""⟩
theorem rule_8fdd60fcc0de_15 (e) :
    evaluate check_8fdd60fcc0de_15 e = .opposed ↔ Violated check_8fdd60fcc0de_15 e :=
  conflict_iff _ _
example : tests check_8fdd60fcc0de_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192acdd9e576c8f
原文节选
第二十七条（节选）　侵权产品已经入境的，不得销售、使用该侵权产品或者以任何其他形式将其投放市场；
分句条件禁止
-/
def check_7c9c807c1a6a_27 : Branch := ⟨.b, "侵权产品已经入境的", "", "销售、使用该侵权产品或者以任何其他形式将其投放市场", ""⟩
theorem rule_7c9c807c1a6a_27 (e) :
    evaluate check_7c9c807c1a6a_27 e = .opposed ↔ Violated check_7c9c807c1a6a_27 e :=
  conflict_iff _ _
example : tests check_7c9c807c1a6a_27 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第二十三条（节选）　未经省中医药主管部门审查批准，任何组织和个人不得发布中医医疗广告；
分句条件禁止
-/
def check_43f39eac41b4_23 : Branch := ⟨.b, "未经省中医药主管部门审查批准", "任何组织和个人", "发布中医医疗广告", ""⟩
theorem rule_43f39eac41b4_23 (e) :
    evaluate check_43f39eac41b4_23 e = .opposed ↔ Violated check_43f39eac41b4_23 e :=
  conflict_iff _ _
example : tests check_43f39eac41b4_23 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a22501818e9ee8dd666b
原文节选
第二十八条（节选）　国家药品标准没有规定的，应当按照省药品监督管理部门制定的炮制规范炮制。
分句条件义务
-/
def check_43f39eac41b4_28 : Branch := ⟨.d, "国家药品标准没有规定的", "", "按照省药品监督管理部门制定的炮制规范炮制", ""⟩
theorem rule_43f39eac41b4_28 (e) :
    evaluate check_43f39eac41b4_28 e = .opposed ↔ Violated check_43f39eac41b4_28 e :=
  conflict_iff _ _
example : tests check_43f39eac41b4_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省中原农谷发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902a507fc5748b
原文节选
第三十三条（节选）　在中原农谷范围内进行建筑物、构筑物、道路和其他工程建设的，应当符合国土空间规划要求，并按照法定程序报请批准。
条件下的两项义务
-/
def check_1fe9cc259ca2_33 : Branch := ⟨.dd, "在中原农谷范围内进行建筑物、构筑物、道路和其他工程建设的", "", "符合国土空间规划要求", "按照法定程序报请批准"⟩
theorem rule_1fe9cc259ca2_33 (e) :
    evaluate check_1fe9cc259ca2_33 e = .opposed ↔ Violated check_1fe9cc259ca2_33 e :=
  conflict_iff _ _
example : tests check_1fe9cc259ca2_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省事业单位改革发展条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594772bbd2adb
原文节选
第十二条（节选）　没有依法授权的事业单位不得承担行政职能，不得以国家机关名义实施社会管理活动。
两项禁止
-/
def check_c5bf98457382_12 : Branch := ⟨.bb, "", "没有依法授权的事业单位", "承担行政职能", "以国家机关名义实施社会管理活动"⟩
theorem rule_c5bf98457382_12 (e) :
    evaluate check_c5bf98457382_12 e = .opposed ↔ Violated check_c5bf98457382_12 e :=
  conflict_iff _ _
example : tests check_c5bf98457382_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省云台山景区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e2766e531a
原文节选
第九条（节选）　已经建设的，当地人民政府应当责令限期拆除或迁移。
分句条件义务
-/
def check_9d14d090eaf7_9 : Branch := ⟨.d, "已经建设的", "当地人民政府", "责令限期拆除或迁移", ""⟩
theorem rule_9d14d090eaf7_9 (e) :
    evaluate check_9d14d090eaf7_9 e = .opposed ↔ Violated check_9d14d090eaf7_9 e :=
  conflict_iff _ _
example : tests check_9d14d090eaf7_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第六条（节选）　任何单位和个人不得对企业产品及其服务质量进行综合评价，不得开展带有排序、评比、推荐性质的企业或者商品信息发布活动；
两项禁止
-/
def check_b58a1ca4ad30_6 : Branch := ⟨.bb, "", "任何单位和个人", "对企业产品及其服务质量进行综合评价", "开展带有排序、评比、推荐性质的企业或者商品信息发布活动"⟩
theorem rule_b58a1ca4ad30_6 (e) :
    evaluate check_b58a1ca4ad30_6 e = .opposed ↔ Violated check_b58a1ca4ad30_6 e :=
  conflict_iff _ _
example : tests check_b58a1ca4ad30_6 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第三十七条（节选）　给当事人造成损失的，应当依法赔偿。
分句条件义务
-/
def check_b58a1ca4ad30_37 : Branch := ⟨.d, "给当事人造成损失的", "", "依法赔偿", ""⟩
theorem rule_b58a1ca4ad30_37 (e) :
    evaluate check_b58a1ca4ad30_37 e = .opposed ↔ Violated check_b58a1ca4ad30_37 e :=
  conflict_iff _ _
example : tests check_b58a1ca4ad30_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第三十八条（节选）　给当事人造成损失的，应当依法赔偿。
分句条件义务
-/
def check_b58a1ca4ad30_38 : Branch := ⟨.d, "给当事人造成损失的", "", "依法赔偿", ""⟩
theorem rule_b58a1ca4ad30_38 (e) :
    evaluate check_b58a1ca4ad30_38 e = .opposed ↔ Violated check_b58a1ca4ad30_38 e :=
  conflict_iff _ _
example : tests check_b58a1ca4ad30_38 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第八条（节选）　代表应当正确处理执行代表职务与从事个人职业活动的关系，不得利用提出建议、批评和意见牟取个人利益。
义务与禁止
-/
def check_399f28a2a29b_8 : Branch := ⟨.db, "", "代表", "正确处理执行代表职务与从事个人职业活动的关系", "利用提出建议、批评和意见牟取个人利益"⟩
theorem rule_399f28a2a29b_8 (e) :
    evaluate check_399f28a2a29b_8 e = .opposed ↔ Violated check_399f28a2a29b_8 e :=
  conflict_iff _ _
example : tests check_399f28a2a29b_8 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第十三条（节选）　需要两个以上单位分别办理的，应当确定分别承办单位。
分句条件义务
-/
def check_399f28a2a29b_13 : Branch := ⟨.d, "需要两个以上单位分别办理的", "", "确定分别承办单位", ""⟩
theorem rule_399f28a2a29b_13 (e) :
    evaluate check_399f28a2a29b_13 e = .opposed ↔ Violated check_399f28a2a29b_13 e :=
  conflict_iff _ _
example : tests check_399f28a2a29b_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省人民代表大会代表建议、批评和意见办理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ed230723b
原文节选
第十八条（节选）　代表建议、批评和意见由两个以上单位分别承办的，各承办单位应当按照各自的职责办理，并分别答复代表。
条件下的两项义务
-/
def check_399f28a2a29b_18 : Branch := ⟨.dd, "代表建议、批评和意见由两个以上单位分别承办的", "各承办单位", "按照各自的职责办理", "分别答复代表"⟩
theorem rule_399f28a2a29b_18 (e) :
    evaluate check_399f28a2a29b_18 e = .opposed ↔ Violated check_399f28a2a29b_18 e :=
  conflict_iff _ _
example : tests check_399f28a2a29b_18 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第四十九条（节选）　受警告、记过、记大过、降级处分的，提请单位应当及时报送省人大常委会。
分句条件义务
-/
def check_a3d9d05d8c08_49 : Branch := ⟨.d, "受警告、记过、记大过、降级处分的", "提请单位", "及时报送省人大常委会", ""⟩
theorem rule_a3d9d05d8c08_49 (e) :
    evaluate check_a3d9d05d8c08_49 e = .opposed ↔ Violated check_a3d9d05d8c08_49 e :=
  conflict_iff _ _
example : tests check_a3d9d05d8c08_49 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5d0b46b12e2
原文节选
第十六条（节选）　决议、决定对办结期限有规定的，执行机关应当在规定期限内办结；
分句条件义务
-/
def check_3f32698cdd79_16 : Branch := ⟨.d, "决议、决定对办结期限有规定的", "执行机关", "在规定期限内办结", ""⟩
theorem rule_3f32698cdd79_16 (e) :
    evaluate check_3f32698cdd79_16 e = .opposed ↔ Violated check_3f32698cdd79_16 e :=
  conflict_iff _ _
example : tests check_3f32698cdd79_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1c6903b80905
原文节选
第十七条（节选）　不提请省人大常委会会议审议的，应当向省人大常委会会议报告或者向提案人说明。
分句条件义务
-/
def check_eeb93629a5ec_17 : Branch := ⟨.d, "不提请省人大常委会会议审议的", "", "向省人大常委会会议报告或者向提案人说明", ""⟩
theorem rule_eeb93629a5ec_17 (e) :
    evaluate check_eeb93629a5ec_17 e = .opposed ↔ Violated check_eeb93629a5ec_17 e :=
  conflict_iff _ _
example : tests check_eeb93629a5ec_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第二十二条（节选）　列席人员因病或者其他特殊原因不能列席本次省人民代表大会会议的，应当会前向省人民代表大会常务委员会书面请假；
分句条件义务
-/
def check_f58f26040028_22 : Branch := ⟨.d, "列席人员因病或者其他特殊原因不能列席本次省人民代表大会会议的", "", "会前向省人民代表大会常务委员会书面请假", ""⟩
theorem rule_f58f26040028_22 (e) :
    evaluate check_f58f26040028_22 e = .opposed ↔ Violated check_f58f26040028_22 e :=
  conflict_iff _ _
example : tests check_f58f26040028_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第十一条（节选）　协商代表因故缺额的，应当及时确定新的协商代表补缺，并告知对方。
条件下的两项义务
-/
def check_7badb2e6bccf_11 : Branch := ⟨.dd, "协商代表因故缺额的", "", "及时确定新的协商代表补缺", "告知对方"⟩
theorem rule_7badb2e6bccf_11 (e) :
    evaluate check_7badb2e6bccf_11 e = .opposed ↔ Violated check_7badb2e6bccf_11 e :=
  conflict_iff _ _
example : tests check_7badb2e6bccf_11 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第十二条（节选）　各级人民政府及有关部门不得限制或者变相限制外地经营主体到本地从事生产经营活动，不得限制外地商品、服务进入本地市场。
两项禁止
-/
def check_691b26ad3739_12 : Branch := ⟨.bb, "", "各级人民政府及有关部门", "限制或者变相限制外地经营主体到本地从事生产经营活动", "限制外地商品、服务进入本地市场"⟩
theorem rule_691b26ad3739_12 (e) :
    evaluate check_691b26ad3739_12 e = .opposed ↔ Violated check_691b26ad3739_12 e :=
  conflict_iff _ _
example : tests check_691b26ad3739_12 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第二十七条（节选）　各级人民政府及有关部门应当履行向经营主体依法作出的政策承诺和依法订立的各类合同，不得以行政区划调整、政府换届、机构或者职能调整以及相关人员更替等为由违约、毁约。
义务与禁止
-/
def check_691b26ad3739_27 : Branch := ⟨.db, "", "各级人民政府及有关部门", "履行向经营主体依法作出的政策承诺和依法订立的各类合同", "以行政区划调整、政府换届、机构或者职能调整以及相关人员更替等为由违约、毁约"⟩
theorem rule_691b26ad3739_27 (e) :
    evaluate check_691b26ad3739_27 e = .opposed ↔ Violated check_691b26ad3739_27 e :=
  conflict_iff _ _
example : tests check_691b26ad3739_27 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第三十九条（节选）　对于作出符合规定承诺的，应当直接办理并作出决定。
分句条件义务
-/
def check_691b26ad3739_39 : Branch := ⟨.d, "对于作出符合规定承诺的", "", "直接办理并作出决定", ""⟩
theorem rule_691b26ad3739_39 (e) :
    evaluate check_691b26ad3739_39 e = .opposed ↔ Violated check_691b26ad3739_39 e :=
  conflict_iff _ _
example : tests check_691b26ad3739_39 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e05f1ab0e20
原文节选
第七十一条（节选）　需要对经营主体及其法定代表人、主要管理人员以及实际控制人的涉案财物采取查封、扣押、冻结等措施的，应当严格依法进行，不得超权限、超范围、超数额、超时限查封、扣押、冻结财物。
条件下的义务与禁止
-/
def check_691b26ad3739_71 : Branch := ⟨.db, "需要对经营主体及其法定代表人、主要管理人员以及实际控制人的涉案财物采取查封、扣押、冻结等措施的", "", "严格依法进行", "超权限、超范围、超数额、超时限查封、扣押、冻结财物"⟩
theorem rule_691b26ad3739_71 (e) :
    evaluate check_691b26ad3739_71 e = .opposed ↔ Violated check_691b26ad3739_71 e :=
  conflict_iff _ _
example : tests check_691b26ad3739_71 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第二十九条（节选）　继承人、受遗赠人提取死亡职工住房公积金账户内存储余额的，应当提供职工死亡证明和与死亡职工的身份关系证明或者遗赠证明；
分句条件义务
-/
def check_df76a975640b_29 : Branch := ⟨.d, "继承人、受遗赠人提取死亡职工住房公积金账户内存储余额的", "", "提供职工死亡证明和与死亡职工的身份关系证明或者遗赠证明", ""⟩
theorem rule_df76a975640b_29 (e) :
    evaluate check_df76a975640b_29 e = .opposed ↔ Violated check_df76a975640b_29 e :=
  conflict_iff _ _
example : tests check_df76a975640b_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第三十三条（节选）　缴存住房公积金的职工申请住房公积金贷款的，应当与受委托银行签订借款合同，并提供担保。
条件下的两项义务
-/
def check_df76a975640b_33 : Branch := ⟨.dd, "缴存住房公积金的职工申请住房公积金贷款的", "", "与受委托银行签订借款合同", "提供担保"⟩
theorem rule_df76a975640b_33 (e) :
    evaluate check_df76a975640b_33 e = .opposed ↔ Violated check_df76a975640b_33 e :=
  conflict_iff _ _
example : tests check_df76a975640b_33 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df1e481df4
原文节选
第四十三条（节选）　被检查单位应当如实提供单位职工工资发放情况和住房公积金缴存情况，不得拒绝。
义务与禁止
-/
def check_df76a975640b_43 : Branch := ⟨.db, "", "被检查单位", "如实提供单位职工工资发放情况和住房公积金缴存情况", "拒绝"⟩
theorem rule_df76a975640b_43 (e) :
    evaluate check_df76a975640b_43 e = .opposed ↔ Violated check_df76a975640b_43 e :=
  conflict_iff _ _
example : tests check_df76a975640b_43 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b4e0f059f30e1
原文节选
第四十五条（节选）　任何单位或者个人不得擅自改变体育设施的建设项目和功能，不得缩小其建设规模和降低其用地指标。
两项禁止
-/
def check_4568346432a9_45 : Branch := ⟨.bb, "", "任何单位或者个人", "擅自改变体育设施的建设项目和功能", "缩小其建设规模和降低其用地指标"⟩
theorem rule_4568346432a9_45 (e) :
    evaluate check_4568346432a9_45 e = .opposed ↔ Violated check_4568346432a9_45 e :=
  conflict_iff _ _
example : tests check_4568346432a9_45 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第二十七条（节选）　电力设施建设项目取得建设工程规划许可证后，电力行政管理部门应当根据建设工程规划许可和电力设施保护范围的要求，依法确定电力设施保护区并予以公告和设立标志。
分句条件义务
-/
def check_257d9f1ff3e6_27 : Branch := ⟨.d, "电力设施建设项目取得建设工程规划许可证后", "电力行政管理部门", "根据建设工程规划许可和电力设施保护范围的要求，依法确定电力设施保护区并予以公告和设立标志", ""⟩
theorem rule_257d9f1ff3e6_27 (e) :
    evaluate check_257d9f1ff3e6_27 e = .opposed ↔ Violated check_257d9f1ff3e6_27 e :=
  conflict_iff _ _
example : tests check_257d9f1ff3e6_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第二十八条（节选）　330千伏及以下架空电力线路确需跨越建筑物或者构筑物的，电力设施建设单位应当按照国家有关技术规范采取安全措施，确保跨越安全距离。
分句条件义务
-/
def check_257d9f1ff3e6_28 : Branch := ⟨.d, "330千伏及以下架空电力线路确需跨越建筑物或者构筑物的", "电力设施建设单位", "按照国家有关技术规范采取安全措施，确保跨越安全距离", ""⟩
theorem rule_257d9f1ff3e6_28 (e) :
    evaluate check_257d9f1ff3e6_28 e = .opposed ↔ Violated check_257d9f1ff3e6_28 e :=
  conflict_iff _ _
example : tests check_257d9f1ff3e6_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第三十五条（节选）　城乡建设、改造涉及电力设施迁移、拆除的，建设单位应当事先告知电力设施产权人，并对需要迁移、拆除的电力设施以及其他相关费用予以补偿。
条件下的两项义务
-/
def check_257d9f1ff3e6_35 : Branch := ⟨.dd, "城乡建设、改造涉及电力设施迁移、拆除的", "建设单位", "事先告知电力设施产权人", "对需要迁移、拆除的电力设施以及其他相关费用予以补偿"⟩
theorem rule_257d9f1ff3e6_35 (e) :
    evaluate check_257d9f1ff3e6_35 e = .opposed ↔ Violated check_257d9f1ff3e6_35 e :=
  conflict_iff _ _
example : tests check_257d9f1ff3e6_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第四十一条（节选）　供电企业必须执行国家规定的电价，不得擅自设立收费项目或者变更收费标准。
义务与禁止
-/
def check_257d9f1ff3e6_41 : Branch := ⟨.db, "", "供电企业", "执行国家规定的电价", "擅自设立收费项目或者变更收费标准"⟩
theorem rule_257d9f1ff3e6_41 (e) :
    evaluate check_257d9f1ff3e6_41 e = .opposed ↔ Violated check_257d9f1ff3e6_41 e :=
  conflict_iff _ _
example : tests check_257d9f1ff3e6_41 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第四十九条（节选）　任何单位或者个人不得胁迫、指使、协助他人窃电或者向他人传授窃电方法，不得制造、销售、使用窃电装置。
两项禁止
-/
def check_257d9f1ff3e6_49 : Branch := ⟨.bb, "", "任何单位或者个人", "胁迫、指使、协助他人窃电或者向他人传授窃电方法", "制造、销售、使用窃电装置"⟩
theorem rule_257d9f1ff3e6_49 (e) :
    evaluate check_257d9f1ff3e6_49 e = .opposed ↔ Violated check_257d9f1ff3e6_49 e :=
  conflict_iff _ _
example : tests check_257d9f1ff3e6_49 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省供用电条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e1f8a0ea2
原文节选
第五十条（节选）　对情节严重的，应当向公安机关报案。
分句条件义务
-/
def check_257d9f1ff3e6_50 : Branch := ⟨.d, "对情节严重的", "", "向公安机关报案", ""⟩
theorem rule_257d9f1ff3e6_50 (e) :
    evaluate check_257d9f1ff3e6_50 e = .opposed ↔ Violated check_257d9f1ff3e6_50 e :=
  conflict_iff _ _
example : tests check_257d9f1ff3e6_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第八条（节选）　在组织实施应用类科技项目时，应当在项目合同中明确项目承担者的科技成果转化义务。
分句条件义务
-/
def check_42ea0b1b1720_8 : Branch := ⟨.d, "在组织实施应用类科技项目时", "", "在项目合同中明确项目承担者的科技成果转化义务", ""⟩
theorem rule_42ea0b1b1720_8 (e) :
    evaluate check_42ea0b1b1720_8 e = .opposed ↔ Violated check_42ea0b1b1720_8 e :=
  conflict_iff _ _
example : tests check_42ea0b1b1720_8 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016dd83276b549b5
原文节选
第四十一条（节选）　以作价投资方式转化科技成果的，应当在股权登记或者变更时完成股权奖励。
分句条件义务
-/
def check_42ea0b1b1720_41 : Branch := ⟨.d, "以作价投资方式转化科技成果的", "", "在股权登记或者变更时完成股权奖励", ""⟩
theorem rule_42ea0b1b1720_41 (e) :
    evaluate check_42ea0b1b1720_41 e = .opposed ↔ Violated check_42ea0b1b1720_41 e :=
  conflict_iff _ _
example : tests check_42ea0b1b1720_41 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省促进高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d883b11777
原文节选
第五十六条（节选）　给当事人造成财产损失的，应当依法予以赔偿。
分句条件义务
-/
def check_5e5278600723_56 : Branch := ⟨.d, "给当事人造成财产损失的", "", "依法予以赔偿", ""⟩
theorem rule_5e5278600723_56 (e) :
    evaluate check_5e5278600723_56 e = .opposed ↔ Violated check_5e5278600723_56 e :=
  conflict_iff _ _
example : tests check_5e5278600723_56 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省保障税收服务发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b4072373550bb
原文节选
第十四条（节选）　符合减免税条件的纳税人申请开具减免税证明的，税务机关应当及时开具。
分句条件义务
-/
def check_79443357d75e_14 : Branch := ⟨.d, "符合减免税条件的纳税人申请开具减免税证明的", "税务机关", "及时开具", ""⟩
theorem rule_79443357d75e_14 (e) :
    evaluate check_79443357d75e_14 e = .opposed ↔ Violated check_79443357d75e_14 e :=
  conflict_iff _ _
example : tests check_79443357d75e_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省信阳南湾水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e2250046dd
原文节选
第二十九条（节选）　造成损毁的，应当赔偿损失；
分句条件义务
-/
def check_396681e8ad0c_29 : Branch := ⟨.d, "造成损毁的", "", "赔偿损失", ""⟩
theorem rule_396681e8ad0c_29 (e) :
    evaluate check_396681e8ad0c_29 e = .opposed ↔ Violated check_396681e8ad0c_29 e :=
  conflict_iff _ _
example : tests check_396681e8ad0c_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第十五条（节选）　设区的市、县（市）人民政府自然资源部门在拟定国有建设用地使用权出让方案时，应当将规划条件确定的社区养老服务设施位置要求、建设标准等建设意见以及产权移交等要求作为土地供应的条件，纳入出让公告和出让须知,同时在国有建设用地使用权出让合同中予以明确。
分句条件义务
-/
def check_6c7ad6bbc85f_15 : Branch := ⟨.d, "设区的市、县（市）人民政府自然资源部门在拟定国有建设用地使用权出让方案时", "", "将规划条件确定的社区养老服务设施位置要求、建设标准等建设意见以及产权移交等要求作为土地供应的条件，纳入出让公告和出让须知,同时在国有建设用地使用权出让合同中予以明确", ""⟩
theorem rule_6c7ad6bbc85f_15 (e) :
    evaluate check_6c7ad6bbc85f_15 e = .opposed ↔ Violated check_6c7ad6bbc85f_15 e :=
  conflict_iff _ _
example : tests check_6c7ad6bbc85f_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第三十五条（节选）　设置养老机构的，应当依法办理登记手续，并向所在地县级人民政府民政部门备案。
条件下的两项义务
-/
def check_6c7ad6bbc85f_35 : Branch := ⟨.dd, "设置养老机构的", "", "依法办理登记手续", "向所在地县级人民政府民政部门备案"⟩
theorem rule_6c7ad6bbc85f_35 (e) :
    evaluate check_6c7ad6bbc85f_35 e = .opposed ↔ Violated check_6c7ad6bbc85f_35 e :=
  conflict_iff _ _
example : tests check_6c7ad6bbc85f_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第四十二条（节选）　养老机构暂停、终止养老服务的，应当在暂停或者终止服务六十日前，向备案的民政部门提交老年人安置方案。
分句条件义务
-/
def check_6c7ad6bbc85f_42 : Branch := ⟨.d, "养老机构暂停、终止养老服务的", "", "在暂停或者终止服务六十日前，向备案的民政部门提交老年人安置方案", ""⟩
theorem rule_6c7ad6bbc85f_42 (e) :
    evaluate check_6c7ad6bbc85f_42 e = .opposed ↔ Violated check_6c7ad6bbc85f_42 e :=
  conflict_iff _ _
example : tests check_6c7ad6bbc85f_42 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182ee60df8f0071
原文节选
第五十八条（节选）　需要缴纳供水、供电、供气、供暖等城市基础设施配套费的，应当予以减免。
分句条件义务
-/
def check_6c7ad6bbc85f_58 : Branch := ⟨.d, "需要缴纳供水、供电、供气、供暖等城市基础设施配套费的", "", "予以减免", ""⟩
theorem rule_6c7ad6bbc85f_58 (e) :
    evaluate check_6c7ad6bbc85f_58 e = .opposed ↔ Violated check_6c7ad6bbc85f_58 e :=
  conflict_iff _ _
example : tests check_6c7ad6bbc85f_58 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第二十七条（节选）　确实难以保持航道原有船舶通过能力的，应当采取相应的补救措施；
分句条件义务
-/
def check_35f68b6191dd_27 : Branch := ⟨.d, "确实难以保持航道原有船舶通过能力的", "", "采取相应的补救措施", ""⟩
theorem rule_35f68b6191dd_27 (e) :
    evaluate check_35f68b6191dd_27 e = .opposed ↔ Violated check_35f68b6191dd_27 e :=
  conflict_iff _ _
example : tests check_35f68b6191dd_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第二十四条（节选）　军人家属前往部队探亲的，其所在单位应当按照规定安排假期并保障相应的薪酬待遇，不得因其享受探亲假期而辞退、解聘或者解除劳动关系、扣减工资、奖金和福利等。
条件下的义务与禁止
-/
def check_8de74ae6bae2_24 : Branch := ⟨.db, "军人家属前往部队探亲的", "其所在单位", "按照规定安排假期并保障相应的薪酬待遇", "因其享受探亲假期而辞退、解聘或者解除劳动关系、扣减工资、奖金和福利等"⟩
theorem rule_8de74ae6bae2_24 (e) :
    evaluate check_8de74ae6bae2_24 e = .opposed ↔ Violated check_8de74ae6bae2_24 e :=
  conflict_iff _ _
example : tests check_8de74ae6bae2_24 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第十九条（节选）　未经验收或者验收不合格的，不得交付使用。
分句条件禁止
-/
def check_9104310cc12f_19 : Branch := ⟨.b, "未经验收或者验收不合格的", "", "交付使用", ""⟩
theorem rule_9104310cc12f_19 (e) :
    evaluate check_9104310cc12f_19 e = .opposed ↔ Violated check_9104310cc12f_19 e :=
  conflict_iff _ _
example : tests check_9104310cc12f_19 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e91060eb2
原文节选
第二十六条（节选）　县道和乡道因养护作业需要中断交通的，应当报县级交通运输主管部门同意，并按照规定设置绕行标志；
条件下的两项义务
-/
def check_9104310cc12f_26 : Branch := ⟨.dd, "县道和乡道因养护作业需要中断交通的", "", "报县级交通运输主管部门同意", "按照规定设置绕行标志"⟩
theorem rule_9104310cc12f_26 (e) :
    evaluate check_9104310cc12f_26 e = .opposed ↔ Violated check_9104310cc12f_26 e :=
  conflict_iff _ _
example : tests check_9104310cc12f_26 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第十八条（节选）　在饮用水水源二级保护区内从事旅游活动的，应当按照规定采取措施，防止污染水体。
分句条件义务
-/
def check_8c4887704ab6_18 : Branch := ⟨.d, "在饮用水水源二级保护区内从事旅游活动的", "", "按照规定采取措施，防止污染水体", ""⟩
theorem rule_8c4887704ab6_18 (e) :
    evaluate check_8c4887704ab6_18 e = .opposed ↔ Violated check_8c4887704ab6_18 e :=
  conflict_iff _ _
example : tests check_8c4887704ab6_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第二十六条（节选）　未经南水北调工程管理单位同意，不得进入设置安全隔离设施的工程管理范围。
分句条件禁止
-/
def check_8c4887704ab6_26 : Branch := ⟨.b, "未经南水北调工程管理单位同意", "", "进入设置安全隔离设施的工程管理范围", ""⟩
theorem rule_8c4887704ab6_26 (e) :
    evaluate check_8c4887704ab6_26 e = .opposed ↔ Violated check_8c4887704ab6_26 e :=
  conflict_iff _ _
example : tests check_8c4887704ab6_26 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省南水北调饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040e1cbc646d3
原文节选
第三十条（节选）　抢修结束后，南水北调工程管理单位应当恢复原状；
分句条件义务
-/
def check_8c4887704ab6_30 : Branch := ⟨.d, "抢修结束后", "南水北调工程管理单位", "恢复原状", ""⟩
theorem rule_8c4887704ab6_30 (e) :
    evaluate check_8c4887704ab6_30 e = .opposed ↔ Violated check_8c4887704ab6_30 e :=
  conflict_iff _ _
example : tests check_8c4887704ab6_30 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c5dbea1ecc
原文节选
第三十一条（节选）　给被侵害的经营者、用户、消费者造成损害的，应当承担损害赔偿责任。
分句条件义务
-/
def check_3f887d66067d_31 : Branch := ⟨.d, "给被侵害的经营者、用户、消费者造成损害的", "", "承担损害赔偿责任", ""⟩
theorem rule_3f887d66067d_31 (e) :
    evaluate check_3f887d66067d_31 e = .opposed ↔ Violated check_3f887d66067d_31 e :=
  conflict_iff _ _
example : tests check_3f887d66067d_31 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第三十六条（节选）　人民法院受理申请后，应当在七十二小时内作出人身安全保护令或者驳回申请；
分句条件义务
-/
def check_88c8522c2377_36 : Branch := ⟨.d, "人民法院受理申请后", "", "在七十二小时内作出人身安全保护令或者驳回申请", ""⟩
theorem rule_88c8522c2377_36 (e) :
    evaluate check_88c8522c2377_36 e = .opposed ↔ Violated check_88c8522c2377_36 e :=
  conflict_iff _ _
example : tests check_88c8522c2377_36 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第三十七条（节选）　申请人已搬离与被申请人共同住所的，不得将申请人的行踪或者联系方式告知被申请人，不得在人身安全保护令中列明申请人的现住所。
条件下的两项禁止
-/
def check_88c8522c2377_37 : Branch := ⟨.bb, "申请人已搬离与被申请人共同住所的", "", "将申请人的行踪或者联系方式告知被申请人", "在人身安全保护令中列明申请人的现住所"⟩
theorem rule_88c8522c2377_37 (e) :
    evaluate check_88c8522c2377_37 e = .opposed ↔ Violated check_88c8522c2377_37 e :=
  conflict_iff _ _
example : tests check_88c8522c2377_37 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第二十四条（节选）　确需调整的，应当按照程序提请批准或者决定。
分句条件义务
-/
def check_d8803f276de1_24 : Branch := ⟨.d, "确需调整的", "", "按照程序提请批准或者决定", ""⟩
theorem rule_d8803f276de1_24 (e) :
    evaluate check_d8803f276de1_24 e = .opposed ↔ Violated check_d8803f276de1_24 e :=
  conflict_iff _ _
example : tests check_d8803f276de1_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a14276acf65a73
原文节选
第三十二条（节选）　县级以上人民代表大会常务委员会审议发展规划实施情况的中期评估报告前，财政经济委员会应当会同有关专门委员会开展专题调查研究，并向常务委员会提出调研报告。
条件下的两项义务
-/
def check_d8803f276de1_32 : Branch := ⟨.dd, "县级以上人民代表大会常务委员会审议发展规划实施情况的中期评估报告前", "财政经济委员会", "会同有关专门委员会开展专题调查研究", "向常务委员会提出调研报告"⟩
theorem rule_d8803f276de1_32 (e) :
    evaluate check_d8803f276de1_32 e = .opposed ↔ Violated check_d8803f276de1_32 e :=
  conflict_iff _ _
example : tests check_d8803f276de1_32 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第二十一条（节选）　不属于职责范围内的，应当及时移送相关备案审查机关处理。
分句条件义务
-/
def check_d76a9909748f_21 : Branch := ⟨.d, "不属于职责范围内的", "", "及时移送相关备案审查机关处理", ""⟩
theorem rule_d76a9909748f_21 (e) :
    evaluate check_d76a9909748f_21 e = .opposed ↔ Violated check_d76a9909748f_21 e :=
  conflict_iff _ _
example : tests check_d76a9909748f_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第三十一条（节选）　人大常委会要求修改、废止、清理的，制定机关应当立即执行，并在一个月内将执行情况向人大常委会书面报告。
条件下的两项义务
-/
def check_d76a9909748f_31 : Branch := ⟨.dd, "人大常委会要求修改、废止、清理的", "制定机关", "立即执行", "在一个月内将执行情况向人大常委会书面报告"⟩
theorem rule_d76a9909748f_31 (e) :
    evaluate check_d76a9909748f_31 e = .opposed ↔ Violated check_d76a9909748f_31 e :=
  conflict_iff _ _
example : tests check_d76a9909748f_31 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第二十四条（节选）　尾矿、煤矸石、废石等矿业固体废物贮存设施停止使用后，矿山企业应当按照国家有关生态环境保护等规定进行封场和生态修复，防止造成环境污染和生态破坏。
分句条件义务
-/
def check_044d9136fc0b_24 : Branch := ⟨.d, "尾矿、煤矸石、废石等矿业固体废物贮存设施停止使用后", "矿山企业", "按照国家有关生态环境保护等规定进行封场和生态修复，防止造成环境污染和生态破坏", ""⟩
theorem rule_044d9136fc0b_24 (e) :
    evaluate check_044d9136fc0b_24 e = .opposed ↔ Violated check_044d9136fc0b_24 e :=
  conflict_iff _ _
example : tests check_044d9136fc0b_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第三十二条（节选）　单位破产、倒闭的，应当将危险废物台账移交当地生态环境主管部门保存。
分句条件义务
-/
def check_044d9136fc0b_32 : Branch := ⟨.d, "单位破产、倒闭的", "", "将危险废物台账移交当地生态环境主管部门保存", ""⟩
theorem rule_044d9136fc0b_32 (e) :
    evaluate check_044d9136fc0b_32 e = .opposed ↔ Violated check_044d9136fc0b_32 e :=
  conflict_iff _ _
example : tests check_044d9136fc0b_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第三十八条（节选）　属于危险废物的，应当按照危险废物管理，并委托具有相应资质的单位进行利用、处置。
条件下的两项义务
-/
def check_044d9136fc0b_38 : Branch := ⟨.dd, "属于危险废物的", "", "按照危险废物管理", "委托具有相应资质的单位进行利用、处置"⟩
theorem rule_044d9136fc0b_38 (e) :
    evaluate check_044d9136fc0b_38 e = .opposed ↔ Violated check_044d9136fc0b_38 e :=
  conflict_iff _ _
example : tests check_044d9136fc0b_38 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省国家安全技术保卫条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c8793d3301
原文节选
第十四条（节选）　在国家安全机关调查了解有关情况时，应当如实提供，不得拒绝。
条件下的义务与禁止
-/
def check_5dacc0773899_14 : Branch := ⟨.db, "在国家安全机关调查了解有关情况时", "", "如实提供", "拒绝"⟩
theorem rule_5dacc0773899_14 (e) :
    evaluate check_5dacc0773899_14 e = .opposed ↔ Violated check_5dacc0773899_14 e :=
  conflict_iff _ _
example : tests check_5dacc0773899_14 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第四十三条（节选）　安全利用类和严格管控类农用地地块的土壤污染影响或者可能影响地下水、饮用水水源安全的，生态环境主管部门应当会同县级以上人民政府农业农村、林业等主管部门制定防治污染的方案，并采取相应的措施。
条件下的两项义务
-/
def check_e299141fd178_43 : Branch := ⟨.dd, "安全利用类和严格管控类农用地地块的土壤污染影响或者可能影响地下水、饮用水水源安全的", "生态环境主管部门", "会同县级以上人民政府农业农村、林业等主管部门制定防治污染的方案", "采取相应的措施"⟩
theorem rule_e299141fd178_43 (e) :
    evaluate check_e299141fd178_43 e = .opposed ↔ Violated check_e299141fd178_43 e :=
  conflict_iff _ _
example : tests check_e299141fd178_43 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第四十四条（节选）　风险管控、修复活动完成后，土壤污染责任人应当另行委托有关单位对风险管控效果、修复效果进行评估，并将效果评估报告报县级以上人民政府农业农村、林业主管部门备案。
条件下的两项义务
-/
def check_e299141fd178_44 : Branch := ⟨.dd, "风险管控、修复活动完成后", "土壤污染责任人", "另行委托有关单位对风险管控效果、修复效果进行评估", "将效果评估报告报县级以上人民政府农业农村、林业主管部门备案"⟩
theorem rule_e299141fd178_44 (e) :
    evaluate check_e299141fd178_44 e = .opposed ↔ Violated check_e299141fd178_44 e :=
  conflict_iff _ _
example : tests check_e299141fd178_44 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0d29aa0e8d
原文节选
第三十五条（节选）　单位和个人在生产、建设等活动中发现古生物化石的，应当保护现场，并立即报告所在地县级以上人民政府自然资源主管部门。
条件下的两项义务
-/
def check_c9dd69faef50_35 : Branch := ⟨.dd, "单位和个人在生产、建设等活动中发现古生物化石的", "", "保护现场", "立即报告所在地县级以上人民政府自然资源主管部门"⟩
theorem rule_c9dd69faef50_35 (e) :
    evaluate check_c9dd69faef50_35 e = .opposed ↔ Violated check_c9dd69faef50_35 e :=
  conflict_iff _ _
example : tests check_c9dd69faef50_35 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第十一条（节选）　任何单位和个人不得向企业收取法律、法规规定之外的费用，不得强制或者变相强制企业参加评比、达标、赞助和展销等活动。
两项禁止
-/
def check_05959a896a9e_11 : Branch := ⟨.bb, "", "任何单位和个人", "向企业收取法律、法规规定之外的费用", "强制或者变相强制企业参加评比、达标、赞助和展销等活动"⟩
theorem rule_05959a896a9e_11 (e) :
    evaluate check_05959a896a9e_11 e = .opposed ↔ Violated check_05959a896a9e_11 e :=
  conflict_iff _ _
example : tests check_05959a896a9e_11 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第二十四条（节选）　转让的房地产开发项目已设定抵押权的，应当书面通知抵押权人，并告知受让人。
条件下的两项义务
-/
def check_05959a896a9e_24 : Branch := ⟨.dd, "转让的房地产开发项目已设定抵押权的", "", "书面通知抵押权人", "告知受让人"⟩
theorem rule_05959a896a9e_24 (e) :
    evaluate check_05959a896a9e_24 e = .opposed ↔ Violated check_05959a896a9e_24 e :=
  conflict_iff _ _
example : tests check_05959a896a9e_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第十条（节选）　未建或者已建但未达到国家和本省有关标准的，应当按照年度改造计划进行改造，提高城镇排水与污水处理能力和安全运行水平。
分句条件义务
-/
def check_3cca5c803ff5_10 : Branch := ⟨.d, "未建或者已建但未达到国家和本省有关标准的", "", "按照年度改造计划进行改造，提高城镇排水与污水处理能力和安全运行水平", ""⟩
theorem rule_3cca5c803ff5_10 (e) :
    evaluate check_3cca5c803ff5_10 e = .opposed ↔ Violated check_3cca5c803ff5_10 e :=
  conflict_iff _ _
example : tests check_3cca5c803ff5_10 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第十一条（节选）　在旧城区改建和道路建设时，应当统筹雨水、污水分流改造。
分句条件义务
-/
def check_3cca5c803ff5_11 : Branch := ⟨.d, "在旧城区改建和道路建设时", "", "统筹雨水、污水分流改造", ""⟩
theorem rule_3cca5c803ff5_11 (e) :
    evaluate check_3cca5c803ff5_11 e = .opposed ↔ Violated check_3cca5c803ff5_11 e :=
  conflict_iff _ _
example : tests check_3cca5c803ff5_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040e1550252ff
原文节选
第十四条（节选）　城镇排水与污水处理设施建设项目竣工后，建设单位应当对排水管道进行检测，并依法组织竣工验收。
条件下的两项义务
-/
def check_3cca5c803ff5_14 : Branch := ⟨.dd, "城镇排水与污水处理设施建设项目竣工后", "建设单位", "对排水管道进行检测", "依法组织竣工验收"⟩
theorem rule_3cca5c803ff5_14 (e) :
    evaluate check_3cca5c803ff5_14 e = .opposed ↔ Violated check_3cca5c803ff5_14 e :=
  conflict_iff _ _
example : tests check_3cca5c803ff5_14 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第九条（节选）　各级人民政府在编制土地利用总体规划时，应当将基本农田保护作为规划的一项内容，明确基本农田保护的范围、数量指标和质量要求。
分句条件义务
-/
def check_f35c2731f1ab_9 : Branch := ⟨.d, "各级人民政府在编制土地利用总体规划时", "", "将基本农田保护作为规划的一项内容，明确基本农田保护的范围、数量指标和质量要求", ""⟩
theorem rule_f35c2731f1ab_9 (e) :
    evaluate check_f35c2731f1ab_9 e = .opposed ↔ Violated check_f35c2731f1ab_9 e :=
  conflict_iff _ _
example : tests check_f35c2731f1ab_9 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第二十三条（节选）　经批准占用基本农田的，当地人民政府应当按照国务院的批准文件修改土地利用总体规划，并补充划入数量和质量相当的基本农田。
条件下的两项义务
-/
def check_f35c2731f1ab_23 : Branch := ⟨.dd, "经批准占用基本农田的", "当地人民政府", "按照国务院的批准文件修改土地利用总体规划", "补充划入数量和质量相当的基本农田"⟩
theorem rule_f35c2731f1ab_23 (e) :
    evaluate check_f35c2731f1ab_23 e = .opposed ↔ Violated check_f35c2731f1ab_23 e :=
  conflict_iff _ _
example : tests check_f35c2731f1ab_23 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第二十四条（节选）　用地单位临时使用基本农田后，应当恢复基本农田原有的生产条件，并及时归还临时使用的基本农田。
条件下的两项义务
-/
def check_f35c2731f1ab_24 : Branch := ⟨.dd, "用地单位临时使用基本农田后", "", "恢复基本农田原有的生产条件", "及时归还临时使用的基本农田"⟩
theorem rule_f35c2731f1ab_24 (e) :
    evaluate check_f35c2731f1ab_24 e = .opposed ↔ Violated check_f35c2731f1ab_24 e :=
  conflict_iff _ _
example : tests check_f35c2731f1ab_24 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第四十六条（节选）　医疗卫生人员在提供医疗服务时，应当对患者进行健康教育，结合实际对患者的合理用药、营养膳食和预防保健等给予适当的健康指导。
分句条件义务
-/
def check_d03b0556b916_46 : Branch := ⟨.d, "医疗卫生人员在提供医疗服务时", "", "对患者进行健康教育，结合实际对患者的合理用药、营养膳食和预防保健等给予适当的健康指导", ""⟩
theorem rule_d03b0556b916_46 (e) :
    evaluate check_d03b0556b916_46 e = .opposed ↔ Violated check_d03b0556b916_46 e :=
  conflict_iff _ _
example : tests check_d03b0556b916_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省基本医疗卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187c5b386f711a3
原文节选
第七十条（节选）　有关部门接到投诉、举报后，应当依法核实、处理、答复。
分句条件义务
-/
def check_d03b0556b916_70 : Branch := ⟨.d, "有关部门接到投诉、举报后", "", "依法核实、处理、答复", ""⟩
theorem rule_d03b0556b916_70 (e) :
    evaluate check_d03b0556b916_70 e = .opposed ↔ Violated check_d03b0556b916_70 e :=
  conflict_iff _ _
example : tests check_d03b0556b916_70 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第四十一条（节选）　排放不合格的，不得使用。
分句条件禁止
-/
def check_770015c23e98_41 : Branch := ⟨.b, "排放不合格的", "", "使用", ""⟩
theorem rule_770015c23e98_41 (e) :
    evaluate check_770015c23e98_41 e = .opposed ↔ Violated check_770015c23e98_41 e :=
  conflict_iff _ _
example : tests check_770015c23e98_41 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cee9ad7d67
原文节选
第五十条（节选）　不能密闭的，应当依法采取相应的围挡、覆盖、喷淋等抑尘措施。
分句条件义务
-/
def check_770015c23e98_50 : Branch := ⟨.d, "不能密闭的", "", "依法采取相应的围挡、覆盖、喷淋等抑尘措施", ""⟩
theorem rule_770015c23e98_50 (e) :
    evaluate check_770015c23e98_50 e = .opposed ↔ Violated check_770015c23e98_50 e :=
  conflict_iff _ _
example : tests check_770015c23e98_50 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第三十四条（节选）　矿山、金属冶炼建设项目和用于生产、储存、装卸危险物品的建设项目竣工投入生产或者使用前，应当由建设单位负责组织对安全设施进行验收；
分句条件义务
-/
def check_7112b0c8b543_34 : Branch := ⟨.d, "矿山、金属冶炼建设项目和用于生产、储存、装卸危险物品的建设项目竣工投入生产或者使用前", "", "由建设单位负责组织对安全设施进行验收", ""⟩
theorem rule_7112b0c8b543_34 (e) :
    evaluate check_7112b0c8b543_34 e = .opposed ↔ Violated check_7112b0c8b543_34 e :=
  conflict_iff _ _
example : tests check_7112b0c8b543_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省安阳殷墟保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f45b2017b33409fdc0704
原文节选
第十八条（节选）　在安阳殷墟保护范围和建设控制地带内尚未进行考古调查、勘探的区域进行工程建设的，建设单位应当按照文物保护有关法律、法规规定，报请文物主管部门组织考古发掘单位在工程项目范围内及其取土区进行考古调查、勘探。
分句条件义务
-/
def check_76fb7f13717f_18 : Branch := ⟨.d, "在安阳殷墟保护范围和建设控制地带内尚未进行考古调查、勘探的区域进行工程建设的", "建设单位", "按照文物保护有关法律、法规规定，报请文物主管部门组织考古发掘单位在工程项目范围内及其取土区进行考古调查、勘探", ""⟩
theorem rule_76fb7f13717f_18 (e) :
    evaluate check_76fb7f13717f_18 e = .opposed ↔ Violated check_76fb7f13717f_18 e :=
  conflict_iff _ _
example : tests check_76fb7f13717f_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第三条（节选）　任何组织或者个人不得强制公民信仰宗教或者不信仰宗教，不得歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）。
两项禁止
-/
def check_8ac7202f8442_3 : Branch := ⟨.bb, "", "任何组织或者个人", "强制公民信仰宗教或者不信仰宗教", "歧视信仰宗教的公民（以下称信教公民）或者不信仰宗教的公民（以下称不信教公民）"⟩
theorem rule_8ac7202f8442_3 (e) :
    evaluate check_8ac7202f8442_3 e = .opposed ↔ Violated check_8ac7202f8442_3 e :=
  conflict_iff _ _
example : tests check_8ac7202f8442_3 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第五十条（节选）　任何组织或者个人不得侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教院校、宗教活动场所的合法财产，不得损毁宗教团体、宗教院校、宗教活动场所占有、使用的文物。
两项禁止
-/
def check_8ac7202f8442_50 : Branch := ⟨.bb, "", "任何组织或者个人", "侵占、哄抢、私分、损毁或者非法查封、扣押、冻结、没收、处分宗教团体、宗教院校、宗教活动场所的合法财产", "损毁宗教团体、宗教院校、宗教活动场所占有、使用的文物"⟩
theorem rule_8ac7202f8442_50 (e) :
    evaluate check_8ac7202f8442_50 e = .opposed ↔ Violated check_8ac7202f8442_50 e :=
  conflict_iff _ _
example : tests check_8ac7202f8442_50 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第九条（节选）　学校不得采取考试、测试或者委托校外培训机构采取考试、测试等形式选拔学生，不得将各种竞赛成绩、证书作为入学的条件和依据。
两项禁止
-/
def check_4f5560a58513_9 : Branch := ⟨.bb, "", "学校", "采取考试、测试或者委托校外培训机构采取考试、测试等形式选拔学生", "将各种竞赛成绩、证书作为入学的条件和依据"⟩
theorem rule_4f5560a58513_9 (e) :
    evaluate check_4f5560a58513_9 e = .opposed ↔ Violated check_4f5560a58513_9 e :=
  conflict_iff _ _
example : tests check_4f5560a58513_9 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第十三条（节选）　自行实施义务教育的，应当按照规定将招生情况、办学条件、师资配备、经费保障、课程设置和教学计划等，报县级教育行政部门批准。
分句条件义务
-/
def check_4f5560a58513_13 : Branch := ⟨.d, "自行实施义务教育的", "", "按照规定将招生情况、办学条件、师资配备、经费保障、课程设置和教学计划等，报县级教育行政部门批准", ""⟩
theorem rule_4f5560a58513_13 (e) :
    evaluate check_4f5560a58513_13 e = .opposed ↔ Violated check_4f5560a58513_13 e :=
  conflict_iff _ _
example : tests check_4f5560a58513_13 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第二十六条（节选）　未经依法批准，任何单位和个人不得改变学校土地使用性质，不得将校舍、场地和教育教学设施设备转让、出租或者改变用途。
条件下的两项禁止
-/
def check_4f5560a58513_26 : Branch := ⟨.bb, "未经依法批准", "任何单位和个人", "改变学校土地使用性质", "将校舍、场地和教育教学设施设备转让、出租或者改变用途"⟩
theorem rule_4f5560a58513_26 (e) :
    evaluate check_4f5560a58513_26 e = .opposed ↔ Violated check_4f5560a58513_26 e :=
  conflict_iff _ _
example : tests check_4f5560a58513_26 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第五十一条（节选）　县级人民政府委托民办学校承担义务教育任务的，应当根据接受义务教育学生的数量和实施义务教育的公办学校的生均教育经费标准，拨付相应的教育经费。
分句条件义务
-/
def check_4f5560a58513_51 : Branch := ⟨.d, "县级人民政府委托民办学校承担义务教育任务的", "", "根据接受义务教育学生的数量和实施义务教育的公办学校的生均教育经费标准，拨付相应的教育经费", ""⟩
theorem rule_4f5560a58513_51 (e) :
    evaluate check_4f5560a58513_51 e = .opposed ↔ Violated check_4f5560a58513_51 e :=
  conflict_iff _ _
example : tests check_4f5560a58513_51 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第十六条（节选）　需要进一步研究的，有关国家机关应当在闭会后三个月内向代表反馈。
分句条件义务
-/
def check_f1c7849e8b92_16 : Branch := ⟨.d, "需要进一步研究的", "有关国家机关", "在闭会后三个月内向代表反馈", ""⟩
theorem rule_f1c7849e8b92_16 (e) :
    evaluate check_f1c7849e8b92_16 e = .opposed ↔ Violated check_f1c7849e8b92_16 e :=
  conflict_iff _ _
example : tests check_f1c7849e8b92_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第二十五条（节选）　县乡两级人民代表大会换届选举同步进行的，应当按照便于选举的原则，处理好县乡两级选区的关系。
分句条件义务
-/
def check_e172c3ca7463_25 : Branch := ⟨.d, "县乡两级人民代表大会换届选举同步进行的", "", "按照便于选举的原则，处理好县乡两级选区的关系", ""⟩
theorem rule_e172c3ca7463_25 (e) :
    evaluate check_e172c3ca7463_25 e = .opposed ↔ Violated check_e172c3ca7463_25 e :=
  conflict_iff _ _
example : tests check_e172c3ca7463_25 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第二十八条（节选）　对选民登记后有迁入、迁出、参军、复转、死亡等变动的，应当予以补登或者除名。
分句条件义务
-/
def check_e172c3ca7463_28 : Branch := ⟨.d, "对选民登记后有迁入、迁出、参军、复转、死亡等变动的", "", "予以补登或者除名", ""⟩
theorem rule_e172c3ca7463_28 (e) :
    evaluate check_e172c3ca7463_28 e = .opposed ↔ Violated check_e172c3ca7463_28 e :=
  conflict_iff _ _
example : tests check_e172c3ca7463_28 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第二十一条（节选）　报告内容涉及重大、综合性事项的，应当由人民政府负责人报告。
分句条件义务
-/
def check_139da42093eb_21 : Branch := ⟨.d, "报告内容涉及重大、综合性事项的", "", "由人民政府负责人报告", ""⟩
theorem rule_139da42093eb_21 (e) :
    evaluate check_139da42093eb_21 e = .opposed ↔ Violated check_139da42093eb_21 e :=
  conflict_iff _ _
example : tests check_139da42093eb_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第三十七条（节选）　经济运行发生重大变化时，人民政府应当及时向本级人民代表大会常务委员会报告，并作出说明。
条件下的两项义务
-/
def check_139da42093eb_37 : Branch := ⟨.dd, "经济运行发生重大变化时", "人民政府", "及时向本级人民代表大会常务委员会报告", "作出说明"⟩
theorem rule_139da42093eb_37 (e) :
    evaluate check_139da42093eb_37 e = .opposed ↔ Violated check_139da42093eb_37 e :=
  conflict_iff _ _
example : tests check_139da42093eb_37 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第十七条（节选）　没有条件开垦或者开垦的耕地不符合要求的，应当按照省人民政府的规定缴纳耕地开垦费，专款用于开垦新的耕地。
分句条件义务
-/
def check_c587b7d92cc5_17 : Branch := ⟨.d, "没有条件开垦或者开垦的耕地不符合要求的", "", "按照省人民政府的规定缴纳耕地开垦费，专款用于开垦新的耕地", ""⟩
theorem rule_c587b7d92cc5_17 (e) :
    evaluate check_c587b7d92cc5_17 e = .opposed ↔ Violated check_c587b7d92cc5_17 e :=
  conflict_iff _ _
example : tests check_c587b7d92cc5_17 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第二十三条（节选）　非农业建设依法占用永久基本农田的，县级以上人民政府应当依法对耕地耕作层的土壤存储、利用等作出安排；
分句条件义务
-/
def check_c587b7d92cc5_23 : Branch := ⟨.d, "非农业建设依法占用永久基本农田的", "县级以上人民政府", "依法对耕地耕作层的土壤存储、利用等作出安排", ""⟩
theorem rule_c587b7d92cc5_23 (e) :
    evaluate check_c587b7d92cc5_23 e = .opposed ↔ Violated check_c587b7d92cc5_23 e :=
  conflict_iff _ _
example : tests check_c587b7d92cc5_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第二十四条（节选）　一年以上未动工建设的，应当按照土地出让或者划拨价款的百分之二十缴纳闲置费；
分句条件义务
-/
def check_c587b7d92cc5_24 : Branch := ⟨.d, "一年以上未动工建设的", "", "按照土地出让或者划拨价款的百分之二十缴纳闲置费", ""⟩
theorem rule_c587b7d92cc5_24 (e) :
    evaluate check_c587b7d92cc5_24 e = .opposed ↔ Violated check_c587b7d92cc5_24 e :=
  conflict_iff _ _
example : tests check_c587b7d92cc5_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3f57671398e
原文节选
第二十七条（节选）　没有条件复垦或者复垦不符合要求的，应当依法缴纳土地复垦费，专项用于土地复垦。
分句条件义务
-/
def check_c587b7d92cc5_27 : Branch := ⟨.d, "没有条件复垦或者复垦不符合要求的", "", "依法缴纳土地复垦费，专项用于土地复垦", ""⟩
theorem rule_c587b7d92cc5_27 (e) :
    evaluate check_c587b7d92cc5_27 e = .opposed ↔ Violated check_c587b7d92cc5_27 e :=
  conflict_iff _ _
example : tests check_c587b7d92cc5_27 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第二十条（节选）　乡规划在报送审批前，应当经乡人民代表大会审议；
分句条件义务
-/
def check_dfa23be1148e_20 : Branch := ⟨.d, "乡规划在报送审批前", "", "经乡人民代表大会审议", ""⟩
theorem rule_dfa23be1148e_20 (e) :
    evaluate check_dfa23be1148e_20 e = .opposed ↔ Violated check_dfa23be1148e_20 e :=
  conflict_iff _ _
example : tests check_dfa23be1148e_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第三十三条（节选）　与地面建设工程一并开发利用地下空间的，应当与地面建设工程一并办理规划审批手续；
分句条件义务
-/
def check_dfa23be1148e_33 : Branch := ⟨.d, "与地面建设工程一并开发利用地下空间的", "", "与地面建设工程一并办理规划审批手续", ""⟩
theorem rule_dfa23be1148e_33 (e) :
    evaluate check_dfa23be1148e_33 e = .opposed ↔ Violated check_dfa23be1148e_33 e :=
  conflict_iff _ _
example : tests check_dfa23be1148e_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e9acf72914
原文节选
第四十三条（节选）　经审查符合规划要求的，城市、县人民政府城乡规划主管部门或者省人民政府确定的镇人民政府应当在法定期限内核发建设工程规划许可证。
分句条件义务
-/
def check_dfa23be1148e_43 : Branch := ⟨.d, "经审查符合规划要求的", "城市、县人民政府城乡规划主管部门或者省人民政府确定的镇人民政府", "在法定期限内核发建设工程规划许可证", ""⟩
theorem rule_dfa23be1148e_43 (e) :
    evaluate check_dfa23be1148e_43 e = .opposed ↔ Violated check_dfa23be1148e_43 e :=
  conflict_iff _ _
example : tests check_dfa23be1148e_43 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第二十条（节选）　得票数相等不能确定当选人时，应当对票数相等的候选人再次投票，得票多的当选。
分句条件义务
-/
def check_d2dd28b37cc8_20 : Branch := ⟨.d, "得票数相等不能确定当选人时", "", "对票数相等的候选人再次投票，得票多的当选", ""⟩
theorem rule_d2dd28b37cc8_20 (e) :
    evaluate check_d2dd28b37cc8_20 e = .opposed ↔ Violated check_d2dd28b37cc8_20 e :=
  conflict_iff _ _
example : tests check_d2dd28b37cc8_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第三十二条（节选）　需要提交居民会议或者居民代表会议的，应当召集会议讨论决定。
分句条件义务
-/
def check_d2dd28b37cc8_32 : Branch := ⟨.d, "需要提交居民会议或者居民代表会议的", "", "召集会议讨论决定", ""⟩
theorem rule_d2dd28b37cc8_32 (e) :
    evaluate check_d2dd28b37cc8_32 e = .opposed ↔ Violated check_d2dd28b37cc8_32 e :=
  conflict_iff _ _
example : tests check_d2dd28b37cc8_32 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第三十五条（节选）　经查证确有违法行为的，有关人员应当依法承担责任。
分句条件义务
-/
def check_d2dd28b37cc8_35 : Branch := ⟨.d, "经查证确有违法行为的", "有关人员", "依法承担责任", ""⟩
theorem rule_d2dd28b37cc8_35 (e) :
    evaluate check_d2dd28b37cc8_35 e = .opposed ↔ Violated check_d2dd28b37cc8_35 e :=
  conflict_iff _ _
example : tests check_d2dd28b37cc8_35 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第十五条（节选）　经获准回本省农村定居的华侨没有住房的，当地人民政府及村民委员会应当按照规定，及时解决宅基地；
分句条件义务
-/
def check_89606e9ec8ea_15 : Branch := ⟨.d, "经获准回本省农村定居的华侨没有住房的", "当地人民政府及村民委员会", "按照规定，及时解决宅基地", ""⟩
theorem rule_89606e9ec8ea_15 (e) :
    evaluate check_89606e9ec8ea_15 e = .opposed ↔ Violated check_89606e9ec8ea_15 e :=
  conflict_iff _ _
example : tests check_89606e9ec8ea_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第十九条（节选）　招标代理机构不得从事与其代理的同一招标项目相关的投标代理和投标咨询服务，不得转让代理业务。
两项禁止
-/
def check_25a91bd07b24_19 : Branch := ⟨.bb, "", "招标代理机构", "从事与其代理的同一招标项目相关的投标代理和投标咨询服务", "转让代理业务"⟩
theorem rule_25a91bd07b24_19 (e) :
    evaluate check_25a91bd07b24_19 e = .opposed ↔ Violated check_25a91bd07b24_19 e :=
  conflict_iff _ _
example : tests check_25a91bd07b24_19 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第二十条（节选）　招标人具备自行招标条件的，任何单位和个人不得强制招标人委托招标代理机构办理招标事宜；
分句条件禁止
-/
def check_25a91bd07b24_20 : Branch := ⟨.b, "招标人具备自行招标条件的", "任何单位和个人", "强制招标人委托招标代理机构办理招标事宜", ""⟩
theorem rule_25a91bd07b24_20 (e) :
    evaluate check_25a91bd07b24_20 e = .opposed ↔ Violated check_25a91bd07b24_20 e :=
  conflict_iff _ _
example : tests check_25a91bd07b24_20 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第十五条（节选）　破坏或者影响文物保护单位历史风貌的，应当逐步拆迁或者改造。
分句条件义务
-/
def check_25ba3f7da0ea_15 : Branch := ⟨.d, "破坏或者影响文物保护单位历史风貌的", "", "逐步拆迁或者改造", ""⟩
theorem rule_25ba3f7da0ea_15 (e) :
    evaluate check_25ba3f7da0ea_15 e = .opposed ↔ Violated check_25ba3f7da0ea_15 e :=
  conflict_iff _ _
example : tests check_25ba3f7da0ea_15 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第二十三条（节选）　确需变更的，应当报原审批机关批准。
分句条件义务
-/
def check_25ba3f7da0ea_23 : Branch := ⟨.d, "确需变更的", "", "报原审批机关批准", ""⟩
theorem rule_25ba3f7da0ea_23 (e) :
    evaluate check_25ba3f7da0ea_23 e = .opposed ↔ Violated check_25ba3f7da0ea_23 e :=
  conflict_iff _ _
example : tests check_25ba3f7da0ea_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第二十四条（节选）　确需设立的，应当按照《中华人民共和国文物保护法》和国务院《宗教事务条例》的有关规定办理。
分句条件义务
-/
def check_25ba3f7da0ea_24 : Branch := ⟨.d, "确需设立的", "", "按照《中华人民共和国文物保护法》和国务院《宗教事务条例》的有关规定办理", ""⟩
theorem rule_25ba3f7da0ea_24 (e) :
    evaluate check_25ba3f7da0ea_24 e = .opposed ↔ Violated check_25ba3f7da0ea_24 e :=
  conflict_iff _ _
example : tests check_25ba3f7da0ea_24 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第三十六条（节选）　没有达到安全防护要求的，不得陈列、展出文物。
分句条件禁止
-/
def check_25ba3f7da0ea_36 : Branch := ⟨.b, "没有达到安全防护要求的", "", "陈列、展出文物", ""⟩
theorem rule_25ba3f7da0ea_36 (e) :
    evaluate check_25ba3f7da0ea_36 e = .opposed ↔ Violated check_25ba3f7da0ea_36 e :=
  conflict_iff _ _
example : tests check_25ba3f7da0ea_36 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第三十九条（节选）　国有文物收藏单位之间因举办展览、科学研究等需要借用国有馆藏一级文物的，应当经省文物行政部门批准，并报国务院文物行政部门备案；
条件下的两项义务
-/
def check_25ba3f7da0ea_39 : Branch := ⟨.dd, "国有文物收藏单位之间因举办展览、科学研究等需要借用国有馆藏一级文物的", "", "经省文物行政部门批准", "报国务院文物行政部门备案"⟩
theorem rule_25ba3f7da0ea_39 (e) :
    evaluate check_25ba3f7da0ea_39 e = .opposed ↔ Violated check_25ba3f7da0ea_39 e :=
  conflict_iff _ _
example : tests check_25ba3f7da0ea_39 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128508f17104c
原文节选
第五十三条（节选）　确需改变的，应当报该文物保护单位的上一级文物行政部门同意，并报原核定公布该文物保护单位的人民政府批准。
条件下的两项义务
-/
def check_25ba3f7da0ea_53 : Branch := ⟨.dd, "确需改变的", "", "报该文物保护单位的上一级文物行政部门同意", "报原核定公布该文物保护单位的人民政府批准"⟩
theorem rule_25ba3f7da0ea_53 (e) :
    evaluate check_25ba3f7da0ea_53 e = .opposed ↔ Violated check_25ba3f7da0ea_53 e :=
  conflict_iff _ _
example : tests check_25ba3f7da0ea_53 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第二十九条（节选）　得票数相等不能确定当选人时，应当对票数相等的候选人再次投票，得票多的当选。
分句条件义务
-/
def check_d0c5150030bb_29 : Branch := ⟨.d, "得票数相等不能确定当选人时", "", "对票数相等的候选人再次投票，得票多的当选", ""⟩
theorem rule_d0c5150030bb_29 (e) :
    evaluate check_d0c5150030bb_29 e = .opposed ↔ Violated check_d0c5150030bb_29 e :=
  conflict_iff _ _
example : tests check_d0c5150030bb_29 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第四十四条（节选）　需要提交村民会议或者村民代表会议的，应当召集会议讨论决定。
分句条件义务
-/
def check_d0c5150030bb_44 : Branch := ⟨.d, "需要提交村民会议或者村民代表会议的", "", "召集会议讨论决定", ""⟩
theorem rule_d0c5150030bb_44 (e) :
    evaluate check_d0c5150030bb_44 e = .opposed ↔ Violated check_d0c5150030bb_44 e :=
  conflict_iff _ _
example : tests check_d0c5150030bb_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第四十七条（节选）　经查证确有违法行为的，有关人员应当依法承担责任。
分句条件义务
-/
def check_d0c5150030bb_47 : Branch := ⟨.d, "经查证确有违法行为的", "有关人员", "依法承担责任", ""⟩
theorem rule_d0c5150030bb_47 (e) :
    evaluate check_d0c5150030bb_47 e = .opposed ↔ Violated check_d0c5150030bb_47 e :=
  conflict_iff _ _
example : tests check_d0c5150030bb_47 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第二十六条（节选）　以林木资源为原料生产食用菌的，县级以上人民政府林业主管部门应当将其林木消耗纳入当地森林采伐限额，不得突破。
条件下的义务与禁止
-/
def check_e22dfacb51db_26 : Branch := ⟨.db, "以林木资源为原料生产食用菌的", "县级以上人民政府林业主管部门", "将其林木消耗纳入当地森林采伐限额", "突破"⟩
theorem rule_e22dfacb51db_26 (e) :
    evaluate check_e22dfacb51db_26 e = .opposed ↔ Violated check_e22dfacb51db_26 e :=
  conflict_iff _ _
example : tests check_e22dfacb51db_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第二十二条（节选）　生产建设项目的地点、规模发生重大变化的，应当补充或者修改水土保持方案并报原审批机关批准；
分句条件义务
-/
def check_2b68b592b27e_22 : Branch := ⟨.d, "生产建设项目的地点、规模发生重大变化的", "", "补充或者修改水土保持方案并报原审批机关批准", ""⟩
theorem rule_2b68b592b27e_22 (e) :
    evaluate check_2b68b592b27e_22 e = .opposed ↔ Violated check_2b68b592b27e_22 e :=
  conflict_iff _ _
example : tests check_2b68b592b27e_22 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040df6e1c46af
原文节选
第十八条（节选）　因违反规划造成河道或者水库水域使用功能降低、地下水超采、地面沉降、水体污染的，应当承担治理责任。
分句条件义务
-/
def check_3241d34b8d9a_18 : Branch := ⟨.d, "因违反规划造成河道或者水库水域使用功能降低、地下水超采、地面沉降、水体污染的", "", "承担治理责任", ""⟩
theorem rule_3241d34b8d9a_18 (e) :
    evaluate check_3241d34b8d9a_18 e = .opposed ↔ Violated check_3241d34b8d9a_18 e :=
  conflict_iff _ _
example : tests check_3241d34b8d9a_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第四十条（节选）　事故调查结束后，组织事故调查的部门应当按照国家和省的有关规定提出事故处理报告，及时报批结案。
分句条件义务
-/
def check_6ecc53321c72_40 : Branch := ⟨.d, "事故调查结束后", "组织事故调查的部门", "按照国家和省的有关规定提出事故处理报告，及时报批结案", ""⟩
theorem rule_6ecc53321c72_40 (e) :
    evaluate check_6ecc53321c72_40 e = .opposed ↔ Violated check_6ecc53321c72_40 e :=
  conflict_iff _ _
example : tests check_6ecc53321c72_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c580384ef0
原文节选
第四十六条（节选）　县级以上劳动行政主管部门经抽查发现取得矿长资格证书的矿长不合格的，应当责令限期达到规定条件；
分句条件义务
-/
def check_6ecc53321c72_46 : Branch := ⟨.d, "县级以上劳动行政主管部门经抽查发现取得矿长资格证书的矿长不合格的", "", "责令限期达到规定条件", ""⟩
theorem rule_6ecc53321c72_46 (e) :
    evaluate check_6ecc53321c72_46 e = .opposed ↔ Violated check_6ecc53321c72_46 e :=
  conflict_iff _ _
example : tests check_6ecc53321c72_46 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845978904d6
原文节选
第十八条（节选）　对需要收取费用的，应当适当减免。
分句条件义务
-/
def check_43d84fba478b_18 : Branch := ⟨.d, "对需要收取费用的", "", "适当减免", ""⟩
theorem rule_43d84fba478b_18 (e) :
    evaluate check_43d84fba478b_18 e = .opposed ↔ Violated check_43d84fba478b_18 e :=
  conflict_iff _ _
example : tests check_43d84fba478b_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第十二条（节选）　误捕野生动物的，应当无条件放生；
分句条件义务
-/
def check_e509b97f3bfb_12 : Branch := ⟨.d, "误捕野生动物的", "", "无条件放生", ""⟩
theorem rule_e509b97f3bfb_12 (e) :
    evaluate check_e509b97f3bfb_12 e = .opposed ↔ Violated check_e509b97f3bfb_12 e :=
  conflict_iff _ _
example : tests check_e509b97f3bfb_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第二十一条（节选）　确需填堵或废除的，应当报所在城市人民政府批准。
分句条件义务
-/
def check_2c856d295ec0_21 : Branch := ⟨.d, "确需填堵或废除的", "", "报所在城市人民政府批准", ""⟩
theorem rule_2c856d295ec0_21 (e) :
    evaluate check_2c856d295ec0_21 e = .opposed ↔ Violated check_2c856d295ec0_21 e :=
  conflict_iff _ _
example : tests check_2c856d295ec0_21 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第三十三条（节选）　依法启用蓄滞洪区或分洪区时，任何单位和个人不得阻拦、拖延；
分句条件禁止
-/
def check_2c856d295ec0_33 : Branch := ⟨.b, "依法启用蓄滞洪区或分洪区时", "任何单位和个人", "阻拦、拖延", ""⟩
theorem rule_2c856d295ec0_33 (e) :
    evaluate check_2c856d295ec0_33 e = .opposed ↔ Violated check_2c856d295ec0_33 e :=
  conflict_iff _ _
example : tests check_2c856d295ec0_33 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284288980203
原文节选
第四十二条（节选）　当事人不在场的，行政机关应当在事后立即通知当事人，并依法作出处理。
条件下的两项义务
-/
def check_2c856d295ec0_42 : Branch := ⟨.dd, "当事人不在场的", "行政机关", "在事后立即通知当事人", "依法作出处理"⟩
theorem rule_2c856d295ec0_42 (e) :
    evaluate check_2c856d295ec0_42 e = .opposed ↔ Violated check_2c856d295ec0_42 e :=
  conflict_iff _ _
example : tests check_2c856d295ec0_42 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第三十四条（节选）　确实无法避免降低行洪和调蓄能力、缩小水域面积的，应当同时建设等效替代工程或者采取其他功能补救措施。
分句条件义务
-/
def check_4cc19201a494_34 : Branch := ⟨.d, "确实无法避免降低行洪和调蓄能力、缩小水域面积的", "", "同时建设等效替代工程或者采取其他功能补救措施", ""⟩
theorem rule_4cc19201a494_34 (e) :
    evaluate check_4cc19201a494_34 e = .opposed ↔ Violated check_4cc19201a494_34 e :=
  conflict_iff _ _
example : tests check_4cc19201a494_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第五十二条（节选）　黄河流域防洪工程发生险情时，险情所在地人民政府和防汛抗旱指挥机构应当及时组织人力、物力全力抢护，并按照规定程序上报。
条件下的两项义务
-/
def check_4cc19201a494_52 : Branch := ⟨.dd, "黄河流域防洪工程发生险情时", "险情所在地人民政府和防汛抗旱指挥机构", "及时组织人力、物力全力抢护", "按照规定程序上报"⟩
theorem rule_4cc19201a494_52 (e) :
    evaluate check_4cc19201a494_52 e = .opposed ↔ Violated check_4cc19201a494_52 e :=
  conflict_iff _ _
example : tests check_4cc19201a494_52 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《中华人民共和国黄河保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dfd8d852e6
原文节选
第六十九条（节选）　运输危险化学品的车辆确需穿越饮用水水源保护区、自然保护区时，应当依法采取必要的防护措施，防止发生事故污染水体。
分句条件义务
-/
def check_4cc19201a494_69 : Branch := ⟨.d, "运输危险化学品的车辆确需穿越饮用水水源保护区、自然保护区时", "", "依法采取必要的防护措施，防止发生事故污染水体", ""⟩
theorem rule_4cc19201a494_69 (e) :
    evaluate check_4cc19201a494_69 e = .opposed ↔ Violated check_4cc19201a494_69 e :=
  conflict_iff _ _
example : tests check_4cc19201a494_69 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第十四条（节选）　探矿权申请人不具有勘查资格证书的，应当委托具有勘查资格证书的单位勘查。
分句条件义务
-/
def check_82a48a07c49f_14 : Branch := ⟨.d, "探矿权申请人不具有勘查资格证书的", "", "委托具有勘查资格证书的单位勘查", ""⟩
theorem rule_82a48a07c49f_14 (e) :
    evaluate check_82a48a07c49f_14 e = .opposed ↔ Violated check_82a48a07c49f_14 e :=
  conflict_iff _ _
example : tests check_82a48a07c49f_14 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第十八条（节选）　工会主席、副主席任期未满时，不得随意调动其工作；
分句条件禁止
-/
def check_7ed7c9915be5_18 : Branch := ⟨.b, "工会主席、副主席任期未满时", "", "随意调动其工作", ""⟩
theorem rule_7ed7c9915be5_18 (e) :
    evaluate check_7ed7c9915be5_18 e = .opposed ↔ Violated check_7ed7c9915be5_18 e :=
  conflict_iff _ _
example : tests check_7ed7c9915be5_18 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第四十四条（节选）　本人不愿意恢复工作的，单位应当依法给予赔偿和补偿。
分句条件义务
-/
def check_7ed7c9915be5_44 : Branch := ⟨.d, "本人不愿意恢复工作的", "单位", "依法给予赔偿和补偿", ""⟩
theorem rule_7ed7c9915be5_44 (e) :
    evaluate check_7ed7c9915be5_44 e = .opposed ↔ Violated check_7ed7c9915be5_44 e :=
  conflict_iff _ _
example : tests check_7ed7c9915be5_44 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第十八条（节选）　职工已参加工伤保险的，用人单位、职工或者其近亲属、工会组织应当向参加工伤保险的同级社会保险行政部门提出工伤认定申请；
分句条件义务
-/
def check_8c347c7af640_18 : Branch := ⟨.d, "职工已参加工伤保险的", "用人单位、职工或者其近亲属、工会组织", "向参加工伤保险的同级社会保险行政部门提出工伤认定申请", ""⟩
theorem rule_8c347c7af640_18 (e) :
    evaluate check_8c347c7af640_18 e = .opposed ↔ Violated check_8c347c7af640_18 e :=
  conflict_iff _ _
example : tests check_8c347c7af640_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第三十三条（节选）　社会保险行政部门尚未作出工伤认定决定的，用人单位应当先行垫付职工治疗费用；
分句条件义务
-/
def check_8c347c7af640_33 : Branch := ⟨.d, "社会保险行政部门尚未作出工伤认定决定的", "用人单位", "先行垫付职工治疗费用", ""⟩
theorem rule_8c347c7af640_33 (e) :
    evaluate check_8c347c7af640_33 e = .opposed ↔ Violated check_8c347c7af640_33 e :=
  conflict_iff _ _
example : tests check_8c347c7af640_33 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第十六条（节选）　实行工程总承包的，总承包单位应当具备相应的勘察、设计、施工资质，并建立与工程总承包业务相适应的项目管理体系。
条件下的两项义务
-/
def check_7e283fb819b8_16 : Branch := ⟨.dd, "实行工程总承包的", "总承包单位", "具备相应的勘察、设计、施工资质", "建立与工程总承包业务相适应的项目管理体系"⟩
theorem rule_7e283fb819b8_16 (e) :
    evaluate check_7e283fb819b8_16 e = .opposed ↔ Violated check_7e283fb819b8_16 e :=
  conflict_iff _ _
example : tests check_7e283fb819b8_16 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b67e5c3b0247c
原文节选
第二十二条（节选）　招标代理机构、造价咨询机构不得同时接受同一建设工程招标人和投标人的委托，也不得同时接受同一建设工程两个以上投标人的委托。
两项禁止
-/
def check_7e283fb819b8_22 : Branch := ⟨.bb, "", "招标代理机构、造价咨询机构", "同时接受同一建设工程招标人和投标人的委托", "同时接受同一建设工程两个以上投标人的委托"⟩
theorem rule_7e283fb819b8_22 (e) :
    evaluate check_7e283fb819b8_22 e = .opposed ↔ Violated check_7e283fb819b8_22 e :=
  conflict_iff _ _
example : tests check_7e283fb819b8_22 =
    (.opposed, .opposed, .opposed, .aligned, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第九条（节选）　工程质量监督机构应当对受监督工程的质量承担监督责任，不得降低质量要求。
义务与禁止
-/
def check_904001405ac8_9 : Branch := ⟨.db, "", "工程质量监督机构", "对受监督工程的质量承担监督责任", "降低质量要求"⟩
theorem rule_904001405ac8_9 (e) :
    evaluate check_904001405ac8_9 e = .opposed ↔ Violated check_904001405ac8_9 e :=
  conflict_iff _ _
example : tests check_904001405ac8_9 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第十六条（节选）　建设单位应当按照建设程序进行工程建设，不得边勘察、边设计、边施工。
义务与禁止
-/
def check_904001405ac8_16 : Branch := ⟨.db, "", "建设单位", "按照建设程序进行工程建设", "边勘察、边设计、边施工"⟩
theorem rule_904001405ac8_16 (e) :
    evaluate check_904001405ac8_16 e = .opposed ↔ Violated check_904001405ac8_16 e :=
  conflict_iff _ _
example : tests check_904001405ac8_16 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第十九条（节选）　工程开工前，建设单位或者监理单位应当组织勘察、设计、施工单位进行设计交底和图纸会审；
分句条件义务
-/
def check_904001405ac8_19 : Branch := ⟨.d, "工程开工前", "建设单位或者监理单位", "组织勘察、设计、施工单位进行设计交底和图纸会审", ""⟩
theorem rule_904001405ac8_19 (e) :
    evaluate check_904001405ac8_19 e = .opposed ↔ Violated check_904001405ac8_19 e :=
  conflict_iff _ _
example : tests check_904001405ac8_19 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第二十条（节选）　工程竣工后，建设单位应当根据施工单位的交工报告，组织勘察、设计、施工、监理等单位进行工程质量初验。
分句条件义务
-/
def check_904001405ac8_20 : Branch := ⟨.d, "工程竣工后", "建设单位", "根据施工单位的交工报告，组织勘察、设计、施工、监理等单位进行工程质量初验", ""⟩
theorem rule_904001405ac8_20 (e) :
    evaluate check_904001405ac8_20 e = .opposed ↔ Violated check_904001405ac8_20 e :=
  conflict_iff _ _
example : tests check_904001405ac8_20 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283924d5789d
原文节选
第三十四条（节选）　有关责任方拒不接受的，监理单位应当告知建设单位处理；
分句条件义务
-/
def check_904001405ac8_34 : Branch := ⟨.d, "有关责任方拒不接受的", "监理单位", "告知建设单位处理", ""⟩
theorem rule_904001405ac8_34 (e) :
    evaluate check_904001405ac8_34 e = .opposed ↔ Violated check_904001405ac8_34 e :=
  conflict_iff _ _
example : tests check_904001405ac8_34 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省开封城墙保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d87942176f
原文节选
第二十条（节选）　摄制单位应当服从开封市文物行政部门的监督管理，不得危害开封城墙的安全。
义务与禁止
-/
def check_56719b7be624_20 : Branch := ⟨.db, "", "摄制单位", "服从开封市文物行政部门的监督管理", "危害开封城墙的安全"⟩
theorem rule_56719b7be624_20 (e) :
    evaluate check_56719b7be624_20 e = .opposed ↔ Violated check_56719b7be624_20 e :=
  conflict_iff _ _
example : tests check_56719b7be624_20 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第十一条（节选）　兵役机关和有关部门及其工作人员应当对收集的个人信息依法予以保密，不得泄露或者向他人非法提供。
义务与禁止
-/
def check_84b20201eed3_11 : Branch := ⟨.db, "", "兵役机关和有关部门及其工作人员", "对收集的个人信息依法予以保密", "泄露或者向他人非法提供"⟩
theorem rule_84b20201eed3_11 (e) :
    evaluate check_84b20201eed3_11 e = .opposed ↔ Violated check_84b20201eed3_11 e :=
  conflict_iff _ _
example : tests check_84b20201eed3_11 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第三十七条（节选）　退回人员原是机关、团体、企业事业组织工作人员的，原单位应当按照有关规定准予复工、复职；
分句条件义务
-/
def check_84b20201eed3_37 : Branch := ⟨.d, "退回人员原是机关、团体、企业事业组织工作人员的", "原单位", "按照有关规定准予复工、复职", ""⟩
theorem rule_84b20201eed3_37 (e) :
    evaluate check_84b20201eed3_37 e = .opposed ↔ Violated check_84b20201eed3_37 e :=
  conflict_iff _ _
example : tests check_84b20201eed3_37 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《河南省志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016870396b2015db
原文节选
第十八条（节选）　招募时，应当说明与志愿服务有关的真实、准确、完整的信息以及在志愿服务过程中可能发生的风险。
分句条件义务
-/
def check_e57ef731a3a7_18 : Branch := ⟨.d, "招募时", "", "说明与志愿服务有关的真实、准确、完整的信息以及在志愿服务过程中可能发生的风险", ""⟩
theorem rule_e57ef731a3a7_18 (e) :
    evaluate check_e57ef731a3a7_18 e = .opposed ↔ Violated check_e57ef731a3a7_18 e :=
  conflict_iff _ _
example : tests check_e57ef731a3a7_18 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
