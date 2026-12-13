import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文节选
第十四条（节选）　婚丧嫁娶、朋友和家庭聚会、商务活动等各类宴会的组织者应当合理选择用餐形式、用餐标准、餐品种类和数量，
正向行为及其限定核对
-/
def check_67362e82c276_14 : Rule :=
  ⟨"婚丧嫁娶、朋友和家庭聚会、商务活动等各类宴会的组织者", .duty, (some "合理"), "选择", "用餐形式、用餐标准、餐品种类和数量"⟩
theorem rule_67362e82c276_14 (e : Evidence) :
    review check_67362e82c276_14 e = .fulfilled ∨ review check_67362e82c276_14 e = .exercised ∨
      review check_67362e82c276_14 e = .prohibited ↔ occurred check_67362e82c276_14 e :=
  event_iff check_67362e82c276_14 e
example : tests check_67362e82c276_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《嘉峪关市黑山岩画保护条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e1810171ee582e3209f9
原文节选
第十四条（节选）　对危害黑山岩画真实性、完整性及破坏其历史风貌的建筑物、构筑物，应当依法进行改造或者拆除。
正向行为及其限定核对
-/
def check_15c215a38152_14 : Rule :=
  ⟨"对危害黑山岩画真实性、完整性及破坏其历史风貌的建筑物、构筑物，", .duty, (some "依法"), "进行", "改造或者拆除"⟩
theorem rule_15c215a38152_14 (e : Evidence) :
    review check_15c215a38152_14 e = .fulfilled ∨ review check_15c215a38152_14 e = .exercised ∨
      review check_15c215a38152_14 e = .prohibited ↔ occurred check_15c215a38152_14 e :=
  event_iff check_15c215a38152_14 e
example : tests check_15c215a38152_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
