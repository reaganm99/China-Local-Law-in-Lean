import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《石家庄市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162506553bb3511
原文节选
第四十五条（节选）　供水单位应当按照国家规定的检测频次和项目对供水水质进行检测，并及时向城市供水主管部门报告水质检测情况，城市供水主管部门应当将水质信息在政府网站上进行公示，接受公众查询。
相邻行为分别核对义务与义务
-/
def check_6b8c23510926_45 : Rule :=
  ⟨⟨"供水单位", .duty, "按照国家规定的检测频次和项目对供水水质进行检测，并及时向城市供水主管部门报告水质检测情况"⟩, ⟨"城市供水主管部门", .duty, "将水质信息在政府网站上进行公示，接受公众查询"⟩⟩
theorem rule_6b8c23510926_45 (a b : Evidence) :
    review check_6b8c23510926_45 a b =
      (interpret check_6b8c23510926_45.first.mode .yes, interpret check_6b8c23510926_45.second.mode .yes) ↔
      (a.applies check_6b8c23510926_45.first = .yes ∧ a.occurrence check_6b8c23510926_45.first = .yes) ∧
      (b.applies check_6b8c23510926_45.second = .yes ∧ b.occurrence check_6b8c23510926_45.second = .yes) :=
  review_iff check_6b8c23510926_45 a b
example : tests check_6b8c23510926_45 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
