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

/- 《丹东市农村垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171b9f1300171c90f054c08f8
原文节选
第八条（节选）　各级人民政府应当制定激励政策，引导、鼓励企业、个人积极参与农村垃圾治理，吸收社会资金支持农村垃圾治理。
各级职责
-/
def check_78f27b9850b9_8 : Rule := ⟨.localLevels, "各级人民政府", "制定激励政策，引导、鼓励企业、个人积极参与农村垃圾治理，吸收社会资金支持农村垃圾治理", false⟩
theorem rule_78f27b9850b9_8 (xs : List Entry) :
    review check_78f27b9850b9_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_78f27b9850b9_8 x :=
  witness _ _
example : tests check_78f27b9850b9_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第十五条（节选）　任何单位和个人不得擅自改装、移动、覆盖、拆除、损坏共用供热设施和供热安全警示标识。
普遍禁止
-/
def check_428261599381_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改装、移动、覆盖、拆除、损坏共用供热设施和供热安全警示标识", true⟩
theorem rule_428261599381_15 (xs : List Entry) :
    review check_428261599381_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_428261599381_15 x :=
  witness _ _
example : tests check_428261599381_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第五条（节选）　居民委员会、村民委员会应当加强文明行为宣传和引导，协助做好文明行为促进工作。
村居委员会职责
-/
def check_2de90f02b8fc_5 : Rule := ⟨.committees, "居民委员会、村民委员会", "加强文明行为宣传和引导，协助做好文明行为促进工作", false⟩
theorem rule_2de90f02b8fc_5 (xs : List Entry) :
    review check_2de90f02b8fc_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2de90f02b8fc_5 x :=
  witness _ _
example : tests check_2de90f02b8fc_5 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第十七条（节选）　任何单位和个人不得无照从事经营性停车设施活动。
普遍禁止
-/
def check_29cafb5215a4_17 : Rule := ⟨.publicActors, "任何单位和个人", "无照从事经营性停车设施活动", true⟩
theorem rule_29cafb5215a4_17 (xs : List Entry) :
    review check_29cafb5215a4_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29cafb5215a4_17 x :=
  witness _ _
example : tests check_29cafb5215a4_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《丹东市机动车停放条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187cb5ba6932b02
原文节选
第十九条（节选）　任何单位和个人不得违反规划将停车设施改作他用。
普遍禁止
-/
def check_29cafb5215a4_19 : Rule := ⟨.publicActors, "任何单位和个人", "违反规划将停车设施改作他用", true⟩
theorem rule_29cafb5215a4_19 (xs : List Entry) :
    review check_29cafb5215a4_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29cafb5215a4_19 x :=
  witness _ _
example : tests check_29cafb5215a4_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第十五条（节选）　任何单位和个人不得擅自移动、损毁界桩和标识牌。
普遍禁止
-/
def check_094012389146_15 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁界桩和标识牌", true⟩
theorem rule_094012389146_15 (xs : List Entry) :
    review check_094012389146_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_094012389146_15 x :=
  witness _ _
example : tests check_094012389146_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《丹东市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c53cf27b03c6
原文节选
第三十六条（节选）　村民委员会、居民委员会应当协助做好本村、居所在河段的采砂管理工作。
村居委员会职责
-/
def check_094012389146_36 : Rule := ⟨.committees, "村民委员会、居民委员会", "协助做好本村、居所在河段的采砂管理工作", false⟩
theorem rule_094012389146_36 (xs : List Entry) :
    review check_094012389146_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_094012389146_36 x :=
  witness _ _
example : tests check_094012389146_36 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
