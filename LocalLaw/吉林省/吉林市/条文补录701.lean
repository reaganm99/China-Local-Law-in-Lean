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

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文节选
第五条（节选）　任何单位和个人不得将住房公积金挪作他用。
普遍禁止
-/
def check_47b0e6591889_5 : Rule := ⟨.publicActors, "任何单位和个人", "将住房公积金挪作他用", true⟩
theorem rule_47b0e6591889_5 (xs : List Entry) :
    review check_47b0e6591889_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_47b0e6591889_5 x :=
  witness _ _
example : tests check_47b0e6591889_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019666e45f114f68
原文节选
第二十四条（节选）　任何单位、个人不得出具虚假证明材料。
普遍禁止
-/
def check_47b0e6591889_24 : Rule := ⟨.publicActors, "任何单位、个人", "出具虚假证明材料", true⟩
theorem rule_47b0e6591889_24 (xs : List Entry) :
    review check_47b0e6591889_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_47b0e6591889_24 x :=
  witness _ _
example : tests check_47b0e6591889_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
原文节选
第七条（节选）　乡镇人民政府、街道办事处应当按照各自职责，做好文明行为的宣传、不文明行为的纠正等日常工作，指导村（居）民委员会开展文明行为促进工作。
乡镇和街道职责
-/
def check_043e2d3e4340_7 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照各自职责，做好文明行为的宣传、不文明行为的纠正等日常工作，指导村（居）民委员会开展文明行为促进工作", false⟩
theorem rule_043e2d3e4340_7 (xs : List Entry) :
    review check_043e2d3e4340_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_043e2d3e4340_7 x :=
  witness _ _
example : tests check_043e2d3e4340_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林市森林资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e2a7aa0205
原文节选
第二十五条（节选）　任何单位和个人不得收购无合法来源证明的木材。
普遍禁止
-/
def check_ccb04b3dc651_25 : Rule := ⟨.publicActors, "任何单位和个人", "收购无合法来源证明的木材", true⟩
theorem rule_ccb04b3dc651_25 (xs : List Entry) :
    review check_ccb04b3dc651_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ccb04b3dc651_25 x :=
  witness _ _
example : tests check_ccb04b3dc651_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199c82953533f6b
原文节选
第三十四条（节选）　任何单位和个人不得擅自拆改或毁损防雷装置。
普遍禁止
-/
def check_bc61d3ffe012_34 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆改或毁损防雷装置", true⟩
theorem rule_bc61d3ffe012_34 (xs : List Entry) :
    review check_bc61d3ffe012_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc61d3ffe012_34 x :=
  witness _ _
example : tests check_bc61d3ffe012_34 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第六条（节选）　乡（镇）人民政府、街道办事处应当按照规定的职责，加强日常巡查，制止违法行为，做好河道的维修养护和清淤疏浚、保洁等工作。
乡镇和街道职责
-/
def check_1730cf77969b_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "按照规定的职责，加强日常巡查，制止违法行为，做好河道的维修养护和清淤疏浚、保洁等工作", false⟩
theorem rule_1730cf77969b_6 (xs : List Entry) :
    review check_1730cf77969b_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1730cf77969b_6 x :=
  witness _ _
example : tests check_1730cf77969b_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第二十九条（节选）　任何单位或个人不得干扰河道管理人员正常工作。
普遍禁止
-/
def check_1730cf77969b_29 : Rule := ⟨.publicActors, "任何单位或个人", "干扰河道管理人员正常工作", true⟩
theorem rule_1730cf77969b_29 (xs : List Entry) :
    review check_1730cf77969b_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1730cf77969b_29 x :=
  witness _ _
example : tests check_1730cf77969b_29 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《吉林市烟草专卖管理若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161d65f10800a7a
原文节选
第九条（节选）　任何单位或者个人不得擅自生产、销售、使用供货标识。
普遍禁止
-/
def check_6625d9a90b9b_9 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自生产、销售、使用供货标识", true⟩
theorem rule_6625d9a90b9b_9 (xs : List Entry) :
    review check_6625d9a90b9b_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6625d9a90b9b_9 x :=
  witness _ _
example : tests check_6625d9a90b9b_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
