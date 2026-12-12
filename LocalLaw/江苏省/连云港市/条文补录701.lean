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

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当将养犬管理工作纳入城乡网格化管理，组织协调村（居）民委员会，做好本辖区流浪犬只的控制和处置，防止疫病传播，并协助有关部门做好养犬管理工作。
乡镇和街道职责
-/
def check_16c8fa65eeb1_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将养犬管理工作纳入城乡网格化管理，组织协调村（居）民委员会，做好本辖区流浪犬只的控制和处置，防止疫病传播，并协助有关部门做好养犬管理工作", false⟩
theorem rule_16c8fa65eeb1_5 (xs : List Entry) :
    review check_16c8fa65eeb1_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_16c8fa65eeb1_5 x :=
  witness _ _
example : tests check_16c8fa65eeb1_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《连云港市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b31b0c51193b
原文节选
第七条（节选）　村（居）民委员会应当依法调解因养犬引起的纠纷。
村居委员会职责
-/
def check_16c8fa65eeb1_7 : Rule := ⟨.committees, "村（居）民委员会", "依法调解因养犬引起的纠纷", false⟩
theorem rule_16c8fa65eeb1_7 (xs : List Entry) :
    review check_16c8fa65eeb1_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_16c8fa65eeb1_7 x :=
  witness _ _
example : tests check_16c8fa65eeb1_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《连云港市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5cbce0176d68c996c0279
原文节选
第十九条（节选）　乡镇人民政府、街道办事处应当建设具备全托、日托、上门服务、业务指导等综合功能的养老服务机构，在社区建设嵌入式养老服务机构，为老年人提供服务。
乡镇和街道职责
-/
def check_fa42ff21b7f9_19 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建设具备全托、日托、上门服务、业务指导等综合功能的养老服务机构，在社区建设嵌入式养老服务机构，为老年人提供服务", false⟩
theorem rule_fa42ff21b7f9_19 (xs : List Entry) :
    review check_fa42ff21b7f9_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa42ff21b7f9_19 x :=
  witness _ _
example : tests check_fa42ff21b7f9_19 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《连云港市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f192fc1e0626
原文节选
第五条（节选）　村（居）民委员会应当协助相关单位开展文明行为促进工作。
村居委员会职责
-/
def check_f27d0c44ca15_5 : Rule := ⟨.committees, "村（居）民委员会", "协助相关单位开展文明行为促进工作", false⟩
theorem rule_f27d0c44ca15_5 (xs : List Entry) :
    review check_f27d0c44ca15_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f27d0c44ca15_5 x :=
  witness _ _
example : tests check_f27d0c44ca15_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当依法做好残疾人工作，明确专职工作人员，支持和指导村民委员会、居民委员会、社会组织等参与残疾人保障相关工作。
乡镇和街道职责
-/
def check_7040f54ed273_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好残疾人工作，明确专职工作人员，支持和指导村民委员会、居民委员会、社会组织等参与残疾人保障相关工作", false⟩
theorem rule_7040f54ed273_4 (xs : List Entry) :
    review check_7040f54ed273_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7040f54ed273_4 x :=
  witness _ _
example : tests check_7040f54ed273_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第十三条（节选）　乡镇人民政府、街道办事处应当将心理健康服务纳入城乡社区服务内容，支持在社区设立心理咨询服务室，发挥社区专兼职社会工作者和心理卫生工作者作用，探索社会力量引入方式，为残疾人及其家属提供心理辅导、情绪疏解等心理健康服务。
乡镇和街道职责
-/
def check_7040f54ed273_13 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将心理健康服务纳入城乡社区服务内容，支持在社区设立心理咨询服务室，发挥社区专兼职社会工作者和心理卫生工作者作用，探索社会力量引入方式，为残疾人及其家属提供心理辅导、情绪疏解等心理健康服务", false⟩
theorem rule_7040f54ed273_13 (xs : List Entry) :
    review check_7040f54ed273_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7040f54ed273_13 x :=
  witness _ _
example : tests check_7040f54ed273_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第三十四条（节选）　乡镇人民政府、街道办事处应当加强残疾人之家建设，开展残疾人日间照料服务。
乡镇和街道职责
-/
def check_7040f54ed273_34 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强残疾人之家建设，开展残疾人日间照料服务", false⟩
theorem rule_7040f54ed273_34 (xs : List Entry) :
    review check_7040f54ed273_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7040f54ed273_34 x :=
  witness _ _
example : tests check_7040f54ed273_34 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第三十七条（节选）　任何单位和个人不得损毁、擅自占用无障碍设施或者改变其用途。
普遍禁止
-/
def check_7040f54ed273_37 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、擅自占用无障碍设施或者改变其用途", true⟩
theorem rule_7040f54ed273_37 (xs : List Entry) :
    review check_7040f54ed273_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7040f54ed273_37 x :=
  witness _ _
example : tests check_7040f54ed273_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第十条（节选）　任何单位和个人都应当学习消防知识，预防火灾，保护消防设施，及时报告火警，提高自救互救能力。
普遍义务
-/
def check_e341f0e8bb79_10 : Rule := ⟨.publicActors, "任何单位和个人都", "学习消防知识，预防火灾，保护消防设施，及时报告火警，提高自救互救能力", false⟩
theorem rule_e341f0e8bb79_10 (xs : List Entry) :
    review check_e341f0e8bb79_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e341f0e8bb79_10 x :=
  witness _ _
example : tests check_e341f0e8bb79_10 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《连云港市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b869f206874
原文节选
第三十三条（节选）　任何单位、个人不得占用、阻塞公共疏散通道、安全出口、消防车通道、消防车登高操作场地。
普遍禁止
-/
def check_e341f0e8bb79_33 : Rule := ⟨.publicActors, "任何单位、个人", "占用、阻塞公共疏散通道、安全出口、消防车通道、消防车登高操作场地", true⟩
theorem rule_e341f0e8bb79_33 (xs : List Entry) :
    review check_e341f0e8bb79_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e341f0e8bb79_33 x :=
  witness _ _
example : tests check_e341f0e8bb79_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《连云港市献血条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b8171356847
原文节选
第四条（节选）　村（居）民委员会应当协助相关部门和单位做好献血工作。
村居委员会职责
-/
def check_2a7c3c549887_4 : Rule := ⟨.committees, "村（居）民委员会", "协助相关部门和单位做好献血工作", false⟩
theorem rule_2a7c3c549887_4 (xs : List Entry) :
    review check_2a7c3c549887_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2a7c3c549887_4 x :=
  witness _ _
example : tests check_2a7c3c549887_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《连云港市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0851184c811e7
原文节选
第十九条（节选）　任何单位和个人都应当按照规定的时间、地点和方式分类投放生活垃圾。
普遍义务
-/
def check_27144837d422_19 : Rule := ⟨.publicActors, "任何单位和个人都", "按照规定的时间、地点和方式分类投放生活垃圾", false⟩
theorem rule_27144837d422_19 (xs : List Entry) :
    review check_27144837d422_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27144837d422_19 x :=
  witness _ _
example : tests check_27144837d422_19 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《连云港市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172f902c17f1c67
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当协助做好电梯安全管理相关工作。
乡镇和街道职责
-/
def check_27f5de6fba15_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "协助做好电梯安全管理相关工作", false⟩
theorem rule_27f5de6fba15_5 (xs : List Entry) :
    review check_27f5de6fba15_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27f5de6fba15_5 x :=
  witness _ _
example : tests check_27f5de6fba15_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当配合做好辖区内石刻的保护工作。
乡镇和街道职责
-/
def check_8d82ef973d90_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合做好辖区内石刻的保护工作", false⟩
theorem rule_8d82ef973d90_5 (xs : List Entry) :
    review check_8d82ef973d90_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d82ef973d90_5 x :=
  witness _ _
example : tests check_8d82ef973d90_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《连云港市石刻保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e0a9d47c527cd
原文节选
第十一条（节选）　任何单位和个人都不得擅自移动、拆除、损毁石刻保护标志。
普遍禁止
-/
def check_8d82ef973d90_11 : Rule := ⟨.publicActors, "任何单位和个人都", "擅自移动、拆除、损毁石刻保护标志", true⟩
theorem rule_8d82ef973d90_11 (xs : List Entry) :
    review check_8d82ef973d90_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8d82ef973d90_11 x :=
  witness _ _
example : tests check_8d82ef973d90_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《连云港市集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167dfe246e543ac
原文节选
第十五条（节选）　任何单位和个人不得损毁、涂改或者擅自移动集中式饮用水水源保护区和准保护区地理界标、宣传牌、警示标志以及物理隔离防护设施。
普遍禁止
-/
def check_52b7c05a78a8_15 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、涂改或者擅自移动集中式饮用水水源保护区和准保护区地理界标、宣传牌、警示标志以及物理隔离防护设施", true⟩
theorem rule_52b7c05a78a8_15 (xs : List Entry) :
    review check_52b7c05a78a8_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_52b7c05a78a8_15 x :=
  witness _ _
example : tests check_52b7c05a78a8_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
