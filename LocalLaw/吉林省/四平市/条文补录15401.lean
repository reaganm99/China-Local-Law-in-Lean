import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《四平市市区住宅小区物业管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932
原文节选
第八条（节选）　物业服务人应当按照物业管理规范和标准提供物业服务，并遵守下列规定：（一）在住宅小区的显著位置，公示物业有偿服务的收费项目、收费标准、收费方式、服务标准和投诉电话等信息；（二）发现有安全风险隐患的，及时设置警示标志，采取措施排除隐患或者向有关专业机构报告；（三）对违法建设、私拉电线、占用消防车通道等违法行为进行劝阻、制止，向有关主管部门报告，并协助处理；（四）对属于建设单位保修责任的物业质量问题，应当及时通知建设单位维修处理；（五）执行政府依法实施的各项管理措施，积极配合开展相关工作；（六）法律法规规定的其他情形。
连续编号分项核对·列举事项的分项归属
-/
def check_b7b2a3de0bfb_8 : Rule :=
  ⟨"物业服务人应当按照物业管理规范和标准提供物业服务，并遵守下列规定：", .candidate, ["在住宅小区的显著位置，公示物业有偿服务的收费项目、收费标准、收费方式、服务标准和投诉电话等信息", "发现有安全风险隐患的，及时设置警示标志，采取措施排除隐患或者向有关专业机构报告", "对违法建设、私拉电线、占用消防车通道等违法行为进行劝阻、制止，向有关主管部门报告，并协助处理", "对属于建设单位保修责任的物业质量问题，应当及时通知建设单位维修处理", "执行政府依法实施的各项管理措施，积极配合开展相关工作", "法律法规规定的其他情形"]⟩
theorem rule_b7b2a3de0bfb_8 (e : Evidence) :
    confirmed check_b7b2a3de0bfb_8 e = true ↔ e.sameCase = true ∧ e.common check_b7b2a3de0bfb_8.head = .yes ∧
      (∃ s ∈ check_b7b2a3de0bfb_8.items, matched check_b7b2a3de0bfb_8 e s = true) ∧
      (requiresAll check_b7b2a3de0bfb_8.mode = true → ∀ s ∈ check_b7b2a3de0bfb_8.items, accounted check_b7b2a3de0bfb_8 e s = true) :=
  confirmed_iff check_b7b2a3de0bfb_8 e
set_option maxRecDepth 4096 in
example : tests check_b7b2a3de0bfb_8 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四平市爱国卫生条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b50018828eb748f2159
原文节选
第二十三条（节选）　市、县（市）区及乡（镇）人民政府应当加强和完善公共卫生设施建设，建立健全环境卫生长效管理机制，并按照下列规定组织开展城乡环境卫生综合整治：（一）对城市老旧小区、城乡结合部、背街小巷、建筑工地、集贸市场、小餐饮店、小作坊等重点区域或部位实施重点治理；（二）加强垃圾收集、运输设施设备和处置设施建设，实现城市生活垃圾减量化、资源化、无害化处理，开展农村垃圾源头减量、就地分类和资源化利用；（三）推进城市公共厕所改造升级和农村户用卫生厕所建设改造，推进学校厕所改造建设，提升规范化卫生管理水平，抓好粪污无害化处理。
连续编号分项核对·列举事项的分项归属
-/
def check_c2289e226f3f_23 : Rule :=
  ⟨"市、县（市）区及乡（镇）人民政府应当加强和完善公共卫生设施建设，建立健全环境卫生长效管理机制，并按照下列规定组织开展城乡环境卫生综合整治：", .candidate, ["对城市老旧小区、城乡结合部、背街小巷、建筑工地、集贸市场、小餐饮店、小作坊等重点区域或部位实施重点治理", "加强垃圾收集、运输设施设备和处置设施建设，实现城市生活垃圾减量化、资源化、无害化处理，开展农村垃圾源头减量、就地分类和资源化利用", "推进城市公共厕所改造升级和农村户用卫生厕所建设改造，推进学校厕所改造建设，提升规范化卫生管理水平，抓好粪污无害化处理"]⟩
theorem rule_c2289e226f3f_23 (e : Evidence) :
    confirmed check_c2289e226f3f_23 e = true ↔ e.sameCase = true ∧ e.common check_c2289e226f3f_23.head = .yes ∧
      (∃ s ∈ check_c2289e226f3f_23.items, matched check_c2289e226f3f_23 e s = true) ∧
      (requiresAll check_c2289e226f3f_23.mode = true → ∀ s ∈ check_c2289e226f3f_23.items, accounted check_c2289e226f3f_23 e s = true) :=
  confirmed_iff check_c2289e226f3f_23 e
set_option maxRecDepth 4096 in
example : tests check_c2289e226f3f_23 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四平市网络信息发布规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410a0583d4810
原文节选
第六条（节选）　防范和抵制发布含有下列内容的不良网络信息：（一）使用夸张标题，内容与标题严重不符的；（二）炒作绯闻、丑闻、劣迹等的；（三）不当评述自然灾害、重大事故等灾难的；（四）带有性暗示、性挑逗等易使人产生性联想的；（五）展现血腥、惊悚、残忍等致人身心不适的；（六）煽动人群歧视、地域歧视等的；（七）宣扬低俗、庸俗、媚俗内容的；（八）可能引发或者诱导未成年人模仿不安全行为、实施违反社会公德行为、产生极端情绪、不良嗜好等影响未成年人身心健康的；（九）其他对网络环境造成不良影响的内容。
连续编号分项核对·列举事项的分项归属
-/
def check_2241d44201ff_6 : Rule :=
  ⟨"防范和抵制发布含有下列内容的不良网络信息：", .candidate, ["使用夸张标题，内容与标题严重不符的", "炒作绯闻、丑闻、劣迹等的", "不当评述自然灾害、重大事故等灾难的", "带有性暗示、性挑逗等易使人产生性联想的", "展现血腥、惊悚、残忍等致人身心不适的", "煽动人群歧视、地域歧视等的", "宣扬低俗、庸俗、媚俗内容的", "可能引发或者诱导未成年人模仿不安全行为、实施违反社会公德行为、产生极端情绪、不良嗜好等影响未成年人身心健康的", "其他对网络环境造成不良影响的内容"]⟩
theorem rule_2241d44201ff_6 (e : Evidence) :
    confirmed check_2241d44201ff_6 e = true ↔ e.sameCase = true ∧ e.common check_2241d44201ff_6.head = .yes ∧
      (∃ s ∈ check_2241d44201ff_6.items, matched check_2241d44201ff_6 e s = true) ∧
      (requiresAll check_2241d44201ff_6.mode = true → ∀ s ∈ check_2241d44201ff_6.items, accounted check_2241d44201ff_6 e s = true) :=
  confirmed_iff check_2241d44201ff_6 e
set_option maxRecDepth 4096 in
example : tests check_2241d44201ff_6 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《四平市辽河流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a18b1b4515c
原文节选
第四条（节选）　市、县（市）区人民政府及其有关部门应当遵循对等原则，按照下列规定与长春市、辽源市、铁岭市、通辽市（以下简称毗邻市）开展辽河流域保护联动和协商：（一）根据实际需要组织召开或参加联席会议，通报保护情况，协调重大事项，解决全流域、跨区域重大涉水问题；（二）开展水生态环境风险联合防控及突发水污染事件应急演练，发生或者可能发生跨界突发水污染事件时，及时通报情况、联动处置，预防和控制污染；（三）加强河流考核断面等重点水域执法协作，定期联合开展监督检查，及时发现、清理整治非法排污、设障、捕捞、养殖、采砂、围垦、侵占水域岸线等行为；（四）推进河道治理及采砂、岸线管理、出境断面水质、重点水污染物排放总量控制指标、行政执法等信息互通共享。
连续编号分项核对·列举事项的分项归属
-/
def check_de4a95e35f95_4 : Rule :=
  ⟨"市、县（市）区人民政府及其有关部门应当遵循对等原则，按照下列规定与长春市、辽源市、铁岭市、通辽市（以下简称毗邻市）开展辽河流域保护联动和协商：", .candidate, ["根据实际需要组织召开或参加联席会议，通报保护情况，协调重大事项，解决全流域、跨区域重大涉水问题", "开展水生态环境风险联合防控及突发水污染事件应急演练，发生或者可能发生跨界突发水污染事件时，及时通报情况、联动处置，预防和控制污染", "加强河流考核断面等重点水域执法协作，定期联合开展监督检查，及时发现、清理整治非法排污、设障、捕捞、养殖、采砂、围垦、侵占水域岸线等行为", "推进河道治理及采砂、岸线管理、出境断面水质、重点水污染物排放总量控制指标、行政执法等信息互通共享"]⟩
theorem rule_de4a95e35f95_4 (e : Evidence) :
    confirmed check_de4a95e35f95_4 e = true ↔ e.sameCase = true ∧ e.common check_de4a95e35f95_4.head = .yes ∧
      (∃ s ∈ check_de4a95e35f95_4.items, matched check_de4a95e35f95_4 e s = true) ∧
      (requiresAll check_de4a95e35f95_4.mode = true → ∀ s ∈ check_de4a95e35f95_4.items, accounted check_de4a95e35f95_4 e s = true) :=
  confirmed_iff check_de4a95e35f95_4 e
set_option maxRecDepth 4096 in
example : tests check_de4a95e35f95_4 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
