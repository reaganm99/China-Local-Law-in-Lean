import LocalLaw.SeparateClauses

/- 分别核对两段明示的义务或禁止，按原文各自的主体、应当或不得的行为作判断。
同一单位可能兼具两种身份。逗号后紧接“不得”时沿用前段主体。不同分句的地域、资格、时点、行为限定和例外须分别核实。
行为发生按肯定事实输入，禁止分句反向判断。仅一段已有结论时仍保留另一段的待核结果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.SeparateClauses

/- 《江门市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176218a33e844c7
原文节选
第二十一条（节选）　城乡规划主管部门应当做好历史建筑图片影像资料留存和建筑测绘工作，对历史建筑座落位置、占地面积、建筑面积、保存现状、环境状况等内容予以详细登记。城乡建设档案管理机构应当征集、接收历史建筑实物档案和建设档案，完善档案管理、查询、利用制度，实现信息共享。
两项义务分句核对
-/
def check_0e2108622560_21 : Rule :=
  ⟨⟨"城乡规划主管部门", .must, "做好历史建筑图片影像资料留存和建筑测绘工作，对历史建筑座落位置、占地面积、建筑面积、保存现状、环境状况等内容予以详细登记"⟩, ⟨"城乡建设档案管理机构", .must, "征集、接收历史建筑实物档案和建设档案，完善档案管理、查询、利用制度，实现信息共享"⟩⟩
theorem rule_0e2108622560_21 (e : Evidence) :
    review check_0e2108622560_21 e = (.satisfied, .satisfied) ↔
      (e.applies true check_0e2108622560_21.first = .yes ∧ e.happened true check_0e2108622560_21.first = desired .must) ∧
      (e.applies false check_0e2108622560_21.second = .yes ∧ e.happened false check_0e2108622560_21.second = desired .must) :=
  both_iff check_0e2108622560_21 e
example : tests check_0e2108622560_21 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

/- 《江门市新会陈皮保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4dd99a81d8e
原文节选
第十七条（节选）　新会柑、新会陈皮地理标志产品管理机构应当对地理标志产品专用标志的印刷、发放、数量、使用情况等进行日常监督管理。地理标志产品管理机构应当根据实际情况控制专用标志的使用数量。
两项义务分句核对
-/
def check_ff05701a1763_17 : Rule :=
  ⟨⟨"新会柑、新会陈皮地理标志产品管理机构", .must, "对地理标志产品专用标志的印刷、发放、数量、使用情况等进行日常监督管理"⟩, ⟨"地理标志产品管理机构", .must, "根据实际情况控制专用标志的使用数量"⟩⟩
theorem rule_ff05701a1763_17 (e : Evidence) :
    review check_ff05701a1763_17 e = (.satisfied, .satisfied) ↔
      (e.applies true check_ff05701a1763_17.first = .yes ∧ e.happened true check_ff05701a1763_17.first = desired .must) ∧
      (e.applies false check_ff05701a1763_17.second = .yes ∧ e.happened false check_ff05701a1763_17.second = desired .must) :=
  both_iff check_ff05701a1763_17 e
example : tests check_ff05701a1763_17 =
    [.satisfied, .satisfied, .missing, .missing, .satisfied, .satisfied, .satisfied, .outside, .outside, .satisfied,
     .pending, .satisfied, .pending, .satisfied, .satisfied, .pending, .satisfied, .pending] := by rfl

end LocalLaw.Supplement
