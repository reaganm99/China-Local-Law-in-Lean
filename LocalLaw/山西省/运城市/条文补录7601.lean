import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《运城市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196af4ff71c7494
原文节选
第八条（节选）　地方立法应当适应改革需要，
正向行为及其限定核对
-/
def check_5da7cfe53458_8 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "改革需要"⟩
theorem rule_5da7cfe53458_8 (e : Evidence) :
    review check_5da7cfe53458_8 e = .fulfilled ∨ review check_5da7cfe53458_8 e = .exercised ∨
      review check_5da7cfe53458_8 e = .prohibited ↔ occurred check_5da7cfe53458_8 e :=
  event_iff check_5da7cfe53458_8 e
example : tests check_5da7cfe53458_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《运城市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017180bbec2656b2
原文节选
第九条（节选）　在本市行政区域内的城市建成区和县人民政府所在地的镇建成区内，禁止新建燃煤锅炉，
禁止行为与对象同案核对
-/
def check_d04c33921bfa_9 : Rule :=
  ⟨"在本市行政区域内的城市建成区和县人民政府所在地的镇建成区内，", .ban, none, "新建", "燃煤锅炉"⟩
theorem rule_d04c33921bfa_9 (e : Evidence) :
    review check_d04c33921bfa_9 e = .fulfilled ∨ review check_d04c33921bfa_9 e = .exercised ∨
      review check_d04c33921bfa_9 e = .prohibited ↔ occurred check_d04c33921bfa_9 e :=
  event_iff check_d04c33921bfa_9 e
example : tests check_d04c33921bfa_9 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《运城市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0178018ca9271e31
原文节选
第十三条（节选）　公民应当维护交通安全秩序，
正向行为及其限定核对
-/
def check_731e89f3927c_13 : Rule :=
  ⟨"公民", .duty, none, "维护", "交通安全秩序"⟩
theorem rule_731e89f3927c_13 (e : Evidence) :
    review check_731e89f3927c_13 e = .fulfilled ∨ review check_731e89f3927c_13 e = .exercised ∨
      review check_731e89f3927c_13 e = .prohibited ↔ occurred check_731e89f3927c_13 e :=
  event_iff check_731e89f3927c_13 e
example : tests check_731e89f3927c_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第十二条（节选）　市人民政府和流域内县（市、区）人民政府水行政主管部门应当优化涑水河流域水资源配置，
正向行为及其限定核对
-/
def check_9e1b5bf1216a_12 : Rule :=
  ⟨"市人民政府和流域内县（市、区）人民政府水行政主管部门", .duty, none, "优化", "涑水河流域水资源配置"⟩
theorem rule_9e1b5bf1216a_12 (e : Evidence) :
    review check_9e1b5bf1216a_12 e = .fulfilled ∨ review check_9e1b5bf1216a_12 e = .exercised ∨
      review check_9e1b5bf1216a_12 e = .prohibited ↔ occurred check_9e1b5bf1216a_12 e :=
  event_iff check_9e1b5bf1216a_12 e
example : tests check_9e1b5bf1216a_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《运城市涑水河流域生态修复与保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f820169dbf9a1fd6e10
原文节选
第二十九条（节选）　市人民政府和流域内县（市、区）人民政府畜牧行政主管部门应当支持涑水河流域内畜禽养殖场建设畜禽粪便、废水或者无害化处理设施。
正向行为及其限定核对
-/
def check_9e1b5bf1216a_29 : Rule :=
  ⟨"市人民政府和流域内县（市、区）人民政府畜牧行政主管部门", .duty, none, "支持", "涑水河流域内畜禽养殖场建设畜禽粪便、废水或者无害化处理设施"⟩
theorem rule_9e1b5bf1216a_29 (e : Evidence) :
    review check_9e1b5bf1216a_29 e = .fulfilled ∨ review check_9e1b5bf1216a_29 e = .exercised ∨
      review check_9e1b5bf1216a_29 e = .prohibited ↔ occurred check_9e1b5bf1216a_29 e :=
  event_iff check_9e1b5bf1216a_29 e
example : tests check_9e1b5bf1216a_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《运城市蒲津渡与蒲州故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8756000e47ba
原文节选
第五条（节选）　遗址保护应当贯彻保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求，
正向行为及其限定核对
-/
def check_66cb47dcb11d_5 : Rule :=
  ⟨"遗址保护", .duty, none, "贯彻", "保护第一、加强管理、挖掘价值、有效利用、让文物活起来的工作要求"⟩
theorem rule_66cb47dcb11d_5 (e : Evidence) :
    review check_66cb47dcb11d_5 e = .fulfilled ∨ review check_66cb47dcb11d_5 e = .exercised ∨
      review check_66cb47dcb11d_5 e = .prohibited ↔ occurred check_66cb47dcb11d_5 e :=
  event_iff check_66cb47dcb11d_5 e
example : tests check_66cb47dcb11d_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
