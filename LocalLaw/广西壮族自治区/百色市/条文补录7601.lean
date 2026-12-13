import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第十二条（节选）　市、县（市、区）人民政府市政工程行政主管部门应当保持城市道路以及市政设施整洁、完好、正常使用，
正向行为及其限定核对
-/
def check_5e148edcf900_12 : Rule :=
  ⟨"市、县（市、区）人民政府市政工程行政主管部门", .duty, none, "保持", "城市道路以及市政设施整洁、完好、正常使用"⟩
theorem rule_5e148edcf900_12 (e : Evidence) :
    review check_5e148edcf900_12 e = .fulfilled ∨ review check_5e148edcf900_12 e = .exercised ∨
      review check_5e148edcf900_12 e = .prohibited ↔ occurred check_5e148edcf900_12 e :=
  event_iff check_5e148edcf900_12 e
example : tests check_5e148edcf900_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《百色市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b690039a3343c
原文节选
第十九条（节选）　城市行道树、绿地、公园等园林绿化设施，应当符合城市规划景观设计，
正向行为及其限定核对
-/
def check_5e148edcf900_19 : Rule :=
  ⟨"城市行道树、绿地、公园等园林绿化设施，", .duty, none, "符合", "城市规划景观设计"⟩
theorem rule_5e148edcf900_19 (e : Evidence) :
    review check_5e148edcf900_19 e = .fulfilled ∨ review check_5e148edcf900_19 e = .exercised ∨
      review check_5e148edcf900_19 e = .prohibited ↔ occurred check_5e148edcf900_19 e :=
  event_iff check_5e148edcf900_19 e
example : tests check_5e148edcf900_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第五条（节选）　立法应当符合宪法的规定、原则和精神，
正向行为及其限定核对
-/
def check_a34a827487c2_5 : Rule :=
  ⟨"立法", .duty, none, "符合", "宪法的规定、原则和精神"⟩
theorem rule_a34a827487c2_5 (e : Evidence) :
    review check_a34a827487c2_5 e = .fulfilled ∨ review check_a34a827487c2_5 e = .exercised ∨
      review check_a34a827487c2_5 e = .prohibited ↔ occurred check_a34a827487c2_5 e :=
  event_iff check_a34a827487c2_5 e
example : tests check_a34a827487c2_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第六条（节选）　立法应当体现人民的意志，
正向行为及其限定核对
-/
def check_a34a827487c2_6 : Rule :=
  ⟨"立法", .duty, none, "体现", "人民的意志"⟩
theorem rule_a34a827487c2_6 (e : Evidence) :
    review check_a34a827487c2_6 e = .fulfilled ∨ review check_a34a827487c2_6 e = .exercised ∨
      review check_a34a827487c2_6 e = .prohibited ↔ occurred check_a34a827487c2_6 e :=
  event_iff check_a34a827487c2_6 e
example : tests check_a34a827487c2_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第九条（节选）　立法应当适应改革需要，
正向行为及其限定核对
-/
def check_a34a827487c2_9 : Rule :=
  ⟨"立法", .duty, none, "适应", "改革需要"⟩
theorem rule_a34a827487c2_9 (e : Evidence) :
    review check_a34a827487c2_9 e = .fulfilled ∨ review check_a34a827487c2_9 e = .exercised ∨
      review check_a34a827487c2_9 e = .prohibited ↔ occurred check_a34a827487c2_9 e :=
  event_iff check_a34a827487c2_9 e
example : tests check_a34a827487c2_9 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第十二条（节选）　立法所需经费，应当列入本级预算。
正向行为及其限定核对
-/
def check_a34a827487c2_12 : Rule :=
  ⟨"立法所需经费，", .duty, none, "列入", "本级预算"⟩
theorem rule_a34a827487c2_12 (e : Evidence) :
    review check_a34a827487c2_12 e = .fulfilled ∨ review check_a34a827487c2_12 e = .exercised ∨
      review check_a34a827487c2_12 e = .prohibited ↔ occurred check_a34a827487c2_12 e :=
  event_iff check_a34a827487c2_12 e
example : tests check_a34a827487c2_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《百色市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e239c019b684d02c22acc
原文节选
第七十三条（节选）　法规草案与本市其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_a34a827487c2_73 : Rule :=
  ⟨"法规草案与本市其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_a34a827487c2_73 (e : Evidence) :
    review check_a34a827487c2_73 e = .fulfilled ∨ review check_a34a827487c2_73 e = .exercised ∨
      review check_a34a827487c2_73 e = .prohibited ↔ occurred check_a34a827487c2_73 e :=
  event_iff check_a34a827487c2_73 e
example : tests check_a34a827487c2_73 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
