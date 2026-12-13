import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《泉州市华侨历史遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b72540397ff6
原文节选
第三条（节选）　本条例所称华侨历史遗存，是指在本市留存下来的见证各历史时期特别是近现代华侨生活、创业、奋斗以及参与国内革命、建设和改革等重要历史活动，反映华侨爱国爱乡、拼搏奋斗等精神，具有重要纪念意义、教育意义、历史价值或者艺术价值的史迹、代表性建筑、场所和文献资料、实物等，主要包括：（一）不可移动华侨历史遗存，如华侨的故（旧）居、祖厝、宗祠；侨批信局遗址；侨捐侨建工程；涉侨纪念堂馆、碑亭、烈士陵园等纪念设施或者场所。（二）可移动华侨历史遗存，如侨批、文书、书信、手稿、图书、音像、票据、证件、族谱等重要涉侨文献资料和实物。
按引导语核对前两项的归属
-/
def check_498a603c3610_3 : Rule :=
  ⟨"本条例所称华侨历史遗存，是指在本市留存下来的见证各历史时期特别是近现代华侨生活、创业、奋斗以及参与国内革命、建设和改革等重要历史活动，反映华侨爱国爱乡、拼搏奋斗等精神，具有重要纪念意义、教育意义、历史价值或者艺术价值的史迹、代表性建筑、场所和文献资料、实物等，主要包括", .member, "不可移动华侨历史遗存，如华侨的故（旧）居、祖厝、宗祠；侨批信局遗址；侨捐侨建工程；涉侨纪念堂馆、碑亭、烈士陵园等纪念设施或者场所", "可移动华侨历史遗存，如侨批、文书、书信、手稿、图书、音像、票据、证件、族谱等重要涉侨文献资料和实物"⟩
theorem rule_498a603c3610_3 (e : Evidence) (i : Position) :
    review check_498a603c3610_3 e i = .listed ↔
    e.applies check_498a603c3610_3 i (words check_498a603c3610_3 i) = .yes ∧
    e.fact check_498a603c3610_3 i (words check_498a603c3610_3 i) = .yes :=
  positive_iff check_498a603c3610_3 e i
example : tests check_498a603c3610_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第十条（节选）　自然资源和规划、住房和城乡建设主管部门按职权划定：（一）历史城区保护范围；（二）历史文化街区核心保护范围和建设控制地带；
按引导语核对前两项的归属
-/
def check_5233eeaf1b03_10 : Rule :=
  ⟨"自然资源和规划、住房和城乡建设主管部门按职权划定", .member, "历史城区保护范围", "历史文化街区核心保护范围和建设控制地带"⟩
theorem rule_5233eeaf1b03_10 (e : Evidence) (i : Position) :
    review check_5233eeaf1b03_10 e i = .listed ↔
    e.applies check_5233eeaf1b03_10 i (words check_5233eeaf1b03_10 i) = .yes ∧
    e.fact check_5233eeaf1b03_10 i (words check_5233eeaf1b03_10 i) = .yes :=
  positive_iff check_5233eeaf1b03_10 e i
example : tests check_5233eeaf1b03_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《泉州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d370744f93f9f
原文节选
第十八条（节选）　在历史城区、历史文化街区保护范围内，禁止进行下列活动：（一）开山、采石、采砂、开矿、毁林开荒等破坏传统格局和历史风貌的；（二）占用保护规划确定保留的园林绿地、古树名木、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_5233eeaf1b03_18 : Rule :=
  ⟨"在历史城区、历史文化街区保护范围内，禁止进行下列活动", .ban, "开山、采石、采砂、开矿、毁林开荒等破坏传统格局和历史风貌的", "占用保护规划确定保留的园林绿地、古树名木、河湖水系、道路等"⟩
theorem rule_5233eeaf1b03_18 (e : Evidence) (i : Position) :
    review check_5233eeaf1b03_18 e i = .prohibited ↔
    e.applies check_5233eeaf1b03_18 i (words check_5233eeaf1b03_18 i) = .yes ∧
    e.fact check_5233eeaf1b03_18 i (words check_5233eeaf1b03_18 i) = .yes :=
  positive_iff check_5233eeaf1b03_18 e i
example : tests check_5233eeaf1b03_18 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
