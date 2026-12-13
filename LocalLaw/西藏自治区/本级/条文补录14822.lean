import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第五十二条（节选）　演出业经营者应当保证演出的演员、节目、时间、场地等与广告宣传一致，
正向行为及其限定核对
-/
def check_eb986fca3ed3_52 : Rule :=
  ⟨"演出业经营者", .duty, none, "保证", "演出的演员、节目、时间、场地等与广告宣传一致"⟩
theorem rule_eb986fca3ed3_52 (e : Evidence) :
    review check_eb986fca3ed3_52 e = .fulfilled ∨ review check_eb986fca3ed3_52 e = .exercised ∨
      review check_eb986fca3ed3_52 e = .prohibited ↔ occurred check_eb986fca3ed3_52 e :=
  event_iff check_eb986fca3ed3_52 e
example : tests check_eb986fca3ed3_52 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
