import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第六十五条（节选）　各种扶贫资金不得用于规定以外的地区，
禁止行为与对象同案核对
-/
def check_fbfe4831ebdb_65 : Rule :=
  ⟨"各种扶贫资金", .ban, none, "用于", "规定以外的地区"⟩
theorem rule_fbfe4831ebdb_65 (e : Evidence) :
    review check_fbfe4831ebdb_65 e = .fulfilled ∨ review check_fbfe4831ebdb_65 e = .exercised ∨
      review check_fbfe4831ebdb_65 e = .prohibited ↔ occurred check_fbfe4831ebdb_65 e :=
  event_iff check_fbfe4831ebdb_65 e
example : tests check_fbfe4831ebdb_65 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第十条（节选）　施工单位应当依法取得安全生产许可证，
正向行为及其限定核对
-/
def check_314e16b7b217_10 : Rule :=
  ⟨"施工单位", .duty, (some "依法"), "取得", "安全生产许可证"⟩
theorem rule_314e16b7b217_10 (e : Evidence) :
    review check_314e16b7b217_10 e = .fulfilled ∨ review check_314e16b7b217_10 e = .exercised ∨
      review check_314e16b7b217_10 e = .prohibited ↔ occurred check_314e16b7b217_10 e :=
  event_iff check_314e16b7b217_10 e
example : tests check_314e16b7b217_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《贵州省爱国卫生工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e2568447e
原文节选
第十七条（节选）　城市应当完善饮水净化设施，
正向行为及其限定核对
-/
def check_75633743746a_17 : Rule :=
  ⟨"城市", .duty, none, "完善", "饮水净化设施"⟩
theorem rule_75633743746a_17 (e : Evidence) :
    review check_75633743746a_17 e = .fulfilled ∨ review check_75633743746a_17 e = .exercised ∨
      review check_75633743746a_17 e = .prohibited ↔ occurred check_75633743746a_17 e :=
  event_iff check_75633743746a_17 e
example : tests check_75633743746a_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《贵州省献血条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d0d4f11084
原文节选
第十条（节选）　用血互助金由献血办公室管理，专户储存，不得挪作他用，
禁止行为与对象同案核对
-/
def check_fc22918bcd9f_10 : Rule :=
  ⟨"用血互助金由献血办公室管理，专户储存，", .ban, none, "挪作", "他用"⟩
theorem rule_fc22918bcd9f_10 (e : Evidence) :
    review check_fc22918bcd9f_10 e = .fulfilled ∨ review check_fc22918bcd9f_10 e = .exercised ∨
      review check_fc22918bcd9f_10 e = .prohibited ↔ occurred check_fc22918bcd9f_10 e :=
  event_iff check_fc22918bcd9f_10 e
example : tests check_fc22918bcd9f_10 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
