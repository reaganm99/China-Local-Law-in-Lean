import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第六条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_ceb1fe453721_6 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_ceb1fe453721_6 (e : Evidence) :
    review check_ceb1fe453721_6 e = .fulfilled ∨ review check_ceb1fe453721_6 e = .exercised ∨
      review check_ceb1fe453721_6 e = .prohibited ↔ occurred check_ceb1fe453721_6 e :=
  event_iff check_ceb1fe453721_6 e
example : tests check_ceb1fe453721_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第二十三条（节选）　地方性法规草案与市人民代表大会及常务委员会制定的其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_ceb1fe453721_23 : Rule :=
  ⟨"地方性法规草案与市人民代表大会及常务委员会制定的其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_ceb1fe453721_23 (e : Evidence) :
    review check_ceb1fe453721_23 e = .fulfilled ∨ review check_ceb1fe453721_23 e = .exercised ∨
      review check_ceb1fe453721_23 e = .prohibited ↔ occurred check_ceb1fe453721_23 e :=
  event_iff check_ceb1fe453721_23 e
example : tests check_ceb1fe453721_23 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《丹东市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c536146d0814
原文节选
第七条（节选）　企业事业单位、社会团体、其他组织和个人应当积极参与文明行为促进工作，
正向行为及其限定核对
-/
def check_2de90f02b8fc_7 : Rule :=
  ⟨"企业事业单位、社会团体、其他组织和个人", .duty, (some "积极"), "参与", "文明行为促进工作"⟩
theorem rule_2de90f02b8fc_7 (e : Evidence) :
    review check_2de90f02b8fc_7 e = .fulfilled ∨ review check_2de90f02b8fc_7 e = .exercised ∨
      review check_2de90f02b8fc_7 e = .prohibited ↔ occurred check_2de90f02b8fc_7 e :=
  event_iff check_2de90f02b8fc_7 e
example : tests check_2de90f02b8fc_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《丹东鸭绿江口湿地国家级自然保护区管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016482015f106a8e
原文节选
第八条（节选）　自然保护区内的任何单位和个人应当依法使用自然保护区内的土地以及滩涂，
正向行为及其限定核对
-/
def check_402e035083e1_8 : Rule :=
  ⟨"自然保护区内的任何单位和个人", .duty, (some "依法"), "使用", "自然保护区内的土地以及滩涂"⟩
theorem rule_402e035083e1_8 (e : Evidence) :
    review check_402e035083e1_8 e = .fulfilled ∨ review check_402e035083e1_8 e = .exercised ∨
      review check_402e035083e1_8 e = .prohibited ↔ occurred check_402e035083e1_8 e :=
  event_iff check_402e035083e1_8 e
example : tests check_402e035083e1_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
