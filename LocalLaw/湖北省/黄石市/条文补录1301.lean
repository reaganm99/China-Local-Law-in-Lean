import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《黄石市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a74b5d622e9
原文节选
第十九条（节选）　禁止饲养烈性犬和大型犬。
直接禁止行为
-/
def check_10b47653f684_19 : Rule := ⟨.direct, "", "", "饲养烈性犬和大型犬"⟩
theorem rule_10b47653f684_19 (e : Evidence) :
    review check_10b47653f684_19 e = .conflict ↔ conflictFacts check_10b47653f684_19 e :=
  conflict_iff check_10b47653f684_19 e
example : tests check_10b47653f684_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第十六条（节选）　在雨水、污水分流区域，禁止雨水管道、污水管道混接。
直接禁止行为
-/
def check_81ad4ce469b3_16 : Rule := ⟨.direct, "在雨水、污水分流区域，", "", "雨水管道、污水管道混接"⟩
theorem rule_81ad4ce469b3_16 (e : Evidence) :
    review check_81ad4ce469b3_16 e = .conflict ↔ conflictFacts check_81ad4ce469b3_16 e :=
  conflict_iff check_81ad4ce469b3_16 e
example : tests check_81ad4ce469b3_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第二十二条（节选）　禁止在雨水、污水分流地区混排雨水、污水。
直接禁止行为
-/
def check_81ad4ce469b3_22 : Rule := ⟨.direct, "", "", "在雨水、污水分流地区混排雨水、污水"⟩
theorem rule_81ad4ce469b3_22 (e : Evidence) :
    review check_81ad4ce469b3_22 e = .conflict ↔ conflictFacts check_81ad4ce469b3_22 e :=
  conflict_iff check_81ad4ce469b3_22 e
example : tests check_81ad4ce469b3_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黄石市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a032bc24b00b0c
原文节选
第三十二条（节选）　再生水不得用于饮用、游泳、洗浴、生活洗涤、食品生产等不适宜的情形。
直接禁止行为
-/
def check_81ad4ce469b3_32 : Rule := ⟨.direct, "再生水", "", "用于饮用、游泳、洗浴、生活洗涤、食品生产等不适宜的情形"⟩
theorem rule_81ad4ce469b3_32 (e : Evidence) :
    review check_81ad4ce469b3_32 e = .conflict ↔ conflictFacts check_81ad4ce469b3_32 e :=
  conflict_iff check_81ad4ce469b3_32 e
example : tests check_81ad4ce469b3_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第二十二条（节选）　任何单位和个人不得在树木、桩杆、楼道、围墙或者其他公共场所、公共设施张贴、涂写、喷涂、刻画小广告；
直接禁止行为
-/
def check_87aa5a181f3a_22 : Rule := ⟨.direct, "任何单位和个人", "", "在树木、桩杆、楼道、围墙或者其他公共场所、公共设施张贴、涂写、喷涂、刻画小广告"⟩
theorem rule_87aa5a181f3a_22 (e : Evidence) :
    review check_87aa5a181f3a_22 e = .conflict ↔ conflictFacts check_87aa5a181f3a_22 e :=
  conflict_iff check_87aa5a181f3a_22 e
example : tests check_87aa5a181f3a_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黄石市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032bd2672295d
原文节选
第三十四条（节选）　禁止在城市化管理区域内饲养鸡、鸭、鹅、兔、羊、猪、食用鸽等家禽家畜。
直接禁止行为
-/
def check_87aa5a181f3a_34 : Rule := ⟨.direct, "", "", "在城市化管理区域内饲养鸡、鸭、鹅、兔、羊、猪、食用鸽等家禽家畜"⟩
theorem rule_87aa5a181f3a_34 (e : Evidence) :
    review check_87aa5a181f3a_34 e = .conflict ↔ conflictFacts check_87aa5a181f3a_34 e :=
  conflict_iff check_87aa5a181f3a_34 e
example : tests check_87aa5a181f3a_34 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黄石市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0464666ca2374
原文节选
第三十五条（节选）　房屋安全责任人不得将危险房屋作为生产经营场所。
直接禁止行为
-/
def check_706422380809_35 : Rule := ⟨.direct, "房屋安全责任人", "", "将危险房屋作为生产经营场所"⟩
theorem rule_706422380809_35 (e : Evidence) :
    review check_706422380809_35 e = .conflict ↔ conflictFacts check_706422380809_35 e :=
  conflict_iff check_706422380809_35 e
example : tests check_706422380809_35 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黄石市既有住宅加装电梯条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cf7367fb813c0
原文节选
第二十三条（节选）　未委托使用管理单位的，该电梯不得投入使用。
直接禁止行为
-/
def check_5f2d3d3fe0f5_23 : Rule := ⟨.direct, "未委托使用管理单位的，该电梯", "", "投入使用"⟩
theorem rule_5f2d3d3fe0f5_23 (e : Evidence) :
    review check_5f2d3d3fe0f5_23 e = .conflict ↔ conflictFacts check_5f2d3d3fe0f5_23 e :=
  conflict_iff check_5f2d3d3fe0f5_23 e
example : tests check_5f2d3d3fe0f5_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《黄石市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e08f4abcc1da1
原文节选
第十一条（节选）　电动自行车废旧蓄电池按照固体废物依法处理，不得随意丢弃。
直接禁止行为
-/
def check_0f57e5f208ac_11 : Rule := ⟨.direct, "电动自行车废旧蓄电池按照固体废物依法处理，", "", "随意丢弃"⟩
theorem rule_0f57e5f208ac_11 (e : Evidence) :
    review check_0f57e5f208ac_11 e = .conflict ↔ conflictFacts check_0f57e5f208ac_11 e :=
  conflict_iff check_0f57e5f208ac_11 e
example : tests check_0f57e5f208ac_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
