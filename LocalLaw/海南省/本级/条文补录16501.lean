import LocalLaw.PairedNorms

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《海南省未成年人保护和预防犯罪规定》
https://flk.npc.gov.cn/detail?id=ff808181968021090196858e45691e28
原文节选
第二十五条（节选）　消防救援机构应当加强学校、幼儿园和校外培训机构、儿童福利机构、未成年人救助保护机构的消防工作，开展消防宣传教育，指导其落实消防安全责任，每年至少组织一次消防检查，发现火灾隐患或者其他消防违法行为，应当责令其及时整改。
并列分句核对义务与义务
-/
def check_211c1696d7b9_25 : Rule :=
  ⟨⟨"消防救援机构", .duty, "加强学校、幼儿园和校外培训机构、儿童福利机构、未成年人救助保护机构的消防工作，开展消防宣传教育，指导其落实消防安全责任，每年至少组织一次消防检查，发现火灾隐患或者其他消防违法行为"⟩, ⟨"", .duty, "责令其及时整改"⟩⟩
theorem rule_211c1696d7b9_25 (a b : Evidence) :
    review check_211c1696d7b9_25 a b =
      (interpret check_211c1696d7b9_25.first.mode .yes, interpret check_211c1696d7b9_25.second.mode .yes) ↔
      (a.applies check_211c1696d7b9_25.first = .yes ∧ a.occurrence check_211c1696d7b9_25.first = .yes) ∧
      (b.applies check_211c1696d7b9_25.second = .yes ∧ b.occurrence check_211c1696d7b9_25.second = .yes) :=
  review_iff check_211c1696d7b9_25 a b
example : tests check_211c1696d7b9_25 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《海南省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802a5fc4444
原文节选
第四十四条（节选）　发生重大、特大森林火灾，县级以上人民政府森林防火指挥机构应当协调当地公安消防力量参加森林火灾扑救，公安消防机构应当给予支持和配合。
并列分句核对义务与义务
-/
def check_e9152350f818_44 : Rule :=
  ⟨⟨"发生重大、特大森林火灾，县级以上人民政府森林防火指挥机构", .duty, "协调当地公安消防力量参加森林火灾扑救"⟩, ⟨"公安消防机构", .duty, "给予支持和配合"⟩⟩
theorem rule_e9152350f818_44 (a b : Evidence) :
    review check_e9152350f818_44 a b =
      (interpret check_e9152350f818_44.first.mode .yes, interpret check_e9152350f818_44.second.mode .yes) ↔
      (a.applies check_e9152350f818_44.first = .yes ∧ a.occurrence check_e9152350f818_44.first = .yes) ∧
      (b.applies check_e9152350f818_44.second = .yes ∧ b.occurrence check_e9152350f818_44.second = .yes) :=
  review_iff check_e9152350f818_44 a b
example : tests check_e9152350f818_44 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

/- 《海南省河道采砂管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bc5cc33ee46b1
原文节选
第十五条（节选）　河道采砂许可证的有效期届满或者累计采砂量达到许可的总量时，县级以上人民政府水行政主管部门应当依法办理河道采砂许可证注销手续，采砂单位或者个人应当终止采砂行为，及时清运砂石、清除弃料，平整堆体、坑槽，恢复植被。
并列分句核对义务与义务
-/
def check_b021d08ccdaf_15 : Rule :=
  ⟨⟨"河道采砂许可证的有效期届满或者累计采砂量达到许可的总量时，县级以上人民政府水行政主管部门", .duty, "依法办理河道采砂许可证注销手续"⟩, ⟨"采砂单位或者个人", .duty, "终止采砂行为，及时清运砂石、清除弃料，平整堆体、坑槽，恢复植被"⟩⟩
theorem rule_b021d08ccdaf_15 (a b : Evidence) :
    review check_b021d08ccdaf_15 a b =
      (interpret check_b021d08ccdaf_15.first.mode .yes, interpret check_b021d08ccdaf_15.second.mode .yes) ↔
      (a.applies check_b021d08ccdaf_15.first = .yes ∧ a.occurrence check_b021d08ccdaf_15.first = .yes) ∧
      (b.applies check_b021d08ccdaf_15.second = .yes ∧ b.occurrence check_b021d08ccdaf_15.second = .yes) :=
  review_iff check_b021d08ccdaf_15 a b
example : tests check_b021d08ccdaf_15 =
    [.performed, .absent, .absent, .performed, .pending, .pending, .outside, .outside,
     .pending, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
