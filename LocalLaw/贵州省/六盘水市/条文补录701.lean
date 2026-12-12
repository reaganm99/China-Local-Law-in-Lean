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

/- 《六盘水市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06612ff3d14bc
原文节选
第二十七条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_df16c6745c49_27 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_df16c6745c49_27 (xs : List Entry) :
    review check_df16c6745c49_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_df16c6745c49_27 x :=
  witness _ _
example : tests check_df16c6745c49_27 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《六盘水市村寨规划条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d01908089b60e7093
原文节选
第二十二条（节选）　各级人民政府、村民委员会应当加强对村寨规划的宣传，采取措施引导村民参与村寨规划制定工作。
各级职责
-/
def check_772b33a82ed0_22 : Rule := ⟨.localLevels, "各级人民政府、村民委员会", "加强对村寨规划的宣传，采取措施引导村民参与村寨规划制定工作", false⟩
theorem rule_772b33a82ed0_22 (xs : List Entry) :
    review check_772b33a82ed0_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_772b33a82ed0_22 x :=
  witness _ _
example : tests check_772b33a82ed0_22 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文节选
第二十二条（节选）　任何单位和个人不得损坏或者擅自移动海绵城市设施警示标志。
普遍禁止
-/
def check_e478f5c14a75_22 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自移动海绵城市设施警示标志", true⟩
theorem rule_e478f5c14a75_22 (xs : List Entry) :
    review check_e478f5c14a75_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e478f5c14a75_22 x :=
  witness _ _
example : tests check_e478f5c14a75_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《六盘水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f003c2701dbf
原文节选
第二十四条（节选）　县级以上人民政府住房和城乡建设、水务、城市管理等部门应当按照职责分工对海绵城市设施的运营维护情况进行监督，督促运营维护责任主体履行日常维护义务。
县级以上职责
-/
def check_e478f5c14a75_24 : Rule := ⟨.countyUp, "县级以上人民政府住房和城乡建设、水务、城市管理等部门", "按照职责分工对海绵城市设施的运营维护情况进行监督，督促运营维护责任主体履行日常维护义务", false⟩
theorem rule_e478f5c14a75_24 (xs : List Entry) :
    review check_e478f5c14a75_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e478f5c14a75_24 x :=
  witness _ _
example : tests check_e478f5c14a75_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
