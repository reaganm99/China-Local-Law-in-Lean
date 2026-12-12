import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第八条（节选）　街道办事处、乡镇人民政府履行住宅小区物业监管的下列职责：（一）指导和协助业主大会的成立、业主委员会的选举和换届；（二）指导和监督业主大会、业主委员会依法履行职责；
列举前两项归类核对
-/
def check_07db8bafcc31_8 : Rule :=
  ⟨"街道办事处、乡镇人民政府履行住宅小区物业监管的下列职责", .member, "指导和协助业主大会的成立、业主委员会的选举和换届", "指导和监督业主大会、业主委员会依法履行职责"⟩
theorem rule_07db8bafcc31_8 (e : Evidence) (i : Position) :
    review check_07db8bafcc31_8 e i = .listed ↔
    e.applies check_07db8bafcc31_8 i (words check_07db8bafcc31_8 i) = .yes ∧
    e.fact check_07db8bafcc31_8 i (words check_07db8bafcc31_8 i) = .yes :=
  positive_iff check_07db8bafcc31_8 e i
example : tests check_07db8bafcc31_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮南市地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca6e600af7
原文节选
第三条（节选）　本条例所称地名，是指用作标示方位、地域范围的地理实体名称，范围包括：（一）自然地理实体地名，即山、河、湖、岛、泉等名称；（二）行政区域地名，即市、县（区）、乡（镇）、街道办事处等行政区划名称，以及社区、建制村等区域名称；
列举前两项归类核对
-/
def check_d817c29c4d9b_3 : Rule :=
  ⟨"本条例所称地名，是指用作标示方位、地域范围的地理实体名称，范围包括", .member, "自然地理实体地名，即山、河、湖、岛、泉等名称", "行政区域地名，即市、县（区）、乡（镇）、街道办事处等行政区划名称，以及社区、建制村等区域名称"⟩
theorem rule_d817c29c4d9b_3 (e : Evidence) (i : Position) :
    review check_d817c29c4d9b_3 e i = .listed ↔
    e.applies check_d817c29c4d9b_3 i (words check_d817c29c4d9b_3 i) = .yes ∧
    e.fact check_d817c29c4d9b_3 i (words check_d817c29c4d9b_3 i) = .yes :=
  positive_iff check_d817c29c4d9b_3 e i
example : tests check_d817c29c4d9b_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮南市市政设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed037aa17303a
原文节选
第五十三条（节选）　本条例所称市政设施包括：（一）城市道路含机动车道、非机动车道、人行道、隔离带、路肩、广场、街头空地以及其他附属设施；（二）城市桥涵含桥梁、涵洞、立体交叉桥、过街人行桥、隧道以及其他附属设施；
列举前两项归类核对
-/
def check_060a05c4725d_53 : Rule :=
  ⟨"本条例所称市政设施包括", .member, "城市道路含机动车道、非机动车道、人行道、隔离带、路肩、广场、街头空地以及其他附属设施", "城市桥涵含桥梁、涵洞、立体交叉桥、过街人行桥、隧道以及其他附属设施"⟩
theorem rule_060a05c4725d_53 (e : Evidence) (i : Position) :
    review check_060a05c4725d_53 e i = .listed ↔
    e.applies check_060a05c4725d_53 i (words check_060a05c4725d_53 i) = .yes ∧
    e.fact check_060a05c4725d_53 i (words check_060a05c4725d_53 i) = .yes :=
  positive_iff check_060a05c4725d_53 e i
example : tests check_060a05c4725d_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第九条（节选）　公民应当自觉遵守下列公共秩序文明行为规范：（一）不在图书馆、纪念馆、博物馆、影剧院等场馆内大声喧哗，接打电话应当轻声；（二）语言文明，不争吵谩骂，不说脏话粗话；
列举前两项分别核对
-/
def check_8331c10064b1_9 : Rule :=
  ⟨"公民应当自觉遵守下列公共秩序文明行为规范", .must, "不在图书馆、纪念馆、博物馆、影剧院等场馆内大声喧哗，接打电话应当轻声", "语言文明，不争吵谩骂，不说脏话粗话"⟩
theorem rule_8331c10064b1_9 (e : Evidence) (i : Position) :
    review check_8331c10064b1_9 e i = .fulfilled ↔
    e.applies check_8331c10064b1_9 i (words check_8331c10064b1_9 i) = .yes ∧
    e.fact check_8331c10064b1_9 i (words check_8331c10064b1_9 i) = .yes :=
  positive_iff check_8331c10064b1_9 e i
example : tests check_8331c10064b1_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
