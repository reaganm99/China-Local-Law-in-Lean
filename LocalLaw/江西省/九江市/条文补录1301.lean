import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《九江市城市居住区配套设施管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d170a71018d207b1ff12118
原文节选
第十二条（节选）　不得安排在地下层、半地下层和夹层。
直接禁止行为
-/
def check_dc5044daa8a9_12 : Rule := ⟨.direct, "", "", "安排在地下层、半地下层和夹层"⟩
theorem rule_dc5044daa8a9_12 (e : Evidence) :
    review check_dc5044daa8a9_12 e = .conflict ↔ conflictFacts check_dc5044daa8a9_12 e :=
  conflict_iff check_dc5044daa8a9_12 e
example : tests check_dc5044daa8a9_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第二十三条（节选）　禁止在市区人行天桥、立交桥、高架桥、道路、广场、学校周边等公共场所派发印刷品广告。
直接禁止行为
-/
def check_61f000019b6e_23 : Rule := ⟨.direct, "", "", "在市区人行天桥、立交桥、高架桥、道路、广场、学校周边等公共场所派发印刷品广告"⟩
theorem rule_61f000019b6e_23 (e : Evidence) :
    review check_61f000019b6e_23 e = .conflict ↔ conflictFacts check_61f000019b6e_23 e :=
  conflict_iff check_61f000019b6e_23 e
example : tests check_61f000019b6e_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第四十条（节选）　禁止在城区河湖水域及滨岸违法建设建筑物、构筑物或者使用杆、柱、网、箱等阻断、隔离河湖水域水面。
直接禁止行为
-/
def check_61f000019b6e_40 : Rule := ⟨.direct, "", "", "在城区河湖水域及滨岸违法建设建筑物、构筑物或者使用杆、柱、网、箱等阻断、隔离河湖水域水面"⟩
theorem rule_61f000019b6e_40 (e : Evidence) :
    review check_61f000019b6e_40 e = .conflict ↔ conflictFacts check_61f000019b6e_40 e :=
  conflict_iff check_61f000019b6e_40 e
example : tests check_61f000019b6e_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第十二条（节选）　禁止向城市湖泊水体排放或者倾倒油类、酸液、碱液、剧毒废液、可溶性剧毒废渣。
直接禁止行为
-/
def check_a29c84314523_12 : Rule := ⟨.direct, "", "", "向城市湖泊水体排放或者倾倒油类、酸液、碱液、剧毒废液、可溶性剧毒废渣"⟩
theorem rule_a29c84314523_12 (e : Evidence) :
    review check_a29c84314523_12 e = .conflict ↔ conflictFacts check_a29c84314523_12 e :=
  conflict_iff check_a29c84314523_12 e
example : tests check_a29c84314523_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第十九条（节选）　城市湖泊管理保护范围内禁止建设畜禽养殖场、养殖小区和开设屠宰厂。
直接禁止行为
-/
def check_a29c84314523_19 : Rule := ⟨.direct, "城市湖泊管理保护范围内", "", "建设畜禽养殖场、养殖小区和开设屠宰厂"⟩
theorem rule_a29c84314523_19 (e : Evidence) :
    review check_a29c84314523_19 e = .conflict ↔ conflictFacts check_a29c84314523_19 e :=
  conflict_iff check_a29c84314523_19 e
example : tests check_a29c84314523_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第二十条（节选）　在城市湖泊流域范围内禁止建设不符合国家产业政策、严重污染水环境的生产项目。
直接禁止行为
-/
def check_a29c84314523_20 : Rule := ⟨.direct, "在城市湖泊流域范围内", "", "建设不符合国家产业政策、严重污染水环境的生产项目"⟩
theorem rule_a29c84314523_20 (e : Evidence) :
    review check_a29c84314523_20 e = .conflict ↔ conflictFacts check_a29c84314523_20 e :=
  conflict_iff check_a29c84314523_20 e
example : tests check_a29c84314523_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第二十二条（节选）　禁止通过私设暗管等逃避监管的方式排放污水。
直接禁止行为
-/
def check_a29c84314523_22 : Rule := ⟨.direct, "", "", "通过私设暗管等逃避监管的方式排放污水"⟩
theorem rule_a29c84314523_22 (e : Evidence) :
    review check_a29c84314523_22 e = .conflict ↔ conflictFacts check_a29c84314523_22 e :=
  conflict_iff check_a29c84314523_22 e
example : tests check_a29c84314523_22 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第十七条（节选）　禁止通过安装地锁、摆放路障等形式将停车泊位据为己用；
直接禁止行为
-/
def check_b8255bb92e67_17 : Rule := ⟨.direct, "", "", "通过安装地锁、摆放路障等形式将停车泊位据为己用"⟩
theorem rule_b8255bb92e67_17 (e : Evidence) :
    review check_b8255bb92e67_17 e = .conflict ↔ conflictFacts check_b8255bb92e67_17 e :=
  conflict_iff check_b8255bb92e67_17 e
example : tests check_b8255bb92e67_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第三十二条（节选）　其他车辆不得占用巡游出租车停靠点。
直接禁止行为
-/
def check_b8255bb92e67_32 : Rule := ⟨.direct, "其他车辆", "", "占用巡游出租车停靠点"⟩
theorem rule_b8255bb92e67_32 (e : Evidence) :
    review check_b8255bb92e67_32 e = .conflict ↔ conflictFacts check_b8255bb92e67_32 e :=
  conflict_iff check_b8255bb92e67_32 e
example : tests check_b8255bb92e67_32 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第四十条（节选）　机动车未停稳或者停车等待信号时不得上下车。
直接禁止行为
-/
def check_b8255bb92e67_40 : Rule := ⟨.direct, "机动车未停稳或者停车等待信号时", "", "上下车"⟩
theorem rule_b8255bb92e67_40 (e : Evidence) :
    review check_b8255bb92e67_40 e = .conflict ↔ conflictFacts check_b8255bb92e67_40 e :=
  conflict_iff check_b8255bb92e67_40 e
example : tests check_b8255bb92e67_40 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
