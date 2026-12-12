import LocalLaw.JointSteps

/- 仅核对同一场景的两项行为。主体、条件、例外、连接词含义及时间关系须结合上下文核实。
后段为“不得”时以禁止的行为发生为肯定事实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointSteps

/- 《宁德市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbd91c5560b47
原文节选
第八条（节选）　本市各级人民政府及有关部门、人民法院、人民检察院依法落实重大决策社会稳定风险评估机制，对涉及群众切身利益或者可能影响社会稳定、公共安全等方面的重大决策事项，应当在决策前进行社会稳定风险评估，并制定矛盾纠纷预防措施和处置预案。
同案两步履行核对
-/
def check_cc412dd96e5b_8 : Rule :=
  ⟨"本市各级人民政府及有关部门、人民法院、人民检察院依法落实重大决策社会稳定风险评估机制，对涉及群众切身利益或者可能影响社会稳定、公共安全等方面的重大决策事项，应当", "在决策前进行社会稳定风险评估", "并", "制定矛盾纠纷预防措施和处置预案", .must⟩
theorem rule_cc412dd96e5b_8 (e : Evidence) :
    review check_cc412dd96e5b_8 e = .met ↔ complete check_cc412dd96e5b_8 e :=
  met_iff check_cc412dd96e5b_8 e
example : tests check_cc412dd96e5b_8 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《宁德市红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e062f9fd29c4
原文节选
第十一条（节选）　尚未登记公布为文物的不可移动红色文化遗存，因重大公共利益需要进行异地保护的，建设单位应当制定迁移异地保护方案，并征求相关主管部门意见。
同案两步履行核对
-/
def check_1ba834c66766_11 : Rule :=
  ⟨"尚未登记公布为文物的不可移动红色文化遗存，因重大公共利益需要进行异地保护的，建设单位应当", "制定迁移异地保护方案", "并", "征求相关主管部门意见", .must⟩
theorem rule_1ba834c66766_11 (e : Evidence) :
    review check_1ba834c66766_11 e = .met ↔ complete check_1ba834c66766_11 e :=
  met_iff check_1ba834c66766_11 e
example : tests check_1ba834c66766_11 =
    [.met, .missingSecond, .missingFirst, .bothFail, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

/- 《宁德市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19bab34a30cc4
原文节选
第十八条（节选）　污染防治设施应当符合经批准的生态环境影响报告书、生态环境影响报告表的要求，不得擅自拆除或者闲置。
同案履行及禁止核对
-/
def check_d7fa16089cf9_18 : Rule :=
  ⟨"污染防治设施应当", "符合经批准的生态环境影响报告书、生态环境影响报告表的要求", "不得", "擅自拆除或者闲置", .mustNot⟩
theorem rule_d7fa16089cf9_18 (e : Evidence) :
    review check_d7fa16089cf9_18 e = .met ↔ complete check_d7fa16089cf9_18 e :=
  met_iff check_d7fa16089cf9_18 e
example : tests check_d7fa16089cf9_18 =
    [.prohibited, .met, .bothFail, .missingFirst, .pending, .pending, .missingFirst, .pending,
     .outside, .pending, .unrelated, .pending] := by rfl

end LocalLaw.Supplement
