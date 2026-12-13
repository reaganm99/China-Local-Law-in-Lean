import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《普洱市养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c90c8c5f80011
原文节选
第十四条（节选）　市、县（区）民政、卫生健康、住房城乡建设、商务等部门应当推动和支持公民、法人和其他组织，依托村（居）民委员会，按照就近便利、安全优质、价格合理的原则，为老年人提供下列居家养老服务：（一）日间托养、助餐、助浴、助行、助洁、助购、助医、助急等生活照料服务；（二）健康体检、健康管理、医疗康复、家庭护理等健康服务；
按引导语核对前两项的归属
-/
def check_0e62bd00764a_14 : Rule :=
  ⟨"市、县（区）民政、卫生健康、住房城乡建设、商务等部门应当推动和支持公民、法人和其他组织，依托村（居）民委员会，按照就近便利、安全优质、价格合理的原则，为老年人提供下列居家养老服务", .member, "日间托养、助餐、助浴、助行、助洁、助购、助医、助急等生活照料服务", "健康体检、健康管理、医疗康复、家庭护理等健康服务"⟩
theorem rule_0e62bd00764a_14 (e : Evidence) (i : Position) :
    review check_0e62bd00764a_14 e i = .listed ↔
    e.applies check_0e62bd00764a_14 i (words check_0e62bd00764a_14 i) = .yes ∧
    e.fact check_0e62bd00764a_14 i (words check_0e62bd00764a_14 i) = .yes :=
  positive_iff check_0e62bd00764a_14 e i
example : tests check_0e62bd00764a_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《普洱市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749f02c3fd05bb
原文节选
第十条（节选）　公民应当爱护公共卫生，自觉遵守下列行为规范：（一）不随地吐痰、便溺，不乱倒污物、污水，不乱扔果皮、纸屑、烟头、口香糖等废弃物；（二）维护公共设施整洁，不在电线杆、树木、地面、楼道、建（构）筑物等设施上随意涂写、刻画、张贴、喷涂等；
按引导语核对前两项义务
-/
def check_0e8aec98c0c4_10 : Rule :=
  ⟨"公民应当爱护公共卫生，自觉遵守下列行为规范", .must, "不随地吐痰、便溺，不乱倒污物、污水，不乱扔果皮、纸屑、烟头、口香糖等废弃物", "维护公共设施整洁，不在电线杆、树木、地面、楼道、建（构）筑物等设施上随意涂写、刻画、张贴、喷涂等"⟩
theorem rule_0e8aec98c0c4_10 (e : Evidence) (i : Position) :
    review check_0e8aec98c0c4_10 e i = .fulfilled ↔
    e.applies check_0e8aec98c0c4_10 i (words check_0e8aec98c0c4_10 i) = .yes ∧
    e.fact check_0e8aec98c0c4_10 i (words check_0e8aec98c0c4_10 i) = .yes :=
  positive_iff check_0e8aec98c0c4_10 e i
example : tests check_0e8aec98c0c4_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第二十四条（节选）　物业服务人应当按照物业服务合同约定提供服务，并遵守下列规定：（一）提供的物业服务符合有关标准和规范；（二）按照规定公示有关信息；
按引导语核对前两项的归属
-/
def check_445492ab2ce7_24 : Rule :=
  ⟨"物业服务人应当按照物业服务合同约定提供服务，并遵守下列规定", .member, "提供的物业服务符合有关标准和规范", "按照规定公示有关信息"⟩
theorem rule_445492ab2ce7_24 (e : Evidence) (i : Position) :
    review check_445492ab2ce7_24 e i = .listed ↔
    e.applies check_445492ab2ce7_24 i (words check_445492ab2ce7_24 i) = .yes ∧
    e.fact check_445492ab2ce7_24 i (words check_445492ab2ce7_24 i) = .yes :=
  positive_iff check_445492ab2ce7_24 e i
example : tests check_445492ab2ce7_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《普洱市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b1189e52be7
原文节选
第三十六条（节选）　物业管理区域内不得实施下列行为：（一）损坏、擅自拆改建筑物承重结构、主体结构；（二）擅自利用共用部位、共用设施设备进行经营；
按引导语核对前两项禁止事项
-/
def check_445492ab2ce7_36 : Rule :=
  ⟨"物业管理区域内不得实施下列行为", .ban, "损坏、擅自拆改建筑物承重结构、主体结构", "擅自利用共用部位、共用设施设备进行经营"⟩
theorem rule_445492ab2ce7_36 (e : Evidence) (i : Position) :
    review check_445492ab2ce7_36 e i = .prohibited ↔
    e.applies check_445492ab2ce7_36 i (words check_445492ab2ce7_36 i) = .yes ∧
    e.fact check_445492ab2ce7_36 i (words check_445492ab2ce7_36 i) = .yes :=
  positive_iff check_445492ab2ce7_36 e i
example : tests check_445492ab2ce7_36 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
