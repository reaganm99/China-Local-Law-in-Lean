import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第十条（节选）　鼓励和支持下列文明行为：（一）采取适当的、与自身能力相适应的方式实施见义勇为行为；（二）开展扶贫、济困、救孤、赈灾、优抚、助学、助医、助残、扶老等慈善活动；
按引导语核对前两项的归属
-/
def check_2555d66fe92e_10 : Rule :=
  ⟨"鼓励和支持下列文明行为", .member, "采取适当的、与自身能力相适应的方式实施见义勇为行为", "开展扶贫、济困、救孤、赈灾、优抚、助学、助医、助残、扶老等慈善活动"⟩
theorem rule_2555d66fe92e_10 (e : Evidence) (i : Position) :
    review check_2555d66fe92e_10 e i = .listed ↔
    e.applies check_2555d66fe92e_10 i (words check_2555d66fe92e_10 i) = .yes ∧
    e.fact check_2555d66fe92e_10 i (words check_2555d66fe92e_10 i) = .yes :=
  positive_iff check_2555d66fe92e_10 e i
example : tests check_2555d66fe92e_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《萍乡市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740e9048695480
原文节选
第十六条（节选）　重点治理下列不文明行为：（一）驾驶机动车行经人行横道时不减速行驶，遇行人通过人行横道不停车礼让行人，随意变道、加塞、不按照规定使用喇叭、灯光，乱停乱放；（二）驾驶非机动车闯红灯，违反规定在机动车道行驶;
按引导语核对前两项的归属
-/
def check_2555d66fe92e_16 : Rule :=
  ⟨"重点治理下列不文明行为", .member, "驾驶机动车行经人行横道时不减速行驶，遇行人通过人行横道不停车礼让行人，随意变道、加塞、不按照规定使用喇叭、灯光，乱停乱放", "驾驶非机动车闯红灯，违反规定在机动车道行驶"⟩
theorem rule_2555d66fe92e_16 (e : Evidence) (i : Position) :
    review check_2555d66fe92e_16 e i = .listed ↔
    e.applies check_2555d66fe92e_16 i (words check_2555d66fe92e_16 i) = .yes ∧
    e.fact check_2555d66fe92e_16 i (words check_2555d66fe92e_16 i) = .yes :=
  positive_iff check_2555d66fe92e_16 e i
example : tests check_2555d66fe92e_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第三十四条（节选）　燃气经营者改动燃气场站和次高压、高压燃气管道等燃气设施的，应当符合下列条件，并报燃气主管部门批准：（一）符合燃气发展规划等相关规定；（二）有设计和施工组织方案；
按引导语核对前两项义务
-/
def check_481862debaf4_34 : Rule :=
  ⟨"燃气经营者改动燃气场站和次高压、高压燃气管道等燃气设施的，应当符合下列条件，并报燃气主管部门批准", .must, "符合燃气发展规划等相关规定", "有设计和施工组织方案"⟩
theorem rule_481862debaf4_34 (e : Evidence) (i : Position) :
    review check_481862debaf4_34 e i = .fulfilled ↔
    e.applies check_481862debaf4_34 i (words check_481862debaf4_34 i) = .yes ∧
    e.fact check_481862debaf4_34 i (words check_481862debaf4_34 i) = .yes :=
  positive_iff check_481862debaf4_34 e i
example : tests check_481862debaf4_34 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《萍乡市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b2f490f017b32bec1a30413
原文节选
第五十四条（节选）　本条例中有关用语的含义：（一）燃气设施，是指人工煤气生产厂、燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、瓶组站、发生炉煤气站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等。（二）燃气燃烧器具，是指以燃气为燃料的燃烧器具，包括居民家庭和商业用户所使用的燃气灶、热水器、沸水器、采暖器、空调器等器具。
按引导语核对前两项的归属
-/
def check_481862debaf4_54 : Rule :=
  ⟨"本条例中有关用语的含义", .member, "燃气设施，是指人工煤气生产厂、燃气储配站、门站、气化站、混气站、加气站、灌装站、供应站、调压站、瓶组站、发生炉煤气站、市政燃气管网等的总称，包括市政燃气设施、建筑区划内业主专有部分以外的燃气设施以及户内燃气设施等", "燃气燃烧器具，是指以燃气为燃料的燃烧器具，包括居民家庭和商业用户所使用的燃气灶、热水器、沸水器、采暖器、空调器等器具"⟩
theorem rule_481862debaf4_54 (e : Evidence) (i : Position) :
    review check_481862debaf4_54 e i = .listed ↔
    e.applies check_481862debaf4_54 i (words check_481862debaf4_54 i) = .yes ∧
    e.fact check_481862debaf4_54 i (words check_481862debaf4_54 i) = .yes :=
  positive_iff check_481862debaf4_54 e i
example : tests check_481862debaf4_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《萍乡市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5e45018653ff6cd6450b
原文节选
第十五条（节选）　使用电动车从事配送、物流、外卖等经营活动的企业应当落实安全管理主体责任，对本单位所属的电动车和驾驶人进行管理，并遵守下列规定：（一）建立健全内部交通安全制度，明确安全责任人；（二）对车辆及驾驶人进行登记，组织驾驶人开展道路交通安全等法律、法规培训、考核；
按引导语核对前两项义务
-/
def check_4128eb28702e_15 : Rule :=
  ⟨"使用电动车从事配送、物流、外卖等经营活动的企业应当落实安全管理主体责任，对本单位所属的电动车和驾驶人进行管理，并遵守下列规定", .must, "建立健全内部交通安全制度，明确安全责任人", "对车辆及驾驶人进行登记，组织驾驶人开展道路交通安全等法律、法规培训、考核"⟩
theorem rule_4128eb28702e_15 (e : Evidence) (i : Position) :
    review check_4128eb28702e_15 e i = .fulfilled ↔
    e.applies check_4128eb28702e_15 i (words check_4128eb28702e_15 i) = .yes ∧
    e.fact check_4128eb28702e_15 i (words check_4128eb28702e_15 i) = .yes :=
  positive_iff check_4128eb28702e_15 e i
example : tests check_4128eb28702e_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
