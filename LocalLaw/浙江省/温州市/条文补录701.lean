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

/- 《温州市儿童友好城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965787b32255f6
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当结合当地实际组织实施儿童友好城市建设相关工作。
乡镇和街道职责
-/
def check_004aaa24975e_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "结合当地实际组织实施儿童友好城市建设相关工作", false⟩
theorem rule_004aaa24975e_3 (xs : List Entry) :
    review check_004aaa24975e_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_004aaa24975e_3 x :=
  witness _ _
example : tests check_004aaa24975e_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《温州市全民健身促进条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018900c5343028ff
原文节选
第二十二条（节选）　乡镇人民政府、街道办事处应当组织、指导村居（社区）根据居民健身意愿和当地健身环境条件，开展覆盖广泛、灵活多样、方便参与的全民健身活动。
乡镇和街道职责
-/
def check_3a8e44e9d056_22 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "组织、指导村居（社区）根据居民健身意愿和当地健身环境条件，开展覆盖广泛、灵活多样、方便参与的全民健身活动", false⟩
theorem rule_3a8e44e9d056_22 (xs : List Entry) :
    review check_3a8e44e9d056_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a8e44e9d056_22 x :=
  witness _ _
example : tests check_3a8e44e9d056_22 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《温州市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de1578bf70e43
原文节选
第十一条（节选）　乡镇人民政府、街道办事处应当依托基层综合性文化服务中心、农村文化礼堂、新时代文明实践所(站)等公共文化服务设施,设立农家书屋、公共图书室等全民阅读设施。
乡镇和街道职责
-/
def check_880459fb8959_11 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依托基层综合性文化服务中心、农村文化礼堂、新时代文明实践所(站)等公共文化服务设施,设立农家书屋、公共图书室等全民阅读设施", false⟩
theorem rule_880459fb8959_11 (xs : List Entry) :
    review check_880459fb8959_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_880459fb8959_11 x :=
  witness _ _
example : tests check_880459fb8959_11 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《温州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c506a40e0773
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当配合相关部门做好养犬管理工作。
乡镇和街道职责
-/
def check_997e8192ec38_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "配合相关部门做好养犬管理工作", false⟩
theorem rule_997e8192ec38_5 (xs : List Entry) :
    review check_997e8192ec38_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_997e8192ec38_5 x :=
  witness _ _
example : tests check_997e8192ec38_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《温州市居家养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181951ad50181b8b9ced068c1
原文节选
第二十四条（节选）　乡镇人民政府、街道办事处应当建立健全特殊困难居家老年人巡访制度，定期组织巡访高龄、独居、空巢、农村留守等有关怀需求的老年人。
乡镇和街道职责
-/
def check_bbae76bc49ab_24 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立健全特殊困难居家老年人巡访制度，定期组织巡访高龄、独居、空巢、农村留守等有关怀需求的老年人", false⟩
theorem rule_bbae76bc49ab_24 (xs : List Entry) :
    review check_bbae76bc49ab_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bbae76bc49ab_24 x :=
  witness _ _
example : tests check_bbae76bc49ab_24 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《温州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a80a33c3da3
原文节选
第二十八条（节选）　任何单位和个人不得在树木、地面、电杆、建（构）筑物或者其他设施上任意刻画、涂写、张贴、张挂。
普遍禁止
-/
def check_82ed56df4de1_28 : Rule := ⟨.publicActors, "任何单位和个人", "在树木、地面、电杆、建（构）筑物或者其他设施上任意刻画、涂写、张贴、张挂", true⟩
theorem rule_82ed56df4de1_28 (xs : List Entry) :
    review check_82ed56df4de1_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_82ed56df4de1_28 x :=
  witness _ _
example : tests check_82ed56df4de1_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《温州市教育设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019449ba50170709
原文节选
第十六条（节选）　本市各级人民政府以及发展改革、财政、自然资源和规划、住房城乡建设等部门应当对教育设施建设年度安排优先给予支持。
各级职责
-/
def check_3a601538e98a_16 : Rule := ⟨.localLevels, "本市各级人民政府以及发展改革、财政、自然资源和规划、住房城乡建设等部门", "对教育设施建设年度安排优先给予支持", false⟩
theorem rule_3a601538e98a_16 (xs : List Entry) :
    review check_3a601538e98a_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a601538e98a_16 x :=
  witness _ _
example : tests check_3a601538e98a_16 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《温州市生态环境服务机构管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06a805ee93da0
原文节选
第七条（节选）　任何单位和个人不得授意、指使、强令或者胁迫生态环境服务机构及其从业人员出具虚假的数据、结论。
普遍禁止
-/
def check_ab14418ded0d_7 : Rule := ⟨.publicActors, "任何单位和个人", "授意、指使、强令或者胁迫生态环境服务机构及其从业人员出具虚假的数据、结论", true⟩
theorem rule_ab14418ded0d_7 (xs : List Entry) :
    review check_ab14418ded0d_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ab14418ded0d_7 x :=
  witness _ _
example : tests check_ab14418ded0d_7 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《温州市销售燃放烟花爆竹管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cc0acba751ca9
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当做好本辖区内烟花爆竹销售和燃放管理的有关工作，引导督促单位和个人遵守本规定。
乡镇和街道职责
-/
def check_1944cb4d62f2_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好本辖区内烟花爆竹销售和燃放管理的有关工作，引导督促单位和个人遵守本规定", false⟩
theorem rule_1944cb4d62f2_3 (xs : List Entry) :
    review check_1944cb4d62f2_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1944cb4d62f2_3 x :=
  witness _ _
example : tests check_1944cb4d62f2_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
