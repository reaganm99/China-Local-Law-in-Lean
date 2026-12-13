import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《安顺市城市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018488671caa52ff
原文节选
第三十五条（节选）　本条例下列用语的含义:（一）节约用水，是指科学合理统筹生产、生活、生态用水，转变用水方式，控制用水总量，提高用水效率，降低水资源消耗和损失，集约节约利用水资源的活动；（二）城市公共供水,是指自来水供水企业以公共供水管网及附属设施向单位和居民的生产、生活及其他各项建设提供用水；
按引导语核对前两项的归属
-/
def check_6a007f76af87_35 : Rule :=
  ⟨"本条例下列用语的含义", .member, "节约用水，是指科学合理统筹生产、生活、生态用水，转变用水方式，控制用水总量，提高用水效率，降低水资源消耗和损失，集约节约利用水资源的活动", "城市公共供水,是指自来水供水企业以公共供水管网及附属设施向单位和居民的生产、生活及其他各项建设提供用水"⟩
theorem rule_6a007f76af87_35 (e : Evidence) (i : Position) :
    review check_6a007f76af87_35 e i = .listed ↔
    e.applies check_6a007f76af87_35 i (words check_6a007f76af87_35 i) = .yes ∧
    e.fact check_6a007f76af87_35 i (words check_6a007f76af87_35 i) = .yes :=
  positive_iff check_6a007f76af87_35 e i
example : tests check_6a007f76af87_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安顺市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e23a0973ee
原文节选
第四十九条（节选）　本条例下列用语的含义：（一）绿量，是指单位面积上绿色植物的总量，又称三维绿色生物量，包括生长中的植物茎、叶所占空间面积的多少，其实质指植物的叶量。（二）立体绿化，是指运用绿色建筑和园林科技各种新技术、新材料和新工艺，对城镇地面以上的各类建（构）筑物以及其他空间结构表面进行的绿化、美化。
按引导语核对前两项的归属
-/
def check_f5f96acfdd47_49 : Rule :=
  ⟨"本条例下列用语的含义", .member, "绿量，是指单位面积上绿色植物的总量，又称三维绿色生物量，包括生长中的植物茎、叶所占空间面积的多少，其实质指植物的叶量", "立体绿化，是指运用绿色建筑和园林科技各种新技术、新材料和新工艺，对城镇地面以上的各类建（构）筑物以及其他空间结构表面进行的绿化、美化"⟩
theorem rule_f5f96acfdd47_49 (e : Evidence) (i : Position) :
    review check_f5f96acfdd47_49 e i = .listed ↔
    e.applies check_f5f96acfdd47_49 i (words check_f5f96acfdd47_49 i) = .yes ∧
    e.fact check_f5f96acfdd47_49 i (words check_f5f96acfdd47_49 i) = .yes :=
  positive_iff check_f5f96acfdd47_49 e i
example : tests check_f5f96acfdd47_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第十二条（节选）　公民应当遵守下列公共卫生文明行为规范：（一）不随意吐痰、倒垃圾、扔废弃物、涂划等；（二）文明如厕，爱护和合理使用公共环境卫生设施；
按引导语核对前两项义务
-/
def check_edc6d03ca419_12 : Rule :=
  ⟨"公民应当遵守下列公共卫生文明行为规范", .must, "不随意吐痰、倒垃圾、扔废弃物、涂划等", "文明如厕，爱护和合理使用公共环境卫生设施"⟩
theorem rule_edc6d03ca419_12 (e : Evidence) (i : Position) :
    review check_edc6d03ca419_12 e i = .fulfilled ↔
    e.applies check_edc6d03ca419_12 i (words check_edc6d03ca419_12 i) = .yes ∧
    e.fact check_edc6d03ca419_12 i (words check_edc6d03ca419_12 i) = .yes :=
  positive_iff check_edc6d03ca419_12 e i
example : tests check_edc6d03ca419_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第二十条（节选）　积极倡导、鼓励并支持下列文明行为：（一）参与全民阅读，共建书香安顺；（二）绿色出行、低碳出行，市外出行优先选用城际公共交通工具，市内出行优先选择步行、自行车或者公交车等；
按引导语核对前两项的归属
-/
def check_edc6d03ca419_20 : Rule :=
  ⟨"积极倡导、鼓励并支持下列文明行为", .member, "参与全民阅读，共建书香安顺", "绿色出行、低碳出行，市外出行优先选用城际公共交通工具，市内出行优先选择步行、自行车或者公交车等"⟩
theorem rule_edc6d03ca419_20 (e : Evidence) (i : Position) :
    review check_edc6d03ca419_20 e i = .listed ↔
    e.applies check_edc6d03ca419_20 i (words check_edc6d03ca419_20 i) = .yes ∧
    e.fact check_edc6d03ca419_20 i (words check_edc6d03ca419_20 i) = .yes :=
  positive_iff check_edc6d03ca419_20 e i
example : tests check_edc6d03ca419_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《安顺市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a060e2c46773f2
原文节选
第二十三条（节选）　在公共卫生方面，重点治理下列不文明行为：（一）随地吐痰、便溺；（二）乱丢瓜果皮核、烟头、纸屑、口香糖残渣、塑料袋等废弃物；
按引导语核对前两项的归属
-/
def check_edc6d03ca419_23 : Rule :=
  ⟨"在公共卫生方面，重点治理下列不文明行为", .member, "随地吐痰、便溺", "乱丢瓜果皮核、烟头、纸屑、口香糖残渣、塑料袋等废弃物"⟩
theorem rule_edc6d03ca419_23 (e : Evidence) (i : Position) :
    review check_edc6d03ca419_23 e i = .listed ↔
    e.applies check_edc6d03ca419_23 i (words check_edc6d03ca419_23 i) = .yes ∧
    e.fact check_edc6d03ca419_23 i (words check_edc6d03ca419_23 i) = .yes :=
  positive_iff check_edc6d03ca419_23 e i
example : tests check_edc6d03ca419_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
