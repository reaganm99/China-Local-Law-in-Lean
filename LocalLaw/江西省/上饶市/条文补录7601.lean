import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第十五条（节选）　供水、供电、供气、邮政、通信、有线电视和公共交通等公共服务单位，应当保证各自设施完好、整洁和使用安全，
正向行为及其限定核对
-/
def check_b173d151d448_15 : Rule :=
  ⟨"供水、供电、供气、邮政、通信、有线电视和公共交通等公共服务单位，", .duty, none, "保证", "各自设施完好、整洁和使用安全"⟩
theorem rule_b173d151d448_15 (e : Evidence) :
    review check_b173d151d448_15 e = .fulfilled ∨ review check_b173d151d448_15 e = .exercised ∨
      review check_b173d151d448_15 e = .prohibited ↔ occurred check_b173d151d448_15 e :=
  event_iff check_b173d151d448_15 e
example : tests check_b173d151d448_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上饶市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282ca2ed6fc3
原文节选
第二十五条（节选）　城市新区建设应当实行雨水、污水分流，
正向行为及其限定核对
-/
def check_b173d151d448_25 : Rule :=
  ⟨"城市新区建设", .duty, none, "实行", "雨水、污水分流"⟩
theorem rule_b173d151d448_25 (e : Evidence) :
    review check_b173d151d448_25 e = .fulfilled ∨ review check_b173d151d448_25 e = .exercised ∨
      review check_b173d151d448_25 e = .prohibited ↔ occurred check_b173d151d448_25 e :=
  event_iff check_b173d151d448_25 e
example : tests check_b173d151d448_25 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上饶市婺源传统风貌保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0b3178a00e93
原文节选
第六条（节选）　县人民政府和有关部门以及公共媒体应当做好婺源传统风貌保护的宣传教育，
正向行为及其限定核对
-/
def check_fb85eb19f931_6 : Rule :=
  ⟨"县人民政府和有关部门以及公共媒体", .duty, none, "做好", "婺源传统风貌保护的宣传教育"⟩
theorem rule_fb85eb19f931_6 (e : Evidence) :
    review check_fb85eb19f931_6 e = .fulfilled ∨ review check_fb85eb19f931_6 e = .exercised ∨
      review check_fb85eb19f931_6 e = .prohibited ↔ occurred check_fb85eb19f931_6 e :=
  event_iff check_fb85eb19f931_6 e
example : tests check_fb85eb19f931_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上饶市婺源传统风貌保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0b3178a00e93
原文节选
第十六条（节选）　婺源县全域应当保持传统建筑风格。
正向行为及其限定核对
-/
def check_fb85eb19f931_16 : Rule :=
  ⟨"婺源县全域", .duty, none, "保持", "传统建筑风格"⟩
theorem rule_fb85eb19f931_16 (e : Evidence) :
    review check_fb85eb19f931_16 e = .fulfilled ∨ review check_fb85eb19f931_16 e = .exercised ∨
      review check_fb85eb19f931_16 e = .prohibited ↔ occurred check_fb85eb19f931_16 e :=
  event_iff check_fb85eb19f931_16 e
example : tests check_fb85eb19f931_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上饶市婺源传统风貌保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a0b3178a00e93
原文节选
第二十二条（节选）　体现婺源历史文化内涵的传统地名应当予以保留或者恢复。
正向行为及其限定核对
-/
def check_fb85eb19f931_22 : Rule :=
  ⟨"体现婺源历史文化内涵的传统地名", .duty, none, "予以", "保留或者恢复"⟩
theorem rule_fb85eb19f931_22 (e : Evidence) :
    review check_fb85eb19f931_22 e = .fulfilled ∨ review check_fb85eb19f931_22 e = .exercised ∨
      review check_fb85eb19f931_22 e = .prohibited ↔ occurred check_fb85eb19f931_22 e :=
  event_iff check_fb85eb19f931_22 e
example : tests check_fb85eb19f931_22 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《上饶市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828f3a46bc4
原文节选
第十三条（节选）　起草法规草案应当进行调查研究，
正向行为及其限定核对
-/
def check_fd807b6b9127_13 : Rule :=
  ⟨"起草法规草案", .duty, none, "进行", "调查研究"⟩
theorem rule_fd807b6b9127_13 (e : Evidence) :
    review check_fd807b6b9127_13 e = .fulfilled ∨ review check_fd807b6b9127_13 e = .exercised ∨
      review check_fd807b6b9127_13 e = .prohibited ↔ occurred check_fd807b6b9127_13 e :=
  event_iff check_fd807b6b9127_13 e
example : tests check_fd807b6b9127_13 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
