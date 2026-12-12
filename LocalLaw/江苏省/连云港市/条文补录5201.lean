import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《连云港市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a56d2bf0e30c7
原文节选
第二十九条（节选）　教育、体育、文化广电和旅游、人力资源和社会保障等行政部门和残疾人联合会应当重视选拔培养残疾人文化、体育、艺术人才，组织残疾人参加国内外文化艺术交流和重大体育赛事，对有突出贡献的单位和个人按照国家和省有关规定给予表彰奖励。
两类引用要求核对
-/
def check_7040f54ed273_29 : Rule :=
  ⟨"教育、体育、文化广电和旅游、人力资源和社会保障等行政部门和残疾人联合会应当重视选拔培养残疾人文化、体育、艺术人才，组织残疾人参加国内外文化艺术交流和重大体育赛事，对有突出贡献的单位和个人", "按照国家和省有关规定", .national, (some .provincial), "给予表彰奖励"⟩
theorem rule_7040f54ed273_29 (e : Evidence) :
    review check_7040f54ed273_29 e = .conforms ↔ aligned check_7040f54ed273_29 e :=
  aligned_iff check_7040f54ed273_29 e
example : tests check_7040f54ed273_29 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第九条（节选）　各级总河长、河长的设立和调整，按照国家和省有关规定执行。
两类引用要求核对
-/
def check_57a5cf561ff8_9 : Rule :=
  ⟨"各级总河长、河长的设立和调整，", "按照国家和省有关规定", .national, (some .provincial), "执行"⟩
theorem rule_57a5cf561ff8_9 (e : Evidence) :
    review check_57a5cf561ff8_9 e = .conforms ↔ aligned check_57a5cf561ff8_9 e :=
  aligned_iff check_57a5cf561ff8_9 e
example : tests check_57a5cf561ff8_9 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《连云港市河长制工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08511e8823851
原文节选
第二十条（节选）　各级河长应当按照国家、省有关规定，对责任河湖开展定期或者不定期巡查。
两类引用要求核对
-/
def check_57a5cf561ff8_20 : Rule :=
  ⟨"各级河长应当", "按照国家、省有关规定", .national, (some .provincial), "对责任河湖开展定期或者不定期巡查"⟩
theorem rule_57a5cf561ff8_20 (e : Evidence) :
    review check_57a5cf561ff8_20 e = .conforms ↔ aligned check_57a5cf561ff8_20 e :=
  aligned_iff check_57a5cf561ff8_20 e
example : tests check_57a5cf561ff8_20 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《连云港市知识产权保护和促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19a29bb927d32
原文节选
第四十三条（节选）　对可能存在知识产权风险的重大产业规划以及利用财政性资金投资的重大经济科技项目，发展改革、工业和信息化、科学技术、商务、国有资产管理等部门按照国家和省有关规定组织开展知识产权分析评议，防范知识产权风险。
两类引用要求核对
-/
def check_6a915530506b_43 : Rule :=
  ⟨"对可能存在知识产权风险的重大产业规划以及利用财政性资金投资的重大经济科技项目，发展改革、工业和信息化、科学技术、商务、国有资产管理等部门", "按照国家和省有关规定", .national, (some .provincial), "组织开展知识产权分析评议，防范知识产权风险"⟩
theorem rule_6a915530506b_43 (e : Evidence) :
    review check_6a915530506b_43 e = .conforms ↔ aligned check_6a915530506b_43 e :=
  aligned_iff check_6a915530506b_43 e
example : tests check_6a915530506b_43 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
