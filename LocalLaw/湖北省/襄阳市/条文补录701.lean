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

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文节选
第十二条（节选）　本市各级人民政府、村（居）民委员会应当加强农村生活垃圾治理的宣传教育，增强村（居）民、驻村单位与个人生活垃圾分类减量意识。
各级职责
-/
def check_3b262f58a21a_12 : Rule := ⟨.localLevels, "本市各级人民政府、村（居）民委员会", "加强农村生活垃圾治理的宣传教育，增强村（居）民、驻村单位与个人生活垃圾分类减量意识", false⟩
theorem rule_3b262f58a21a_12 (xs : List Entry) :
    review check_3b262f58a21a_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3b262f58a21a_12 x :=
  witness _ _
example : tests check_3b262f58a21a_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《襄阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a38c7564dbe
原文节选
第十三条（节选）　村（居）民委员会应当对已有的农村露天垃圾池进行改造或者拆除。
村居委员会职责
-/
def check_3b262f58a21a_13 : Rule := ⟨.committees, "村（居）民委员会", "对已有的农村露天垃圾池进行改造或者拆除", false⟩
theorem rule_3b262f58a21a_13 (xs : List Entry) :
    review check_3b262f58a21a_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3b262f58a21a_13 x :=
  witness _ _
example : tests check_3b262f58a21a_13 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《襄阳市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a3aab785ad7
原文节选
第五条（节选）　村（居）民委员会应当加强文明行为的宣传引导。
村居委员会职责
-/
def check_67eb48eeb82e_5 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为的宣传引导", false⟩
theorem rule_67eb48eeb82e_5 (xs : List Entry) :
    review check_67eb48eeb82e_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_67eb48eeb82e_5 x :=
  witness _ _
example : tests check_67eb48eeb82e_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《襄阳市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a3914044dc5
原文节选
第六条（节选）　县级以上人民政府应当将水环境质量状况、饮用水水源地保护、水功能区水质、地表水考核断面水质、重点水污染物总量控制、生态流量等纳入目标考核内容。
县级以上职责
-/
def check_44290cc1c61a_6 : Rule := ⟨.countyUp, "县级以上人民政府", "将水环境质量状况、饮用水水源地保护、水功能区水质、地表水考核断面水质、重点水污染物总量控制、生态流量等纳入目标考核内容", false⟩
theorem rule_44290cc1c61a_6 (xs : List Entry) :
    review check_44290cc1c61a_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_44290cc1c61a_6 x :=
  witness _ _
example : tests check_44290cc1c61a_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第二十一条（节选）　任何单位和个人不得损坏或者擅自移动海绵城市设施的警示标识标牌。
普遍禁止
-/
def check_bc82e1c760da_21 : Rule := ⟨.publicActors, "任何单位和个人", "损坏或者擅自移动海绵城市设施的警示标识标牌", true⟩
theorem rule_bc82e1c760da_21 (xs : List Entry) :
    review check_bc82e1c760da_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bc82e1c760da_21 x :=
  witness _ _
example : tests check_bc82e1c760da_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《襄阳市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e08fc416b1eca
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合做好非物质文化遗产保护的相关工作。
乡镇和街道职责
-/
def check_0211900403ca_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合做好非物质文化遗产保护的相关工作", false⟩
theorem rule_0211900403ca_4 (xs : List Entry) :
    review check_0211900403ca_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0211900403ca_4 x :=
  witness _ _
example : tests check_0211900403ca_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
