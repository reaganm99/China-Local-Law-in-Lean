import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《红河哈尼族彝族自治州大屯海长桥海三角海保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017089a6ab001805
原文节选
第二十八条（节选）　在一级保护区内，禁止下列行为：（一）擅自新建、改建、扩建与三海保护管理无关的建筑物和构筑物；（二）放牧、露营、烧烤、游泳；
按引导语核对前两项禁止事项
-/
def check_edd8197f25fa_28 : Rule :=
  ⟨"在一级保护区内，禁止下列行为", .ban, "擅自新建、改建、扩建与三海保护管理无关的建筑物和构筑物", "放牧、露营、烧烤、游泳"⟩
theorem rule_edd8197f25fa_28 (e : Evidence) (i : Position) :
    review check_edd8197f25fa_28 e i = .prohibited ↔
    e.applies check_edd8197f25fa_28 i (words check_edd8197f25fa_28 i) = .yes ∧
    e.fact check_edd8197f25fa_28 i (words check_edd8197f25fa_28 i) = .yes :=
  positive_iff check_edd8197f25fa_28 e i
example : tests check_edd8197f25fa_28 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第三十八条（节选）　禁止下列污染城市空气的行为：（一）排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟；（二）在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目；
按引导语核对前两项禁止事项
-/
def check_e574ee3bd24c_38 : Rule :=
  ⟨"禁止下列污染城市空气的行为", .ban, "排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_e574ee3bd24c_38 (e : Evidence) (i : Position) :
    review check_e574ee3bd24c_38 e i = .prohibited ↔
    e.applies check_e574ee3bd24c_38 i (words check_e574ee3bd24c_38 i) = .yes ∧
    e.fact check_e574ee3bd24c_38 i (words check_e574ee3bd24c_38 i) = .yes :=
  positive_iff check_e574ee3bd24c_38 e i
example : tests check_e574ee3bd24c_38 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第四十条（节选）　禁止下列产生噪声污染的行为：（一）酒吧、歌舞娱乐、音像店、棋牌室、夜市摊点等在经营中产生的噪声，超过国家规定的排放标准；（二）在公园、广场、街道、居民区等场所使用音响器材等设备产生的噪声，超过国家规定的排放标准，影响周边居民生活环境；
按引导语核对前两项禁止事项
-/
def check_e574ee3bd24c_40 : Rule :=
  ⟨"禁止下列产生噪声污染的行为", .ban, "酒吧、歌舞娱乐、音像店、棋牌室、夜市摊点等在经营中产生的噪声，超过国家规定的排放标准", "在公园、广场、街道、居民区等场所使用音响器材等设备产生的噪声，超过国家规定的排放标准，影响周边居民生活环境"⟩
theorem rule_e574ee3bd24c_40 (e : Evidence) (i : Position) :
    review check_e574ee3bd24c_40 e i = .prohibited ↔
    e.applies check_e574ee3bd24c_40 i (words check_e574ee3bd24c_40 i) = .yes ∧
    e.fact check_e574ee3bd24c_40 i (words check_e574ee3bd24c_40 i) = .yes :=
  positive_iff check_e574ee3bd24c_40 e i
example : tests check_e574ee3bd24c_40 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第四十一条（节选）　住宅小区范围内，有下列行为之一的，小区居民、业主委员会、物业服务单位和社区居民委员会有权进行劝阻，劝阻无效的，物业服务单位和社区居民委员会应当及时向市城市综合执法部门或者有关部门报告，市城市综合执法部门或者有关部门应当依法处理：（一）占用公共区域或者在绿化带种植粮食、蔬菜；（二）侵占绿地、毁坏树木和绿化设施；
按引导语核对前两项的归属
-/
def check_e574ee3bd24c_41 : Rule :=
  ⟨"住宅小区范围内，有下列行为之一的，小区居民、业主委员会、物业服务单位和社区居民委员会有权进行劝阻，劝阻无效的，物业服务单位和社区居民委员会应当及时向市城市综合执法部门或者有关部门报告，市城市综合执法部门或者有关部门应当依法处理", .member, "占用公共区域或者在绿化带种植粮食、蔬菜", "侵占绿地、毁坏树木和绿化设施"⟩
theorem rule_e574ee3bd24c_41 (e : Evidence) (i : Position) :
    review check_e574ee3bd24c_41 e i = .listed ↔
    e.applies check_e574ee3bd24c_41 i (words check_e574ee3bd24c_41 i) = .yes ∧
    e.fact check_e574ee3bd24c_41 i (words check_e574ee3bd24c_41 i) = .yes :=
  positive_iff check_e574ee3bd24c_41 e i
example : tests check_e574ee3bd24c_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《红河哈尼族彝族自治州蒙自城市管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655dfe8a84600
原文节选
第四十二条（节选）　禁止下列影响城市容貌和环境卫生的行为：（一）随地吐痰、便溺，乱倒（排）污水，乱扔果皮、纸屑、烟蒂、口香糖、塑料袋、宣传单等；（二）随意倾倒、抛撒、堆放生活垃圾、建筑垃圾、厨余垃圾、医疗卫生废弃物等；
按引导语核对前两项禁止事项
-/
def check_e574ee3bd24c_42 : Rule :=
  ⟨"禁止下列影响城市容貌和环境卫生的行为", .ban, "随地吐痰、便溺，乱倒（排）污水，乱扔果皮、纸屑、烟蒂、口香糖、塑料袋、宣传单等", "随意倾倒、抛撒、堆放生活垃圾、建筑垃圾、厨余垃圾、医疗卫生废弃物等"⟩
theorem rule_e574ee3bd24c_42 (e : Evidence) (i : Position) :
    review check_e574ee3bd24c_42 e i = .prohibited ↔
    e.applies check_e574ee3bd24c_42 i (words check_e574ee3bd24c_42 i) = .yes ∧
    e.fact check_e574ee3bd24c_42 i (words check_e574ee3bd24c_42 i) = .yes :=
  positive_iff check_e574ee3bd24c_42 e i
example : tests check_e574ee3bd24c_42 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
