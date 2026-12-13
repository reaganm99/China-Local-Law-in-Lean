import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第十条（节选）　城市市容和环境卫生责任人应当依照城市容貌标准和城市环境卫生质量标准，做好责任区内的城市市容和环境卫生工作，对责任区内违反市容环境卫生管理秩序的行为，应当予以劝阻、制止，或者报请城市市容和环境卫生行政主管部门或街道办事处、乡（镇）人民政府处理。
相邻行为分别核对义务与义务
-/
def check_b29cbe1416e3_10 : Rule :=
  ⟨⟨"城市市容和环境卫生责任人", .duty, "依照城市容貌标准和城市环境卫生质量标准，做好责任区内的城市市容和环境卫生工作，对责任区内违反市容环境卫生管理秩序的行为"⟩, ⟨"", .duty, "予以劝阻、制止，或者报请城市市容和环境卫生行政主管部门或街道办事处、乡（镇）人民政府处理"⟩⟩
theorem rule_b29cbe1416e3_10 (a b : Evidence) :
    review check_b29cbe1416e3_10 a b =
      (interpret check_b29cbe1416e3_10.first.mode .yes, interpret check_b29cbe1416e3_10.second.mode .yes) ↔
      (a.applies check_b29cbe1416e3_10.first = .yes ∧ a.occurrence check_b29cbe1416e3_10.first = .yes) ∧
      (b.applies check_b29cbe1416e3_10.second = .yes ∧ b.occurrence check_b29cbe1416e3_10.second = .yes) :=
  review_iff check_b29cbe1416e3_10 a b
example : tests check_b29cbe1416e3_10 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第十四条（节选）　工业遗存的所有权人可以向所在地工业和信息化行政主管部门提出认定工业遗产的申请，其他单位或者个人可以向所在地工业和信息化行政主管部门推荐工业遗产。
相邻行为分别核对可选行为与可选行为
-/
def check_fe9b8ebaac3c_14 : Rule :=
  ⟨⟨"工业遗存的所有权人", .option, "向所在地工业和信息化行政主管部门提出认定工业遗产的申请"⟩, ⟨"其他单位或者个人", .option, "向所在地工业和信息化行政主管部门推荐工业遗产"⟩⟩
theorem rule_fe9b8ebaac3c_14 (a b : Evidence) :
    review check_fe9b8ebaac3c_14 a b =
      (interpret check_fe9b8ebaac3c_14.first.mode .yes, interpret check_fe9b8ebaac3c_14.second.mode .yes) ↔
      (a.applies check_fe9b8ebaac3c_14.first = .yes ∧ a.occurrence check_fe9b8ebaac3c_14.first = .yes) ∧
      (b.applies check_fe9b8ebaac3c_14.second = .yes ∧ b.occurrence check_fe9b8ebaac3c_14.second = .yes) :=
  review_iff check_fe9b8ebaac3c_14 a b
example : tests check_fe9b8ebaac3c_14 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
