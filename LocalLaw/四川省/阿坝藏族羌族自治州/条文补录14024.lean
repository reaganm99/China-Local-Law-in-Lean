import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《阿坝藏族羌族自治州文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701855ccecf0438d3
原文节选
第二十六条（节选）　在城乡建设中应当进行盲道、坡道、电梯、无障碍停车位等无障碍设施的规划、建设和改造。
正向行为及其限定核对
-/
def check_14bbec03dc81_26 : Rule :=
  ⟨"在城乡建设中", .duty, none, "进行", "盲道、坡道、电梯、无障碍停车位等无障碍设施的规划、建设和改造"⟩
theorem rule_14bbec03dc81_26 (e : Evidence) :
    review check_14bbec03dc81_26 e = .fulfilled ∨ review check_14bbec03dc81_26 e = .exercised ∨
      review check_14bbec03dc81_26 e = .prohibited ↔ occurred check_14bbec03dc81_26 e :=
  event_iff check_14bbec03dc81_26 e
example : tests check_14bbec03dc81_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《阿坝藏族羌族自治州森林草原防灭火条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fe143ab15526
原文节选
第三十二条（节选）　森林草原防灭火指挥机构应当安排清理看守队伍彻底清理火场，
正向行为及其限定核对
-/
def check_16a9b8ecc40f_32 : Rule :=
  ⟨"森林草原防灭火指挥机构", .duty, none, "安排", "清理看守队伍彻底清理火场"⟩
theorem rule_16a9b8ecc40f_32 (e : Evidence) :
    review check_16a9b8ecc40f_32 e = .fulfilled ∨ review check_16a9b8ecc40f_32 e = .exercised ∨
      review check_16a9b8ecc40f_32 e = .prohibited ↔ occurred check_16a9b8ecc40f_32 e :=
  event_iff check_16a9b8ecc40f_32 e
example : tests check_16a9b8ecc40f_32 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《阿坝藏族羌族自治州红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187bc7ee3b455f0
原文节选
第二十四条（节选）　自治州、县（市）人民政府应当建立健全红色资源保护状况监测和评估体系以及智能化监测平台，
正向行为及其限定核对
-/
def check_2f393b72f51d_24 : Rule :=
  ⟨"自治州、县（市）人民政府", .duty, none, "建立健全", "红色资源保护状况监测和评估体系以及智能化监测平台"⟩
theorem rule_2f393b72f51d_24 (e : Evidence) :
    review check_2f393b72f51d_24 e = .fulfilled ∨ review check_2f393b72f51d_24 e = .exercised ∨
      review check_2f393b72f51d_24 e = .prohibited ↔ occurred check_2f393b72f51d_24 e :=
  event_iff check_2f393b72f51d_24 e
example : tests check_2f393b72f51d_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
