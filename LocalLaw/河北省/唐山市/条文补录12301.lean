import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《唐山市农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287185e82f98
原文节选
第十一条（节选）　农村集体资产经营采取所有权与经营权分离方式的，应当依法签订书面合同。
触发事实下的义务记录
-/
def check_0ddfff664a6d_11 : Rule :=
  ⟨"农村集体资产经营采取所有权与经营权分离方式的", "", "依法签订书面合同", .condition, .duty⟩
theorem rule_0ddfff664a6d_11 (e : Evidence) :
    review check_0ddfff664a6d_11 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_0ddfff664a6d_11.condition = .yes ∧
      e.sameSubject check_0ddfff664a6d_11.subject = .yes ∧ stageFact check_0ddfff664a6d_11 e = .yes ∧
      e.occurrence check_0ddfff664a6d_11.action = .yes :=
  positive_iff check_0ddfff664a6d_11 e
example : tests check_0ddfff664a6d_11 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
