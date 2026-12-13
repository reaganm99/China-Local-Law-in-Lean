import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《临夏回族自治州供热用热条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f74b7a3624e34
原文节选
第十八条（节选）　居民热用户室温检测应当按照下列方式进行：（一）由供热单位、物业服务人、热用户三方参与测温；（二）门窗应当关闭三十分钟以上；
按引导语核对前两项的归属
-/
def check_81004d15fdac_18 : Rule :=
  ⟨"居民热用户室温检测应当按照下列方式进行", .member, "由供热单位、物业服务人、热用户三方参与测温", "门窗应当关闭三十分钟以上"⟩
theorem rule_81004d15fdac_18 (e : Evidence) (i : Position) :
    review check_81004d15fdac_18 e i = .listed ↔
    e.applies check_81004d15fdac_18 i (words check_81004d15fdac_18 i) = .yes ∧
    e.fact check_81004d15fdac_18 i (words check_81004d15fdac_18 i) = .yes :=
  positive_iff check_81004d15fdac_18 e i
example : tests check_81004d15fdac_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临夏回族自治州养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177dc5bdfa56140
原文节选
第二十九条（节选）　在严格管理区域内，携带犬只外出应当遵守下列规定：（一）不得由未成年人单独携带犬只；（二）应当用犬绳牵引犬只，小型犬犬绳长度不得超过两米；大中型犬犬绳长度不得超过一米，并为犬只佩戴嘴套；
按引导语核对前两项的归属
-/
def check_3ff74e0b5e16_29 : Rule :=
  ⟨"在严格管理区域内，携带犬只外出应当遵守下列规定", .member, "不得由未成年人单独携带犬只", "应当用犬绳牵引犬只，小型犬犬绳长度不得超过两米；大中型犬犬绳长度不得超过一米，并为犬只佩戴嘴套"⟩
theorem rule_3ff74e0b5e16_29 (e : Evidence) (i : Position) :
    review check_3ff74e0b5e16_29 e i = .listed ↔
    e.applies check_3ff74e0b5e16_29 i (words check_3ff74e0b5e16_29 i) = .yes ∧
    e.fact check_3ff74e0b5e16_29 i (words check_3ff74e0b5e16_29 i) = .yes :=
  positive_iff check_3ff74e0b5e16_29 e i
example : tests check_3ff74e0b5e16_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临夏回族自治州古树名木保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817af6e6cd017b04570f4a07f1
原文节选
第二十一条（节选）　禁止下列损害古树名木的行为：（一）砍伐；（二）刻划、钉钉、剥皮、挖根、攀树折枝、摘采果实种子（另有规定的除外）、缠绕悬挂物品或者将古树名木作为支撑物；
按引导语核对前两项禁止事项
-/
def check_c4951651c347_21 : Rule :=
  ⟨"禁止下列损害古树名木的行为", .ban, "砍伐", "刻划、钉钉、剥皮、挖根、攀树折枝、摘采果实种子（另有规定的除外）、缠绕悬挂物品或者将古树名木作为支撑物"⟩
theorem rule_c4951651c347_21 (e : Evidence) (i : Position) :
    review check_c4951651c347_21 e i = .prohibited ↔
    e.applies check_c4951651c347_21 i (words check_c4951651c347_21 i) = .yes ∧
    e.fact check_c4951651c347_21 i (words check_c4951651c347_21 i) = .yes :=
  positive_iff check_c4951651c347_21 e i
example : tests check_c4951651c347_21 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《临夏回族自治州城市机动车停车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b723a9576cea
原文节选
第二十五条（节选）　机动车驾驶人在停车设施内停放车辆，应当遵守下列规定：（一）在允许停放车辆的时段内在停车泊位内停放；（二）按照标识方向或者道路顺行方向停放；
按引导语核对前两项义务
-/
def check_2801b7164ddf_25 : Rule :=
  ⟨"机动车驾驶人在停车设施内停放车辆，应当遵守下列规定", .must, "在允许停放车辆的时段内在停车泊位内停放", "按照标识方向或者道路顺行方向停放"⟩
theorem rule_2801b7164ddf_25 (e : Evidence) (i : Position) :
    review check_2801b7164ddf_25 e i = .fulfilled ↔
    e.applies check_2801b7164ddf_25 i (words check_2801b7164ddf_25 i) = .yes ∧
    e.fact check_2801b7164ddf_25 i (words check_2801b7164ddf_25 i) = .yes :=
  positive_iff check_2801b7164ddf_25 e i
example : tests check_2801b7164ddf_25 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第四十四条（节选）　供排水、供电、供气、供热等经营单位，应当按以下规定负责物业管理区域内相关设施设备（业主自行增加的设施设备除外）的维修、养护和更新：（一）业主终端计量水表及以外的供水设施设备；（二）业主终端计量电表及以外的供电设施设备（集中设表的，为用户户外的供电设施设备）；
按引导语核对前两项的归属
-/
def check_964f80f2700f_44 : Rule :=
  ⟨"供排水、供电、供气、供热等经营单位，应当按以下规定负责物业管理区域内相关设施设备（业主自行增加的设施设备除外）的维修、养护和更新", .member, "业主终端计量水表及以外的供水设施设备", "业主终端计量电表及以外的供电设施设备（集中设表的，为用户户外的供电设施设备）"⟩
theorem rule_964f80f2700f_44 (e : Evidence) (i : Position) :
    review check_964f80f2700f_44 e i = .listed ↔
    e.applies check_964f80f2700f_44 i (words check_964f80f2700f_44 i) = .yes ∧
    e.fact check_964f80f2700f_44 i (words check_964f80f2700f_44 i) = .yes :=
  positive_iff check_964f80f2700f_44 e i
example : tests check_964f80f2700f_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第五十七条（节选）　本条例下列用语的含义：（一）物业，是指已建成投入使用的各类建筑物及其相配套的公共设施和相关场地。（二）物业使用人，是指承租人或者以其它合法方式使用物业者。
按引导语核对前两项的归属
-/
def check_964f80f2700f_57 : Rule :=
  ⟨"本条例下列用语的含义", .member, "物业，是指已建成投入使用的各类建筑物及其相配套的公共设施和相关场地", "物业使用人，是指承租人或者以其它合法方式使用物业者"⟩
theorem rule_964f80f2700f_57 (e : Evidence) (i : Position) :
    review check_964f80f2700f_57 e i = .listed ↔
    e.applies check_964f80f2700f_57 i (words check_964f80f2700f_57 i) = .yes ∧
    e.fact check_964f80f2700f_57 i (words check_964f80f2700f_57 i) = .yes :=
  positive_iff check_964f80f2700f_57 e i
example : tests check_964f80f2700f_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
