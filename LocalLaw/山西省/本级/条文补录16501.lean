import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《山西省高速公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941a86f66f7311
原文节选
第四十三条（节选）　高速公路综合行政执法车辆应当经省人民政府交通运输主管部门批准，并设置统一的标志和示警灯，省公安机关交通管理部门应当为其办理登记手续。
并列分句核对义务与义务
-/
def check_bc3d1024eb4a_43 : Rule :=
  ⟨⟨"高速公路综合行政执法车辆", .duty, "经省人民政府交通运输主管部门批准，并设置统一的标志和示警灯"⟩, ⟨"省公安机关交通管理部门", .duty, "为其办理登记手续"⟩⟩
theorem rule_bc3d1024eb4a_43 (a b : Evidence) :
    review check_bc3d1024eb4a_43 a b =
      (interpret check_bc3d1024eb4a_43.first.mode .yes, interpret check_bc3d1024eb4a_43.second.mode .yes) ↔
      (a.applies check_bc3d1024eb4a_43.first = .yes ∧ a.occurrence check_bc3d1024eb4a_43.first = .yes) ∧
      (b.applies check_bc3d1024eb4a_43.second = .yes ∧ b.occurrence check_bc3d1024eb4a_43.second = .yes) :=
  review_iff check_bc3d1024eb4a_43 a b
example : tests check_bc3d1024eb4a_43 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
