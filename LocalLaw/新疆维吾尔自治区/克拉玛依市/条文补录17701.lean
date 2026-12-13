import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《克拉玛依市城市道路交通秩序管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc571d2e4b83
原文节选
第十五条（节选）　不符合国家标准的电动三轮车、电动四轮车不得在城市道路上行驶，公安机关交通管理部门可以引导所有权人通过报废、拆解、换购等方式处理上述车辆。
相邻行为分别核对禁止与可选行为
-/
def check_d722b24661b9_15 : Rule :=
  ⟨⟨"不符合国家标准的电动三轮车、电动四轮车", .ban, "在城市道路上行驶"⟩, ⟨"公安机关交通管理部门", .option, "引导所有权人通过报废、拆解、换购等方式处理上述车辆"⟩⟩
theorem rule_d722b24661b9_15 (a b : Evidence) :
    review check_d722b24661b9_15 a b =
      (interpret check_d722b24661b9_15.first.mode .yes, interpret check_d722b24661b9_15.second.mode .yes) ↔
      (a.applies check_d722b24661b9_15.first = .yes ∧ a.occurrence check_d722b24661b9_15.first = .yes) ∧
      (b.applies check_d722b24661b9_15.second = .yes ∧ b.occurrence check_d722b24661b9_15.second = .yes) :=
  review_iff check_d722b24661b9_15 a b
example : tests check_d722b24661b9_15 =
    [.breach, .unused, .notSeen, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .breach] := by rfl

end LocalLaw.Supplement
