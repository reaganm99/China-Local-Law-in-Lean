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

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当将文明行为促进工作作为基层精神文明建设的工作内容。
乡镇和街道职责
-/
def check_2555d66fe92e_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将文明行为促进工作作为基层精神文明建设的工作内容", false⟩
theorem rule_2555d66fe92e_6 (xs : List Entry) :
    review check_2555d66fe92e_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2555d66fe92e_6 x :=
  witness _ _
example : tests check_2555d66fe92e_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《萍乡市烟花爆竹燃放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017ddbd1c3220150
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区烟花爆竹燃放管理工作。
乡镇和街道职责
-/
def check_ffe1cc57d4f3_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区烟花爆竹燃放管理工作", false⟩
theorem rule_ffe1cc57d4f3_3 (xs : List Entry) :
    review check_ffe1cc57d4f3_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ffe1cc57d4f3_3 x :=
  witness _ _
example : tests check_ffe1cc57d4f3_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《萍乡市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9042018d730a4d881287
原文节选
第三条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区萍水河—渌水流域协同保护相关工作。
乡镇和街道职责
-/
def check_b17670554fed_3 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区萍水河—渌水流域协同保护相关工作", false⟩
theorem rule_b17670554fed_3 (xs : List Entry) :
    review check_b17670554fed_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b17670554fed_3 x :=
  witness _ _
example : tests check_b17670554fed_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《萍乡市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c
原文节选
第四条（节选）　乡（镇）人民政府、街道办事处应当确定人员，具体负责雷电灾害防御设施管理、科普知识宣传、应急联络、信息传递、灾害报告和灾情调查等工作。
乡镇和街道职责
-/
def check_b44bc086ec0b_4 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "确定人员，具体负责雷电灾害防御设施管理、科普知识宣传、应急联络、信息传递、灾害报告和灾情调查等工作", false⟩
theorem rule_b44bc086ec0b_4 (xs : List Entry) :
    review check_b44bc086ec0b_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b44bc086ec0b_4 x :=
  witness _ _
example : tests check_b44bc086ec0b_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《萍乡市雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b38aa2686391c
原文节选
第六条（节选）　各级人民政府、有关部门应当采取多种形式，开展雷电灾害防御科普知识宣传和应急演练，增强社会公众防御雷电灾害意识，提高应急避灾、自救互救能力。
各级职责
-/
def check_b44bc086ec0b_6 : Rule := ⟨.localLevels, "各级人民政府、有关部门", "采取多种形式，开展雷电灾害防御科普知识宣传和应急演练，增强社会公众防御雷电灾害意识，提高应急避灾、自救互救能力", false⟩
theorem rule_b44bc086ec0b_6 (xs : List Entry) :
    review check_b44bc086ec0b_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b44bc086ec0b_6 x :=
  witness _ _
example : tests check_b44bc086ec0b_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
