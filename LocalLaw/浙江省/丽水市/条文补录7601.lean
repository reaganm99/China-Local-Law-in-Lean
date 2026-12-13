import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第十九条（节选）　在传统村落风貌协调区内，应当做好自然环境保护，
正向行为及其限定核对
-/
def check_7902e4e621f0_19 : Rule :=
  ⟨"在传统村落风貌协调区内，", .duty, none, "做好", "自然环境保护"⟩
theorem rule_7902e4e621f0_19 (e : Evidence) :
    review check_7902e4e621f0_19 e = .fulfilled ∨ review check_7902e4e621f0_19 e = .exercised ∨
      review check_7902e4e621f0_19 e = .prohibited ↔ occurred check_7902e4e621f0_19 e :=
  event_iff check_7902e4e621f0_19 e
example : tests check_7902e4e621f0_19 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《丽水市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e01eeb07553c4
原文节选
第三十三条（节选）　乡（镇）人民政府、街道办事处应当加强对传统村落的日常巡查，
正向行为及其限定核对
-/
def check_7902e4e621f0_33 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处", .duty, none, "加强", "对传统村落的日常巡查"⟩
theorem rule_7902e4e621f0_33 (e : Evidence) :
    review check_7902e4e621f0_33 e = .fulfilled ∨ review check_7902e4e621f0_33 e = .exercised ∨
      review check_7902e4e621f0_33 e = .prohibited ↔ occurred check_7902e4e621f0_33 e :=
  event_iff check_7902e4e621f0_33 e
example : tests check_7902e4e621f0_33 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《丽水市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601944a98d2460c97
原文节选
第五十四条（节选）　地方性法规草案有关内容与其他地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_e412f7978218_54 : Rule :=
  ⟨"地方性法规草案有关内容与其他地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_e412f7978218_54 (e : Evidence) :
    review check_e412f7978218_54 e = .fulfilled ∨ review check_e412f7978218_54 e = .exercised ∨
      review check_e412f7978218_54 e = .prohibited ↔ occurred check_e412f7978218_54 e :=
  event_iff check_e412f7978218_54 e
example : tests check_e412f7978218_54 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
