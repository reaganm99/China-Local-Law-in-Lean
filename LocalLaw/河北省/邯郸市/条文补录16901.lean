import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《邯郸市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281d0d145e46
原文节选
第三十三条（节选）　养犬人应当妥善处置下列犬只，无法自行处置的，应当将犬只送到犬只留滞场所，犬只留滞场所不得拒绝接收：（一）放弃饲养的犬只；（二）超过规定数量的犬只；
按共同前提逐项核对前两项归属
-/
def check_4695495632b4_33 : Rule :=
  ⟨"养犬人应当妥善处置下列犬只，无法自行处置的，应当将犬只送到犬只留滞场所，犬只留滞场所不得拒绝接收", .member, "放弃饲养的犬只", "超过规定数量的犬只"⟩
theorem rule_4695495632b4_33 (e : Evidence) (i : Position) :
    review check_4695495632b4_33 e i = .listed ↔
    e.applies check_4695495632b4_33 i (words check_4695495632b4_33 i) = .yes ∧
    e.fact check_4695495632b4_33 i (words check_4695495632b4_33 i) = .yes :=
  positive_iff check_4695495632b4_33 e i
example : tests check_4695495632b4_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第十二条（节选）　禁止从事下列危及城市排水设施安全的行为：（一）向城市排水设施内排放、倾倒油脂、污泥、施工泥浆、泔水、粪便等废弃物或者易燃易爆腐蚀性液体；（二）在城市排水设施保护范围内修建建筑物、构筑物，堆放物料、植树、埋杆或者进行其他施工作业；
按共同前提逐项核对前两项归属
-/
def check_b6fa0ff1c522_12 : Rule :=
  ⟨"禁止从事下列危及城市排水设施安全的行为", .member, "向城市排水设施内排放、倾倒油脂、污泥、施工泥浆、泔水、粪便等废弃物或者易燃易爆腐蚀性液体", "在城市排水设施保护范围内修建建筑物、构筑物，堆放物料、植树、埋杆或者进行其他施工作业"⟩
theorem rule_b6fa0ff1c522_12 (e : Evidence) (i : Position) :
    review check_b6fa0ff1c522_12 e i = .listed ↔
    e.applies check_b6fa0ff1c522_12 i (words check_b6fa0ff1c522_12 i) = .yes ∧
    e.fact check_b6fa0ff1c522_12 i (words check_b6fa0ff1c522_12 i) = .yes :=
  positive_iff check_b6fa0ff1c522_12 e i
example : tests check_b6fa0ff1c522_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市城市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f499360702de3
原文节选
第二十七条（节选）　情节较轻的，责令其改正；情节较重的，对直接负责的主管人员和其他责任人员给予警告、记过、记大过处分；情节严重的，给予降级、撤职、开除处分；涉嫌犯罪的，依法移送司法机关处理：（一）非经法定程序擅自变更城市排水规划的，或者不按城市排水规划及其建设程序组织实施的；（二）对不符合条件的排水户核发排水许可证，或者对符合条件的排水户拖延、不予核发排水许可证的；
按共同前提逐项核对前两项归属
-/
def check_b6fa0ff1c522_27 : Rule :=
  ⟨"情节较轻的，责令其改正；情节较重的，对直接负责的主管人员和其他责任人员给予警告、记过、记大过处分；情节严重的，给予降级、撤职、开除处分；涉嫌犯罪的，依法移送司法机关处理", .member, "非经法定程序擅自变更城市排水规划的，或者不按城市排水规划及其建设程序组织实施的", "对不符合条件的排水户核发排水许可证，或者对符合条件的排水户拖延、不予核发排水许可证的"⟩
theorem rule_b6fa0ff1c522_27 (e : Evidence) (i : Position) :
    review check_b6fa0ff1c522_27 e i = .listed ↔
    e.applies check_b6fa0ff1c522_27 i (words check_b6fa0ff1c522_27 i) = .yes ∧
    e.fact check_b6fa0ff1c522_27 i (words check_b6fa0ff1c522_27 i) = .yes :=
  positive_iff check_b6fa0ff1c522_27 e i
example : tests check_b6fa0ff1c522_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第四十条（节选）　滏阳河和沿岸公（游）园主要包括：（一）滏阳河主河道；（二）（编者注：此字左边为牛字旁，右边为亡）牛河、渚河、支漳河分洪道、沁河、输元河等支流；
按共同前提逐项核对前两项归属
-/
def check_f146e5a771be_40 : Rule :=
  ⟨"滏阳河和沿岸公（游）园主要包括", .member, "滏阳河主河道", "（编者注：此字左边为牛字旁，右边为亡）牛河、渚河、支漳河分洪道、沁河、输元河等支流"⟩
theorem rule_f146e5a771be_40 (e : Evidence) (i : Position) :
    review check_f146e5a771be_40 e i = .listed ↔
    e.applies check_f146e5a771be_40 i (words check_f146e5a771be_40 i) = .yes ∧
    e.fact check_f146e5a771be_40 i (words check_f146e5a771be_40 i) = .yes :=
  positive_iff check_f146e5a771be_40 e i
example : tests check_f146e5a771be_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市滏阳河管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612816785d572f
原文节选
第四十一条（节选）　本条例所称设施（不含城市公共管网及附属设施）是指下列滏阳河设施：（一）河道设施：河道、堤防、桥梁、涵洞、水闸、拦水坝、泵站及其附属设施；（二）园林设施：花坛、雕塑、喷泉、碑刻、护栏、座椅、廊亭、水榭、甬道、广场及其附属设施；
按共同前提逐项核对前两项归属
-/
def check_f146e5a771be_41 : Rule :=
  ⟨"本条例所称设施（不含城市公共管网及附属设施）是指下列滏阳河设施", .member, "河道设施：河道、堤防、桥梁、涵洞、水闸、拦水坝、泵站及其附属设施", "园林设施：花坛、雕塑、喷泉、碑刻、护栏、座椅、廊亭、水榭、甬道、广场及其附属设施"⟩
theorem rule_f146e5a771be_41 (e : Evidence) (i : Position) :
    review check_f146e5a771be_41 e i = .listed ↔
    e.applies check_f146e5a771be_41 i (words check_f146e5a771be_41 i) = .yes ∧
    e.fact check_f146e5a771be_41 i (words check_f146e5a771be_41 i) = .yes :=
  positive_iff check_f146e5a771be_41 e i
example : tests check_f146e5a771be_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《邯郸市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca538a6960270
原文节选
第三十三条（节选）　见义勇为基金主要用于下列事项：（一）奖励见义勇为人员；（二）救治见义勇为负伤人员；
按共同前提逐项核对前两项归属
-/
def check_4c1e339b97ca_33 : Rule :=
  ⟨"见义勇为基金主要用于下列事项", .member, "奖励见义勇为人员", "救治见义勇为负伤人员"⟩
theorem rule_4c1e339b97ca_33 (e : Evidence) (i : Position) :
    review check_4c1e339b97ca_33 e i = .listed ↔
    e.applies check_4c1e339b97ca_33 i (words check_4c1e339b97ca_33 i) = .yes ∧
    e.fact check_4c1e339b97ca_33 i (words check_4c1e339b97ca_33 i) = .yes :=
  positive_iff check_4c1e339b97ca_33 e i
example : tests check_4c1e339b97ca_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
