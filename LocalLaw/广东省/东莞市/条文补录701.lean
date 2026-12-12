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

/- 《东莞市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2103e0c4c32eb
原文节选
第十七条（节选）　任何单位和个人不得擅自挖掘城市道路。
普遍禁止
-/
def check_fa0e74f8f417_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自挖掘城市道路", true⟩
theorem rule_fa0e74f8f417_17 (xs : List Entry) :
    review check_fa0e74f8f417_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fa0e74f8f417_17 x :=
  witness _ _
example : tests check_fa0e74f8f417_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《东莞市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2106b4b0d36ef
原文节选
第十一条（节选）　任何单位和个人不得将建筑垃圾与生活垃圾、工业固体废物、危险废物、污泥、河道疏浚底泥等固体废物混合堆放、处置。
普遍禁止
-/
def check_cc5fd54fd3b5_11 : Rule := ⟨.publicActors, "任何单位和个人", "将建筑垃圾与生活垃圾、工业固体废物、危险废物、污泥、河道疏浚底泥等固体废物混合堆放、处置", true⟩
theorem rule_cc5fd54fd3b5_11 (xs : List Entry) :
    review check_cc5fd54fd3b5_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cc5fd54fd3b5_11 x :=
  witness _ _
example : tests check_cc5fd54fd3b5_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《东莞市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd8610186df424af26469
原文节选
第六条（节选）　村民委员会、居民委员会应当做好文明行为的宣传、教育和引导，将文明行为规范纳入村规民约、居民公约，协助人民政府以及有关部门做好文明行为促进工作。
村居委员会职责
-/
def check_c6ed0a405891_6 : Rule := ⟨.committees, "村民委员会、居民委员会", "做好文明行为的宣传、教育和引导，将文明行为规范纳入村规民约、居民公约，协助人民政府以及有关部门做好文明行为促进工作", false⟩
theorem rule_c6ed0a405891_6 (xs : List Entry) :
    review check_c6ed0a405891_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c6ed0a405891_6 x :=
  witness _ _
example : tests check_c6ed0a405891_6 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《东莞市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a4eaf7254520
原文节选
第五条（节选）　村民委员会、居民委员会应当协助镇人民政府（街道办事处）做好气象灾害防御知识宣传、预警信息传播、应急联络、灾情收集报告、应急演练和应急处置等工作。
村居委员会职责
-/
def check_5b537ffb3585_5 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助镇人民政府（街道办事处）做好气象灾害防御知识宣传、预警信息传播、应急联络、灾情收集报告、应急演练和应急处置等工作", false⟩
theorem rule_5b537ffb3585_5 (xs : List Entry) :
    review check_5b537ffb3585_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5b537ffb3585_5 x :=
  witness _ _
example : tests check_5b537ffb3585_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《东莞市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173eaf1da5f38eb
原文节选
第二十一条（节选）　任何单位和个人不得擅自占用、损坏水土保持设施。
普遍禁止
-/
def check_de37a1221e66_21 : Rule := ⟨.publicActors, "任何单位和个人", "擅自占用、损坏水土保持设施", true⟩
theorem rule_de37a1221e66_21 (xs : List Entry) :
    review check_de37a1221e66_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_de37a1221e66_21 x :=
  witness _ _
example : tests check_de37a1221e66_21 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《东莞市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d117efe07ca
原文节选
第五十四条（节选）　任何单位和个人不得挪用、侵占共有收益。
普遍禁止
-/
def check_0c0536d35958_54 : Rule := ⟨.publicActors, "任何单位和个人", "挪用、侵占共有收益", true⟩
theorem rule_0c0536d35958_54 (xs : List Entry) :
    review check_0c0536d35958_54 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0c0536d35958_54 x :=
  witness _ _
example : tests check_0c0536d35958_54 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第三条（节选）　村民委员会、居民委员会应当积极参与并协助做好生态文明建设的相关工作。
村居委员会职责
-/
def check_01c1ef5b7e52_3 : Rule := ⟨.committees, "村民委员会、居民委员会", "积极参与并协助做好生态文明建设的相关工作", false⟩
theorem rule_01c1ef5b7e52_3 (xs : List Entry) :
    review check_01c1ef5b7e52_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01c1ef5b7e52_3 x :=
  witness _ _
example : tests check_01c1ef5b7e52_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第七条（节选）　任何单位和个人都应当遵守国家和省依法划定的生态保护红线，保证生态保护红线保护优先的地位。
普遍义务
-/
def check_01c1ef5b7e52_7 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守国家和省依法划定的生态保护红线，保证生态保护红线保护优先的地位", false⟩
theorem rule_01c1ef5b7e52_7 (xs : List Entry) :
    review check_01c1ef5b7e52_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01c1ef5b7e52_7 x :=
  witness _ _
example : tests check_01c1ef5b7e52_7 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《东莞市生态文明建设促进与保障条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107139eb3772
原文节选
第三十一条（节选）　任何单位和个人应当自觉遵守生活垃圾分类与减量的规定，减少生活垃圾产生，分类投放生活垃圾。
普遍义务
-/
def check_01c1ef5b7e52_31 : Rule := ⟨.publicActors, "任何单位和个人", "自觉遵守生活垃圾分类与减量的规定，减少生活垃圾产生，分类投放生活垃圾", false⟩
theorem rule_01c1ef5b7e52_31 (xs : List Entry) :
    review check_01c1ef5b7e52_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_01c1ef5b7e52_31 x :=
  witness _ _
example : tests check_01c1ef5b7e52_31 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
