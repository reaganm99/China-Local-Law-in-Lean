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

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第十七条（节选）　在北京中轴线保护区域内进行工程建设的，建设单位应当按照有关规定报请市文物部门组织考古调查、勘探。
条件义务
-/
def check_b7cac74d8305_17 : Clause := .duty "在北京中轴线保护区域内进行工程建设的" "建设单位" "按照有关规定报请市文物部门组织考古调查、勘探"
theorem rule_b7cac74d8305_17 (f : Key → Fact) :
    evaluate check_b7cac74d8305_17 f = .opposed ↔ Opposed check_b7cac74d8305_17 f :=
  opposed_iff _ _
example : probes check_b7cac74d8305_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京中轴线世界文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977ccc43836f4b
原文节选
第十八条（节选）　在北京中轴线保护区域内进行工程建设的，建设单位或者个人应当依照城乡规划、文物保护和历史文化名城保护等相关法律法规的规定报请审批。
条件义务
-/
def check_b7cac74d8305_18 : Clause := .duty "在北京中轴线保护区域内进行工程建设的" "建设单位或者个人" "依照城乡规划、文物保护和历史文化名城保护等相关法律法规的规定报请审批"
theorem rule_b7cac74d8305_18 (f : Key → Fact) :
    evaluate check_b7cac74d8305_18 f = .opposed ↔ Opposed check_b7cac74d8305_18 f :=
  opposed_iff _ _
example : probes check_b7cac74d8305_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第二十五条（节选）　规划编制部门应当有计划地编制保护规划，并作为专项规划纳入相应层级的国土空间规划。
并列义务
-/
def check_dfbd274d6aa0_25 : Clause := .both "规划编制部门" "有计划地编制保护规划" "作为专项规划纳入相应层级的国土空间规划"
theorem rule_dfbd274d6aa0_25 (f : Key → Fact) :
    evaluate check_dfbd274d6aa0_25 f = .opposed ↔ Opposed check_dfbd274d6aa0_25 f :=
  opposed_iff _ _
example : probes check_dfbd274d6aa0_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第四十条（节选）　在历史文化街区、名镇、名村的核心保护范围内进行必要的市政基础设施、公共服务设施以及按照保护规划进行风貌恢复建设的，应当严格保护历史格局、街巷肌理和传统风貌。
条件义务
-/
def check_dfbd274d6aa0_40 : Clause := .duty "在历史文化街区、名镇、名村的核心保护范围内进行必要的市政基础设施、公共服务设施以及按照保护规划进行风貌恢复建设的" "" "严格保护历史格局、街巷肌理和传统风貌"
theorem rule_dfbd274d6aa0_40 (f : Key → Fact) :
    evaluate check_dfbd274d6aa0_40 f = .opposed ↔ Opposed check_dfbd274d6aa0_40 f :=
  opposed_iff _ _
example : probes check_dfbd274d6aa0_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第四十四条（节选）　在历史文化街区、名镇、名村和传统村落的保护范围、成片传统平房区和特色地区内改善通风采光、节能保温、给排水、环境卫生等居住条件的，应当符合风貌管控和公共安全的要求。
条件义务
-/
def check_dfbd274d6aa0_44 : Clause := .duty "在历史文化街区、名镇、名村和传统村落的保护范围、成片传统平房区和特色地区内改善通风采光、节能保温、给排水、环境卫生等居住条件的" "" "符合风貌管控和公共安全的要求"
theorem rule_dfbd274d6aa0_44 (f : Key → Fact) :
    evaluate check_dfbd274d6aa0_44 f = .opposed ↔ Opposed check_dfbd274d6aa0_44 f :=
  opposed_iff _ _
example : probes check_dfbd274d6aa0_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第五十条（节选）　因保护历史文化名村、传统村落需要开辟新址建设的，乡镇人民政府应当在不影响原有村庄格局和风貌的区域内确定选址。
条件义务
-/
def check_dfbd274d6aa0_50 : Clause := .duty "因保护历史文化名村、传统村落需要开辟新址建设的" "乡镇人民政府" "在不影响原有村庄格局和风貌的区域内确定选址"
theorem rule_dfbd274d6aa0_50 (f : Key → Fact) :
    evaluate check_dfbd274d6aa0_50 f = .opposed ↔ Opposed check_dfbd274d6aa0_50 f :=
  opposed_iff _ _
example : probes check_dfbd274d6aa0_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第二十条（节选）　对于举报查实的，应当予以奖励。
条件义务
-/
def check_a8bf81800eda_20 : Clause := .duty "对于举报查实的" "" "予以奖励"
theorem rule_a8bf81800eda_20 (f : Key → Fact) :
    evaluate check_a8bf81800eda_20 f = .opposed ↔ Opposed check_a8bf81800eda_20 f :=
  opposed_iff _ _
example : probes check_a8bf81800eda_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第三十六条（节选）　本市政府财政资金支持项目可能产生专利的，项目承担单位应当全面、准确、真实地报告专利成果。
条件义务
-/
def check_a8bf81800eda_36 : Clause := .duty "本市政府财政资金支持项目可能产生专利的" "项目承担单位" "全面、准确、真实地报告专利成果"
theorem rule_a8bf81800eda_36 (f : Key → Fact) :
    evaluate check_a8bf81800eda_36 f = .opposed ↔ Opposed check_a8bf81800eda_36 f :=
  opposed_iff _ _
example : probes check_a8bf81800eda_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市专利保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197d4627e80563e
原文节选
第三十七条（节选）　以专利作价出资的，应当出具评估机构的评估报告和验资机构的验资证明。
条件义务
-/
def check_a8bf81800eda_37 : Clause := .duty "以专利作价出资的" "" "出具评估机构的评估报告和验资机构的验资证明"
theorem rule_a8bf81800eda_37 (f : Key → Fact) :
    evaluate check_a8bf81800eda_37 f = .opposed ↔ Opposed check_a8bf81800eda_37 f :=
  opposed_iff _ _
example : probes check_a8bf81800eda_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第十条（节选）　区人民政府合并、撤销政府举办的中医医疗机构或者改变其性质的，应当征求市中医药主管部门意见。
条件义务
-/
def check_45fd5cbb52ca_10 : Clause := .duty "区人民政府合并、撤销政府举办的中医医疗机构或者改变其性质的" "" "征求市中医药主管部门意见"
theorem rule_45fd5cbb52ca_10 (f : Key → Fact) :
    evaluate check_45fd5cbb52ca_10 f = .opposed ↔ Opposed check_45fd5cbb52ca_10 f :=
  opposed_iff _ _
example : probes check_45fd5cbb52ca_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第三十三条（节选）　本市高等学校开展临床医学教育的，应当将中医药基础理论和基本技能课程列入临床医学类专业必修课。
条件义务
-/
def check_45fd5cbb52ca_33 : Clause := .duty "本市高等学校开展临床医学教育的" "" "将中医药基础理论和基本技能课程列入临床医学类专业必修课"
theorem rule_45fd5cbb52ca_33 (f : Key → Fact) :
    evaluate check_45fd5cbb52ca_33 f = .opposed ↔ Opposed check_45fd5cbb52ca_33 f :=
  opposed_iff _ _
example : probes check_45fd5cbb52ca_33 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市中医药条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df370176fe718eb40c3b
原文节选
第四十条（节选）　市中医药主管部门应当会同相关部门组织遴选本市中医药学术传承项目和传承人，并为传承活动提供必要条件。
并列义务
-/
def check_45fd5cbb52ca_40 : Clause := .both "市中医药主管部门" "会同相关部门组织遴选本市中医药学术传承项目和传承人" "为传承活动提供必要条件"
theorem rule_45fd5cbb52ca_40 (f : Key → Fact) :
    evaluate check_45fd5cbb52ca_40 f = .opposed ↔ Opposed check_45fd5cbb52ca_40 f :=
  opposed_iff _ _
example : probes check_45fd5cbb52ca_40 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056e039c642af
原文节选
第十二条（节选）　担任本级人民政府职务的，应当辞去主席团成员职务。
条件义务
-/
def check_e99c62bae113_12 : Clause := .duty "担任本级人民政府职务的" "" "辞去主席团成员职务"
theorem rule_e99c62bae113_12 (f : Key → Fact) :
    evaluate check_e99c62bae113_12 f = .opposed ↔ Opposed check_e99c62bae113_12 f :=
  opposed_iff _ _
example : probes check_e99c62bae113_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017db82d98345523
原文节选
第十一条（节选）　上一级人民政府应当每年对下一级人民政府下达人口与计划生育目标管理责任，并对执行情况进行考核、评估和奖惩。
并列义务
-/
def check_5640cfd8d364_11 : Clause := .both "上一级人民政府" "每年对下一级人民政府下达人口与计划生育目标管理责任" "对执行情况进行考核、评估和奖惩"
theorem rule_5640cfd8d364_11 (f : Key → Fact) :
    evaluate check_5640cfd8d364_11 f = .opposed ↔ Opposed check_5640cfd8d364_11 f :=
  opposed_iff _ _
example : probes check_5640cfd8d364_11 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第十二条（节选）　代表联名提出建议、批评和意见的，应当基于代表共同调查研究、集体讨论和充分酝酿。
条件义务
-/
def check_c744bcdb48a6_12 : Clause := .duty "代表联名提出建议、批评和意见的" "" "基于代表共同调查研究、集体讨论和充分酝酿"
theorem rule_c744bcdb48a6_12 (f : Key → Fact) :
    evaluate check_c744bcdb48a6_12 f = .opposed ↔ Opposed check_c744bcdb48a6_12 f :=
  opposed_iff _ _
example : probes check_c744bcdb48a6_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第十九条（节选）　需要两个以上承办单位共同研究办理的，应当确定牵头负责的单位作为主办单位。
条件义务
-/
def check_c744bcdb48a6_19 : Clause := .duty "需要两个以上承办单位共同研究办理的" "" "确定牵头负责的单位作为主办单位"
theorem rule_c744bcdb48a6_19 (f : Key → Fact) :
    evaluate check_c744bcdb48a6_19 f = .opposed ↔ Opposed check_c744bcdb48a6_19 f :=
  opposed_iff _ _
example : probes check_c744bcdb48a6_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第二十四条（节选）　联名提出的，应当答复联名提出建议、批评和意见的代表。
条件义务
-/
def check_c744bcdb48a6_24 : Clause := .duty "联名提出的" "" "答复联名提出建议、批评和意见的代表"
theorem rule_c744bcdb48a6_24 (f : Key → Fact) :
    evaluate check_c744bcdb48a6_24 f = .opposed ↔ Opposed check_c744bcdb48a6_24 f :=
  opposed_iff _ _
example : probes check_c744bcdb48a6_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市人民代表大会代表建议、批评和意见办理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a056ac27793ec1
原文节选
第二十六条（节选）　代表对办理答复不满意的，常务委员会代表工作委员会应当将具体意见一并交有关机关、组织再行研究办理。
条件义务
-/
def check_c744bcdb48a6_26 : Clause := .duty "代表对办理答复不满意的" "常务委员会代表工作委员会" "将具体意见一并交有关机关、组织再行研究办理"
theorem rule_c744bcdb48a6_26 (f : Key → Fact) :
    evaluate check_c744bcdb48a6_26 f = .opposed ↔ Opposed check_c744bcdb48a6_26 f :=
  opposed_iff _ _
example : probes check_c744bcdb48a6_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第三十五条（节选）　有关机关、组织应当认真研究办理代表建议、批评和意见，并自交办之日起三个月内答复。
并列义务
-/
def check_0c0e9e376f6f_35 : Clause := .both "有关机关、组织" "认真研究办理代表建议、批评和意见" "自交办之日起三个月内答复"
theorem rule_0c0e9e376f6f_35 (f : Key → Fact) :
    evaluate check_0c0e9e376f6f_35 f = .opposed ↔ Opposed check_0c0e9e376f6f_35 f :=
  opposed_iff _ _
example : probes check_0c0e9e376f6f_35 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第五十四条（节选）　在专门委员会会议上答复的，有关的专门委员会应当将答复质询案的情况向主席团报告。
条件义务
-/
def check_0c0e9e376f6f_54 : Clause := .duty "在专门委员会会议上答复的" "有关的专门委员会" "将答复质询案的情况向主席团报告"
theorem rule_0c0e9e376f6f_54 (f : Key → Fact) :
    evaluate check_0c0e9e376f6f_54 f = .opposed ↔ Opposed check_0c0e9e376f6f_54 f :=
  opposed_iff _ _
example : probes check_0c0e9e376f6f_54 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e768578017e7687758400de
原文节选
第五十七条（节选）　提供材料的公民要求调查委员会对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_0c0e9e376f6f_57 : Clause := .duty "提供材料的公民要求调查委员会对材料来源保密的" "调查委员会" "予以保密"
theorem rule_0c0e9e376f6f_57 (f : Key → Fact) :
    evaluate check_0c0e9e376f6f_57 f = .opposed ↔ Opposed check_0c0e9e376f6f_57 f :=
  opposed_iff _ _
example : probes check_0c0e9e376f6f_57 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市人民防空条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dd4aa4e42
原文节选
第十八条（节选）　人民防空工程竣工经验收合格的，建设单位应当向人民防空主管部门备案。
条件义务
-/
def check_233cc09763ac_18 : Clause := .duty "人民防空工程竣工经验收合格的" "建设单位" "向人民防空主管部门备案"
theorem rule_233cc09763ac_18 (f : Key → Fact) :
    evaluate check_233cc09763ac_18 f = .opposed ↔ Opposed check_233cc09763ac_18 f :=
  opposed_iff _ _
example : probes check_233cc09763ac_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第六十六条（节选）　有关政府部门接到举报投诉的，应当及时调查处理。
条件义务
-/
def check_00d0640f5c72_66 : Clause := .duty "有关政府部门接到举报投诉的" "" "及时调查处理"
theorem rule_00d0640f5c72_66 (f : Key → Fact) :
    evaluate check_00d0640f5c72_66 f = .opposed ↔ Opposed check_00d0640f5c72_66 f :=
  opposed_iff _ _
example : probes check_00d0640f5c72_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b49e40ac64ed
原文节选
第六十九条（节选）　发现同一检查内容的检查标准不一致的，市场监督管理部门、司法行政部门应当组织有关政府部门及时调整一致。
条件义务
-/
def check_00d0640f5c72_69 : Clause := .duty "发现同一检查内容的检查标准不一致的" "市场监督管理部门、司法行政部门" "组织有关政府部门及时调整一致"
theorem rule_00d0640f5c72_69 (f : Key → Fact) :
    evaluate check_00d0640f5c72_69 f = .opposed ↔ Opposed check_00d0640f5c72_69 f :=
  opposed_iff _ _
example : probes check_00d0640f5c72_69 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第二十一条（节选）　出租人应当如实提供有关情况，并配合查看住房。
并列义务
-/
def check_22d355d9b812_21 : Clause := .both "出租人" "如实提供有关情况" "配合查看住房"
theorem rule_22d355d9b812_21 (f : Key → Fact) :
    evaluate check_22d355d9b812_21 f = .opposed ↔ Opposed check_22d355d9b812_21 f :=
  opposed_iff _ _
example : probes check_22d355d9b812_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市体育设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019f6e20eb4217bf
原文节选
第六条（节选）　利用体育设施进行体育项目经营活动的，应当遵守有关法律和本市的有关规定。
条件义务
-/
def check_4ef847ad2add_6 : Clause := .duty "利用体育设施进行体育项目经营活动的" "" "遵守有关法律和本市的有关规定"
theorem rule_4ef847ad2add_6 (f : Key → Fact) :
    evaluate check_4ef847ad2add_6 f = .opposed ↔ Opposed check_4ef847ad2add_6 f :=
  opposed_iff _ _
example : probes check_4ef847ad2add_6 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第三十一条（节选）　拥有自主知识产权、自主品牌的中小企业参加国内外相关展览展销会以及新产品和新技术推介活动的，市、区中小企业工作主管部门和有关部门应当给予支持。
条件义务
-/
def check_6c2c6488da41_31 : Clause := .duty "拥有自主知识产权、自主品牌的中小企业参加国内外相关展览展销会以及新产品和新技术推介活动的" "市、区中小企业工作主管部门和有关部门" "给予支持"
theorem rule_6c2c6488da41_31 (f : Key → Fact) :
    evaluate check_6c2c6488da41_31 f = .opposed ↔ Opposed check_6c2c6488da41_31 f :=
  opposed_iff _ _
example : probes check_6c2c6488da41_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857a30dbe74ea
原文节选
第五十一条（节选）　市经济信息化部门应当会同市有关部门和区人民政府编制中小企业年度发展报告，并向社会公布。
并列义务
-/
def check_6c2c6488da41_51 : Clause := .both "市经济信息化部门" "会同市有关部门和区人民政府编制中小企业年度发展报告" "向社会公布"
theorem rule_6c2c6488da41_51 (f : Key → Fact) :
    evaluate check_6c2c6488da41_51 f = .opposed ↔ Opposed check_6c2c6488da41_51 f :=
  opposed_iff _ _
example : probes check_6c2c6488da41_51 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市保守国家秘密条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964c30df95172
原文节选
第二十六条（节选）　市保密行政管理部门应当对主办单位制定专项保密工作方案给予必要的指导，并监督实施。
并列义务
-/
def check_b82d056c48b1_26 : Clause := .both "市保密行政管理部门" "对主办单位制定专项保密工作方案给予必要的指导" "监督实施"
theorem rule_b82d056c48b1_26 (f : Key → Fact) :
    evaluate check_b82d056c48b1_26 f = .opposed ↔ Opposed check_b82d056c48b1_26 f :=
  opposed_iff _ _
example : probes check_b82d056c48b1_26 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第二十条（节选）　信访人要求对公示内容予以说明、解释的，信访工作机构应当予以说明、解释。
条件义务
-/
def check_dc11849470fc_20 : Clause := .duty "信访人要求对公示内容予以说明、解释的" "信访工作机构" "予以说明、解释"
theorem rule_dc11849470fc_20 (f : Key → Fact) :
    evaluate check_dc11849470fc_20 f = .opposed ↔ Opposed check_dc11849470fc_20 f :=
  opposed_iff _ _
example : probes check_dc11849470fc_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第二十四条（节选）　信访人采用口头形式提出信访请求的，有关国家机关应当如实记录。
条件义务
-/
def check_dc11849470fc_24 : Clause := .duty "信访人采用口头形式提出信访请求的" "有关国家机关" "如实记录"
theorem rule_dc11849470fc_24 (f : Key → Fact) :
    evaluate check_dc11849470fc_24 f = .opposed ↔ Opposed check_dc11849470fc_24 f :=
  opposed_iff _ _
example : probes check_dc11849470fc_24 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第二十六条（节选）　信访人要求采用书面形式告知、答复的，应当采用书信、传真、电子邮件或者走访形式提出信访请求。
条件义务
-/
def check_dc11849470fc_26 : Clause := .duty "信访人要求采用书面形式告知、答复的" "" "采用书信、传真、电子邮件或者走访形式提出信访请求"
theorem rule_dc11849470fc_26 (f : Key → Fact) :
    evaluate check_dc11849470fc_26 f = .opposed ↔ Opposed check_dc11849470fc_26 f :=
  opposed_iff _ _
example : probes check_dc11849470fc_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第二十八条（节选）　因身体障碍不能正常表述本人意愿者提出信访请求的，应当委托他人代为提出。
条件义务
-/
def check_dc11849470fc_28 : Clause := .duty "因身体障碍不能正常表述本人意愿者提出信访请求的" "" "委托他人代为提出"
theorem rule_dc11849470fc_28 (f : Key → Fact) :
    evaluate check_dc11849470fc_28 f = .opposed ↔ Opposed check_dc11849470fc_28 f :=
  opposed_iff _ _
example : probes check_dc11849470fc_28 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第六十条（节选）　信访人严重扰乱公共秩序、妨害公共安全的，公安机关应当依法、及时采取必要的现场处置措施。
条件义务
-/
def check_dc11849470fc_60 : Clause := .duty "信访人严重扰乱公共秩序、妨害公共安全的" "公安机关" "依法、及时采取必要的现场处置措施"
theorem rule_dc11849470fc_60 (f : Key → Fact) :
    evaluate check_dc11849470fc_60 f = .opposed ↔ Opposed check_dc11849470fc_60 f :=
  opposed_iff _ _
example : probes check_dc11849470fc_60 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第十七条（节选）　经批准的公园设计方案确需调整的，应当报原审批机关批准。
条件义务
-/
def check_ddf273c16e37_17 : Clause := .duty "经批准的公园设计方案确需调整的" "" "报原审批机关批准"
theorem rule_ddf273c16e37_17 (f : Key → Fact) :
    evaluate check_ddf273c16e37_17 f = .opposed ↔ Opposed check_ddf273c16e37_17 f :=
  opposed_iff _ _
example : probes check_ddf273c16e37_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第二十一条（节选）　不符合规定设置的，应当改建。
条件义务
-/
def check_ddf273c16e37_21 : Clause := .duty "不符合规定设置的" "" "改建"
theorem rule_ddf273c16e37_21 (f : Key → Fact) :
    evaluate check_ddf273c16e37_21 f = .opposed ↔ Opposed check_ddf273c16e37_21 f :=
  opposed_iff _ _
example : probes check_ddf273c16e37_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第二十二条（节选）　对已建的，应当逐步拆除。
条件义务
-/
def check_ddf273c16e37_22 : Clause := .duty "对已建的" "" "逐步拆除"
theorem rule_ddf273c16e37_22 (f : Key → Fact) :
    evaluate check_ddf273c16e37_22 f = .opposed ↔ Opposed check_ddf273c16e37_22 f :=
  opposed_iff _ _
example : probes check_ddf273c16e37_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第二十五条（节选）　市政公用工程涉及公园用地的，应当采取避让措施。
条件义务
-/
def check_ddf273c16e37_25 : Clause := .duty "市政公用工程涉及公园用地的" "" "采取避让措施"
theorem rule_ddf273c16e37_25 (f : Key → Fact) :
    evaluate check_ddf273c16e37_25 f = .opposed ↔ Opposed check_ddf273c16e37_25 f :=
  opposed_iff _ _
example : probes check_ddf273c16e37_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第三十五条（节选）　因故不能开放的，应当提前公示。
条件义务
-/
def check_ddf273c16e37_35 : Clause := .duty "因故不能开放的" "" "提前公示"
theorem rule_ddf273c16e37_35 (f : Key → Fact) :
    evaluate check_ddf273c16e37_35 f = .opposed ↔ Opposed check_ddf273c16e37_35 f :=
  opposed_iff _ _
example : probes check_ddf273c16e37_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第三十八条（节选）　损坏、丢失的，应当及时更换或者补设。
条件义务
-/
def check_ddf273c16e37_38 : Clause := .duty "损坏、丢失的" "" "及时更换或者补设"
theorem rule_ddf273c16e37_38 (f : Key → Fact) :
    evaluate check_ddf273c16e37_38 f = .opposed ↔ Opposed check_ddf273c16e37_38 f :=
  opposed_iff _ _
example : probes check_ddf273c16e37_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第四十四条（节选）　对公园树木、草坪、设施造成损坏的，应当赔偿。
条件义务
-/
def check_ddf273c16e37_44 : Clause := .duty "对公园树木、草坪、设施造成损坏的" "" "赔偿"
theorem rule_ddf273c16e37_44 (f : Key → Fact) :
    evaluate check_ddf273c16e37_44 f = .opposed ↔ Opposed check_ddf273c16e37_44 f :=
  opposed_iff _ _
example : probes check_ddf273c16e37_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市公园条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee51e95a06ef
原文节选
第四十九条（节选）　对发生地震等重大灾害需要进入公园避灾避险的，公园管理机构应当及时开放已经划定的避难场所。
条件义务
-/
def check_ddf273c16e37_49 : Clause := .duty "对发生地震等重大灾害需要进入公园避灾避险的" "公园管理机构" "及时开放已经划定的避难场所"
theorem rule_ddf273c16e37_49 (f : Key → Fact) :
    evaluate check_ddf273c16e37_49 f = .opposed ↔ Opposed check_ddf273c16e37_49 f :=
  opposed_iff _ _
example : probes check_ddf273c16e37_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第十一条（节选）　公路建设项目实行代建制的，应当通过招标方式选择代建单位并依法签订合同。
条件义务
-/
def check_45c91a7b44e6_11 : Clause := .duty "公路建设项目实行代建制的" "" "通过招标方式选择代建单位并依法签订合同"
theorem rule_45c91a7b44e6_11 (f : Key → Fact) :
    evaluate check_45c91a7b44e6_11 f = .opposed ↔ Opposed check_45c91a7b44e6_11 f :=
  opposed_iff _ _
example : probes check_45c91a7b44e6_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第十二条（节选）　未经验收或者验收不合格的，不得交付使用。
条件禁止
-/
def check_45c91a7b44e6_12 : Clause := .ban "未经验收或者验收不合格的" "" "交付使用"
theorem rule_45c91a7b44e6_12 (f : Key → Fact) :
    evaluate check_45c91a7b44e6_12 f = .opposed ↔ Opposed check_45c91a7b44e6_12 f :=
  opposed_iff _ _
example : probes check_45c91a7b44e6_12 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第二十一条（节选）　对因井盖等设施缺损、移位、下沉等影响公路通行安全的，产权单位应当及时补缺或者修复。
条件义务
-/
def check_45c91a7b44e6_21 : Clause := .duty "对因井盖等设施缺损、移位、下沉等影响公路通行安全的" "产权单位" "及时补缺或者修复"
theorem rule_45c91a7b44e6_21 (f : Key → Fact) :
    evaluate check_45c91a7b44e6_21 f = .opposed ↔ Opposed check_45c91a7b44e6_21 f :=
  opposed_iff _ _
example : probes check_45c91a7b44e6_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第四十一条（节选）　经批准设置的收费站确需进行调整的，应当重新办理审查批准手续。
条件义务
-/
def check_45c91a7b44e6_41 : Clause := .duty "经批准设置的收费站确需进行调整的" "" "重新办理审查批准手续"
theorem rule_45c91a7b44e6_41 (f : Key → Fact) :
    evaluate check_45c91a7b44e6_41 f = .opposed ↔ Opposed check_45c91a7b44e6_41 f :=
  opposed_iff _ _
example : probes check_45c91a7b44e6_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第四十九条（节选）　已建成的乡道、村道达不到四级标准的，应当逐步提级改造。
条件义务
-/
def check_45c91a7b44e6_49 : Clause := .duty "已建成的乡道、村道达不到四级标准的" "" "逐步提级改造"
theorem rule_45c91a7b44e6_49 (f : Key → Fact) :
    evaluate check_45c91a7b44e6_49 f = .opposed ↔ Opposed check_45c91a7b44e6_49 f :=
  opposed_iff _ _
example : probes check_45c91a7b44e6_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第五十六条（节选）　损坏严重难以及时修复的，所在地区、县人民政府应当及时组织抢修。
条件义务
-/
def check_45c91a7b44e6_56 : Clause := .duty "损坏严重难以及时修复的" "所在地区、县人民政府" "及时组织抢修"
theorem rule_45c91a7b44e6_56 (f : Key → Fact) :
    evaluate check_45c91a7b44e6_56 f = .opposed ↔ Opposed check_45c91a7b44e6_56 f :=
  opposed_iff _ _
example : probes check_45c91a7b44e6_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875b92d339b
原文节选
第五十七条（节选）　公路建设、养护和经营管理单位应当积极配合，并采取相应的应急处置措施。
并列义务
-/
def check_45c91a7b44e6_57 : Clause := .both "公路建设、养护和经营管理单位" "积极配合" "采取相应的应急处置措施"
theorem rule_45c91a7b44e6_57 (f : Key → Fact) :
    evaluate check_45c91a7b44e6_57 f = .opposed ↔ Opposed check_45c91a7b44e6_57 f :=
  opposed_iff _ _
example : probes check_45c91a7b44e6_57 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市养犬管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f5b084fc1
原文节选
第十条（节选）　国家级文物保护单位、危险物品存放单位等因特殊工作需要养犬的，必须到单位所在地公安机关办理养犬登记。
条件义务
-/
def check_c6ae6edc5ea8_10 : Clause := .duty "国家级文物保护单位、危险物品存放单位等因特殊工作需要养犬的" "" "到单位所在地公安机关办理养犬登记"
theorem rule_c6ae6edc5ea8_10 (f : Key → Fact) :
    evaluate check_c6ae6edc5ea8_10 f = .opposed ↔ Opposed check_c6ae6edc5ea8_10 f :=
  opposed_iff _ _
example : probes check_c6ae6edc5ea8_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第二十五条（节选）　提供全日集中住宿和照料护理服务的，应当遵守养老机构管理的相关规定。
条件义务
-/
def check_a5d1e412c3da_25 : Clause := .duty "提供全日集中住宿和照料护理服务的" "" "遵守养老机构管理的相关规定"
theorem rule_a5d1e412c3da_25 (f : Key → Fact) :
    evaluate check_a5d1e412c3da_25 f = .opposed ↔ Opposed check_a5d1e412c3da_25 f :=
  opposed_iff _ _
example : probes check_a5d1e412c3da_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c9de668027e6e
原文节选
第五十一条（节选）　面向老年人推广应用智能化信息服务的，应当采取符合老年人需求特点的服务方式。
条件义务
-/
def check_a5d1e412c3da_51 : Clause := .duty "面向老年人推广应用智能化信息服务的" "" "采取符合老年人需求特点的服务方式"
theorem rule_a5d1e412c3da_51 (f : Key → Fact) :
    evaluate check_a5d1e412c3da_51 f = .opposed ↔ Opposed check_a5d1e412c3da_51 f :=
  opposed_iff _ _
example : probes check_a5d1e412c3da_51 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市农业机械化促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01978c3c8653433b
原文节选
第十七条（节选）　从事农业机械维修经营的，应当依法办理登记手续。
条件义务
-/
def check_7a1870422274_17 : Clause := .duty "从事农业机械维修经营的" "" "依法办理登记手续"
theorem rule_7a1870422274_17 (f : Key → Fact) :
    evaluate check_7a1870422274_17 f = .opposed ↔ Opposed check_7a1870422274_17 f :=
  opposed_iff _ _
example : probes check_7a1870422274_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市农村股份合作企业暂行条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7fe3416f7
原文节选
第十六条（节选）　以实物、工业产权、非专利技术和土地使用权作价入股的，必须由具有资产评估资格的机构进行资产评估。
条件义务
-/
def check_60370634f57d_16 : Clause := .duty "以实物、工业产权、非专利技术和土地使用权作价入股的" "" "由具有资产评估资格的机构进行资产评估"
theorem rule_60370634f57d_16 (f : Key → Fact) :
    evaluate check_60370634f57d_16 f = .opposed ↔ Opposed check_60370634f57d_16 f :=
  opposed_iff _ _
example : probes check_60370634f57d_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128747d013265
原文节选
第三十一条（节选）　损坏集体资产的，应当恢复原状或者折价赔偿。
条件义务
-/
def check_e89f1cef2b5d_31 : Clause := .duty "损坏集体资产的" "" "恢复原状或者折价赔偿"
theorem rule_e89f1cef2b5d_31 (f : Key → Fact) :
    evaluate check_e89f1cef2b5d_31 f = .opposed ↔ Opposed check_e89f1cef2b5d_31 f :=
  opposed_iff _ _
example : probes check_e89f1cef2b5d_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第二十六条（节选）　常务委员会决定提请市人民代表大会会议审议法规案的，应当在会议举行的一个月前将法规草案发给代表。
条件义务
-/
def check_8d2ac0144783_26 : Clause := .duty "常务委员会决定提请市人民代表大会会议审议法规案的" "" "在会议举行的一个月前将法规草案发给代表"
theorem rule_8d2ac0144783_26 (f : Key → Fact) :
    evaluate check_8d2ac0144783_26 f = .opposed ↔ Opposed check_8d2ac0144783_26 f :=
  opposed_iff _ _
example : probes check_8d2ac0144783_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第三十六条（节选）　不列入常务委员会会议议程的，应当向常务委员会会议报告或者向提案人说明。
条件义务
-/
def check_8d2ac0144783_36 : Clause := .duty "不列入常务委员会会议议程的" "" "向常务委员会会议报告或者向提案人说明"
theorem rule_8d2ac0144783_36 (f : Key → Fact) :
    evaluate check_8d2ac0144783_36 f = .opposed ↔ Opposed check_8d2ac0144783_36 f :=
  opposed_iff _ _
example : probes check_8d2ac0144783_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第四十六条（节选）　列入常务委员会会议议程的法规案由市人民政府提出的，市人民政府应当由副市长或者委托的法制工作机构的负责人向常务委员会作说明。
条件义务
-/
def check_8d2ac0144783_46 : Clause := .duty "列入常务委员会会议议程的法规案由市人民政府提出的" "市人民政府" "由副市长或者委托的法制工作机构的负责人向常务委员会作说明"
theorem rule_8d2ac0144783_46 (f : Key → Fact) :
    evaluate check_8d2ac0144783_46 f = .opposed ↔ Opposed check_8d2ac0144783_46 f :=
  opposed_iff _ _
example : probes check_8d2ac0144783_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第五十条（节选）　不提请常务委员会会议审议的，应当向常务委员会会议报告并向提案人说明。
条件义务
-/
def check_8d2ac0144783_50 : Clause := .duty "不提请常务委员会会议审议的" "" "向常务委员会会议报告并向提案人说明"
theorem rule_8d2ac0144783_50 (f : Key → Fact) :
    evaluate check_8d2ac0144783_50 f = .opposed ↔ Opposed check_8d2ac0144783_50 f :=
  opposed_iff _ _
example : probes check_8d2ac0144783_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第六十六条（节选）　地方性法规明确要求有关机关对专门事项作出配套的具体规定的，有关机关应当自法规施行之日起一年内作出规定。
条件义务
-/
def check_8d2ac0144783_66 : Clause := .duty "地方性法规明确要求有关机关对专门事项作出配套的具体规定的" "有关机关" "自法规施行之日起一年内作出规定"
theorem rule_8d2ac0144783_66 (f : Key → Fact) :
    evaluate check_8d2ac0144783_66 f = .opposed ↔ Opposed check_8d2ac0144783_66 f :=
  opposed_iff _ _
example : probes check_8d2ac0144783_66 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a15bb71a75ea0
原文节选
第七十五条（节选）　规章实施满两年需要继续实施规章所规定的行政措施的，市人民政府应当提请市人民代表大会或者其常务委员会制定地方性法规。
条件义务
-/
def check_8d2ac0144783_75 : Clause := .duty "规章实施满两年需要继续实施规章所规定的行政措施的" "市人民政府" "提请市人民代表大会或者其常务委员会制定地方性法规"
theorem rule_8d2ac0144783_75 (f : Key → Fact) :
    evaluate check_8d2ac0144783_75 f = .opposed ↔ Opposed check_8d2ac0144783_75 f :=
  opposed_iff _ _
example : probes check_8d2ac0144783_75 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第十一条（节选）　选举委员会的主任、副主任和委员为代表候选人的，应当辞去选举委员会的职务。
条件义务
-/
def check_ca5e1d356da0_11 : Clause := .duty "选举委员会的主任、副主任和委员为代表候选人的" "" "辞去选举委员会的职务"
theorem rule_ca5e1d356da0_11 (f : Key → Fact) :
    evaluate check_ca5e1d356da0_11 f = .opposed ↔ Opposed check_ca5e1d356da0_11 f :=
  opposed_iff _ _
example : probes check_ca5e1d356da0_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第三十八条（节选）　提供的基本情况不实的，选举委员会应当向选民通报。
条件义务
-/
def check_ca5e1d356da0_38 : Clause := .duty "提供的基本情况不实的" "选举委员会" "向选民通报"
theorem rule_ca5e1d356da0_38 (f : Key → Fact) :
    evaluate check_ca5e1d356da0_38 f = .opposed ↔ Opposed check_ca5e1d356da0_38 f :=
  opposed_iff _ _
example : probes check_ca5e1d356da0_38 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第十八条（节选）　转移危险废物的，转出和接收单位应当遵守国家危险废物转移联单制度和运输管理要求。
条件义务
-/
def check_e7a45bffd17e_18 : Clause := .duty "转移危险废物的" "转出和接收单位" "遵守国家危险废物转移联单制度和运输管理要求"
theorem rule_e7a45bffd17e_18 (f : Key → Fact) :
    evaluate check_e7a45bffd17e_18 f = .opposed ↔ Opposed check_e7a45bffd17e_18 f :=
  opposed_iff _ _
example : probes check_e7a45bffd17e_18 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市危险废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172e55ed1d51955
原文节选
第十九条（节选）　在本市行政区域内跨区转移危险废物的，移出单位应当向移出地的区生态环境主管部门申领并填写危险废物转移联单。
条件义务
-/
def check_e7a45bffd17e_19 : Clause := .duty "在本市行政区域内跨区转移危险废物的" "移出单位" "向移出地的区生态环境主管部门申领并填写危险废物转移联单"
theorem rule_e7a45bffd17e_19 (f : Key → Fact) :
    evaluate check_e7a45bffd17e_19 f = .opposed ↔ Opposed check_e7a45bffd17e_19 f :=
  opposed_iff _ _
example : probes check_e7a45bffd17e_19 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第十一条（节选）　法人或者其他组织申请从事司法鉴定业务的，应当向市司法行政部门提出申请。
条件义务
-/
def check_366595abd7c7_11 : Clause := .duty "法人或者其他组织申请从事司法鉴定业务的" "" "向市司法行政部门提出申请"
theorem rule_366595abd7c7_11 (f : Key → Fact) :
    evaluate check_366595abd7c7_11 f = .opposed ↔ Opposed check_366595abd7c7_11 f :=
  opposed_iff _ _
example : probes check_366595abd7c7_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第十二条（节选）　个人申请从事司法鉴定业务的，应当通过拟执业机构向市司法行政部门提出申请。
条件义务
-/
def check_366595abd7c7_12 : Clause := .duty "个人申请从事司法鉴定业务的" "" "通过拟执业机构向市司法行政部门提出申请"
theorem rule_366595abd7c7_12 (f : Key → Fact) :
    evaluate check_366595abd7c7_12 f = .opposed ↔ Opposed check_366595abd7c7_12 f :=
  opposed_iff _ _
example : probes check_366595abd7c7_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857988174748d
原文节选
第十七条（节选）　当事人或者其他人员采用侮辱、殴打、恐吓、损毁财物等方式破坏司法鉴定机构正常工作秩序违反治安管理规定的，公安机关应当依法处理。
条件义务
-/
def check_366595abd7c7_17 : Clause := .duty "当事人或者其他人员采用侮辱、殴打、恐吓、损毁财物等方式破坏司法鉴定机构正常工作秩序违反治安管理规定的" "公安机关" "依法处理"
theorem rule_366595abd7c7_17 (f : Key → Fact) :
    evaluate check_366595abd7c7_17 f = .opposed ↔ Opposed check_366595abd7c7_17 f :=
  opposed_iff _ _
example : probes check_366595abd7c7_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第二十九条（节选）　规划纲要经中期评估需要调整的，人民政府应当将调整方案提请本级人民代表大会常务委员会审查和批准。
条件义务
-/
def check_40a96db71e92_29 : Clause := .duty "规划纲要经中期评估需要调整的" "人民政府" "将调整方案提请本级人民代表大会常务委员会审查和批准"
theorem rule_40a96db71e92_29 (f : Key → Fact) :
    evaluate check_40a96db71e92_29 f = .opposed ↔ Opposed check_40a96db71e92_29 f :=
  opposed_iff _ _
example : probes check_40a96db71e92_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第八十六条（节选）　提供材料的公民要求对材料来源保密的，调查委员会应当予以保密。
条件义务
-/
def check_40a96db71e92_86 : Clause := .duty "提供材料的公民要求对材料来源保密的" "调查委员会" "予以保密"
theorem rule_40a96db71e92_86 (f : Key → Fact) :
    evaluate check_40a96db71e92_86 f = .opposed ↔ Opposed check_40a96db71e92_86 f :=
  opposed_iff _ _
example : probes check_40a96db71e92_86 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181922891870192795ec52c0fbb
原文节选
第三十五条（节选）　对移送的规范性文件开展审查的，备案审查工作机构应当及时将存在问题的规范性文件的审查结果反馈制定机关和移送机关。
条件义务
-/
def check_7b82e8237dfb_35 : Clause := .duty "对移送的规范性文件开展审查的" "备案审查工作机构" "及时将存在问题的规范性文件的审查结果反馈制定机关和移送机关"
theorem rule_7b82e8237dfb_35 (f : Key → Fact) :
    evaluate check_7b82e8237dfb_35 f = .opposed ↔ Opposed check_7b82e8237dfb_35 f :=
  opposed_iff _ _
example : probes check_7b82e8237dfb_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第二十一条（节选）　利用粪肥制成商品有机肥的，应当符合国家有机肥料标准。
条件义务
-/
def check_d51425112e1d_21 : Clause := .duty "利用粪肥制成商品有机肥的" "" "符合国家有机肥料标准"
theorem rule_d51425112e1d_21 (f : Key → Fact) :
    evaluate check_d51425112e1d_21 f = .opposed ↔ Opposed check_d51425112e1d_21 f :=
  opposed_iff _ _
example : probes check_d51425112e1d_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第三十一条（节选）　未利用地、复垦土地等拟开垦为耕地、果园和其他种植食用农产品农用地的，农业农村、园林绿化部门应当会同生态环境、规划自然资源部门开展土壤污染状况调查。
条件义务
-/
def check_d51425112e1d_31 : Clause := .duty "未利用地、复垦土地等拟开垦为耕地、果园和其他种植食用农产品农用地的" "农业农村、园林绿化部门" "会同生态环境、规划自然资源部门开展土壤污染状况调查"
theorem rule_d51425112e1d_31 (f : Key → Fact) :
    evaluate check_d51425112e1d_31 f = .opposed ↔ Opposed check_d51425112e1d_31 f :=
  opposed_iff _ _
example : probes check_d51425112e1d_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第三十二条（节选）　需要采取种植结构调整、退耕还林还草等风险管控措施的，本市各级人民政府及其有关部门应当给予相应的政策支持。
条件义务
-/
def check_d51425112e1d_32 : Clause := .duty "需要采取种植结构调整、退耕还林还草等风险管控措施的" "本市各级人民政府及其有关部门" "给予相应的政策支持"
theorem rule_d51425112e1d_32 (f : Key → Fact) :
    evaluate check_d51425112e1d_32 f = .opposed ↔ Opposed check_d51425112e1d_32 f :=
  opposed_iff _ _
example : probes check_d51425112e1d_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183ee15cac9236c
原文节选
第四十条（节选）　涉及基坑等危险性较大的工程的，应当严格按照国家和本市安全管理规定执行。
条件义务
-/
def check_d51425112e1d_40 : Clause := .duty "涉及基坑等危险性较大的工程的" "" "严格按照国家和本市安全管理规定执行"
theorem rule_d51425112e1d_40 (f : Key → Fact) :
    evaluate check_d51425112e1d_40 f = .opposed ↔ Opposed check_d51425112e1d_40 f :=
  opposed_iff _ _
example : probes check_d51425112e1d_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第十二条（节选）　对于符合设立条件的，市地方金融监督管理部门应当依法按照程序颁发经营许可证或者其他审批文件。
条件义务
-/
def check_29dd9e4fd8af_12 : Clause := .duty "对于符合设立条件的" "市地方金融监督管理部门" "依法按照程序颁发经营许可证或者其他审批文件"
theorem rule_29dd9e4fd8af_12 (f : Key → Fact) :
    evaluate check_29dd9e4fd8af_12 f = .opposed ↔ Opposed check_29dd9e4fd8af_12 f :=
  opposed_iff _ _
example : probes check_29dd9e4fd8af_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第四十四条（节选）　地方金融监督管理部门和相关部门应当依据监管职责及时处理举报，并对举报人信息严格保密。
并列义务
-/
def check_29dd9e4fd8af_44 : Clause := .both "地方金融监督管理部门和相关部门" "依据监管职责及时处理举报" "对举报人信息严格保密"
theorem rule_29dd9e4fd8af_44 (f : Key → Fact) :
    evaluate check_29dd9e4fd8af_44 f = .opposed ↔ Opposed check_29dd9e4fd8af_44 f :=
  opposed_iff _ _
example : probes check_29dd9e4fd8af_44 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第三十五条（节选）　建设工程沿道路、铁路、轨道交通、河道、绿化带等公共用地安排建设的，建设单位应当按照本市有关规定代征上述公共用地。
条件义务
-/
def check_6265f046b122_35 : Clause := .duty "建设工程沿道路、铁路、轨道交通、河道、绿化带等公共用地安排建设的" "建设单位" "按照本市有关规定代征上述公共用地"
theorem rule_6265f046b122_35 (f : Key → Fact) :
    evaluate check_6265f046b122_35 f = .opposed ↔ Opposed check_6265f046b122_35 f :=
  opposed_iff _ _
example : probes check_6265f046b122_35 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第三十七条（节选）　城乡公共服务设施确需结合规划道路、河道、绿化等公共用地进行安排的，规划自然资源主管部门应当报市人民政府批准。
条件义务
-/
def check_6265f046b122_37 : Clause := .duty "城乡公共服务设施确需结合规划道路、河道、绿化等公共用地进行安排的" "规划自然资源主管部门" "报市人民政府批准"
theorem rule_6265f046b122_37 (f : Key → Fact) :
    evaluate check_6265f046b122_37 f = .opposed ↔ Opposed check_6265f046b122_37 f :=
  opposed_iff _ _
example : probes check_6265f046b122_37 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第四十五条（节选）　规划自然资源主管部门核发规划许可证依据的建设项目批准、核准、备案文件被撤销、撤回、吊销或者土地使用权被收回的，规划自然资源主管部门应当注销相应的规划许可证。
条件义务
-/
def check_6265f046b122_45 : Clause := .duty "规划自然资源主管部门核发规划许可证依据的建设项目批准、核准、备案文件被撤销、撤回、吊销或者土地使用权被收回的" "规划自然资源主管部门" "注销相应的规划许可证"
theorem rule_6265f046b122_45 (f : Key → Fact) :
    evaluate check_6265f046b122_45 f = .opposed ↔ Opposed check_6265f046b122_45 f :=
  opposed_iff _ _
example : probes check_6265f046b122_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第五十条（节选）　控制性详细规划修改涉及总体规划强制性内容的，应当先修改总体规划。
条件义务
-/
def check_6265f046b122_50 : Clause := .duty "控制性详细规划修改涉及总体规划强制性内容的" "" "先修改总体规划"
theorem rule_6265f046b122_50 (f : Key → Fact) :
    evaluate check_6265f046b122_50 f = .opposed ↔ Opposed check_6265f046b122_50 f :=
  opposed_iff _ _
example : probes check_6265f046b122_50 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第六十六条（节选）　以违法建设为经营场所的，有关主管部门不得办理相关证照。
条件禁止
-/
def check_6265f046b122_66 : Clause := .ban "以违法建设为经营场所的" "有关主管部门" "办理相关证照"
theorem rule_6265f046b122_66 (f : Key → Fact) :
    evaluate check_6265f046b122_66 f = .opposed ↔ Opposed check_6265f046b122_66 f :=
  opposed_iff _ _
example : probes check_6265f046b122_66 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第七十四条（节选）　当事人拒不停止建设或者拒不拆除、回填的，执法机关应当依法立即强制拆除、回填。
条件义务
-/
def check_6265f046b122_74 : Clause := .duty "当事人拒不停止建设或者拒不拆除、回填的" "执法机关" "依法立即强制拆除、回填"
theorem rule_6265f046b122_74 (f : Key → Fact) :
    evaluate check_6265f046b122_74 f = .opposed ↔ Opposed check_6265f046b122_74 f :=
  opposed_iff _ _
example : probes check_6265f046b122_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第三十条（节选）　因政策调整损害特许经营者预期利益的，政府应当给予相应补偿。
条件义务
-/
def check_fa34ceb6e8d4_30 : Clause := .duty "因政策调整损害特许经营者预期利益的" "政府" "给予相应补偿"
theorem rule_fa34ceb6e8d4_30 (f : Key → Fact) :
    evaluate check_fa34ceb6e8d4_30 f = .opposed ↔ Opposed check_fa34ceb6e8d4_30 f :=
  opposed_iff _ _
example : probes check_fa34ceb6e8d4_30 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市城市基础设施特许经营条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280470ef4610
原文节选
第三十一条（节选）　一方认为需要变更或者解除协议的，应当与另一方进行协商。
条件义务
-/
def check_fa34ceb6e8d4_31 : Clause := .duty "一方认为需要变更或者解除协议的" "" "与另一方进行协商"
theorem rule_fa34ceb6e8d4_31 (f : Key → Fact) :
    evaluate check_fa34ceb6e8d4_31 f = .opposed ↔ Opposed check_fa34ceb6e8d4_31 f :=
  opposed_iff _ _
example : probes check_fa34ceb6e8d4_31 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第十五条（节选）　涉及历史文化资源的，应当开展历史文化资源调查评估。
条件义务
-/
def check_491eeed24ef3_15 : Clause := .duty "涉及历史文化资源的" "" "开展历史文化资源调查评估"
theorem rule_491eeed24ef3_15 (f : Key → Fact) :
    evaluate check_491eeed24ef3_15 f = .opposed ↔ Opposed check_491eeed24ef3_15 f :=
  opposed_iff _ _
example : probes check_491eeed24ef3_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第二十九条（节选）　对相邻权利人造成损失的，应当依法给予补偿或者赔偿。
条件义务
-/
def check_491eeed24ef3_29 : Clause := .duty "对相邻权利人造成损失的" "" "依法给予补偿或者赔偿"
theorem rule_491eeed24ef3_29 (f : Key → Fact) :
    evaluate check_491eeed24ef3_29 f = .opposed ↔ Opposed check_491eeed24ef3_29 f :=
  opposed_iff _ _
example : probes check_491eeed24ef3_29 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第三十二条（节选）　老旧住宅楼房加装电梯的，应当依法由业主表决确定。
条件义务
-/
def check_491eeed24ef3_32 : Clause := .duty "老旧住宅楼房加装电梯的" "" "依法由业主表决确定"
theorem rule_491eeed24ef3_32 (f : Key → Fact) :
    evaluate check_491eeed24ef3_32 f = .opposed ↔ Opposed check_491eeed24ef3_32 f :=
  opposed_iff _ _
example : probes check_491eeed24ef3_32 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第三十六条（节选）　城市更新项目涉及利用集体土地建设配套公共服务设施、道路和市政设施的，应当随同项目一并研究。
条件义务
-/
def check_491eeed24ef3_36 : Clause := .duty "城市更新项目涉及利用集体土地建设配套公共服务设施、道路和市政设施的" "" "随同项目一并研究"
theorem rule_491eeed24ef3_36 (f : Key → Fact) :
    evaluate check_491eeed24ef3_36 f = .opposed ↔ Opposed check_491eeed24ef3_36 f :=
  opposed_iff _ _
example : probes check_491eeed24ef3_36 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018624c3dad042bf
原文节选
第四十六条（节选）　利用更新改造空间按照实施方案从事经营活动的，有关部门应当办理经营许可。
条件义务
-/
def check_491eeed24ef3_46 : Clause := .duty "利用更新改造空间按照实施方案从事经营活动的" "有关部门" "办理经营许可"
theorem rule_491eeed24ef3_46 (f : Key → Fact) :
    evaluate check_491eeed24ef3_46 f = .opposed ↔ Opposed check_491eeed24ef3_46 f :=
  opposed_iff _ _
example : probes check_491eeed24ef3_46 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb4019048ed7d6a549d
原文节选
第四十二条（节选）　外国投资者的投资活动违反外商投资准入负面清单规定的，应当依据《中华人民共和国外商投资法》规定承担相应的法律责任。
条件义务
-/
def check_2139762f0f55_42 : Clause := .duty "外国投资者的投资活动违反外商投资准入负面清单规定的" "" "依据《中华人民共和国外商投资法》规定承担相应的法律责任"
theorem rule_2139762f0f55_42 (f : Key → Fact) :
    evaluate check_2139762f0f55_42 f = .opposed ↔ Opposed check_2139762f0f55_42 f :=
  opposed_iff _ _
example : probes check_2139762f0f55_42 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第十二条（节选）　承担大型活动安全服务的保安服务公司应当按照相关标准提供规范的服务，并按照保安服务合同的规定履行大型活动安全服务职责。
并列义务
-/
def check_6975d7e377d9_12 : Clause := .both "承担大型活动安全服务的保安服务公司" "按照相关标准提供规范的服务" "按照保安服务合同的规定履行大型活动安全服务职责"
theorem rule_6975d7e377d9_12 (f : Key → Fact) :
    evaluate check_6975d7e377d9_12 f = .opposed ↔ Opposed check_6975d7e377d9_12 f :=
  opposed_iff _ _
example : probes check_6975d7e377d9_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第十八条（节选）　市环境保护行政主管部门及有关部门应当向社会公布因违反大气污染防治相关法律法规而受到相应处罚的企业及其负责人名单，并录入企业信用系统。
并列义务
-/
def check_070b03337fb1_18 : Clause := .both "市环境保护行政主管部门及有关部门" "向社会公布因违反大气污染防治相关法律法规而受到相应处罚的企业及其负责人名单" "录入企业信用系统"
theorem rule_070b03337fb1_18 (f : Key → Fact) :
    evaluate check_070b03337fb1_18 f = .opposed ↔ Opposed check_070b03337fb1_18 f :=
  opposed_iff _ _
example : probes check_070b03337fb1_18 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第二十五条（节选）　市、区人民政府应当每年向本级人民代表大会报告本行政区域的大气环境质量目标和大气污染防治规划的完成情况，并向社会公布。
并列义务
-/
def check_070b03337fb1_25 : Clause := .both "市、区人民政府" "每年向本级人民代表大会报告本行政区域的大气环境质量目标和大气污染防治规划的完成情况" "向社会公布"
theorem rule_070b03337fb1_25 (f : Key → Fact) :
    evaluate check_070b03337fb1_25 f = .opposed ↔ Opposed check_070b03337fb1_25 f :=
  opposed_iff _ _
example : probes check_070b03337fb1_25 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691991019fa13efdc8036b
原文节选
第八十八条（节选）　其他建设工程在施工现场设置砂浆搅拌机的，应当配备降尘防尘装置。
条件义务
-/
def check_070b03337fb1_88 : Clause := .duty "其他建设工程在施工现场设置砂浆搅拌机的" "" "配备降尘防尘装置"
theorem rule_070b03337fb1_88 (f : Key → Fact) :
    evaluate check_070b03337fb1_88 f = .opposed ↔ Opposed check_070b03337fb1_88 f :=
  opposed_iff _ _
example : probes check_070b03337fb1_88 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818190735063019125b7fad62cc2
原文节选
第七条（节选）　市、区人民政府应当根据国民经济和社会发展规划制定安全生产规划，并组织实施。
并列义务
-/
def check_714a6aeecc12_7 : Clause := .both "市、区人民政府" "根据国民经济和社会发展规划制定安全生产规划" "组织实施"
theorem rule_714a6aeecc12_7 (f : Key → Fact) :
    evaluate check_714a6aeecc12_7 f = .opposed ↔ Opposed check_714a6aeecc12_7 f :=
  opposed_iff _ _
example : probes check_714a6aeecc12_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第十七条（节选）　未取得或者已丧失宗教教职人员资格的，不得以宗教教职人员的身份从事活动。
条件禁止
-/
def check_30bb351ee42a_17 : Clause := .ban "未取得或者已丧失宗教教职人员资格的" "" "以宗教教职人员的身份从事活动"
theorem rule_30bb351ee42a_17 (f : Key → Fact) :
    evaluate check_30bb351ee42a_17 f = .opposed ↔ Opposed check_30bb351ee42a_17 f :=
  opposed_iff _ _
example : probes check_30bb351ee42a_17 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a9a35ae017a9ec0b3e21caf
原文节选
第二十条（节选）　宗教团体筹备设立宗教活动场所的，应当向拟设立的宗教活动场所所在地的区宗教事务部门提出申请。
条件义务
-/
def check_30bb351ee42a_20 : Clause := .duty "宗教团体筹备设立宗教活动场所的" "" "向拟设立的宗教活动场所所在地的区宗教事务部门提出申请"
theorem rule_30bb351ee42a_20 (f : Key → Fact) :
    evaluate check_30bb351ee42a_20 f = .opposed ↔ Opposed check_30bb351ee42a_20 f :=
  opposed_iff _ _
example : probes check_30bb351ee42a_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第二十条（节选）　确需改变土地使用性质的，应当经依法批准。
条件义务
-/
def check_92bcc0147d61_20 : Clause := .duty "确需改变土地使用性质的" "" "经依法批准"
theorem rule_92bcc0147d61_20 (f : Key → Fact) :
    evaluate check_92bcc0147d61_20 f = .opposed ↔ Opposed check_92bcc0147d61_20 f :=
  opposed_iff _ _
example : probes check_92bcc0147d61_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc0fb2b22
原文节选
第二十一条（节选）　学校应当接收具有接受普通教育能力的残疾适龄儿童、少年随班就读，并为其学习、康复提供帮助。
并列义务
-/
def check_92bcc0147d61_21 : Clause := .both "学校" "接收具有接受普通教育能力的残疾适龄儿童、少年随班就读" "为其学习、康复提供帮助"
theorem rule_92bcc0147d61_21 (f : Key → Fact) :
    evaluate check_92bcc0147d61_21 f = .opposed ↔ Opposed check_92bcc0147d61_21 f :=
  opposed_iff _ _
example : probes check_92bcc0147d61_21 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第八条（节选）　农民专业合作社的业务范围有属于法律、行政法规或者国务院规定在登记前须经批准的项目的，应当提交有关批准文件。
条件义务
-/
def check_964a54902e2e_8 : Clause := .duty "农民专业合作社的业务范围有属于法律、行政法规或者国务院规定在登记前须经批准的项目的" "" "提交有关批准文件"
theorem rule_964a54902e2e_8 (f : Key → Fact) :
    evaluate check_964a54902e2e_8 f = .opposed ↔ Opposed check_964a54902e2e_8 f :=
  opposed_iff _ _
example : probes check_964a54902e2e_8 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第三十一条（节选）　办理农民专业合作社登记的，登记机关不得收取费用。
条件禁止
-/
def check_964a54902e2e_31 : Clause := .ban "办理农民专业合作社登记的" "登记机关" "收取费用"
theorem rule_964a54902e2e_31 (f : Key → Fact) :
    evaluate check_964a54902e2e_31 f = .opposed ↔ Opposed check_964a54902e2e_31 f :=
  opposed_iff _ _
example : probes check_964a54902e2e_31 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01978c3aeabd19cd
原文节选
第四十五条（节选）　农民专业合作社申请认证无公害农产品、绿色食品、有机食品、原产地标记、地理标志和注册商标的，政府有关部门和相关组织应当给予指导、扶持和帮助。
条件义务
-/
def check_964a54902e2e_45 : Clause := .duty "农民专业合作社申请认证无公害农产品、绿色食品、有机食品、原产地标记、地理标志和注册商标的" "政府有关部门和相关组织" "给予指导、扶持和帮助"
theorem rule_964a54902e2e_45 (f : Key → Fact) :
    evaluate check_964a54902e2e_45 f = .opposed ↔ Opposed check_964a54902e2e_45 f :=
  opposed_iff _ _
example : probes check_964a54902e2e_45 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f
原文节选
第十三条（节选）　动物疫病风险评估结果表明情况紧急、可能引发重大动物疫情的，市农业农村部门应当根据需要实施隔离、紧急免疫接种等临时控制措施。
条件义务
-/
def check_d211d8a36e15_13 : Clause := .duty "动物疫病风险评估结果表明情况紧急、可能引发重大动物疫情的" "市农业农村部门" "根据需要实施隔离、紧急免疫接种等临时控制措施"
theorem rule_d211d8a36e15_13 (f : Key → Fact) :
    evaluate check_d211d8a36e15_13 f = .opposed ↔ Opposed check_d211d8a36e15_13 f :=
  opposed_iff _ _
example : probes check_d211d8a36e15_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501917e7e90a6745f
原文节选
第二十二条（节选）　动物诊疗机构兼营动物用品、动物饲料、动物美容、动物寄养等项目的，应当对兼营区域和动物诊疗区域进行物理隔离、分区管理。
条件义务
-/
def check_d211d8a36e15_22 : Clause := .duty "动物诊疗机构兼营动物用品、动物饲料、动物美容、动物寄养等项目的" "" "对兼营区域和动物诊疗区域进行物理隔离、分区管理"
theorem rule_d211d8a36e15_22 (f : Key → Fact) :
    evaluate check_d211d8a36e15_22 f = .opposed ↔ Opposed check_d211d8a36e15_22 f :=
  opposed_iff _ _
example : probes check_d211d8a36e15_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第十三条（节选）　居民选举委员会成员或者其近亲属被提名为居民委员会成员候选人的，应当退出居民选举委员会。
条件义务
-/
def check_d951e40849cc_13 : Clause := .duty "居民选举委员会成员或者其近亲属被提名为居民委员会成员候选人的" "" "退出居民选举委员会"
theorem rule_d951e40849cc_13 (f : Key → Fact) :
    evaluate check_d951e40849cc_13 f = .opposed ↔ Opposed check_d951e40849cc_13 f :=
  opposed_iff _ _
example : probes check_d951e40849cc_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0570acb60460f
原文节选
第二十二条（节选）　居民委员会主任出缺的，应当及时补选。
条件义务
-/
def check_d951e40849cc_22 : Clause := .duty "居民委员会主任出缺的" "" "及时补选"
theorem rule_d951e40849cc_22 (f : Key → Fact) :
    evaluate check_d951e40849cc_22 f = .opposed ↔ Opposed check_d951e40849cc_22 f :=
  opposed_iff _ _
example : probes check_d951e40849cc_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第二十七条（节选）　农村集体经济组织成员中的妇女结婚、离婚或者丧偶的，任何组织和个人不得侵犯其在集体经济组织收益分配、股权分配、宅基地使用及土地征收或者征用补偿费使用等方面依法享有的权益。
条件禁止
-/
def check_608c67bfe4b5_27 : Clause := .ban "农村集体经济组织成员中的妇女结婚、离婚或者丧偶的" "任何组织和个人" "侵犯其在集体经济组织收益分配、股权分配、宅基地使用及土地征收或者征用补偿费使用等方面依法享有的权益"
theorem rule_608c67bfe4b5_27 (f : Key → Fact) :
    evaluate check_608c67bfe4b5_27 f = .opposed ↔ Opposed check_608c67bfe4b5_27 f :=
  opposed_iff _ _
example : probes check_608c67bfe4b5_27 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286cc53d2b26
原文节选
第三十九条（节选）　公安机关应当将家庭暴力报警纳入出警工作范围，并按照有关规定对家庭暴力求助投诉及时进行处理。
并列义务
-/
def check_608c67bfe4b5_39 : Clause := .both "公安机关" "将家庭暴力报警纳入出警工作范围" "按照有关规定对家庭暴力求助投诉及时进行处理"
theorem rule_608c67bfe4b5_39 (f : Key → Fact) :
    evaluate check_608c67bfe4b5_39 f = .opposed ↔ Opposed check_608c67bfe4b5_39 f :=
  opposed_iff _ _
example : probes check_608c67bfe4b5_39 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d6b19f14317fe
原文节选
第十三条（节选）　劳务派遣单位建立工会的，应当吸纳被派遣劳动者加入工会。
条件义务
-/
def check_b6dee3f2f244_13 : Clause := .duty "劳务派遣单位建立工会的" "" "吸纳被派遣劳动者加入工会"
theorem rule_b6dee3f2f244_13 (f : Key → Fact) :
    evaluate check_b6dee3f2f244_13 f = .opposed ↔ Opposed check_b6dee3f2f244_13 f :=
  opposed_iff _ _
example : probes check_b6dee3f2f244_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第三条（节选）　市和区、县人民政府负责侨务工作的机构应当组织协调有关部门做好保护归侨、侨眷合法权益的工作，并组织开展本行政区域内归侨、侨眷权益保护的法律、法规执行情况的监督、检查。
并列义务
-/
def check_5a30ec14cc75_3 : Clause := .both "市和区、县人民政府负责侨务工作的机构" "组织协调有关部门做好保护归侨、侨眷合法权益的工作" "组织开展本行政区域内归侨、侨眷权益保护的法律、法规执行情况的监督、检查"
theorem rule_5a30ec14cc75_3 (f : Key → Fact) :
    evaluate check_5a30ec14cc75_3 f = .opposed ↔ Opposed check_5a30ec14cc75_3 f :=
  opposed_iff _ _
example : probes check_5a30ec14cc75_3 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e43b52c81
原文节选
第二十一条（节选）　归侨、侨眷确需出境办理上述事宜的，有关单位应当按照出境的规定从速给予批准。
条件义务
-/
def check_5a30ec14cc75_21 : Clause := .duty "归侨、侨眷确需出境办理上述事宜的" "有关单位" "按照出境的规定从速给予批准"
theorem rule_5a30ec14cc75_21 (f : Key → Fact) :
    evaluate check_5a30ec14cc75_21 f = .opposed ↔ Opposed check_5a30ec14cc75_21 f :=
  opposed_iff _ _
example : probes check_5a30ec14cc75_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第十三条（节选）　修缮方案变更的，不可移动文物的管理人、使用人应当报原批准的文物部门重新批准。
条件义务
-/
def check_d7fd767c9e16_13 : Clause := .duty "修缮方案变更的" "不可移动文物的管理人、使用人" "报原批准的文物部门重新批准"
theorem rule_d7fd767c9e16_13 (f : Key → Fact) :
    evaluate check_d7fd767c9e16_13 f = .opposed ↔ Opposed check_d7fd767c9e16_13 f :=
  opposed_iff _ _
example : probes check_d7fd767c9e16_13 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第十五条（节选）　核定为文物保护单位的国有纪念建筑物、古建筑向社会开放的，其管理人、使用人应当保证建筑物的正常开放。
条件义务
-/
def check_d7fd767c9e16_15 : Clause := .duty "核定为文物保护单位的国有纪念建筑物、古建筑向社会开放的" "其管理人、使用人" "保证建筑物的正常开放"
theorem rule_d7fd767c9e16_15 (f : Key → Fact) :
    evaluate check_d7fd767c9e16_15 f = .opposed ↔ Opposed check_d7fd767c9e16_15 f :=
  opposed_iff _ _
example : probes check_d7fd767c9e16_15 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第十六条（节选）　更改活动计划的，应当报原批准的文物部门重新批准。
条件义务
-/
def check_d7fd767c9e16_16 : Clause := .duty "更改活动计划的" "" "报原批准的文物部门重新批准"
theorem rule_d7fd767c9e16_16 (f : Key → Fact) :
    evaluate check_d7fd767c9e16_16 f = .opposed ↔ Opposed check_d7fd767c9e16_16 f :=
  opposed_iff _ _
example : probes check_d7fd767c9e16_16 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a91019f6e248a801cd6
原文节选
第二十六条（节选）　修复、复制、拓印馆藏二级文物和馆藏三级文物的，文物收藏单位应当报市文物部门依法批准。
条件义务
-/
def check_d7fd767c9e16_26 : Clause := .duty "修复、复制、拓印馆藏二级文物和馆藏三级文物的" "文物收藏单位" "报市文物部门依法批准"
theorem rule_d7fd767c9e16_26 (f : Key → Fact) :
    evaluate check_d7fd767c9e16_26 f = .opposed ↔ Opposed check_d7fd767c9e16_26 f :=
  opposed_iff _ _
example : probes check_d7fd767c9e16_26 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第十二条（节选）　村民选举委员会成员或者其近亲属被提名为村民委员会成员候选人的，应当退出村民选举委员会。
条件义务
-/
def check_7a1c3c943ebe_12 : Clause := .duty "村民选举委员会成员或者其近亲属被提名为村民委员会成员候选人的" "" "退出村民选举委员会"
theorem rule_7a1c3c943ebe_12 (f : Key → Fact) :
    evaluate check_7a1c3c943ebe_12 f = .opposed ↔ Opposed check_7a1c3c943ebe_12 f :=
  opposed_iff _ _
example : probes check_7a1c3c943ebe_12 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第二十一条（节选）　村民委员会主任出缺的，应当及时补选。
条件义务
-/
def check_7a1c3c943ebe_21 : Clause := .duty "村民委员会主任出缺的" "" "及时补选"
theorem rule_7a1c3c943ebe_21 (f : Key → Fact) :
    evaluate check_7a1c3c943ebe_21 f = .opposed ↔ Opposed check_7a1c3c943ebe_21 f :=
  opposed_iff _ _
example : probes check_7a1c3c943ebe_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056fcfbda3804
原文节选
第二十七条（节选）　村民委员会不采纳的，应当说明理由。
条件义务
-/
def check_7a1c3c943ebe_27 : Clause := .duty "村民委员会不采纳的" "" "说明理由"
theorem rule_7a1c3c943ebe_27 (f : Key → Fact) :
    evaluate check_7a1c3c943ebe_27 f = .opposed ↔ Opposed check_7a1c3c943ebe_27 f :=
  opposed_iff _ _
example : probes check_7a1c3c943ebe_27 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101648848ad866b96
原文节选
第十七条（节选）　因特殊情况需要变更档案移交期限的，应当经同级档案行政管理部门批准。
条件义务
-/
def check_0a6927abf77a_17 : Clause := .duty "因特殊情况需要变更档案移交期限的" "" "经同级档案行政管理部门批准"
theorem rule_0a6927abf77a_17 (f : Key → Fact) :
    evaluate check_0a6927abf77a_17 f = .opposed ↔ Opposed check_0a6927abf77a_17 f :=
  opposed_iff _ _
example : probes check_0a6927abf77a_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0ab3bfe4291f
原文节选
第二十二条（节选）　建设项目占用林地或者临时使用林地的，应当依法办理审批手续。
条件义务
-/
def check_663cc1b16af1_22 : Clause := .duty "建设项目占用林地或者临时使用林地的" "" "依法办理审批手续"
theorem rule_663cc1b16af1_22 (f : Key → Fact) :
    evaluate check_663cc1b16af1_22 f = .opposed ↔ Opposed check_663cc1b16af1_22 f :=
  opposed_iff _ _
example : probes check_663cc1b16af1_22 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197d46178170e61
原文节选
第十一条（节选）　医学上确需进行胎儿性别鉴定的，应当按照国家有关规定办理。
条件义务
-/
def check_2d953da17fac_11 : Clause := .duty "医学上确需进行胎儿性别鉴定的" "" "按照国家有关规定办理"
theorem rule_2d953da17fac_11 (f : Key → Fact) :
    evaluate check_2d953da17fac_11 f = .opposed ↔ Opposed check_2d953da17fac_11 f :=
  opposed_iff _ _
example : probes check_2d953da17fac_11 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第五条（节选）　市和区、县人民政府应当将民办教育事业纳入国民经济和社会发展规划，并列入教育发展专项规划。
并列义务
-/
def check_637859406bb9_5 : Clause := .both "市和区、县人民政府" "将民办教育事业纳入国民经济和社会发展规划" "列入教育发展专项规划"
theorem rule_637859406bb9_5 (f : Key → Fact) :
    evaluate check_637859406bb9_5 f = .opposed ↔ Opposed check_637859406bb9_5 f :=
  opposed_iff _ _
example : probes check_637859406bb9_5 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f4d014fb3
原文节选
第三十二条（节选）　教育、劳动和社会保障等行政部门应当建立民办学校办学信息公告制度，并将民办学校的基本情况、教育教学质量评估情况、财务审计情况、学校受奖惩情况等定期向社会公布。
并列义务
-/
def check_637859406bb9_32 : Clause := .both "教育、劳动和社会保障等行政部门" "建立民办学校办学信息公告制度" "将民办学校的基本情况、教育教学质量评估情况、财务审计情况、学校受奖惩情况等定期向社会公布"
theorem rule_637859406bb9_32 (f : Key → Fact) :
    evaluate check_637859406bb9_32 f = .opposed ↔ Opposed check_637859406bb9_32 f :=
  opposed_iff _ _
example : probes check_637859406bb9_32 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5b451c07b0
原文节选
第四十一条（节选）　市和区气象主管机构对违反有关气象法律、法规和规章的行为予以行政处罚的，应当及时将有关单位的违法行为信息记入本市企业信用信息系统。
条件义务
-/
def check_de0bb4aa3ade_41 : Clause := .duty "市和区气象主管机构对违反有关气象法律、法规和规章的行为予以行政处罚的" "" "及时将有关单位的违法行为信息记入本市企业信用信息系统"
theorem rule_de0bb4aa3ade_41 (f : Key → Fact) :
    evaluate check_de0bb4aa3ade_41 f = .opposed ↔ Opposed check_de0bb4aa3ade_41 f :=
  opposed_iff _ _
example : probes check_de0bb4aa3ade_41 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第二十一条（节选）　经营者违反本办法第十五条规定的，应当按照消费者购买商品的价款或者接受服务的费用的两倍支付赔偿金。
条件义务
-/
def check_6a7f1ac0321c_21 : Clause := .duty "经营者违反本办法第十五条规定的" "" "按照消费者购买商品的价款或者接受服务的费用的两倍支付赔偿金"
theorem rule_6a7f1ac0321c_21 (f : Key → Fact) :
    evaluate check_6a7f1ac0321c_21 f = .opposed ↔ Opposed check_6a7f1ac0321c_21 f :=
  opposed_iff _ _
example : probes check_6a7f1ac0321c_21 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第十二条（节选）　接到报告的防疫监督机构应当迅速采取措施，并按照国家和本市有关规定上报。
并列义务
-/
def check_a9d6f84a4a88_12 : Clause := .both "接到报告的防疫监督机构" "迅速采取措施" "按照国家和本市有关规定上报"
theorem rule_a9d6f84a4a88_12 (f : Key → Fact) :
    evaluate check_a9d6f84a4a88_12 f = .opposed ↔ Opposed check_a9d6f84a4a88_12 f :=
  opposed_iff _ _
example : probes check_a9d6f84a4a88_12 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286efc9d2d2c
原文节选
第二十五条（节选）　市和区、县渔政监督管理机构对违反有关渔业法律法规的行为予以行政处罚的，应当及时将有关单位的违法行为信息记入本市企业信用信息系统。
条件义务
-/
def check_a9d6f84a4a88_25 : Clause := .duty "市和区、县渔政监督管理机构对违反有关渔业法律法规的行为予以行政处罚的" "" "及时将有关单位的违法行为信息记入本市企业信用信息系统"
theorem rule_a9d6f84a4a88_25 (f : Key → Fact) :
    evaluate check_a9d6f84a4a88_25 f = .opposed ↔ Opposed check_a9d6f84a4a88_25 f :=
  opposed_iff _ _
example : probes check_a9d6f84a4a88_25 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第四条（节选）　市和区、县人民政府应当组织编制应急体系建设规划，并将其纳入国民经济和社会发展规划。
并列义务
-/
def check_c747a087ce4a_4 : Clause := .both "市和区、县人民政府" "组织编制应急体系建设规划" "将其纳入国民经济和社会发展规划"
theorem rule_c747a087ce4a_4 (f : Key → Fact) :
    evaluate check_c747a087ce4a_4 f = .opposed ↔ Opposed check_c747a087ce4a_4 f :=
  opposed_iff _ _
example : probes check_c747a087ce4a_4 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811108e517d
原文节选
第五十六条（节选）　区、县人民政府落实恢复与重建所需的资金、物资和技术保障有困难的，市人民政府应当予以保障。
条件义务
-/
def check_c747a087ce4a_56 : Clause := .duty "区、县人民政府落实恢复与重建所需的资金、物资和技术保障有困难的" "市人民政府" "予以保障"
theorem rule_c747a087ce4a_56 (f : Key → Fact) :
    evaluate check_c747a087ce4a_56 f = .opposed ↔ Opposed check_c747a087ce4a_56 f :=
  opposed_iff _ _
example : probes check_c747a087ce4a_56 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第三十七条（节选）　新建建筑未按照规定安装用热计量装置、室内温度调控装置和供热系统调控装置的，建设单位不得出具竣工验收合格报告。
条件禁止
-/
def check_5f0023bddd78_37 : Clause := .ban "新建建筑未按照规定安装用热计量装置、室内温度调控装置和供热系统调控装置的" "建设单位" "出具竣工验收合格报告"
theorem rule_5f0023bddd78_37 (f : Key → Fact) :
    evaluate check_5f0023bddd78_37 f = .opposed ↔ Opposed check_5f0023bddd78_37 f :=
  opposed_iff _ _
example : probes check_5f0023bddd78_37 =
    (.opposed, .aligned, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国节约能源法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e1d1ce6182e
原文节选
第四十三条（节选）　具备可再生能源利用条件的，应当安装和使用可再生能源利用系统。
条件义务
-/
def check_5f0023bddd78_43 : Clause := .duty "具备可再生能源利用条件的" "" "安装和使用可再生能源利用系统"
theorem rule_5f0023bddd78_43 (f : Key → Fact) :
    evaluate check_5f0023bddd78_43 f = .opposed ↔ Opposed check_5f0023bddd78_43 f :=
  opposed_iff _ _
example : probes check_5f0023bddd78_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第十条（节选）　申请机动车登记的，申请人应当提供真实、合法、有效的证明、凭证。
条件义务
-/
def check_b63be49b9f98_10 : Clause := .duty "申请机动车登记的" "申请人" "提供真实、合法、有效的证明、凭证"
theorem rule_b63be49b9f98_10 (f : Key → Fact) :
    evaluate check_b63be49b9f98_10 f = .opposed ↔ Opposed check_b63be49b9f98_10 f :=
  opposed_iff _ _
example : probes check_b63be49b9f98_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第二十条（节选）　申请非机动车登记的，应当提交车辆所有人身份证明和车辆来历证明。
条件义务
-/
def check_b63be49b9f98_20 : Clause := .duty "申请非机动车登记的" "" "提交车辆所有人身份证明和车辆来历证明"
theorem rule_b63be49b9f98_20 (f : Key → Fact) :
    evaluate check_b63be49b9f98_20 f = .opposed ↔ Opposed check_b63be49b9f98_20 f :=
  opposed_iff _ _
example : probes check_b63be49b9f98_20 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第二十三条（节选）　申请机动车驾驶证的，申请人应当提供真实、合法、有效的证明、凭证。
条件义务
-/
def check_b63be49b9f98_23 : Clause := .duty "申请机动车驾驶证的" "申请人" "提供真实、合法、有效的证明、凭证"
theorem rule_b63be49b9f98_23 (f : Key → Fact) :
    evaluate check_b63be49b9f98_23 f = .opposed ↔ Opposed check_b63be49b9f98_23 f :=
  opposed_iff _ _
example : probes check_b63be49b9f98_23 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第四十四条（节选）　机动车进出或者穿越道路的，应当让在道路上正常行驶的车辆、行人先行。
条件义务
-/
def check_b63be49b9f98_44 : Clause := .duty "机动车进出或者穿越道路的" "" "让在道路上正常行驶的车辆、行人先行"
theorem rule_b63be49b9f98_44 (f : Key → Fact) :
    evaluate check_b63be49b9f98_44 f = .opposed ↔ Opposed check_b63be49b9f98_44 f :=
  opposed_iff _ _
example : probes check_b63be49b9f98_44 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第七十四条（节选）　当事人共同请求公安机关交通管理部门对损害赔偿进行调解的，应当提出书面申请。
条件义务
-/
def check_b63be49b9f98_74 : Clause := .duty "当事人共同请求公安机关交通管理部门对损害赔偿进行调解的" "" "提出书面申请"
theorem rule_b63be49b9f98_74 (f : Key → Fact) :
    evaluate check_b63be49b9f98_74 f = .opposed ↔ Opposed check_b63be49b9f98_74 f :=
  opposed_iff _ _
example : probes check_b63be49b9f98_74 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国防震减灾法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
原文节选
第七条（节选）　市和区县地震工作主管部门应当加强对强震动监测设施建设的监督管理，并对监测设施建设给予技术指导。
并列义务
-/
def check_a031177a6e8e_7 : Clause := .both "市和区县地震工作主管部门" "加强对强震动监测设施建设的监督管理" "对监测设施建设给予技术指导"
theorem rule_a031177a6e8e_7 (f : Key → Fact) :
    evaluate check_a031177a6e8e_7 f = .opposed ↔ Opposed check_a031177a6e8e_7 f :=
  opposed_iff _ _
example : probes check_a031177a6e8e_7 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国防震减灾法》规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fba5b53c93
原文节选
第十六条（节选）　市和区、县人民政府应当扶持、引导农民建设抗震农民住宅，并逐步将农民住宅建设纳入规范化管理。
并列义务
-/
def check_a031177a6e8e_16 : Clause := .both "市和区、县人民政府" "扶持、引导农民建设抗震农民住宅" "逐步将农民住宅建设纳入规范化管理"
theorem rule_a031177a6e8e_16 (f : Key → Fact) :
    evaluate check_a031177a6e8e_16 f = .opposed ↔ Opposed check_a031177a6e8e_16 f :=
  opposed_iff _ _
example : probes check_a031177a6e8e_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《北京市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816e6e4b91016e6e57a5960057
原文节选
第十六条（节选）　举行集会、游行、示威的负责人必须负责维持秩序，并佩戴明显标志。
并列义务
-/
def check_9b2965b41970_16 : Clause := .both "举行集会、游行、示威的负责人" "负责维持秩序" "佩戴明显标志"
theorem rule_9b2965b41970_16 (f : Key → Fact) :
    evaluate check_9b2965b41970_16 f = .opposed ↔ Opposed check_9b2965b41970_16 f :=
  opposed_iff _ _
example : probes check_9b2965b41970_16 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
