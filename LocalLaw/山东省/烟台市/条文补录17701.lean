import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《烟台市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862eda2a01863534b74f26a5
原文节选
第十七条（节选）　房屋所有权人可以向城建档案机构、建设单位、设计单位、物业服务企业或者其他管理人查询房屋结构形式、设计工作年限和结构改造情况等基本事项，有关单位和个人应当积极配合查询。
相邻行为分别核对可选行为与义务
-/
def check_07aa9b60418a_17 : Rule :=
  ⟨⟨"房屋所有权人", .option, "向城建档案机构、建设单位、设计单位、物业服务企业或者其他管理人查询房屋结构形式、设计工作年限和结构改造情况等基本事项"⟩, ⟨"有关单位和个人", .duty, "积极配合查询"⟩⟩
theorem rule_07aa9b60418a_17 (a b : Evidence) :
    review check_07aa9b60418a_17 a b =
      (interpret check_07aa9b60418a_17.first.mode .yes, interpret check_07aa9b60418a_17.second.mode .yes) ↔
      (a.applies check_07aa9b60418a_17.first = .yes ∧ a.occurrence check_07aa9b60418a_17.first = .yes) ∧
      (b.applies check_07aa9b60418a_17.second = .yes ∧ b.occurrence check_07aa9b60418a_17.second = .yes) :=
  review_iff check_07aa9b60418a_17 a b
example : tests check_07aa9b60418a_17 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
