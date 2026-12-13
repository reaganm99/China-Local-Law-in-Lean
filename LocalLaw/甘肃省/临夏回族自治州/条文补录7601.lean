import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《甘肃省临夏回族自治州人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f6f96f135093e
原文节选
第九条（节选）　自治州人民代表大会及其常务委员会立法活动所需经费，应当列入州级财政预算。
正向行为及其限定核对
-/
def check_33bf3bc0a0e0_9 : Rule :=
  ⟨"自治州人民代表大会及其常务委员会立法活动所需经费，", .duty, none, "列入", "州级财政预算"⟩
theorem rule_33bf3bc0a0e0_9 (e : Evidence) :
    review check_33bf3bc0a0e0_9 e = .fulfilled ∨ review check_33bf3bc0a0e0_9 e = .exercised ∨
      review check_33bf3bc0a0e0_9 e = .prohibited ↔ occurred check_33bf3bc0a0e0_9 e :=
  event_iff check_33bf3bc0a0e0_9 e
example : tests check_33bf3bc0a0e0_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘肃省临夏回族自治州物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967f044ee5582c
原文节选
第三十二条（节选）　从事物业服务活动的企业，应当具有独立的法人资格，
正向行为及其限定核对
-/
def check_964f80f2700f_32 : Rule :=
  ⟨"从事物业服务活动的企业，", .duty, none, "具有", "独立的法人资格"⟩
theorem rule_964f80f2700f_32 (e : Evidence) :
    review check_964f80f2700f_32 e = .fulfilled ∨ review check_964f80f2700f_32 e = .exercised ∨
      review check_964f80f2700f_32 e = .prohibited ↔ occurred check_964f80f2700f_32 e :=
  event_iff check_964f80f2700f_32 e
example : tests check_964f80f2700f_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
