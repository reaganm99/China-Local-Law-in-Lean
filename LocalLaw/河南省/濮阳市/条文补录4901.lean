import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《濮阳市不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168
原文节选
第六条（节选）　国家机关、社会团体、企事业单位、基层群众性自治组织应当开展不可降解一次性塑料制品污染防治的宣传活动，引导公众使用可降解塑料制品、纸制品、布制品等替代品，增强生态环境保护和节约资源意识，推动形成绿色低碳生活方式。学校应当开展不可降解一次性塑料制品污染防治知识普及教育。
两项义务分句核对
-/
def check_d798d109d404_6 : Rule :=
  ⟨⟨"国家机关、社会团体、企事业单位、基层群众性自治组织", .must, "开展不可降解一次性塑料制品污染防治的宣传活动，引导公众使用可降解塑料制品、纸制品、布制品等替代品，增强生态环境保护和节约资源意识，推动形成绿色低碳生活方式"⟩, ⟨"学校", .must, "开展不可降解一次性塑料制品污染防治知识普及教育"⟩⟩
theorem rule_d798d109d404_6 (e : Evidence) :
    review check_d798d109d404_6 e = (.satisfied, .satisfied) ↔
      (e.applies true check_d798d109d404_6.first = .yes ∧ e.happened true check_d798d109d404_6.first = desired .must) ∧
      (e.applies false check_d798d109d404_6.second = .yes ∧ e.happened false check_d798d109d404_6.second = desired .must) :=
  both_iff check_d798d109d404_6 e
example : tests check_d798d109d404_6 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《濮阳市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e34b0b9658b
原文节选
第十条（节选）　市、卫河流域县人民政府及卫河河务部门应当运用网络技术和科技手段，在卫河主要支流汇入口、入河排污口以及行政区划交界断面等场所设置视频监控、遥感监测等设备。市、卫河流域县人民政府及其有关部门应当与毗邻的同级人民政府及其有关部门建立健全卫河流域生态环境、水资源、水文、气象、水灾害等监测网络体系和信息共享系统，加强水质、水量等水情监测站点的统筹布局和联合监测，实现信息共享。
两项义务分句核对
-/
def check_ade3587b5d82_10 : Rule :=
  ⟨⟨"市、卫河流域县人民政府及卫河河务部门", .must, "运用网络技术和科技手段，在卫河主要支流汇入口、入河排污口以及行政区划交界断面等场所设置视频监控、遥感监测等设备"⟩, ⟨"市、卫河流域县人民政府及其有关部门", .must, "与毗邻的同级人民政府及其有关部门建立健全卫河流域生态环境、水资源、水文、气象、水灾害等监测网络体系和信息共享系统，加强水质、水量等水情监测站点的统筹布局和联合监测，实现信息共享"⟩⟩
theorem rule_ade3587b5d82_10 (e : Evidence) :
    review check_ade3587b5d82_10 e = (.satisfied, .satisfied) ↔
      (e.applies true check_ade3587b5d82_10.first = .yes ∧ e.happened true check_ade3587b5d82_10.first = desired .must) ∧
      (e.applies false check_ade3587b5d82_10.second = .yes ∧ e.happened false check_ade3587b5d82_10.second = desired .must) :=
  both_iff check_ade3587b5d82_10 e
example : tests check_ade3587b5d82_10 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
