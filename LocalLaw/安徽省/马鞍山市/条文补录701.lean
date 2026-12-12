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

/- 《马鞍山优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188dcfeb47d3469
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当在职责范围内，做好优化营商环境工作。
乡镇和街道职责
-/
def check_1135e221887c_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在职责范围内，做好优化营商环境工作", false⟩
theorem rule_1135e221887c_4 (xs : List Entry) :
    review check_1135e221887c_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1135e221887c_4 x :=
  witness _ _
example : tests check_1135e221887c_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《马鞍山市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当按照职责做好乡村旅游工作。
乡镇和街道职责
-/
def check_d7957285c5c0_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好乡村旅游工作", false⟩
theorem rule_d7957285c5c0_4 (xs : List Entry) :
    review check_d7957285c5c0_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7957285c5c0_4 x :=
  witness _ _
example : tests check_d7957285c5c0_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《马鞍山市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd823883652cd
原文节选
第六条（节选）　村民委员会、居民委员会应当引导村民、居民依法保护和合理利用乡村旅游资源，协助有关部门和乡镇人民政府、街道办事处做好乡村旅游服务管理、矛盾纠纷化解等工作。
村居委员会职责
-/
def check_d7957285c5c0_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "引导村民、居民依法保护和合理利用乡村旅游资源，协助有关部门和乡镇人民政府、街道办事处做好乡村旅游服务管理、矛盾纠纷化解等工作", false⟩
theorem rule_d7957285c5c0_6 (xs : List Entry) :
    review check_d7957285c5c0_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d7957285c5c0_6 x :=
  witness _ _
example : tests check_d7957285c5c0_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《马鞍山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01844fb4bb4b31f6
原文节选
第五条（节选）　乡镇人民政府和街道办事处应当落实属地管理职责，配合有关管理部门做好养犬管理工作。
乡镇和街道职责
-/
def check_816d71ce1a18_5 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "落实属地管理职责，配合有关管理部门做好养犬管理工作", false⟩
theorem rule_816d71ce1a18_5 (xs : List Entry) :
    review check_816d71ce1a18_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_816d71ce1a18_5 x :=
  witness _ _
example : tests check_816d71ce1a18_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《马鞍山市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e70094cb37c5e
原文节选
第十八条（节选）　乡镇人民政府、街道办事处应当在所辖社区设立养老服务中心（站），提供健康指导、日间照料、助餐助浴、文化娱乐等服务。
乡镇和街道职责
-/
def check_9fdd23174186_18 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在所辖社区设立养老服务中心（站），提供健康指导、日间照料、助餐助浴、文化娱乐等服务", false⟩
theorem rule_9fdd23174186_18 (xs : List Entry) :
    review check_9fdd23174186_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9fdd23174186_18 x :=
  witness _ _
example : tests check_9fdd23174186_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照县（区）人民政府确定的职责和精神文明建设工作机构要求，做好文明行为促进工作。
乡镇和街道职责
-/
def check_7a374cbff06e_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照县（区）人民政府确定的职责和精神文明建设工作机构要求，做好文明行为促进工作", false⟩
theorem rule_7a374cbff06e_6 (xs : List Entry) :
    review check_7a374cbff06e_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7a374cbff06e_6 x :=
  witness _ _
example : tests check_7a374cbff06e_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《马鞍山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24e754a60073
原文节选
第二十一条（节选）　任何单位和个人不得违反规定在道路、广场、公园等公共场所从事摆摊设点、占道经营、露天烧烤等行为。
普遍禁止
-/
def check_7a374cbff06e_21 : Rule := ⟨.publicActors, "任何单位和个人", "违反规定在道路、广场、公园等公共场所从事摆摊设点、占道经营、露天烧烤等行为", true⟩
theorem rule_7a374cbff06e_21 (xs : List Entry) :
    review check_7a374cbff06e_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7a374cbff06e_21 x :=
  witness _ _
example : tests check_7a374cbff06e_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《马鞍山市机动车停车管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合有关部门做好停车管理工作，指导、支持、协调村民委员会、居民委员会、物业服务人、业主委员会开展相关工作。
乡镇和街道职责
-/
def check_c77c1758e643_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合有关部门做好停车管理工作，指导、支持、协调村民委员会、居民委员会、物业服务人、业主委员会开展相关工作", false⟩
theorem rule_c77c1758e643_4 (xs : List Entry) :
    review check_c77c1758e643_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c77c1758e643_4 x :=
  witness _ _
example : tests check_c77c1758e643_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《马鞍山市机动车停车管理规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f0eef1a920a8
原文节选
第六条（节选）　任何单位和个人不得擅自变更停车设施专项规划。
普遍禁止
-/
def check_c77c1758e643_6 : Rule := ⟨.publicActors, "任何单位和个人", "擅自变更停车设施专项规划", true⟩
theorem rule_c77c1758e643_6 (xs : List Entry) :
    review check_c77c1758e643_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c77c1758e643_6 x :=
  witness _ _
example : tests check_c77c1758e643_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《马鞍山市气象灾害防御规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b1eaab665c8
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当将气象灾害防御纳入基层网格化管理体系，明确承担气象灾害防御职责的机构和人员，协助有关部门开展气象灾害防御知识宣传、应急联络、信息传递、灾害报告、灾情调查和应急处置等工作。
乡镇和街道职责
-/
def check_b17968234f49_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将气象灾害防御纳入基层网格化管理体系，明确承担气象灾害防御职责的机构和人员，协助有关部门开展气象灾害防御知识宣传、应急联络、信息传递、灾害报告、灾情调查和应急处置等工作", false⟩
theorem rule_b17968234f49_3 (xs : List Entry) :
    review check_b17968234f49_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b17968234f49_3 x :=
  witness _ _
example : tests check_b17968234f49_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《马鞍山市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187efdd3efe7640
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当协助有关部门做好电梯安全监督管理工作，协调住宅小区电梯加装、改造、修理、更新等事宜。
乡镇和街道职责
-/
def check_65c545c4f346_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助有关部门做好电梯安全监督管理工作，协调住宅小区电梯加装、改造、修理、更新等事宜", false⟩
theorem rule_65c545c4f346_4 (xs : List Entry) :
    review check_65c545c4f346_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_65c545c4f346_4 x :=
  witness _ _
example : tests check_65c545c4f346_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
