import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《大理白族自治州乡村清洁条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128257fc767e3
原文节选
第十六条（节选）　单位和个人应当自觉维护乡村清洁，禁止下列行为：（一）擅自在公共场所、乡村道路、田间堆放、弃置、倾倒垃圾、渣土等废弃物；（二）擅自在公共场所、乡村道路打场晒粮、晾晒物品，堆放粪便、秸秆、建筑材料、杂物；
按引导语核对前两项的归属
-/
def check_aa0fa60bb8b3_16 : Rule :=
  ⟨"单位和个人应当自觉维护乡村清洁，禁止下列行为", .member, "擅自在公共场所、乡村道路、田间堆放、弃置、倾倒垃圾、渣土等废弃物", "擅自在公共场所、乡村道路打场晒粮、晾晒物品，堆放粪便、秸秆、建筑材料、杂物"⟩
theorem rule_aa0fa60bb8b3_16 (e : Evidence) (i : Position) :
    review check_aa0fa60bb8b3_16 e i = .listed ↔
    e.applies check_aa0fa60bb8b3_16 i (words check_aa0fa60bb8b3_16 i) = .yes ∧
    e.fact check_aa0fa60bb8b3_16 i (words check_aa0fa60bb8b3_16 i) = .yes :=
  positive_iff check_aa0fa60bb8b3_16 e i
example : tests check_aa0fa60bb8b3_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第十四条（节选）　名城保护范围内的建筑体量、屋顶和天际线、外立面装饰材料、店铺的铺面、窗、围墙、门的形式和材料等应当符合保护规划要求，并遵守下列规定：（一）剑川古城核心保护区房屋修缮保持原有高度和风貌。建筑层数不超过2层，总体高度不超过8.5米，采用土木、砖木结构；建设控制区建筑层数不超过2层，总体高度不超过9米，采用土木、砖木结构；环境协调区建筑层数不超过4层，总体高度不超过15米。（二）沙溪古镇核心保护区房屋修缮保持原有高度和风貌。
按引导语核对前两项义务
-/
def check_5fc6dee5a2ec_14 : Rule :=
  ⟨"名城保护范围内的建筑体量、屋顶和天际线、外立面装饰材料、店铺的铺面、窗、围墙、门的形式和材料等应当符合保护规划要求，并遵守下列规定", .must, "剑川古城核心保护区房屋修缮保持原有高度和风貌。建筑层数不超过2层，总体高度不超过8.5米，采用土木、砖木结构；建设控制区建筑层数不超过2层，总体高度不超过9米，采用土木、砖木结构；环境协调区建筑层数不超过4层，总体高度不超过15米", "沙溪古镇核心保护区房屋修缮保持原有高度和风貌"⟩
theorem rule_5fc6dee5a2ec_14 (e : Evidence) (i : Position) :
    review check_5fc6dee5a2ec_14 e i = .fulfilled ↔
    e.applies check_5fc6dee5a2ec_14 i (words check_5fc6dee5a2ec_14 i) = .yes ∧
    e.fact check_5fc6dee5a2ec_14 i (words check_5fc6dee5a2ec_14 i) = .yes :=
  positive_iff check_5fc6dee5a2ec_14 e i
example : tests check_5fc6dee5a2ec_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《大理白族自治州剑川县历史文化名城保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b89fc4c1751e
原文节选
第十六条（节选）　名城保护范围内禁止下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_5fc6dee5a2ec_16 : Rule :=
  ⟨"名城保护范围内禁止下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_5fc6dee5a2ec_16 (e : Evidence) (i : Position) :
    review check_5fc6dee5a2ec_16 e i = .prohibited ↔
    e.applies check_5fc6dee5a2ec_16 i (words check_5fc6dee5a2ec_16 i) = .yes ∧
    e.fact check_5fc6dee5a2ec_16 i (words check_5fc6dee5a2ec_16 i) = .yes :=
  positive_iff check_5fc6dee5a2ec_16 e i
example : tests check_5fc6dee5a2ec_16 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《大理白族自治州非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176ad8143082bb0
原文节选
第二十三条（节选）　自治州、县（市）人民政府及其文化行政主管部门对列入代表性项目名录的，按照项目保护规划要求和非物质文化遗产的属性及存续状况，实行分类保护：（一）对濒临消失、活态传承较为困难的代表性项目，优先安排保护经费，通过记录、整理、保存传统技艺，收集、收藏文字、图片、音频、视频等相关资料，修缮非物质文化遗产实物、场所，采取特殊措施培养传承人等方式，实行抢救性保护；（二）对受众较为广泛、活态传承基础较好的代表性项目，通过认定代表性传承人、培养后继人才、建设传承基地、扶持基地运营等方式，组织开展展示、展演、交流活动，实行传承性保护；
按引导语核对前两项的归属
-/
def check_c2540e3171f2_23 : Rule :=
  ⟨"自治州、县（市）人民政府及其文化行政主管部门对列入代表性项目名录的，按照项目保护规划要求和非物质文化遗产的属性及存续状况，实行分类保护", .member, "对濒临消失、活态传承较为困难的代表性项目，优先安排保护经费，通过记录、整理、保存传统技艺，收集、收藏文字、图片、音频、视频等相关资料，修缮非物质文化遗产实物、场所，采取特殊措施培养传承人等方式，实行抢救性保护", "对受众较为广泛、活态传承基础较好的代表性项目，通过认定代表性传承人、培养后继人才、建设传承基地、扶持基地运营等方式，组织开展展示、展演、交流活动，实行传承性保护"⟩
theorem rule_c2540e3171f2_23 (e : Evidence) (i : Position) :
    review check_c2540e3171f2_23 e i = .listed ↔
    e.applies check_c2540e3171f2_23 i (words check_c2540e3171f2_23 i) = .yes ∧
    e.fact check_c2540e3171f2_23 i (words check_c2540e3171f2_23 i) = .yes :=
  positive_iff check_c2540e3171f2_23 e i
example : tests check_c2540e3171f2_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
