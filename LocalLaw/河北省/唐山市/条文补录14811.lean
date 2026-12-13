import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《唐山市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a04a598856185
原文节选
第十四条（节选）　诉求人应当配合热线服务工作，
正向行为及其限定核对
-/
def check_1880feb9a82f_14 : Rule :=
  ⟨"诉求人", .duty, none, "配合", "热线服务工作"⟩
theorem rule_1880feb9a82f_14 (e : Evidence) :
    review check_1880feb9a82f_14 e = .fulfilled ∨ review check_1880feb9a82f_14 e = .exercised ∨
      review check_1880feb9a82f_14 e = .prohibited ↔ occurred check_1880feb9a82f_14 e :=
  event_iff check_1880feb9a82f_14 e
example : tests check_1880feb9a82f_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《唐山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cbff65df2
原文节选
第七十九条（节选）　在规划城镇建设用地范围内的集体土地上进行工程建设可以办理乡村建设规划许可证，
可选行为及其限定核对
-/
def check_67ab0d795a1d_79 : Rule :=
  ⟨"在规划城镇建设用地范围内的集体土地上进行工程建设", .option, none, "办理", "乡村建设规划许可证"⟩
theorem rule_67ab0d795a1d_79 (e : Evidence) :
    review check_67ab0d795a1d_79 e = .fulfilled ∨ review check_67ab0d795a1d_79 e = .exercised ∨
      review check_67ab0d795a1d_79 e = .prohibited ↔ occurred check_67ab0d795a1d_79 e :=
  event_iff check_67ab0d795a1d_79 e
example : tests check_67ab0d795a1d_79 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .exercised, .exercised, .unused, .unused] := by rfl

end LocalLaw.Supplement
