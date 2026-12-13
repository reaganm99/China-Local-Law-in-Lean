import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《长春市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f69d4036ff
原文节选
第二十一条（节选）　轨道交通建设影响道路通行的，轨道交通建设单位应当向公安机关交通管理部门报告，公安机关交通管理部门应当组织制定交通疏解方案。
并列分句核对义务与义务
-/
def check_2ed894ca30c5_21 : Rule :=
  ⟨⟨"轨道交通建设影响道路通行的，轨道交通建设单位", .duty, "向公安机关交通管理部门报告"⟩, ⟨"公安机关交通管理部门", .duty, "组织制定交通疏解方案"⟩⟩
theorem rule_2ed894ca30c5_21 (a b : Evidence) :
    review check_2ed894ca30c5_21 a b =
      (interpret check_2ed894ca30c5_21.first.mode .yes, interpret check_2ed894ca30c5_21.second.mode .yes) ↔
      (a.applies check_2ed894ca30c5_21.first = .yes ∧ a.occurrence check_2ed894ca30c5_21.first = .yes) ∧
      (b.applies check_2ed894ca30c5_21.second = .yes ∧ b.occurrence check_2ed894ca30c5_21.second = .yes) :=
  review_iff check_2ed894ca30c5_21 a b
example : tests check_2ed894ca30c5_21 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《长春市陆生野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d689dce9026b
原文节选
第二十三条（节选）　任何组织和个人将野生动物放生至野外环境，应当按照野生动物保护主管部门的指引，选择适合放生地野外生存的当地物种，不得随意放生野生动物，避免造成他人人身、财产损害或者生态系统危害。
并列分句核对义务与禁止
-/
def check_0c94c44f86b9_23 : Rule :=
  ⟨⟨"任何组织和个人将野生动物放生至野外环境，", .duty, "按照野生动物保护主管部门的指引，选择适合放生地野外生存的当地物种"⟩, ⟨"", .ban, "随意放生野生动物，避免造成他人人身、财产损害或者生态系统危害"⟩⟩
theorem rule_0c94c44f86b9_23 (a b : Evidence) :
    review check_0c94c44f86b9_23 a b =
      (interpret check_0c94c44f86b9_23.first.mode .yes, interpret check_0c94c44f86b9_23.second.mode .yes) ↔
      (a.applies check_0c94c44f86b9_23.first = .yes ∧ a.occurrence check_0c94c44f86b9_23.first = .yes) ∧
      (b.applies check_0c94c44f86b9_23.second = .yes ∧ b.occurrence check_0c94c44f86b9_23.second = .yes) :=
  review_iff check_0c94c44f86b9_23 a b
example : tests check_0c94c44f86b9_23 =
    [.performed, .notSeen, .absent, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .performed] := by rfl

end LocalLaw.Supplement
