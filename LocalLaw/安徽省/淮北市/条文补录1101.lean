import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第十条（节选）　市、县（区）人民政府和有关部门应当加大科技创新投入，引导企业及其他社会力量投入创新创业活动。
并列两项任务
-/
def check_10063d1d9c6d_10 : Rule := ⟨"市、县（区）人民政府和有关部门", "加大科技创新投入", "引导企业及其他社会力量投入创新创业活动", []⟩
theorem rule_10063d1d9c6d_10 (x : Record) :
    review check_10063d1d9c6d_10 x = .missing ↔ gap check_10063d1d9c6d_10 x :=
  missing_iff check_10063d1d9c6d_10 x
example : tests check_10063d1d9c6d_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第十一条（节选）　市、县公共资源交易监督管理部门应当完善公共资源交易规则和制度，规范招标采购人、招标采购代理机构和评标评审专家行为，保障各类市场主体平等参与公共资源交易活动的权利。
并列三项任务
-/
def check_10063d1d9c6d_11 : Rule := ⟨"市、县公共资源交易监督管理部门", "完善公共资源交易规则和制度", "规范招标采购人、招标采购代理机构和评标评审专家行为", ["保障各类市场主体平等参与公共资源交易活动的权利"]⟩
theorem rule_10063d1d9c6d_11 (x : Record) :
    review check_10063d1d9c6d_11 x = .missing ↔ gap check_10063d1d9c6d_11 x :=
  missing_iff check_10063d1d9c6d_11 x
example : tests check_10063d1d9c6d_11 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第二十九条（节选）　行政执法部门应当细化量化行政处罚基准，规范自由裁量权行使。
并列两项任务
-/
def check_10063d1d9c6d_29 : Rule := ⟨"行政执法部门", "细化量化行政处罚基准", "规范自由裁量权行使", []⟩
theorem rule_10063d1d9c6d_29 (x : Record) :
    review check_10063d1d9c6d_29 x = .missing ↔ gap check_10063d1d9c6d_29 x :=
  missing_iff check_10063d1d9c6d_29 x
example : tests check_10063d1d9c6d_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831bf726276071
原文节选
第三十二条（节选）　市、县（区）人民政府应当建立健全营商环境倾听和回应机制，完善12345政务服务便民热线和投诉受理一体化平台，实行统一接诉、按责转办、限时办结，落实闭环管理。
并列四项任务
-/
def check_10063d1d9c6d_32 : Rule := ⟨"市、县（区）人民政府", "建立健全营商环境倾听和回应机制", "完善12345政务服务便民热线和投诉受理一体化平台", ["实行统一接诉、按责转办、限时办结", "落实闭环管理"]⟩
theorem rule_10063d1d9c6d_32 (x : Record) :
    review check_10063d1d9c6d_32 x = .missing ↔ gap check_10063d1d9c6d_32 x :=
  missing_iff check_10063d1d9c6d_32 x
example : tests check_10063d1d9c6d_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d65be3155b
原文节选
第七条（节选）　市、县人民政府城乡规划主管部门应当建立城乡规划信息公开平台，及时公布依法批准的城乡规划及相关城乡规划信息。
并列两项任务
-/
def check_8f1c9dab5d9a_7 : Rule := ⟨"市、县人民政府城乡规划主管部门", "建立城乡规划信息公开平台", "及时公布依法批准的城乡规划及相关城乡规划信息", []⟩
theorem rule_8f1c9dab5d9a_7 (x : Record) :
    review check_8f1c9dab5d9a_7 x = .missing ↔ gap check_8f1c9dab5d9a_7 x :=
  missing_iff check_8f1c9dab5d9a_7 x
example : tests check_8f1c9dab5d9a_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第二十四条（节选）　市、县（区）城镇排水主管部门应当建立健全对本级排水设施维护运营单位的监督管理和考核评价机制，加强对排水设施运行情况巡查监管。
并列两项任务
-/
def check_2a9b5e9f7e0f_24 : Rule := ⟨"市、县（区）城镇排水主管部门", "建立健全对本级排水设施维护运营单位的监督管理和考核评价机制", "加强对排水设施运行情况巡查监管", []⟩
theorem rule_2a9b5e9f7e0f_24 (x : Record) :
    review check_2a9b5e9f7e0f_24 x = .missing ↔ gap check_2a9b5e9f7e0f_24 x :=
  missing_iff check_2a9b5e9f7e0f_24 x
example : tests check_2a9b5e9f7e0f_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第二十六条（节选）　市、县（区）城镇排水主管部门应当落实排水管网周期性检测评估制度，建立和完善市政排水管网地理信息系统动态更新机制，建立以五至十年为一个排查周期的长效保障机制。
并列三项任务
-/
def check_2a9b5e9f7e0f_26 : Rule := ⟨"市、县（区）城镇排水主管部门", "落实排水管网周期性检测评估制度", "建立和完善市政排水管网地理信息系统动态更新机制", ["建立以五至十年为一个排查周期的长效保障机制"]⟩
theorem rule_2a9b5e9f7e0f_26 (x : Record) :
    review check_2a9b5e9f7e0f_26 x = .missing ↔ gap check_2a9b5e9f7e0f_26 x :=
  missing_iff check_2a9b5e9f7e0f_26 x
example : tests check_2a9b5e9f7e0f_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市城镇排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a2315315200
原文节选
第二十九条（节选）　排水设施维护运营单位应当制定本单位排水应急预案，配备必要的抢险装备、器材、物资，并定期组织演练。
并列三项任务
-/
def check_2a9b5e9f7e0f_29 : Rule := ⟨"排水设施维护运营单位", "制定本单位排水应急预案", "配备必要的抢险装备、器材、物资", ["并定期组织演练"]⟩
theorem rule_2a9b5e9f7e0f_29 (x : Record) :
    review check_2a9b5e9f7e0f_29 x = .missing ↔ gap check_2a9b5e9f7e0f_29 x :=
  missing_iff check_2a9b5e9f7e0f_29 x
example : tests check_2a9b5e9f7e0f_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第十三条（节选）　市、县（区）人民政府应当加快推进与老年人日常生活密切相关的交通、文化等公共设施无障碍改造，推动和支持老年人家庭适老化改造。
并列两项任务
-/
def check_3ac151d1dd43_13 : Rule := ⟨"市、县（区）人民政府", "加快推进与老年人日常生活密切相关的交通、文化等公共设施无障碍改造", "推动和支持老年人家庭适老化改造", []⟩
theorem rule_3ac151d1dd43_13 (x : Record) :
    review check_3ac151d1dd43_13 x = .missing ↔ gap check_3ac151d1dd43_13 x :=
  missing_iff check_3ac151d1dd43_13 x
example : tests check_3ac151d1dd43_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第十九条（节选）　卫生健康部门应当完善基层医疗卫生服务网络，指导并督促基层医疗卫生服务机构建立签约服务机制。
并列两项任务
-/
def check_3ac151d1dd43_19 : Rule := ⟨"卫生健康部门", "完善基层医疗卫生服务网络", "指导并督促基层医疗卫生服务机构建立签约服务机制", []⟩
theorem rule_3ac151d1dd43_19 (x : Record) :
    review check_3ac151d1dd43_19 x = .missing ↔ gap check_3ac151d1dd43_19 x :=
  missing_iff check_3ac151d1dd43_19 x
example : tests check_3ac151d1dd43_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第二十七条（节选）　市、县（区）人民政府应当制定优惠政策，支持居家养老服务机构规模化、连锁化发展，鼓励打造具有影响力和竞争力的居家养老服务品牌。
并列三项任务
-/
def check_3ac151d1dd43_27 : Rule := ⟨"市、县（区）人民政府", "制定优惠政策", "支持居家养老服务机构规模化、连锁化发展", ["鼓励打造具有影响力和竞争力的居家养老服务品牌"]⟩
theorem rule_3ac151d1dd43_27 (x : Record) :
    review check_3ac151d1dd43_27 x = .missing ↔ gap check_3ac151d1dd43_27 x :=
  missing_iff check_3ac151d1dd43_27 x
example : tests check_3ac151d1dd43_27 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec018560a8e7ca70cd
原文节选
第二十九条（节选）　市、县（区）人民政府应当建立养老服务综合监督管理制度，制定养老服务监督管理责任清单，明确各部门职责分工。
并列三项任务
-/
def check_3ac151d1dd43_29 : Rule := ⟨"市、县（区）人民政府", "建立养老服务综合监督管理制度", "制定养老服务监督管理责任清单", ["明确各部门职责分工"]⟩
theorem rule_3ac151d1dd43_29 (x : Record) :
    review check_3ac151d1dd43_29 x = .missing ↔ gap check_3ac151d1dd43_29 x :=
  missing_iff check_3ac151d1dd43_29 x
example : tests check_3ac151d1dd43_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市建筑装饰装修管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc61f7e67077c
原文节选
第二十三条（节选）　县（区）人民政府应当制定装饰装修投诉举报处理办法，明确投诉举报受理机构，公布受理渠道和处理程序。
并列三项任务
-/
def check_0ce9a52758d8_23 : Rule := ⟨"县（区）人民政府", "制定装饰装修投诉举报处理办法", "明确投诉举报受理机构", ["公布受理渠道和处理程序"]⟩
theorem rule_0ce9a52758d8_23 (x : Record) :
    review check_0ce9a52758d8_23 x = .missing ↔ gap check_0ce9a52758d8_23 x :=
  missing_iff check_0ce9a52758d8_23 x
example : tests check_0ce9a52758d8_23 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第十五条（节选）　市、县（区）人民政府及有关部门应当加强公共图书馆、体育场馆、健身活动场所等公共文化体育设施建设，完善管理制度，提供便捷服务，推动全民阅读、全民健身。
并列四项任务
-/
def check_b46706248e9c_15 : Rule := ⟨"市、县（区）人民政府及有关部门", "加强公共图书馆、体育场馆、健身活动场所等公共文化体育设施建设", "完善管理制度", ["提供便捷服务", "推动全民阅读、全民健身"]⟩
theorem rule_b46706248e9c_15 (x : Record) :
    review check_b46706248e9c_15 x = .missing ↔ gap check_b46706248e9c_15 x :=
  missing_iff check_b46706248e9c_15 x
example : tests check_b46706248e9c_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a085012e84107d
原文节选
第二十六条（节选）　市、县（区）人民政府应当加强公共信用信息系统建设，建立各部门共同参与、协同配合的信息共享和执法合作工作机制。
并列两项任务
-/
def check_b46706248e9c_26 : Rule := ⟨"市、县（区）人民政府", "加强公共信用信息系统建设", "建立各部门共同参与、协同配合的信息共享和执法合作工作机制", []⟩
theorem rule_b46706248e9c_26 (x : Record) :
    review check_b46706248e9c_26 x = .missing ↔ gap check_b46706248e9c_26 x :=
  missing_iff check_b46706248e9c_26 x
example : tests check_b46706248e9c_26 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第十三条（节选）　市、县（区）人民政府退役军人事务部门以及淮海战役红色资源相关管理单位应当建立淮海战役烈士英名录管理机制，做好淮海战役烈士信息查询和增补工作。
并列两项任务
-/
def check_d47625cdd606_13 : Rule := ⟨"市、县（区）人民政府退役军人事务部门以及淮海战役红色资源相关管理单位", "建立淮海战役烈士英名录管理机制", "做好淮海战役烈士信息查询和增补工作", []⟩
theorem rule_d47625cdd606_13 (x : Record) :
    review check_d47625cdd606_13 x = .missing ↔ gap check_d47625cdd606_13 x :=
  missing_iff check_d47625cdd606_13 x
example : tests check_d47625cdd606_13 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da0d44ac46fd
原文节选
第三十二条（节选）　市、县（区）人民政府文化旅游（文物）主管部门应当指导开发淮海战役红色旅游线路、景点景区，培育淮海战役红色旅游品牌，深化淮海战役区域旅游合作，提升淮海战役旅游与都市旅游、乡村旅游、研学旅游、科技旅游等业态融合发展。
并列四项任务
-/
def check_d47625cdd606_32 : Rule := ⟨"市、县（区）人民政府文化旅游（文物）主管部门", "指导开发淮海战役红色旅游线路、景点景区", "培育淮海战役红色旅游品牌", ["深化淮海战役区域旅游合作", "提升淮海战役旅游与都市旅游、乡村旅游、研学旅游、科技旅游等业态融合发展"]⟩
theorem rule_d47625cdd606_32 (x : Record) :
    review check_d47625cdd606_32 x = .missing ↔ gap check_d47625cdd606_32 x :=
  missing_iff check_d47625cdd606_32 x
example : tests check_d47625cdd606_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7f5618d4ad4
原文节选
第三条（节选）　市、县（区）人民政府应当加强对燃放烟花爆竹管理工作的领导，建立燃放烟花爆竹管理的协调、保障、考核机制。
并列两项任务
-/
def check_ce0cca7b8e26_3 : Rule := ⟨"市、县（区）人民政府", "加强对燃放烟花爆竹管理工作的领导", "建立燃放烟花爆竹管理的协调、保障、考核机制", []⟩
theorem rule_ce0cca7b8e26_3 (x : Record) :
    review check_ce0cca7b8e26_3 x = .missing ↔ gap check_ce0cca7b8e26_3 x :=
  missing_iff check_ce0cca7b8e26_3 x
example : tests check_ce0cca7b8e26_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190819ac2a91edc
原文节选
第九条（节选）　市、县（区）人民政府体育部门应当健全全民健身公共服务体系，完善健身场馆、健身步道、体育公园等体育场地设施，组织开展全民健身运动，加强科学健身指导服务，提升全民健康水平。
并列五项任务
-/
def check_3c05686791a6_9 : Rule := ⟨"市、县（区）人民政府体育部门", "健全全民健身公共服务体系", "完善健身场馆、健身步道、体育公园等体育场地设施", ["组织开展全民健身运动", "加强科学健身指导服务", "提升全民健康水平"]⟩
theorem rule_3c05686791a6_9 (x : Record) :
    review check_3c05686791a6_9 x = .missing ↔ gap check_3c05686791a6_9 x :=
  missing_iff check_3c05686791a6_9 x
example : tests check_3c05686791a6_9 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第五条（节选）　市、县（区）人民政府应当加强对本行政区域内科技创新工作的组织和管理，编制科技创新发展规划，制定科技创新政策，完善科技创新体制机制，实施科技创新举措，协调解决科技创新活动中的重大问题。
并列六项任务
-/
def check_d14acd4ec34f_5 : Rule := ⟨"市、县（区）人民政府", "加强对本行政区域内科技创新工作的组织和管理", "编制科技创新发展规划", ["制定科技创新政策", "完善科技创新体制机制", "实施科技创新举措", "协调解决科技创新活动中的重大问题"]⟩
theorem rule_d14acd4ec34f_5 (x : Record) :
    review check_d14acd4ec34f_5 x = .missing ↔ gap check_d14acd4ec34f_5 x :=
  missing_iff check_d14acd4ec34f_5 x
example : tests check_d14acd4ec34f_5 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第十条（节选）　市、县（区）人民政府应当引导建立技术交易和创新创业服务体系，促进科学技术资源整合和有效利用。
并列两项任务
-/
def check_d14acd4ec34f_10 : Rule := ⟨"市、县（区）人民政府", "引导建立技术交易和创新创业服务体系", "促进科学技术资源整合和有效利用", []⟩
theorem rule_d14acd4ec34f_10 (x : Record) :
    review check_d14acd4ec34f_10 x = .missing ↔ gap check_d14acd4ec34f_10 x :=
  missing_iff check_d14acd4ec34f_10 x
example : tests check_d14acd4ec34f_10 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第十二条（节选）　市、县（区）人民政府应当引导和支持企业开展产业科技创新活动，促进创新资源向企业集聚，推动企业成为技术创新决策、科研投入、组织科研和成果转化的主体。
并列三项任务
-/
def check_d14acd4ec34f_12 : Rule := ⟨"市、县（区）人民政府", "引导和支持企业开展产业科技创新活动", "促进创新资源向企业集聚", ["推动企业成为技术创新决策、科研投入、组织科研和成果转化的主体"]⟩
theorem rule_d14acd4ec34f_12 (x : Record) :
    review check_d14acd4ec34f_12 x = .missing ↔ gap check_d14acd4ec34f_12 x :=
  missing_iff check_d14acd4ec34f_12 x
example : tests check_d14acd4ec34f_12 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c230ed9019c453d3d844ec9
原文节选
第十六条（节选）　市、县（区）人民政府应当健全人才服务保障体系，完善人才在住房、医疗、配偶安置、子女教育等方面优惠政策。
并列两项任务
-/
def check_d14acd4ec34f_16 : Rule := ⟨"市、县（区）人民政府", "健全人才服务保障体系", "完善人才在住房、医疗、配偶安置、子女教育等方面优惠政策", []⟩
theorem rule_d14acd4ec34f_16 (x : Record) :
    review check_d14acd4ec34f_16 x = .missing ↔ gap check_d14acd4ec34f_16 x :=
  missing_iff check_d14acd4ec34f_16 x
example : tests check_d14acd4ec34f_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第六条（节选）　机关、团体、企事业单位和具有劳动能力的适龄公民应当参加全民义务植树活动，履行其他绿化义务。
并列两项任务
-/
def check_846c0842bf23_6 : Rule := ⟨"机关、团体、企事业单位和具有劳动能力的适龄公民", "参加全民义务植树活动", "履行其他绿化义务", []⟩
theorem rule_846c0842bf23_6 (x : Record) :
    review check_846c0842bf23_6 x = .missing ↔ gap check_846c0842bf23_6 x :=
  missing_iff check_846c0842bf23_6 x
example : tests check_846c0842bf23_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第十七条（节选）　绿化行政主管部门应当推广市树、市花种植，加强养护管理和技术指导；
并列两项任务
-/
def check_846c0842bf23_17 : Rule := ⟨"绿化行政主管部门", "推广市树、市花种植", "加强养护管理和技术指导", []⟩
theorem rule_846c0842bf23_17 (x : Record) :
    review check_846c0842bf23_17 x = .missing ↔ gap check_846c0842bf23_17 x :=
  missing_iff check_846c0842bf23_17 x
example : tests check_846c0842bf23_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市绿化条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128221e6763fe
原文节选
第二十一条（节选）　市、县（区）人民政府应当加强石质山绿化与经营，划定生态公益林区域，保护绿化成果。
并列三项任务
-/
def check_846c0842bf23_21 : Rule := ⟨"市、县（区）人民政府", "加强石质山绿化与经营", "划定生态公益林区域", ["保护绿化成果"]⟩
theorem rule_846c0842bf23_21 (x : Record) :
    review check_846c0842bf23_21 x = .missing ↔ gap check_846c0842bf23_21 x :=
  missing_iff check_846c0842bf23_21 x
example : tests check_846c0842bf23_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《淮北市非机动车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8b6b017b60f4248d00f9
原文节选
第十六条（节选）　道路主管部门应当加强对非机动车道养护维修工作的监督管理，保障非机动车道完好。
并列两项任务
-/
def check_b6fb4ffae0f5_16 : Rule := ⟨"道路主管部门", "加强对非机动车道养护维修工作的监督管理", "保障非机动车道完好", []⟩
theorem rule_b6fb4ffae0f5_16 (x : Record) :
    review check_b6fb4ffae0f5_16 x = .missing ↔ gap check_b6fb4ffae0f5_16 x :=
  missing_iff check_b6fb4ffae0f5_16 x
example : tests check_b6fb4ffae0f5_16 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
