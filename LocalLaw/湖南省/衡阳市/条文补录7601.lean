import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《衡阳市三江六岸滨水区域规划条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f0172b6ee853b010b
原文节选
第五条（节选）　滨水区域总体规划应当达到控制性详细规划的深度。
正向行为及其限定核对
-/
def check_0208da6facf8_5 : Rule :=
  ⟨"滨水区域总体规划", .duty, none, "达到", "控制性详细规划的深度"⟩
theorem rule_0208da6facf8_5 (e : Evidence) :
    review check_0208da6facf8_5 e = .fulfilled ∨ review check_0208da6facf8_5 e = .exercised ∨
      review check_0208da6facf8_5 e = .prohibited ↔ occurred check_0208da6facf8_5 e :=
  event_iff check_0208da6facf8_5 e
example : tests check_0208da6facf8_5 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《衡阳市南岳区综合管理条例》
https://flk.npc.gov.cn/detail?id=ff80818186548a900186715f81414dc6
原文节选
第七条（节选）　禁止建设范围和控制建设范围内，
禁止行为与对象同案核对
-/
def check_9713ae27cae4_7 : Rule :=
  ⟨"", .ban, none, "建设", "范围和控制建设范围内"⟩
theorem rule_9713ae27cae4_7 (e : Evidence) :
    review check_9713ae27cae4_7 e = .fulfilled ∨ review check_9713ae27cae4_7 e = .exercised ∨
      review check_9713ae27cae4_7 e = .prohibited ↔ occurred check_9713ae27cae4_7 e :=
  event_iff check_9713ae27cae4_7 e
example : tests check_9713ae27cae4_7 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《衡阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128295fe46c36
原文节选
第二十四条（节选）　城市功能照明灯光、广告灯光、景观灯光设施应当符合节能环保要求，
正向行为及其限定核对
-/
def check_756c57fa6d76_24 : Rule :=
  ⟨"城市功能照明灯光、广告灯光、景观灯光设施", .duty, none, "符合", "节能环保要求"⟩
theorem rule_756c57fa6d76_24 (e : Evidence) :
    review check_756c57fa6d76_24 e = .fulfilled ∨ review check_756c57fa6d76_24 e = .exercised ∨
      review check_756c57fa6d76_24 e = .prohibited ↔ occurred check_756c57fa6d76_24 e :=
  event_iff check_756c57fa6d76_24 e
example : tests check_756c57fa6d76_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
