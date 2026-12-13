import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区国家建设项目审计监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20175115d2d9a2e4c
原文节选
第十八条（节选）　违反本条例第十三条第一款规定，未在规定时间内向审计机关提请竣工决算审计的，由审计机关责令限期改正，逾期不改正的，对负有直接责任的主管人员和其他直接责任人员，依法追究行政责任。
同版引款前件
-/
def check_4d7b8990ed61_18 : Rule :=
  ⟨⟨"4d7b8990ed61", 13, 1, 0⟩, "未在规定时间内向审计机关提请竣工决算审计的，由审计机关责令限期改正，逾期不改正的，对负有直接责任的主管人员和其他直接责任人员，依法追究行政责任"⟩
theorem rule_4d7b8990ed61_18 (e : Evidence) :
    review check_4d7b8990ed61_18 e = .triggerMatched ↔
      e.basis = check_4d7b8990ed61_18.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_4d7b8990ed61_18.remainder = .yes :=
  trigger_iff check_4d7b8990ed61_18 e
example : tests check_4d7b8990ed61_18 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《新疆维吾尔自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec9c6a19c344e
原文节选
第二十三条（节选）　违反本办法第十五条规定，在禁渔区和季节性禁渔期内销售、收购非法捕捞的水产品的，由县级以上人民政府渔业行政主管部门或者渔政监督管理机构进行调查，对于在禁渔区、禁渔期内捕捞水产品的，没收渔获物和违法所得，并处以5万元以下罚款。
同版引条前件
-/
def check_671a464ead47_23 : Rule :=
  ⟨⟨"671a464ead47", 15, 0, 0⟩, "在禁渔区和季节性禁渔期内销售、收购非法捕捞的水产品的，由县级以上人民政府渔业行政主管部门或者渔政监督管理机构进行调查，对于在禁渔区、禁渔期内捕捞水产品的，没收渔获物和违法所得，并处以5万元以下罚款"⟩
theorem rule_671a464ead47_23 (e : Evidence) :
    review check_671a464ead47_23 e = .triggerMatched ↔
      e.basis = check_671a464ead47_23.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_671a464ead47_23.remainder = .yes :=
  trigger_iff check_671a464ead47_23 e
example : tests check_671a464ead47_23 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
