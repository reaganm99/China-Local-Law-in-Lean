import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《拉萨市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a79975c1054a
原文节选
第十五条（节选）　禁止围标、串标、陪标、私下定标；
直接禁止行为
-/
def check_d487ee24f5d7_15 : Rule := ⟨.direct, "", "", "围标、串标、陪标、私下定标"⟩
theorem rule_d487ee24f5d7_15 (e : Evidence) :
    review check_d487ee24f5d7_15 e = .conflict ↔ conflictFacts check_d487ee24f5d7_15 e :=
  conflict_iff check_d487ee24f5d7_15 e
example : tests check_d487ee24f5d7_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市全域旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301977cc3900061e4
原文节选
第四十九条（节选）　禁止擅自占用车站、广场、道路、停车场等公共区域向旅游者提供信息咨询、介绍旅游项目等服务和推销商品。
擅自行为限制
-/
def check_f15b0f499e32_49 : Rule := ⟨.unilateral, "", "擅自", "占用车站、广场、道路、停车场等公共区域向旅游者提供信息咨询、介绍旅游项目等服务和推销商品"⟩
theorem rule_f15b0f499e32_49 (e : Evidence) :
    review check_f15b0f499e32_49 e = .conflict ↔ conflictFacts check_f15b0f499e32_49 e :=
  conflict_iff check_f15b0f499e32_49 e
example : tests check_f15b0f499e32_49 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeacde241570
原文节选
第十四条（节选）　本市行政区域内禁止单位饲养犬只。
直接禁止行为
-/
def check_d62ee5de5ed7_14 : Rule := ⟨.direct, "本市行政区域内", "", "单位饲养犬只"⟩
theorem rule_d62ee5de5ed7_14 (e : Evidence) :
    review check_d62ee5de5ed7_14 e = .conflict ↔ conflictFacts check_d62ee5de5ed7_14 e :=
  conflict_iff check_d62ee5de5ed7_14 e
example : tests check_d62ee5de5ed7_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市南北山绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181669d2401816a967b3d1717
原文节选
第十五条（节选）　南北山绿化规划区域内不得新建、改建、扩建影响景观、破坏生态、妨碍游览等与绿化无关的设施和项目。
直接禁止行为
-/
def check_3a6084630615_15 : Rule := ⟨.direct, "南北山绿化规划区域内", "", "新建、改建、扩建影响景观、破坏生态、妨碍游览等与绿化无关的设施和项目"⟩
theorem rule_3a6084630615_15 (e : Evidence) :
    review check_3a6084630615_15 e = .conflict ↔ conflictFacts check_3a6084630615_15 e :=
  conflict_iff check_3a6084630615_15 e
example : tests check_3a6084630615_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01977c1d706a67b1
原文节选
第三十七条（节选）　乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业建设以及农村村民住宅建设，不得占用农用地；
直接禁止行为
-/
def check_e7117aa80d4e_37 : Rule := ⟨.direct, "乡、村庄规划区内进行乡镇企业、乡村公共设施、公益事业建设以及农村村民住宅建设，", "", "占用农用地"⟩
theorem rule_e7117aa80d4e_37 (e : Evidence) :
    review check_e7117aa80d4e_37 e = .conflict ↔ conflictFacts check_e7117aa80d4e_37 e :=
  conflict_iff check_e7117aa80d4e_37 e
example : tests check_e7117aa80d4e_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第二十二条（节选）　禁止随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾。
直接禁止行为
-/
def check_4cba56d63f79_22 : Rule := ⟨.direct, "", "", "随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧生活垃圾"⟩
theorem rule_4cba56d63f79_22 (e : Evidence) :
    review check_4cba56d63f79_22 e = .conflict ↔ conflictFacts check_4cba56d63f79_22 e :=
  conflict_iff check_4cba56d63f79_22 e
example : tests check_4cba56d63f79_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d869d6986021b
原文节选
第二十六条（节选）　禁止在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传。
直接禁止行为
-/
def check_4cba56d63f79_26 : Rule := ⟨.direct, "", "", "在商业经营活动中使用高音广播喇叭或者采用其他持续反复发出高噪声的方法进行广告宣传"⟩
theorem rule_4cba56d63f79_26 (e : Evidence) :
    review check_4cba56d63f79_26 e = .conflict ↔ conflictFacts check_4cba56d63f79_26 e :=
  conflict_iff check_4cba56d63f79_26 e
example : tests check_4cba56d63f79_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第五条（节选）　任何人不得利用宗教活动发动、组织危害国家统一、破坏民族团结和社会安定的集会、游行、示威。
直接禁止行为
-/
def check_4ea976024e74_5 : Rule := ⟨.direct, "任何人", "", "利用宗教活动发动、组织危害国家统一、破坏民族团结和社会安定的集会、游行、示威"⟩
theorem rule_4ea976024e74_5 (e : Evidence) :
    review check_4ea976024e74_5 e = .conflict ↔ conflictFacts check_4ea976024e74_5 e :=
  conflict_iff check_4ea976024e74_5 e
example : tests check_4ea976024e74_5 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201bee76d2e7e
原文节选
第十五条（节选）　居住地不在本市城区的公民，不得在本市城区发动、组织、参加本市城区公民的集会、游行、示威。
直接禁止行为
-/
def check_4ea976024e74_15 : Rule := ⟨.direct, "居住地不在本市城区的公民，", "", "在本市城区发动、组织、参加本市城区公民的集会、游行、示威"⟩
theorem rule_4ea976024e74_15 (e : Evidence) :
    review check_4ea976024e74_15 e = .conflict ↔ conflictFacts check_4ea976024e74_15 e :=
  conflict_iff check_4ea976024e74_15 e
example : tests check_4ea976024e74_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第二十四条（节选）　禁止在城市道路及其它公共场所的护栏、电线杆、树木、绿篱等处晾晒衣物、吊挂物品。
直接禁止行为
-/
def check_bd5b83cfad63_24 : Rule := ⟨.direct, "", "", "在城市道路及其它公共场所的护栏、电线杆、树木、绿篱等处晾晒衣物、吊挂物品"⟩
theorem rule_bd5b83cfad63_24 (e : Evidence) :
    review check_bd5b83cfad63_24 e = .conflict ↔ conflictFacts check_bd5b83cfad63_24 e :=
  conflict_iff check_bd5b83cfad63_24 e
example : tests check_bd5b83cfad63_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第二十五条（节选）　未经有关部门批准不得挖掘城市道路。
须事先取得批准
-/
def check_bd5b83cfad63_25 : Rule := ⟨.prior .approval, "未经有关部门批准", "未经有关部门批准", "挖掘城市道路"⟩
theorem rule_bd5b83cfad63_25 (e : Evidence) :
    review check_bd5b83cfad63_25 e = .conflict ↔ conflictFacts check_bd5b83cfad63_25 e :=
  conflict_iff check_bd5b83cfad63_25 e
example : tests check_bd5b83cfad63_25 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019657bdba8a5808
原文节选
第三十七条（节选）　不得占用道路、绿地等公共场所从事车辆清洗等业务。
直接禁止行为
-/
def check_bd5b83cfad63_37 : Rule := ⟨.direct, "", "", "占用道路、绿地等公共场所从事车辆清洗等业务"⟩
theorem rule_bd5b83cfad63_37 (e : Evidence) :
    review check_bd5b83cfad63_37 e = .conflict ↔ conflictFacts check_bd5b83cfad63_37 e :=
  conflict_iff check_bd5b83cfad63_37 e
example : tests check_bd5b83cfad63_37 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
原文节选
第九条（节选）　禁止任何人进入自然保护区的核心区。
直接禁止行为
-/
def check_debea8418514_9 : Rule := ⟨.direct, "", "", "任何人进入自然保护区的核心区"⟩
theorem rule_debea8418514_9 (e : Evidence) :
    review check_debea8418514_9 e = .conflict ↔ conflictFacts check_debea8418514_9 e :=
  conflict_iff check_debea8418514_9 e
example : tests check_debea8418514_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市拉鲁湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171f78a1f1a23a2
原文节选
第十条（节选）　禁止在自然保护区的缓冲区开展旅游和生产经营活动。
直接禁止行为
-/
def check_debea8418514_10 : Rule := ⟨.direct, "", "", "在自然保护区的缓冲区开展旅游和生产经营活动"⟩
theorem rule_debea8418514_10 (e : Evidence) :
    review check_debea8418514_10 e = .conflict ↔ conflictFacts check_debea8418514_10 e :=
  conflict_iff check_debea8418514_10 e
example : tests check_debea8418514_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017201a887112dc3
原文节选
第二十八条（节选）　禁止在村庄主要街道设置影响消防车辆通行的限高架、石墩等障碍物。
直接禁止行为
-/
def check_b75d8a82e50c_28 : Rule := ⟨.direct, "", "", "在村庄主要街道设置影响消防车辆通行的限高架、石墩等障碍物"⟩
theorem rule_b75d8a82e50c_28 (e : Evidence) :
    review check_b75d8a82e50c_28 e = .conflict ↔ conflictFacts check_b75d8a82e50c_28 e :=
  conflict_iff check_b75d8a82e50c_28 e
example : tests check_b75d8a82e50c_28 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第十四条（节选）　从严控制取水总量，不得擅自扩大地下水的开采。
擅自行为限制
-/
def check_d3f1b09438f5_14 : Rule := ⟨.unilateral, "从严控制取水总量，", "擅自", "扩大地下水的开采"⟩
theorem rule_d3f1b09438f5_14 (e : Evidence) :
    review check_d3f1b09438f5_14 e = .conflict ↔ conflictFacts check_d3f1b09438f5_14 e :=
  conflict_iff check_d3f1b09438f5_14 e
example : tests check_d3f1b09438f5_14 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市水资源条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019657baeac76cf0
原文节选
第十八条（节选）　禁止在饮用水水源保护区内设置排污口。
直接禁止行为
-/
def check_d3f1b09438f5_18 : Rule := ⟨.direct, "", "", "在饮用水水源保护区内设置排污口"⟩
theorem rule_d3f1b09438f5_18 (e : Evidence) :
    review check_d3f1b09438f5_18 e = .conflict ↔ conflictFacts check_d3f1b09438f5_18 e :=
  conflict_iff check_d3f1b09438f5_18 e
example : tests check_d3f1b09438f5_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市爱国卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bed196a812ba
原文节选
第二十四条（节选）　禁止向未成年人销售烟草制品（含电子烟）。
直接禁止行为
-/
def check_89b5bd1e1f8d_24 : Rule := ⟨.direct, "", "", "向未成年人销售烟草制品（含电子烟）"⟩
theorem rule_89b5bd1e1f8d_24 (e : Evidence) :
    review check_89b5bd1e1f8d_24 e = .conflict ↔ conflictFacts check_89b5bd1e1f8d_24 e :=
  conflict_iff check_89b5bd1e1f8d_24 e
example : tests check_89b5bd1e1f8d_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第二十七条（节选）　禁止盗伐、滥伐林木。
直接禁止行为
-/
def check_e4e2300e5ea0_27 : Rule := ⟨.direct, "", "", "盗伐、滥伐林木"⟩
theorem rule_e4e2300e5ea0_27 (e : Evidence) :
    review check_e4e2300e5ea0_27 e = .conflict ↔ conflictFacts check_e4e2300e5ea0_27 e :=
  conflict_iff check_e4e2300e5ea0_27 e
example : tests check_e4e2300e5ea0_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第三十三条（节选）　修剪不得采取截除树木主干、去除树冠等方式影响树木正常生长。
直接禁止行为
-/
def check_e4e2300e5ea0_33 : Rule := ⟨.direct, "修剪", "", "采取截除树木主干、去除树冠等方式影响树木正常生长"⟩
theorem rule_e4e2300e5ea0_33 (e : Evidence) :
    review check_e4e2300e5ea0_33 e = .conflict ↔ conflictFacts check_e4e2300e5ea0_33 e :=
  conflict_iff check_e4e2300e5ea0_33 e
example : tests check_e4e2300e5ea0_33 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
