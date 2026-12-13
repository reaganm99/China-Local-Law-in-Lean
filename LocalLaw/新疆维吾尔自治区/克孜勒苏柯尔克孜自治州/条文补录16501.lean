import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《克孜勒苏柯尔克孜自治州城市机动车停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191bc9b68d54c7e
原文节选
第十八条（节选）　州、县（市）人民政府住房和城乡建设主管部门应当会同公安机关交通管理部门建设统一的城市智慧停车服务管理平台，实时无偿向社会公众公布停车场分布位置、泊位数量、使用状况和收费标准等信息，相关单位和个人应当予以配合。
并列分句核对义务与义务
-/
def check_f50eb2e5cae2_18 : Rule :=
  ⟨⟨"州、县（市）人民政府住房和城乡建设主管部门", .duty, "会同公安机关交通管理部门建设统一的城市智慧停车服务管理平台，实时无偿向社会公众公布停车场分布位置、泊位数量、使用状况和收费标准等信息"⟩, ⟨"相关单位和个人", .duty, "予以配合"⟩⟩
theorem rule_f50eb2e5cae2_18 (a b : Evidence) :
    review check_f50eb2e5cae2_18 a b =
      (interpret check_f50eb2e5cae2_18.first.mode .yes, interpret check_f50eb2e5cae2_18.second.mode .yes) ↔
      (a.applies check_f50eb2e5cae2_18.first = .yes ∧ a.occurrence check_f50eb2e5cae2_18.first = .yes) ∧
      (b.applies check_f50eb2e5cae2_18.second = .yes ∧ b.occurrence check_f50eb2e5cae2_18.second = .yes) :=
  review_iff check_f50eb2e5cae2_18 a b
example : tests check_f50eb2e5cae2_18 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
