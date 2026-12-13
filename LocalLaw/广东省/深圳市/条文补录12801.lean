import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第十一条（节选）　义工享有如下权利：（一）自愿加入或者退出义工服务组织；（二）参加义工服务组织开展的服务活动；（三）要求获得义工服务必需的条件和必要的保障；（四）请求义工服务组织帮助解决在义工服务期间遇到的实际困难；（五）对义工服务组织提出建议、批评与监督；（六）有困难时优先得到义工服务。
列举事项的分项归属
-/
def check_859ead5dff3e_11 : Rule :=
  ⟨"义工享有如下权利：", .candidate, ["自愿加入或者退出义工服务组织", "参加义工服务组织开展的服务活动", "要求获得义工服务必需的条件和必要的保障", "请求义工服务组织帮助解决在义工服务期间遇到的实际困难", "对义工服务组织提出建议、批评与监督", "有困难时优先得到义工服务"]⟩
theorem rule_859ead5dff3e_11 (e : Evidence) :
    confirmed check_859ead5dff3e_11 e = true ↔ e.sameCase = true ∧ e.common check_859ead5dff3e_11.head = .yes ∧
      (∃ s ∈ check_859ead5dff3e_11.items, matched check_859ead5dff3e_11 e s = true) ∧
      (requiresAll check_859ead5dff3e_11.mode = true → ∀ s ∈ check_859ead5dff3e_11.items, accounted check_859ead5dff3e_11 e s = true) :=
  confirmed_iff check_859ead5dff3e_11 e
set_option maxRecDepth 4096 in
example : tests check_859ead5dff3e_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第十七条（节选）　义工服务组织的职责如下：（一）建立义工服务活动的规章、制度；（二）建立、健全义工和义工服务活动的档案制度；（三）义工的招募、培训、指导、管理、监督和表彰；（四）组织开展义工服务活动；（五）义工服务工作的宣传与交流；（六）对义工服务提供必要保障。
职责清单中适用项目的记录
-/
def check_859ead5dff3e_17 : Rule :=
  ⟨"义工服务组织的职责如下：", .role, ["建立义工服务活动的规章、制度", "建立、健全义工和义工服务活动的档案制度", "义工的招募、培训、指导、管理、监督和表彰", "组织开展义工服务活动", "义工服务工作的宣传与交流", "对义工服务提供必要保障"]⟩
theorem rule_859ead5dff3e_17 (e : Evidence) :
    confirmed check_859ead5dff3e_17 e = true ↔ e.sameCase = true ∧ e.common check_859ead5dff3e_17.head = .yes ∧
      (∃ s ∈ check_859ead5dff3e_17.items, matched check_859ead5dff3e_17 e s = true) ∧
      (requiresAll check_859ead5dff3e_17.mode = true → ∀ s ∈ check_859ead5dff3e_17.items, accounted check_859ead5dff3e_17 e s = true) :=
  confirmed_iff check_859ead5dff3e_17 e
set_option maxRecDepth 4096 in
example : tests check_859ead5dff3e_17 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《深圳市员工工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc4885b332ea9
原文节选
第三十三条（节选）　用人单位依法从员工工资中代扣或者代缴下列费用：（一）员工本人工资的个人所得税；（二）员工个人负担的社会保险费；（三）协助执行法院判决、裁定由员工负担的抚养费、扶养费、赡养费；（四）法律、法规规定应当由用人单位从员工工资中代扣或者代缴的其他费用。
列举事项的分项归属
-/
def check_6ddc9235b69d_33 : Rule :=
  ⟨"用人单位依法从员工工资中代扣或者代缴下列费用：", .candidate, ["员工本人工资的个人所得税", "员工个人负担的社会保险费", "协助执行法院判决、裁定由员工负担的抚养费、扶养费、赡养费", "法律、法规规定应当由用人单位从员工工资中代扣或者代缴的其他费用"]⟩
theorem rule_6ddc9235b69d_33 (e : Evidence) :
    confirmed check_6ddc9235b69d_33 e = true ↔ e.sameCase = true ∧ e.common check_6ddc9235b69d_33.head = .yes ∧
      (∃ s ∈ check_6ddc9235b69d_33.items, matched check_6ddc9235b69d_33 e s = true) ∧
      (requiresAll check_6ddc9235b69d_33.mode = true → ∀ s ∈ check_6ddc9235b69d_33.items, accounted check_6ddc9235b69d_33 e s = true) :=
  confirmed_iff check_6ddc9235b69d_33 e
set_option maxRecDepth 4096 in
example : tests check_6ddc9235b69d_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第十条（节选）　职业训练的行业协会是职业训练机构的自律性组织，行业协会的机构运作、会员的权利义务由其章程规定，主要职责如下：（一）贯彻实施有关职业训练的法律、法规；（二）制订实施职业训练发展规划的具体方案和办法；（三）指导职业训练的专业设置和发展方向；（四）制定职业训练的从业规则；（五）反映会员的意见和要求，维护会员的合法权益；（六）办理劳动部门委托的事项。
职责清单中适用项目的记录
-/
def check_7dfff63d680e_10 : Rule :=
  ⟨"职业训练的行业协会是职业训练机构的自律性组织，行业协会的机构运作、会员的权利义务由其章程规定，主要职责如下：", .role, ["贯彻实施有关职业训练的法律、法规", "制订实施职业训练发展规划的具体方案和办法", "指导职业训练的专业设置和发展方向", "制定职业训练的从业规则", "反映会员的意见和要求，维护会员的合法权益", "办理劳动部门委托的事项"]⟩
theorem rule_7dfff63d680e_10 (e : Evidence) :
    confirmed check_7dfff63d680e_10 e = true ↔ e.sameCase = true ∧ e.common check_7dfff63d680e_10.head = .yes ∧
      (∃ s ∈ check_7dfff63d680e_10.items, matched check_7dfff63d680e_10 e s = true) ∧
      (requiresAll check_7dfff63d680e_10.mode = true → ∀ s ∈ check_7dfff63d680e_10.items, accounted check_7dfff63d680e_10 e s = true) :=
  confirmed_iff check_7dfff63d680e_10 e
set_option maxRecDepth 4096 in
example : tests check_7dfff63d680e_10 =
    [true, false, false, false, false, false, false, false, true, false, false, false] := by rfl

/- 《深圳市职业训练条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3692e2270
原文节选
第十一条（节选）　企业事业单位、社会团体及其他社会组织和个人按照下列条件并经劳动部门批准，可以设立职业训练机构：（一）有组织机构和管理制度；（二）有与所申请从事的职业训练活动相适应的教师、管理人员；（三）有符合政府规定的场所、设施、设备；（四）有不少于十万元的办学资金；（五）符合政府制定的职业训练发展规划。
列举事项的分项归属
-/
def check_7dfff63d680e_11 : Rule :=
  ⟨"企业事业单位、社会团体及其他社会组织和个人按照下列条件并经劳动部门批准，可以设立职业训练机构：", .candidate, ["有组织机构和管理制度", "有与所申请从事的职业训练活动相适应的教师、管理人员", "有符合政府规定的场所、设施、设备", "有不少于十万元的办学资金", "符合政府制定的职业训练发展规划"]⟩
theorem rule_7dfff63d680e_11 (e : Evidence) :
    confirmed check_7dfff63d680e_11 e = true ↔ e.sameCase = true ∧ e.common check_7dfff63d680e_11.head = .yes ∧
      (∃ s ∈ check_7dfff63d680e_11.items, matched check_7dfff63d680e_11 e s = true) ∧
      (requiresAll check_7dfff63d680e_11.mode = true → ∀ s ∈ check_7dfff63d680e_11.items, accounted check_7dfff63d680e_11 e s = true) :=
  confirmed_iff check_7dfff63d680e_11 e
set_option maxRecDepth 4096 in
example : tests check_7dfff63d680e_11 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
