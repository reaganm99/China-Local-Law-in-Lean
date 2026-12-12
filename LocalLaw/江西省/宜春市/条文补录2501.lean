import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《宜春市城区农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601857befbd30014a
原文节选
第十九条（节选）　临时销售者应当依法接受农贸市场开办者管理，
行动合法性核对
-/
def check_b3ff1089132b_19 : Rule := ⟨"临时销售者", .lawful, "依法", "接受农贸市场开办者管理"⟩
theorem rule_b3ff1089132b_19 (e : Evidence) :
    review check_b3ff1089132b_19 e = .met ↔ fulfilled check_b3ff1089132b_19 e :=
  met_iff check_b3ff1089132b_19 e
example : tests check_b3ff1089132b_19 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第二十三条（节选）　大型户外广告的设置应当依法办理审批手续。
行动合法性核对
-/
def check_55eb2ab81a46_23 : Rule := ⟨"大型户外广告的设置", .lawful, "依法", "办理审批手续"⟩
theorem rule_55eb2ab81a46_23 (e : Evidence) :
    review check_55eb2ab81a46_23 e = .met ↔ fulfilled check_55eb2ab81a46_23 e :=
  met_iff check_55eb2ab81a46_23 e
example : tests check_55eb2ab81a46_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜春市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e0979252c7c
原文节选
第六条（节选）　机关、社会团体、企业事业单位和其他组织应当按照各自职责做好文明行为促进工作。
行动与明示依据核对
-/
def check_380079c54302_6 : Rule := ⟨"机关、社会团体、企业事业单位和其他组织", .reference, "按照各自职责", "做好文明行为促进工作"⟩
theorem rule_380079c54302_6 (e : Evidence) :
    review check_380079c54302_6 e = .met ↔ fulfilled check_380079c54302_6 e :=
  met_iff check_380079c54302_6 e
example : tests check_380079c54302_6 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜春市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce868e9143ff9
原文节选
第十五条（节选）　商品生产者和销售者应当严格执行国家、省和本市对限制产品过度包装的标准和要求，
办理程度核对
-/
def check_7f6cc3eec192_15 : Rule := ⟨"商品生产者和销售者", .quality, "严格", "执行国家、省和本市对限制产品过度包装的标准和要求"⟩
theorem rule_7f6cc3eec192_15 (e : Evidence) :
    review check_7f6cc3eec192_15 e = .met ↔ fulfilled check_7f6cc3eec192_15 e :=
  met_iff check_7f6cc3eec192_15 e
example : tests check_7f6cc3eec192_15 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《宜春市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b6a558f28b7
原文节选
第十条（节选）　市人民代表大会有关专门委员会、常务委员会工作机构应当提前参与有关方面的法规草案起草工作；
行动时效性核对
-/
def check_c51bdda93d44_10 : Rule := ⟨"市人民代表大会有关专门委员会、常务委员会工作机构", .timing, "提前", "参与有关方面的法规草案起草工作"⟩
theorem rule_c51bdda93d44_10 (e : Evidence) :
    review check_c51bdda93d44_10 e = .met ↔ fulfilled check_c51bdda93d44_10 e :=
  met_iff check_c51bdda93d44_10 e
example : tests check_c51bdda93d44_10 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
