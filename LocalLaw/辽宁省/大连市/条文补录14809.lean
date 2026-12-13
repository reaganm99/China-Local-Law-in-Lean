import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《大连市海洋环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01747bc588340b1b
原文节选
第四十条（节选）　港口、码头、装卸站以及从事船舶修造、打捞、拆解等作业活动的单位应当制定有关安全营运和防治污染的管理制度，
正向行为及其限定核对
-/
def check_5dad91f0e2d5_40 : Rule :=
  ⟨"港口、码头、装卸站以及从事船舶修造、打捞、拆解等作业活动的单位", .duty, none, "制定", "有关安全营运和防治污染的管理制度"⟩
theorem rule_5dad91f0e2d5_40 (e : Evidence) :
    review check_5dad91f0e2d5_40 e = .fulfilled ∨ review check_5dad91f0e2d5_40 e = .exercised ∨
      review check_5dad91f0e2d5_40 e = .prohibited ↔ occurred check_5dad91f0e2d5_40 e :=
  event_iff check_5dad91f0e2d5_40 e
example : tests check_5dad91f0e2d5_40 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
