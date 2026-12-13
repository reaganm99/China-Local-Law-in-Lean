import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《四平市市区住宅小区物业管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932
原文节选
第十一条（节选）　未建立首期住宅专项维修资金的住宅小区在需要使用住宅专项维修资金时，业主应当按照下列标准补交住宅专项维修资金：（一）住宅房屋按照首次购房款的1.25%交存；（二）非住宅房屋按照首次购房款的1.5%交存；
按引导语核对前两项的归属
-/
def check_b7b2a3de0bfb_11 : Rule :=
  ⟨"未建立首期住宅专项维修资金的住宅小区在需要使用住宅专项维修资金时，业主应当按照下列标准补交住宅专项维修资金", .member, "住宅房屋按照首次购房款的1.25%交存", "非住宅房屋按照首次购房款的1.5%交存"⟩
theorem rule_b7b2a3de0bfb_11 (e : Evidence) (i : Position) :
    review check_b7b2a3de0bfb_11 e i = .listed ↔
    e.applies check_b7b2a3de0bfb_11 i (words check_b7b2a3de0bfb_11 i) = .yes ∧
    e.fact check_b7b2a3de0bfb_11 i (words check_b7b2a3de0bfb_11 i) = .yes :=
  positive_iff check_b7b2a3de0bfb_11 e i
example : tests check_b7b2a3de0bfb_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四平市市区住宅小区物业管理监督规定》
https://flk.npc.gov.cn/detail?id=ff8081817e5815dc017e7b6d9df74932
原文节选
第十五条（节选）　任何单位和个人不得在物业管理区域内实施下列行为:（一）未经业主大会决定或者业主共同决定，利用共有部分从事经营活动或者处分共有部分；（二）侵占、毁坏公共绿地、树木和绿化设施；
按引导语核对前两项的归属
-/
def check_b7b2a3de0bfb_15 : Rule :=
  ⟨"任何单位和个人不得在物业管理区域内实施下列行为", .member, "未经业主大会决定或者业主共同决定，利用共有部分从事经营活动或者处分共有部分", "侵占、毁坏公共绿地、树木和绿化设施"⟩
theorem rule_b7b2a3de0bfb_15 (e : Evidence) (i : Position) :
    review check_b7b2a3de0bfb_15 e i = .listed ↔
    e.applies check_b7b2a3de0bfb_15 i (words check_b7b2a3de0bfb_15 i) = .yes ∧
    e.fact check_b7b2a3de0bfb_15 i (words check_b7b2a3de0bfb_15 i) = .yes :=
  positive_iff check_b7b2a3de0bfb_15 e i
example : tests check_b7b2a3de0bfb_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四平市市区饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1853f48ad2e97
原文节选
第九条（节选）　保护区和准保护区内应当遵守下列规定：（一）禁止破坏水源涵养林、护岸林以及与水源地保护相关的林地；（二）禁止在已经实行退耕还林的土地上进行复耕、林粮间作；
按引导语核对前两项的归属
-/
def check_5058bfab234b_9 : Rule :=
  ⟨"保护区和准保护区内应当遵守下列规定", .member, "禁止破坏水源涵养林、护岸林以及与水源地保护相关的林地", "禁止在已经实行退耕还林的土地上进行复耕、林粮间作"⟩
theorem rule_5058bfab234b_9 (e : Evidence) (i : Position) :
    review check_5058bfab234b_9 e i = .listed ↔
    e.applies check_5058bfab234b_9 i (words check_5058bfab234b_9 i) = .yes ∧
    e.fact check_5058bfab234b_9 i (words check_5058bfab234b_9 i) = .yes :=
  positive_iff check_5058bfab234b_9 e i
example : tests check_5058bfab234b_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
原文节选
第四条（节选）　公民应当维护公共场所秩序，遵守下列规定：（一）在医院、图书馆、纪念馆等公共场所和公共交通工具内保持安静、文明着装；（二）进行文化娱乐、体育锻炼等活动时，合理使用场地和音响设备；
按引导语核对前两项义务
-/
def check_46b432d5a4a8_4 : Rule :=
  ⟨"公民应当维护公共场所秩序，遵守下列规定", .must, "在医院、图书馆、纪念馆等公共场所和公共交通工具内保持安静、文明着装", "进行文化娱乐、体育锻炼等活动时，合理使用场地和音响设备"⟩
theorem rule_46b432d5a4a8_4 (e : Evidence) (i : Position) :
    review check_46b432d5a4a8_4 e i = .fulfilled ↔
    e.applies check_46b432d5a4a8_4 i (words check_46b432d5a4a8_4 i) = .yes ∧
    e.fact check_46b432d5a4a8_4 i (words check_46b432d5a4a8_4 i) = .yes :=
  positive_iff check_46b432d5a4a8_4 e i
example : tests check_46b432d5a4a8_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《四平市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a06bad54e63
原文节选
第十五条（节选）　倡导和鼓励下列行为：（一）铭记英雄城红色历史，传承红色文化，弘扬优良革命传统；（二）崇尚科学，抵制愚昧迷信及其他低俗活动；
按引导语核对前两项的归属
-/
def check_46b432d5a4a8_15 : Rule :=
  ⟨"倡导和鼓励下列行为", .member, "铭记英雄城红色历史，传承红色文化，弘扬优良革命传统", "崇尚科学，抵制愚昧迷信及其他低俗活动"⟩
theorem rule_46b432d5a4a8_15 (e : Evidence) (i : Position) :
    review check_46b432d5a4a8_15 e i = .listed ↔
    e.applies check_46b432d5a4a8_15 i (words check_46b432d5a4a8_15 i) = .yes ∧
    e.fact check_46b432d5a4a8_15 i (words check_46b432d5a4a8_15 i) = .yes :=
  positive_iff check_46b432d5a4a8_15 e i
example : tests check_46b432d5a4a8_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《四平市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017452809cf0105d
原文节选
第十六条（节选）　公共停车场经营者应当遵守下列规定：（一）在营业前十五日内按照城市管理行政执法部门要求提供备案材料，办理登记备案。但临时停车场除外；（二）在停车场出入口设置停车标志并标明开放时间、停车泊位数量、收费单位、收费标准、收费依据和监督电话；
按引导语核对前两项义务
-/
def check_c5f4d9d4e108_16 : Rule :=
  ⟨"公共停车场经营者应当遵守下列规定", .must, "在营业前十五日内按照城市管理行政执法部门要求提供备案材料，办理登记备案。但临时停车场除外", "在停车场出入口设置停车标志并标明开放时间、停车泊位数量、收费单位、收费标准、收费依据和监督电话"⟩
theorem rule_c5f4d9d4e108_16 (e : Evidence) (i : Position) :
    review check_c5f4d9d4e108_16 e i = .fulfilled ↔
    e.applies check_c5f4d9d4e108_16 i (words check_c5f4d9d4e108_16 i) = .yes ∧
    e.fact check_c5f4d9d4e108_16 i (words check_c5f4d9d4e108_16 i) = .yes :=
  positive_iff check_c5f4d9d4e108_16 e i
example : tests check_c5f4d9d4e108_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《四平市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a175e7d2b25595
原文节选
第十条（节选）　禁止任何单位和个人从事下列行为：（一）修建围堤、阻水渠道、阻水道路；（二）在行洪河道种植阻碍行洪的林木、高秆植物；
按引导语核对前两项禁止事项
-/
def check_88d1553d1381_10 : Rule :=
  ⟨"禁止任何单位和个人从事下列行为", .ban, "修建围堤、阻水渠道、阻水道路", "在行洪河道种植阻碍行洪的林木、高秆植物"⟩
theorem rule_88d1553d1381_10 (e : Evidence) (i : Position) :
    review check_88d1553d1381_10 e i = .prohibited ↔
    e.applies check_88d1553d1381_10 i (words check_88d1553d1381_10 i) = .yes ∧
    e.fact check_88d1553d1381_10 i (words check_88d1553d1381_10 i) = .yes :=
  positive_iff check_88d1553d1381_10 e i
example : tests check_88d1553d1381_10 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《四平市网络信息发布规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019410a0583d4810
原文节选
第五条（节选）　禁止发布含有下列内容的违法网络信息：（一）反对宪法所确定的基本原则的；（二）危害国家安全，泄露国家秘密，颠覆国家政权，破坏国家统一的；
按引导语核对前两项禁止事项
-/
def check_2241d44201ff_5 : Rule :=
  ⟨"禁止发布含有下列内容的违法网络信息", .ban, "反对宪法所确定的基本原则的", "危害国家安全，泄露国家秘密，颠覆国家政权，破坏国家统一的"⟩
theorem rule_2241d44201ff_5 (e : Evidence) (i : Position) :
    review check_2241d44201ff_5 e i = .prohibited ↔
    e.applies check_2241d44201ff_5 i (words check_2241d44201ff_5 i) = .yes ∧
    e.fact check_2241d44201ff_5 i (words check_2241d44201ff_5 i) = .yes :=
  positive_iff check_2241d44201ff_5 e i
example : tests check_2241d44201ff_5 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《四平市黑土地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666f2aff80354
原文节选
第五条（节选）　鼓励、支持单位和个人采取以下黑土地质量提升措施提高黑土地质量：（一）因地制宜实行轮作等用地养地相结合的种植制度，按照国家有关规定推广适度休耕；（二）因地制宜推广免（少）耕、深松等保护性耕作技术，推广适宜的农业机械；
按引导语核对前两项的归属
-/
def check_fb7463be5e37_5 : Rule :=
  ⟨"鼓励、支持单位和个人采取以下黑土地质量提升措施提高黑土地质量", .member, "因地制宜实行轮作等用地养地相结合的种植制度，按照国家有关规定推广适度休耕", "因地制宜推广免（少）耕、深松等保护性耕作技术，推广适宜的农业机械"⟩
theorem rule_fb7463be5e37_5 (e : Evidence) (i : Position) :
    review check_fb7463be5e37_5 e i = .listed ↔
    e.applies check_fb7463be5e37_5 i (words check_fb7463be5e37_5 i) = .yes ∧
    e.fact check_fb7463be5e37_5 i (words check_fb7463be5e37_5 i) = .yes :=
  positive_iff check_fb7463be5e37_5 e i
example : tests check_fb7463be5e37_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
