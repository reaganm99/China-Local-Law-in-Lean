import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《开封市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f4455d5d87694
原文节选
第十七条（节选）　依法办理的政务服务事项，不得增设办理条件和环节。
直接禁止行为
-/
def check_d65569935e14_17 : Rule := ⟨.direct, "依法办理的政务服务事项，", "", "增设办理条件和环节"⟩
theorem rule_d65569935e14_17 (e : Evidence) :
    review check_d65569935e14_17 e = .conflict ↔ conflictFacts check_d65569935e14_17 e :=
  conflict_iff check_d65569935e14_17 e
example : tests check_d65569935e14_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第十一条（节选）　主次干道临街建筑物屋顶、沿街立面敞开式走廊、未封闭阳台及窗外不得晾晒、吊挂和堆放物品。
直接禁止行为
-/
def check_9c5f62fb3172_11 : Rule := ⟨.direct, "主次干道临街建筑物屋顶、沿街立面敞开式走廊、未封闭阳台及窗外", "", "晾晒、吊挂和堆放物品"⟩
theorem rule_9c5f62fb3172_11 (e : Evidence) :
    review check_9c5f62fb3172_11 e = .conflict ↔ conflictFacts check_9c5f62fb3172_11 e :=
  conflict_iff check_9c5f62fb3172_11 e
example : tests check_9c5f62fb3172_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第十三条（节选）　禁止占压城市道路私接道路斜坡等构筑物。
直接禁止行为
-/
def check_9c5f62fb3172_13 : Rule := ⟨.direct, "", "", "占压城市道路私接道路斜坡等构筑物"⟩
theorem rule_9c5f62fb3172_13 (e : Evidence) :
    review check_9c5f62fb3172_13 e = .conflict ↔ conflictFacts check_9c5f62fb3172_13 e :=
  conflict_iff check_9c5f62fb3172_13 e
example : tests check_9c5f62fb3172_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第十八条（节选）　禁止在城市道路、桥梁、护栏、路牌、电线杆、路灯杆等设施或者树木上晾晒、吊挂物品、乱拉线缆。
直接禁止行为
-/
def check_9c5f62fb3172_18 : Rule := ⟨.direct, "", "", "在城市道路、桥梁、护栏、路牌、电线杆、路灯杆等设施或者树木上晾晒、吊挂物品、乱拉线缆"⟩
theorem rule_9c5f62fb3172_18 (e : Evidence) :
    review check_9c5f62fb3172_18 e = .conflict ↔ conflictFacts check_9c5f62fb3172_18 e :=
  conflict_iff check_9c5f62fb3172_18 e
example : tests check_9c5f62fb3172_18 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第二十七条（节选）　禁止擅自关闭、闲置或者拆除环境卫生设施。
擅自行为限制
-/
def check_9c5f62fb3172_27 : Rule := ⟨.unilateral, "", "擅自", "关闭、闲置或者拆除环境卫生设施"⟩
theorem rule_9c5f62fb3172_27 (e : Evidence) :
    review check_9c5f62fb3172_27 e = .conflict ↔ conflictFacts check_9c5f62fb3172_27 e :=
  conflict_iff check_9c5f62fb3172_27 e
example : tests check_9c5f62fb3172_27 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《开封市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080880aa91dff
原文节选
第三十一条（节选）　禁止随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧城市生活垃圾。
直接禁止行为
-/
def check_9c5f62fb3172_31 : Rule := ⟨.direct, "", "", "随意倾倒、堆放、丢弃、抛撒、遗撒或者焚烧城市生活垃圾"⟩
theorem rule_9c5f62fb3172_31 (e : Evidence) :
    review check_9c5f62fb3172_31 e = .conflict ↔ conflictFacts check_9c5f62fb3172_31 e :=
  conflict_iff check_9c5f62fb3172_31 e
example : tests check_9c5f62fb3172_31 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第十六条（节选）　在城市饮用水水源保护区内，禁止设置排污口。
直接禁止行为
-/
def check_bf13622f74fc_16 : Rule := ⟨.direct, "在城市饮用水水源保护区内，", "", "设置排污口"⟩
theorem rule_bf13622f74fc_16 (e : Evidence) :
    review check_bf13622f74fc_16 e = .conflict ↔ conflictFacts check_bf13622f74fc_16 e :=
  conflict_iff check_bf13622f74fc_16 e
example : tests check_bf13622f74fc_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《开封市城市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08086bb637365
原文节选
第二十四条（节选）　禁止盗窃、损毁与城市饮用水水源保护相关的设施。
直接禁止行为
-/
def check_bf13622f74fc_24 : Rule := ⟨.direct, "", "", "盗窃、损毁与城市饮用水水源保护相关的设施"⟩
theorem rule_bf13622f74fc_24 (e : Evidence) :
    review check_bf13622f74fc_24 e = .conflict ↔ conflictFacts check_bf13622f74fc_24 e :=
  conflict_iff check_bf13622f74fc_24 e
example : tests check_bf13622f74fc_24 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《开封市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087307b1df5
原文节选
第十九条（节选）　城乡建设和发展不得占用河湖滩地。
直接禁止行为
-/
def check_f8defeea56dd_19 : Rule := ⟨.direct, "城乡建设和发展", "", "占用河湖滩地"⟩
theorem rule_f8defeea56dd_19 (e : Evidence) :
    review check_f8defeea56dd_19 e = .conflict ↔ conflictFacts check_f8defeea56dd_19 e :=
  conflict_iff check_f8defeea56dd_19 e
example : tests check_f8defeea56dd_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《开封市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08087a4e71dfe
原文节选
第二十三条（节选）　沿河城镇、村庄的建设和发展不得占用河道滩地；
直接禁止行为
-/
def check_f66a9407ccef_23 : Rule := ⟨.direct, "沿河城镇、村庄的建设和发展", "", "占用河道滩地"⟩
theorem rule_f66a9407ccef_23 (e : Evidence) :
    review check_f66a9407ccef_23 e = .conflict ↔ conflictFacts check_f66a9407ccef_23 e :=
  conflict_iff check_f66a9407ccef_23 e
example : tests check_f66a9407ccef_23 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
