import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《本溪市城市规划管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732b963124
原文节选
第三十三条（节选）　在城市规划区内进行开山，采矿，挖取砂石、土方，围填水面和设置废渣、垃圾堆放场地等改变地形地貌活动，不得破坏城市环境，影响城市规划实施，有关部门须按城市规划的规定进行审批，城市规划行政主管部门有权进行监督，并会同有关部门检查及纠正。
相邻行为分别核对禁止与权利
-/
def check_2665932de1b0_33 : Rule :=
  ⟨⟨"在城市规划区内进行开山，采矿，挖取砂石、土方，围填水面和设置废渣、垃圾堆放场地等改变地形地貌活动，", .ban, "破坏城市环境，影响城市规划实施，有关部门须按城市规划的规定进行审批"⟩, ⟨"城市规划行政主管部门", .right, "进行监督，并会同有关部门检查及纠正"⟩⟩
theorem rule_2665932de1b0_33 (a b : Evidence) :
    review check_2665932de1b0_33 a b =
      (interpret check_2665932de1b0_33.first.mode .yes, interpret check_2665932de1b0_33.second.mode .yes) ↔
      (a.applies check_2665932de1b0_33.first = .yes ∧ a.occurrence check_2665932de1b0_33.first = .yes) ∧
      (b.applies check_2665932de1b0_33.second = .yes ∧ b.occurrence check_2665932de1b0_33.second = .yes) :=
  review_iff check_2665932de1b0_33 a b
example : tests check_2665932de1b0_33 =
    [.breach, .notExercised, .notSeen, .exercised, .pending, .pending, .outside, .outside,
     .pending, .pending, .exercised, .breach] := by rfl

end LocalLaw.Supplement
