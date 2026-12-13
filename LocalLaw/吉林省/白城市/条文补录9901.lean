import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第二十四条（节选）　在确保城址安全的前提下，市、区人民政府可以鼓励社会力量参与城址的利用和运营管理，引导促进历史文化和旅游融合发展。
可选行为记录
-/
def check_ad708deb756c_24 : Rule :=
  ⟨"在确保城址安全的前提下，市、区人民政府", "鼓励社会力量参与城址的利用和运营管理，引导促进历史文化和旅游融合发展", .ordinary⟩
theorem rule_ad708deb756c_24 (e : Evidence) :
    (review check_ad708deb756c_24 e = success check_ad708deb756c_24.mode ↔
      e.scope check_ad708deb756c_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ad708deb756c_24 e = .yes ∧ e.actionRecord check_ad708deb756c_24.action = .yes) ∧
    (review check_ad708deb756c_24 e = .unused ↔
      e.scope check_ad708deb756c_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ad708deb756c_24 e, unused_iff check_ad708deb756c_24 e⟩
example : tests check_ad708deb756c_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第二十三条（节选）　市人民政府可以根据文明行为促进工作需要，对重点治理内容进行调整补充，报市人民代表大会常务委员会备案后适用本条例相关规定。
可选行为记录
-/
def check_54c40e0d3ebe_23 : Rule :=
  ⟨"市人民政府", "根据文明行为促进工作需要，对重点治理内容进行调整补充，报市人民代表大会常务委员会备案后适用本条例相关规定", .ordinary⟩
theorem rule_54c40e0d3ebe_23 (e : Evidence) :
    (review check_54c40e0d3ebe_23 e = success check_54c40e0d3ebe_23.mode ↔
      e.scope check_54c40e0d3ebe_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_54c40e0d3ebe_23 e = .yes ∧ e.actionRecord check_54c40e0d3ebe_23.action = .yes) ∧
    (review check_54c40e0d3ebe_23 e = .unused ↔
      e.scope check_54c40e0d3ebe_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_54c40e0d3ebe_23 e, unused_iff check_54c40e0d3ebe_23 e⟩
example : tests check_54c40e0d3ebe_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《白城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172dfdc97c41600
原文节选
第三十二条（节选）　承担文明行为促进工作职责的有关行政主管部门和单位，可以从热心公益的人员中聘请文明行为宣传员、劝导员，协助做好文明行为宣传和不文明行为劝阻工作。
可选行为记录
-/
def check_54c40e0d3ebe_32 : Rule :=
  ⟨"承担文明行为促进工作职责的有关行政主管部门和单位，", "从热心公益的人员中聘请文明行为宣传员、劝导员，协助做好文明行为宣传和不文明行为劝阻工作", .ordinary⟩
theorem rule_54c40e0d3ebe_32 (e : Evidence) :
    (review check_54c40e0d3ebe_32 e = success check_54c40e0d3ebe_32.mode ↔
      e.scope check_54c40e0d3ebe_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_54c40e0d3ebe_32 e = .yes ∧ e.actionRecord check_54c40e0d3ebe_32.action = .yes) ∧
    (review check_54c40e0d3ebe_32 e = .unused ↔
      e.scope check_54c40e0d3ebe_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_54c40e0d3ebe_32 e, unused_iff check_54c40e0d3ebe_32 e⟩
example : tests check_54c40e0d3ebe_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
