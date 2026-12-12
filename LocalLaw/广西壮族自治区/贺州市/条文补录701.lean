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

/- 《贺州市历史文化街区和历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f531af52b6b8e
原文节选
第十七条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁历史文化街区和历史建筑的保护标志。
普遍禁止
-/
def check_cea88217bc4f_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁历史文化街区和历史建筑的保护标志", true⟩
theorem rule_cea88217bc4f_17 (xs : List Entry) :
    review check_cea88217bc4f_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cea88217bc4f_17 x :=
  witness _ _
example : tests check_cea88217bc4f_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贺州市城市养犬管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dbdaabbe00ddd
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当依法组织群众做好犬只疫病防控等工作。
乡镇和街道职责
-/
def check_70207eab974d_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法组织群众做好犬只疫病防控等工作", false⟩
theorem rule_70207eab974d_3 (xs : List Entry) :
    review check_70207eab974d_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_70207eab974d_3 x :=
  witness _ _
example : tests check_70207eab974d_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当根据需要，科学合理设置秸秆临时堆放点。
乡镇和街道职责
-/
def check_40c11a770837_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据需要，科学合理设置秸秆临时堆放点", false⟩
theorem rule_40c11a770837_7 (xs : List Entry) :
    review check_40c11a770837_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40c11a770837_7 x :=
  witness _ _
example : tests check_40c11a770837_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贺州市秸秆露天禁烧和综合利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c56cd0621006d
原文节选
第十六条（节选）　乡镇人民政府、街道办事处应当建立健全秸秆露天禁烧监管制度，落实常态化监管措施，及时发现、制止露天焚烧秸秆违法行为。
乡镇和街道职责
-/
def check_40c11a770837_16 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立健全秸秆露天禁烧监管制度，落实常态化监管措施，及时发现、制止露天焚烧秸秆违法行为", false⟩
theorem rule_40c11a770837_16 (xs : List Entry) :
    review check_40c11a770837_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_40c11a770837_16 x :=
  witness _ _
example : tests check_40c11a770837_16 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《贺州市销售燃放烟花爆竹管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ccd1cd15d0362
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当组织做好本辖区内烟花爆竹销售、燃放管理的相关工作。
乡镇和街道职责
-/
def check_e6f6df3e5137_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织做好本辖区内烟花爆竹销售、燃放管理的相关工作", false⟩
theorem rule_e6f6df3e5137_4 (xs : List Entry) :
    review check_e6f6df3e5137_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e6f6df3e5137_4 x :=
  witness _ _
example : tests check_e6f6df3e5137_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
