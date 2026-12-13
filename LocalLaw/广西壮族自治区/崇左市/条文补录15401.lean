import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《崇左市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f37eb8e00c0
原文节选
第十八条（节选）　禁止在下列区域设置建筑垃圾消纳场：（一）自然保护区、风景名胜区、湿地公园、森林公园；（二）饮用水水源保护区；（三）基本农田保护区；（四）河流、湖泊、水库、渠道等保护范围；（五）溶洞区、活动断层区等地质灾害危险区；（六）法律、法规、规章规定的其他需要特别保护的区域。
连续编号分项核对·列举禁令的行为命中
-/
def check_7f7b2673f39b_18 : Rule :=
  ⟨"禁止在下列区域设置建筑垃圾消纳场：", .prohibited, ["自然保护区、风景名胜区、湿地公园、森林公园", "饮用水水源保护区", "基本农田保护区", "河流、湖泊、水库、渠道等保护范围", "溶洞区、活动断层区等地质灾害危险区", "法律、法规、规章规定的其他需要特别保护的区域"]⟩
theorem rule_7f7b2673f39b_18 (e : Evidence) :
    confirmed check_7f7b2673f39b_18 e = true ↔ e.sameCase = true ∧ e.common check_7f7b2673f39b_18.head = .yes ∧
      (∃ s ∈ check_7f7b2673f39b_18.items, matched check_7f7b2673f39b_18 e s = true) ∧
      (requiresAll check_7f7b2673f39b_18.mode = true → ∀ s ∈ check_7f7b2673f39b_18.items, accounted check_7f7b2673f39b_18 e s = true) :=
  confirmed_iff check_7f7b2673f39b_18 e
set_option maxRecDepth 4096 in
example : tests check_7f7b2673f39b_18 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《崇左市旅游民宿促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b2c1db852209
原文节选
第十二条（节选）　市、县级人民政府文化旅游主管部门应当支持旅游民宿行业协会通过下列方式促进旅游民宿行业发展：（一）制定行业服务规范；（二）组织开展旅游民宿相关业务、技能培训；（三）向有关部门反映旅游民宿经营者的意见和诉求；（四）调解旅游民宿经营活动中产生的纠纷。
连续编号分项核对·列举事项的分项归属
-/
def check_9d97705d184e_12 : Rule :=
  ⟨"市、县级人民政府文化旅游主管部门应当支持旅游民宿行业协会通过下列方式促进旅游民宿行业发展：", .candidate, ["制定行业服务规范", "组织开展旅游民宿相关业务、技能培训", "向有关部门反映旅游民宿经营者的意见和诉求", "调解旅游民宿经营活动中产生的纠纷"]⟩
theorem rule_9d97705d184e_12 (e : Evidence) :
    confirmed check_9d97705d184e_12 e = true ↔ e.sameCase = true ∧ e.common check_9d97705d184e_12.head = .yes ∧
      (∃ s ∈ check_9d97705d184e_12.items, matched check_9d97705d184e_12 e s = true) ∧
      (requiresAll check_9d97705d184e_12.mode = true → ∀ s ∈ check_9d97705d184e_12.items, accounted check_9d97705d184e_12 e s = true) :=
  confirmed_iff check_9d97705d184e_12 e
set_option maxRecDepth 4096 in
example : tests check_9d97705d184e_12 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
