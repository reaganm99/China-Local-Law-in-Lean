import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第十九条（节选）　因地下建设项目的特殊性，没有相应技术标准规范或者现行有关技术标准规范不能满足地下空间开发利用需求的，可以由相关主管部门组织专家按照最有利于安全和环境保护的原则进行论证评估，其结论作为重要技术参考。
触发事实下的可选路径记录
-/
def check_6af9e89ced0c_19 : Rule :=
  ⟨"因地下建设项目的特殊性，没有相应技术标准规范或者现行有关技术标准规范不能满足地下空间开发利用需求的", "", "由相关主管部门组织专家按照最有利于安全和环境保护的原则进行论证评估，其结论作为重要技术参考", .condition, .option⟩
theorem rule_6af9e89ced0c_19 (e : Evidence) :
    review check_6af9e89ced0c_19 e = .selected ↔ e.scope = .yes ∧ e.facts check_6af9e89ced0c_19.condition = .yes ∧
      e.sameSubject check_6af9e89ced0c_19.subject = .yes ∧ stageFact check_6af9e89ced0c_19 e = .yes ∧
      e.occurrence check_6af9e89ced0c_19.action = .yes :=
  positive_iff check_6af9e89ced0c_19 e
example : tests check_6af9e89ced0c_19 =
    [.selected, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .notSelected, .pending, .selected, .selected, .selected, .selected] := by rfl

end LocalLaw.Supplement
