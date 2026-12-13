import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第二十六条（节选）　在世界遗产地开展高速公路、铁路、港口码头、输气管线、输电线路、大型水库、缆车、索道、风电、水电以及其他对世界遗产突出普遍价值可能造成较大影响的重大建设项目，应当编制建设项目对世界遗产的影响评估报告，
正向行为及其限定核对
-/
def check_bd567fc22f64_26 : Rule :=
  ⟨"在世界遗产地开展高速公路、铁路、港口码头、输气管线、输电线路、大型水库、缆车、索道、风电、水电以及其他对世界遗产突出普遍价值可能造成较大影响的重大建设项目，", .duty, none, "编制", "建设项目对世界遗产的影响评估报告"⟩
theorem rule_bd567fc22f64_26 (e : Evidence) :
    review check_bd567fc22f64_26 e = .fulfilled ∨ review check_bd567fc22f64_26 e = .exercised ∨
      review check_bd567fc22f64_26 e = .prohibited ↔ occurred check_bd567fc22f64_26 e :=
  event_iff check_bd567fc22f64_26 e
example : tests check_bd567fc22f64_26 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第十五条（节选）　科学技术协会、社会科学界联合会在普及自然科学、社会科学工作中，应当协助政府制定科普工作规划，
正向行为及其限定核对
-/
def check_25cf2ed37aa3_15 : Rule :=
  ⟨"科学技术协会、社会科学界联合会在普及自然科学、社会科学工作中，", .duty, none, "协助", "政府制定科普工作规划"⟩
theorem rule_25cf2ed37aa3_15 (e : Evidence) :
    review check_25cf2ed37aa3_15 e = .fulfilled ∨ review check_25cf2ed37aa3_15 e = .exercised ∨
      review check_25cf2ed37aa3_15 e = .prohibited ↔ occurred check_25cf2ed37aa3_15 e :=
  event_iff check_25cf2ed37aa3_15 e
example : tests check_25cf2ed37aa3_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
