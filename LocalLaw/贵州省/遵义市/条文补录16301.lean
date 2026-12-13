import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第十五条（节选）　历史城区重点保护以下内容：（一）凤凰山、府后山、老鸦山环抱老城和新城，湘江从中穿越的历史城区整体格局；（二）子尹路、民主路、杨柳街、捞沙巷等传统街巷格局；
按引导语核对前两项的归属
-/
def check_44cd8f29d895_15 : Rule :=
  ⟨"历史城区重点保护以下内容", .member, "凤凰山、府后山、老鸦山环抱老城和新城，湘江从中穿越的历史城区整体格局", "子尹路、民主路、杨柳街、捞沙巷等传统街巷格局"⟩
theorem rule_44cd8f29d895_15 (e : Evidence) (i : Position) :
    review check_44cd8f29d895_15 e i = .listed ↔
    e.applies check_44cd8f29d895_15 i (words check_44cd8f29d895_15 i) = .yes ∧
    e.fact check_44cd8f29d895_15 i (words check_44cd8f29d895_15 i) = .yes :=
  positive_iff check_44cd8f29d895_15 e i
example : tests check_44cd8f29d895_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《遵义历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069eaea620197
原文节选
第二十五条（节选）　历史城区和历史文化街区、名镇、名村保护范围内，除文物保护单位外的建（构）筑物，应当进行分类保护：（一）对历史建筑，可以修缮、改善，鼓励根据不同历史建筑的特点进行不同形式的活化利用；（二）对传统风貌建筑，在不改变外观风貌的前提下，可以修缮、维护，改善内部设施，以满足日常生活需要；
按引导语核对前两项的归属
-/
def check_44cd8f29d895_25 : Rule :=
  ⟨"历史城区和历史文化街区、名镇、名村保护范围内，除文物保护单位外的建（构）筑物，应当进行分类保护", .member, "对历史建筑，可以修缮、改善，鼓励根据不同历史建筑的特点进行不同形式的活化利用", "对传统风貌建筑，在不改变外观风貌的前提下，可以修缮、维护，改善内部设施，以满足日常生活需要"⟩
theorem rule_44cd8f29d895_25 (e : Evidence) (i : Position) :
    review check_44cd8f29d895_25 e i = .listed ↔
    e.applies check_44cd8f29d895_25 i (words check_44cd8f29d895_25 i) = .yes ∧
    e.fact check_44cd8f29d895_25 i (words check_44cd8f29d895_25 i) = .yes :=
  positive_iff check_44cd8f29d895_25 e i
example : tests check_44cd8f29d895_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《遵义市农村公路管理养护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0199099586962ce0
原文节选
第三十五条（节选）　本条例下列用语的含义：（一）县道，是指联结县级人民政府所在地和主要乡镇、主要商品生产和集散地的公路，以及不属于国道、省道的县际间公路。（二）乡道，是指主要为乡镇内部经济、文化、行政服务的公路，以及不属于县道以上公路的乡与乡之间及乡与外部联络的公路。
按引导语核对前两项的归属
-/
def check_be816bd445be_35 : Rule :=
  ⟨"本条例下列用语的含义", .member, "县道，是指联结县级人民政府所在地和主要乡镇、主要商品生产和集散地的公路，以及不属于国道、省道的县际间公路", "乡道，是指主要为乡镇内部经济、文化、行政服务的公路，以及不属于县道以上公路的乡与乡之间及乡与外部联络的公路"⟩
theorem rule_be816bd445be_35 (e : Evidence) (i : Position) :
    review check_be816bd445be_35 e i = .listed ↔
    e.applies check_be816bd445be_35 i (words check_be816bd445be_35 i) = .yes ∧
    e.fact check_be816bd445be_35 i (words check_be816bd445be_35 i) = .yes :=
  positive_iff check_be816bd445be_35 e i
example : tests check_be816bd445be_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《遵义市城市文明建设若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069ea152a0177
原文节选
第十一条（节选）　市、县级人民政府相关部门应当为社会公众遵守城市文明行为规范提供保障：（一）城乡规划和公安机关交通管理等部门应当根据道路通行需要科学合理规划和设置过街天桥、地下通道、人行横道、交通信号灯等道路通行设施，学校、幼儿园、医院、养老院等特殊场所周边的道路应当规划设置便于通行的人行横道等道路通行设施，并设置禁鸣、限速、减速等标志标线；（二）城市管理、城乡规划和公安机关交通管理等部门应当根据车辆停放需求规划建设机动车、非机动车停车场所和设施，规范各类车辆停放秩序；
按引导语核对前两项的归属
-/
def check_8df35d46570e_11 : Rule :=
  ⟨"市、县级人民政府相关部门应当为社会公众遵守城市文明行为规范提供保障", .member, "城乡规划和公安机关交通管理等部门应当根据道路通行需要科学合理规划和设置过街天桥、地下通道、人行横道、交通信号灯等道路通行设施，学校、幼儿园、医院、养老院等特殊场所周边的道路应当规划设置便于通行的人行横道等道路通行设施，并设置禁鸣、限速、减速等标志标线", "城市管理、城乡规划和公安机关交通管理等部门应当根据车辆停放需求规划建设机动车、非机动车停车场所和设施，规范各类车辆停放秩序"⟩
theorem rule_8df35d46570e_11 (e : Evidence) (i : Position) :
    review check_8df35d46570e_11 e i = .listed ↔
    e.applies check_8df35d46570e_11 i (words check_8df35d46570e_11 i) = .yes ∧
    e.fact check_8df35d46570e_11 i (words check_8df35d46570e_11 i) = .yes :=
  positive_iff check_8df35d46570e_11 e i
example : tests check_8df35d46570e_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第二十三条（节选）　市辖区集中式饮用水水源准保护区内，禁止从事下列活动：（一）擅自设置排污口；（二）新建、扩建在严重污染水体清单内的建设项目；
按引导语核对前两项禁止事项
-/
def check_45ea263bbe27_23 : Rule :=
  ⟨"市辖区集中式饮用水水源准保护区内，禁止从事下列活动", .ban, "擅自设置排污口", "新建、扩建在严重污染水体清单内的建设项目"⟩
theorem rule_45ea263bbe27_23 (e : Evidence) (i : Position) :
    review check_45ea263bbe27_23 e i = .prohibited ↔
    e.applies check_45ea263bbe27_23 i (words check_45ea263bbe27_23 i) = .yes ∧
    e.fact check_45ea263bbe27_23 i (words check_45ea263bbe27_23 i) = .yes :=
  positive_iff check_45ea263bbe27_23 e i
example : tests check_45ea263bbe27_23 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《遵义市市辖区集中式饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a069e93d6c016d
原文节选
第二十四条（节选）　市辖区集中式饮用水水源二级保护区内，除适用本条例第二十三条规定外，还禁止从事下列活动：（一）设置排污口；（二）开发房地产，新建、改建、扩建宾馆、餐饮、娱乐设施、洗车场所等有污染的建设项目；
按引导语核对前两项的归属
-/
def check_45ea263bbe27_24 : Rule :=
  ⟨"市辖区集中式饮用水水源二级保护区内，除适用本条例第二十三条规定外，还禁止从事下列活动", .member, "设置排污口", "开发房地产，新建、改建、扩建宾馆、餐饮、娱乐设施、洗车场所等有污染的建设项目"⟩
theorem rule_45ea263bbe27_24 (e : Evidence) (i : Position) :
    review check_45ea263bbe27_24 e i = .listed ↔
    e.applies check_45ea263bbe27_24 i (words check_45ea263bbe27_24 i) = .yes ∧
    e.fact check_45ea263bbe27_24 i (words check_45ea263bbe27_24 i) = .yes :=
  positive_iff check_45ea263bbe27_24 e i
example : tests check_45ea263bbe27_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《遵义市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d112bcf150e65
原文节选
第二十六条（节选）　无法采取改正措施消除对规划实施影响的违法建设，但有下列情况之一的，属于不能拆除的情形：（一）拆除违法建（构）筑物影响合法建筑主体结构安全或者相邻建筑主体结构安全的；（二）现有拆除技术条件或者地理环境无法实施拆除的；
按引导语核对前两项的归属
-/
def check_a47651b214d0_26 : Rule :=
  ⟨"无法采取改正措施消除对规划实施影响的违法建设，但有下列情况之一的，属于不能拆除的情形", .member, "拆除违法建（构）筑物影响合法建筑主体结构安全或者相邻建筑主体结构安全的", "现有拆除技术条件或者地理环境无法实施拆除的"⟩
theorem rule_a47651b214d0_26 (e : Evidence) (i : Position) :
    review check_a47651b214d0_26 e i = .listed ↔
    e.applies check_a47651b214d0_26 i (words check_a47651b214d0_26 i) = .yes ∧
    e.fact check_a47651b214d0_26 i (words check_a47651b214d0_26 i) = .yes :=
  positive_iff check_a47651b214d0_26 e i
example : tests check_a47651b214d0_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
