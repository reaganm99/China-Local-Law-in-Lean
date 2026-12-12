import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《金昌市乡村清洁条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d36018b66c8
原文节选
第二十二条（节选）　乡（镇）人民政府应当严格落实废弃蔬菜处理利用属地管理责任，
办理程度核对
-/
def check_5a0cacbf064b_22 : Rule := ⟨"乡（镇）人民政府", .quality, "严格", "落实废弃蔬菜处理利用属地管理责任"⟩
theorem rule_5a0cacbf064b_22 (e : Evidence) :
    review check_5a0cacbf064b_22 e = .met ↔ fulfilled check_5a0cacbf064b_22 e :=
  met_iff check_5a0cacbf064b_22 e
example : tests check_5a0cacbf064b_22 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《金昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601932edad6d4682d
原文节选
第二十三条（节选）　犬只饲养人、管理人应当依法规范、文明科学养犬，
行动合法性核对
-/
def check_2f4a81e183ee_23 : Rule := ⟨"犬只饲养人、管理人", .lawful, "依法", "规范、文明科学养犬"⟩
theorem rule_2f4a81e183ee_23 (e : Evidence) :
    review check_2f4a81e183ee_23 e = .met ↔ fulfilled check_2f4a81e183ee_23 e :=
  met_iff check_2f4a81e183ee_23 e
example : tests check_2f4a81e183ee_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《金昌市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d36ddf54623
原文节选
第七条（节选）　产生生活垃圾的单位、家庭和个人应当依法履行生活垃圾源头减量和分类投放义务，
行动合法性核对
-/
def check_640436e9e365_7 : Rule := ⟨"产生生活垃圾的单位、家庭和个人", .lawful, "依法", "履行生活垃圾源头减量和分类投放义务"⟩
theorem rule_640436e9e365_7 (e : Evidence) :
    review check_640436e9e365_7 e = .met ↔ fulfilled check_640436e9e365_7 e :=
  met_iff check_640436e9e365_7 e
example : tests check_640436e9e365_7 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《金昌市市政公用设施管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ed2a126b04cf
原文节选
第三十五条（节选）　市政公用设施养护、维修主体应当严格执行技术规范，
办理程度核对
-/
def check_cf855e6c3864_35 : Rule := ⟨"市政公用设施养护、维修主体", .quality, "严格", "执行技术规范"⟩
theorem rule_cf855e6c3864_35 (e : Evidence) :
    review check_cf855e6c3864_35 e = .met ↔ fulfilled check_cf855e6c3864_35 e :=
  met_iff check_cf855e6c3864_35 e
example : tests check_cf855e6c3864_35 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第八条（节选）　国家机关、企事业单位、人民团体、其他组织和个人应当积极参与文明行为促进工作，
办理程度核对
-/
def check_50a9c0b106b1_8 : Rule := ⟨"国家机关、企事业单位、人民团体、其他组织和个人", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_50a9c0b106b1_8 (e : Evidence) :
    review check_50a9c0b106b1_8 e = .met ↔ fulfilled check_50a9c0b106b1_8 e :=
  met_iff check_50a9c0b106b1_8 e
example : tests check_50a9c0b106b1_8 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《金昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d34ce3566b8
原文节选
第三十三条（节选）　国家机关、企事业单位、人民团体和其他社会组织，应当依法制定文明行为引导措施与行业文明行为规范标准，
行动合法性核对
-/
def check_50a9c0b106b1_33 : Rule := ⟨"国家机关、企事业单位、人民团体和其他社会组织，", .lawful, "依法", "制定文明行为引导措施与行业文明行为规范标准"⟩
theorem rule_50a9c0b106b1_33 (e : Evidence) :
    review check_50a9c0b106b1_33 e = .met ↔ fulfilled check_50a9c0b106b1_33 e :=
  met_iff check_50a9c0b106b1_33 e
example : tests check_50a9c0b106b1_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第五十七条（节选）　对于物业服务人执行政府依法实施的应急处置措施和其他管理措施，业主、物业使用人应当依法予以配合。
行动合法性核对
-/
def check_376494846322_57 : Rule := ⟨"对于物业服务人执行政府依法实施的应急处置措施和其他管理措施，业主、物业使用人", .lawful, "依法", "予以配合"⟩
theorem rule_376494846322_57 (e : Evidence) :
    review check_376494846322_57 e = .met ↔ fulfilled check_376494846322_57 e :=
  met_iff check_376494846322_57 e
example : tests check_376494846322_57 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《金昌市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7c03b77c31bf
原文节选
第六十三条（节选）　物业买受人应当按照国家有关规定交纳建筑物及其附属设施的维修资金，
行动与明示依据核对
-/
def check_376494846322_63 : Rule := ⟨"物业买受人", .reference, "按照国家有关规定", "交纳建筑物及其附属设施的维修资金"⟩
theorem rule_376494846322_63 (e : Evidence) :
    review check_376494846322_63 e = .met ↔ fulfilled check_376494846322_63 e :=
  met_iff check_376494846322_63 e
example : tests check_376494846322_63 =
    [.pending, .pending, .pending, .pending, .met, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
