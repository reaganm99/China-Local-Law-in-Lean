import LocalLaw.EnumeratedTests

/- 按列举引导语和分项全文核对。需先核实共同前提、主体、例外、关联条件和各项的具体含义。
义务、职责和程序检查至少一个适用项有履行记录，且其余各项均有记录或确认不适用，未知不能代替排除。
择一事由、列举禁令及事项范围只确认命中的分项。候选事项的归属不推出授权或义务。
程序各步的先后、金额与后续法律效果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EnumeratedTests

/- 《铜仁古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017eeeb230352f4d
原文节选
第三十三条（节选）　鼓励、支持组织和个人在铜仁古城内依法从事下列行为：（一）开展古城游、红色游、文化游等特色旅游；（二）开设博物馆、非遗馆、图书馆、美术馆、陈列馆、纪念馆、科技馆；（三）开办红色革命教育、历史文化传承、生态环境保护等研学、培训机构；（四）建立影视制作、文艺创作等基地，发展文化创意产业；（五）制作、销售、展示传统手工艺品、民俗工艺品和纪念品；（六）经营传统中医药、健康养生行业；（七）经营特色美食、民宿、茶艺、酒吧；（八）组织赛龙舟、傩戏、龙灯钹等民族民间文艺表演；（九）其他有利于古城保护和历史文化传承、传播的活动。
连续编号分项核对·列举事项的分项归属
-/
def check_4e55d11009e5_33 : Rule :=
  ⟨"鼓励、支持组织和个人在铜仁古城内依法从事下列行为：", .candidate, ["开展古城游、红色游、文化游等特色旅游", "开设博物馆、非遗馆、图书馆、美术馆、陈列馆、纪念馆、科技馆", "开办红色革命教育、历史文化传承、生态环境保护等研学、培训机构", "建立影视制作、文艺创作等基地，发展文化创意产业", "制作、销售、展示传统手工艺品、民俗工艺品和纪念品", "经营传统中医药、健康养生行业", "经营特色美食、民宿、茶艺、酒吧", "组织赛龙舟、傩戏、龙灯钹等民族民间文艺表演", "其他有利于古城保护和历史文化传承、传播的活动"]⟩
theorem rule_4e55d11009e5_33 (e : Evidence) :
    confirmed check_4e55d11009e5_33 e = true ↔ e.sameCase = true ∧ e.common check_4e55d11009e5_33.head = .yes ∧
      (∃ s ∈ check_4e55d11009e5_33.items, matched check_4e55d11009e5_33 e s = true) ∧
      (requiresAll check_4e55d11009e5_33.mode = true → ∀ s ∈ check_4e55d11009e5_33.items, accounted check_4e55d11009e5_33 e s = true) :=
  confirmed_iff check_4e55d11009e5_33 e
set_option maxRecDepth 4096 in
example : tests check_4e55d11009e5_33 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《铜仁市传统村落保护发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060f84f01039c
原文节选
第七条（节选）　传统村落所在地村（居）民委员会做好下列工作：（一）参与传统村落保护发展规划的编制和实施，协助有关单位收集传统村落历史文化资料；（二）协助组织、引导村（居）民参与传统村落保护；（三）协助乡镇人民政府、街道办事处收集、保护已经坍塌、散落的传统建筑构件；（四）协助乡镇人民政府、街道办事处加强日常巡查，对违反消防安全规定、损坏传统建筑、破坏传统村落整体风貌等行为进行劝阻、制止，并及时向乡镇人民政府、街道办事处报告；（五）法律、法规规定的其他工作。
连续编号分项核对·列举事项的分项归属
-/
def check_04718a3f0212_7 : Rule :=
  ⟨"传统村落所在地村（居）民委员会做好下列工作：", .candidate, ["参与传统村落保护发展规划的编制和实施，协助有关单位收集传统村落历史文化资料", "协助组织、引导村（居）民参与传统村落保护", "协助乡镇人民政府、街道办事处收集、保护已经坍塌、散落的传统建筑构件", "协助乡镇人民政府、街道办事处加强日常巡查，对违反消防安全规定、损坏传统建筑、破坏传统村落整体风貌等行为进行劝阻、制止，并及时向乡镇人民政府、街道办事处报告", "法律、法规规定的其他工作"]⟩
theorem rule_04718a3f0212_7 (e : Evidence) :
    confirmed check_04718a3f0212_7 e = true ↔ e.sameCase = true ∧ e.common check_04718a3f0212_7.head = .yes ∧
      (∃ s ∈ check_04718a3f0212_7.items, matched check_04718a3f0212_7 e s = true) ∧
      (requiresAll check_04718a3f0212_7.mode = true → ∀ s ∈ check_04718a3f0212_7.items, accounted check_04718a3f0212_7 e s = true) :=
  confirmed_iff check_04718a3f0212_7 e
set_option maxRecDepth 4096 in
example : tests check_04718a3f0212_7 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

/- 《铜仁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40199096dcdf05421
原文节选
第二十一条（节选）　弘扬社会正气，鼓励和支持下列行为：（一）采取与自身能力相适应的方式，依法制止正在实施的违法犯罪、参加抢险救灾救人的见义勇为行为；（二）积极参与环境保护、赛会服务、文明劝导、医疗健康、法律援助、宣传宣讲等志愿服务活动；（三）积极参与扶贫、济困、扶老、救孤、恤病、助残、优抚、助学、赈灾等慈善公益活动；（四）拾金不昧，主动归还或者上交拾得遗失物；（五）法律、法规规定的其他行为。
连续编号分项核对·列举事项的分项归属
-/
def check_3a95945bff37_21 : Rule :=
  ⟨"弘扬社会正气，鼓励和支持下列行为：", .candidate, ["采取与自身能力相适应的方式，依法制止正在实施的违法犯罪、参加抢险救灾救人的见义勇为行为", "积极参与环境保护、赛会服务、文明劝导、医疗健康、法律援助、宣传宣讲等志愿服务活动", "积极参与扶贫、济困、扶老、救孤、恤病、助残、优抚、助学、赈灾等慈善公益活动", "拾金不昧，主动归还或者上交拾得遗失物", "法律、法规规定的其他行为"]⟩
theorem rule_3a95945bff37_21 (e : Evidence) :
    confirmed check_3a95945bff37_21 e = true ↔ e.sameCase = true ∧ e.common check_3a95945bff37_21.head = .yes ∧
      (∃ s ∈ check_3a95945bff37_21.items, matched check_3a95945bff37_21 e s = true) ∧
      (requiresAll check_3a95945bff37_21.mode = true → ∀ s ∈ check_3a95945bff37_21.items, accounted check_3a95945bff37_21 e s = true) :=
  confirmed_iff check_3a95945bff37_21 e
set_option maxRecDepth 4096 in
example : tests check_3a95945bff37_21 =
    [true, false, false, false, false, false, false, false, true, true, true, false] := by rfl

end LocalLaw.Supplement
