import LocalLaw.Catalogues

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《青岛市价格监测条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c75b870836
原文节选
第二十四条（节选）　价格异常波动监测预警报告应当包括以下内容：（一）发生异常波动的商品和服务的项目、发生时间和区域范围及波动幅度等；（二）异常波动的发生原因、发展趋势、影响程度等；（三）应对措施及政策建议；（四）其他相关内容。
清单义务适用
-/
def check_daec50664faf_24 : Rule := ⟨.duty, "价格异常波动监测预警报告应当包括以下内容：", ["发生异常波动的商品和服务的项目、发生时间和区域范围及波动幅度等", "异常波动的发生原因、发展趋势、影响程度等", "应对措施及政策建议", "其他相关内容"]⟩
theorem rule_daec50664faf_24 (e : Evidence) (k : Nat) (s : String)
    (h : check_daec50664faf_24.items[k]? = some s) (a : eligible e s) :
    review check_daec50664faf_24 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_daec50664faf_24 e k s h a
example : tests check_daec50664faf_24 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青岛市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288fdb814679
原文节选
第十条（节选）　房屋征收补偿方案应当包括以下内容：（一）房屋征收的目的；（二）房屋征收的范围；（三）被征收房屋基本情况；（四）实施房屋补偿和货币补偿的方案；（五）房地产价格评估机构选定方法和选定期限；（六）征收补偿协议的签订期限；（七）被征收人搬迁腾房期限和临时过渡方式、期限；（八）补助和奖励标准；（九）其他事项。
清单义务适用
-/
def check_a5073362bb07_10 : Rule := ⟨.duty, "房屋征收补偿方案应当包括以下内容：", ["房屋征收的目的", "房屋征收的范围", "被征收房屋基本情况", "实施房屋补偿和货币补偿的方案", "房地产价格评估机构选定方法和选定期限", "征收补偿协议的签订期限", "被征收人搬迁腾房期限和临时过渡方式、期限", "补助和奖励标准", "其他事项"]⟩
theorem rule_a5073362bb07_10 (e : Evidence) (k : Nat) (s : String)
    (h : check_a5073362bb07_10.items[k]? = some s) (a : eligible e s) :
    review check_a5073362bb07_10 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a5073362bb07_10 e k s h a
example : tests check_a5073362bb07_10 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青岛市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdf60d35f66
原文节选
第十七条（节选）　城市园林绿化行政主管部门的审查意见应当包括以下内容：（一）绿地面积是否符合规定标准；（二）绿地布局是否合理；（三）植物的种类、配置是否适当；（四）绿化设计是否符合园林景观要求；（五）绿地内道路、给排水以及其他设施的设计是否符合有关园林设计规范。
清单义务适用
-/
def check_12abdb80a507_17 : Rule := ⟨.duty, "城市园林绿化行政主管部门的审查意见应当包括以下内容：", ["绿地面积是否符合规定标准", "绿地布局是否合理", "植物的种类、配置是否适当", "绿化设计是否符合园林景观要求", "绿地内道路、给排水以及其他设施的设计是否符合有关园林设计规范"]⟩
theorem rule_12abdb80a507_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_12abdb80a507_17.items[k]? = some s) (a : eligible e s) :
    review check_12abdb80a507_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_12abdb80a507_17 e k s h a
example : tests check_12abdb80a507_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青岛市建筑废弃物资源化利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a023539c5f56fe
原文节选
第八条（节选）　建筑废弃物资源化利用方案应当包括以下内容：（一）工程名称、地点、建筑面积或者拆除面积；（二）建设单位、施工单位、运输单位的名称及其法定代表人姓名；（三）建筑废弃物的种类、数量；（四）建筑废弃物减量、分类、运输、污染防治措施；（五）建筑废弃物直接利用数量；（六）建筑废弃物资源化利用数量。
清单义务适用
-/
def check_47a0a6bebe7d_8 : Rule := ⟨.duty, "建筑废弃物资源化利用方案应当包括以下内容：", ["工程名称、地点、建筑面积或者拆除面积", "建设单位、施工单位、运输单位的名称及其法定代表人姓名", "建筑废弃物的种类、数量", "建筑废弃物减量、分类、运输、污染防治措施", "建筑废弃物直接利用数量", "建筑废弃物资源化利用数量"]⟩
theorem rule_47a0a6bebe7d_8 (e : Evidence) (k : Nat) (s : String)
    (h : check_47a0a6bebe7d_8.items[k]? = some s) (a : eligible e s) :
    review check_47a0a6bebe7d_8 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_47a0a6bebe7d_8 e k s h a
example : tests check_47a0a6bebe7d_8 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青岛市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801891aa3d6a90590
原文节选
第二十三条（节选）　实施教育督导，可以采取以下措施：（一）要求被督导单位就督导事项有关问题作出说明；（二）查阅、复制财务账目和与督导事项有关的其他文件、档案等资料；（三）参加教育、教学活动或者进行其他现场考察；（四）参加有关工作会议或者组织召开座谈会；（五）通过问卷、测评、个别访谈等形式开展调查；（六）法律、法规和国家、省、市规定的其他督导措施。
清单许可适用
-/
def check_b1ab4f580d0f_23 : Rule := ⟨.option, "实施教育督导，可以采取以下措施：", ["要求被督导单位就督导事项有关问题作出说明", "查阅、复制财务账目和与督导事项有关的其他文件、档案等资料", "参加教育、教学活动或者进行其他现场考察", "参加有关工作会议或者组织召开座谈会", "通过问卷、测评、个别访谈等形式开展调查", "法律、法规和国家、省、市规定的其他督导措施"]⟩
theorem rule_b1ab4f580d0f_23 (e : Evidence) (k : Nat) (s : String)
    (h : check_b1ab4f580d0f_23.items[k]? = some s) (a : eligible e s) :
    review check_b1ab4f580d0f_23 e (k+1) = resolve .option (e.acted s) :=
  applicable check_b1ab4f580d0f_23 e k s h a
example : tests check_b1ab4f580d0f_23 =
    [.invalidIndex, .availableOption, .availableOption, .availableOption, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青岛市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0bcad1f96
原文节选
第三条（节选）　市、区（市）精神文明建设工作机构具体负责文明行为促进工作，履行以下职责：（一）拟定文明行为促进工作相关规划和计划；（二）指导、协调相关单位开展文明行为促进工作；（三）督促、检查文明行为促进工作落实情况；（四）督导相关单位受理并按照规定办理有关建议、投诉；（五）指导、协调新闻媒体开展文明行为促进工作新闻宣传和舆论监督；（六）其他有关文明行为促进工作。
清单职责适用
-/
def check_4d9f38e8a458_3 : Rule := ⟨.responsibility, "市、区（市）精神文明建设工作机构具体负责文明行为促进工作，履行以下职责：", ["拟定文明行为促进工作相关规划和计划", "指导、协调相关单位开展文明行为促进工作", "督促、检查文明行为促进工作落实情况", "督导相关单位受理并按照规定办理有关建议、投诉", "指导、协调新闻媒体开展文明行为促进工作新闻宣传和舆论监督", "其他有关文明行为促进工作"]⟩
theorem rule_4d9f38e8a458_3 (e : Evidence) (k : Nat) (s : String)
    (h : check_4d9f38e8a458_3.items[k]? = some s) (a : eligible e s) :
    review check_4d9f38e8a458_3 e (k+1) = resolve .responsibility (e.acted s) :=
  applicable check_4d9f38e8a458_3 e k s h a
example : tests check_4d9f38e8a458_3 =
    [.invalidIndex, .assignedResponsibility, .assignedResponsibility, .assignedResponsibility, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青岛市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192c2826b356bb5
原文节选
第十四条（节选）　物业服务用房由建设单位无偿提供，并应当符合下列配置要求：（一）建筑面积按照建设工程项目总建筑面积的千分之五配置，最少不低于一百平方米；（二）具备水、电、采光、通风等正常使用功能。
清单义务适用
-/
def check_8eaa158c8689_14 : Rule := ⟨.duty, "物业服务用房由建设单位无偿提供，并应当符合下列配置要求：", ["建筑面积按照建设工程项目总建筑面积的千分之五配置，最少不低于一百平方米", "具备水、电、采光、通风等正常使用功能"]⟩
theorem rule_8eaa158c8689_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_8eaa158c8689_14.items[k]? = some s) (a : eligible e s) :
    review check_8eaa158c8689_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_8eaa158c8689_14 e k s h a
example : tests check_8eaa158c8689_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

/- 《青岛市预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e0e4741fc0
原文节选
第十四条（节选）　使用专项资金的预算评审，应当包括以下内容：（一）设立有无依据、是否符合程序、有无明确时限；（二）项目实施的必要性、可行性，支出预算的合理性，绩效目标的规范性；（三）已设立专项资金上年度预算执行和绩效评价情况；（四）其他需要预算评审的内容。
清单义务适用
-/
def check_a4cb8e30f921_14 : Rule := ⟨.duty, "使用专项资金的预算评审，应当包括以下内容：", ["设立有无依据、是否符合程序、有无明确时限", "项目实施的必要性、可行性，支出预算的合理性，绩效目标的规范性", "已设立专项资金上年度预算执行和绩效评价情况", "其他需要预算评审的内容"]⟩
theorem rule_a4cb8e30f921_14 (e : Evidence) (k : Nat) (s : String)
    (h : check_a4cb8e30f921_14.items[k]? = some s) (a : eligible e s) :
    review check_a4cb8e30f921_14 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_a4cb8e30f921_14 e k s h a
example : tests check_a4cb8e30f921_14 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement
