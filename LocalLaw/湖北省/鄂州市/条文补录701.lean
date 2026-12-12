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

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第五条（节选）　乡镇人民政府和街道办事处应当协助公安机关、城市管理执法等部门做好辖区内养犬管理工作。
乡镇和街道职责
-/
def check_ed78a2cbabdc_5 : Rule := ⟨.townAndStreet, "乡镇人民政府和街道办事处", "协助公安机关、城市管理执法等部门做好辖区内养犬管理工作", false⟩
theorem rule_ed78a2cbabdc_5 (xs : List Entry) :
    review check_ed78a2cbabdc_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ed78a2cbabdc_5 x :=
  witness _ _
example : tests check_ed78a2cbabdc_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鄂州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181cdd7a70181d7f794ca424c
原文节选
第八条（节选）　各级人民政府和公安、城市管理执法、住房和城乡建设等有关主管部门应当通过多种形式，开展依法养犬、文明养犬以及狂犬病防治等宣传教育活动。
各级职责
-/
def check_ed78a2cbabdc_8 : Rule := ⟨.localLevels, "各级人民政府和公安、城市管理执法、住房和城乡建设等有关主管部门", "通过多种形式，开展依法养犬、文明养犬以及狂犬病防治等宣传教育活动", false⟩
theorem rule_ed78a2cbabdc_8 (xs : List Entry) :
    review check_ed78a2cbabdc_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ed78a2cbabdc_8 x :=
  witness _ _
example : tests check_ed78a2cbabdc_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第六条（节选）　任何单位和个人不得擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾。
普遍禁止
-/
def check_e953b6735b21_6 : Rule := ⟨.publicActors, "任何单位和个人", "擅自倾倒、堆放、丢弃、抛撒、遗撒或者焚烧建筑垃圾", true⟩
theorem rule_e953b6735b21_6 (xs : List Entry) :
    review check_e953b6735b21_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e953b6735b21_6 x :=
  witness _ _
example : tests check_e953b6735b21_6 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鄂州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08df4bb1447da
原文节选
第二十一条（节选）　任何单位和个人不得擅自设立建筑垃圾利用和处置场所。
普遍禁止
-/
def check_e953b6735b21_21 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设立建筑垃圾利用和处置场所", true⟩
theorem rule_e953b6735b21_21 (xs : List Entry) :
    review check_e953b6735b21_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e953b6735b21_21 x :=
  witness _ _
example : tests check_e953b6735b21_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《鄂州市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df46c325fd5
原文节选
第十条（节选）　任何单位和个人不得损坏或者擅自移动湖泊界碑、界桩、公示牌以及其他与湖泊保护相关的设施。
普遍禁止
-/
def check_2def3514f422_10 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自移动湖泊界碑、界桩、公示牌以及其他与湖泊保护相关的设施", true⟩
theorem rule_2def3514f422_10 (xs : List Entry) :
    review check_2def3514f422_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2def3514f422_10 x :=
  witness _ _
example : tests check_2def3514f422_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
