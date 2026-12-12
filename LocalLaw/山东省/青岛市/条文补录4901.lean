import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《青岛市历史建筑和传统风貌建筑保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a018635273ea024f6
原文节选
第四十条（节选）　市、区（市）保护主管部门应当将认定的历史建筑和传统风貌建筑及其保护范围等相关信息及时与自然资源和规划部门共享。自然资源和规划部门应当在控制性详细规划修编时同步更新相关信息。
两项义务分句核对
-/
def check_be1e75f810e4_40 : Rule :=
  ⟨⟨"市、区（市）保护主管部门", .must, "将认定的历史建筑和传统风貌建筑及其保护范围等相关信息及时与自然资源和规划部门共享"⟩, ⟨"自然资源和规划部门", .must, "在控制性详细规划修编时同步更新相关信息"⟩⟩
theorem rule_be1e75f810e4_40 (e : Evidence) :
    review check_be1e75f810e4_40 e = (.satisfied, .satisfied) ↔
      (e.applies true check_be1e75f810e4_40.first = .yes ∧ e.happened true check_be1e75f810e4_40.first = desired .must) ∧
      (e.applies false check_be1e75f810e4_40.second = .yes ∧ e.happened false check_be1e75f810e4_40.second = desired .must) :=
  both_iff check_be1e75f810e4_40 e
example : tests check_be1e75f810e4_40 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《青岛市崂山风景区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301655646b46f0522
原文节选
第十七条（节选）　市、相关区人民政府应当完善风景区内的公共交通以及道路、供水、供气、供电等基础设施和公共服务设施。相关区人民政府应当逐步扩大公共排水管道覆盖范围，完善污水收集、处理设施，将风景区生产、生活污水纳入城市排水设施。
两项义务分句核对
-/
def check_2825c2053589_17 : Rule :=
  ⟨⟨"市、相关区人民政府", .must, "完善风景区内的公共交通以及道路、供水、供气、供电等基础设施和公共服务设施"⟩, ⟨"相关区人民政府", .must, "逐步扩大公共排水管道覆盖范围，完善污水收集、处理设施，将风景区生产、生活污水纳入城市排水设施"⟩⟩
theorem rule_2825c2053589_17 (e : Evidence) :
    review check_2825c2053589_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_2825c2053589_17.first = .yes ∧ e.happened true check_2825c2053589_17.first = desired .must) ∧
      (e.applies false check_2825c2053589_17.second = .yes ∧ e.happened false check_2825c2053589_17.second = desired .must) :=
  both_iff check_2825c2053589_17 e
example : tests check_2825c2053589_17 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《青岛市执法责任制工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837102a7693
原文节选
第四条（节选）　执法机关应当确定工作机构负责本机关实行执法责任制的具体工作。执法机关应当将法律、法规和规章规定的执法责任落实到相关的执法机构和执法岗位。
两项义务分句核对
-/
def check_10df6be815cc_4 : Rule :=
  ⟨⟨"执法机关", .must, "确定工作机构负责本机关实行执法责任制的具体工作"⟩, ⟨"执法机关", .must, "将法律、法规和规章规定的执法责任落实到相关的执法机构和执法岗位"⟩⟩
theorem rule_10df6be815cc_4 (e : Evidence) :
    review check_10df6be815cc_4 e = (.satisfied, .satisfied) ↔
      (e.applies true check_10df6be815cc_4.first = .yes ∧ e.happened true check_10df6be815cc_4.first = desired .must) ∧
      (e.applies false check_10df6be815cc_4.second = .yes ∧ e.happened false check_10df6be815cc_4.second = desired .must) :=
  both_iff check_10df6be815cc_4 e
example : tests check_10df6be815cc_4 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
