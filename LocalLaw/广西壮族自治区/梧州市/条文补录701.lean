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

/- 《梧州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018552db11336710
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当组织协调居（村）民委员会，做好一般管理区狂犬、流浪犬的控制和处置，防止疫病传播。
乡镇和街道职责
-/
def check_de6a1a24cc7b_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织协调居（村）民委员会，做好一般管理区狂犬、流浪犬的控制和处置，防止疫病传播", false⟩
theorem rule_de6a1a24cc7b_5 (xs : List Entry) :
    review check_de6a1a24cc7b_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_de6a1a24cc7b_5 x :=
  witness _ _
example : tests check_de6a1a24cc7b_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《梧州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179ca485c740ee3
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当协助有关部门监督管理农贸市场，引导农贸市场开办者、场内经营者加强自我管理，督促其履行法定义务。
乡镇和街道职责
-/
def check_9ea75464c5aa_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门监督管理农贸市场，引导农贸市场开办者、场内经营者加强自我管理，督促其履行法定义务", false⟩
theorem rule_9ea75464c5aa_5 (xs : List Entry) :
    review check_9ea75464c5aa_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9ea75464c5aa_5 x :=
  witness _ _
example : tests check_9ea75464c5aa_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《梧州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f5cc601964443
原文节选
第二十八条（节选）　任何单位和个人不得在建（构）筑物、树木、地面或者护栏、杆线、路牌等设施上涂写、刻画或者未经批准张挂、张贴宣传品。
普遍禁止
-/
def check_51a243f639ad_28 : Rule := ⟨.publicActors, "任何单位和个人", "在建（构）筑物、树木、地面或者护栏、杆线、路牌等设施上涂写、刻画或者未经批准张挂、张贴宣传品", true⟩
theorem rule_51a243f639ad_28 (xs : List Entry) :
    review check_51a243f639ad_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_51a243f639ad_28 x :=
  witness _ _
example : tests check_51a243f639ad_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《梧州市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f019052a878ee0d6e
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照要求做好本辖区文明城市建设推进工作。
乡镇和街道职责
-/
def check_1e87e22ea954_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照要求做好本辖区文明城市建设推进工作", false⟩
theorem rule_1e87e22ea954_4 (xs : List Entry) :
    review check_1e87e22ea954_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e87e22ea954_4 x :=
  witness _ _
example : tests check_1e87e22ea954_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《梧州市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e2525019b68395dfc2a0e
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助上级人民政府及其有关部门做好本辖区文化旅游发展促进工作。
乡镇和街道职责
-/
def check_45404e6a94eb_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助上级人民政府及其有关部门做好本辖区文化旅游发展促进工作", false⟩
theorem rule_45404e6a94eb_4 (xs : List Entry) :
    review check_45404e6a94eb_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_45404e6a94eb_4 x :=
  witness _ _
example : tests check_45404e6a94eb_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《梧州市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb6df2fd24d18
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当做好本辖区内烟花爆竹燃放管理的相关工作。
乡镇和街道职责
-/
def check_01eec95bb12e_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内烟花爆竹燃放管理的相关工作", false⟩
theorem rule_01eec95bb12e_3 (xs : List Entry) :
    review check_01eec95bb12e_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01eec95bb12e_3 x :=
  witness _ _
example : tests check_01eec95bb12e_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《梧州市电动车停放充电消防安全规定》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f5cd4a06b4147
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当将电动车停放、充电消防安全管理纳入网格化管理范围，开展电动车火灾防范群众性教育，组织、指导、督促做好电动车规范停放、安全充电等工作。
乡镇和街道职责
-/
def check_7bceff74030e_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将电动车停放、充电消防安全管理纳入网格化管理范围，开展电动车火灾防范群众性教育，组织、指导、督促做好电动车规范停放、安全充电等工作", false⟩
theorem rule_7bceff74030e_3 (xs : List Entry) :
    review check_7bceff74030e_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7bceff74030e_3 x :=
  witness _ _
example : tests check_7bceff74030e_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
