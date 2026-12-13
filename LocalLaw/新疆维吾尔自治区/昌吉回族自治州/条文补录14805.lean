import LocalLaw.QualifiedEvents

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《昌吉回族自治州平安建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191bcbdd8876f53
原文节选
第十条（节选）　金融机构、非银行支付机构应当建立健全内部管理制度，
正向行为及其限定核对
-/
def check_81200a7c2e1b_10 : Rule :=
  ⟨"金融机构、非银行支付机构", .duty, none, "建立健全", "内部管理制度"⟩
theorem rule_81200a7c2e1b_10 (e : Evidence) :
    review check_81200a7c2e1b_10 e = .fulfilled ∨ review check_81200a7c2e1b_10 e = .exercised ∨
      review check_81200a7c2e1b_10 e = .prohibited ↔ occurred check_81200a7c2e1b_10 e :=
  event_iff check_81200a7c2e1b_10 e
example : tests check_81200a7c2e1b_10 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement
