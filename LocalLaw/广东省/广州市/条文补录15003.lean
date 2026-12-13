import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《广州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e95532c2033e0
原文节选
第二十四条（节选）　网络运营者应当依法建立健全服务规则和管理制度，
正向行为及其限定核对
-/
def check_139a36455d9b_24 : Rule :=
  ⟨"网络运营者", .duty, (some "依法"), "建立健全", "服务规则和管理制度"⟩
theorem rule_139a36455d9b_24 (e : Evidence) :
    review check_139a36455d9b_24 e = .fulfilled ∨ review check_139a36455d9b_24 e = .exercised ∨
      review check_139a36455d9b_24 e = .prohibited ↔ occurred check_139a36455d9b_24 e :=
  event_iff check_139a36455d9b_24 e
example : tests check_139a36455d9b_24 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .missing, .pending, .missing, .missing] := by rfl

end LocalLaw.Supplement
