import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第十二条（节选）　确实无法避免的，建设单位应当事先征得省气象主管机构的同意，
正向行为及其限定核对
-/
def check_39ea35ecfdcb_12 : Rule :=
  ⟨"确实无法避免的，建设单位", .duty, (some "事先"), "征得", "省气象主管机构的同意"⟩
theorem rule_39ea35ecfdcb_12 (e : Evidence) :
    review check_39ea35ecfdcb_12 e = .fulfilled ∨ review check_39ea35ecfdcb_12 e = .exercised ∨
      review check_39ea35ecfdcb_12 e = .prohibited ↔ occurred check_39ea35ecfdcb_12 e :=
  event_iff check_39ea35ecfdcb_12 e
example : tests check_39ea35ecfdcb_12 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

/- 《海南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01730d50347f2655
原文节选
第十五条（节选）　电视台应当保证播出质量，
正向行为及其限定核对
-/
def check_39ea35ecfdcb_15 : Rule :=
  ⟨"电视台", .duty, none, "保证", "播出质量"⟩
theorem rule_39ea35ecfdcb_15 (e : Evidence) :
    review check_39ea35ecfdcb_15 e = .fulfilled ∨ review check_39ea35ecfdcb_15 e = .exercised ∨
      review check_39ea35ecfdcb_15 e = .prohibited ↔ occurred check_39ea35ecfdcb_15 e :=
  event_iff check_39ea35ecfdcb_15 e
example : tests check_39ea35ecfdcb_15 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《海南省社会保障卡一卡通服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f12af43ad68a3
原文节选
第八条（节选）　国家和省人民政府确定应当使用社会保障卡的政府公共服务领域，
正向行为及其限定核对
-/
def check_9df6b84a995e_8 : Rule :=
  ⟨"国家和省人民政府确定", .duty, none, "使用", "社会保障卡的政府公共服务领域"⟩
theorem rule_9df6b84a995e_8 (e : Evidence) :
    review check_9df6b84a995e_8 e = .fulfilled ∨ review check_9df6b84a995e_8 e = .exercised ∨
      review check_9df6b84a995e_8 e = .prohibited ↔ occurred check_9df6b84a995e_8 e :=
  event_iff check_9df6b84a995e_8 e
example : tests check_9df6b84a995e_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
