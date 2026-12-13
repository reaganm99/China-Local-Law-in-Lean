import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《榆林市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914eebb1892743
原文节选
第五十七条（节选）　市地方性法规草案与本市其他的地方性法规相关规定不一致的，提案人应当予以说明并提出处理意见，
正向行为及其限定核对
-/
def check_ddab9aed31ca_57 : Rule :=
  ⟨"市地方性法规草案与本市其他的地方性法规相关规定不一致的，提案人", .duty, none, "予以", "说明并提出处理意见"⟩
theorem rule_ddab9aed31ca_57 (e : Evidence) :
    review check_ddab9aed31ca_57 e = .fulfilled ∨ review check_ddab9aed31ca_57 e = .exercised ∨
      review check_ddab9aed31ca_57 e = .prohibited ↔ occurred check_ddab9aed31ca_57 e :=
  event_iff check_ddab9aed31ca_57 e
example : tests check_ddab9aed31ca_57 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《榆林市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019feb0e03131bda
原文节选
第十四条（节选）　使用公共厕所，应当自觉维护公共厕所的清洁卫生，
正向行为及其限定核对
-/
def check_58291c31fa99_14 : Rule :=
  ⟨"使用公共厕所，", .duty, (some "自觉"), "维护", "公共厕所的清洁卫生"⟩
theorem rule_58291c31fa99_14 (e : Evidence) :
    review check_58291c31fa99_14 e = .fulfilled ∨ review check_58291c31fa99_14 e = .exercised ∨
      review check_58291c31fa99_14 e = .prohibited ↔ occurred check_58291c31fa99_14 e :=
  event_iff check_58291c31fa99_14 e
example : tests check_58291c31fa99_14 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《榆林市城镇生活饮用水二次供水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d1b5175f11303
原文节选
第二十一条（节选）　任何单位和个人不得危害二次供水设施安全，
禁止行为与对象同案核对
-/
def check_294fc514050a_21 : Rule :=
  ⟨"任何单位和个人", .ban, none, "危害", "二次供水设施安全"⟩
theorem rule_294fc514050a_21 (e : Evidence) :
    review check_294fc514050a_21 e = .fulfilled ∨ review check_294fc514050a_21 e = .exercised ∨
      review check_294fc514050a_21 e = .prohibited ↔ occurred check_294fc514050a_21 e :=
  event_iff check_294fc514050a_21 e
example : tests check_294fc514050a_21 =
    [.prohibited, .outside, .pending, .notTriggered, .pending, .notTriggered, .pending, .notTriggered, .pending,
     .prohibited, .prohibited, .notTriggered, .notTriggered] := by rfl

/- 《榆林市统万城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa019913cac9a35990
原文节选
第三条（节选）　统万城遗址保护应当贯彻国家文物工作方针，
正向行为及其限定核对
-/
def check_e57a31b82af3_3 : Rule :=
  ⟨"统万城遗址保护", .duty, none, "贯彻", "国家文物工作方针"⟩
theorem rule_e57a31b82af3_3 (e : Evidence) :
    review check_e57a31b82af3_3 e = .fulfilled ∨ review check_e57a31b82af3_3 e = .exercised ∨
      review check_e57a31b82af3_3 e = .prohibited ↔ occurred check_e57a31b82af3_3 e :=
  event_iff check_e57a31b82af3_3 e
example : tests check_e57a31b82af3_3 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
