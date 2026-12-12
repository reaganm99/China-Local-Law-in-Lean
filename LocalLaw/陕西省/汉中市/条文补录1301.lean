import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《汉中市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79fc1e7307ed
原文节选
第二十三条（节选）　禁止在重点管理区内设置犬只交易市场。
直接禁止行为
-/
def check_433b3eab09f7_23 : Rule := ⟨.direct, "", "", "在重点管理区内设置犬只交易市场"⟩
theorem rule_433b3eab09f7_23 (e : Evidence) :
    review check_433b3eab09f7_23 e = .conflict ↔ conflictFacts check_433b3eab09f7_23 e :=
  conflict_iff check_433b3eab09f7_23 e
example : tests check_433b3eab09f7_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汉中市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191925875743d89
原文节选
第六十八条（节选）　市政府规章不得设定行政许可和行政强制措施。
直接禁止行为
-/
def check_38e1a8e9af7a_68 : Rule := ⟨.direct, "市政府规章", "", "设定行政许可和行政强制措施"⟩
theorem rule_38e1a8e9af7a_68 (e : Evidence) :
    review check_38e1a8e9af7a_68 e = .conflict ↔ conflictFacts check_38e1a8e9af7a_68 e :=
  conflict_iff check_38e1a8e9af7a_68 e
example : tests check_38e1a8e9af7a_68 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第九条（节选）　本市严格控制污染大气产业的发展，禁止新建、改建、扩建严重污染大气的项目。
直接禁止行为
-/
def check_dec71b6852e1_9 : Rule := ⟨.direct, "本市严格控制污染大气产业的发展，", "", "新建、改建、扩建严重污染大气的项目"⟩
theorem rule_dec71b6852e1_9 (e : Evidence) :
    review check_dec71b6852e1_9 e = .conflict ↔ conflictFacts check_dec71b6852e1_9 e :=
  conflict_iff check_dec71b6852e1_9 e
example : tests check_dec71b6852e1_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第十七条（节选）　在禁燃区内，禁止销售、燃用高污染燃料；
直接禁止行为
-/
def check_dec71b6852e1_17 : Rule := ⟨.direct, "在禁燃区内，", "", "销售、燃用高污染燃料"⟩
theorem rule_dec71b6852e1_17 (e : Evidence) :
    review check_dec71b6852e1_17 e = .conflict ↔ conflictFacts check_dec71b6852e1_17 e :=
  conflict_iff check_dec71b6852e1_17 e
example : tests check_dec71b6852e1_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第三十六条（节选）　禁止在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质。
直接禁止行为
-/
def check_dec71b6852e1_36 : Rule := ⟨.direct, "", "", "在人口集中地区和其他依法需要特殊保护的区域焚烧沥青、油毡、橡胶、塑料、皮革、垃圾及其他产生有毒有害烟尘和恶臭气体的物质"⟩
theorem rule_dec71b6852e1_36 (e : Evidence) :
    review check_dec71b6852e1_36 e = .conflict ↔ conflictFacts check_dec71b6852e1_36 e :=
  conflict_iff check_dec71b6852e1_36 e
example : tests check_dec71b6852e1_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汉中市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fd681dec235be
原文节选
第三十七条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_dec71b6852e1_37 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_dec71b6852e1_37 (e : Evidence) :
    review check_dec71b6852e1_37 e = .conflict ↔ conflictFacts check_dec71b6852e1_37 e :=
  conflict_iff check_dec71b6852e1_37 e
example : tests check_dec71b6852e1_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汉中市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d9371018d7333eeb212bf
原文节选
第三十一条（节选）　禁止在未设置停车泊位的人行道区域停车。
直接禁止行为
-/
def check_81c89f070323_31 : Rule := ⟨.direct, "", "", "在未设置停车泊位的人行道区域停车"⟩
theorem rule_81c89f070323_31 (e : Evidence) :
    review check_81c89f070323_31 e = .conflict ↔ conflictFacts check_81c89f070323_31 e :=
  conflict_iff check_81c89f070323_31 e
example : tests check_81c89f070323_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第二十二条（节选）　禁止任何单位和个人在禁采区、禁采期进行河道采砂活动。
直接禁止行为
-/
def check_119ab8d99c60_22 : Rule := ⟨.direct, "", "", "任何单位和个人在禁采区、禁采期进行河道采砂活动"⟩
theorem rule_119ab8d99c60_22 (e : Evidence) :
    review check_119ab8d99c60_22 e = .conflict ↔ conflictFacts check_119ab8d99c60_22 e :=
  conflict_iff check_119ab8d99c60_22 e
example : tests check_119ab8d99c60_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汉中市汉江水质保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a021b8ca656057
原文节选
第三十一条（节选）　禁养区内不得建设畜禽养殖场、养殖小区。
直接禁止行为
-/
def check_119ab8d99c60_31 : Rule := ⟨.direct, "禁养区内", "", "建设畜禽养殖场、养殖小区"⟩
theorem rule_119ab8d99c60_31 (e : Evidence) :
    review check_119ab8d99c60_31 e = .conflict ↔ conflictFacts check_119ab8d99c60_31 e :=
  conflict_iff check_119ab8d99c60_31 e
example : tests check_119ab8d99c60_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《汉中市电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b14d4323b03
原文节选
第二十一条（节选）　禁止电动车进入载人电梯。
直接禁止行为
-/
def check_9a52990f049d_21 : Rule := ⟨.direct, "", "", "电动车进入载人电梯"⟩
theorem rule_9a52990f049d_21 (e : Evidence) :
    review check_9a52990f049d_21 e = .conflict ↔ conflictFacts check_9a52990f049d_21 e :=
  conflict_iff check_9a52990f049d_21 e
example : tests check_9a52990f049d_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
