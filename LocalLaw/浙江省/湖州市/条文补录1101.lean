import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第十四条（节选）　市、区县人民政府应当引导民宿、农家乐品质升级，培育等级旅游民宿、文化主题民宿，推动实施乡村民宿服务认证，推进民宿多元化、个性化、规模化发展。
并列四项任务
-/
def check_3e788260db51_14 : Rule := ⟨"市、区县人民政府", "引导民宿、农家乐品质升级", "培育等级旅游民宿、文化主题民宿", ["推动实施乡村民宿服务认证", "推进民宿多元化、个性化、规模化发展"]⟩
theorem rule_3e788260db51_14 (x : Record) :
    review check_3e788260db51_14 x = .missing ↔ gap check_3e788260db51_14 x :=
  missing_iff check_3e788260db51_14 x
example : tests check_3e788260db51_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101931a908efa393f
原文节选
第十七条（节选）　市、区县人民政府及其有关部门应当完善乡村旅游消费促进政策，推动品质消费普及普惠，培育消费新模式新业态。
并列三项任务
-/
def check_3e788260db51_17 : Rule := ⟨"市、区县人民政府及其有关部门", "完善乡村旅游消费促进政策", "推动品质消费普及普惠", ["培育消费新模式新业态"]⟩
theorem rule_3e788260db51_17 (x : Record) :
    review check_3e788260db51_17 x = .missing ↔ gap check_3e788260db51_17 x :=
  missing_iff check_3e788260db51_17 x
example : tests check_3e788260db51_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市乡镇街道行政规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1bc33e771b
原文节选
第十三条（节选）　区县人民政府应当加强对乡镇街道行政规范性文件管理工作的监督检查，推动提高文件制定质量。
并列两项任务
-/
def check_b1d85655ba10_13 : Rule := ⟨"区县人民政府", "加强对乡镇街道行政规范性文件管理工作的监督检查", "推动提高文件制定质量", []⟩
theorem rule_b1d85655ba10_13 (x : Record) :
    review check_b1d85655ba10_13 x = .missing ↔ gap check_b1d85655ba10_13 x :=
  missing_iff check_b1d85655ba10_13 x
example : tests check_b1d85655ba10_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第十条（节选）　市场监督管理部门应当制定合同示范文本，引导市场开办者和入场销售者参照合同示范文本签订商位租赁合同。
并列两项任务
-/
def check_c6dcdc1f69a7_10 : Rule := ⟨"市场监督管理部门", "制定合同示范文本", "引导市场开办者和入场销售者参照合同示范文本签订商位租赁合同", []⟩
theorem rule_c6dcdc1f69a7_10 (x : Record) :
    review check_c6dcdc1f69a7_10 x = .missing ↔ gap check_c6dcdc1f69a7_10 x :=
  missing_iff check_c6dcdc1f69a7_10 x
example : tests check_c6dcdc1f69a7_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第二十二条（节选）　市、区县人民政府应当推进城乡农贸市场融合，引导城市资金、技术、人才等要素向乡村流动，推进乡村农贸市场标准化、规范化建设，促进乡村农贸市场高质量发展。
并列四项任务
-/
def check_c6dcdc1f69a7_22 : Rule := ⟨"市、区县人民政府", "推进城乡农贸市场融合", "引导城市资金、技术、人才等要素向乡村流动", ["推进乡村农贸市场标准化、规范化建设", "促进乡村农贸市场高质量发展"]⟩
theorem rule_c6dcdc1f69a7_22 (x : Record) :
    review check_c6dcdc1f69a7_22 x = .missing ↔ gap check_c6dcdc1f69a7_22 x :=
  missing_iff check_c6dcdc1f69a7_22 x
example : tests check_c6dcdc1f69a7_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文节选
第十条（节选）　市、区县人民政府应当采取有利于能源结构优化的政策和措施，鼓励和支持企业事业单位和其他生产经营者开发利用太阳能、氢能等清洁能源。
并列两项任务
-/
def check_7dcdbfa21c99_10 : Rule := ⟨"市、区县人民政府", "采取有利于能源结构优化的政策和措施", "鼓励和支持企业事业单位和其他生产经营者开发利用太阳能、氢能等清洁能源", []⟩
theorem rule_7dcdbfa21c99_10 (x : Record) :
    review check_7dcdbfa21c99_10 x = .missing ↔ gap check_7dcdbfa21c99_10 x :=
  missing_iff check_7dcdbfa21c99_10 x
example : tests check_7dcdbfa21c99_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文节选
第十一条（节选）　市、区县人民政府应当执行国家、省相关政策，健全秸秆收集、贮存、运输、处置和综合利用服务体系，推进科学还田、高效离田，提升综合利用水平。
并列四项任务
-/
def check_7dcdbfa21c99_11 : Rule := ⟨"市、区县人民政府", "执行国家、省相关政策", "健全秸秆收集、贮存、运输、处置和综合利用服务体系", ["推进科学还田、高效离田", "提升综合利用水平"]⟩
theorem rule_7dcdbfa21c99_11 (x : Record) :
    review check_7dcdbfa21c99_11 x = .missing ↔ gap check_7dcdbfa21c99_11 x :=
  missing_iff check_7dcdbfa21c99_11 x
example : tests check_7dcdbfa21c99_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第二十七条（节选）　卫生健康部门应当制定家庭病床服务管理规范，支持医疗卫生机构为有需求的高龄、失能老人和慢性病、疾病康复期、疾病终末期老年患者提供家庭病床服务。
并列两项任务
-/
def check_0f1d40b64078_27 : Rule := ⟨"卫生健康部门", "制定家庭病床服务管理规范", "支持医疗卫生机构为有需求的高龄、失能老人和慢性病、疾病康复期、疾病终末期老年患者提供家庭病床服务", []⟩
theorem rule_0f1d40b64078_27 (x : Record) :
    review check_0f1d40b64078_27 x = .missing ↔ gap check_0f1d40b64078_27 x :=
  missing_iff check_0f1d40b64078_27 x
example : tests check_0f1d40b64078_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第三十五条（节选）　市场监督管理等部门应当加强对养老服务广告、食品、药品、保健品等与老年人生活密切相关行业的监督管理，促进合法、规范经营。
并列两项任务
-/
def check_0f1d40b64078_35 : Rule := ⟨"市场监督管理等部门", "加强对养老服务广告、食品、药品、保健品等与老年人生活密切相关行业的监督管理", "促进合法、规范经营", []⟩
theorem rule_0f1d40b64078_35 (x : Record) :
    review check_0f1d40b64078_35 x = .missing ↔ gap check_0f1d40b64078_35 x :=
  missing_iff check_0f1d40b64078_35 x
example : tests check_0f1d40b64078_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f6018419a1b4d93650
原文节选
第三十八条（节选）　市、区县人民政府应当建立健全养老服务领域分级应急管理机制，强化居家养老的安全和应急保障。
并列两项任务
-/
def check_0f1d40b64078_38 : Rule := ⟨"市、区县人民政府", "建立健全养老服务领域分级应急管理机制", "强化居家养老的安全和应急保障", []⟩
theorem rule_0f1d40b64078_38 (x : Record) :
    review check_0f1d40b64078_38 x = .missing ↔ gap check_0f1d40b64078_38 x :=
  missing_iff check_0f1d40b64078_38 x
example : tests check_0f1d40b64078_38 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文节选
第四条（节选）　市、区县人民政府应当加强市容和环境卫生基础设施建设，推动城乡环境卫生服务均等化。
并列两项任务
-/
def check_772446791586_4 : Rule := ⟨"市、区县人民政府", "加强市容和环境卫生基础设施建设", "推动城乡环境卫生服务均等化", []⟩
theorem rule_772446791586_4 (x : Record) :
    review check_772446791586_4 x = .missing ↔ gap check_772446791586_4 x :=
  missing_iff check_772446791586_4 x
example : tests check_772446791586_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文节选
第五条（节选）　市、区县人民政府应当制定各类市容和环境卫生管理标准，运用现代信息技术，推进智慧城管平台建设，提高科学化、精细化、智能化管理水平。
并列四项任务
-/
def check_772446791586_5 : Rule := ⟨"市、区县人民政府", "制定各类市容和环境卫生管理标准", "运用现代信息技术", ["推进智慧城管平台建设", "提高科学化、精细化、智能化管理水平"]⟩
theorem rule_772446791586_5 (x : Record) :
    review check_772446791586_5 x = .missing ↔ gap check_772446791586_5 x :=
  missing_iff check_772446791586_5 x
example : tests check_772446791586_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b29a44e32b9
原文节选
第二十条（节选）　市、县（区）精神文明建设委员会应当建立文明行为表彰奖励制度，支持和推动各种形式的群众性创建活动。
并列两项任务
-/
def check_e82a6e792077_20 : Rule := ⟨"市、县（区）精神文明建设委员会", "建立文明行为表彰奖励制度", "支持和推动各种形式的群众性创建活动", []⟩
theorem rule_e82a6e792077_20 (x : Record) :
    review check_e82a6e792077_20 x = .missing ↔ gap check_e82a6e792077_20 x :=
  missing_iff check_e82a6e792077_20 x
example : tests check_e82a6e792077_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第十条（节选）　市、区县人民政府应当推进智能网联车辆企业梯度培育，支持整车制造企业提升核心竞争力，推动关键零部件企业壮大规模，构建紧密协作、上下游协同的产业集群。
并列四项任务
-/
def check_88b65eb38de8_10 : Rule := ⟨"市、区县人民政府", "推进智能网联车辆企业梯度培育", "支持整车制造企业提升核心竞争力", ["推动关键零部件企业壮大规模", "构建紧密协作、上下游协同的产业集群"]⟩
theorem rule_88b65eb38de8_10 (x : Record) :
    review check_88b65eb38de8_10 x = .missing ↔ gap check_88b65eb38de8_10 x :=
  missing_iff check_88b65eb38de8_10 x
example : tests check_88b65eb38de8_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第二十三条（节选）　开展智能网联车辆创新应用活动的相关企业应当落实主体责任，健全人员培训、考核和管理制度，制定应急处置预案，强化车辆运行安全、应急和现场处置等能力。
并列四项任务
-/
def check_88b65eb38de8_23 : Rule := ⟨"开展智能网联车辆创新应用活动的相关企业", "落实主体责任", "健全人员培训、考核和管理制度", ["制定应急处置预案", "强化车辆运行安全、应急和现场处置等能力"]⟩
theorem rule_88b65eb38de8_23 (x : Record) :
    review check_88b65eb38de8_23 x = .missing ↔ gap check_88b65eb38de8_23 x :=
  missing_iff check_88b65eb38de8_23 x
example : tests check_88b65eb38de8_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市智能网联车辆产业创新发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f3bae7cbf4adc
原文节选
第二十八条（节选）　市、区县人民政府应当加强智能网联车辆领域知识产权保护，支持企业开展品牌建设、数据相关知识产权登记运用，建立健全境外知识产权风险防控机制。
并列三项任务
-/
def check_88b65eb38de8_28 : Rule := ⟨"市、区县人民政府", "加强智能网联车辆领域知识产权保护", "支持企业开展品牌建设、数据相关知识产权登记运用", ["建立健全境外知识产权风险防控机制"]⟩
theorem rule_88b65eb38de8_28 (x : Record) :
    review check_88b65eb38de8_28 x = .missing ↔ gap check_88b65eb38de8_28 x :=
  missing_iff check_88b65eb38de8_28 x
example : tests check_88b65eb38de8_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市桑基鱼塘系统保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610
原文节选
第十九条（节选）　市、相关区县人民政府应当运用产业基金、专项资金等政策措施，促进桑基鱼塘相关产业发展。
并列两项任务
-/
def check_84f01610e703_19 : Rule := ⟨"市、相关区县人民政府", "运用产业基金、专项资金等政策措施", "促进桑基鱼塘相关产业发展", []⟩
theorem rule_84f01610e703_19 (x : Record) :
    review check_84f01610e703_19 x = .missing ↔ gap check_84f01610e703_19 x :=
  missing_iff check_84f01610e703_19 x
example : tests check_84f01610e703_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第二十一条（节选）　市、区县人民政府执法部门应当推进行政执法公示、行政执法全过程记录和重大执法决定法制审核等制度在基层有效落实，提高执法规范化水平，并加强指导、培训和监督。
并列三项任务
-/
def check_595fdbf562f6_21 : Rule := ⟨"市、区县人民政府执法部门", "推进行政执法公示、行政执法全过程记录和重大执法决定法制审核等制度在基层有效落实", "提高执法规范化水平", ["并加强指导、培训和监督"]⟩
theorem rule_595fdbf562f6_21 (x : Record) :
    review check_595fdbf562f6_21 x = .missing ↔ gap check_595fdbf562f6_21 x :=
  missing_iff check_595fdbf562f6_21 x
example : tests check_595fdbf562f6_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市法治乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bb8874bf788f
原文节选
第二十二条（节选）　人民法院应当积极参与诉源治理，发挥法官联村制度作用，指导人民调解委员会调解民间纠纷。
并列三项任务
-/
def check_595fdbf562f6_22 : Rule := ⟨"人民法院", "积极参与诉源治理", "发挥法官联村制度作用", ["指导人民调解委员会调解民间纠纷"]⟩
theorem rule_595fdbf562f6_22 (x : Record) :
    review check_595fdbf562f6_22 x = .missing ↔ gap check_595fdbf562f6_22 x :=
  missing_iff check_595fdbf562f6_22 x
example : tests check_595fdbf562f6_22 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第三十条（节选）　市、区县物业主管部门应当加强对物业服务人的监督管理，提高物业服务质量。
并列两项任务
-/
def check_4b20664d0edc_30 : Rule := ⟨"市、区县物业主管部门", "加强对物业服务人的监督管理", "提高物业服务质量", []⟩
theorem rule_4b20664d0edc_30 (x : Record) :
    review check_4b20664d0edc_30 x = .missing ↔ gap check_4b20664d0edc_30 x :=
  missing_iff check_4b20664d0edc_30 x
example : tests check_4b20664d0edc_30 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第十六条（节选）　市、区县人民政府应当健全生态环境分区减污降碳协同管控机制，推动将减污降碳协同管控要求纳入生态环境分区管控体系，开展城市和工业园区减污降碳协同创新，推进污染物和温室气体源头协同控制、末端协同治理。
并列四项任务
-/
def check_8e345b48dcf6_16 : Rule := ⟨"市、区县人民政府", "健全生态环境分区减污降碳协同管控机制", "推动将减污降碳协同管控要求纳入生态环境分区管控体系", ["开展城市和工业园区减污降碳协同创新", "推进污染物和温室气体源头协同控制、末端协同治理"]⟩
theorem rule_8e345b48dcf6_16 (x : Record) :
    review check_8e345b48dcf6_16 x = .missing ↔ gap check_8e345b48dcf6_16 x :=
  missing_iff check_8e345b48dcf6_16 x
example : tests check_8e345b48dcf6_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第十七条（节选）　市、区县人民政府应当落实细分行业新建项目能效标准，推动新建项目能效达到行业先进水平。
并列两项任务
-/
def check_8e345b48dcf6_17 : Rule := ⟨"市、区县人民政府", "落实细分行业新建项目能效标准", "推动新建项目能效达到行业先进水平", []⟩
theorem rule_8e345b48dcf6_17 (x : Record) :
    review check_8e345b48dcf6_17 x = .missing ↔ gap check_8e345b48dcf6_17 x :=
  missing_iff check_8e345b48dcf6_17 x
example : tests check_8e345b48dcf6_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第十八条（节选）　市、区县人民政府应当支持使用清洁能源，促进可再生能源开发利用。
并列两项任务
-/
def check_8e345b48dcf6_18 : Rule := ⟨"市、区县人民政府", "支持使用清洁能源", "促进可再生能源开发利用", []⟩
theorem rule_8e345b48dcf6_18 (x : Record) :
    review check_8e345b48dcf6_18 x = .missing ↔ gap check_8e345b48dcf6_18 x :=
  missing_iff check_8e345b48dcf6_18 x
example : tests check_8e345b48dcf6_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第二十三条（节选）　市、区县人民政府应当落实国家和省有关碳排放统计核算、碳排放评价、碳排放预算管理等制度，推进重点产品碳足迹核算及认证。
并列两项任务
-/
def check_8e345b48dcf6_23 : Rule := ⟨"市、区县人民政府", "落实国家和省有关碳排放统计核算、碳排放评价、碳排放预算管理等制度", "推进重点产品碳足迹核算及认证", []⟩
theorem rule_8e345b48dcf6_23 (x : Record) :
    review check_8e345b48dcf6_23 x = .missing ↔ gap check_8e345b48dcf6_23 x :=
  missing_iff check_8e345b48dcf6_23 x
example : tests check_8e345b48dcf6_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第二十九条（节选）　市、区县人民政府应当制定水生态保护修复计划，推进河湖、湿地水生植被恢复，并开展河湖岸线生态化改造与生态缓冲带修复。
并列三项任务
-/
def check_8e345b48dcf6_29 : Rule := ⟨"市、区县人民政府", "制定水生态保护修复计划", "推进河湖、湿地水生植被恢复", ["并开展河湖岸线生态化改造与生态缓冲带修复"]⟩
theorem rule_8e345b48dcf6_29 (x : Record) :
    review check_8e345b48dcf6_29 x = .missing ↔ gap check_8e345b48dcf6_29 x :=
  missing_iff check_8e345b48dcf6_29 x
example : tests check_8e345b48dcf6_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第三十五条（节选）　市、区县人民政府应当加强环境空气细颗粒物污染控制，推进多污染物协同减排；
并列两项任务
-/
def check_8e345b48dcf6_35 : Rule := ⟨"市、区县人民政府", "加强环境空气细颗粒物污染控制", "推进多污染物协同减排", []⟩
theorem rule_8e345b48dcf6_35 (x : Record) :
    review check_8e345b48dcf6_35 x = .missing ↔ gap check_8e345b48dcf6_35 x :=
  missing_iff check_8e345b48dcf6_35 x
example : tests check_8e345b48dcf6_35 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第三十六条（节选）　市、区县人民政府应当开展锅炉和工业炉窑简易低效污染治理设施整治，推进水泥、玻璃、钢铁、垃圾发电等行业超低排放改造。
并列两项任务
-/
def check_8e345b48dcf6_36 : Rule := ⟨"市、区县人民政府", "开展锅炉和工业炉窑简易低效污染治理设施整治", "推进水泥、玻璃、钢铁、垃圾发电等行业超低排放改造", []⟩
theorem rule_8e345b48dcf6_36 (x : Record) :
    review check_8e345b48dcf6_36 x = .missing ↔ gap check_8e345b48dcf6_36 x :=
  missing_iff check_8e345b48dcf6_36 x
example : tests check_8e345b48dcf6_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第六十条（节选）　市、区县人民政府应当健全引导绿色低碳生活的制度，组织开展全民绿色行动，倡导绿色出行、光盘行动、节水节电等风尚，推进绿色社区、绿色商场、绿色家庭等绿色单元建设。
并列四项任务
-/
def check_8e345b48dcf6_60 : Rule := ⟨"市、区县人民政府", "健全引导绿色低碳生活的制度", "组织开展全民绿色行动", ["倡导绿色出行、光盘行动、节水节电等风尚", "推进绿色社区、绿色商场、绿色家庭等绿色单元建设"]⟩
theorem rule_8e345b48dcf6_60 (x : Record) :
    review check_8e345b48dcf6_60 x = .missing ↔ gap check_8e345b48dcf6_60 x :=
  missing_iff check_8e345b48dcf6_60 x
example : tests check_8e345b48dcf6_60 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市生态文明典范城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b294fc64177
原文节选
第七十四条（节选）　市、区县人民政府应当整合研究资源，推进生态文明理论研究。
并列两项任务
-/
def check_8e345b48dcf6_74 : Rule := ⟨"市、区县人民政府", "整合研究资源", "推进生态文明理论研究", []⟩
theorem rule_8e345b48dcf6_74 (x : Record) :
    review check_8e345b48dcf6_74 x = .missing ↔ gap check_8e345b48dcf6_74 x :=
  missing_iff check_8e345b48dcf6_74 x
example : tests check_8e345b48dcf6_74 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文节选
第五条（节选）　电梯行业协会应当加强行业自律，推进行业诚信体系建设；
并列两项任务
-/
def check_f53673ae11d6_5 : Rule := ⟨"电梯行业协会", "加强行业自律", "推进行业诚信体系建设", []⟩
theorem rule_f53673ae11d6_5 (x : Record) :
    review check_f53673ae11d6_5 x = .missing ↔ gap check_f53673ae11d6_5 x :=
  missing_iff check_f53673ae11d6_5 x
example : tests check_f53673ae11d6_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第八条（节选）　市人民政府应当制定绿色航运发展纲要，明确基础设施建设、污染防治、清洁能源应用、港产城协同、交旅融合发展等重点任务。
并列两项任务
-/
def check_52f1fd04151d_8 : Rule := ⟨"市人民政府", "制定绿色航运发展纲要", "明确基础设施建设、污染防治、清洁能源应用、港产城协同、交旅融合发展等重点任务", []⟩
theorem rule_52f1fd04151d_8 (x : Record) :
    review check_52f1fd04151d_8 x = .missing ↔ gap check_52f1fd04151d_8 x :=
  missing_iff check_52f1fd04151d_8 x
example : tests check_52f1fd04151d_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第十三条（节选）　市、区县人民政府应当采取措施推广应用绿色智能船舶，引导水路运输企业和火电热电、水泥、玻璃等重点行业企业优先使用绿色智能船舶，提升清洁运输水平。
并列三项任务
-/
def check_52f1fd04151d_13 : Rule := ⟨"市、区县人民政府", "采取措施推广应用绿色智能船舶", "引导水路运输企业和火电热电、水泥、玻璃等重点行业企业优先使用绿色智能船舶", ["提升清洁运输水平"]⟩
theorem rule_52f1fd04151d_13 (x : Record) :
    review check_52f1fd04151d_13 x = .missing ↔ gap check_52f1fd04151d_13 x :=
  missing_iff check_52f1fd04151d_13 x
example : tests check_52f1fd04151d_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第十六条（节选）　市、区县人民政府应当推进多式联运发展，推动公路、铁路、水路等运输方式有序衔接，拓展河海联运。
并列三项任务
-/
def check_52f1fd04151d_16 : Rule := ⟨"市、区县人民政府", "推进多式联运发展", "推动公路、铁路、水路等运输方式有序衔接", ["拓展河海联运"]⟩
theorem rule_52f1fd04151d_16 (x : Record) :
    review check_52f1fd04151d_16 x = .missing ↔ gap check_52f1fd04151d_16 x :=
  missing_iff check_52f1fd04151d_16 x
example : tests check_52f1fd04151d_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第二十一条（节选）　市、区县人民政府应当统筹规划建设并动态完善船舶水污染物的接收、转运和处置设施，推动形成船港城一体化污染防治格局。
并列两项任务
-/
def check_52f1fd04151d_21 : Rule := ⟨"市、区县人民政府", "统筹规划建设并动态完善船舶水污染物的接收、转运和处置设施", "推动形成船港城一体化污染防治格局", []⟩
theorem rule_52f1fd04151d_21 (x : Record) :
    review check_52f1fd04151d_21 x = .missing ↔ gap check_52f1fd04151d_21 x :=
  missing_iff check_52f1fd04151d_21 x
example : tests check_52f1fd04151d_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第四条（节选）　市、区县人民政府应当加强对美丽乡村建设工作的组织领导，建立联席会议制度，协调解决美丽乡村建设工作中的重大问题。
并列三项任务
-/
def check_bc287a6484ac_4 : Rule := ⟨"市、区县人民政府", "加强对美丽乡村建设工作的组织领导", "建立联席会议制度", ["协调解决美丽乡村建设工作中的重大问题"]⟩
theorem rule_bc287a6484ac_4 (x : Record) :
    review check_bc287a6484ac_4 x = .missing ↔ gap check_bc287a6484ac_4 x :=
  missing_iff check_bc287a6484ac_4 x
example : tests check_bc287a6484ac_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第十条（节选）　市、区县人民政府农村住房建设主管部门应当编制符合地域文化特质、体现村庄整体风貌的农房设计通用图集，免费提供村民建房参考和选用。
并列两项任务
-/
def check_bc287a6484ac_10 : Rule := ⟨"市、区县人民政府农村住房建设主管部门", "编制符合地域文化特质、体现村庄整体风貌的农房设计通用图集", "免费提供村民建房参考和选用", []⟩
theorem rule_bc287a6484ac_10 (x : Record) :
    review check_bc287a6484ac_10 x = .missing ↔ gap check_bc287a6484ac_10 x :=
  missing_iff check_bc287a6484ac_10 x
example : tests check_bc287a6484ac_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第十九条（节选）　市、区县人民政府有关主管部门应当建立农业废弃物回收利用体系，采取设置回收点（箱）、资源化利用、无害化处理等措施，加强乡村农业废弃物的综合管理。
并列三项任务
-/
def check_bc287a6484ac_19 : Rule := ⟨"市、区县人民政府有关主管部门", "建立农业废弃物回收利用体系", "采取设置回收点（箱）、资源化利用、无害化处理等措施", ["加强乡村农业废弃物的综合管理"]⟩
theorem rule_bc287a6484ac_19 (x : Record) :
    review check_bc287a6484ac_19 x = .missing ↔ gap check_bc287a6484ac_19 x :=
  missing_iff check_bc287a6484ac_19 x
example : tests check_bc287a6484ac_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第二十九条（节选）　市、区县人民政府应当制定相关政策，推动传统种养业转型升级，提高农业经济效益。
并列三项任务
-/
def check_bc287a6484ac_29 : Rule := ⟨"市、区县人民政府", "制定相关政策", "推动传统种养业转型升级", ["提高农业经济效益"]⟩
theorem rule_bc287a6484ac_29 (x : Record) :
    review check_bc287a6484ac_29 x = .missing ↔ gap check_bc287a6484ac_29 x :=
  missing_iff check_bc287a6484ac_29 x
example : tests check_bc287a6484ac_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市美丽乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b29210f416b
原文节选
第四十三条（节选）　各级人民政府、街道办事处以及农业农村、住房和城乡建设、生态环境等有关主管部门应当组织开展美丽乡村建设的宣传教育和培训，提高全社会参与美丽乡村建设活动的意识和能力。
并列两项任务
-/
def check_bc287a6484ac_43 : Rule := ⟨"各级人民政府、街道办事处以及农业农村、住房和城乡建设、生态环境等有关主管部门", "组织开展美丽乡村建设的宣传教育和培训", "提高全社会参与美丽乡村建设活动的意识和能力", []⟩
theorem rule_bc287a6484ac_43 (x : Record) :
    review check_bc287a6484ac_43 x = .missing ↔ gap check_bc287a6484ac_43 x :=
  missing_iff check_bc287a6484ac_43 x
example : tests check_bc287a6484ac_43 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第八条（节选）　市、区县人民政府应当定期组织开展各类停车资源调查，建立并动态更新停车资源数据库，确定停车供求矛盾突出的片区，并制定综合治理措施。
并列四项任务
-/
def check_613df14624c2_8 : Rule := ⟨"市、区县人民政府", "定期组织开展各类停车资源调查", "建立并动态更新停车资源数据库", ["确定停车供求矛盾突出的片区", "并制定综合治理措施"]⟩
theorem rule_613df14624c2_8 (x : Record) :
    review check_613df14624c2_8 x = .missing ↔ gap check_613df14624c2_8 x :=
  missing_iff check_613df14624c2_8 x
example : tests check_613df14624c2_8 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第七条（节选）　其他群团组织应当发挥自身优势，做好相关领域青年入乡发展促进工作。
并列两项任务
-/
def check_ffaaabdffade_7 : Rule := ⟨"其他群团组织", "发挥自身优势", "做好相关领域青年入乡发展促进工作", []⟩
theorem rule_ffaaabdffade_7 (x : Record) :
    review check_ffaaabdffade_7 x = .missing ↔ gap check_ffaaabdffade_7 x :=
  missing_iff check_ffaaabdffade_7 x
example : tests check_ffaaabdffade_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第二十条（节选）　市人民政府应当实施新时代蓝领和湖州工匠培育工程，健全青年职业技能培训体系和终身培训机制，开展新职业、新业态职业技能等级认定，充分发挥青年夜校、成人文化技术学校等作用，加强通用技能公共培训。
并列五项任务
-/
def check_ffaaabdffade_20 : Rule := ⟨"市人民政府", "实施新时代蓝领和湖州工匠培育工程", "健全青年职业技能培训体系和终身培训机制", ["开展新职业、新业态职业技能等级认定", "充分发挥青年夜校、成人文化技术学校等作用", "加强通用技能公共培训"]⟩
theorem rule_ffaaabdffade_20 (x : Record) :
    review check_ffaaabdffade_20 x = .missing ↔ gap check_ffaaabdffade_20 x :=
  missing_iff check_ffaaabdffade_20 x
example : tests check_ffaaabdffade_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第二十八条（节选）　市、区县人民政府及有关部门应当实施青年友好安居计划，推进人才公寓建设，优化配租、配售结合的住房保障模式，落实安居补贴政策。
并列四项任务
-/
def check_ffaaabdffade_28 : Rule := ⟨"市、区县人民政府及有关部门", "实施青年友好安居计划", "推进人才公寓建设", ["优化配租、配售结合的住房保障模式", "落实安居补贴政策"]⟩
theorem rule_ffaaabdffade_28 (x : Record) :
    review check_ffaaabdffade_28 x = .missing ↔ gap check_ffaaabdffade_28 x :=
  missing_iff check_ffaaabdffade_28 x
example : tests check_ffaaabdffade_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第二十九条（节选）　市、区县人民政府及有关部门应当推进城乡义务教育均衡优质发展，健全优质普惠的学前教育和托育服务体系，发展公益性托管服务。
并列三项任务
-/
def check_ffaaabdffade_29 : Rule := ⟨"市、区县人民政府及有关部门", "推进城乡义务教育均衡优质发展", "健全优质普惠的学前教育和托育服务体系", ["发展公益性托管服务"]⟩
theorem rule_ffaaabdffade_29 (x : Record) :
    review check_ffaaabdffade_29 x = .missing ↔ gap check_ffaaabdffade_29 x :=
  missing_iff check_ffaaabdffade_29 x
example : tests check_ffaaabdffade_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《湖州市青年入乡发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdf37c322ebe
原文节选
第三十二条（节选）　民政、卫生健康、工会、共产主义青年团、妇女联合会等部门和群团组织应当推进公益性青年交友平台建设，组织情感交流联谊活动，开展婚姻家庭辅导服务，倡导文明简约婚俗。
并列四项任务
-/
def check_ffaaabdffade_32 : Rule := ⟨"民政、卫生健康、工会、共产主义青年团、妇女联合会等部门和群团组织", "推进公益性青年交友平台建设", "组织情感交流联谊活动", ["开展婚姻家庭辅导服务", "倡导文明简约婚俗"]⟩
theorem rule_ffaaabdffade_32 (x : Record) :
    review check_ffaaabdffade_32 x = .missing ↔ gap check_ffaaabdffade_32 x :=
  missing_iff check_ffaaabdffade_32 x
example : tests check_ffaaabdffade_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
