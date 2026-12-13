import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第二十四条（节选）　市、县（市）人民政府应当组织有关部门加强城市湖泊生态保护工作的科学研究和技术创新，
正向行为及其限定核对
-/
def check_a29c84314523_24 : Rule :=
  ⟨"市、县（市）人民政府", .duty, none, "组织", "有关部门加强城市湖泊生态保护工作的科学研究和技术创新"⟩
theorem rule_a29c84314523_24 (e : Evidence) :
    review check_a29c84314523_24 e = .fulfilled ∨ review check_a29c84314523_24 e = .exercised ∨
      review check_a29c84314523_24 e = .prohibited ↔ occurred check_a29c84314523_24 e :=
  event_iff check_a29c84314523_24 e
example : tests check_a29c84314523_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第七条（节选）　市、县（市）人民政府应当组织有关部门，
正向行为及其限定核对
-/
def check_b8255bb92e67_7 : Rule :=
  ⟨"市、县（市）人民政府", .duty, none, "组织", "有关部门"⟩
theorem rule_b8255bb92e67_7 (e : Evidence) :
    review check_b8255bb92e67_7 e = .fulfilled ∨ review check_b8255bb92e67_7 e = .exercised ∨
      review check_b8255bb92e67_7 e = .prohibited ↔ occurred check_b8255bb92e67_7 e :=
  event_iff check_b8255bb92e67_7 e
example : tests check_b8255bb92e67_7 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
