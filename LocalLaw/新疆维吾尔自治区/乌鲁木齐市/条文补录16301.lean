import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《乌鲁木齐市公共场所禁止穿戴蒙面罩袍的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f2bd86095
原文节选
第五条（节选）　本规定所指公共场所：（一）机关、团体、事业单位的办公场所；（二）企业生产经营场所；
按引导语核对前两项的归属
-/
def check_cb2b2b2597cb_5 : Rule :=
  ⟨"本规定所指公共场所", .member, "机关、团体、事业单位的办公场所", "企业生产经营场所"⟩
theorem rule_cb2b2b2597cb_5 (e : Evidence) (i : Position) :
    review check_cb2b2b2597cb_5 e i = .listed ↔
    e.applies check_cb2b2b2597cb_5 i (words check_cb2b2b2597cb_5 i) = .yes ∧
    e.fact check_cb2b2b2597cb_5 i (words check_cb2b2b2597cb_5 i) = .yes :=
  positive_iff check_cb2b2b2597cb_5 e i
example : tests check_cb2b2b2597cb_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《乌鲁木齐市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d675d45ec2bdb
原文节选
第二十条（节选）　城市供水企业应遵守下列规定：（一）供水水质符合国家规定的饮用水卫生标准，定期对最终用水户水质进行检测，并将检测结果向社会公布；（二）保证安全稳定供水，不得擅自停业、歇业；
按引导语核对前两项的归属
-/
def check_59caad0b5898_20 : Rule :=
  ⟨"城市供水企业应遵守下列规定", .member, "供水水质符合国家规定的饮用水卫生标准，定期对最终用水户水质进行检测，并将检测结果向社会公布", "保证安全稳定供水，不得擅自停业、歇业"⟩
theorem rule_59caad0b5898_20 (e : Evidence) (i : Position) :
    review check_59caad0b5898_20 e i = .listed ↔
    e.applies check_59caad0b5898_20 i (words check_59caad0b5898_20 i) = .yes ∧
    e.fact check_59caad0b5898_20 i (words check_59caad0b5898_20 i) = .yes :=
  positive_iff check_59caad0b5898_20 e i
example : tests check_59caad0b5898_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第五十八条（节选）　本条例下列用语的含义：（一）本条例所称城市热力，是指由热源所生产的热水、蒸汽，通过管网为用热户提供的生产和生活用热。（二）本条例所称供热企业，指从事城市供热生产经营的单位，包括拥有热源并直接向用户供热的单位和外购热源向用户转供热的单位。
按引导语核对前两项的归属
-/
def check_b5316fb27c78_58 : Rule :=
  ⟨"本条例下列用语的含义", .member, "本条例所称城市热力，是指由热源所生产的热水、蒸汽，通过管网为用热户提供的生产和生活用热", "本条例所称供热企业，指从事城市供热生产经营的单位，包括拥有热源并直接向用户供热的单位和外购热源向用户转供热的单位"⟩
theorem rule_b5316fb27c78_58 (e : Evidence) (i : Position) :
    review check_b5316fb27c78_58 e i = .listed ↔
    e.applies check_b5316fb27c78_58 i (words check_b5316fb27c78_58 i) = .yes ∧
    e.fact check_b5316fb27c78_58 i (words check_b5316fb27c78_58 i) = .yes :=
  positive_iff check_b5316fb27c78_58 e i
example : tests check_b5316fb27c78_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《乌鲁木齐市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d35d4f059431a
原文节选
第二十七条（节选）　禁止下列损坏城市绿化以及绿化设施的行为：（一）采摘花果枝叶，损坏植被、盆栽；（二）在树木上刻字、打钉、搭棚、架设电线、广告牌、标语牌；
按引导语核对前两项禁止事项
-/
def check_ac4ce39fa7fc_27 : Rule :=
  ⟨"禁止下列损坏城市绿化以及绿化设施的行为", .ban, "采摘花果枝叶，损坏植被、盆栽", "在树木上刻字、打钉、搭棚、架设电线、广告牌、标语牌"⟩
theorem rule_ac4ce39fa7fc_27 (e : Evidence) (i : Position) :
    review check_ac4ce39fa7fc_27 e i = .prohibited ↔
    e.applies check_ac4ce39fa7fc_27 i (words check_ac4ce39fa7fc_27 i) = .yes ∧
    e.fact check_ac4ce39fa7fc_27 i (words check_ac4ce39fa7fc_27 i) = .yes :=
  positive_iff check_ac4ce39fa7fc_27 e i
example : tests check_ac4ce39fa7fc_27 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《乌鲁木齐市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc2576142
原文节选
第四条（节选）　居家养老服务主要包括以下内容：（一）利用社区托老设施为老年人提供日间照料服务；（二）助餐、配餐和送餐服务；
按引导语核对前两项的归属
-/
def check_8bd8b17d80c3_4 : Rule :=
  ⟨"居家养老服务主要包括以下内容", .member, "利用社区托老设施为老年人提供日间照料服务", "助餐、配餐和送餐服务"⟩
theorem rule_8bd8b17d80c3_4 (e : Evidence) (i : Position) :
    review check_8bd8b17d80c3_4 e i = .listed ↔
    e.applies check_8bd8b17d80c3_4 i (words check_8bd8b17d80c3_4 i) = .yes ∧
    e.fact check_8bd8b17d80c3_4 i (words check_8bd8b17d80c3_4 i) = .yes :=
  positive_iff check_8bd8b17d80c3_4 e i
example : tests check_8bd8b17d80c3_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《乌鲁木齐市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760194023407661fed
原文节选
第三十三条（节选）　本条例下列用语的含义：（一）人员密集场所，是指公众聚集场所，医院的门诊楼、病房楼，学校的教学楼、图书馆、食堂和集体宿舍，养老院，福利院，托儿所，幼儿园，公共图书馆的阅览室，公共展览馆、博物馆的展示厅，劳动密集型企业的生产加工车间和员工集体宿舍，旅游、宗教活动场所等。（二）公众聚集场所，是指宾馆、饭店、商场、集贸市场、客运车站候车室、客运码头候船厅、民用机场航站楼、体育场馆、会堂以及公共娱乐场所等。
按引导语核对前两项的归属
-/
def check_1750f1c76530_33 : Rule :=
  ⟨"本条例下列用语的含义", .member, "人员密集场所，是指公众聚集场所，医院的门诊楼、病房楼，学校的教学楼、图书馆、食堂和集体宿舍，养老院，福利院，托儿所，幼儿园，公共图书馆的阅览室，公共展览馆、博物馆的展示厅，劳动密集型企业的生产加工车间和员工集体宿舍，旅游、宗教活动场所等", "公众聚集场所，是指宾馆、饭店、商场、集贸市场、客运车站候车室、客运码头候船厅、民用机场航站楼、体育场馆、会堂以及公共娱乐场所等"⟩
theorem rule_1750f1c76530_33 (e : Evidence) (i : Position) :
    review check_1750f1c76530_33 e i = .listed ↔
    e.applies check_1750f1c76530_33 i (words check_1750f1c76530_33 i) = .yes ∧
    e.fact check_1750f1c76530_33 i (words check_1750f1c76530_33 i) = .yes :=
  positive_iff check_1750f1c76530_33 e i
example : tests check_1750f1c76530_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第十七条（节选）　在特别保护区内不得进行作业，但以下情况除外：（一）市政、园林、景观等公共工程及其应急抢修工程；（二）经依法批准的城市轨道交通沿线和场站周边综合开发工程、城市轨道交通相关连通工程；
按引导语核对前两项的归属
-/
def check_5c8ff840c3c6_17 : Rule :=
  ⟨"在特别保护区内不得进行作业，但以下情况除外", .member, "市政、园林、景观等公共工程及其应急抢修工程", "经依法批准的城市轨道交通沿线和场站周边综合开发工程、城市轨道交通相关连通工程"⟩
theorem rule_5c8ff840c3c6_17 (e : Evidence) (i : Position) :
    review check_5c8ff840c3c6_17 e i = .listed ↔
    e.applies check_5c8ff840c3c6_17 i (words check_5c8ff840c3c6_17 i) = .yes ∧
    e.fact check_5c8ff840c3c6_17 i (words check_5c8ff840c3c6_17 i) = .yes :=
  positive_iff check_5c8ff840c3c6_17 e i
example : tests check_5c8ff840c3c6_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第二十条（节选）　城市轨道交通经营单位应当通过标识、广播、视频、网络等多种方式，及时向乘客提供运营服务和安全应急信息：（一）在车站醒目位置公布首末班车时间、城市轨道交通线网示意图、进出站指示、换乘指示和票价信息；（二）在站厅或者站台提供列车到达、间隔时间、方向提示、周边交通方式换乘、安全提示、无障碍出行等信息；
按引导语核对前两项的归属
-/
def check_5c8ff840c3c6_20 : Rule :=
  ⟨"城市轨道交通经营单位应当通过标识、广播、视频、网络等多种方式，及时向乘客提供运营服务和安全应急信息", .member, "在车站醒目位置公布首末班车时间、城市轨道交通线网示意图、进出站指示、换乘指示和票价信息", "在站厅或者站台提供列车到达、间隔时间、方向提示、周边交通方式换乘、安全提示、无障碍出行等信息"⟩
theorem rule_5c8ff840c3c6_20 (e : Evidence) (i : Position) :
    review check_5c8ff840c3c6_20 e i = .listed ↔
    e.applies check_5c8ff840c3c6_20 i (words check_5c8ff840c3c6_20 i) = .yes ∧
    e.fact check_5c8ff840c3c6_20 i (words check_5c8ff840c3c6_20 i) = .yes :=
  positive_iff check_5c8ff840c3c6_20 e i
example : tests check_5c8ff840c3c6_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《乌鲁木齐市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196ce6ff69b6b8d
原文节选
第二十五条（节选）　在车站、车厢或者其他城市轨道交通设施内，禁止下列影响设施容貌和运营秩序的行为：（一）涂写、刻画或者私自张贴、悬挂物品；（二）携带活畜、活禽或者其他影响轨道交通运营的动物进站、乘车（有识别标志且采取保护措施的导盲犬、军警犬除外）；
按引导语核对前两项禁止事项
-/
def check_5c8ff840c3c6_25 : Rule :=
  ⟨"在车站、车厢或者其他城市轨道交通设施内，禁止下列影响设施容貌和运营秩序的行为", .ban, "涂写、刻画或者私自张贴、悬挂物品", "携带活畜、活禽或者其他影响轨道交通运营的动物进站、乘车（有识别标志且采取保护措施的导盲犬、军警犬除外）"⟩
theorem rule_5c8ff840c3c6_25 (e : Evidence) (i : Position) :
    review check_5c8ff840c3c6_25 e i = .prohibited ↔
    e.applies check_5c8ff840c3c6_25 i (words check_5c8ff840c3c6_25 i) = .yes ∧
    e.fact check_5c8ff840c3c6_25 i (words check_5c8ff840c3c6_25 i) = .yes :=
  positive_iff check_5c8ff840c3c6_25 e i
example : tests check_5c8ff840c3c6_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
