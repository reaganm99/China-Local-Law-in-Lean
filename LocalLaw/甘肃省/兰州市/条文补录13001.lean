import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第二十八条（节选）　供用水计量器具应当由法定的检定机构检定合格后方可使用，其安装位置应当便于读数、维修和更换。
同句分段核对义务与义务
-/
def check_e6bc8387b3b0_28 : Rule :=
  ⟨⟨"供用水计量器具", .duty, "由法定的检定机构检定合格后方可使用"⟩, ⟨"其安装位置", .duty, "便于读数、维修和更换"⟩⟩
theorem rule_e6bc8387b3b0_28 (a b : Evidence) :
    review check_e6bc8387b3b0_28 a b =
      (interpret check_e6bc8387b3b0_28.first.mode .yes, interpret check_e6bc8387b3b0_28.second.mode .yes) ↔
      (a.applies check_e6bc8387b3b0_28.first = .yes ∧ a.occurrence check_e6bc8387b3b0_28.first = .yes) ∧
      (b.applies check_e6bc8387b3b0_28.second = .yes ∧ b.occurrence check_e6bc8387b3b0_28.second = .yes) :=
  review_iff check_e6bc8387b3b0_28 a b
example : tests check_e6bc8387b3b0_28 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第三十二条（节选）　建设工程沿道路、铁路、轨道交通、河洪道、绿化带等公共用地安排建设的，建设单位应当按照规划要求代征以上公共用地，代征应当在建设工程规划竣工验收前完成，并向相关部门同步移交。
同句分段核对义务与义务
-/
def check_63e4f5ba690c_32 : Rule :=
  ⟨⟨"建设工程沿道路、铁路、轨道交通、河洪道、绿化带等公共用地安排建设的，建设单位", .duty, "按照规划要求代征以上公共用地"⟩, ⟨"代征", .duty, "在建设工程规划竣工验收前完成，并向相关部门同步移交"⟩⟩
theorem rule_63e4f5ba690c_32 (a b : Evidence) :
    review check_63e4f5ba690c_32 a b =
      (interpret check_63e4f5ba690c_32.first.mode .yes, interpret check_63e4f5ba690c_32.second.mode .yes) ↔
      (a.applies check_63e4f5ba690c_32.first = .yes ∧ a.occurrence check_63e4f5ba690c_32.first = .yes) ∧
      (b.applies check_63e4f5ba690c_32.second = .yes ∧ b.occurrence check_63e4f5ba690c_32.second = .yes) :=
  review_iff check_63e4f5ba690c_32 a b
example : tests check_63e4f5ba690c_32 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
