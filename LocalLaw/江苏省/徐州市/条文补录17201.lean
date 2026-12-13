import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《徐州市建筑装饰装修条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b73205ba878ce
原文节选
第十三条（节选）　从事建筑装饰装修活动，应当加强对易燃材料、物品使用的安全管理，防止或者减少粉尘、有害气体、固体废弃物、污水、噪声、振动、施工照明等对环境造成污染。
明确要求的主语或事项与履行记录
-/
def check_b363c780c26b_13 : Rule :=
  ⟨"从事建筑装饰装修活动，", .subject, "应当加强对易燃材料、物品使用的安全管理，防止或者减少粉尘、有害气体、固体废弃物、污水、噪声、振动、施工照明等对环境造成污染"⟩
theorem rule_b363c780c26b_13 (e : Evidence) :
    review check_b363c780c26b_13 e = .supports ↔ e.scope check_b363c780c26b_13.lead = .yes ∧
      e.subject check_b363c780c26b_13.lead = .yes ∧ frameMatches check_b363c780c26b_13 e = .yes ∧ e.excepted = .no ∧
      found check_b363c780c26b_13 e true = true ∧ found check_b363c780c26b_13 e false = false :=
  support_iff check_b363c780c26b_13 e
example : tests check_b363c780c26b_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《徐州市无偿献血条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017efc5889bd7a60
原文节选
第二十八条（节选）　给献血者健康造成损害的，应当依法赔偿，对直接负责的主管人员和其他直接责任人员依法给予处分；
明确要求的前件与履行记录
-/
def check_5990905d99be_28 : Rule :=
  ⟨"给献血者健康造成损害的，", .condition, "应当依法赔偿，对直接负责的主管人员和其他直接责任人员依法给予处分"⟩
theorem rule_5990905d99be_28 (e : Evidence) :
    review check_5990905d99be_28 e = .supports ↔ e.scope check_5990905d99be_28.lead = .yes ∧
      e.subject check_5990905d99be_28.lead = .yes ∧ frameMatches check_5990905d99be_28 e = .yes ∧ e.excepted = .no ∧
      found check_5990905d99be_28 e true = true ∧ found check_5990905d99be_28 e false = false :=
  support_iff check_5990905d99be_28 e
example : tests check_5990905d99be_28 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第十六条（节选）　公安、交通运输、气象、供水等部门和单位应当根据火灾扑救和应急救援的需要，与消防救援机构建立信息资料共享机制，实时提供相关信息资料。
明确要求的主语或事项与履行记录
-/
def check_352ab8a51149_16 : Rule :=
  ⟨"公安、交通运输、气象、供水等部门和单位", .subject, "应当根据火灾扑救和应急救援的需要，与消防救援机构建立信息资料共享机制，实时提供相关信息资料"⟩
theorem rule_352ab8a51149_16 (e : Evidence) :
    review check_352ab8a51149_16 e = .supports ↔ e.scope check_352ab8a51149_16.lead = .yes ∧
      e.subject check_352ab8a51149_16.lead = .yes ∧ frameMatches check_352ab8a51149_16 e = .yes ∧ e.excepted = .no ∧
      found check_352ab8a51149_16 e true = true ∧ found check_352ab8a51149_16 e false = false :=
  support_iff check_352ab8a51149_16 e
example : tests check_352ab8a51149_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《徐州市消防救援条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b7285ec706920
原文节选
第十七条（节选）　生产、经营、储存易燃易爆危险品的单位专用资料箱和电子数据档案还应当包含原材料、半成品、成品特性等内容。
明确要求的主语或事项与履行记录
-/
def check_352ab8a51149_17 : Rule :=
  ⟨"生产、经营、储存易燃易爆危险品的单位专用资料箱和电子数据档案还", .subject, "应当包含原材料、半成品、成品特性等内容"⟩
theorem rule_352ab8a51149_17 (e : Evidence) :
    review check_352ab8a51149_17 e = .supports ↔ e.scope check_352ab8a51149_17.lead = .yes ∧
      e.subject check_352ab8a51149_17.lead = .yes ∧ frameMatches check_352ab8a51149_17 e = .yes ∧ e.excepted = .no ∧
      found check_352ab8a51149_17 e true = true ∧ found check_352ab8a51149_17 e false = false :=
  support_iff check_352ab8a51149_17 e
example : tests check_352ab8a51149_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
