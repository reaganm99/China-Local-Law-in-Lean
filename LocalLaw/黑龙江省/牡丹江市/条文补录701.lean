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

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第五条（节选）　居（村）民委员会应当协助街道办事处、乡镇人民政府做好物业管理相关具体工作。
村居委员会职责
-/
def check_e0f78c6b535f_5 : Rule := ⟨.committees, "居（村）民委员会", "协助街道办事处、乡镇人民政府做好物业管理相关具体工作", false⟩
theorem rule_e0f78c6b535f_5 (xs : List Entry) :
    review check_e0f78c6b535f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e0f78c6b535f_5 x :=
  witness _ _
example : tests check_e0f78c6b535f_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_dddb7f1c173c_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区内的文明行为促进工作", false⟩
theorem rule_dddb7f1c173c_6 (xs : List Entry) :
    review check_dddb7f1c173c_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dddb7f1c173c_6 x :=
  witness _ _
example : tests check_dddb7f1c173c_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《牡丹江市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a143908c4511f4
原文节选
第二十八条（节选）　居民委员会、村民委员会应当将文明行为有关内容纳入居民公约、村规民约，倡导科学文明生活方式，开展移风易俗行动。
村居委员会职责
-/
def check_dddb7f1c173c_28 : Rule := ⟨.committees, "居民委员会、村民委员会", "将文明行为有关内容纳入居民公约、村规民约，倡导科学文明生活方式，开展移风易俗行动", false⟩
theorem rule_dddb7f1c173c_28 (xs : List Entry) :
    review check_dddb7f1c173c_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_dddb7f1c173c_28 x :=
  witness _ _
example : tests check_dddb7f1c173c_28 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
