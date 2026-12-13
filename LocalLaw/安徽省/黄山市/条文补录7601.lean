import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第十二条（节选）　徽州古城核心保护区内历史街道、巷道应当保持传统格局、历史风貌和空间尺度。
正向行为及其限定核对
-/
def check_e00c3f7fa86a_12 : Rule :=
  ⟨"徽州古城核心保护区内历史街道、巷道", .duty, none, "保持", "传统格局、历史风貌和空间尺度"⟩
theorem rule_e00c3f7fa86a_12 (e : Evidence) :
    review check_e00c3f7fa86a_12 e = .fulfilled ∨ review check_e00c3f7fa86a_12 e = .exercised ∨
      review check_e00c3f7fa86a_12 e = .prohibited ↔ occurred check_e00c3f7fa86a_12 e :=
  event_iff check_e00c3f7fa86a_12 e
example : tests check_e00c3f7fa86a_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《歙县徽州古城保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d9196117fb
原文节选
第二十五条（节选）　徽州古城保护范围内的水体，应当保持历史景观和视线通廊、水体洁净和水质卫生。
正向行为及其限定核对
-/
def check_e00c3f7fa86a_25 : Rule :=
  ⟨"徽州古城保护范围内的水体，", .duty, none, "保持", "历史景观和视线通廊、水体洁净和水质卫生"⟩
theorem rule_e00c3f7fa86a_25 (e : Evidence) :
    review check_e00c3f7fa86a_25 e = .fulfilled ∨ review check_e00c3f7fa86a_25 e = .exercised ∨
      review check_e00c3f7fa86a_25 e = .prohibited ↔ occurred check_e00c3f7fa86a_25 e :=
  event_iff check_e00c3f7fa86a_25 e
example : tests check_e00c3f7fa86a_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《黄山市徽州古建筑保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb613c838d0161462eff8f0031
原文节选
第十七条（节选）　古建筑修缮应当采用传统工艺技术和原有材质，
正向行为及其限定核对
-/
def check_3fbcb742542d_17 : Rule :=
  ⟨"古建筑修缮", .duty, none, "采用", "传统工艺技术和原有材质"⟩
theorem rule_3fbcb742542d_17 (e : Evidence) :
    review check_3fbcb742542d_17 e = .fulfilled ∨ review check_3fbcb742542d_17 e = .exercised ∨
      review check_3fbcb742542d_17 e = .prohibited ↔ occurred check_3fbcb742542d_17 e :=
  event_iff check_3fbcb742542d_17 e
example : tests check_3fbcb742542d_17 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
