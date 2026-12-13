import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第十四条（节选）　起草部门应当进行调查研究，
正向行为及其限定核对
-/
def check_41f2a22450c3_14 : Rule :=
  ⟨"起草部门", .duty, none, "进行", "调查研究"⟩
theorem rule_41f2a22450c3_14 (e : Evidence) :
    review check_41f2a22450c3_14 e = .fulfilled ∨ review check_41f2a22450c3_14 e = .exercised ∨
      review check_41f2a22450c3_14 e = .prohibited ↔ occurred check_41f2a22450c3_14 e :=
  event_iff check_41f2a22450c3_14 e
example : tests check_41f2a22450c3_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌海市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819073506301909a3e70271834
原文节选
第六十二条（节选）　地方性法规草案与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_41f2a22450c3_62 : Rule :=
  ⟨"地方性法规草案与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_41f2a22450c3_62 (e : Evidence) :
    review check_41f2a22450c3_62 e = .fulfilled ∨ review check_41f2a22450c3_62 e = .exercised ∨
      review check_41f2a22450c3_62 e = .prohibited ↔ occurred check_41f2a22450c3_62 e :=
  event_iff check_41f2a22450c3_62 e
example : tests check_41f2a22450c3_62 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌海市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816bb0b2ea26aa
原文节选
第二十四条（节选）　从事物业服务的企业应当具有独立法人资格，
正向行为及其限定核对
-/
def check_c3302dcfc62a_24 : Rule :=
  ⟨"从事物业服务的企业", .duty, none, "具有", "独立法人资格"⟩
theorem rule_c3302dcfc62a_24 (e : Evidence) :
    review check_c3302dcfc62a_24 e = .fulfilled ∨ review check_c3302dcfc62a_24 e = .exercised ∨
      review check_c3302dcfc62a_24 e = .prohibited ↔ occurred check_c3302dcfc62a_24 e :=
  event_iff check_c3302dcfc62a_24 e
example : tests check_c3302dcfc62a_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乌海市黄河河道保护和管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197beda16321e78
原文节选
第八条（节选）　河道治理与建设应当服从流域综合规划和防洪规划，
正向行为及其限定核对
-/
def check_913cf19ad073_8 : Rule :=
  ⟨"河道治理与建设", .duty, none, "服从", "流域综合规划和防洪规划"⟩
theorem rule_913cf19ad073_8 (e : Evidence) :
    review check_913cf19ad073_8 e = .fulfilled ∨ review check_913cf19ad073_8 e = .exercised ∨
      review check_913cf19ad073_8 e = .prohibited ↔ occurred check_913cf19ad073_8 e :=
  event_iff check_913cf19ad073_8 e
example : tests check_913cf19ad073_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
