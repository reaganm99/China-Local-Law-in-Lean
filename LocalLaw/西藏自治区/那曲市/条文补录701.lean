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

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第十五条（节选）　任何单位和个人不得依附于建（构）筑物违法搭建附属设施。
普遍禁止
-/
def check_758078a36296_15 : Rule := ⟨.publicActors, "任何单位和个人", "依附于建（构）筑物违法搭建附属设施", true⟩
theorem rule_758078a36296_15 (xs : List Entry) :
    review check_758078a36296_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_758078a36296_15 x :=
  witness _ _
example : tests check_758078a36296_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《那曲市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecbc0d9003e5d
原文节选
第四十条（节选）　村（居）民委员会应当协助做好对饲养者的教育引导工作。
村居委员会职责
-/
def check_758078a36296_40 : Rule := ⟨.committees, "村（居）民委员会", "协助做好对饲养者的教育引导工作", false⟩
theorem rule_758078a36296_40 (xs : List Entry) :
    review check_758078a36296_40 xs = .conflict ↔ ∃ x ∈ xs, contrary check_758078a36296_40 x :=
  witness _ _
example : tests check_758078a36296_40 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《那曲市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b77fec9531db
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当做好本辖区内的文明行为促进工作。
乡镇和街道职责
-/
def check_ab5c970de08e_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内的文明行为促进工作", false⟩
theorem rule_ab5c970de08e_5 (xs : List Entry) :
    review check_ab5c970de08e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ab5c970de08e_5 x :=
  witness _ _
example : tests check_ab5c970de08e_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《那曲市那曲冬虫夏草保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963226b38c4c17
原文节选
第四条（节选）　村（居）民委员会应当协助人民政府、有关部门做好那曲冬虫夏草的保护和管理相关工作。
村居委员会职责
-/
def check_5972f075a288_4 : Rule := ⟨.committees, "村（居）民委员会", "协助人民政府、有关部门做好那曲冬虫夏草的保护和管理相关工作", false⟩
theorem rule_5972f075a288_4 (xs : List Entry) :
    review check_5972f075a288_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5972f075a288_4 x :=
  witness _ _
example : tests check_5972f075a288_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
