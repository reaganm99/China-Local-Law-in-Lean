import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第四十条（节选）　市、县（市）区人民政府统计机构应当做好统计信息咨询服务工作，充分利用可以公开的社会经济信息为社会公众服务。
同句分段核对义务与可选行为
-/
def check_b878de13e74a_40 : Rule :=
  ⟨⟨"市、县（市）区人民政府统计机构", .duty, "做好统计信息咨询服务工作"⟩, ⟨"充分利用", .option, "公开的社会经济信息为社会公众服务"⟩⟩
theorem rule_b878de13e74a_40 (a b : Evidence) :
    review check_b878de13e74a_40 a b =
      (interpret check_b878de13e74a_40.first.mode .yes, interpret check_b878de13e74a_40.second.mode .yes) ↔
      (a.applies check_b878de13e74a_40.first = .yes ∧ a.occurrence check_b878de13e74a_40.first = .yes) ∧
      (b.applies check_b878de13e74a_40.second = .yes ∧ b.occurrence check_b878de13e74a_40.second = .yes) :=
  review_iff check_b878de13e74a_40 a b
example : tests check_b878de13e74a_40 =
    [.performed, .unused, .absent, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .performed] := by rfl

/- 《长春市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170850120710ca8
原文节选
第四十六条（节选）　市人民政府统计机构可以对本行政区域内统计机构和组织实施统计调查项目的政府有关部门进行统计工作巡查；县（市）区人民政府统计机构可以对本级人民政府有关部门和乡（镇）人民政府、街道办事处进行统计工作巡查。
同句分段核对可选行为与可选行为
-/
def check_b878de13e74a_46 : Rule :=
  ⟨⟨"市人民政府统计机构", .option, "对本行政区域内统计机构和组织实施统计调查项目的政府有关部门进行统计工作巡查"⟩, ⟨"县（市）区人民政府统计机构", .option, "对本级人民政府有关部门和乡（镇）人民政府、街道办事处进行统计工作巡查"⟩⟩
theorem rule_b878de13e74a_46 (a b : Evidence) :
    review check_b878de13e74a_46 a b =
      (interpret check_b878de13e74a_46.first.mode .yes, interpret check_b878de13e74a_46.second.mode .yes) ↔
      (a.applies check_b878de13e74a_46.first = .yes ∧ a.occurrence check_b878de13e74a_46.first = .yes) ∧
      (b.applies check_b878de13e74a_46.second = .yes ∧ b.occurrence check_b878de13e74a_46.second = .yes) :=
  review_iff check_b878de13e74a_46 a b
example : tests check_b878de13e74a_46 =
    [.chosen, .unused, .unused, .chosen, .pending, .pending, .outside, .outside,
     .pending, .pending, .chosen, .chosen] := by rfl

/- 《长春市邮政条例》
https://flk.npc.gov.cn/detail?id=ff8080816f3cbb3c016f458cbb0a2722
原文节选
第二十六条（节选）　快递车辆确因快递服务需要，在不影响交通安全畅通的前提下可以临时停车，完成快递服务后应当立即驶离。
同句分段核对可选行为与义务
-/
def check_ecc38452e79c_26 : Rule :=
  ⟨⟨"快递车辆确因快递服务需要，在不影响交通安全畅通的前提下", .option, "临时停车"⟩, ⟨"完成快递服务后", .duty, "立即驶离"⟩⟩
theorem rule_ecc38452e79c_26 (a b : Evidence) :
    review check_ecc38452e79c_26 a b =
      (interpret check_ecc38452e79c_26.first.mode .yes, interpret check_ecc38452e79c_26.second.mode .yes) ↔
      (a.applies check_ecc38452e79c_26.first = .yes ∧ a.occurrence check_ecc38452e79c_26.first = .yes) ∧
      (b.applies check_ecc38452e79c_26.second = .yes ∧ b.occurrence check_ecc38452e79c_26.second = .yes) :=
  review_iff check_ecc38452e79c_26 a b
example : tests check_ecc38452e79c_26 =
    [.chosen, .absent, .unused, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .chosen] := by rfl

end LocalLaw.Supplement
