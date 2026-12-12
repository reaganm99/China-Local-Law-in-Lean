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

/- 《拉萨市中心城区水系保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c8506580d68a2
原文节选
第十九条（节选）　任何单位和个人不得擅自在水系放生外来物种。
普遍禁止
-/
def check_235a1e614333_19 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在水系放生外来物种", true⟩
theorem rule_235a1e614333_19 (xs : List Entry) :
    review check_235a1e614333_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_235a1e614333_19 x :=
  witness _ _
example : tests check_235a1e614333_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当配合有关部门做好旅游资源保护和利用、基础设施建设和维护、旅游安全监管、旅游秩序维护和文明旅游宣传等工作。
乡镇和街道职责
-/
def check_f15b0f499e32_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合有关部门做好旅游资源保护和利用、基础设施建设和维护、旅游安全监管、旅游秩序维护和文明旅游宣传等工作", false⟩
theorem rule_f15b0f499e32_4 (xs : List Entry) :
    review check_f15b0f499e32_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f15b0f499e32_4 x :=
  witness _ _
example : tests check_f15b0f499e32_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第六条（节选）　乡（镇）人民政府和街道办事处应当配合有关部门做好养犬管理工作。
乡镇和街道职责
-/
def check_d62ee5de5ed7_6 : Rule := ⟨.townAndStreet, "乡（镇）人民政府和街道办事处", "配合有关部门做好养犬管理工作", false⟩
theorem rule_d62ee5de5ed7_6 (xs : List Entry) :
    review check_d62ee5de5ed7_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d62ee5de5ed7_6 x :=
  witness _ _
example : tests check_d62ee5de5ed7_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当依法做好辖区内城市管理工作。
乡镇和街道职责
-/
def check_4cba56d63f79_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "依法做好辖区内城市管理工作", false⟩
theorem rule_4cba56d63f79_5 (xs : List Entry) :
    review check_4cba56d63f79_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4cba56d63f79_5 x :=
  witness _ _
example : tests check_4cba56d63f79_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第十八条（节选）　任何单位或者个人不得擅自占用城市道路、人行地下通道、人行天桥及其他公共场所摆摊设点、销售商品、堆放物料。
普遍禁止
-/
def check_4cba56d63f79_18 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自占用城市道路、人行地下通道、人行天桥及其他公共场所摆摊设点、销售商品、堆放物料", true⟩
theorem rule_4cba56d63f79_18 (xs : List Entry) :
    review check_4cba56d63f79_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4cba56d63f79_18 x :=
  witness _ _
example : tests check_4cba56d63f79_18 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第二十条（节选）　任何单位或者个人不得损坏城市树木花草和绿化设施。
普遍禁止
-/
def check_4cba56d63f79_20 : Rule := ⟨.publicActors, "任何单位或者个人", "损坏城市树木花草和绿化设施", true⟩
theorem rule_4cba56d63f79_20 (xs : List Entry) :
    review check_4cba56d63f79_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4cba56d63f79_20 x :=
  witness _ _
example : tests check_4cba56d63f79_20 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第五十三条（节选）　任何单位和个人不得擅自拆除、迁移、改建、停用环境卫生设施和改变环境卫生设施用途。
普遍禁止
-/
def check_bd5b83cfad63_53 : Rule := ⟨.publicActors, "任何单位和个人", "擅自拆除、迁移、改建、停用环境卫生设施和改变环境卫生设施用途", true⟩
theorem rule_bd5b83cfad63_53 (xs : List Entry) :
    review check_bd5b83cfad63_53 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd5b83cfad63_53 x :=
  witness _ _
example : tests check_bd5b83cfad63_53 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《拉萨市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b7766fef31ad
原文节选
第十一条（节选）　任何单位和个人不得将建筑垃圾与生活垃圾、工业固体废物、危险废物等其他固体废物混合堆放、处置。
普遍禁止
-/
def check_d62f32ccbf35_11 : Rule := ⟨.publicActors, "任何单位和个人", "将建筑垃圾与生活垃圾、工业固体废物、危险废物等其他固体废物混合堆放、处置", true⟩
theorem rule_d62f32ccbf35_11 (xs : List Entry) :
    review check_d62f32ccbf35_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d62f32ccbf35_11 x :=
  witness _ _
example : tests check_d62f32ccbf35_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《拉萨市机动车停车场条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149acc64b11a6
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当将机动车停车场纳入网格管理，配合有关主管部门做好本行政区域内机动车停车场的规划、建设、使用和管理的相关工作。
乡镇和街道职责
-/
def check_a19eb95e29a2_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将机动车停车场纳入网格管理，配合有关主管部门做好本行政区域内机动车停车场的规划、建设、使用和管理的相关工作", false⟩
theorem rule_a19eb95e29a2_5 (xs : List Entry) :
    review check_a19eb95e29a2_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a19eb95e29a2_5 x :=
  witness _ _
example : tests check_a19eb95e29a2_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第十一条（节选）　各级人民政府应当加大对村庄基础设施、公共服务设施、安全设施以及公益事业建设的投入，促进村庄建设整体发展。
各级职责
-/
def check_b75d8a82e50c_11 : Rule := ⟨.localLevels, "各级人民政府", "加大对村庄基础设施、公共服务设施、安全设施以及公益事业建设的投入，促进村庄建设整体发展", false⟩
theorem rule_b75d8a82e50c_11 (xs : List Entry) :
    review check_b75d8a82e50c_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b75d8a82e50c_11 x :=
  witness _ _
example : tests check_b75d8a82e50c_11 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第五条（节选）　村（居）民委员会应当组织村（居）民，协助政府及有关部门做好爱国卫生工作。
村居委员会职责
-/
def check_89b5bd1e1f8d_5 : Rule := ⟨.committees, "村（居）民委员会", "组织村（居）民，协助政府及有关部门做好爱国卫生工作", false⟩
theorem rule_89b5bd1e1f8d_5 (xs : List Entry) :
    review check_89b5bd1e1f8d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_89b5bd1e1f8d_5 x :=
  witness _ _
example : tests check_89b5bd1e1f8d_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《拉萨市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d5018942d0b48d4a21
原文节选
第六十七条（节选）　任何单位和个人不得挪用专项维修资金。
普遍禁止
-/
def check_6ce3c5d2fad8_67 : Rule := ⟨.publicActors, "任何单位和个人", "挪用专项维修资金", true⟩
theorem rule_6ce3c5d2fad8_67 (xs : List Entry) :
    review check_6ce3c5d2fad8_67 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ce3c5d2fad8_67 x :=
  witness _ _
example : tests check_6ce3c5d2fad8_67 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
