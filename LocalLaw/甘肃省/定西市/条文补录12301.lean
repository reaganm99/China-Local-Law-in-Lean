import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《定西市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191b728a6836cff
原文节选
第四十四条（节选）　单位自建的住宅楼房，尚未实行物业服务人管理的，可以依照法律、法规和国家有关规定，将相邻楼房作为一个物业管理区域，提供物业服务用房等条件，进行必要的改造，成立业主委员会或者物业管理委员会，依照本条例规定管理。
触发事实下的可选路径记录
-/
def check_a5538cdc7801_44 : Rule :=
  ⟨"单位自建的住宅楼房，尚未实行物业服务人管理的", "", "依照法律、法规和国家有关规定，将相邻楼房作为一个物业管理区域，提供物业服务用房等条件，进行必要的改造，成立业主委员会或者物业管理委员会，依照本条例规定管理", .condition, .option⟩
theorem rule_a5538cdc7801_44 (e : Evidence) :
    review check_a5538cdc7801_44 e = .selected ↔ e.scope = .yes ∧ e.facts check_a5538cdc7801_44.condition = .yes ∧
      e.sameSubject check_a5538cdc7801_44.subject = .yes ∧ stageFact check_a5538cdc7801_44 e = .yes ∧
      e.occurrence check_a5538cdc7801_44.action = .yes :=
  positive_iff check_a5538cdc7801_44 e
example : tests check_a5538cdc7801_44 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
