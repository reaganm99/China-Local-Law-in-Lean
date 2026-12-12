import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第十二条（节选）　自贸试验区改革创新需要暂时调整或者停止适用有关法律、行政法规、部门规章部分规定的，有关机关应当及时提出建议，
及时办理
-/
def check_91637a509686_12 : Rule := ⟨.time, "自贸试验区改革创新需要暂时调整或者停止适用有关法律、行政法规、部门规章部分规定的，有关机关", "及时", "提出建议"⟩
theorem rule_91637a509686_12 (e : Evidence) :
    review check_91637a509686_12 e = .complete ↔ fulfilled check_91637a509686_12 e :=
  complete_iff check_91637a509686_12 e
example : tests check_91637a509686_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省中医药条例》
https://flk.npc.gov.cn/detail?id=ff80818188321ae101887a08a5e15542
原文节选
第三十条（节选）　省人民政府科学技术主管部门应当会同有关部门建立符合中医药规律和特点的科研评价体系，
会同办理
-/
def check_e0158d0e7f7b_30 : Rule := ⟨.joint, "省人民政府科学技术主管部门", "会同有关部门", "建立符合中医药规律和特点的科研评价体系"⟩
theorem rule_e0158d0e7f7b_30 (e : Evidence) :
    review check_e0158d0e7f7b_30 e = .complete ↔ fulfilled check_e0158d0e7f7b_30 e :=
  complete_iff check_e0158d0e7f7b_30 e
example : tests check_e0158d0e7f7b_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第十五条（节选）　昆明市人民政府、楚雄州人民政府环境保护部门应当定期对超过重点水污染物排放总量控制指标的地区予以公布。
周期办理
-/
def check_59a511bca632_15 : Rule := ⟨.period, "昆明市人民政府、楚雄州人民政府环境保护部门", "定期", "对超过重点水污染物排放总量控制指标的地区予以公布"⟩
theorem rule_59a511bca632_15 (e : Evidence) :
    review check_59a511bca632_15 e = .complete ↔ fulfilled check_59a511bca632_15 e :=
  complete_iff check_59a511bca632_15 e
example : tests check_59a511bca632_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第十九条（节选）　不符合要求的排污口应当按照国家规定开展整治。
依指定依据办理
-/
def check_59a511bca632_19 : Rule := ⟨.basis, "不符合要求的排污口", "按照国家规定", "开展整治"⟩
theorem rule_59a511bca632_19 (e : Evidence) :
    review check_59a511bca632_19 e = .complete ↔ fulfilled check_59a511bca632_19 e :=
  complete_iff check_59a511bca632_19 e
example : tests check_59a511bca632_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省云龙水库保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13804417b2689
原文节选
第三十一条（节选）　因事故或者其他突发事件造成或者可能造成云龙水库水污染和危及水库枢纽工程、输水设施安全的，有关部门和企业事业单位、其他生产经营者应当立即启动相关应急预案，
立即办理
-/
def check_59a511bca632_31 : Rule := ⟨.time, "因事故或者其他突发事件造成或者可能造成云龙水库水污染和危及水库枢纽工程、输水设施安全的，有关部门和企业事业单位、其他生产经营者", "立即", "启动相关应急预案"⟩
theorem rule_59a511bca632_31 (e : Evidence) :
    review check_59a511bca632_31 e = .complete ↔ fulfilled check_59a511bca632_31 e :=
  complete_iff check_59a511bca632_31 e
example : tests check_59a511bca632_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a7fe979f9
原文节选
第八条（节选）　监督检查结果应当及时公布或者告知被检查者。
及时办理
-/
def check_a038fca6cae9_8 : Rule := ⟨.time, "监督检查结果", "及时", "公布或者告知被检查者"⟩
theorem rule_a038fca6cae9_8 (e : Evidence) :
    review check_a038fca6cae9_8 e = .complete ↔ fulfilled check_a038fca6cae9_8 e :=
  complete_iff check_a038fca6cae9_8 e
example : tests check_a038fca6cae9_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省人才资源开发促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cba59d0bf6
原文节选
第二十八条（节选）　人事行政部门对各类用人单位的人才资源开发活动以及各类人才中介机构的活动，应当定期进行监督检查。
周期办理
-/
def check_f96a3e24ac96_28 : Rule := ⟨.period, "人事行政部门对各类用人单位的人才资源开发活动以及各类人才中介机构的活动，", "定期", "进行监督检查"⟩
theorem rule_f96a3e24ac96_28 (e : Evidence) :
    review check_f96a3e24ac96_28 e = .complete ↔ fulfilled check_f96a3e24ac96_28 e :=
  complete_iff check_f96a3e24ac96_28 e
example : tests check_f96a3e24ac96_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018dd37223b7249b
原文节选
第六十九条（节选）　省人民代表大会及其常务委员会通过的地方性法规，其文本以及草案的说明、审议结果报告等，应当及时在常务委员会公报和中国人大网、云南人大网以及《云南日报》上刊载，
及时办理
-/
def check_97c3cc85b930_69 : Rule := ⟨.time, "省人民代表大会及其常务委员会通过的地方性法规，其文本以及草案的说明、审议结果报告等，", "及时", "在常务委员会公报和中国人大网、云南人大网以及《云南日报》上刊载"⟩
theorem rule_97c3cc85b930_69 (e : Evidence) :
    review check_97c3cc85b930_69 e = .complete ↔ fulfilled check_97c3cc85b930_69 e :=
  complete_iff check_97c3cc85b930_69 e
example : tests check_97c3cc85b930_69 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会讨论决定重大事项规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284451d203c1
原文节选
第三条（节选）　省人大常委会应当每年向省人民代表大会报告上一年度讨论、决定重大事项的情况。
逐年办理
-/
def check_0669701bbd59_3 : Rule := ⟨.period, "省人大常委会", "每年", "向省人民代表大会报告上一年度讨论、决定重大事项的情况"⟩
theorem rule_0669701bbd59_3 (e : Evidence) :
    review check_0669701bbd59_3 e = .complete ↔ fulfilled check_0669701bbd59_3 e :=
  complete_iff check_0669701bbd59_3 e
example : tests check_0669701bbd59_3 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第十三条（节选）　分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人应当及时向秘书长报告。
及时办理
-/
def check_3160e2171dd0_13 : Rule := ⟨.time, "分组会议审议过程中有重大意见分歧或者其他重要情况的，召集人", "及时", "向秘书长报告"⟩
theorem rule_3160e2171dd0_13 (e : Evidence) :
    review check_3160e2171dd0_13 e = .complete ↔ fulfilled check_3160e2171dd0_13 e :=
  complete_iff check_3160e2171dd0_13 e
example : tests check_3160e2171dd0_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第三十五条（节选）　专题询问中提出的意见交由有关机关研究处理，有关机关应当及时向常务委员会提交研究处理情况报告。
及时办理
-/
def check_3160e2171dd0_35 : Rule := ⟨.time, "专题询问中提出的意见交由有关机关研究处理，有关机关", "及时", "向常务委员会提交研究处理情况报告"⟩
theorem rule_3160e2171dd0_35 (e : Evidence) :
    review check_3160e2171dd0_35 e = .complete ↔ fulfilled check_3160e2171dd0_35 e :=
  complete_iff check_3160e2171dd0_35 e
example : tests check_3160e2171dd0_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c908583c97ca8
原文节选
第四十八条（节选）　常务委员会通过的地方性法规、决议、决定、人事任免事项和发布的公告等，应当及时在常务委员会公报、云南人大网和《云南日报》上刊载。
及时办理
-/
def check_3160e2171dd0_48 : Rule := ⟨.time, "常务委员会通过的地方性法规、决议、决定、人事任免事项和发布的公告等，", "及时", "在常务委员会公报、云南人大网和《云南日报》上刊载"⟩
theorem rule_3160e2171dd0_48 (e : Evidence) :
    review check_3160e2171dd0_48 e = .complete ↔ fulfilled check_3160e2171dd0_48 e :=
  complete_iff check_3160e2171dd0_48 e
example : tests check_3160e2171dd0_48 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第二十三条（节选）　省人民代表大会代表应当按时出席会议，
按时办理
-/
def check_b8a7c30951b7_23 : Rule := ⟨.time, "省人民代表大会代表", "按时", "出席会议"⟩
theorem rule_b8a7c30951b7_23 (e : Evidence) :
    review check_b8a7c30951b7_23 e = .complete ↔ fulfilled check_b8a7c30951b7_23 e :=
  complete_iff check_b8a7c30951b7_23 e
example : tests check_b8a7c30951b7_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第五十三条（节选）　候选人的提名人应当如实向主席团介绍候选人的基本情况，
如实提供
-/
def check_b8a7c30951b7_53 : Rule := ⟨.truthful, "候选人的提名人", "如实", "向主席团介绍候选人的基本情况"⟩
theorem rule_b8a7c30951b7_53 (e : Evidence) :
    review check_b8a7c30951b7_53 e = .complete ↔ fulfilled check_b8a7c30951b7_53 e :=
  complete_iff check_b8a7c30951b7_53 e
example : tests check_b8a7c30951b7_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181889571e00188b8ea97290be1
原文节选
第七十五条（节选）　省人民代表大会通过的地方性法规、决议、决定和发布的公告等，应当及时在常务委员会公报和云南人大网、《云南日报》等媒体上刊载。
及时办理
-/
def check_b8a7c30951b7_75 : Rule := ⟨.time, "省人民代表大会通过的地方性法规、决议、决定和发布的公告等，", "及时", "在常务委员会公报和云南人大网、《云南日报》等媒体上刊载"⟩
theorem rule_b8a7c30951b7_75 (e : Evidence) :
    review check_b8a7c30951b7_75 e = .complete ↔ fulfilled check_b8a7c30951b7_75 e :=
  complete_iff check_b8a7c30951b7_75 e
example : tests check_b8a7c30951b7_75 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省企业工会条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7b65b26e6
原文节选
第二十五条（节选）　企业发生停工、怠工事件，企业工会应当及时向上级工会报告，
及时办理
-/
def check_7f8c9d6542a0_25 : Rule := ⟨.time, "企业发生停工、怠工事件，企业工会", "及时", "向上级工会报告"⟩
theorem rule_7f8c9d6542a0_25 (e : Evidence) :
    review check_7f8c9d6542a0_25 e = .complete ↔ fulfilled check_7f8c9d6542a0_25 e :=
  complete_iff check_7f8c9d6542a0_25 e
example : tests check_7f8c9d6542a0_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01846c4589200bbb
原文节选
第十六条（节选）　因自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件造成市场主体普遍性生产经营困难的，县级以上人民政府及其有关部门应当及时制定推动经济循环畅通和稳定持续发展的扶持政策，
及时办理
-/
def check_dbcf27b4b922_16 : Rule := ⟨.time, "因自然灾害、事故灾难、公共卫生事件、社会安全事件等突发事件造成市场主体普遍性生产经营困难的，县级以上人民政府及其有关部门", "及时", "制定推动经济循环畅通和稳定持续发展的扶持政策"⟩
theorem rule_dbcf27b4b922_16 (e : Evidence) :
    review check_dbcf27b4b922_16 e = .complete ↔ fulfilled check_dbcf27b4b922_16 e :=
  complete_iff check_dbcf27b4b922_16 e
example : tests check_dbcf27b4b922_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e92f6a2887
原文节选
第十条（节选）　新建的各级各类学校，必须按照国家和本省规定的标准建设体育设施。
依指定依据办理
-/
def check_700b1c6fe47b_10 : Rule := ⟨.basis, "新建的各级各类学校，", "按照国家和本省规定的标准", "建设体育设施"⟩
theorem rule_700b1c6fe47b_10 (e : Evidence) :
    review check_700b1c6fe47b_10 e = .complete ↔ fulfilled check_700b1c6fe47b_10 e :=
  complete_iff check_700b1c6fe47b_10 e
example : tests check_700b1c6fe47b_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第二十七条（节选）　涉及公共管理、重大政策和与公民生活密切相关的政务信息，应当及时在政府公众信息网上发布。
及时办理
-/
def check_e153af2ce67c_27 : Rule := ⟨.time, "涉及公共管理、重大政策和与公民生活密切相关的政务信息，", "及时", "在政府公众信息网上发布"⟩
theorem rule_e153af2ce67c_27 (e : Evidence) :
    review check_e153af2ce67c_27 e = .complete ↔ fulfilled check_e153af2ce67c_27 e :=
  complete_iff check_e153af2ce67c_27 e
example : tests check_e153af2ce67c_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406fbd7ff0
原文节选
第三十六条（节选）　网络与信息系统的运营、使用单位应当定期进行信息安全风险自评估，
周期办理
-/
def check_e153af2ce67c_36 : Rule := ⟨.period, "网络与信息系统的运营、使用单位", "定期", "进行信息安全风险自评估"⟩
theorem rule_e153af2ce67c_36 (e : Evidence) :
    review check_e153af2ce67c_36 e = .complete ↔ fulfilled check_e153af2ce67c_36 e :=
  complete_iff check_e153af2ce67c_36 e
example : tests check_e153af2ce67c_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省公路路政条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa8313016556248cfa049e
原文节选
第三十四条（节选）　公路服务设施所有者、管理者、经营者应当按照本省有关规定实行规范化管理，
依指定依据办理
-/
def check_cf49fd4f3a54_34 : Rule := ⟨.basis, "公路服务设施所有者、管理者、经营者", "按照本省有关规定", "实行规范化管理"⟩
theorem rule_cf49fd4f3a54_34 (e : Evidence) :
    review check_cf49fd4f3a54_34 e = .complete ↔ fulfilled check_cf49fd4f3a54_34 e :=
  complete_iff check_cf49fd4f3a54_34 e
example : tests check_cf49fd4f3a54_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省农业机械安全监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9addd1897
原文节选
第二十条（节选）　农机监理机构接到报案后，应当立即派人勘察现场，
立即办理
-/
def check_20cb3e65ad13_20 : Rule := ⟨.time, "农机监理机构接到报案后，", "立即", "派人勘察现场"⟩
theorem rule_20cb3e65ad13_20 (e : Evidence) :
    review check_20cb3e65ad13_20 e = .complete ↔ fulfilled check_20cb3e65ad13_20 e :=
  complete_iff check_20cb3e65ad13_20 e
example : tests check_20cb3e65ad13_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第七条（节选）　被检查的单位或者个人必须如实反映情况，
如实提供
-/
def check_5daa6db1bd0f_7 : Rule := ⟨.truthful, "被检查的单位或者个人", "如实", "反映情况"⟩
theorem rule_5daa6db1bd0f_7 (e : Evidence) :
    review check_5daa6db1bd0f_7 e = .complete ↔ fulfilled check_5daa6db1bd0f_7 e :=
  complete_iff check_5daa6db1bd0f_7 e
example : tests check_5daa6db1bd0f_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省农业环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ddd6471c98
原文节选
第十八条（节选）　因发生事故或者其他突发事件，造成或者可能造成农业环境污染和破坏的单位，必须立即采取措施，
立即办理
-/
def check_5daa6db1bd0f_18 : Rule := ⟨.time, "因发生事故或者其他突发事件，造成或者可能造成农业环境污染和破坏的单位，", "立即", "采取措施"⟩
theorem rule_5daa6db1bd0f_18 (e : Evidence) :
    review check_5daa6db1bd0f_18 e = .complete ↔ fulfilled check_5daa6db1bd0f_18 e :=
  complete_iff check_5daa6db1bd0f_18 e
example : tests check_5daa6db1bd0f_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第二十二条（节选）　列入国家非主要农作物登记目录的品种，在推广前应当按照国家有关规定进行登记。
依指定依据办理
-/
def check_013ccef456ad_22 : Rule := ⟨.basis, "列入国家非主要农作物登记目录的品种，在推广前", "按照国家有关规定", "进行登记"⟩
theorem rule_013ccef456ad_22 (e : Evidence) :
    review check_013ccef456ad_22 e = .complete ↔ fulfilled check_013ccef456ad_22 e :=
  complete_iff check_013ccef456ad_22 e
example : tests check_013ccef456ad_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第十五条（节选）　各级人民政府对其举办的农村医疗卫生机构，应当按照国家规定配备与工作相适应的人员、设备，
依指定依据办理
-/
def check_60583ffdd8c4_15 : Rule := ⟨.basis, "各级人民政府对其举办的农村医疗卫生机构，", "按照国家规定", "配备与工作相适应的人员、设备"⟩
theorem rule_60583ffdd8c4_15 (e : Evidence) :
    review check_60583ffdd8c4_15 e = .complete ↔ fulfilled check_60583ffdd8c4_15 e :=
  complete_iff check_60583ffdd8c4_15 e
example : tests check_60583ffdd8c4_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第二十二条（节选）　县级财政应当按照国家规定对乡镇卫生院退休人员的退休金给予保障。
依指定依据办理
-/
def check_60583ffdd8c4_22 : Rule := ⟨.basis, "县级财政", "按照国家规定", "对乡镇卫生院退休人员的退休金给予保障"⟩
theorem rule_60583ffdd8c4_22 (e : Evidence) :
    review check_60583ffdd8c4_22 e = .complete ↔ fulfilled check_60583ffdd8c4_22 e :=
  complete_iff check_60583ffdd8c4_22 e
example : tests check_60583ffdd8c4_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省农村医疗卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612842d15e024d
原文节选
第三十一条（节选）　应当按照国家规定加强农村供血和储血网络建设，
依指定依据办理
-/
def check_60583ffdd8c4_31 : Rule := ⟨.basis, "", "按照国家规定", "加强农村供血和储血网络建设"⟩
theorem rule_60583ffdd8c4_31 (e : Evidence) :
    review check_60583ffdd8c4_31 e = .complete ↔ fulfilled check_60583ffdd8c4_31 e :=
  complete_iff check_60583ffdd8c4_31 e
example : tests check_60583ffdd8c4_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612883f34b3c37
原文节选
第六条（节选）　农村扶贫开发应当按照国家规定建立贫困退出机制。
依指定依据办理
-/
def check_ec6f9c60497f_6 : Rule := ⟨.basis, "农村扶贫开发", "按照国家规定", "建立贫困退出机制"⟩
theorem rule_ec6f9c60497f_6 (e : Evidence) :
    review check_ec6f9c60497f_6 e = .complete ↔ fulfilled check_ec6f9c60497f_6 e :=
  complete_iff check_ec6f9c60497f_6 e
example : tests check_ec6f9c60497f_6 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省出版管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847a9cb06be
原文节选
第二十四条（节选）　出版物印刷、复制单位应当按照国家有关规定签订印刷、复制委托合同。
依指定依据办理
-/
def check_2599469c35d0_24 : Rule := ⟨.basis, "出版物印刷、复制单位", "按照国家有关规定", "签订印刷、复制委托合同"⟩
theorem rule_2599469c35d0_24 (e : Evidence) :
    review check_2599469c35d0_24 e = .complete ↔ fulfilled check_2599469c35d0_24 e :=
  complete_iff check_2599469c35d0_24 e
example : tests check_2599469c35d0_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第二十四条（节选）　省人民政府生态环境部门应当会同有关部门建立重要江河、湖泊流域水环境保护联合协调机制，
会同办理
-/
def check_289c28b8adbc_24 : Rule := ⟨.joint, "省人民政府生态环境部门", "会同有关部门", "建立重要江河、湖泊流域水环境保护联合协调机制"⟩
theorem rule_289c28b8adbc_24 (e : Evidence) :
    review check_289c28b8adbc_24 e = .complete ↔ fulfilled check_289c28b8adbc_24 e :=
  complete_iff check_289c28b8adbc_24 e
example : tests check_289c28b8adbc_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省创建生态文明建设排头兵促进条例》
https://flk.npc.gov.cn/detail?id=ff808081729d1efe0172b5c86fc60c41
原文节选
第五十九条（节选）　对生态文明建设工作中做出显著成绩的单位和个人，县级以上人民政府应当按照国家和省有关规定予以表彰或者奖励。
依指定依据办理
-/
def check_289c28b8adbc_59 : Rule := ⟨.basis, "对生态文明建设工作中做出显著成绩的单位和个人，县级以上人民政府", "按照国家和省有关规定", "予以表彰或者奖励"⟩
theorem rule_289c28b8adbc_59 (e : Evidence) :
    review check_289c28b8adbc_59 e = .complete ↔ fulfilled check_289c28b8adbc_59 e :=
  complete_iff check_289c28b8adbc_59 e
example : tests check_289c28b8adbc_59 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da645d194b
原文节选
第三十八条（节选）　公安机关接到危害医疗秩序的报警后，应当立即组织警力赶赴现场，
立即办理
-/
def check_eb51bd8a8dac_38 : Rule := ⟨.time, "公安机关接到危害医疗秩序的报警后，", "立即", "组织警力赶赴现场"⟩
theorem rule_eb51bd8a8dac_38 (e : Evidence) :
    review check_eb51bd8a8dac_38 e = .complete ↔ fulfilled check_eb51bd8a8dac_38 e :=
  complete_iff check_eb51bd8a8dac_38 e
example : tests check_eb51bd8a8dac_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省县级以上地方各级人民代表大会代表建议、批评和意见处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1c0e720b2
原文节选
第十九条（节选）　承办单位对代表建议、批评和意见应当书面答复代表。
书面方式
-/
def check_e934690c6559_19 : Rule := ⟨.written, "承办单位对代表建议、批评和意见", "书面", "答复代表"⟩
theorem rule_e934690c6559_19 (e : Evidence) :
    review check_e934690c6559_19 e = .complete ↔ fulfilled check_e934690c6559_19 e :=
  complete_iff check_e934690c6559_19 e
example : tests check_e934690c6559_19 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第二十六条（节选）　事后报警的，公安机关应当及时展开调查，
及时办理
-/
def check_169c35ea7c19_26 : Rule := ⟨.time, "事后报警的，公安机关", "及时", "展开调查"⟩
theorem rule_169c35ea7c19_26 (e : Evidence) :
    review check_169c35ea7c19_26 e = .complete ↔ fulfilled check_169c35ea7c19_26 e :=
  complete_iff check_169c35ea7c19_26 e
example : tests check_169c35ea7c19_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第二十八条（节选）　家庭暴力事实清楚，加害人拒不接受批评教育的，公安机关应当当场出具告诫书。
当场办理
-/
def check_169c35ea7c19_28 : Rule := ⟨.time, "家庭暴力事实清楚，加害人拒不接受批评教育的，公安机关", "当场", "出具告诫书"⟩
theorem rule_169c35ea7c19_28 (e : Evidence) :
    review check_169c35ea7c19_28 e = .complete ↔ fulfilled check_169c35ea7c19_28 e :=
  complete_iff check_169c35ea7c19_28 e
example : tests check_169c35ea7c19_28 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第三十条（节选）　居民委员会、村民委员会、基层妇联组织发现加害人违反告诫书再次实施家庭暴力的，应当及时报告公安机关，
及时办理
-/
def check_169c35ea7c19_30 : Rule := ⟨.time, "居民委员会、村民委员会、基层妇联组织发现加害人违反告诫书再次实施家庭暴力的，", "及时", "报告公安机关"⟩
theorem rule_169c35ea7c19_30 (e : Evidence) :
    review check_169c35ea7c19_30 e = .complete ↔ fulfilled check_169c35ea7c19_30 e :=
  complete_iff check_169c35ea7c19_30 e
example : tests check_169c35ea7c19_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省发展新型墙体材料条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cef6a6609161b
原文节选
第二十条（节选）　生产、使用墙体材料的单位和个人，应当按照国家和省的有关规定如实填报墙体材料生产、使用情况统计报表。
依指定依据办理
-/
def check_224995b3831f_20 : Rule := ⟨.basis, "生产、使用墙体材料的单位和个人，", "按照国家和省的有关规定", "如实填报墙体材料生产、使用情况统计报表"⟩
theorem rule_224995b3831f_20 (e : Evidence) :
    review check_224995b3831f_20 e = .complete ↔ fulfilled check_224995b3831f_20 e :=
  complete_iff check_224995b3831f_20 e
example : tests check_224995b3831f_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省口岸服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019adcebc4cf19ee
原文节选
第三十二条（节选）　边境口岸所在地县级以上人民政府应当按照国家有关规定加强与毗邻国家相应行政区域地方政府的联络沟通，
依指定依据办理
-/
def check_0d599cdc0152_32 : Rule := ⟨.basis, "边境口岸所在地县级以上人民政府", "按照国家有关规定", "加强与毗邻国家相应行政区域地方政府的联络沟通"⟩
theorem rule_0d599cdc0152_32 (e : Evidence) :
    review check_0d599cdc0152_32 e = .complete ↔ fulfilled check_0d599cdc0152_32 e :=
  complete_iff check_0d599cdc0152_32 e
example : tests check_0d599cdc0152_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018561040eb27303
原文节选
第二十一条（节选）　古茶树死亡的，县级以上林业草原主管部门应当及时组织确定，
及时办理
-/
def check_7728ff36266a_21 : Rule := ⟨.time, "古茶树死亡的，县级以上林业草原主管部门", "及时", "组织确定"⟩
theorem rule_7728ff36266a_21 (e : Evidence) :
    review check_7728ff36266a_21 e = .complete ↔ fulfilled check_7728ff36266a_21 e :=
  complete_iff check_7728ff36266a_21 e
example : tests check_7728ff36266a_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f548c4f4601
原文节选
第四十三条（节选）　备案登记的司法鉴定机构、司法鉴定人调整，或者备案登记情况发生变化的，主管机关应当书面告知省司法行政部门。
书面方式
-/
def check_1e78d0a27883_43 : Rule := ⟨.written, "备案登记的司法鉴定机构、司法鉴定人调整，或者备案登记情况发生变化的，主管机关", "书面", "告知省司法行政部门"⟩
theorem rule_1e78d0a27883_43 (e : Evidence) :
    review check_1e78d0a27883_43 e = .complete ↔ fulfilled check_1e78d0a27883_43 e :=
  complete_iff check_1e78d0a27883_43 e
example : tests check_1e78d0a27883_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第五十三条（节选）　从事收集、贮存、利用、处置危险废物经营活动的单位，应当按照国家和本省有关规定建立危险废物收集、贮存、转移、利用、处置数据信息管理系统和视频监控系统，
依指定依据办理
-/
def check_88f520676101_53 : Rule := ⟨.basis, "从事收集、贮存、利用、处置危险废物经营活动的单位，", "按照国家和本省有关规定", "建立危险废物收集、贮存、转移、利用、处置数据信息管理系统和视频监控系统"⟩
theorem rule_88f520676101_53 (e : Evidence) :
    review check_88f520676101_53 e = .complete ↔ fulfilled check_88f520676101_53 e :=
  complete_iff check_88f520676101_53 e
example : tests check_88f520676101_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e6c19e4402c
原文节选
第六十三条（节选）　城镇污水集中处理设施的运营单位和污泥无害化处理处置单位应当按照国家规定对污泥进行综合利用和无害化处理处置，
依指定依据办理
-/
def check_88f520676101_63 : Rule := ⟨.basis, "城镇污水集中处理设施的运营单位和污泥无害化处理处置单位", "按照国家规定", "对污泥进行综合利用和无害化处理处置"⟩
theorem rule_88f520676101_63 (e : Evidence) :
    review check_88f520676101_63 e = .complete ↔ fulfilled check_88f520676101_63 e :=
  complete_iff check_88f520676101_63 e
example : tests check_88f520676101_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第二十五条（节选）　县级以上人民政府生态环境主管部门应当会同农业农村、水利主管部门加强对农田灌溉用水水质的管理，
会同办理
-/
def check_ab2f3d2a2ddd_25 : Rule := ⟨.joint, "县级以上人民政府生态环境主管部门", "会同农业农村、水利主管部门", "加强对农田灌溉用水水质的管理"⟩
theorem rule_ab2f3d2a2ddd_25 (e : Evidence) :
    review check_ab2f3d2a2ddd_25 e = .complete ↔ fulfilled check_ab2f3d2a2ddd_25 e :=
  complete_iff check_ab2f3d2a2ddd_25 e
example : tests check_ab2f3d2a2ddd_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第三十三条（节选）　发生突发事件造成或者可能造成土壤污染的，县级以上人民政府及其有关部门和相关企业事业单位以及其他生产经营者应当立即采取应急措施，
立即办理
-/
def check_ab2f3d2a2ddd_33 : Rule := ⟨.time, "发生突发事件造成或者可能造成土壤污染的，县级以上人民政府及其有关部门和相关企业事业单位以及其他生产经营者", "立即", "采取应急措施"⟩
theorem rule_ab2f3d2a2ddd_33 (e : Evidence) :
    review check_ab2f3d2a2ddd_33 e = .complete ↔ fulfilled check_ab2f3d2a2ddd_33 e :=
  complete_iff check_ab2f3d2a2ddd_33 e
example : tests check_ab2f3d2a2ddd_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a13808703226df
原文节选
第三十六条（节选）　对土壤污染状况调查表明污染物含量超过土壤污染风险管控标准的农用地地块，县级以上人民政府农业农村、林业草原主管部门应当会同生态环境、自然资源主管部门组织进行土壤污染风险评估，
会同办理
-/
def check_ab2f3d2a2ddd_36 : Rule := ⟨.joint, "对土壤污染状况调查表明污染物含量超过土壤污染风险管控标准的农用地地块，县级以上人民政府农业农村、林业草原主管部门", "会同生态环境、自然资源主管部门", "组织进行土壤污染风险评估"⟩
theorem rule_ab2f3d2a2ddd_36 (e : Evidence) :
    review check_ab2f3d2a2ddd_36 e = .complete ↔ fulfilled check_ab2f3d2a2ddd_36 e :=
  complete_iff check_ab2f3d2a2ddd_36 e
example : tests check_ab2f3d2a2ddd_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省地方志工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c9091804a13f7
原文节选
第二十条（节选）　方志馆应当向社会公开地方志文献资料。
社会公开
-/
def check_d100e2576239_20 : Rule := ⟨.publicNotice, "方志馆", "向社会", "公开地方志文献资料"⟩
theorem rule_d100e2576239_20 (e : Evidence) :
    review check_d100e2576239_20 e = .complete ↔ fulfilled check_d100e2576239_20 e :=
  complete_iff check_d100e2576239_20 e
example : tests check_d100e2576239_20 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省地热水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a91207a0b
原文节选
第十四条（节选）　开采、利用地热水资源的单位和个人应当按时将上年度开采报表、开采监测资料和本年度开采计划报送水行政主管部门和地质矿产行政主管部门。
按时办理
-/
def check_edc736bcaab6_14 : Rule := ⟨.time, "开采、利用地热水资源的单位和个人", "按时", "将上年度开采报表、开采监测资料和本年度开采计划报送水行政主管部门和地质矿产行政主管部门"⟩
theorem rule_edc736bcaab6_14 (e : Evidence) :
    review check_edc736bcaab6_14 e = .complete ↔ fulfilled check_edc736bcaab6_14 e :=
  complete_iff check_edc736bcaab6_14 e
example : tests check_edc736bcaab6_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文节选
第七条（节选）　任何单位和个人发现地质灾害及其隐患，应当及时向人民政府或者有关部门报告。
及时办理
-/
def check_e38c14fe24de_7 : Rule := ⟨.time, "任何单位和个人发现地质灾害及其隐患，", "及时", "向人民政府或者有关部门报告"⟩
theorem rule_e38c14fe24de_7 (e : Evidence) :
    review check_e38c14fe24de_7 e = .complete ↔ fulfilled check_e38c14fe24de_7 e :=
  complete_iff check_e38c14fe24de_7 e
example : tests check_e38c14fe24de_7 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292f684b9308f
原文节选
第十二条（节选）　因人的行为造成地质环境破坏或者引发地质灾害的，行为人应当及时采取措施恢复或者治理，
及时办理
-/
def check_e38c14fe24de_12 : Rule := ⟨.time, "因人的行为造成地质环境破坏或者引发地质灾害的，行为人", "及时", "采取措施恢复或者治理"⟩
theorem rule_e38c14fe24de_12 (e : Evidence) :
    review check_e38c14fe24de_12 e = .complete ↔ fulfilled check_e38c14fe24de_12 e :=
  complete_iff check_e38c14fe24de_12 e
example : tests check_e38c14fe24de_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc23d50c72
原文节选
第四十条（节选）　街道办事处对本辖区内的违法建设行为，应当及时予以制止，
及时办理
-/
def check_bba0e05a6b9b_40 : Rule := ⟨.time, "街道办事处对本辖区内的违法建设行为，", "及时", "予以制止"⟩
theorem rule_bba0e05a6b9b_40 (e : Evidence) :
    review check_bba0e05a6b9b_40 e = .complete ↔ fulfilled check_bba0e05a6b9b_40 e :=
  complete_iff check_bba0e05a6b9b_40 e
example : tests check_bba0e05a6b9b_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第十八条（节选）　招生部门应当按照有关规定对报考各级各类学校的少数民族考生给予照顾。
依指定依据办理
-/
def check_68a1d5296313_18 : Rule := ⟨.basis, "招生部门", "按照有关规定", "对报考各级各类学校的少数民族考生给予照顾"⟩
theorem rule_68a1d5296313_18 (e : Evidence) :
    review check_68a1d5296313_18 e = .complete ↔ fulfilled check_68a1d5296313_18 e :=
  complete_iff check_68a1d5296313_18 e
example : tests check_68a1d5296313_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省城市民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd1f261be4
原文节选
第二十三条（节选）　少数民族职工参加本民族重大节日活动，其所在单位应当按照有关规定给予节日假，
依指定依据办理
-/
def check_68a1d5296313_23 : Rule := ⟨.basis, "少数民族职工参加本民族重大节日活动，其所在单位", "按照有关规定", "给予节日假"⟩
theorem rule_68a1d5296313_23 (e : Evidence) :
    review check_68a1d5296313_23 e = .complete ↔ fulfilled check_68a1d5296313_23 e :=
  complete_iff check_68a1d5296313_23 e
example : tests check_68a1d5296313_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第十五条（节选）　被检查者应当如实反映情况、提供必要的资料，
如实提供
-/
def check_7174976d2d29_15 : Rule := ⟨.truthful, "被检查者", "如实", "反映情况、提供必要的资料"⟩
theorem rule_7174976d2d29_15 (e : Evidence) :
    review check_7174976d2d29_15 e = .complete ↔ fulfilled check_7174976d2d29_15 e :=
  complete_iff check_7174976d2d29_15 e
example : tests check_7174976d2d29_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第二十六条（节选）　县级以上人民政府生态环境主管部门应当会同交通运输、住房城乡建设、农业农村、水行政等有关部门对在用非道路移动机械的大气污染物排放状况、排放控制系统运行情况进行监督检查，
会同办理
-/
def check_7174976d2d29_26 : Rule := ⟨.joint, "县级以上人民政府生态环境主管部门", "会同交通运输、住房城乡建设、农业农村、水行政等有关部门", "对在用非道路移动机械的大气污染物排放状况、排放控制系统运行情况进行监督检查"⟩
theorem rule_7174976d2d29_26 (e : Evidence) :
    review check_7174976d2d29_26 e = .complete ↔ fulfilled check_7174976d2d29_26 e :=
  complete_iff check_7174976d2d29_26 e
example : tests check_7174976d2d29_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第三十条（节选）　道路挖掘施工完成后应当及时修复路面。
及时办理
-/
def check_7174976d2d29_30 : Rule := ⟨.time, "道路挖掘施工完成后", "及时", "修复路面"⟩
theorem rule_7174976d2d29_30 (e : Evidence) :
    review check_7174976d2d29_30 e = .complete ↔ fulfilled check_7174976d2d29_30 e :=
  complete_iff check_7174976d2d29_30 e
example : tests check_7174976d2d29_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第三十六条（节选）　向大气排放持久性有机污染物的企业事业单位和其他生产经营者以及废弃物焚烧设施的运营单位，应当按照国家有关规定采取有利于减少持久性有机污染物排放的技术方法和工艺，
依指定依据办理
-/
def check_7174976d2d29_36 : Rule := ⟨.basis, "向大气排放持久性有机污染物的企业事业单位和其他生产经营者以及废弃物焚烧设施的运营单位，", "按照国家有关规定", "采取有利于减少持久性有机污染物排放的技术方法和工艺"⟩
theorem rule_7174976d2d29_36 (e : Evidence) :
    review check_7174976d2d29_36 e = .complete ↔ fulfilled check_7174976d2d29_36 e :=
  complete_iff check_7174976d2d29_36 e
example : tests check_7174976d2d29_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第三十二条（节选）　用人单位应当每年向本单位职工公布缴纳失业保险费的情况，
逐年办理
-/
def check_5613db692789_32 : Rule := ⟨.period, "用人单位", "每年", "向本单位职工公布缴纳失业保险费的情况"⟩
theorem rule_5613db692789_32 (e : Evidence) :
    review check_5613db692789_32 e = .complete ↔ fulfilled check_5613db692789_32 e :=
  complete_iff check_5613db692789_32 e
example : tests check_5613db692789_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b15150292eab
原文节选
第三十三条（节选）　用人单位裁员应当按照国家有关规定向劳动保障行政部门报告。
依指定依据办理
-/
def check_5613db692789_33 : Rule := ⟨.basis, "用人单位裁员", "按照国家有关规定", "向劳动保障行政部门报告"⟩
theorem rule_5613db692789_33 (e : Evidence) :
    review check_5613db692789_33 e = .complete ↔ fulfilled check_5613db692789_33 e :=
  complete_iff check_5613db692789_33 e
example : tests check_5613db692789_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第三十九条（节选）　学生有违反治安管理、涉嫌犯罪行为的，或者遭受、疑似遭受不法侵害以及面临不法侵害危险的，学校应当及时向公安机关报告并告知学生父母或者其他监护人，
及时办理
-/
def check_97b28c9ae061_39 : Rule := ⟨.time, "学生有违反治安管理、涉嫌犯罪行为的，或者遭受、疑似遭受不法侵害以及面临不法侵害危险的，学校", "及时", "向公安机关报告并告知学生父母或者其他监护人"⟩
theorem rule_97b28c9ae061_39 (e : Evidence) :
    review check_97b28c9ae061_39 e = .complete ↔ fulfilled check_97b28c9ae061_39 e :=
  complete_iff check_97b28c9ae061_39 e
example : tests check_97b28c9ae061_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第四十条（节选）　学校应当及时将学生未按时到校、擅自离校、失去联系、受伤害等异常情况告知学生父母或者其他监护人。
及时办理
-/
def check_97b28c9ae061_40 : Rule := ⟨.time, "学校", "及时", "将学生未按时到校、擅自离校、失去联系、受伤害等异常情况告知学生父母或者其他监护人"⟩
theorem rule_97b28c9ae061_40 (e : Evidence) :
    review check_97b28c9ae061_40 e = .complete ↔ fulfilled check_97b28c9ae061_40 e :=
  complete_iff check_97b28c9ae061_40 e
example : tests check_97b28c9ae061_40 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dbbdd1d6b47
原文节选
第四十九条（节选）　教育行政部门应当会同司法行政部门推进学校安全事故纠纷调解组织建设。
会同办理
-/
def check_97b28c9ae061_49 : Rule := ⟨.joint, "教育行政部门", "会同司法行政部门", "推进学校安全事故纠纷调解组织建设"⟩
theorem rule_97b28c9ae061_49 (e : Evidence) :
    review check_97b28c9ae061_49 e = .complete ↔ fulfilled check_97b28c9ae061_49 e :=
  complete_iff check_97b28c9ae061_49 e
example : tests check_97b28c9ae061_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a12ded273151b4
原文节选
第五十四条（节选）　事故发生单位应当及时全面落实整改措施，
及时办理
-/
def check_2f23ad7f1a9c_54 : Rule := ⟨.time, "事故发生单位", "及时", "全面落实整改措施"⟩
theorem rule_2f23ad7f1a9c_54 (e : Evidence) :
    review check_2f23ad7f1a9c_54 e = .complete ↔ fulfilled check_2f23ad7f1a9c_54 e :=
  complete_iff check_2f23ad7f1a9c_54 e
example : tests check_2f23ad7f1a9c_54 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128500adc0fd8
原文节选
第三十三条（节选）　税务机关应当按照国家规定对学校开展的勤工俭学给予税收优惠。
依指定依据办理
-/
def check_e8176409a317_33 : Rule := ⟨.basis, "税务机关", "按照国家规定", "对学校开展的勤工俭学给予税收优惠"⟩
theorem rule_e8176409a317_33 (e : Evidence) :
    review check_e8176409a317_33 e = .complete ↔ fulfilled check_e8176409a317_33 e :=
  complete_iff check_e8176409a317_33 e
example : tests check_e8176409a317_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第三十二条（节选）　如果因为是现行犯被拘留，执行拘留的机关应当立即向该级人民代表大会主席团或者人民代表大会常务委员会报告。
立即办理
-/
def check_45c62a798ac7_32 : Rule := ⟨.time, "如果因为是现行犯被拘留，执行拘留的机关", "立即", "向该级人民代表大会主席团或者人民代表大会常务委员会报告"⟩
theorem rule_45c62a798ac7_32 (e : Evidence) :
    review check_45c62a798ac7_32 e = .complete ↔ fulfilled check_45c62a798ac7_32 e :=
  complete_iff check_45c62a798ac7_32 e
example : tests check_45c62a798ac7_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e95597e482111
原文节选
第四十二条（节选）　县级以上的各级人民代表大会常务委员会对支持、纵容、包庇上述违法行为的组织和个人，应当及时责令有关部门依法查处。
及时办理
-/
def check_45c62a798ac7_42 : Rule := ⟨.time, "县级以上的各级人民代表大会常务委员会对支持、纵容、包庇上述违法行为的组织和个人，", "及时", "责令有关部门依法查处"⟩
theorem rule_45c62a798ac7_42 (e : Evidence) :
    review check_45c62a798ac7_42 e = .complete ↔ fulfilled check_45c62a798ac7_42 e :=
  complete_iff check_45c62a798ac7_42 e
example : tests check_45c62a798ac7_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第三十七条（节选）　有关法律、法规或者相关法律制度的实施机关在接受常务委员会执法检查时，应当如实汇报情况、提供相关资料、回答问题，
如实提供
-/
def check_3bc990566fe4_37 : Rule := ⟨.truthful, "有关法律、法规或者相关法律制度的实施机关在接受常务委员会执法检查时，", "如实", "汇报情况、提供相关资料、回答问题"⟩
theorem rule_3bc990566fe4_37 (e : Evidence) :
    review check_3bc990566fe4_37 e = .complete ↔ fulfilled check_3bc990566fe4_37 e :=
  complete_iff check_3bc990566fe4_37 e
example : tests check_3bc990566fe4_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第三十九条（节选）　执法检查结束后，执法检查组应当及时提出执法检查报告，
及时办理
-/
def check_3bc990566fe4_39 : Rule := ⟨.time, "执法检查结束后，执法检查组", "及时", "提出执法检查报告"⟩
theorem rule_3bc990566fe4_39 (e : Evidence) :
    review check_3bc990566fe4_39 e = .complete ↔ fulfilled check_3bc990566fe4_39 e :=
  complete_iff check_3bc990566fe4_39 e
example : tests check_3bc990566fe4_39 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ad9400b019adcd1f15a1845
原文节选
第六十八条（节选）　常务委员会会议审议撤职案时，认为需要就有关问题作进一步调查的，有关机关应当及时调查核实并提出调查报告，
及时办理
-/
def check_3bc990566fe4_68 : Rule := ⟨.time, "常务委员会会议审议撤职案时，认为需要就有关问题作进一步调查的，有关机关", "及时", "调查核实并提出调查报告"⟩
theorem rule_3bc990566fe4_68 (e : Evidence) :
    review check_3bc990566fe4_68 e = .complete ↔ fulfilled check_3bc990566fe4_68 e :=
  complete_iff check_3bc990566fe4_68 e
example : tests check_3bc990566fe4_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018262cd31143366
原文节选
第二十五条（节选）　网信、公安、教育、卫生健康、文化和旅游、市场监管、广播电视、新闻出版、通信管理等部门，应当定期开展预防未成年人沉迷网络的宣传教育，
周期办理
-/
def check_56303d26da9f_25 : Rule := ⟨.period, "网信、公安、教育、卫生健康、文化和旅游、市场监管、广播电视、新闻出版、通信管理等部门，", "定期", "开展预防未成年人沉迷网络的宣传教育"⟩
theorem rule_56303d26da9f_25 (e : Evidence) :
    review check_56303d26da9f_25 e = .complete ↔ fulfilled check_56303d26da9f_25 e :=
  complete_iff check_56303d26da9f_25 e
example : tests check_56303d26da9f_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b1a335183129
原文节选
第二十六条（节选）　属于村民小组的集体所有的土地、企业和其他财产的经营管理以及公益事项的办理，由村民小组会议依照有关法律的规定讨论决定，所作决定及实施情况应当及时向村民小组的村民公开。
及时办理
-/
def check_338b9f9fd12f_26 : Rule := ⟨.time, "属于村民小组的集体所有的土地、企业和其他财产的经营管理以及公益事项的办理，由村民小组会议依照有关法律的规定讨论决定，所作决定及实施情况", "及时", "向村民小组的村民公开"⟩
theorem rule_338b9f9fd12f_26 (e : Evidence) :
    review check_338b9f9fd12f_26 e = .complete ↔ fulfilled check_338b9f9fd12f_26 e :=
  complete_iff check_338b9f9fd12f_26 e
example : tests check_338b9f9fd12f_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101938f5804524625
原文节选
第二十六条（节选）　有水土流失防治任务的单位和个人，应当每年向县级以上地方人民政府水行政主管部门报告本单位和本人水土流失防治工作的情况。
逐年办理
-/
def check_0ce113956418_26 : Rule := ⟨.period, "有水土流失防治任务的单位和个人，", "每年", "向县级以上地方人民政府水行政主管部门报告本单位和本人水土流失防治工作的情况"⟩
theorem rule_0ce113956418_26 (e : Evidence) :
    review check_0ce113956418_26 e = .complete ↔ fulfilled check_0ce113956418_26 e :=
  complete_iff check_0ce113956418_26 e
example : tests check_0ce113956418_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第三十条（节选）　学校发现未成年学生严重违反校规校纪的，应当及时制止、管教，
及时办理
-/
def check_d0a85bb772f3_30 : Rule := ⟨.time, "学校发现未成年学生严重违反校规校纪的，", "及时", "制止、管教"⟩
theorem rule_d0a85bb772f3_30 (e : Evidence) :
    review check_d0a85bb772f3_30 e = .complete ↔ fulfilled check_d0a85bb772f3_30 e :=
  complete_iff check_d0a85bb772f3_30 e
example : tests check_d0a85bb772f3_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760195f9616f242e08
原文节选
第三十一条（节选）　图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、体育场馆、青少年宫、儿童活动中心等公共文化服务机构和爱国主义教育基地每年应当定期开展公益性家庭教育宣传、家庭教育指导服务和实践活动，
周期办理
-/
def check_d0a85bb772f3_31 : Rule := ⟨.period, "图书馆、博物馆、文化馆、纪念馆、美术馆、科技馆、体育场馆、青少年宫、儿童活动中心等公共文化服务机构和爱国主义教育基地每年", "定期", "开展公益性家庭教育宣传、家庭教育指导服务和实践活动"⟩
theorem rule_d0a85bb772f3_31 (e : Evidence) :
    review check_d0a85bb772f3_31 e = .complete ↔ fulfilled check_d0a85bb772f3_31 e :=
  complete_iff check_d0a85bb772f3_31 e
example : tests check_d0a85bb772f3_31 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b144b3753bf3
原文节选
第二十六条（节选）　有线电视用户应当按时缴纳有关费用。
按时办理
-/
def check_729dd2e81900_26 : Rule := ⟨.time, "有线电视用户", "按时", "缴纳有关费用"⟩
theorem rule_729dd2e81900_26 (e : Evidence) :
    review check_729dd2e81900_26 e = .complete ↔ fulfilled check_729dd2e81900_26 e :=
  complete_iff check_729dd2e81900_26 e
example : tests check_729dd2e81900_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第十条（节选）　取得资质证书的单位和个人，应当按照省住房城乡建设行政主管部门规定的期限申请资质延续；
依指定依据办理
-/
def check_5ef6de54a6c4_10 : Rule := ⟨.basis, "取得资质证书的单位和个人，", "按照省住房城乡建设行政主管部门规定的期限", "申请资质延续"⟩
theorem rule_5ef6de54a6c4_10 (e : Evidence) :
    review check_5ef6de54a6c4_10 e = .complete ↔ fulfilled check_5ef6de54a6c4_10 e :=
  complete_iff check_5ef6de54a6c4_10 e
example : tests check_5ef6de54a6c4_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b88563814646
原文节选
第二十三条（节选）　从事工程技术和造价咨询服务的单位，应当及时提供可靠的资料和信息。
及时办理
-/
def check_5ef6de54a6c4_23 : Rule := ⟨.time, "从事工程技术和造价咨询服务的单位，", "及时", "提供可靠的资料和信息"⟩
theorem rule_5ef6de54a6c4_23 (e : Evidence) :
    review check_5ef6de54a6c4_23 e = .complete ↔ fulfilled check_5ef6de54a6c4_23 e :=
  complete_iff check_5ef6de54a6c4_23 e
example : tests check_5ef6de54a6c4_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第九条（节选）　大型水库大坝、特大桥梁、发射塔等重大建设工程应当按照国家有关规定设置强震动监测设施，
依指定依据办理
-/
def check_6f45621a6835_9 : Rule := ⟨.basis, "大型水库大坝、特大桥梁、发射塔等重大建设工程", "按照国家有关规定", "设置强震动监测设施"⟩
theorem rule_6f45621a6835_9 (e : Evidence) :
    review check_6f45621a6835_9 e = .complete ↔ fulfilled check_6f45621a6835_9 e :=
  complete_iff check_6f45621a6835_9 e
example : tests check_6f45621a6835_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省建设工程抗震设防管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929406da6f3587
原文节选
第十四条（节选）　建设、交通、水利、电力、铁路、民航等部门应当会同同级地震工作主管部门对需要进行地震安全性评价的建设工程的初步设计文件进行审查；
会同办理
-/
def check_6f45621a6835_14 : Rule := ⟨.joint, "建设、交通、水利、电力、铁路、民航等部门", "会同同级地震工作主管部门", "对需要进行地震安全性评价的建设工程的初步设计文件进行审查"⟩
theorem rule_6f45621a6835_14 (e : Evidence) :
    review check_6f45621a6835_14 e = .complete ↔ fulfilled check_6f45621a6835_14 e :=
  complete_iff check_6f45621a6835_14 e
example : tests check_6f45621a6835_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b884453973bd
原文节选
第十四条（节选）　参加投标的单位，应当按照招标公告或者招标邀请书规定的时间向招标单位提交投标申请。
依指定依据办理
-/
def check_573adf6dec53_14 : Rule := ⟨.basis, "参加投标的单位，", "按照招标公告或者招标邀请书规定的时间", "向招标单位提交投标申请"⟩
theorem rule_573adf6dec53_14 (e : Evidence) :
    review check_573adf6dec53_14 e = .complete ↔ fulfilled check_573adf6dec53_14 e :=
  complete_iff check_573adf6dec53_14 e
example : tests check_573adf6dec53_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844562b03c5
原文节选
第二十三条（节选）　教育机构应当如实提供应征公民在校期间的表现及学历情况。
如实提供
-/
def check_4cf538d97d2c_23 : Rule := ⟨.truthful, "教育机构", "如实", "提供应征公民在校期间的表现及学历情况"⟩
theorem rule_4cf538d97d2c_23 (e : Evidence) :
    review check_4cf538d97d2c_23 e = .complete ↔ fulfilled check_4cf538d97d2c_23 e :=
  complete_iff check_4cf538d97d2c_23 e
example : tests check_4cf538d97d2c_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省技术市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940d1c8835c7
原文节选
第十五条（节选）　属小试、中试的技术成果，应当如实说明实际开发程度。
如实提供
-/
def check_082ac1a05497_15 : Rule := ⟨.truthful, "属小试、中试的技术成果，", "如实", "说明实际开发程度"⟩
theorem rule_082ac1a05497_15 (e : Evidence) :
    review check_082ac1a05497_15 e = .complete ↔ fulfilled check_082ac1a05497_15 e :=
  complete_iff check_082ac1a05497_15 e
example : tests check_082ac1a05497_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第二十四条（节选）　水工程所有者、经营管理者应当定期向防汛抗旱指挥机构报告其水工程的工情、水情，
周期办理
-/
def check_a6530fa5b52f_24 : Rule := ⟨.period, "水工程所有者、经营管理者", "定期", "向防汛抗旱指挥机构报告其水工程的工情、水情"⟩
theorem rule_a6530fa5b52f_24 (e : Evidence) :
    review check_a6530fa5b52f_24 e = .complete ↔ fulfilled check_a6530fa5b52f_24 e :=
  complete_iff check_a6530fa5b52f_24 e
example : tests check_a6530fa5b52f_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d93ff41824
原文节选
第二十七条（节选）　旱情解除后，采取应急供水措施的相关单位和个人应当立即停止临时取水，
立即办理
-/
def check_a6530fa5b52f_27 : Rule := ⟨.time, "旱情解除后，采取应急供水措施的相关单位和个人", "立即", "停止临时取水"⟩
theorem rule_a6530fa5b52f_27 (e : Evidence) :
    review check_a6530fa5b52f_27 e = .complete ↔ fulfilled check_a6530fa5b52f_27 e :=
  complete_iff check_a6530fa5b52f_27 e
example : tests check_a6530fa5b52f_27 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da31ae1918
原文节选
第四十五条（节选）　监察和有关行政主管部门应当向社会公布投诉、举报的方式、范围和条件。
社会公开
-/
def check_9f542fa7761f_45 : Rule := ⟨.publicNotice, "监察和有关行政主管部门", "向社会", "公布投诉、举报的方式、范围和条件"⟩
theorem rule_9f542fa7761f_45 (e : Evidence) :
    review check_9f542fa7761f_45 e = .complete ↔ fulfilled check_9f542fa7761f_45 e :=
  complete_iff check_9f542fa7761f_45 e
example : tests check_9f542fa7761f_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第三十四条（节选）　旅游经营者经营登山、露营、探险、漂流、攀岩、蹦极、过山车、骑马、水上娱乐等高风险旅游项目，应当按照国家和省有关规定办理审批手续，
依指定依据办理
-/
def check_2b4b74dd4243_34 : Rule := ⟨.basis, "旅游经营者经营登山、露营、探险、漂流、攀岩、蹦极、过山车、骑马、水上娱乐等高风险旅游项目，", "按照国家和省有关规定", "办理审批手续"⟩
theorem rule_2b4b74dd4243_34 (e : Evidence) :
    review check_2b4b74dd4243_34 e = .complete ↔ fulfilled check_2b4b74dd4243_34 e :=
  complete_iff check_2b4b74dd4243_34 e
example : tests check_2b4b74dd4243_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019294044d8b3567
原文节选
第四十三条（节选）　省人民政府旅游行政主管部门应当会同有关部门建立全省统一、涵盖旅游经营者责任险的旅游安全组合保险体系，
会同办理
-/
def check_2b4b74dd4243_43 : Rule := ⟨.joint, "省人民政府旅游行政主管部门", "会同有关部门", "建立全省统一、涵盖旅游经营者责任险的旅游安全组合保险体系"⟩
theorem rule_2b4b74dd4243_43 (e : Evidence) :
    review check_2b4b74dd4243_43 e = .complete ↔ fulfilled check_2b4b74dd4243_43 e :=
  complete_iff check_2b4b74dd4243_43 e
example : tests check_2b4b74dd4243_43 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第十八条（节选）　在一、二级保护区范围内新建电气化铁路、二级以上公路等国家重大建设项目，造成保护区内无线电台（站）搬迁的，建设单位应当按照国家有关规定给予补偿。
依指定依据办理
-/
def check_7de1530649c5_18 : Rule := ⟨.basis, "在一、二级保护区范围内新建电气化铁路、二级以上公路等国家重大建设项目，造成保护区内无线电台（站）搬迁的，建设单位", "按照国家有关规定", "给予补偿"⟩
theorem rule_7de1530649c5_18 (e : Evidence) :
    review check_7de1530649c5_18 e = .complete ↔ fulfilled check_7de1530649c5_18 e :=
  complete_iff check_7de1530649c5_18 e
example : tests check_7de1530649c5_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省无线电电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849db9b08c8
原文节选
第三十四条（节选）　造成无线电干扰的单位和个人，应当及时采取有效措施消除干扰，
及时办理
-/
def check_7de1530649c5_34 : Rule := ⟨.time, "造成无线电干扰的单位和个人，", "及时", "采取有效措施消除干扰"⟩
theorem rule_7de1530649c5_34 (e : Evidence) :
    review check_7de1530649c5_34 e = .complete ↔ fulfilled check_7de1530649c5_34 e :=
  complete_iff check_7de1530649c5_34 e
example : tests check_7de1530649c5_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省无线电管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612849a1ec0894
原文节选
第二十二条（节选）　无线电管理机构收取的频率占用费，应当及时上缴省级财政，
及时办理
-/
def check_aeea00442006_22 : Rule := ⟨.time, "无线电管理机构收取的频率占用费，", "及时", "上缴省级财政"⟩
theorem rule_aeea00442006_22 (e : Evidence) :
    review check_aeea00442006_22 e = .complete ↔ fulfilled check_aeea00442006_22 e :=
  complete_iff check_aeea00442006_22 e
example : tests check_aeea00442006_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省星云湖保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13458bb4f78b4
原文节选
第十六条（节选）　省人民政府、玉溪市人民政府、江川区人民政府（以下简称县级以上人民政府）发展改革、工业和信息化、科技、公安、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、市场监管、文化和旅游、应急管理、林草、城市管理等有关部门应当按照法律法规及本级人民政府的规定履行星云湖保护治理职责，
依指定依据办理
-/
def check_ca9129c41251_16 : Rule := ⟨.basis, "省人民政府、玉溪市人民政府、江川区人民政府（以下简称县级以上人民政府）发展改革、工业和信息化、科技、公安、自然资源、生态环境、住房城乡建设、交通运输、农业农村、水行政、市场监管、文化和旅游、应急管理、林草、城市管理等有关部门", "按照法律法规及本级人民政府的规定", "履行星云湖保护治理职责"⟩
theorem rule_ca9129c41251_16 (e : Evidence) :
    review check_ca9129c41251_16 e = .complete ↔ fulfilled check_ca9129c41251_16 e :=
  complete_iff check_ca9129c41251_16 e
example : tests check_ca9129c41251_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省普洱城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d314ea1250
原文节选
第二十九条（节选）　区城市管理综合行政执法部门应当及时对乱刻、乱涂、乱写、乱张贴的户外小广告进行清理；
及时办理
-/
def check_9374027db797_29 : Rule := ⟨.time, "区城市管理综合行政执法部门", "及时", "对乱刻、乱涂、乱写、乱张贴的户外小广告进行清理"⟩
theorem rule_9374027db797_29 (e : Evidence) :
    review check_9374027db797_29 e = .complete ↔ fulfilled check_9374027db797_29 e :=
  complete_iff check_9374027db797_29 e
example : tests check_9374027db797_29 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第十四条（节选）　国家档案馆和机关、群团组织、国有企业事业单位应当定期向同级档案主管部门报送本单位档案工作情况。
周期办理
-/
def check_771023c484ae_14 : Rule := ⟨.period, "国家档案馆和机关、群团组织、国有企业事业单位", "定期", "向同级档案主管部门报送本单位档案工作情况"⟩
theorem rule_771023c484ae_14 (e : Evidence) :
    review check_771023c484ae_14 e = .complete ↔ fulfilled check_771023c484ae_14 e :=
  complete_iff check_771023c484ae_14 e
example : tests check_771023c484ae_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第十七条（节选）　单位内设机构或者工作职能发生重大变化时，应当及时调整本单位的归档范围，
及时办理
-/
def check_771023c484ae_17 : Rule := ⟨.time, "单位内设机构或者工作职能发生重大变化时，", "及时", "调整本单位的归档范围"⟩
theorem rule_771023c484ae_17 (e : Evidence) :
    review check_771023c484ae_17 e = .complete ↔ fulfilled check_771023c484ae_17 e :=
  complete_iff check_771023c484ae_17 e
example : tests check_771023c484ae_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第十八条（节选）　机关、群团组织、国有企业事业单位应当按照国家有关规定加强民生、政务、经济、文化、人事等各类专业档案的管理。
依指定依据办理
-/
def check_771023c484ae_18 : Rule := ⟨.basis, "机关、群团组织、国有企业事业单位", "按照国家有关规定", "加强民生、政务、经济、文化、人事等各类专业档案的管理"⟩
theorem rule_771023c484ae_18 (e : Evidence) :
    review check_771023c484ae_18 e = .complete ↔ fulfilled check_771023c484ae_18 e :=
  complete_iff check_771023c484ae_18 e
example : tests check_771023c484ae_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第二十六条（节选）　机关、团体、企业事业单位和其他组织应当定期对本单位保管的保管期限届满的档案进行鉴定，
周期办理
-/
def check_771023c484ae_26 : Rule := ⟨.period, "机关、团体、企业事业单位和其他组织", "定期", "对本单位保管的保管期限届满的档案进行鉴定"⟩
theorem rule_771023c484ae_26 (e : Evidence) :
    review check_771023c484ae_26 e = .complete ↔ fulfilled check_771023c484ae_26 e :=
  complete_iff check_771023c484ae_26 e
example : tests check_771023c484ae_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d67146f8c7f9c
原文节选
第三十三条（节选）　县级以上国家档案馆的档案应当按照国家规定向社会开放。
依指定依据办理
-/
def check_771023c484ae_33 : Rule := ⟨.basis, "县级以上国家档案馆的档案", "按照国家规定", "向社会开放"⟩
theorem rule_771023c484ae_33 (e : Evidence) :
    review check_771023c484ae_33 e = .complete ↔ fulfilled check_771023c484ae_33 e :=
  complete_iff check_771023c484ae_33 e
example : tests check_771023c484ae_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第十二条（节选）　县级以上人民政府对权属清楚、四至界限明确的森林、林木、林地应当及时核发林权证。
及时办理
-/
def check_92400f06f3dc_12 : Rule := ⟨.time, "县级以上人民政府对权属清楚、四至界限明确的森林、林木、林地", "及时", "核发林权证"⟩
theorem rule_92400f06f3dc_12 (e : Evidence) :
    review check_92400f06f3dc_12 e = .complete ↔ fulfilled check_92400f06f3dc_12 e :=
  complete_iff check_92400f06f3dc_12 e
example : tests check_92400f06f3dc_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b346f93e0c19
原文节选
第十三条（节选）　已纳入退耕还林规划的退耕地，应当按照有关规定组织植树造林。
依指定依据办理
-/
def check_92400f06f3dc_13 : Rule := ⟨.basis, "已纳入退耕还林规划的退耕地，", "按照有关规定", "组织植树造林"⟩
theorem rule_92400f06f3dc_13 (e : Evidence) :
    review check_92400f06f3dc_13 e = .complete ↔ fulfilled check_92400f06f3dc_13 e :=
  complete_iff check_92400f06f3dc_13 e
example : tests check_92400f06f3dc_13 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第三十条（节选）　各级森林防火指挥机构应当定期组织扑火指挥员、专业扑火队和应急扑火队伍进行培训和演练。
周期办理
-/
def check_329dec0875f5_30 : Rule := ⟨.period, "各级森林防火指挥机构", "定期", "组织扑火指挥员、专业扑火队和应急扑火队伍进行培训和演练"⟩
theorem rule_329dec0875f5_30 (e : Evidence) :
    review check_329dec0875f5_30 e = .complete ↔ fulfilled check_329dec0875f5_30 e :=
  complete_iff check_329dec0875f5_30 e
example : tests check_329dec0875f5_30 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第三十六条（节选）　发生森林火灾，乡（镇）人民政府、街道办事处和森林防火指挥机构负责人应当立即赶赴现场组织指挥扑救。
立即办理
-/
def check_329dec0875f5_36 : Rule := ⟨.time, "发生森林火灾，乡（镇）人民政府、街道办事处和森林防火指挥机构负责人", "立即", "赶赴现场组织指挥扑救"⟩
theorem rule_329dec0875f5_36 (e : Evidence) :
    review check_329dec0875f5_36 e = .complete ↔ fulfilled check_329dec0875f5_36 e :=
  complete_iff check_329dec0875f5_36 e
example : tests check_329dec0875f5_36 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第四十二条（节选）　森林火灾扑灭后，县级以上人民政府林业行政主管部门应当及时会同有关部门，
及时办理
-/
def check_329dec0875f5_42 : Rule := ⟨.time, "森林火灾扑灭后，县级以上人民政府林业行政主管部门", "及时", "会同有关部门"⟩
theorem rule_329dec0875f5_42 (e : Evidence) :
    review check_329dec0875f5_42 e = .complete ↔ fulfilled check_329dec0875f5_42 e :=
  complete_iff check_329dec0875f5_42 e
example : tests check_329dec0875f5_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cadc3f0b44
原文节选
第四十五条（节选）　对因扑救森林火灾受伤、致残或者死亡的人员，县级以上人民政府应当按照有关规定给予医疗保障、抚恤；
依指定依据办理
-/
def check_329dec0875f5_45 : Rule := ⟨.basis, "对因扑救森林火灾受伤、致残或者死亡的人员，县级以上人民政府", "按照有关规定", "给予医疗保障、抚恤"⟩
theorem rule_329dec0875f5_45 (e : Evidence) :
    review check_329dec0875f5_45 e = .complete ↔ fulfilled check_329dec0875f5_45 e :=
  complete_iff check_329dec0875f5_45 e
example : tests check_329dec0875f5_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第二十三条（节选）　机场所在地无线电管理机构应当按照省无线电电磁环境保护规定对民用航空地面无线电台（站）进行重点保护，
依指定依据办理
-/
def check_bbc689f75d0d_23 : Rule := ⟨.basis, "机场所在地无线电管理机构", "按照省无线电电磁环境保护规定", "对民用航空地面无线电台（站）进行重点保护"⟩
theorem rule_bbc689f75d0d_23 (e : Evidence) :
    review check_bbc689f75d0d_23 e = .complete ↔ fulfilled check_bbc689f75d0d_23 e :=
  complete_iff check_bbc689f75d0d_23 e
example : tests check_bbc689f75d0d_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第三十四条（节选）　对于航油管道设施设备运行中发生的争议问题，有关机场管理部门应当及时协调解决。
及时办理
-/
def check_bbc689f75d0d_34 : Rule := ⟨.time, "对于航油管道设施设备运行中发生的争议问题，有关机场管理部门", "及时", "协调解决"⟩
theorem rule_bbc689f75d0d_34 (e : Evidence) :
    review check_bbc689f75d0d_34 e = .complete ↔ fulfilled check_bbc689f75d0d_34 e :=
  complete_iff check_bbc689f75d0d_34 e
example : tests check_bbc689f75d0d_34 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第三十七条（节选）　有关人民政府、机场管理机构及其他相关部门对发生围堵、冲击机场和因航班延误而滞留大量乘客等影响机场安全运营的突发事件，应当立即启动应急预案，
立即办理
-/
def check_bbc689f75d0d_37 : Rule := ⟨.time, "有关人民政府、机场管理机构及其他相关部门对发生围堵、冲击机场和因航班延误而滞留大量乘客等影响机场安全运营的突发事件，", "立即", "启动应急预案"⟩
theorem rule_bbc689f75d0d_37 (e : Evidence) :
    review check_bbc689f75d0d_37 e = .complete ↔ fulfilled check_bbc689f75d0d_37 e :=
  complete_iff check_bbc689f75d0d_37 e
example : tests check_bbc689f75d0d_37 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省民用运输机场保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128429bed0217
原文节选
第三十八条（节选）　航班发生延误时，机场管理机构应当及时协调航空运输企业和其他机场驻场单位为旅客和货主提供相应的服务，
及时办理
-/
def check_bbc689f75d0d_38 : Rule := ⟨.time, "航班发生延误时，机场管理机构", "及时", "协调航空运输企业和其他机场驻场单位为旅客和货主提供相应的服务"⟩
theorem rule_bbc689f75d0d_38 (e : Evidence) :
    review check_bbc689f75d0d_38 e = .complete ↔ fulfilled check_bbc689f75d0d_38 e :=
  complete_iff check_bbc689f75d0d_38 e
example : tests check_bbc689f75d0d_38 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816e4e1a67016e5aaf0858334c
原文节选
第十二条（节选）　依法从事气候资源探测的气象台（站）、其他组织和个人，应当按照国家有关规定向省气象主管机构汇交所获得的气候资源探测资料。
依指定依据办理
-/
def check_4ee527aa9bcb_12 : Rule := ⟨.basis, "依法从事气候资源探测的气象台（站）、其他组织和个人，", "按照国家有关规定", "向省气象主管机构汇交所获得的气候资源探测资料"⟩
theorem rule_4ee527aa9bcb_12 (e : Evidence) :
    review check_4ee527aa9bcb_12 e = .complete ↔ fulfilled check_4ee527aa9bcb_12 e :=
  complete_iff check_4ee527aa9bcb_12 e
example : tests check_4ee527aa9bcb_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019292fdd2193491
原文节选
第十四条（节选）　对有重大影响的灾害性天气警报，应当及时增播或者插播。
及时办理
-/
def check_c062fce615cc_14 : Rule := ⟨.time, "对有重大影响的灾害性天气警报，", "及时", "增播或者插播"⟩
theorem rule_c062fce615cc_14 (e : Evidence) :
    review check_c062fce615cc_14 e = .complete ↔ fulfilled check_c062fce615cc_14 e :=
  complete_iff check_c062fce615cc_14 e
example : tests check_c062fce615cc_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第二十三条（节选）　气象灾害防御设施因不可抗力或者其他因素遭受破坏时，县级以上人民政府应当及时组织修复，
及时办理
-/
def check_f9edccf1ee61_23 : Rule := ⟨.time, "气象灾害防御设施因不可抗力或者其他因素遭受破坏时，县级以上人民政府", "及时", "组织修复"⟩
theorem rule_f9edccf1ee61_23 (e : Evidence) :
    review check_f9edccf1ee61_23 e = .complete ↔ fulfilled check_f9edccf1ee61_23 e :=
  complete_iff check_f9edccf1ee61_23 e
example : tests check_f9edccf1ee61_23 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019292fcd7f530de
原文节选
第三十五条（节选）　发生或者可能发生严重、特别严重气象灾害危险区域的当地人民政府、村（居）民委员会和企业、学校、医院等单位，应当及时动员并组织受到灾害威胁的人员转移、疏散。
及时办理
-/
def check_f9edccf1ee61_35 : Rule := ⟨.time, "发生或者可能发生严重、特别严重气象灾害危险区域的当地人民政府、村（居）民委员会和企业、学校、医院等单位，", "及时", "动员并组织受到灾害威胁的人员转移、疏散"⟩
theorem rule_f9edccf1ee61_35 (e : Evidence) :
    review check_f9edccf1ee61_35 e = .complete ↔ fulfilled check_f9edccf1ee61_35 e :=
  complete_iff check_f9edccf1ee61_35 e
example : tests check_f9edccf1ee61_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019addde29743146
原文节选
第十五条（节选）　因经济困难申请法律援助的，申请人还应当如实说明经济困难状况。
如实提供
-/
def check_88ed7bdd31cf_15 : Rule := ⟨.truthful, "因经济困难申请法律援助的，申请人还", "如实", "说明经济困难状况"⟩
theorem rule_88ed7bdd31cf_15 (e : Evidence) :
    review check_88ed7bdd31cf_15 e = .complete ↔ fulfilled check_88ed7bdd31cf_15 e :=
  complete_iff check_88ed7bdd31cf_15 e
example : tests check_88ed7bdd31cf_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第五十条（节选）　泸沽湖管理机构应当会同有关部门对古建筑、历史遗存、古树名木等进行保护，
会同办理
-/
def check_73344a18beca_50 : Rule := ⟨.joint, "泸沽湖管理机构", "会同有关部门", "对古建筑、历史遗存、古树名木等进行保护"⟩
theorem rule_73344a18beca_50 (e : Evidence) :
    review check_73344a18beca_50 e = .complete ↔ fulfilled check_73344a18beca_50 e :=
  complete_iff check_73344a18beca_50 e
example : tests check_73344a18beca_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1345ad6b17fec
原文节选
第六十三条（节选）　发生突发生态环境事件时应当及时相互通报，
及时办理
-/
def check_73344a18beca_63 : Rule := ⟨.time, "发生突发生态环境事件时", "及时", "相互通报"⟩
theorem rule_73344a18beca_63 (e : Evidence) :
    review check_73344a18beca_63 e = .complete ↔ fulfilled check_73344a18beca_63 e :=
  complete_iff check_73344a18beca_63 e
example : tests check_73344a18beca_63 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省测绘条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017162e1c68231d0
原文节选
第四十四条（节选）　测绘项目应当按照有关法律、法规的规定实行招标。
依指定依据办理
-/
def check_b472300564e1_44 : Rule := ⟨.basis, "测绘项目", "按照有关法律、法规的规定", "实行招标"⟩
theorem rule_b472300564e1_44 (e : Evidence) :
    review check_b472300564e1_44 e = .complete ↔ fulfilled check_b472300564e1_44 e :=
  complete_iff check_b472300564e1_44 e
example : tests check_b472300564e1_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省消防条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b132c70c2db8
原文节选
第九条（节选）　县级以上人民政府消防安全委员会应当定期向本级人民政府提出消防工作建议；
周期办理
-/
def check_0495550ab552_9 : Rule := ⟨.period, "县级以上人民政府消防安全委员会", "定期", "向本级人民政府提出消防工作建议"⟩
theorem rule_0495550ab552_9 (e : Evidence) :
    review check_0495550ab552_9 e = .complete ↔ fulfilled check_0495550ab552_9 e :=
  complete_iff check_0495550ab552_9 e
example : tests check_0495550ab552_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第十二条（节选）　县级以上农业、建设、旅游等有关行政主管部门和行业协会应当会同工业经济行政主管部门制定行业清洁生产推行规划及相关政策，
会同办理
-/
def check_a63e96a1814e_12 : Rule := ⟨.joint, "县级以上农业、建设、旅游等有关行政主管部门和行业协会", "会同工业经济行政主管部门", "制定行业清洁生产推行规划及相关政策"⟩
theorem rule_a63e96a1814e_12 (e : Evidence) :
    review check_a63e96a1814e_12 e = .complete ↔ fulfilled check_a63e96a1814e_12 e :=
  complete_iff check_a63e96a1814e_12 e
example : tests check_a63e96a1814e_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省清洁生产促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5c1e814c1
原文节选
第十八条（节选）　对污染物排放超过国家和地方排放标准，或者污染物排放总量超过地方人民政府核定的排放总量控制指标的污染严重企业和使用有毒有害原料进行生产或者在生产中排放有毒有害物质的从事生产和服务活动的单位，应当定期实施强制性清洁生产审核，
周期办理
-/
def check_a63e96a1814e_18 : Rule := ⟨.period, "对污染物排放超过国家和地方排放标准，或者污染物排放总量超过地方人民政府核定的排放总量控制指标的污染严重企业和使用有毒有害原料进行生产或者在生产中排放有毒有害物质的从事生产和服务活动的单位，", "定期", "实施强制性清洁生产审核"⟩
theorem rule_a63e96a1814e_18 (e : Evidence) :
    review check_a63e96a1814e_18 e = .complete ↔ fulfilled check_a63e96a1814e_18 e :=
  complete_iff check_a63e96a1814e_18 e
example : tests check_a63e96a1814e_18 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第三十二条（节选）　船舶造成污染事故的，应当立即采取补救措施，
立即办理
-/
def check_d6c95ee6fdca_32 : Rule := ⟨.time, "船舶造成污染事故的，", "立即", "采取补救措施"⟩
theorem rule_d6c95ee6fdca_32 (e : Evidence) :
    review check_d6c95ee6fdca_32 e = .complete ↔ fulfilled check_d6c95ee6fdca_32 e :=
  complete_iff check_d6c95ee6fdca_32 e
example : tests check_d6c95ee6fdca_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第四十五条（节选）　昆明市人民政府、有关县级人民政府应当按照有关规定采取措施，
依指定依据办理
-/
def check_d6c95ee6fdca_45 : Rule := ⟨.basis, "昆明市人民政府、有关县级人民政府", "按照有关规定", "采取措施"⟩
theorem rule_d6c95ee6fdca_45 (e : Evidence) :
    review check_d6c95ee6fdca_45 e = .complete ↔ fulfilled check_d6c95ee6fdca_45 e :=
  complete_iff check_d6c95ee6fdca_45 e
example : tests check_d6c95ee6fdca_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省滇池保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380a82fd2702
原文节选
第五十条（节选）　滇池流域实行取水许可管理制度，取用水资源的单位和个人，应当按照有关规定申请取水许可证；
依指定依据办理
-/
def check_d6c95ee6fdca_50 : Rule := ⟨.basis, "滇池流域实行取水许可管理制度，取用水资源的单位和个人，", "按照有关规定", "申请取水许可证"⟩
theorem rule_d6c95ee6fdca_50 (e : Evidence) :
    review check_d6c95ee6fdca_50 e = .complete ↔ fulfilled check_d6c95ee6fdca_50 e :=
  complete_iff check_d6c95ee6fdca_50 e
example : tests check_d6c95ee6fdca_50 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第二十四条（节选）　瓶装燃气经营者应当如实记录用户基本信息，
如实提供
-/
def check_945afbc0a546_24 : Rule := ⟨.truthful, "瓶装燃气经营者", "如实", "记录用户基本信息"⟩
theorem rule_945afbc0a546_24 (e : Evidence) :
    review check_945afbc0a546_24 e = .complete ↔ fulfilled check_945afbc0a546_24 e :=
  complete_iff check_945afbc0a546_24 e
example : tests check_945afbc0a546_24 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第四十五条（节选）　建设工程施工损坏燃气设施的，建设单位应当立即通知燃气设施所有者、燃气经营企业，
立即办理
-/
def check_945afbc0a546_45 : Rule := ⟨.time, "建设工程施工损坏燃气设施的，建设单位", "立即", "通知燃气设施所有者、燃气经营企业"⟩
theorem rule_945afbc0a546_45 (e : Evidence) :
    review check_945afbc0a546_45 e = .complete ↔ fulfilled check_945afbc0a546_45 e :=
  complete_iff check_945afbc0a546_45 e
example : tests check_945afbc0a546_45 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第四十九条（节选）　任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，应当立即告知燃气经营企业，
立即办理
-/
def check_945afbc0a546_49 : Rule := ⟨.time, "任何单位和个人发现燃气安全事故或者燃气安全事故隐患等情况，", "立即", "告知燃气经营企业"⟩
theorem rule_945afbc0a546_49 (e : Evidence) :
    review check_945afbc0a546_49 e = .complete ↔ fulfilled check_945afbc0a546_49 e :=
  complete_iff check_945afbc0a546_49 e
example : tests check_945afbc0a546_49 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904c98c72458f
原文节选
第五十三条（节选）　燃气安全事故发生后，燃气经营企业应当立即启动燃气安全事故应急预案，
立即办理
-/
def check_945afbc0a546_53 : Rule := ⟨.time, "燃气安全事故发生后，燃气经营企业", "立即", "启动燃气安全事故应急预案"⟩
theorem rule_945afbc0a546_53 (e : Evidence) :
    review check_945afbc0a546_53 e = .complete ↔ fulfilled check_945afbc0a546_53 e :=
  complete_iff check_945afbc0a546_53 e
example : tests check_945afbc0a546_53 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省牛栏江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380236e90e5c
原文节选
第四十二条（节选）　因突发事件危及德泽水库枢纽工程等补水工程设施安全的，有关人民政府及其部门应当立即采取措施，
立即办理
-/
def check_2acda9c27ecf_42 : Rule := ⟨.time, "因突发事件危及德泽水库枢纽工程等补水工程设施安全的，有关人民政府及其部门", "立即", "采取措施"⟩
theorem rule_2acda9c27ecf_42 (e : Evidence) :
    review check_2acda9c27ecf_42 e = .complete ↔ fulfilled check_2acda9c27ecf_42 e :=
  complete_iff check_2acda9c27ecf_42 e
example : tests check_2acda9c27ecf_42 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省珍贵树种保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612847d95506e9
原文节选
第五条（节选）　县级以上林业行政主管部门应当定期组织珍贵树种资源调查，
周期办理
-/
def check_6f346e22ed29_5 : Rule := ⟨.period, "县级以上林业行政主管部门", "定期", "组织珍贵树种资源调查"⟩
theorem rule_6f346e22ed29_5 (e : Evidence) :
    review check_6f346e22ed29_5 e = .complete ↔ fulfilled check_6f346e22ed29_5 e :=
  complete_iff check_6f346e22ed29_5 e
example : tests check_6f346e22ed29_5 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第二十五条（节选）　县级以上人民政府应当每年向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况，
逐年办理
-/
def check_7c44ac69deaa_25 : Rule := ⟨.period, "县级以上人民政府", "每年", "向本级人民代表大会或者人民代表大会常务委员会报告生态环境状况和生态环境保护目标完成情况"⟩
theorem rule_7c44ac69deaa_25 (e : Evidence) :
    review check_7c44ac69deaa_25 e = .complete ↔ fulfilled check_7c44ac69deaa_25 e :=
  complete_iff check_7c44ac69deaa_25 e
example : tests check_7c44ac69deaa_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1380fabe50f34
原文节选
第四十四条（节选）　省人民政府和重点地区所在州（市）人民政府应当按照国家规定组织编制并实施重金属污染防治方案。
依指定依据办理
-/
def check_7c44ac69deaa_44 : Rule := ⟨.basis, "省人民政府和重点地区所在州（市）人民政府", "按照国家规定", "组织编制并实施重金属污染防治方案"⟩
theorem rule_7c44ac69deaa_44 (e : Evidence) :
    review check_7c44ac69deaa_44 e = .complete ↔ fulfilled check_7c44ac69deaa_44 e :=
  complete_iff check_7c44ac69deaa_44 e
example : tests check_7c44ac69deaa_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第九条（节选）　县级以上人民政府对生物多样性保护有显著成绩的单位和个人，应当按照国家和省人民政府有关规定给予表彰或者奖励。
依指定依据办理
-/
def check_79a220f59bf1_9 : Rule := ⟨.basis, "县级以上人民政府对生物多样性保护有显著成绩的单位和个人，", "按照国家和省人民政府有关规定", "给予表彰或者奖励"⟩
theorem rule_79a220f59bf1_9 (e : Evidence) :
    review check_79a220f59bf1_9 e = .complete ↔ fulfilled check_79a220f59bf1_9 e :=
  complete_iff check_79a220f59bf1_9 e
example : tests check_79a220f59bf1_9 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省生物多样性保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380596012698
原文节选
第十条（节选）　省、州（市）人民政府环境保护主管部门应当会同有关部门编制生物多样性保护规划或者计划，
会同办理
-/
def check_79a220f59bf1_10 : Rule := ⟨.joint, "省、州（市）人民政府环境保护主管部门", "会同有关部门", "编制生物多样性保护规划或者计划"⟩
theorem rule_79a220f59bf1_10 (e : Evidence) :
    review check_79a220f59bf1_10 e = .complete ↔ fulfilled check_79a220f59bf1_10 e :=
  complete_iff check_79a220f59bf1_10 e
example : tests check_79a220f59bf1_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第十七条（节选）　因新建、改建、扩建电信设施，造成相关权益人经济损失的，电信业务经营者应当按照国家和省的有关规定给予补偿；
依指定依据办理
-/
def check_8c89f888c171_17 : Rule := ⟨.basis, "因新建、改建、扩建电信设施，造成相关权益人经济损失的，电信业务经营者", "按照国家和省的有关规定", "给予补偿"⟩
theorem rule_8c89f888c171_17 (e : Evidence) :
    review check_8c89f888c171_17 e = .complete ↔ fulfilled check_8c89f888c171_17 e :=
  complete_iff check_8c89f888c171_17 e
example : tests check_8c89f888c171_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019e9551e2ae2719
原文节选
第二十一条（节选）　建设地下、水底等隐蔽电信设施和高空电信设施，应当按照国家有关规定设置标志。
依指定依据办理
-/
def check_8c89f888c171_21 : Rule := ⟨.basis, "建设地下、水底等隐蔽电信设施和高空电信设施，", "按照国家有关规定", "设置标志"⟩
theorem rule_8c89f888c171_21 (e : Evidence) :
    review check_8c89f888c171_21 e = .complete ↔ fulfilled check_8c89f888c171_21 e :=
  complete_iff check_8c89f888c171_21 e
example : tests check_8c89f888c171_21 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d793751382dd7
原文节选
第三十三条（节选）　对调解、和解不成的案件，应当及时依法处理。
及时办理
-/
def check_107e7062defb_33 : Rule := ⟨.time, "对调解、和解不成的案件，", "及时", "依法处理"⟩
theorem rule_107e7062defb_33 (e : Evidence) :
    review check_107e7062defb_33 e = .complete ↔ fulfilled check_107e7062defb_33 e :=
  complete_iff check_107e7062defb_33 e
example : tests check_107e7062defb_33 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127db06b319e7
原文节选
第十二条（节选）　勘查登记管理机关需要检查勘查投入、勘查工作进展情况时，探矿权人应当如实报告并提供有关资料。
如实提供
-/
def check_6f9021159113_12 : Rule := ⟨.truthful, "勘查登记管理机关需要检查勘查投入、勘查工作进展情况时，探矿权人", "如实", "报告并提供有关资料"⟩
theorem rule_6f9021159113_12 (e : Evidence) :
    review check_6f9021159113_12 e = .complete ↔ fulfilled check_6f9021159113_12 e :=
  complete_iff check_6f9021159113_12 e
example : tests check_6f9021159113_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省社会保险费征缴条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612850f71c10b6
原文节选
第二十六条（节选）　被检查单位及其有关人员应当如实提供完整的与缴纳社会保险费有关的用人情况、工资表、财务报表、申报表等资料，
如实提供
-/
def check_86cf78450574_26 : Rule := ⟨.truthful, "被检查单位及其有关人员", "如实", "提供完整的与缴纳社会保险费有关的用人情况、工资表、财务报表、申报表等资料"⟩
theorem rule_86cf78450574_26 (e : Evidence) :
    review check_86cf78450574_26 e = .complete ↔ fulfilled check_86cf78450574_26 e :=
  complete_iff check_86cf78450574_26 e
example : tests check_86cf78450574_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第十二条（节选）　县级以上人民政府建立的禁毒教育基地应当免费向社会开放，
免费办理
-/
def check_0b7bf317dc4a_12 : Rule := ⟨.free, "县级以上人民政府建立的禁毒教育基地", "免费", "向社会开放"⟩
theorem rule_0b7bf317dc4a_12 (e : Evidence) :
    review check_0b7bf317dc4a_12 e = .complete ↔ fulfilled check_0b7bf317dc4a_12 e :=
  complete_iff check_0b7bf317dc4a_12 e
example : tests check_0b7bf317dc4a_12 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省禁毒条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01630ad2e14e3f04
原文节选
第十四条（节选）　学校发现在校学生有吸毒行为的，应当及时报告学校所在地公安机关和教育部门，
及时办理
-/
def check_0b7bf317dc4a_14 : Rule := ⟨.time, "学校发现在校学生有吸毒行为的，", "及时", "报告学校所在地公安机关和教育部门"⟩
theorem rule_0b7bf317dc4a_14 (e : Evidence) :
    review check_0b7bf317dc4a_14 e = .complete ↔ fulfilled check_0b7bf317dc4a_14 e :=
  complete_iff check_0b7bf317dc4a_14 e
example : tests check_0b7bf317dc4a_14 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127da04e218eb
原文节选
第十七条（节选）　文化、广播电视等部门应当定期组织科教影视和科普文艺节目到农村、厂矿，
周期办理
-/
def check_38bcbcf0f3e8_17 : Rule := ⟨.period, "文化、广播电视等部门", "定期", "组织科教影视和科普文艺节目到农村、厂矿"⟩
theorem rule_38bcbcf0f3e8_17 (e : Evidence) :
    review check_38bcbcf0f3e8_17 e = .complete ↔ fulfilled check_38bcbcf0f3e8_17 e :=
  complete_iff check_38bcbcf0f3e8_17 e
example : tests check_38bcbcf0f3e8_17 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《云南省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940a9bd435b0
原文节选
第二十五条（节选）　对承担国家、省级重大科学研究、技术攻关和重点社会公益性科学技术研究项目的科学技术人员，应当按照国家和本省有关规定给予奖励；
依指定依据办理
-/
def check_44be6c3b5df0_25 : Rule := ⟨.basis, "对承担国家、省级重大科学研究、技术攻关和重点社会公益性科学技术研究项目的科学技术人员，", "按照国家和本省有关规定", "给予奖励"⟩
theorem rule_44be6c3b5df0_25 (e : Evidence) :
    review check_44be6c3b5df0_25 e = .complete ↔ fulfilled check_44be6c3b5df0_25 e :=
  complete_iff check_44be6c3b5df0_25 e
example : tests check_44be6c3b5df0_25 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
