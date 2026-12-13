import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《乐山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612825638567c3
原文节选
第三条（节选）　地方立法应当适应经济社会发展和全面深化改革的要求，
正向行为及其限定核对
-/
def check_30daabc5cd8f_3 : Rule :=
  ⟨"地方立法", .duty, none, "适应", "经济社会发展和全面深化改革的要求"⟩
theorem rule_30daabc5cd8f_3 (e : Evidence) :
    review check_30daabc5cd8f_3 e = .fulfilled ∨ review check_30daabc5cd8f_3 e = .exercised ∨
      review check_30daabc5cd8f_3 e = .prohibited ↔ occurred check_30daabc5cd8f_3 e :=
  event_iff check_30daabc5cd8f_3 e
example : tests check_30daabc5cd8f_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第八条（节选）　编制国土空间总体规划、详细规划以及道路、绿地、水系、排水防涝和城市更新、老旧小区改造等相关专项规划，应当符合海绵城市建设有关要求，
正向行为及其限定核对
-/
def check_0388459e1c40_8 : Rule :=
  ⟨"编制国土空间总体规划、详细规划以及道路、绿地、水系、排水防涝和城市更新、老旧小区改造等相关专项规划，", .duty, none, "符合", "海绵城市建设有关要求"⟩
theorem rule_0388459e1c40_8 (e : Evidence) :
    review check_0388459e1c40_8 e = .fulfilled ∨ review check_0388459e1c40_8 e = .exercised ∨
      review check_0388459e1c40_8 e = .prohibited ↔ occurred check_0388459e1c40_8 e :=
  event_iff check_0388459e1c40_8 e
example : tests check_0388459e1c40_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
