import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第十八条（节选）　公民应当维护公共秩序，遵守下列行为规范：（一）自觉排队等候；（二）自觉遵守学校、医院等公共场所的正常秩序；
按引导语核对前两项义务
-/
def check_614c6c0a2801_18 : Rule :=
  ⟨"公民应当维护公共秩序，遵守下列行为规范", .must, "自觉排队等候", "自觉遵守学校、医院等公共场所的正常秩序"⟩
theorem rule_614c6c0a2801_18 (e : Evidence) (i : Position) :
    review check_614c6c0a2801_18 e i = .fulfilled ↔
    e.applies check_614c6c0a2801_18 i (words check_614c6c0a2801_18 i) = .yes ∧
    e.fact check_614c6c0a2801_18 i (words check_614c6c0a2801_18 i) = .yes :=
  positive_iff check_614c6c0a2801_18 e i
example : tests check_614c6c0a2801_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第二十条（节选）　公民应当维护生态文明，遵守下列行为规范：（一）爱护长江干流及其支流、湖泊、湿地自然生态环境，不向河流、湖泊、湿地等水体倾倒垃圾或者超标排放污水，不违规占用堤岸、滩涂或者采挖砂石；（二）爱护森林植被，主动履行植树义务；
按引导语核对前两项义务
-/
def check_614c6c0a2801_20 : Rule :=
  ⟨"公民应当维护生态文明，遵守下列行为规范", .must, "爱护长江干流及其支流、湖泊、湿地自然生态环境，不向河流、湖泊、湿地等水体倾倒垃圾或者超标排放污水，不违规占用堤岸、滩涂或者采挖砂石", "爱护森林植被，主动履行植树义务"⟩
theorem rule_614c6c0a2801_20 (e : Evidence) (i : Position) :
    review check_614c6c0a2801_20 e i = .fulfilled ↔
    e.applies check_614c6c0a2801_20 i (words check_614c6c0a2801_20 i) = .yes ∧
    e.fact check_614c6c0a2801_20 i (words check_614c6c0a2801_20 i) = .yes :=
  positive_iff check_614c6c0a2801_20 e i
example : tests check_614c6c0a2801_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第二十二条（节选）　村民应当维护乡村文明，遵守下列行为规范：（一）保持房前屋后、庭院内外和村庄道路卫生、整洁，不随意堆放垃圾、土石、柴草等杂物；（二）主动参与户用卫生厕所建设和改造；
按引导语核对前两项义务
-/
def check_614c6c0a2801_22 : Rule :=
  ⟨"村民应当维护乡村文明，遵守下列行为规范", .must, "保持房前屋后、庭院内外和村庄道路卫生、整洁，不随意堆放垃圾、土石、柴草等杂物", "主动参与户用卫生厕所建设和改造"⟩
theorem rule_614c6c0a2801_22 (e : Evidence) (i : Position) :
    review check_614c6c0a2801_22 e i = .fulfilled ↔
    e.applies check_614c6c0a2801_22 i (words check_614c6c0a2801_22 i) = .yes ∧
    e.fact check_614c6c0a2801_22 i (words check_614c6c0a2801_22 i) = .yes :=
  positive_iff check_614c6c0a2801_22 e i
example : tests check_614c6c0a2801_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《宜宾市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047547dc474c6
原文节选
第二十六条（节选）　网络运营者、使用者应当遵守下列行为规范，维护良好网络生态：（一）依法建设、运营、维护和使用网络，传播健康文明信息，不编造、散布虚假信息；（二）遵守网络秩序，诚信友好交流，不侮辱、诽谤、欺诈他人；
按引导语核对前两项义务
-/
def check_614c6c0a2801_26 : Rule :=
  ⟨"网络运营者、使用者应当遵守下列行为规范，维护良好网络生态", .must, "依法建设、运营、维护和使用网络，传播健康文明信息，不编造、散布虚假信息", "遵守网络秩序，诚信友好交流，不侮辱、诽谤、欺诈他人"⟩
theorem rule_614c6c0a2801_26 (e : Evidence) (i : Position) :
    review check_614c6c0a2801_26 e i = .fulfilled ↔
    e.applies check_614c6c0a2801_26 i (words check_614c6c0a2801_26 i) = .yes ∧
    e.fact check_614c6c0a2801_26 i (words check_614c6c0a2801_26 i) = .yes :=
  positive_iff check_614c6c0a2801_26 e i
example : tests check_614c6c0a2801_26 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
