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

/- 《宜春市居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e3a36fe054f11
原文节选
第二条（节选）　乡镇人民政府、街道办事处应当协助上级人民政府及有关部门依法履行居民住宅区消防安全监督管理职责。
乡镇和街道职责
-/
def check_480bd6c2e2fc_2 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "协助上级人民政府及有关部门依法履行居民住宅区消防安全监督管理职责", false⟩
theorem rule_480bd6c2e2fc_2 (xs : List Entry) :
    review check_480bd6c2e2fc_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_480bd6c2e2fc_2 x :=
  witness _ _
example : tests check_480bd6c2e2fc_2 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当依法履行本行政区域（辖区）内文明行为促进工作职责。
乡镇和街道职责
-/
def check_380079c54302_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "依法履行本行政区域（辖区）内文明行为促进工作职责", false⟩
theorem rule_380079c54302_5 (xs : List Entry) :
    review check_380079c54302_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_380079c54302_5 x :=
  witness _ _
example : tests check_380079c54302_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第三十二条（节选）　乡（镇）人民政府、街道办事处应当将文明行为促进工作与文明村镇、文明社区建设相结合，优化人居环境，完善基层公共服务，指导所属村、社区的文明行为促进工作。
乡镇和街道职责
-/
def check_380079c54302_32 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将文明行为促进工作与文明村镇、文明社区建设相结合，优化人居环境，完善基层公共服务，指导所属村、社区的文明行为促进工作", false⟩
theorem rule_380079c54302_32 (xs : List Entry) :
    review check_380079c54302_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_380079c54302_32 x :=
  witness _ _
example : tests check_380079c54302_32 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
