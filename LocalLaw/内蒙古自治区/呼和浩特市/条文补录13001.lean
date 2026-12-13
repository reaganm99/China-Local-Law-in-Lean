import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《呼和浩特市实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2865d6067a9b
原文节选
第六条（节选）　市、旗县区人民政府应当重视和加强产业工人队伍建设改革工作，有关部门应当根据各自职责推动改革任务落实。
同句分段核对义务与义务
-/
def check_267bdf562330_6 : Rule :=
  ⟨⟨"市、旗县区人民政府", .duty, "重视和加强产业工人队伍建设改革工作"⟩, ⟨"有关部门", .duty, "根据各自职责推动改革任务落实"⟩⟩
theorem rule_267bdf562330_6 (a b : Evidence) :
    review check_267bdf562330_6 a b =
      (interpret check_267bdf562330_6.first.mode .yes, interpret check_267bdf562330_6.second.mode .yes) ↔
      (a.applies check_267bdf562330_6.first = .yes ∧ a.occurrence check_267bdf562330_6.first = .yes) ∧
      (b.applies check_267bdf562330_6.second = .yes ∧ b.occurrence check_267bdf562330_6.second = .yes) :=
  review_iff check_267bdf562330_6 a b
example : tests check_267bdf562330_6 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《呼和浩特市建设工程招标投标管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cbb0e6284259
原文节选
第三十五条（节选）　评标委员会经评审，认为所有投标文件都不符合招标文件要求的，可以否决所有投标，招标人应当重新组织招标。
同句分段核对可选行为与义务
-/
def check_ec59706402f5_35 : Rule :=
  ⟨⟨"评标委员会经评审，认为所有投标文件都不符合招标文件要求的，", .option, "否决所有投标"⟩, ⟨"招标人", .duty, "重新组织招标"⟩⟩
theorem rule_ec59706402f5_35 (a b : Evidence) :
    review check_ec59706402f5_35 a b =
      (interpret check_ec59706402f5_35.first.mode .yes, interpret check_ec59706402f5_35.second.mode .yes) ↔
      (a.applies check_ec59706402f5_35.first = .yes ∧ a.occurrence check_ec59706402f5_35.first = .yes) ∧
      (b.applies check_ec59706402f5_35.second = .yes ∧ b.occurrence check_ec59706402f5_35.second = .yes) :=
  review_iff check_ec59706402f5_35 a b
example : tests check_ec59706402f5_35 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
