import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第六条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_4aa6790e2e10_6 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_4aa6790e2e10_6 (e : Evidence) :
    review check_4aa6790e2e10_6 e = .fulfilled ∨ review check_4aa6790e2e10_6 e = .exercised ∨
      review check_4aa6790e2e10_6 e = .prohibited ↔ occurred check_4aa6790e2e10_6 e :=
  event_iff check_4aa6790e2e10_6 e
example : tests check_4aa6790e2e10_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽阳市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac81e3645080c
原文节选
第二十九条（节选）　地方性法规草案与市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_4aa6790e2e10_29 : Rule :=
  ⟨"地方性法规草案与市人民代表大会及其常务委员会制定的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_4aa6790e2e10_29 (e : Evidence) :
    review check_4aa6790e2e10_29 e = .fulfilled ∨ review check_4aa6790e2e10_29 e = .exercised ∨
      review check_4aa6790e2e10_29 e = .prohibited ↔ occurred check_4aa6790e2e10_29 e :=
  event_iff check_4aa6790e2e10_29 e
example : tests check_4aa6790e2e10_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《辽阳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e2ee579a778fc
原文节选
第二十五条（节选）　从事生活垃圾收集、运输和处置的单位，应当依法取得生活垃圾经营性收集、运输服务许可证、生活垃圾经营性处置服务许可证。
正向行为及其限定核对
-/
def check_83e6d764a761_25 : Rule :=
  ⟨"从事生活垃圾收集、运输和处置的单位，", .duty, (some "依法"), "取得", "生活垃圾经营性收集、运输服务许可证、生活垃圾经营性处置服务许可证"⟩
theorem rule_83e6d764a761_25 (e : Evidence) :
    review check_83e6d764a761_25 e = .fulfilled ∨ review check_83e6d764a761_25 e = .exercised ∨
      review check_83e6d764a761_25 e = .prohibited ↔ occurred check_83e6d764a761_25 e :=
  event_iff check_83e6d764a761_25 e
example : tests check_83e6d764a761_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
