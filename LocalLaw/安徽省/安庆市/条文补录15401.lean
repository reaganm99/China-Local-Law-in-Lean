import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《安庆市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194da30b39748f0
原文节选
第六条（节选）　传统村落所在地村（居）民委员会履行以下职责：（一）参与传统村落保护实施方案编制与实施，做好传统村落保护、利用和宣传工作；（二）依法组织村（居）民会议或者村（居）民代表会议将传统村落保护事项纳入村规民约；（三）对有损毁危险的传统建筑进行登记，对已经坍塌、散落的传统建筑构件进行收集、保护，并及时向乡镇人民政府、街道办事处报告；（四）开展传统村落环境综合保护；（五）对违反传统村落保护规定的行为，进行劝阻制止，并及时向乡镇人民政府、街道办事处报告；（六）履行法律、法规规定的其他职责。
连续编号分项核对·职责清单中适用项目的记录
-/
def check_1e79e6de61e2_6 : Rule :=
  ⟨"传统村落所在地村（居）民委员会履行以下职责：", .role, ["参与传统村落保护实施方案编制与实施，做好传统村落保护、利用和宣传工作", "依法组织村（居）民会议或者村（居）民代表会议将传统村落保护事项纳入村规民约", "对有损毁危险的传统建筑进行登记，对已经坍塌、散落的传统建筑构件进行收集、保护，并及时向乡镇人民政府、街道办事处报告", "开展传统村落环境综合保护", "对违反传统村落保护规定的行为，进行劝阻制止，并及时向乡镇人民政府、街道办事处报告", "履行法律、法规规定的其他职责"]⟩
theorem rule_1e79e6de61e2_6 (e : Evidence) :
    confirmed check_1e79e6de61e2_6 e = true ↔ e.sameCase = true ∧ e.common check_1e79e6de61e2_6.head = .yes ∧
      (∃ s ∈ check_1e79e6de61e2_6.items, matched check_1e79e6de61e2_6 e s = true) ∧
      (requiresAll check_1e79e6de61e2_6.mode = true → ∀ s ∈ check_1e79e6de61e2_6.items, accounted check_1e79e6de61e2_6 e s = true) :=
  confirmed_iff check_1e79e6de61e2_6 e
set_option maxRecDepth 4096 in
example : tests check_1e79e6de61e2_6 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《安庆市花亭湖风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a5696b44fe4
原文节选
第二十一条（节选）　在风景区内进行下列活动，应当经风景区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：（一）设置、张贴商业广告；（二）举办大型游乐等活动；（三）在水体设置拦网、浮漂等设施；（四）专业养殖；引进、投放外来物种；（五）改变水资源、水环境自然状态的活动；（六）其他影响生态和景观的活动。
连续编号分项核对·列举事项的分项归属
-/
def check_d08131d3167d_21 : Rule :=
  ⟨"在风景区内进行下列活动，应当经风景区管理机构审核后，依照有关法律、法规的规定报有关主管部门批准：", .candidate, ["设置、张贴商业广告", "举办大型游乐等活动", "在水体设置拦网、浮漂等设施", "专业养殖；引进、投放外来物种", "改变水资源、水环境自然状态的活动", "其他影响生态和景观的活动"]⟩
theorem rule_d08131d3167d_21 (e : Evidence) :
    confirmed check_d08131d3167d_21 e = true ↔ e.sameCase = true ∧ e.common check_d08131d3167d_21.head = .yes ∧
      (∃ s ∈ check_d08131d3167d_21.items, matched check_d08131d3167d_21 e s = true) ∧
      (requiresAll check_d08131d3167d_21.mode = true → ∀ s ∈ check_d08131d3167d_21.items, accounted check_d08131d3167d_21 e s = true) :=
  confirmed_iff check_d08131d3167d_21 e
set_option maxRecDepth 4096 in
example : tests check_d08131d3167d_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安庆市黄梅戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda
原文节选
第三条（节选）　本条例所称的保护传承对象，包括下列具有历史、艺术价值的黄梅戏传统文化表现形式以及相关的实物和场所等：（一）黄梅戏声腔音乐和曲谱，黄梅戏剧目和剧本，黄梅戏表演艺术，与黄梅戏相关的传统习俗、艺术样式和制作技艺等；（二）与黄梅戏相关的行头、砌末等实物，以及演出场地场所、建筑和设施；（三）黄梅戏创作、演出、研究、教育、普及等活动以及文物、实物、资料的征集、收藏、展示等；（四）黄梅戏代表性传承人；（五）与黄梅戏相关的其他需要保护的对象。
连续编号分项核对·列举事项的分项归属
-/
def check_73100aae5da5_3 : Rule :=
  ⟨"本条例所称的保护传承对象，包括下列具有历史、艺术价值的黄梅戏传统文化表现形式以及相关的实物和场所等：", .candidate, ["黄梅戏声腔音乐和曲谱，黄梅戏剧目和剧本，黄梅戏表演艺术，与黄梅戏相关的传统习俗、艺术样式和制作技艺等", "与黄梅戏相关的行头、砌末等实物，以及演出场地场所、建筑和设施", "黄梅戏创作、演出、研究、教育、普及等活动以及文物、实物、资料的征集、收藏、展示等", "黄梅戏代表性传承人", "与黄梅戏相关的其他需要保护的对象"]⟩
theorem rule_73100aae5da5_3 (e : Evidence) :
    confirmed check_73100aae5da5_3 e = true ↔ e.sameCase = true ∧ e.common check_73100aae5da5_3.head = .yes ∧
      (∃ s ∈ check_73100aae5da5_3.items, matched check_73100aae5da5_3 e s = true) ∧
      (requiresAll check_73100aae5da5_3.mode = true → ∀ s ∈ check_73100aae5da5_3.items, accounted check_73100aae5da5_3 e s = true) :=
  confirmed_iff check_73100aae5da5_3 e
set_option maxRecDepth 4096 in
example : tests check_73100aae5da5_3 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《安庆市黄梅戏保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e7012ebc90bda
原文节选
第十三条（节选）　鼓励和支持公民、法人和其他组织以下列方式参与黄梅戏保护传承：（一）设立保护传承场所,展示传承项目；（二）捐赠黄梅戏史料、资料、文物、实物或者委托专业文化机构收藏保管、展出；（三）参与黄梅戏相关史料、实物的发掘、搜集抢救工作；（四）参与黄梅戏艺术创作生产、传播交流等活动；（五）捐资或者设立基金会,资助黄梅戏保护传承。
连续编号分项核对·列举事项的分项归属
-/
def check_73100aae5da5_13 : Rule :=
  ⟨"鼓励和支持公民、法人和其他组织以下列方式参与黄梅戏保护传承：", .candidate, ["设立保护传承场所,展示传承项目", "捐赠黄梅戏史料、资料、文物、实物或者委托专业文化机构收藏保管、展出", "参与黄梅戏相关史料、实物的发掘、搜集抢救工作", "参与黄梅戏艺术创作生产、传播交流等活动", "捐资或者设立基金会,资助黄梅戏保护传承"]⟩
theorem rule_73100aae5da5_13 (e : Evidence) :
    confirmed check_73100aae5da5_13 e = true ↔ e.sameCase = true ∧ e.common check_73100aae5da5_13.head = .yes ∧
      (∃ s ∈ check_73100aae5da5_13.items, matched check_73100aae5da5_13 e s = true) ∧
      (requiresAll check_73100aae5da5_13.mode = true → ∀ s ∈ check_73100aae5da5_13.items, accounted check_73100aae5da5_13 e s = true) :=
  confirmed_iff check_73100aae5da5_13 e
set_option maxRecDepth 4096 in
example : tests check_73100aae5da5_13 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
