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

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当按照上级人民政府和绿化委员会的要求，做好本行政区域内古桂花树保护管理工作。
乡镇和街道职责
-/
def check_1d395759dc42_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照上级人民政府和绿化委员会的要求，做好本行政区域内古桂花树保护管理工作", false⟩
theorem rule_1d395759dc42_6 (xs : List Entry) :
    review check_1d395759dc42_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d395759dc42_6 x :=
  witness _ _
example : tests check_1d395759dc42_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《咸宁市古桂花树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181835fdaaf018363d9d353071c
原文节选
第二十条（节选）　任何单位和个人不得擅自移动、损毁古桂花树保护标志或者保护设施。
普遍禁止
-/
def check_1d395759dc42_20 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁古桂花树保护标志或者保护设施", true⟩
theorem rule_1d395759dc42_20 (xs : List Entry) :
    review check_1d395759dc42_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1d395759dc42_20 x :=
  witness _ _
example : tests check_1d395759dc42_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第十四条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁保护标识。
普遍禁止
-/
def check_d2cb3a6c9dc7_14 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁保护标识", true⟩
theorem rule_d2cb3a6c9dc7_14 (xs : List Entry) :
    review check_d2cb3a6c9dc7_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d2cb3a6c9dc7_14 x :=
  witness _ _
example : tests check_d2cb3a6c9dc7_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第十八条（节选）　任何单位和个人不得损毁、拆除预先保护对象。
普遍禁止
-/
def check_d2cb3a6c9dc7_18 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、拆除预先保护对象", true⟩
theorem rule_d2cb3a6c9dc7_18 (xs : List Entry) :
    review check_d2cb3a6c9dc7_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d2cb3a6c9dc7_18 x :=
  witness _ _
example : tests check_d2cb3a6c9dc7_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第五条（节选）　居（村）民委员会应当加强文明行为宣传、教育和引导，协助开展文明行为促进工作。
村居委员会职责
-/
def check_fadb820f5d6d_5 : Rule := ⟨.committees, "居（村）民委员会", "加强文明行为宣传、教育和引导，协助开展文明行为促进工作", false⟩
theorem rule_fadb820f5d6d_5 (xs : List Entry) :
    review check_fadb820f5d6d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fadb820f5d6d_5 x :=
  witness _ _
example : tests check_fadb820f5d6d_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《咸宁市陆水流域保护条例》
https://flk.npc.gov.cn/detail?id=ff808181798d3c3b01798da31ceb0036
原文节选
第三十七条（节选）　任何单位和个人不得在天然林保护范围内从事非法建设光伏、风力发电项目等活动和其他破坏行为。
普遍禁止
-/
def check_4f9ed77475b2_37 : Rule := ⟨.publicActors, "任何单位和个人", "在天然林保护范围内从事非法建设光伏、风力发电项目等活动和其他破坏行为", true⟩
theorem rule_4f9ed77475b2_37 (xs : List Entry) :
    review check_4f9ed77475b2_37 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4f9ed77475b2_37 x :=
  witness _ _
example : tests check_4f9ed77475b2_37 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
