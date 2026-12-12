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

/- 《山南市农牧区人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018dc9a5ecec47fd
原文节选
第十四条（节选）　任何单位和个人不得向公共场所、村庄街道、河道、沟渠、湖泊、水库等倾倒或者排放生活污水。
普遍禁止
-/
def check_f82f8e034892_14 : Rule := ⟨.publicActors, "任何单位和个人", "向公共场所、村庄街道、河道、沟渠、湖泊、水库等倾倒或者排放生活污水", true⟩
theorem rule_f82f8e034892_14 (xs : List Entry) :
    review check_f82f8e034892_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f82f8e034892_14 x :=
  witness _ _
example : tests check_f82f8e034892_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山南市城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818774f541018788402ec7041a
原文节选
第十五条（节选）　各级人民政府、各有关部门应当做好接诉即办工作，依法及时办理有关诉求，有效化解社会矛盾纠纷。
各级职责
-/
def check_22bdd2e2cd33_15 : Rule := ⟨.localLevels, "各级人民政府、各有关部门", "做好接诉即办工作，依法及时办理有关诉求，有效化解社会矛盾纠纷", false⟩
theorem rule_22bdd2e2cd33_15 (xs : List Entry) :
    review check_22bdd2e2cd33_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_22bdd2e2cd33_15 x :=
  witness _ _
example : tests check_22bdd2e2cd33_15 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第五条（节选）　乡（镇）人民政府、街道办事处应当做好本辖区内的绿化工作。
乡镇和街道职责
-/
def check_97f37fe3d4c7_5 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "做好本辖区内的绿化工作", false⟩
theorem rule_97f37fe3d4c7_5 (xs : List Entry) :
    review check_97f37fe3d4c7_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97f37fe3d4c7_5 x :=
  witness _ _
example : tests check_97f37fe3d4c7_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第七条（节选）　各级人民政府应当对绿化工作做出显著成绩的单位或者个人给予表彰和奖励。
各级职责
-/
def check_97f37fe3d4c7_7 : Rule := ⟨.localLevels, "各级人民政府", "对绿化工作做出显著成绩的单位或者个人给予表彰和奖励", false⟩
theorem rule_97f37fe3d4c7_7 (xs : List Entry) :
    review check_97f37fe3d4c7_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97f37fe3d4c7_7 x :=
  witness _ _
example : tests check_97f37fe3d4c7_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山南市城乡绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9cff9d00f88
原文节选
第二十七条（节选）　任何单位和个人都不得损伤城市树木花草绿化设施。
普遍禁止
-/
def check_97f37fe3d4c7_27 : Rule := ⟨.publicActors, "任何单位和个人都", "损伤城市树木花草绿化设施", true⟩
theorem rule_97f37fe3d4c7_27 (xs : List Entry) :
    review check_97f37fe3d4c7_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_97f37fe3d4c7_27 x :=
  witness _ _
example : tests check_97f37fe3d4c7_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第二十二条（节选）　任何单位和个人不得有损坏城市树木花草和绿化设施，擅自砍伐城市树木，砍伐、擅自迁移古树名木等破坏城市绿化的行为。
普遍禁止
-/
def check_45e070625b82_22 : Rule := ⟨.publicActors, "任何单位和个人", "有损坏城市树木花草和绿化设施，擅自砍伐城市树木，砍伐、擅自迁移古树名木等破坏城市绿化的行为", true⟩
theorem rule_45e070625b82_22 (xs : List Entry) :
    review check_45e070625b82_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_45e070625b82_22 x :=
  witness _ _
example : tests check_45e070625b82_22 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山南市城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b1175700bb
原文节选
第二十七条（节选）　任何单位和个人都应当依法在指定的地点分类投放生活垃圾。
普遍义务
-/
def check_45e070625b82_27 : Rule := ⟨.publicActors, "任何单位和个人都", "依法在指定的地点分类投放生活垃圾", false⟩
theorem rule_45e070625b82_27 (xs : List Entry) :
    review check_45e070625b82_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_45e070625b82_27 x :=
  witness _ _
example : tests check_45e070625b82_27 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山南市实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb8573baf4339
原文节选
第二十四条（节选）　各级人民政府应当组织开展河湖保护主题宣传以及其他活动，发动全社会做好河湖保护工作。
各级职责
-/
def check_cff69a0b8181_24 : Rule := ⟨.localLevels, "各级人民政府", "组织开展河湖保护主题宣传以及其他活动，发动全社会做好河湖保护工作", false⟩
theorem rule_cff69a0b8181_24 (xs : List Entry) :
    review check_cff69a0b8181_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_cff69a0b8181_24 x :=
  witness _ _
example : tests check_cff69a0b8181_24 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山南市文化旅游融合发展促进条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fff96fb4f9d
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当做好辖区内促进文化旅游融合发展相关工作。
乡镇和街道职责
-/
def check_1e7beb315855_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "做好辖区内促进文化旅游融合发展相关工作", false⟩
theorem rule_1e7beb315855_4 (xs : List Entry) :
    review check_1e7beb315855_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1e7beb315855_4 x :=
  witness _ _
example : tests check_1e7beb315855_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山南市砂石料开采管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fc21fed36cd
原文节选
第二十七条（节选）　任何单位或者个人不得擅自移动或者损毁。
普遍禁止
-/
def check_ad216f7c397d_27 : Rule := ⟨.publicActors, "任何单位或者个人", "擅自移动或者损毁", true⟩
theorem rule_ad216f7c397d_27 (xs : List Entry) :
    review check_ad216f7c397d_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_ad216f7c397d_27 x :=
  witness _ _
example : tests check_ad216f7c397d_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山南市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817b38ae12017b39a3bc6801ab
原文节选
第七条（节选）　村（居）民委员会应当协助乡（镇）人民政府、街道办事处做好红色文化资源的保护、利用和监管等工作。
村居委员会职责
-/
def check_5b6f965d9a34_7 : Rule := ⟨.committees, "村（居）民委员会", "协助乡（镇）人民政府、街道办事处做好红色文化资源的保护、利用和监管等工作", false⟩
theorem rule_5b6f965d9a34_7 (xs : List Entry) :
    review check_5b6f965d9a34_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5b6f965d9a34_7 x :=
  witness _ _
example : tests check_5b6f965d9a34_7 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《山南市羊卓雍错保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016cb84d0232432e
原文节选
第二十九条（节选）　各级人民政府及其相关职能部门应当组织开展保护母亲湖主题宣传以及其他活动，发动全社会做好羊卓雍错保护工作。
各级职责
-/
def check_0a781e34c219_29 : Rule := ⟨.localLevels, "各级人民政府及其相关职能部门", "组织开展保护母亲湖主题宣传以及其他活动，发动全社会做好羊卓雍错保护工作", false⟩
theorem rule_0a781e34c219_29 (xs : List Entry) :
    review check_0a781e34c219_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0a781e34c219_29 x :=
  witness _ _
example : tests check_0a781e34c219_29 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
