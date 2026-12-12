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

/- 《徐州市堤坝管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efc4b3e12741a
原文节选
第十三条（节选）　任何单位或者个人不得任意砍伐堤坝上护堤护岸的林木。
普遍禁止
-/
def check_84b1cc281337_13 : Rule := ⟨.publicActors, "任何单位或者个人", "任意砍伐堤坝上护堤护岸的林木", true⟩
theorem rule_84b1cc281337_13 (xs : List Entry) :
    review check_84b1cc281337_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_84b1cc281337_13 x :=
  witness _ _
example : tests check_84b1cc281337_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文节选
第十二条（节选）　任何单位和个人不得将生活垃圾、污泥、疏浚底泥、工业固体废物、农业固体废物和危险废物等混入建筑垃圾。
普遍禁止
-/
def check_9489090903e0_12 : Rule := ⟨.publicActors, "任何单位和个人", "将生活垃圾、污泥、疏浚底泥、工业固体废物、农业固体废物和危险废物等混入建筑垃圾", true⟩
theorem rule_9489090903e0_12 (xs : List Entry) :
    review check_9489090903e0_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9489090903e0_12 x :=
  witness _ _
example : tests check_9489090903e0_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《徐州市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0807183a71c1b
原文节选
第二十条（节选）　任何单位和个人不得将建筑垃圾交给个人或者未经依法核准的建筑垃圾运输单位运输。
普遍禁止
-/
def check_9489090903e0_20 : Rule := ⟨.publicActors, "任何单位和个人", "将建筑垃圾交给个人或者未经依法核准的建筑垃圾运输单位运输", true⟩
theorem rule_9489090903e0_20 (xs : List Entry) :
    review check_9489090903e0_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9489090903e0_20 x :=
  witness _ _
example : tests check_9489090903e0_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《徐州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c501777f86f4c70315
原文节选
第七条（节选）　村（居）民委员会应当加强文明行为宣传和引导，协助做好文明行为促进工作。
村居委员会职责
-/
def check_ff3fe3fcde9a_7 : Rule := ⟨.committees, "村（居）民委员会", "加强文明行为宣传和引导，协助做好文明行为促进工作", false⟩
theorem rule_ff3fe3fcde9a_7 (xs : List Entry) :
    review check_ff3fe3fcde9a_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ff3fe3fcde9a_7 x :=
  witness _ _
example : tests check_ff3fe3fcde9a_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文节选
第二十六条（节选）　任何单位和个人不得要求献血者证明其所献血液的安全性。
普遍禁止
-/
def check_5990905d99be_26 : Rule := ⟨.publicActors, "任何单位和个人", "要求献血者证明其所献血液的安全性", true⟩
theorem rule_5990905d99be_26 (xs : List Entry) :
    review check_5990905d99be_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5990905d99be_26 x :=
  witness _ _
example : tests check_5990905d99be_26 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《徐州市村集体经济组织财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc42de006b01
原文节选
第十九条（节选）　任何单位或者个人不得非法向村集体经济组织收费、摊派或者集资。
普遍禁止
-/
def check_430f518651dd_19 : Rule := ⟨.publicActors, "任何单位或者个人", "非法向村集体经济组织收费、摊派或者集资", true⟩
theorem rule_430f518651dd_19 (xs : List Entry) :
    review check_430f518651dd_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_430f518651dd_19 x :=
  witness _ _
example : tests check_430f518651dd_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《徐州市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b731fce8104ad
原文节选
第三条（节选）　本市各级人民政府应当把档案事业纳入国民经济和社会发展规划，把档案信息化建设纳入政府信息化建设规划。
各级职责
-/
def check_e55ba3290d47_3 : Rule := ⟨.localLevels, "本市各级人民政府", "把档案事业纳入国民经济和社会发展规划，把档案信息化建设纳入政府信息化建设规划", false⟩
theorem rule_e55ba3290d47_3 (xs : List Entry) :
    review check_e55ba3290d47_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e55ba3290d47_3 x :=
  witness _ _
example : tests check_e55ba3290d47_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《徐州市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c8bd8af54c3
原文节选
第二十四条（节选）　任何单位和个人不得损毁、擅自占用无障碍设施或者改变其用途。
普遍禁止
-/
def check_77dfcd2e29d2_24 : Rule := ⟨.publicActors, "任何单位和个人", "损毁、擅自占用无障碍设施或者改变其用途", true⟩
theorem rule_77dfcd2e29d2_24 (xs : List Entry) :
    review check_77dfcd2e29d2_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_77dfcd2e29d2_24 x :=
  witness _ _
example : tests check_77dfcd2e29d2_24 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第三十二条（节选）　任何单位和个人不得编造、故意传播有关事故的虚假信息。
普遍禁止
-/
def check_352ab8a51149_32 : Rule := ⟨.publicActors, "任何单位和个人", "编造、故意传播有关事故的虚假信息", true⟩
theorem rule_352ab8a51149_32 (xs : List Entry) :
    review check_352ab8a51149_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_352ab8a51149_32 x :=
  witness _ _
example : tests check_352ab8a51149_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《徐州市淮海战役红色资源保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195412a6efe20d7
原文节选
第四十五条（节选）　任何单位和个人不得在园区保护范围内从事有损烈士形象、有损纪念烈士环境和氛围的活动。
普遍禁止
-/
def check_735915ceab09_45 : Rule := ⟨.publicActors, "任何单位和个人", "在园区保护范围内从事有损烈士形象、有损纪念烈士环境和氛围的活动", true⟩
theorem rule_735915ceab09_45 (xs : List Entry) :
    review check_735915ceab09_45 xs = .conflict ↔ ∃ x ∈ xs, contrary check_735915ceab09_45 x :=
  witness _ _
example : tests check_735915ceab09_45 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第五条（节选）　村民委员会、居民委员会应当做好生活垃圾分类管理的宣传、指导等工作，配合镇人民政府、街道办事处组织、动员和督促村民、居民开展生活垃圾减量与分类投放。
村居委员会职责
-/
def check_ccf36245318f_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "做好生活垃圾分类管理的宣传、指导等工作，配合镇人民政府、街道办事处组织、动员和督促村民、居民开展生活垃圾减量与分类投放", false⟩
theorem rule_ccf36245318f_5 (xs : List Entry) :
    review check_ccf36245318f_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ccf36245318f_5 x :=
  witness _ _
example : tests check_ccf36245318f_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《徐州市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080710edf7160
原文节选
第二十一条（节选）　任何单位和个人都应当在指定的地点将生活垃圾分类投放至相应标识的生活垃圾分类收集容器内。
普遍义务
-/
def check_ccf36245318f_21 : Rule := ⟨.publicActors, "任何单位和个人都", "在指定的地点将生活垃圾分类投放至相应标识的生活垃圾分类收集容器内", false⟩
theorem rule_ccf36245318f_21 (xs : List Entry) :
    review check_ccf36245318f_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ccf36245318f_21 x :=
  witness _ _
example : tests check_ccf36245318f_21 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《徐州市老年教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd75711c3f
原文节选
第十七条（节选）　任何组织或者个人不得利用老年教育机构、老年教育场所从事宗教活动或者妨碍正常教学秩序的商业活动。
普遍禁止
-/
def check_b254fc823888_17 : Rule := ⟨.publicActors, "任何组织或者个人", "利用老年教育机构、老年教育场所从事宗教活动或者妨碍正常教学秩序的商业活动", true⟩
theorem rule_b254fc823888_17 (xs : List Entry) :
    review check_b254fc823888_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b254fc823888_17 x :=
  witness _ _
example : tests check_b254fc823888_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《徐州市轨道交通条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cad10a9bb0e0e
原文节选
第二十条（节选）　任何单位或个人不得毁坏或者擅自移动。
普遍禁止
-/
def check_9394495c249c_20 : Rule := ⟨.publicActors, "任何单位或个人", "毁坏或者擅自移动", true⟩
theorem rule_9394495c249c_20 (xs : List Entry) :
    review check_9394495c249c_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9394495c249c_20 x :=
  witness _ _
example : tests check_9394495c249c_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
