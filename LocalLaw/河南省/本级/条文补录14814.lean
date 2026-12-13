import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《河南省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc92fc7ebc
原文节选
第二十二条（节选）　新建、改建、扩建加油站和储油库项目，应当对地下油罐设施进行防渗处理，防止土壤污染。
主语或事项与履行记录
-/
def check_e299141fd178_22 : Rule :=
  ⟨"新建、改建、扩建加油站和储油库项目，", .subject, "应当对地下油罐设施进行防渗处理，防止土壤污染"⟩
theorem rule_e299141fd178_22 (e : Evidence) :
    review check_e299141fd178_22 e = .supports ↔ e.scope check_e299141fd178_22.lead = .yes ∧
      e.subject check_e299141fd178_22.lead = .yes ∧ frameMatches check_e299141fd178_22 e = .yes ∧ e.excepted = .no ∧
      found check_e299141fd178_22 e true = true ∧ found check_e299141fd178_22 e false = false :=
  support_iff check_e299141fd178_22 e
example : tests check_e299141fd178_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第五条（节选）　地方铁路运输企业，必须坚持社会主义经营方向和为人民服务的宗旨，按市场经济规律办事，努力改善经营管理，不断提高运输服务质量。
主语或事项与履行记录
-/
def check_0a94fb1f6351_5 : Rule :=
  ⟨"地方铁路运输企业，", .subject, "必须坚持社会主义经营方向和为人民服务的宗旨，按市场经济规律办事，努力改善经营管理，不断提高运输服务质量"⟩
theorem rule_0a94fb1f6351_5 (e : Evidence) :
    review check_0a94fb1f6351_5 e = .supports ↔ e.scope check_0a94fb1f6351_5.lead = .yes ∧
      e.subject check_0a94fb1f6351_5.lead = .yes ∧ frameMatches check_0a94fb1f6351_5 e = .yes ∧ e.excepted = .no ∧
      found check_0a94fb1f6351_5 e true = true ∧ found check_0a94fb1f6351_5 e false = false :=
  support_iff check_0a94fb1f6351_5 e
example : tests check_0a94fb1f6351_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第三十九条（节选）　采矿权抵押应签订抵押合同，抵押合同双方当事人应当持采矿许可证和抵押合同，向原颁发采矿许可证的地质矿产管理部门办理采矿权抵押登记手续。
主语或事项与履行记录
-/
def check_82a48a07c49f_39 : Rule :=
  ⟨"采矿权抵押应签订抵押合同，抵押合同双方当事人", .subject, "应当持采矿许可证和抵押合同，向原颁发采矿许可证的地质矿产管理部门办理采矿权抵押登记手续"⟩
theorem rule_82a48a07c49f_39 (e : Evidence) :
    review check_82a48a07c49f_39 e = .supports ↔ e.scope check_82a48a07c49f_39.lead = .yes ∧
      e.subject check_82a48a07c49f_39.lead = .yes ∧ frameMatches check_82a48a07c49f_39 e = .yes ∧ e.excepted = .no ∧
      found check_82a48a07c49f_39 e true = true ∧ found check_82a48a07c49f_39 e false = false :=
  support_iff check_82a48a07c49f_39 e
example : tests check_82a48a07c49f_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc2f6e7ea8
原文节选
第十七条（节选）　向水体排放污染物的企业事业单位和其他生产经营者，应当依法设置排污口。
主语或事项与履行记录
-/
def check_59572cad7cb7_17 : Rule :=
  ⟨"向水体排放污染物的企业事业单位和其他生产经营者，", .subject, "应当依法设置排污口"⟩
theorem rule_59572cad7cb7_17 (e : Evidence) :
    review check_59572cad7cb7_17 e = .supports ↔ e.scope check_59572cad7cb7_17.lead = .yes ∧
      e.subject check_59572cad7cb7_17.lead = .yes ∧ frameMatches check_59572cad7cb7_17 e = .yes ∧ e.excepted = .no ∧
      found check_59572cad7cb7_17 e true = true ∧ found check_59572cad7cb7_17 e false = false :=
  support_iff check_59572cad7cb7_17 e
example : tests check_59572cad7cb7_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d0a177c81
原文节选
第十一条（节选）　有害作业场所应当严格按国家规定，全面规划，合理布局，避免影响和污染其他场所。
主语或事项与履行记录
-/
def check_4b98b7353f48_11 : Rule :=
  ⟨"有害作业场所", .subject, "应当严格按国家规定，全面规划，合理布局，避免影响和污染其他场所"⟩
theorem rule_4b98b7353f48_11 (e : Evidence) :
    review check_4b98b7353f48_11 e = .supports ↔ e.scope check_4b98b7353f48_11.lead = .yes ∧
      e.subject check_4b98b7353f48_11.lead = .yes ∧ frameMatches check_4b98b7353f48_11 e = .yes ∧ e.excepted = .no ∧
      found check_4b98b7353f48_11 e true = true ∧ found check_4b98b7353f48_11 e false = false :=
  support_iff check_4b98b7353f48_11 e
example : tests check_4b98b7353f48_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第十九条（节选）　开辟、调整城市公共汽车和长途汽车、旅游汽车路线或者站点，应当符合交通规划和安全、畅通、方便出行的要求。
主语或事项与履行记录
-/
def check_3964195a0ce9_19 : Rule :=
  ⟨"开辟、调整城市公共汽车和长途汽车、旅游汽车路线或者站点，", .subject, "应当符合交通规划和安全、畅通、方便出行的要求"⟩
theorem rule_3964195a0ce9_19 (e : Evidence) :
    review check_3964195a0ce9_19 e = .supports ↔ e.scope check_3964195a0ce9_19.lead = .yes ∧
      e.subject check_3964195a0ce9_19.lead = .yes ∧ frameMatches check_3964195a0ce9_19 e = .yes ∧ e.excepted = .no ∧
      found check_3964195a0ce9_19 e true = true ∧ found check_3964195a0ce9_19 e false = false :=
  support_iff check_3964195a0ce9_19 e
example : tests check_3964195a0ce9_19 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第三十九条（节选）　当事人应当接收、保管从现场清理的物品。
主语或事项与履行记录
-/
def check_3964195a0ce9_39 : Rule :=
  ⟨"当事人", .subject, "应当接收、保管从现场清理的物品"⟩
theorem rule_3964195a0ce9_39 (e : Evidence) :
    review check_3964195a0ce9_39 e = .supports ↔ e.scope check_3964195a0ce9_39.lead = .yes ∧
      e.subject check_3964195a0ce9_39.lead = .yes ∧ frameMatches check_3964195a0ce9_39 e = .yes ∧ e.excepted = .no ∧
      found check_3964195a0ce9_39 e true = true ∧ found check_3964195a0ce9_39 e false = false :=
  support_iff check_3964195a0ce9_39 e
example : tests check_3964195a0ce9_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
