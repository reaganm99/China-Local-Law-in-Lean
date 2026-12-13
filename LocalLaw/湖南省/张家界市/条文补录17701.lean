import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《张家界市景区无障碍环境建设规定》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a6d5c33a117da
原文节选
第十二条（节选）　市、县（区）人民政府住房和城乡建设部门应当会同残疾人联合会、老龄协会等，对景区新建及改扩建无障碍设施进行体验，对无障碍环境建设情况提出意见和建议，有关部门和单位应当在一个月内答复和办理。
相邻行为分别核对义务与义务
-/
def check_50eba88030dc_12 : Rule :=
  ⟨⟨"市、县（区）人民政府住房和城乡建设部门", .duty, "会同残疾人联合会、老龄协会等，对景区新建及改扩建无障碍设施进行体验，对无障碍环境建设情况提出意见和建议"⟩, ⟨"有关部门和单位", .duty, "在一个月内答复和办理"⟩⟩
theorem rule_50eba88030dc_12 (a b : Evidence) :
    review check_50eba88030dc_12 a b =
      (interpret check_50eba88030dc_12.first.mode .yes, interpret check_50eba88030dc_12.second.mode .yes) ↔
      (a.applies check_50eba88030dc_12.first = .yes ∧ a.occurrence check_50eba88030dc_12.first = .yes) ∧
      (b.applies check_50eba88030dc_12.second = .yes ∧ b.occurrence check_50eba88030dc_12.second = .yes) :=
  review_iff check_50eba88030dc_12 a b
example : tests check_50eba88030dc_12 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
