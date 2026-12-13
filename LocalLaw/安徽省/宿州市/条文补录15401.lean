import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《宿州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019081a55e002f8e
原文节选
第五条（节选）　下列公共场所禁止吸烟：（一）中小学校、幼儿园、托育机构和其他未成年人集中活动的场所；（二）妇幼保健院、儿童医院的室内外区域和其他各类医疗卫生机构的室内区域；（三）影剧院、音乐厅、展览馆、博物馆、美术馆、图书馆等公共文化场馆的室内区域；（四）商场、书店；（五）公共交通工具、电梯轿厢；（六）宾馆、酒店等住宿休息场所的大堂以及其他室内公共区域；（七）法律、法规、规章规定禁止吸烟的其他场所。
连续编号分项核对·列举禁令的行为命中
-/
def check_e0afbd5dfaa8_5 : Rule :=
  ⟨"下列公共场所禁止吸烟：", .prohibited, ["中小学校、幼儿园、托育机构和其他未成年人集中活动的场所", "妇幼保健院、儿童医院的室内外区域和其他各类医疗卫生机构的室内区域", "影剧院、音乐厅、展览馆、博物馆、美术馆、图书馆等公共文化场馆的室内区域", "商场、书店", "公共交通工具、电梯轿厢", "宾馆、酒店等住宿休息场所的大堂以及其他室内公共区域", "法律、法规、规章规定禁止吸烟的其他场所"]⟩
theorem rule_e0afbd5dfaa8_5 (e : Evidence) :
    confirmed check_e0afbd5dfaa8_5 e = true ↔ e.sameCase = true ∧ e.common check_e0afbd5dfaa8_5.head = .yes ∧
      (∃ s ∈ check_e0afbd5dfaa8_5.items, matched check_e0afbd5dfaa8_5 e s = true) ∧
      (requiresAll check_e0afbd5dfaa8_5.mode = true → ∀ s ∈ check_e0afbd5dfaa8_5.items, accounted check_e0afbd5dfaa8_5 e s = true) :=
  confirmed_iff check_e0afbd5dfaa8_5 e
set_option maxRecDepth 4096 in
example : tests check_e0afbd5dfaa8_5 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宿州市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010164cb1917e96f49
原文节选
第二十二条（节选）　城镇绿化养护管理责任按照下列规定确定：（一）公园绿地、风景林地、行道树及干道绿化带等，由城镇绿化行政主管部门负责；（二）各单位管界内的绿化，由该单位负责；（三）实行物业管理的居住区的绿地，由物业服务企业负责；未实行物业管理的居住区的绿地，由产权人或者街道办事处、镇人民政府负责；（四）铁路、公路、河道等管理范围内的防护绿地，根据职责分工由相应的主管部门负责；（五）建设项目用地范围内保留的绿地，在施工期间由施工单位负责；（六）苗圃、草圃和花圃等，由其经营者负责。
连续编号分项核对·列举事项的分项归属
-/
def check_1f22c159645e_22 : Rule :=
  ⟨"城镇绿化养护管理责任按照下列规定确定：", .candidate, ["公园绿地、风景林地、行道树及干道绿化带等，由城镇绿化行政主管部门负责", "各单位管界内的绿化，由该单位负责", "实行物业管理的居住区的绿地，由物业服务企业负责；未实行物业管理的居住区的绿地，由产权人或者街道办事处、镇人民政府负责", "铁路、公路、河道等管理范围内的防护绿地，根据职责分工由相应的主管部门负责", "建设项目用地范围内保留的绿地，在施工期间由施工单位负责", "苗圃、草圃和花圃等，由其经营者负责"]⟩
theorem rule_1f22c159645e_22 (e : Evidence) :
    confirmed check_1f22c159645e_22 e = true ↔ e.sameCase = true ∧ e.common check_1f22c159645e_22.head = .yes ∧
      (∃ s ∈ check_1f22c159645e_22.items, matched check_1f22c159645e_22 e s = true) ∧
      (requiresAll check_1f22c159645e_22.mode = true → ∀ s ∈ check_1f22c159645e_22.items, accounted check_1f22c159645e_22 e s = true) :=
  confirmed_iff check_1f22c159645e_22 e
set_option maxRecDepth 4096 in
example : tests check_1f22c159645e_22 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宿州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08534f8172d51
原文节选
第十四条（节选）　公民应当文明出行，并自觉遵守下列规定：（一）驾驶机动车按照规定礼让行人，低速通过积水路段，规范使用灯光和喇叭，不拨打接听手持电话、观看电视，不向车窗外吐痰、抛撒物品；（二）非机动车驾驶人、行人按照道路通行规定和交通信号灯指示通行，横过机动车道时应当走人行横道或者过街设施，遇机动车礼让时安全、快速通过；（三）车辆驾驶人、行人主动避让执行紧急任务的警车、消防车、救护车、工程救险车等；（四）公交车、出租车驾驶人谨慎安全驾驶，尊重乘客，关照老、幼、病、残、孕等特殊乘客；（五）保持机动车车身整洁，不违反规定喷涂、粘贴标识或者车身广告；（六）法律、法规的其他规定。
连续编号分项核对·逐项要求的履行记录
-/
def check_144c768c5c3d_14 : Rule :=
  ⟨"公民应当文明出行，并自觉遵守下列规定：", .duty, ["驾驶机动车按照规定礼让行人，低速通过积水路段，规范使用灯光和喇叭，不拨打接听手持电话、观看电视，不向车窗外吐痰、抛撒物品", "非机动车驾驶人、行人按照道路通行规定和交通信号灯指示通行，横过机动车道时应当走人行横道或者过街设施，遇机动车礼让时安全、快速通过", "车辆驾驶人、行人主动避让执行紧急任务的警车、消防车、救护车、工程救险车等", "公交车、出租车驾驶人谨慎安全驾驶，尊重乘客，关照老、幼、病、残、孕等特殊乘客", "保持机动车车身整洁，不违反规定喷涂、粘贴标识或者车身广告", "法律、法规的其他规定"]⟩
theorem rule_144c768c5c3d_14 (e : Evidence) :
    confirmed check_144c768c5c3d_14 e = true ↔ e.sameCase = true ∧ e.common check_144c768c5c3d_14.head = .yes ∧
      (∃ s ∈ check_144c768c5c3d_14.items, matched check_144c768c5c3d_14 e s = true) ∧
      (requiresAll check_144c768c5c3d_14.mode = true → ∀ s ∈ check_144c768c5c3d_14.items, accounted check_144c768c5c3d_14 e s = true) :=
  confirmed_iff check_144c768c5c3d_14 e
set_option maxRecDepth 4096 in
example : tests check_144c768c5c3d_14 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《宿州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194da18510074e7
原文节选
第三条（节选）　本条例所称淮海战役红色资源，是指与淮海战役相关的具有历史价值、纪念意义、教育意义的下列红色资源：（一）不可移动红色物质资源，包括重要旧址、遗址、代表性建筑、纪念设施或者场所，以及其他重要的不可移动红色物质资源；（二）可移动红色物质资源，包括重要档案、文献、手稿、实物、声像资料，以及其他代表性可移动红色物质资源；（三）红色非物质资源，包括英雄模范人物和集体的形象、事迹以及具有重要影响的文艺作品、口述记忆、红色地名等。
连续编号分项核对·列举事项的分项归属
-/
def check_194f2de6a466_3 : Rule :=
  ⟨"本条例所称淮海战役红色资源，是指与淮海战役相关的具有历史价值、纪念意义、教育意义的下列红色资源：", .candidate, ["不可移动红色物质资源，包括重要旧址、遗址、代表性建筑、纪念设施或者场所，以及其他重要的不可移动红色物质资源", "可移动红色物质资源，包括重要档案、文献、手稿、实物、声像资料，以及其他代表性可移动红色物质资源", "红色非物质资源，包括英雄模范人物和集体的形象、事迹以及具有重要影响的文艺作品、口述记忆、红色地名等"]⟩
theorem rule_194f2de6a466_3 (e : Evidence) :
    confirmed check_194f2de6a466_3 e = true ↔ e.sameCase = true ∧ e.common check_194f2de6a466_3.head = .yes ∧
      (∃ s ∈ check_194f2de6a466_3.items, matched check_194f2de6a466_3 e s = true) ∧
      (requiresAll check_194f2de6a466_3.mode = true → ∀ s ∈ check_194f2de6a466_3.items, accounted check_194f2de6a466_3 e s = true) :=
  confirmed_iff check_194f2de6a466_3 e
set_option maxRecDepth 4096 in
example : tests check_194f2de6a466_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《宿州市砀山酥梨产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019ba06aca404bb6
原文节选
第十五条（节选）　砀山县人民政府及其有关部门应当采取措施引导和支持砀山酥梨生产经营者通过下列途径，增加砀山酥梨附加值：（一）研发砀山酥梨冷藏保鲜技术；（二）开发砀山酥梨糖、酥梨膏、酥梨果脯、酥梨酒，以及药食同源等精深加工产品；（三）开展砀山酥梨果渣、果核等加工副产品综合利用研究；（四）根据食品消费新场景、新热点开发其他新产品。
连续编号分项核对·列举事项的分项归属
-/
def check_e0b3d5aa808d_15 : Rule :=
  ⟨"砀山县人民政府及其有关部门应当采取措施引导和支持砀山酥梨生产经营者通过下列途径，增加砀山酥梨附加值：", .candidate, ["研发砀山酥梨冷藏保鲜技术", "开发砀山酥梨糖、酥梨膏、酥梨果脯、酥梨酒，以及药食同源等精深加工产品", "开展砀山酥梨果渣、果核等加工副产品综合利用研究", "根据食品消费新场景、新热点开发其他新产品"]⟩
theorem rule_e0b3d5aa808d_15 (e : Evidence) :
    confirmed check_e0b3d5aa808d_15 e = true ↔ e.sameCase = true ∧ e.common check_e0b3d5aa808d_15.head = .yes ∧
      (∃ s ∈ check_e0b3d5aa808d_15.items, matched check_e0b3d5aa808d_15 e s = true) ∧
      (requiresAll check_e0b3d5aa808d_15.mode = true → ∀ s ∈ check_e0b3d5aa808d_15.items, accounted check_e0b3d5aa808d_15 e s = true) :=
  confirmed_iff check_e0b3d5aa808d_15 e
set_option maxRecDepth 4096 in
example : tests check_e0b3d5aa808d_15 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
