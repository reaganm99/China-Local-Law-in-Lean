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

/- 《海口市传统村落保护规定》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488ce70d454f3
原文节选
第十三条（节选）　任何组织和个人不得擅自设置、移动、涂改或者损毁标志牌和保护标识。
普遍禁止
-/
def check_4ad65a9a9418_13 : Rule := ⟨.publicActors, "任何组织和个人", "擅自设置、移动、涂改或者损毁标志牌和保护标识", true⟩
theorem rule_4ad65a9a9418_13 (xs : List Entry) :
    review check_4ad65a9a9418_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4ad65a9a9418_13 x :=
  witness _ _
example : tests check_4ad65a9a9418_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第十七条（节选）　任何单位和个人不得擅自设置、移动、涂改或者损毁标志牌。
普遍禁止
-/
def check_606fdc3be4c2_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自设置、移动、涂改或者损毁标志牌", true⟩
theorem rule_606fdc3be4c2_17 (xs : List Entry) :
    review check_606fdc3be4c2_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_606fdc3be4c2_17 x :=
  witness _ _
example : tests check_606fdc3be4c2_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第三十二条（节选）　任何单位或者个人不得损坏重要历史遗址（迹）纪念标志。
普遍禁止
-/
def check_606fdc3be4c2_32 : Rule := ⟨.publicActors, "任何单位或者个人", "损坏重要历史遗址（迹）纪念标志", true⟩
theorem rule_606fdc3be4c2_32 (xs : List Entry) :
    review check_606fdc3be4c2_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_606fdc3be4c2_32 x :=
  witness _ _
example : tests check_606fdc3be4c2_32 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海口市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b300e82363e3
原文节选
第四十三条（节选）　任何单位和个人不得侵占、破坏非物质文化遗产代表性项目的资料、实物以及相关的建筑物、场所、遗迹等。
普遍禁止
-/
def check_606fdc3be4c2_43 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、破坏非物质文化遗产代表性项目的资料、实物以及相关的建筑物、场所、遗迹等", true⟩
theorem rule_606fdc3be4c2_43 (xs : List Entry) :
    review check_606fdc3be4c2_43 xs = .conflict ↔ ∃ x ∈ xs, contrary check_606fdc3be4c2_43 x :=
  witness _ _
example : tests check_606fdc3be4c2_43 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海口市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280def044e5f
原文节选
第八条（节选）　任何单位和个人都应当遵守经依法批准并公布的城乡规划，服从规划管理。
普遍义务
-/
def check_bfbbf9ab7d58_8 : Rule := ⟨.publicActors, "任何单位和个人都", "遵守经依法批准并公布的城乡规划，服从规划管理", false⟩
theorem rule_bfbbf9ab7d58_8 (xs : List Entry) :
    review check_bfbbf9ab7d58_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bfbbf9ab7d58_8 x :=
  witness _ _
example : tests check_bfbbf9ab7d58_8 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海口市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190b99e50ca1319
原文节选
第三条（节选）　居（村）民委员会应当协助镇人民政府、街道办事处做好居家养老服务工作，登记老年人基本信息，调查和反映老年人服务需求，组织开展有益于老年人身心健康的活动等。
村居委员会职责
-/
def check_53b99561f587_3 : Rule := ⟨.committees, "居（村）民委员会", "协助镇人民政府、街道办事处做好居家养老服务工作，登记老年人基本信息，调查和反映老年人服务需求，组织开展有益于老年人身心健康的活动等", false⟩
theorem rule_53b99561f587_3 (xs : List Entry) :
    review check_53b99561f587_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_53b99561f587_3 x :=
  witness _ _
example : tests check_53b99561f587_3 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海口市湿地保护若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166af766e670880
原文节选
第十一条（节选）　任何单位和个人不得擅自涂改、掩埋、移动、损毁或者破坏湿地保护界标。
普遍禁止
-/
def check_0ce9a4b9a5e4_11 : Rule := ⟨.publicActors, "任何单位和个人", "擅自涂改、掩埋、移动、损毁或者破坏湿地保护界标", true⟩
theorem rule_0ce9a4b9a5e4_11 (xs : List Entry) :
    review check_0ce9a4b9a5e4_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0ce9a4b9a5e4_11 x :=
  witness _ _
example : tests check_0ce9a4b9a5e4_11 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海口市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fcb562b84ae5
原文节选
第二十七条（节选）　任何单位和个人不得移动、覆盖、涂改、拆除或者损坏燃气警示标志。
普遍禁止
-/
def check_a85441047056_27 : Rule := ⟨.publicActors, "任何单位和个人", "移动、覆盖、涂改、拆除或者损坏燃气警示标志", true⟩
theorem rule_a85441047056_27 (xs : List Entry) :
    review check_a85441047056_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a85441047056_27 x :=
  witness _ _
example : tests check_a85441047056_27 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海口市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd35d13e3d
原文节选
第十三条（节选）　居（村）民委员会应当确定专（兼）职爱国卫生工作人员，做好本辖区内的爱国卫生工作。
村居委员会职责
-/
def check_6b5b02c7cf71_13 : Rule := ⟨.committees, "居（村）民委员会", "确定专（兼）职爱国卫生工作人员，做好本辖区内的爱国卫生工作", false⟩
theorem rule_6b5b02c7cf71_13 (xs : List Entry) :
    review check_6b5b02c7cf71_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6b5b02c7cf71_13 x :=
  witness _ _
example : tests check_6b5b02c7cf71_13 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第二十三条（节选）　居民委员会、村民委员会应当根据城乡劳动人口的特点，开展科普宣传，组织多种形式的科普活动，促进文明健康生活方式的形成。
村居委员会职责
-/
def check_beea3571e9a6_23 : Rule := ⟨.committees, "居民委员会、村民委员会", "根据城乡劳动人口的特点，开展科普宣传，组织多种形式的科普活动，促进文明健康生活方式的形成", false⟩
theorem rule_beea3571e9a6_23 (xs : List Entry) :
    review check_beea3571e9a6_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_beea3571e9a6_23 x :=
  witness _ _
example : tests check_beea3571e9a6_23 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海口市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281148a951ba
原文节选
第三十六条（节选）　任何单位和个人不得扰乱科普场馆秩序或者损毁科普场馆、设施。
普遍禁止
-/
def check_beea3571e9a6_36 : Rule := ⟨.publicActors, "任何单位和个人", "扰乱科普场馆秩序或者损毁科普场馆、设施", true⟩
theorem rule_beea3571e9a6_36 (xs : List Entry) :
    review check_beea3571e9a6_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_beea3571e9a6_36 x :=
  witness _ _
example : tests check_beea3571e9a6_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《海口市美舍河保护管理规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b2a256e22
原文节选
第十六条（节选）　任何单位和个人都应当爱护美舍河保护管理范围内的动植物。
普遍义务
-/
def check_c31ffc7ce71c_16 : Rule := ⟨.publicActors, "任何单位和个人都", "爱护美舍河保护管理范围内的动植物", false⟩
theorem rule_c31ffc7ce71c_16 (xs : List Entry) :
    review check_c31ffc7ce71c_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c31ffc7ce71c_16 x :=
  witness _ _
example : tests check_c31ffc7ce71c_16 .unit .person .other =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
