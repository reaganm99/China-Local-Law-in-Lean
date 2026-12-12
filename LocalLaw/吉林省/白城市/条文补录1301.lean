import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《白城市乡村旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b4b7fc526e
原文节选
第十条（节选）　禁止将乡村旅游配套设施用地变相用于房地产开发。
直接禁止行为
-/
def check_35e5170346a1_10 : Rule := ⟨.direct, "", "", "将乡村旅游配套设施用地变相用于房地产开发"⟩
theorem rule_35e5170346a1_10 (e : Evidence) :
    review check_35e5170346a1_10 e = .conflict ↔ conflictFacts check_35e5170346a1_10 e :=
  conflict_iff check_35e5170346a1_10 e
example : tests check_35e5170346a1_10 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白城市农村道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d89b8f13252ed
原文节选
第二十条（节选）　达到报废标准的机动车不得上道路行驶。
直接禁止行为
-/
def check_909a72c6ec99_20 : Rule := ⟨.direct, "达到报废标准的机动车", "", "上道路行驶"⟩
theorem rule_909a72c6ec99_20 (e : Evidence) :
    review check_909a72c6ec99_20 e = .conflict ↔ conflictFacts check_909a72c6ec99_20 e :=
  conflict_iff check_909a72c6ec99_20 e
example : tests check_909a72c6ec99_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白城市城区养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01966a84616c652a
原文节选
第九条（节选）　城市建成区内不得饲养、繁殖、携带烈性犬和列入禁养犬名录中的大型犬。
直接禁止行为
-/
def check_811d9e33df94_9 : Rule := ⟨.direct, "城市建成区内", "", "饲养、繁殖、携带烈性犬和列入禁养犬名录中的大型犬"⟩
theorem rule_811d9e33df94_9 (e : Evidence) :
    review check_811d9e33df94_9 e = .conflict ↔ conflictFacts check_811d9e33df94_9 e :=
  conflict_iff check_811d9e33df94_9 e
example : tests check_811d9e33df94_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白城市城四家子城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017e9e8967d207c9
原文节选
第十八条（节选）　城址建设控制地带内进行建设工程，不得破坏城址的历史风貌。
直接禁止行为
-/
def check_ad708deb756c_18 : Rule := ⟨.direct, "城址建设控制地带内进行建设工程，", "", "破坏城址的历史风貌"⟩
theorem rule_ad708deb756c_18 (e : Evidence) :
    review check_ad708deb756c_18 e = .conflict ↔ conflictFacts check_ad708deb756c_18 e :=
  conflict_iff check_ad708deb756c_18 e
example : tests check_ad708deb756c_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白城市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017e9e7ff0b8068f
原文节选
第三十六条（节选）　拖移和存放车辆不得收取任何费用。
直接禁止行为
-/
def check_3bc1c66bd82d_36 : Rule := ⟨.direct, "拖移和存放车辆", "", "收取任何费用"⟩
theorem rule_3bc1c66bd82d_36 (e : Evidence) :
    review check_3bc1c66bd82d_36 e = .conflict ↔ conflictFacts check_3bc1c66bd82d_36 e :=
  conflict_iff check_3bc1c66bd82d_36 e
example : tests check_3bc1c66bd82d_36 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白城市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d89be2e4b14f4
原文节选
第十一条（节选）　配套建设的养老服务设施，不得擅自转让、抵押、占用或者挪作他用。
擅自行为限制
-/
def check_9cdedb8abc3d_11 : Rule := ⟨.unilateral, "配套建设的养老服务设施，", "擅自", "转让、抵押、占用或者挪作他用"⟩
theorem rule_9cdedb8abc3d_11 (e : Evidence) :
    review check_9cdedb8abc3d_11 e = .conflict ↔ conflictFacts check_9cdedb8abc3d_11 e :=
  conflict_iff check_9cdedb8abc3d_11 e
example : tests check_9cdedb8abc3d_11 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a175dd22b4527b
原文节选
第二十一条（节选）　建筑工程、拆迁工程、市政工程等施工现场，不得泥浆撒漏、污水外流。
直接禁止行为
-/
def check_0a0afbdea6a5_21 : Rule := ⟨.direct, "建筑工程、拆迁工程、市政工程等施工现场，", "", "泥浆撒漏、污水外流"⟩
theorem rule_0a0afbdea6a5_21 (e : Evidence) :
    review check_0a0afbdea6a5_21 e = .conflict ↔ conflictFacts check_0a0afbdea6a5_21 e :=
  conflict_iff check_0a0afbdea6a5_21 e
example : tests check_0a0afbdea6a5_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《白城市市政设施保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c6b1c48d4059b
原文节选
第三十二条（节选）　禁止擅自在城市排水设施上接设管道、挖掘排水设施。
擅自行为限制
-/
def check_6e6f0c4a01d3_32 : Rule := ⟨.unilateral, "", "擅自", "在城市排水设施上接设管道、挖掘排水设施"⟩
theorem rule_6e6f0c4a01d3_32 (e : Evidence) :
    review check_6e6f0c4a01d3_32 e = .conflict ↔ conflictFacts check_6e6f0c4a01d3_32 e :=
  conflict_iff check_6e6f0c4a01d3_32 e
example : tests check_6e6f0c4a01d3_32 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
