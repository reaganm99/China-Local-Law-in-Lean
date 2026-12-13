import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第七条（节选）　本市地方立法所需工作经费，应当列入市财政预算。
正向行为及其限定核对
-/
def check_e4ca6d605263_7 : Rule :=
  ⟨"本市地方立法所需工作经费，", .duty, none, "列入", "市财政预算"⟩
theorem rule_e4ca6d605263_7 (e : Evidence) :
    review check_e4ca6d605263_7 e = .fulfilled ∨ review check_e4ca6d605263_7 e = .exercised ∨
      review check_e4ca6d605263_7 e = .prohibited ↔ occurred check_e4ca6d605263_7 e :=
  event_iff check_e4ca6d605263_7 e
example : tests check_e4ca6d605263_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《白银市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191c6807d951d6b
原文节选
第十六条（节选）　起草法规草案应当进行调查研究，
正向行为及其限定核对
-/
def check_e4ca6d605263_16 : Rule :=
  ⟨"起草法规草案", .duty, none, "进行", "调查研究"⟩
theorem rule_e4ca6d605263_16 (e : Evidence) :
    review check_e4ca6d605263_16 e = .fulfilled ∨ review check_e4ca6d605263_16 e = .exercised ∨
      review check_e4ca6d605263_16 e = .prohibited ↔ occurred check_e4ca6d605263_16 e :=
  event_iff check_e4ca6d605263_16 e
example : tests check_e4ca6d605263_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第十七条（节选）　永泰城址建设控制地带内进行大型基本建设工程，建设单位应当事先报请省文物行政部门组织从事考古发掘的单位在工程范围内有可能埋藏文物的地方进行考古调查、勘探。
正向行为及其限定核对
-/
def check_375f46d7720c_17 : Rule :=
  ⟨"永泰城址建设控制地带内进行大型基本建设工程，建设单位", .duty, (some "事先"), "报请", "省文物行政部门组织从事考古发掘的单位在工程范围内有可能埋藏文物的地方进行考古调查、勘探"⟩
theorem rule_375f46d7720c_17 (e : Evidence) :
    review check_375f46d7720c_17 e = .fulfilled ∨ review check_375f46d7720c_17 e = .exercised ∨
      review check_375f46d7720c_17 e = .prohibited ↔ occurred check_375f46d7720c_17 e :=
  event_iff check_375f46d7720c_17 e
example : tests check_375f46d7720c_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第二十六条（节选）　永泰城址的展示利用，应当符合永泰城址文物保护规划，
正向行为及其限定核对
-/
def check_375f46d7720c_26 : Rule :=
  ⟨"永泰城址的展示利用，", .duty, none, "符合", "永泰城址文物保护规划"⟩
theorem rule_375f46d7720c_26 (e : Evidence) :
    review check_375f46d7720c_26 e = .fulfilled ∨ review check_375f46d7720c_26 e = .exercised ∨
      review check_375f46d7720c_26 e = .prohibited ↔ occurred check_375f46d7720c_26 e :=
  event_iff check_375f46d7720c_26 e
example : tests check_375f46d7720c_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第二十八条（节选）　城址保护应当尊重原住居民的生活方式和传统习俗，
正向行为及其限定核对
-/
def check_375f46d7720c_28 : Rule :=
  ⟨"城址保护", .duty, none, "尊重", "原住居民的生活方式和传统习俗"⟩
theorem rule_375f46d7720c_28 (e : Evidence) :
    review check_375f46d7720c_28 e = .fulfilled ∨ review check_375f46d7720c_28 e = .exercised ∨
      review check_375f46d7720c_28 e = .prohibited ↔ occurred check_375f46d7720c_28 e :=
  event_iff check_375f46d7720c_28 e
example : tests check_375f46d7720c_28 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《白银市永泰城址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b70e2af6606cc
原文节选
第三十条（节选）　永泰城址保护范围和建设控制地带内的经营活动应当符合城址布局、项目控制的相关要求，
正向行为及其限定核对
-/
def check_375f46d7720c_30 : Rule :=
  ⟨"永泰城址保护范围和建设控制地带内的经营活动", .duty, none, "符合", "城址布局、项目控制的相关要求"⟩
theorem rule_375f46d7720c_30 (e : Evidence) :
    review check_375f46d7720c_30 e = .fulfilled ∨ review check_375f46d7720c_30 e = .exercised ∨
      review check_375f46d7720c_30 e = .prohibited ↔ occurred check_375f46d7720c_30 e :=
  event_iff check_375f46d7720c_30 e
example : tests check_375f46d7720c_30 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
