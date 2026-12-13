import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《凉山彝族自治州中医药保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b2e7d9f3f38
原文节选
第二条（节选）　中医药保护主要包括以下内容：（一）涉及中医药的古籍、文献；（二）整理出版的名老中医药专家的学术思想、诊疗技能、验方、单方、秘方、专有技术、中药炮制技术等；
按引导语核对前两项的归属
-/
def check_570e1d1c54eb_2 : Rule :=
  ⟨"中医药保护主要包括以下内容", .member, "涉及中医药的古籍、文献", "整理出版的名老中医药专家的学术思想、诊疗技能、验方、单方、秘方、专有技术、中药炮制技术等"⟩
theorem rule_570e1d1c54eb_2 (e : Evidence) (i : Position) :
    review check_570e1d1c54eb_2 e i = .listed ↔
    e.applies check_570e1d1c54eb_2 i (words check_570e1d1c54eb_2 i) = .yes ∧
    e.fact check_570e1d1c54eb_2 i (words check_570e1d1c54eb_2 i) = .yes :=
  positive_iff check_570e1d1c54eb_2 e i
example : tests check_570e1d1c54eb_2 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第十条（节选）　在维护公共交通安全方面，应当遵守下列行为规范：（一）机动车驾驶员应当文明驾驶，礼让行人，按照交通信号规则通行，规范使用远光灯，规范鸣笛，不向车外抛掷物品，行经积水路段时低速通行；摩托车、电动自行车驾驶员应当佩戴安全头盔，按照交通规则行驶；（二）主动让行警车、消防车、救护车、工程救险车和其他执行紧急任务的车辆；
按引导语核对前两项义务
-/
def check_73fb3fb68f61_10 : Rule :=
  ⟨"在维护公共交通安全方面，应当遵守下列行为规范", .must, "机动车驾驶员应当文明驾驶，礼让行人，按照交通信号规则通行，规范使用远光灯，规范鸣笛，不向车外抛掷物品，行经积水路段时低速通行；摩托车、电动自行车驾驶员应当佩戴安全头盔，按照交通规则行驶", "主动让行警车、消防车、救护车、工程救险车和其他执行紧急任务的车辆"⟩
theorem rule_73fb3fb68f61_10 (e : Evidence) (i : Position) :
    review check_73fb3fb68f61_10 e i = .fulfilled ↔
    e.applies check_73fb3fb68f61_10 i (words check_73fb3fb68f61_10 i) = .yes ∧
    e.fact check_73fb3fb68f61_10 i (words check_73fb3fb68f61_10 i) = .yes :=
  positive_iff check_73fb3fb68f61_10 e i
example : tests check_73fb3fb68f61_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第十一条（节选）　在维护生态文明方面，应当遵守下列行为规范：（一）保护金沙江、大渡河、雅砻江、安宁河干流和支流，以及泸沽湖、邛海、马湖等原生态自然山水格局和原真性地域人文资源，禁止向河道、渠道、湖泊、湿地、水库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物和其他污染物，不违规占用堤岸、水域、滩涂；（二）增强生态保护意识和主动性，积极参与山水林田湖草等生态系统保护工作；
按引导语核对前两项的归属
-/
def check_73fb3fb68f61_11 : Rule :=
  ⟨"在维护生态文明方面，应当遵守下列行为规范", .member, "保护金沙江、大渡河、雅砻江、安宁河干流和支流，以及泸沽湖、邛海、马湖等原生态自然山水格局和原真性地域人文资源，禁止向河道、渠道、湖泊、湿地、水库及其最高水位线以下的滩地和岸坡以及法律法规规定的其他地点倾倒、堆放、贮存固体废物和其他污染物，不违规占用堤岸、水域、滩涂", "增强生态保护意识和主动性，积极参与山水林田湖草等生态系统保护工作"⟩
theorem rule_73fb3fb68f61_11 (e : Evidence) (i : Position) :
    review check_73fb3fb68f61_11 e i = .listed ↔
    e.applies check_73fb3fb68f61_11 i (words check_73fb3fb68f61_11 i) = .yes ∧
    e.fact check_73fb3fb68f61_11 i (words check_73fb3fb68f61_11 i) = .yes :=
  positive_iff check_73fb3fb68f61_11 e i
example : tests check_73fb3fb68f61_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《凉山彝族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13e74449040e5
原文节选
第十二条（节选）　在维护社区文明方面，应当遵守下列行为规范：（一）邻里之间团结友爱，和睦共处，互相帮助，文明处理矛盾纠纷；（二）不私搭乱建彩钢棚、阳光棚、树脂瓦等违法违章建（构）筑物，不损坏或者擅自变动房屋承重结构、主体结构，不擅自改变房屋用途；
按引导语核对前两项义务
-/
def check_73fb3fb68f61_12 : Rule :=
  ⟨"在维护社区文明方面，应当遵守下列行为规范", .must, "邻里之间团结友爱，和睦共处，互相帮助，文明处理矛盾纠纷", "不私搭乱建彩钢棚、阳光棚、树脂瓦等违法违章建（构）筑物，不损坏或者擅自变动房屋承重结构、主体结构，不擅自改变房屋用途"⟩
theorem rule_73fb3fb68f61_12 (e : Evidence) (i : Position) :
    review check_73fb3fb68f61_12 e i = .fulfilled ↔
    e.applies check_73fb3fb68f61_12 i (words check_73fb3fb68f61_12 i) = .yes ∧
    e.fact check_73fb3fb68f61_12 i (words check_73fb3fb68f61_12 i) = .yes :=
  positive_iff check_73fb3fb68f61_12 e i
example : tests check_73fb3fb68f61_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
