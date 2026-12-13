import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《甘南藏族自治州住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6917019072934f6c3b61
原文节选
第六条（节选）　物业管理行业协会应当加强行业自律，
正向行为及其限定核对
-/
def check_594403bd1123_6 : Rule :=
  ⟨"物业管理行业协会", .duty, none, "加强", "行业自律"⟩
theorem rule_594403bd1123_6 (e : Evidence) :
    review check_594403bd1123_6 e = .fulfilled ∨ review check_594403bd1123_6 e = .exercised ∨
      review check_594403bd1123_6 e = .prohibited ↔ occurred check_594403bd1123_6 e :=
  event_iff check_594403bd1123_6 e
example : tests check_594403bd1123_6 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘南藏族自治州洮河流域生态保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0558d144a681a
原文节选
第二十九条（节选）　自治州人民政府水行政主管部门应当加强洮河及水电站库区防凌工作，
正向行为及其限定核对
-/
def check_276f5d20afaa_29 : Rule :=
  ⟨"自治州人民政府水行政主管部门", .duty, none, "加强", "洮河及水电站库区防凌工作"⟩
theorem rule_276f5d20afaa_29 (e : Evidence) :
    review check_276f5d20afaa_29 e = .fulfilled ∨ review check_276f5d20afaa_29 e = .exercised ∨
      review check_276f5d20afaa_29 e = .prohibited ↔ occurred check_276f5d20afaa_29 e :=
  event_iff check_276f5d20afaa_29 e
example : tests check_276f5d20afaa_29 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《甘南藏族自治州黄河文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1a9a7507a2ed5
原文节选
第十条（节选）　公民、法人和其他组织可以依法开展黄河文化资源的考察、收集与研究活动，
可选行为及其限定核对
-/
def check_730c99375a64_10 : Rule :=
  ⟨"公民、法人和其他组织", .option, (some "依法"), "开展", "黄河文化资源的考察、收集与研究活动"⟩
theorem rule_730c99375a64_10 (e : Evidence) :
    review check_730c99375a64_10 e = .fulfilled ∨ review check_730c99375a64_10 e = .exercised ∨
      review check_730c99375a64_10 e = .prohibited ↔ occurred check_730c99375a64_10 e :=
  event_iff check_730c99375a64_10 e
example : tests check_730c99375a64_10 =
    [.exercised, .outside, .pending, .unused, .pending, .unused, .pending, .unused, .pending,
     .unused, .pending, .unused, .unused] := by rfl

end LocalLaw.Supplement
