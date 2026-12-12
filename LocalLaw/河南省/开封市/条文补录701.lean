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

/- 《开封古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb125815347ac
原文节选
第十七条（节选）　任何单位和个人不得破坏开封城墙现存地上地下段落及整体走向。
普遍禁止
-/
def check_fdace2a45291_17 : Rule := ⟨.publicActors, "任何单位和个人", "破坏开封城墙现存地上地下段落及整体走向", true⟩
theorem rule_fdace2a45291_17 (xs : List Entry) :
    review check_fdace2a45291_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fdace2a45291_17 x :=
  witness _ _
example : tests check_fdace2a45291_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《开封市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f8967c6813456
原文节选
第十九条（节选）　任何单位和个人不得擅自在中小学校、幼儿园围墙上倚建各种建筑物、构筑物及其他设施。
普遍禁止
-/
def check_07ae270b0e0c_19 : Rule := ⟨.publicActors, "任何单位和个人", "擅自在中小学校、幼儿园围墙上倚建各种建筑物、构筑物及其他设施", true⟩
theorem rule_07ae270b0e0c_19 (xs : List Entry) :
    review check_07ae270b0e0c_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_07ae270b0e0c_19 x :=
  witness _ _
example : tests check_07ae270b0e0c_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《开封市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07b9e877f42
原文节选
第二十八条（节选）　任何单位和个人都不得破坏城市绿地系统规划用地的地形、地貌、水体和植被。
普遍禁止
-/
def check_025ff1eca78b_28 : Rule := ⟨.publicActors, "任何单位和个人都", "破坏城市绿地系统规划用地的地形、地貌、水体和植被", true⟩
theorem rule_025ff1eca78b_28 (xs : List Entry) :
    review check_025ff1eca78b_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_025ff1eca78b_28 x :=
  witness _ _
example : tests check_025ff1eca78b_28 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《开封市居家社区养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bb1162338459c
原文节选
第十二条（节选）　各级人民政府应当支持村民委员会、农村集体经济组织、社会力量等建设农村幸福院、养老服务站点、邻里互助点等农村居家社区养老服务设施。
各级职责
-/
def check_31f37b2dcf2a_12 : Rule := ⟨.localLevels, "各级人民政府", "支持村民委员会、农村集体经济组织、社会力量等建设农村幸福院、养老服务站点、邻里互助点等农村居家社区养老服务设施", false⟩
theorem rule_31f37b2dcf2a_12 (xs : List Entry) :
    review check_31f37b2dcf2a_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_31f37b2dcf2a_12 x :=
  witness _ _
example : tests check_31f37b2dcf2a_12 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《开封市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef9a1ec05824
原文节选
第四条（节选）　居民委员会、村民委员会应当协助做好文明行为促进相关工作。
村居委员会职责
-/
def check_5f2e532f03ce_4 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助做好文明行为促进相关工作", false⟩
theorem rule_5f2e532f03ce_4 (xs : List Entry) :
    review check_5f2e532f03ce_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5f2e532f03ce_4 x :=
  witness _ _
example : tests check_5f2e532f03ce_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当根据法律法规的规定做好本辖区内河湖保护与管理的相关工作。
乡镇和街道职责
-/
def check_f8defeea56dd_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据法律法规的规定做好本辖区内河湖保护与管理的相关工作", false⟩
theorem rule_f8defeea56dd_6 (xs : List Entry) :
    review check_f8defeea56dd_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8defeea56dd_6 x :=
  witness _ _
example : tests check_f8defeea56dd_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第十五条（节选）　任何单位和个人不得毁坏、拆除列入水文化专项保护名录中的古河道以及桥、闸等水工建筑物、构筑物和遗址。
普遍禁止
-/
def check_f8defeea56dd_15 : Rule := ⟨.publicActors, "任何单位和个人", "毁坏、拆除列入水文化专项保护名录中的古河道以及桥、闸等水工建筑物、构筑物和遗址", true⟩
theorem rule_f8defeea56dd_15 (xs : List Entry) :
    review check_f8defeea56dd_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8defeea56dd_15 x :=
  witness _ _
example : tests check_f8defeea56dd_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第十七条（节选）　任何单位和个人不得擅自移动、损毁河湖管理范围和堤防安全保护区保护标志。
普遍禁止
-/
def check_f8defeea56dd_17 : Rule := ⟨.publicActors, "任何单位和个人", "擅自移动、损毁河湖管理范围和堤防安全保护区保护标志", true⟩
theorem rule_f8defeea56dd_17 (xs : List Entry) :
    review check_f8defeea56dd_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f8defeea56dd_17 x :=
  witness _ _
example : tests check_f8defeea56dd_17 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
