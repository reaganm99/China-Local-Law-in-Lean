import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第二十条（节选）　保护范围内禁止下列行为：（一）破坏传统建筑、特色民居、历史环境要素、文物古迹的；（二）进行开山、采石、采砂、采矿等活动破坏村落整体风貌的；
按引导语核对前两项禁止事项
-/
def check_d877b82cdf5d_20 : Rule :=
  ⟨"保护范围内禁止下列行为", .ban, "破坏传统建筑、特色民居、历史环境要素、文物古迹的", "进行开山、采石、采砂、采矿等活动破坏村落整体风貌的"⟩
theorem rule_d877b82cdf5d_20 (e : Evidence) (i : Position) :
    review check_d877b82cdf5d_20 e i = .prohibited ↔
    e.applies check_d877b82cdf5d_20 i (words check_d877b82cdf5d_20 i) = .yes ∧
    e.fact check_d877b82cdf5d_20 i (words check_d877b82cdf5d_20 i) = .yes :=
  positive_iff check_d877b82cdf5d_20 e i
example : tests check_d877b82cdf5d_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《恩施土家族苗族自治州传统村落和民族村寨保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e00b6e16c30
原文节选
第四十七条（节选）　本条例下列用语的含义：（一）传统建筑，是指修建于1980年以前，使用传统材料、具有传统形制、运用传统工艺建造的民宅、祠堂、庙宇、牌坊、书院、名人故居等具有保护价值的建（构）筑物。（二）特色民居，是指传承传统建筑风格，具有鲜明的地方特色和民族特色，彰显白墙青瓦镂花窗等建筑符号和干栏式建筑元素，与当地自然和人文环境相协调的居住建筑。
按引导语核对前两项的归属
-/
def check_d877b82cdf5d_47 : Rule :=
  ⟨"本条例下列用语的含义", .member, "传统建筑，是指修建于1980年以前，使用传统材料、具有传统形制、运用传统工艺建造的民宅、祠堂、庙宇、牌坊、书院、名人故居等具有保护价值的建（构）筑物", "特色民居，是指传承传统建筑风格，具有鲜明的地方特色和民族特色，彰显白墙青瓦镂花窗等建筑符号和干栏式建筑元素，与当地自然和人文环境相协调的居住建筑"⟩
theorem rule_d877b82cdf5d_47 (e : Evidence) (i : Position) :
    review check_d877b82cdf5d_47 e i = .listed ↔
    e.applies check_d877b82cdf5d_47 i (words check_d877b82cdf5d_47 i) = .yes ∧
    e.fact check_d877b82cdf5d_47 i (words check_d877b82cdf5d_47 i) = .yes :=
  positive_iff check_d877b82cdf5d_47 e i
example : tests check_d877b82cdf5d_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《恩施土家族苗族自治州硒资源保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e00fcd44961
原文节选
第十四条（节选）　硒资源保护区内，除适用本条例第十一条规定外，禁止以下行为：（一）擅自开山、采石、挖砂、取土；（二）排放生产性废水、废气，倾倒废渣或其他废弃物；
按引导语核对前两项的归属
-/
def check_8aceb647e993_14 : Rule :=
  ⟨"硒资源保护区内，除适用本条例第十一条规定外，禁止以下行为", .member, "擅自开山、采石、挖砂、取土", "排放生产性废水、废气，倾倒废渣或其他废弃物"⟩
theorem rule_8aceb647e993_14 (e : Evidence) (i : Position) :
    review check_8aceb647e993_14 e i = .listed ↔
    e.applies check_8aceb647e993_14 i (words check_8aceb647e993_14 i) = .yes ∧
    e.fact check_8aceb647e993_14 i (words check_8aceb647e993_14 i) = .yes :=
  positive_iff check_8aceb647e993_14 e i
example : tests check_8aceb647e993_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《恩施土家族苗族自治州饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e013e446c47
原文节选
第十六条（节选）　饮用水地下水源保护区和保护范围内，应当遵守下列规定：（一）人工回灌补给地下水和农田灌溉的水质应当符合国家规定的标准；（二）从事地质钻探、隧道挖掘、地下施工、地下勘探等活动，应当采取防止污染和破坏的措施；
按引导语核对前两项义务
-/
def check_ed6b243ef825_16 : Rule :=
  ⟨"饮用水地下水源保护区和保护范围内，应当遵守下列规定", .must, "人工回灌补给地下水和农田灌溉的水质应当符合国家规定的标准", "从事地质钻探、隧道挖掘、地下施工、地下勘探等活动，应当采取防止污染和破坏的措施"⟩
theorem rule_ed6b243ef825_16 (e : Evidence) (i : Position) :
    review check_ed6b243ef825_16 e i = .fulfilled ↔
    e.applies check_ed6b243ef825_16 i (words check_ed6b243ef825_16 i) = .yes ∧
    e.fact check_ed6b243ef825_16 i (words check_ed6b243ef825_16 i) = .yes :=
  positive_iff check_ed6b243ef825_16 e i
example : tests check_ed6b243ef825_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
