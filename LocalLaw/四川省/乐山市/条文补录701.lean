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

/- 《乐山市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13eaca929456b
原文节选
第四条（节选）　村（居）民委员会应当开展扬尘污染防治，加强环境综合治理，落实基层自治和网格化管理责任，发现违法行为及时劝阻、报告。
村居委员会职责
-/
def check_cedce146adaa_4 : Rule := ⟨.committees, "村（居）民委员会", "开展扬尘污染防治，加强环境综合治理，落实基层自治和网格化管理责任，发现违法行为及时劝阻、报告", false⟩
theorem rule_cedce146adaa_4 (xs : List Entry) :
    review check_cedce146adaa_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cedce146adaa_4 x :=
  witness _ _
example : tests check_cedce146adaa_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区内文明行为促进工作。
乡镇和街道职责
-/
def check_c7e8ba34d264_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区内文明行为促进工作", false⟩
theorem rule_c7e8ba34d264_5 (xs : List Entry) :
    review check_c7e8ba34d264_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c7e8ba34d264_5 x :=
  witness _ _
example : tests check_c7e8ba34d264_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
