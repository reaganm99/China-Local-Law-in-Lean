import LocalLaw.EventCriteria

/- 仅核对这一句的触发事实和指定场合内的行为记录。依全文在外部核实地域、主体、完整前提、例外及其他限定。
“时”按所述场合核对。“前”“后”按外部已核实的同一事件顺序核对。仅列条件时不额外推定先后。
主体栏保留从分隔符至规范词的文字，省略的主语及共同成分须依上下文还原。义务记录欠缺不自动推定已逾期，
未采用可选路径不算违反义务。本句以外的条件、责任或办理结果另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventCriteria
open LocalLaw.Conditional (Fact)

/- 《汕头市噪声污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20b58441b161a
原文节选
第十一条（节选）　因浇灌混凝土不宜留施工缝的作业和为保证工程质量需要的冲孔、钻孔桩成型及其他特殊情况，确需在每日的二十二时至次日六时连续施工作业的，应当取得住房和城乡建设、生态环境主管部门或者市、区（县）人民政府指定的部门的证明，并在施工现场显著位置公示或者以其他方式公告附近居民。
触发事实下的义务记录
-/
def check_5c10fbd45c80_11 : Rule :=
  ⟨"因浇灌混凝土不宜留施工缝的作业和为保证工程质量需要的冲孔、钻孔桩成型及其他特殊情况，确需在每日的二十二时至次日六时连续施工作业的", "", "取得住房和城乡建设、生态环境主管部门或者市、区（县）人民政府指定的部门的证明，并在施工现场显著位置公示或者以其他方式公告附近居民", .condition, .duty⟩
theorem rule_5c10fbd45c80_11 (e : Evidence) :
    review check_5c10fbd45c80_11 e = .dutyRecorded ↔ e.scope = .yes ∧ e.facts check_5c10fbd45c80_11.condition = .yes ∧
      e.sameSubject check_5c10fbd45c80_11.subject = .yes ∧ stageFact check_5c10fbd45c80_11 e = .yes ∧
      e.occurrence check_5c10fbd45c80_11.action = .yes :=
  positive_iff check_5c10fbd45c80_11 e
example : tests check_5c10fbd45c80_11 =
    [.dutyRecorded, .outside, .pending, .notTriggered, .pending, .otherSubject, .pending,
     .dutyAbsent, .pending, .dutyRecorded, .dutyRecorded, .dutyRecorded, .dutyRecorded] := by rfl

end LocalLaw.Supplement
