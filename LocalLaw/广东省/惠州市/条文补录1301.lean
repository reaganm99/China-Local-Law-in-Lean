import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文节选
第十条（节选）　养犬人不得遗弃犬只。
直接禁止行为
-/
def check_88a671645e71_10 : Rule := ⟨.direct, "养犬人", "", "遗弃犬只"⟩
theorem rule_88a671645e71_10 (e : Evidence) :
    review check_88a671645e71_10 e = .conflict ↔ conflictFacts check_88a671645e71_10 e :=
  conflict_iff check_88a671645e71_10 e
example : tests check_88a671645e71_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《惠州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f4d26dbcd0863
原文节选
第十五条（节选）　重点管理区内禁止饲养烈性犬。
直接禁止行为
-/
def check_88a671645e71_15 : Rule := ⟨.direct, "重点管理区内", "", "饲养烈性犬"⟩
theorem rule_88a671645e71_15 (e : Evidence) :
    review check_88a671645e71_15 e = .conflict ↔ conflictFacts check_88a671645e71_15 e :=
  conflict_iff check_88a671645e71_15 e
example : tests check_88a671645e71_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《惠州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b1de3f45fe6
原文节选
第十八条（节选）　拒不改正的，车辆不得上道路行驶。
直接禁止行为
-/
def check_48f6f62d7d98_18 : Rule := ⟨.direct, "拒不改正的，车辆", "", "上道路行驶"⟩
theorem rule_48f6f62d7d98_18 (e : Evidence) :
    review check_48f6f62d7d98_18 e = .conflict ↔ conflictFacts check_48f6f62d7d98_18 e :=
  conflict_iff check_48f6f62d7d98_18 e
example : tests check_48f6f62d7d98_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《惠州市暴雨灾害预警与响应条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde35db575fe0
原文节选
第十三条（节选）　其他组织和个人不得向社会发布暴雨预警信号。
直接禁止行为
-/
def check_827649f3ef20_13 : Rule := ⟨.direct, "其他组织和个人", "", "向社会发布暴雨预警信号"⟩
theorem rule_827649f3ef20_13 (e : Evidence) :
    review check_827649f3ef20_13 e = .conflict ↔ conflictFacts check_827649f3ef20_13 e :=
  conflict_iff check_827649f3ef20_13 e
example : tests check_827649f3ef20_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《惠州市罗浮山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01633d3d7fb542b1
原文节选
第三十一条（节选）　在罗浮山风景名胜区内从事经营活动的单位和个人，不得有虚假宣传、哄抬物价、欺诈或者强迫消费等侵害游客合法权益的行为。
直接禁止行为
-/
def check_2f0eb137315d_31 : Rule := ⟨.direct, "在罗浮山风景名胜区内从事经营活动的单位和个人，", "", "有虚假宣传、哄抬物价、欺诈或者强迫消费等侵害游客合法权益的行为"⟩
theorem rule_2f0eb137315d_31 (e : Evidence) :
    review check_2f0eb137315d_31 e = .conflict ↔ conflictFacts check_2f0eb137315d_31 e :=
  conflict_iff check_2f0eb137315d_31 e
example : tests check_2f0eb137315d_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《惠州市西枝江水系水质保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b18305163e8
原文节选
第十八条（节选）　西枝江流域依法划定的饮用水水源准保护区内禁止新建、扩建高尔夫球场、煤场、灰场、垃圾填埋场、废物回收（加工）场、有毒有害物品仓库和堆栈等对水体污染严重的建设项目；
直接禁止行为
-/
def check_0faa1de155e8_18 : Rule := ⟨.direct, "西枝江流域依法划定的饮用水水源准保护区内", "", "新建、扩建高尔夫球场、煤场、灰场、垃圾填埋场、废物回收（加工）场、有毒有害物品仓库和堆栈等对水体污染严重的建设项目"⟩
theorem rule_0faa1de155e8_18 (e : Evidence) :
    review check_0faa1de155e8_18 e = .conflict ↔ conflictFacts check_0faa1de155e8_18 e :=
  conflict_iff check_0faa1de155e8_18 e
example : tests check_0faa1de155e8_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《惠州西湖风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174206c1bc46e2a
原文节选
第十九条（节选）　禁止在风景名胜区内使用高音广播喇叭。
直接禁止行为
-/
def check_ac2da1bd71ad_19 : Rule := ⟨.direct, "", "", "在风景名胜区内使用高音广播喇叭"⟩
theorem rule_ac2da1bd71ad_19 (e : Evidence) :
    review check_ac2da1bd71ad_19 e = .conflict ↔ conflictFacts check_ac2da1bd71ad_19 e :=
  conflict_iff check_ac2da1bd71ad_19 e
example : tests check_ac2da1bd71ad_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
