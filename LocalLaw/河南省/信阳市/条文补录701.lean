import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《信阳市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd9859b018050562b181968
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助有关部门做好停车场规划、建设和管理工作，指导社区居民委员会、业主委员会等有关单位进行停车自治。
乡镇和街道职责
-/
def check_878f8b2750ab_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门做好停车场规划、建设和管理工作，指导社区居民委员会、业主委员会等有关单位进行停车自治", false⟩
theorem rule_878f8b2750ab_5 (xs : List Entry) :
    review check_878f8b2750ab_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_878f8b2750ab_5 x :=
  witness _ _
example : tests check_878f8b2750ab_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《信阳市城乡人居环境综合治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e774cac793e
原文节选
第二十三条（节选）　任何单位和个人不得随意丢弃废旧农膜和农药、肥料包装等农业生产废弃物。
普遍禁止
-/
def check_37343e54f7f2_23 : Rule := ⟨.publicActors, "任何单位和个人", "随意丢弃废旧农膜和农药、肥料包装等农业生产废弃物", true⟩
theorem rule_37343e54f7f2_23 (xs : List Entry) :
    review check_37343e54f7f2_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_37343e54f7f2_23 x :=
  witness _ _
example : tests check_37343e54f7f2_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第十九条（节选）　居（村）民委员会应当建立健全联系群众和主动帮扶机制，引导各方力量做好特殊人群和困难群体的服务工作。
村居委员会职责
-/
def check_dc728825f41d_19 : Rule := ⟨.committees, "居（村）民委员会", "建立健全联系群众和主动帮扶机制，引导各方力量做好特殊人群和困难群体的服务工作", false⟩
theorem rule_dc728825f41d_19 (xs : List Entry) :
    review check_dc728825f41d_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dc728825f41d_19 x :=
  witness _ _
example : tests check_dc728825f41d_19 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第三十三条（节选）　居（村）民委员会应当支持、引导居（村）民对涉及公共利益、公益事业、社会治理等关系群众切身利益的重大问题开展议事协商，提高居（村）民自治能力。
村居委员会职责
-/
def check_dc728825f41d_33 : Rule := ⟨.committees, "居（村）民委员会", "支持、引导居（村）民对涉及公共利益、公益事业、社会治理等关系群众切身利益的重大问题开展议事协商，提高居（村）民自治能力", false⟩
theorem rule_dc728825f41d_33 (xs : List Entry) :
    review check_dc728825f41d_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dc728825f41d_33 x :=
  witness _ _
example : tests check_dc728825f41d_33 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《信阳市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944e55149e05c1
原文节选
第三十五条（节选）　居（村）民委员会应当组织网格员、人民调解员、法律顾问、平安志愿者等人员，就地预防、化解矛盾纠纷。
村居委员会职责
-/
def check_dc728825f41d_35 : Rule := ⟨.committees, "居（村）民委员会", "组织网格员、人民调解员、法律顾问、平安志愿者等人员，就地预防、化解矛盾纠纷", false⟩
theorem rule_dc728825f41d_35 (xs : List Entry) :
    review check_dc728825f41d_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dc728825f41d_35 x :=
  witness _ _
example : tests check_dc728825f41d_35 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《信阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e76ee536d60
原文节选
第三十一条（节选）　任何单位和个人应当按照规定，将生活垃圾投放到指定的垃圾容器或者收集场所。
普遍义务
-/
def check_e96b4b3ef705_31 : Rule := ⟨.publicActors, "任何单位和个人", "按照规定，将生活垃圾投放到指定的垃圾容器或者收集场所", false⟩
theorem rule_e96b4b3ef705_31 (xs : List Entry) :
    review check_e96b4b3ef705_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e96b4b3ef705_31 x :=
  witness _ _
example : tests check_e96b4b3ef705_31 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《信阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e77a80a6d66
原文节选
第七条（节选）　居民委员会、村民委员会应当将文明行为基本规范纳入居民公约、村规民约，开展多种形式的文明行为促进活动。
村居委员会职责
-/
def check_75bcef496782_7 : Rule := ⟨.committees, "居民委员会、村民委员会", "将文明行为基本规范纳入居民公约、村规民约，开展多种形式的文明行为促进活动", false⟩
theorem rule_75bcef496782_7 (xs : List Entry) :
    review check_75bcef496782_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_75bcef496782_7 x :=
  witness _ _
example : tests check_75bcef496782_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《信阳市民宿发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a6b59b4a063af
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当履行属地综合管理职责，负责做好本辖区民宿发展促进和服务管理相关工作。
乡镇和街道职责
-/
def check_ab519164291f_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "履行属地综合管理职责，负责做好本辖区民宿发展促进和服务管理相关工作", false⟩
theorem rule_ab519164291f_5 (xs : List Entry) :
    review check_ab519164291f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ab519164291f_5 x :=
  witness _ _
example : tests check_ab519164291f_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《信阳市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016fa38c63f62635
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当按照县（区）人民政府及其有关部门的要求做好河道采砂管理相关工作。
乡镇和街道职责
-/
def check_2438e3e147ed_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照县（区）人民政府及其有关部门的要求做好河道采砂管理相关工作", false⟩
theorem rule_2438e3e147ed_5 (xs : List Entry) :
    review check_2438e3e147ed_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2438e3e147ed_5 x :=
  witness _ _
example : tests check_2438e3e147ed_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《信阳市鲇鱼山水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e767e1756a9
原文节选
第五条（节选）　村（居）民委员会应当依法做好本区域内的饮用水水源保护工作。
村居委员会职责
-/
def check_d080b10cadfd_5 : Rule := ⟨.committees, "村（居）民委员会", "依法做好本区域内的饮用水水源保护工作", false⟩
theorem rule_d080b10cadfd_5 (xs : List Entry) :
    review check_d080b10cadfd_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d080b10cadfd_5 x :=
  witness _ _
example : tests check_d080b10cadfd_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
