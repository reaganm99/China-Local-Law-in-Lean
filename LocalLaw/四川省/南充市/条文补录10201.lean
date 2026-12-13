import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第二十六条（节选）　违反本条例第十条规定，擅自改变城市绿地系统规划、绿化专项规划和绿线的，由市、县（市、区）城市园林绿化主管部门报同级人民政府撤销变更文件，并由相关部门对责任人进行处理。
同版引条前件
-/
def check_76e0923632b9_26 : Rule :=
  ⟨⟨"76e0923632b9", 10, 0, 0⟩, "擅自改变城市绿地系统规划、绿化专项规划和绿线的，由市、县（市、区）城市园林绿化主管部门报同级人民政府撤销变更文件，并由相关部门对责任人进行处理"⟩
theorem rule_76e0923632b9_26 (e : Evidence) :
    review check_76e0923632b9_26 e = .triggerMatched ↔
      e.basis = check_76e0923632b9_26.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_76e0923632b9_26.remainder = .yes :=
  trigger_iff check_76e0923632b9_26 e
example : tests check_76e0923632b9_26 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《南充市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd9bd45350cd
原文节选
第五十八条（节选）　违反本条例第二十二条规定，市、市辖区人民政府自然资源和规划部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，建设工程所在地市、市辖区人民政府可以责成有关部门采取查封施工现场、强制拆除等措施。
同版引条前件
-/
def check_cff42ec3936d_58 : Rule :=
  ⟨⟨"cff42ec3936d", 22, 0, 0⟩, "市、市辖区人民政府自然资源和规划部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，建设工程所在地市、市辖区人民政府可以责成有关部门采取查封施工现场、强制拆除等措施"⟩
theorem rule_cff42ec3936d_58 (e : Evidence) :
    review check_cff42ec3936d_58 e = .triggerMatched ↔
      e.basis = check_cff42ec3936d_58.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_cff42ec3936d_58.remainder = .yes :=
  trigger_iff check_cff42ec3936d_58 e
example : tests check_cff42ec3936d_58 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
