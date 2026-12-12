import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《焦作市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c761af377094f
原文节选
第十六条（节选）　中小学校调整后的富余资产和闲置校区应当优先设立幼儿园。
行动优先性核对
-/
def check_ac034c418a84_16 : Rule := ⟨"中小学校调整后的富余资产和闲置校区", .priority, "优先", "设立幼儿园"⟩
theorem rule_ac034c418a84_16 (e : Evidence) :
    review check_ac034c418a84_16 e = .met ↔ fulfilled check_ac034c418a84_16 e :=
  met_iff check_ac034c418a84_16 e
example : tests check_ac034c418a84_16 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《焦作市北山生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f31ab9d54d7
原文节选
第二十九条（节选）　市、相关县（市）、区人民政府应当依法做好北山范围内山体崩塌、滑坡、泥石流等地质灾害防治工作，
行动合法性核对
-/
def check_1083206f7556_29 : Rule := ⟨"市、相关县（市）、区人民政府", .lawful, "依法", "做好北山范围内山体崩塌、滑坡、泥石流等地质灾害防治工作"⟩
theorem rule_1083206f7556_29 (e : Evidence) :
    review check_1083206f7556_29 e = .met ↔ fulfilled check_1083206f7556_29 e :=
  met_iff check_1083206f7556_29 e
example : tests check_1083206f7556_29 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《焦作市国土空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd47160207f9
原文节选
第二十条（节选）　城镇建设应当优先使用存量建设用地，
行动优先性核对
-/
def check_ad3f4c51018f_20 : Rule := ⟨"城镇建设", .priority, "优先", "使用存量建设用地"⟩
theorem rule_ad3f4c51018f_20 (e : Evidence) :
    review check_ad3f4c51018f_20 e = .met ↔ fulfilled check_ad3f4c51018f_20 e :=
  met_iff check_ad3f4c51018f_20 e
example : tests check_ad3f4c51018f_20 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《焦作市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540196e7c4f14f547b
原文节选
第十六条（节选）　调研项目应当认真组织实施。
办理程度核对
-/
def check_2171a2ca3155_16 : Rule := ⟨"调研项目", .quality, "认真", "组织实施"⟩
theorem rule_2171a2ca3155_16 (e : Evidence) :
    review check_2171a2ca3155_16 e = .met ↔ fulfilled check_2171a2ca3155_16 e :=
  met_iff check_2171a2ca3155_16 e
example : tests check_2171a2ca3155_16 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第十二条（节选）　城市绿地系统规划应当合理确定绿地面积，
办理程度核对
-/
def check_49d37d16ddd2_12 : Rule := ⟨"城市绿地系统规划", .quality, "合理", "确定绿地面积"⟩
theorem rule_49d37d16ddd2_12 (e : Evidence) :
    review check_49d37d16ddd2_12 e = .met ↔ fulfilled check_49d37d16ddd2_12 e :=
  met_iff check_49d37d16ddd2_12 e
example : tests check_49d37d16ddd2_12 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《焦作市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167f93eb7fe6bd0
原文节选
第二十一条（节选）　高速公路、城市高架、城市桥梁等的出入口周边，应当按照道路绿化规划与设计规范实施绿化。
行动与明示依据核对
-/
def check_49d37d16ddd2_21 : Rule := ⟨"高速公路、城市高架、城市桥梁等的出入口周边，", .reference, "按照道路绿化规划与设计规范", "实施绿化"⟩
theorem rule_49d37d16ddd2_21 (e : Evidence) :
    review check_49d37d16ddd2_21 e = .met ↔ fulfilled check_49d37d16ddd2_21 e :=
  met_iff check_49d37d16ddd2_21 e
example : tests check_49d37d16ddd2_21 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《焦作市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06f2d986d45f1
原文节选
第三十三条（节选）　植树造林、新建绿化工程应当优先选用不易产生飞絮的树木、花草。
行动优先性核对
-/
def check_0abe56a7124d_33 : Rule := ⟨"植树造林、新建绿化工程", .priority, "优先", "选用不易产生飞絮的树木、花草"⟩
theorem rule_0abe56a7124d_33 (e : Evidence) :
    review check_0abe56a7124d_33 e = .met ↔ fulfilled check_0abe56a7124d_33 e :=
  met_iff check_0abe56a7124d_33 e
example : tests check_0abe56a7124d_33 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《焦作市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f374eff5505
原文节选
第十五条（节选）　商品的生产者、销售者应当严格执行对限制产品过度包装的有关规定，
办理程度核对
-/
def check_a155eacb85eb_15 : Rule := ⟨"商品的生产者、销售者", .quality, "严格", "执行对限制产品过度包装的有关规定"⟩
theorem rule_a155eacb85eb_15 (e : Evidence) :
    review check_a155eacb85eb_15 e = .met ↔ fulfilled check_a155eacb85eb_15 e :=
  met_iff check_a155eacb85eb_15 e
example : tests check_a155eacb85eb_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
