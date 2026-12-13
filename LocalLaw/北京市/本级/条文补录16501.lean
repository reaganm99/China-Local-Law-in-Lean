import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《北京市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f691a4a019f6e28d3f21876
原文节选
第六十二条（节选）　饮用水水源受到污染可能威胁供水安全的，生态环境部门应当责令有关单位采取停止或者减少排放水污染物等措施，当地人民政府应当视情况采取停止取水等应急措施。
并列分句核对义务与义务
-/
def check_c07088b7d566_62 : Rule :=
  ⟨⟨"饮用水水源受到污染可能威胁供水安全的，生态环境部门", .duty, "责令有关单位采取停止或者减少排放水污染物等措施"⟩, ⟨"当地人民政府", .duty, "视情况采取停止取水等应急措施"⟩⟩
theorem rule_c07088b7d566_62 (a b : Evidence) :
    review check_c07088b7d566_62 a b =
      (interpret check_c07088b7d566_62.first.mode .yes, interpret check_c07088b7d566_62.second.mode .yes) ↔
      (a.applies check_c07088b7d566_62.first = .yes ∧ a.occurrence check_c07088b7d566_62.first = .yes) ∧
      (b.applies check_c07088b7d566_62.second = .yes ∧ b.occurrence check_c07088b7d566_62.second = .yes) :=
  review_iff check_c07088b7d566_62 a b
example : tests check_c07088b7d566_62 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《北京市道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081817c793497017c81fd159234bc
原文节选
第二十八条（节选）　当维持城市正常运行所需物资的运输受到影响时，市交通主管部门所属的道路运输管理机构可以会同有关部门采取应急运输保障措施，道路运输经营者应当配合并服从调度指挥。
并列分句核对可选行为与义务
-/
def check_80728dd05c7f_28 : Rule :=
  ⟨⟨"当维持城市正常运行所需物资的运输受到影响时，市交通主管部门所属的道路运输管理机构", .option, "会同有关部门采取应急运输保障措施"⟩, ⟨"道路运输经营者", .duty, "配合并服从调度指挥"⟩⟩
theorem rule_80728dd05c7f_28 (a b : Evidence) :
    review check_80728dd05c7f_28 a b =
      (interpret check_80728dd05c7f_28.first.mode .yes, interpret check_80728dd05c7f_28.second.mode .yes) ↔
      (a.applies check_80728dd05c7f_28.first = .yes ∧ a.occurrence check_80728dd05c7f_28.first = .yes) ∧
      (b.applies check_80728dd05c7f_28.second = .yes ∧ b.occurrence check_80728dd05c7f_28.second = .yes) :=
  review_iff check_80728dd05c7f_28 a b
example : tests check_80728dd05c7f_28 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
