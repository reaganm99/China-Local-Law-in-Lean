import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《吉林市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c6b04119639c2
原文节选
第十七条（节选）　大会执行主席的主要职责是：（一）主持大会全体会议；（二）在大会全体会议进行过程中，发生影响会议正常进行的特殊情况时，可以宣布暂时休会。
列举前两项归类核对
-/
def check_f5f90def05f0_17 : Rule :=
  ⟨"大会执行主席的主要职责是", .member, "主持大会全体会议", "在大会全体会议进行过程中，发生影响会议正常进行的特殊情况时，可以宣布暂时休会"⟩
theorem rule_f5f90def05f0_17 (e : Evidence) (i : Position) :
    review check_f5f90def05f0_17 e i = .listed ↔
    e.applies check_f5f90def05f0_17 i (words check_f5f90def05f0_17 i) = .yes ∧
    e.fact check_f5f90def05f0_17 i (words check_f5f90def05f0_17 i) = .yes :=
  positive_iff check_f5f90def05f0_17 e i
example : tests check_f5f90def05f0_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林市城区供热管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177d2a5ddd754da
原文节选
第二十条（节选）　供热经营企业应当具备下列条件：（一）与经营规模相适应的资金和稳定安全的热源；（二）与供热规模相适应且符合国家节能环保标准的供热设施、设备；
列举前两项分别核对
-/
def check_2e87e7ba3a0c_20 : Rule :=
  ⟨"供热经营企业应当具备下列条件", .must, "与经营规模相适应的资金和稳定安全的热源", "与供热规模相适应且符合国家节能环保标准的供热设施、设备"⟩
theorem rule_2e87e7ba3a0c_20 (e : Evidence) (i : Position) :
    review check_2e87e7ba3a0c_20 e i = .fulfilled ↔
    e.applies check_2e87e7ba3a0c_20 i (words check_2e87e7ba3a0c_20 i) = .yes ∧
    e.fact check_2e87e7ba3a0c_20 i (words check_2e87e7ba3a0c_20 i) = .yes :=
  positive_iff check_2e87e7ba3a0c_20 e i
example : tests check_2e87e7ba3a0c_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第三十三条（节选）　土地使用权转让须具备下列条件：（一）有土地使用权出让或者租赁合同书；（二）有国有土地使用证书和地上建筑物、其他附着物产权证明；
列举前两项分别核对
-/
def check_a7efacf4f037_33 : Rule :=
  ⟨"土地使用权转让须具备下列条件", .must, "有土地使用权出让或者租赁合同书", "有国有土地使用证书和地上建筑物、其他附着物产权证明"⟩
theorem rule_a7efacf4f037_33 (e : Evidence) (i : Position) :
    review check_a7efacf4f037_33 e i = .fulfilled ↔
    e.applies check_a7efacf4f037_33 i (words check_a7efacf4f037_33 i) = .yes ∧
    e.fact check_a7efacf4f037_33 i (words check_a7efacf4f037_33 i) = .yes :=
  positive_iff check_a7efacf4f037_33 e i
example : tests check_a7efacf4f037_33 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第三十八条（节选）　土地使用权出租须具备下列条件：（一）有土地使用权出让或者租赁合同书；（二）有国有土地使用证和地上建筑物、其他附着物产权证明；
列举前两项分别核对
-/
def check_a7efacf4f037_38 : Rule :=
  ⟨"土地使用权出租须具备下列条件", .must, "有土地使用权出让或者租赁合同书", "有国有土地使用证和地上建筑物、其他附着物产权证明"⟩
theorem rule_a7efacf4f037_38 (e : Evidence) (i : Position) :
    review check_a7efacf4f037_38 e i = .fulfilled ↔
    e.applies check_a7efacf4f037_38 i (words check_a7efacf4f037_38 i) = .yes ∧
    e.fact check_a7efacf4f037_38 i (words check_a7efacf4f037_38 i) = .yes :=
  positive_iff check_a7efacf4f037_38 e i
example : tests check_a7efacf4f037_38 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吉林市城镇国有土地有偿使用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666e4e3710234
原文节选
第四十二条（节选）　土地使用权抵押须具备下列条件：（一）有土地使用权出让、租赁或者转让合同书；（二）有国有土地使用证和地上建筑物、其他附着物产权证明；
列举前两项分别核对
-/
def check_a7efacf4f037_42 : Rule :=
  ⟨"土地使用权抵押须具备下列条件", .must, "有土地使用权出让、租赁或者转让合同书", "有国有土地使用证和地上建筑物、其他附着物产权证明"⟩
theorem rule_a7efacf4f037_42 (e : Evidence) (i : Position) :
    review check_a7efacf4f037_42 e i = .fulfilled ↔
    e.applies check_a7efacf4f037_42 i (words check_a7efacf4f037_42 i) = .yes ∧
    e.fact check_a7efacf4f037_42 i (words check_a7efacf4f037_42 i) = .yes :=
  positive_iff check_a7efacf4f037_42 e i
example : tests check_a7efacf4f037_42 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吉林市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176884a39dc067b
原文节选
第五条（节选）　市、县（市）区精神文明建设工作机构负责文明行为促进工作规划和计划的具体实施，并履行下列日常工作职责：（一）将文明行为促进工作纳入城市文明程度和文明单位评选的重要内容，并将文明行为促进工作落实情况适时向社会公开；（二）指导、协调相关单位、部门开展文明行为促进工作；
列举前两项归类核对
-/
def check_043e2d3e4340_5 : Rule :=
  ⟨"市、县（市）区精神文明建设工作机构负责文明行为促进工作规划和计划的具体实施，并履行下列日常工作职责", .member, "将文明行为促进工作纳入城市文明程度和文明单位评选的重要内容，并将文明行为促进工作落实情况适时向社会公开", "指导、协调相关单位、部门开展文明行为促进工作"⟩
theorem rule_043e2d3e4340_5 (e : Evidence) (i : Position) :
    review check_043e2d3e4340_5 e i = .listed ↔
    e.applies check_043e2d3e4340_5 i (words check_043e2d3e4340_5 i) = .yes ∧
    e.fact check_043e2d3e4340_5 i (words check_043e2d3e4340_5 i) = .yes :=
  positive_iff check_043e2d3e4340_5 e i
example : tests check_043e2d3e4340_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666de455301a1
原文节选
第五条（节选）　其主要职责是：（一）宣传贯彻有关水土保持的法律、法规、规章和政策；（二）制定水土保持规划并组织实施；
列举前两项归类核对
-/
def check_68580fe61262_5 : Rule :=
  ⟨"其主要职责是", .member, "宣传贯彻有关水土保持的法律、法规、规章和政策", "制定水土保持规划并组织实施"⟩
theorem rule_68580fe61262_5 (e : Evidence) (i : Position) :
    review check_68580fe61262_5 e i = .listed ↔
    e.applies check_68580fe61262_5 i (words check_68580fe61262_5 i) = .yes ∧
    e.fact check_68580fe61262_5 i (words check_68580fe61262_5 i) = .yes :=
  positive_iff check_68580fe61262_5 e i
example : tests check_68580fe61262_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《吉林市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017640ca4ecb64a2
原文节选
第五条（节选）　其主要职责是：（一）宣传、贯彻、执行有关河道的法律、法规和规章，查处违法行为；（二）组织制定、实施河道的防洪、整治建设和综合开发利用规划；
列举前两项归类核对
-/
def check_1730cf77969b_5 : Rule :=
  ⟨"其主要职责是", .member, "宣传、贯彻、执行有关河道的法律、法规和规章，查处违法行为", "组织制定、实施河道的防洪、整治建设和综合开发利用规划"⟩
theorem rule_1730cf77969b_5 (e : Evidence) (i : Position) :
    review check_1730cf77969b_5 e i = .listed ↔
    e.applies check_1730cf77969b_5 i (words check_1730cf77969b_5 i) = .yes ∧
    e.fact check_1730cf77969b_5 i (words check_1730cf77969b_5 i) = .yes :=
  positive_iff check_1730cf77969b_5 e i
example : tests check_1730cf77969b_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
