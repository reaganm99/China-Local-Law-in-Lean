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

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第四十六条（节选）　县级以上人民政府住房和城乡建设、自然资源等部门应当为重建或者修缮因灾倒损的居民住房提供必要的技术支持。
县级以上职责
-/
def check_719fa6e5c2d3_46 : Rule := ⟨.countyUp, "县级以上人民政府住房和城乡建设、自然资源等部门", "为重建或者修缮因灾倒损的居民住房提供必要的技术支持", false⟩
theorem rule_719fa6e5c2d3_46 (xs : List Entry) :
    review check_719fa6e5c2d3_46 xs = .conflict ↔ ∃ x ∈ xs, contrary check_719fa6e5c2d3_46 x :=
  witness _ _
example : tests check_719fa6e5c2d3_46 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《宁夏回族自治区社会救助条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194f812445c7935
原文节选
第六十五条（节选）　乡镇人民政府、街道办事处应当在便民服务场所设置社会救助统一受理窗口，一次性书面告知社会救助申请人所需材料，及时受理、转办社会救助申请事项。
乡镇和街道职责
-/
def check_719fa6e5c2d3_65 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在便民服务场所设置社会救助统一受理窗口，一次性书面告知社会救助申请人所需材料，及时受理、转办社会救助申请事项", false⟩
theorem rule_719fa6e5c2d3_65 (xs : List Entry) :
    review check_719fa6e5c2d3_65 xs = .conflict ↔ ∃ x ∈ xs, contrary check_719fa6e5c2d3_65 x :=
  witness _ _
example : tests check_719fa6e5c2d3_65 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
