import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《龙岩市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e771473672e
原文节选
第三十七条（节选）　城市绿化主管部门因查处绿化违法行为工作需要，可以向公安、市场监督管理、交通运输等部门查询、复制与工作有关的材料，有关单位及其工作人员应当给予配合。
相邻行为分别核对可选行为与义务
-/
def check_27b322dc3cb1_37 : Rule :=
  ⟨⟨"城市绿化主管部门因查处绿化违法行为工作需要，", .option, "向公安、市场监督管理、交通运输等部门查询、复制与工作有关的材料"⟩, ⟨"有关单位及其工作人员", .duty, "给予配合"⟩⟩
theorem rule_27b322dc3cb1_37 (a b : Evidence) :
    review check_27b322dc3cb1_37 a b =
      (interpret check_27b322dc3cb1_37.first.mode .yes, interpret check_27b322dc3cb1_37.second.mode .yes) ↔
      (a.applies check_27b322dc3cb1_37.first = .yes ∧ a.occurrence check_27b322dc3cb1_37.first = .yes) ∧
      (b.applies check_27b322dc3cb1_37.second = .yes ∧ b.occurrence check_27b322dc3cb1_37.second = .yes) :=
  review_iff check_27b322dc3cb1_37 a b
example : tests check_27b322dc3cb1_37 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
