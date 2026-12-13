import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《大连市劳动和社会保险监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa0f8b3ad0
原文节选
第九条（节选）　检查内容：（一）招（聘）用劳动者情况；（二）订立和履行劳动合同、集体合同情况；（三）工作时间和休息、休假制度的执行情况；（四）给付劳动者工资情况；（五）参加社会保险、缴纳社会保险费和保障职工享受社会保险权利情况；（六）女职工、未成年工和残疾人员特殊保护情况；（七）劳动管理规章制度的制定情况；（八）社会职业技能考核鉴定机构对劳动者职业技能考核鉴定及发放证书的情况；（九）法律、法规规定有关劳动和社会保险监察的其他情况。
列举事项的分项归属
-/
def check_2b221d147d5a_9 : Rule :=
  ⟨"检查内容：", .candidate, ["招（聘）用劳动者情况", "订立和履行劳动合同、集体合同情况", "工作时间和休息、休假制度的执行情况", "给付劳动者工资情况", "参加社会保险、缴纳社会保险费和保障职工享受社会保险权利情况", "女职工、未成年工和残疾人员特殊保护情况", "劳动管理规章制度的制定情况", "社会职业技能考核鉴定机构对劳动者职业技能考核鉴定及发放证书的情况", "法律、法规规定有关劳动和社会保险监察的其他情况"]⟩
theorem rule_2b221d147d5a_9 (e : Evidence) :
    confirmed check_2b221d147d5a_9 e = true ↔ e.sameCase = true ∧ e.common check_2b221d147d5a_9.head = .yes ∧
      (∃ s ∈ check_2b221d147d5a_9.items, matched check_2b221d147d5a_9 e s = true) ∧
      (requiresAll check_2b221d147d5a_9.mode = true → ∀ s ∈ check_2b221d147d5a_9.items, accounted check_2b221d147d5a_9 e s = true) :=
  confirmed_iff check_2b221d147d5a_9 e
set_option maxRecDepth 4096 in
example : tests check_2b221d147d5a_9 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大连市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176df9fe3ce09da
原文节选
第十五条（节选）　详细规划的编制和审批应当符合下列规定：（一）市人民政府自然资源主管部门会同市辖区人民政府，根据市级国土空间总体规划、分区规划的要求，编制市辖区城镇开发边界内的详细规划，报市人民政府审批。（二）县（市）人民政府自然资源主管部门根据县级国土空间总体规划的要求，组织编制本行政区城镇开发边界内的详细规划，按照有关规定审批。（三）乡（镇）人民政府或者涉农街道办事处组织编制村庄规划，可以一个或者几个行政村为单元编制，报上一级人民政府审批；村庄规划报送审批前，应当按照法定程序在村内公示，报送审批时，应当附村民委员会审议意见和村民会议或者村民代表会议讨论通过的决议。
逐项要求的履行记录
-/
def check_a10de80f26eb_15 : Rule :=
  ⟨"详细规划的编制和审批应当符合下列规定：", .duty, ["市人民政府自然资源主管部门会同市辖区人民政府，根据市级国土空间总体规划、分区规划的要求，编制市辖区城镇开发边界内的详细规划，报市人民政府审批", "县（市）人民政府自然资源主管部门根据县级国土空间总体规划的要求，组织编制本行政区城镇开发边界内的详细规划，按照有关规定审批", "乡（镇）人民政府或者涉农街道办事处组织编制村庄规划，可以一个或者几个行政村为单元编制，报上一级人民政府审批；村庄规划报送审批前，应当按照法定程序在村内公示，报送审批时，应当附村民委员会审议意见和村民会议或者村民代表会议讨论通过的决议"]⟩
theorem rule_a10de80f26eb_15 (e : Evidence) :
    confirmed check_a10de80f26eb_15 e = true ↔ e.sameCase = true ∧ e.common check_a10de80f26eb_15.head = .yes ∧
      (∃ s ∈ check_a10de80f26eb_15.items, matched check_a10de80f26eb_15 e s = true) ∧
      (requiresAll check_a10de80f26eb_15.mode = true → ∀ s ∈ check_a10de80f26eb_15.items, accounted check_a10de80f26eb_15 e s = true) :=
  confirmed_iff check_a10de80f26eb_15 e
set_option maxRecDepth 4096 in
example : tests check_a10de80f26eb_15 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《大连市引水供水工程设施保护条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f01821a8fe2df0a5b
原文节选
第五条（节选）　引水供水工程设施的保护范围为：（一）暗渠和覆盖层厚度小于20米的隧洞覆盖面中心线两侧各30米区域；（二）取水头部、倒虹吸周边100米区域，各种阀门井室周边10米区域；（三）水库大坝及副坝周边400米区域；（四）独立的加压泵站、管理房站建筑物周边30米区域；（五）原水输水管道外壁两侧各10米区域；（六）海底输水管道外壁两侧，其中沿海宽阔海域为各500米、海湾等狭窄海域为各100米、海港区内为各50米区域。
列举事项的分项归属
-/
def check_f432d589e71f_5 : Rule :=
  ⟨"引水供水工程设施的保护范围为：", .candidate, ["暗渠和覆盖层厚度小于20米的隧洞覆盖面中心线两侧各30米区域", "取水头部、倒虹吸周边100米区域，各种阀门井室周边10米区域", "水库大坝及副坝周边400米区域", "独立的加压泵站、管理房站建筑物周边30米区域", "原水输水管道外壁两侧各10米区域", "海底输水管道外壁两侧，其中沿海宽阔海域为各500米、海湾等狭窄海域为各100米、海港区内为各50米区域"]⟩
theorem rule_f432d589e71f_5 (e : Evidence) :
    confirmed check_f432d589e71f_5 e = true ↔ e.sameCase = true ∧ e.common check_f432d589e71f_5.head = .yes ∧
      (∃ s ∈ check_f432d589e71f_5.items, matched check_f432d589e71f_5 e s = true) ∧
      (requiresAll check_f432d589e71f_5.mode = true → ∀ s ∈ check_f432d589e71f_5.items, accounted check_f432d589e71f_5 e s = true) :=
  confirmed_iff check_f432d589e71f_5 e
set_option maxRecDepth 4096 in
example : tests check_f432d589e71f_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《大连市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894462e74d1253
原文节选
第六十五条（节选）　物业服务企业有下列情形之一的，应当记入物业服务企业信用档案：（一）在物业管理招标投标活动中提供虚假信息骗取中标的；（二）未依照本条例规定履行物业承接查验义务且未在规定期限内改正的；（三）擅自提高物业服务收费标准的；（四）擅自将物业服务费用、停车服务费用、公共事业收费等捆绑收费的；（五）擅自处分属于业主共有部分的经营收益的；（六）擅自改变物业管理区域内物业服务用房、共用部位和共用设施设备用途的；（七）擅自管理应当属于业主共同管理的事项的；（八）擅自占用、挖掘物业管理区域内道路、场地，损害业主共同利益的；（九）以业主拖欠物业服务费用、不配合管理为由中断或者以限时限量等方式变相中断供水、供电、供气、供热的；（十）限制业主自主选择电信运营、装饰装修以及其他服务经营者的；（十一）泄露、出卖业主个人信息的；（十二）干扰和阻挠业主自治的；（十三）阻碍业主进入物业管理区域的；（十四）提供的物业服务质量明显不符合合同约定的；（十五）发现物业管理区域内的违法违规行为未予劝阻、制止并及时报告的；（十六）未依照本条例规定公示相关信息或者公示内容失实的；（十七）骗取、挪用或者侵占住宅专项维修资金的；（十八）物业服务合同终止后拒不退出物业管理区域，或者退出时未按照规定办理交接手续和移交资料的；（十九）法律法规规定的侵害业主权益的其他情形。
择一事由的触发
-/
def check_588eaf6617b7_65 : Rule :=
  ⟨"物业服务企业有下列情形之一的，应当记入物业服务企业信用档案：", .reason, ["在物业管理招标投标活动中提供虚假信息骗取中标的", "未依照本条例规定履行物业承接查验义务且未在规定期限内改正的", "擅自提高物业服务收费标准的", "擅自将物业服务费用、停车服务费用、公共事业收费等捆绑收费的", "擅自处分属于业主共有部分的经营收益的", "擅自改变物业管理区域内物业服务用房、共用部位和共用设施设备用途的", "擅自管理应当属于业主共同管理的事项的", "擅自占用、挖掘物业管理区域内道路、场地，损害业主共同利益的", "以业主拖欠物业服务费用、不配合管理为由中断或者以限时限量等方式变相中断供水、供电、供气、供热的", "限制业主自主选择电信运营、装饰装修以及其他服务经营者的", "泄露、出卖业主个人信息的", "干扰和阻挠业主自治的", "阻碍业主进入物业管理区域的", "提供的物业服务质量明显不符合合同约定的", "发现物业管理区域内的违法违规行为未予劝阻、制止并及时报告的", "未依照本条例规定公示相关信息或者公示内容失实的", "骗取、挪用或者侵占住宅专项维修资金的", "物业服务合同终止后拒不退出物业管理区域，或者退出时未按照规定办理交接手续和移交资料的", "法律法规规定的侵害业主权益的其他情形"]⟩
theorem rule_588eaf6617b7_65 (e : Evidence) :
    confirmed check_588eaf6617b7_65 e = true ↔ e.sameCase = true ∧ e.common check_588eaf6617b7_65.head = .yes ∧
      (∃ s ∈ check_588eaf6617b7_65.items, matched check_588eaf6617b7_65 e s = true) ∧
      (requiresAll check_588eaf6617b7_65.mode = true → ∀ s ∈ check_588eaf6617b7_65.items, accounted check_588eaf6617b7_65 e s = true) :=
  confirmed_iff check_588eaf6617b7_65 e
set_option maxRecDepth 4096 in
example : tests check_588eaf6617b7_65 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
