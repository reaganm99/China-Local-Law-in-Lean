import LocalLaw.Benchmarks

/- 对照原文核对依据、途径、需结合的情形或两端的特定关系。所引对象及行为均保留其内部限定。
主体、条件、时点、例外和完整含义依赖全文及外部事实，其他分句另核。
关系型要求核对原文指明的衔接、协调等关系。其他类型还核对是否采取了相应行动。
依据版本、比较对象或判断标准不明确时保留待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Benchmarks

/- 《阜新市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818196d397540197113b7e780900
原文节选
第五十二条（节选）　法制委员会、有关的专门委员会和常务委员会工作机构、办事机构，应当根据法规草案的内容，将法规草案发送相关领域的市人民代表大会代表、县（区）人民代表大会常务委员会以及有关机关、组织和专家征求意见。
遵照依据核对
-/
def check_d7aad9c26b2b_52 : Rule := ⟨"法制委员会、有关的专门委员会和常务委员会工作机构、办事机构，", .source, "根据", "法规草案的内容", "将法规草案发送相关领域的市人民代表大会代表、县（区）人民代表大会常务委员会以及有关机关、组织和专家征求意见"⟩
theorem rule_d7aad9c26b2b_52 (e : Evidence) :
    review check_d7aad9c26b2b_52 e = .met ↔ fulfilled check_d7aad9c26b2b_52 e :=
  met_iff check_d7aad9c26b2b_52 e
example : tests check_d7aad9c26b2b_52 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阜新市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b4ab87395ef1
原文节选
第十七条（节选）　市、县人民政府及其有关部门应当采取奖励、补助等措施，加大高层次人才引进力度，
明示途径核对
-/
def check_be9b4bb2d1ff_17 : Rule := ⟨"市、县人民政府及其有关部门", .means, "采取", "奖励、补助等措施", "加大高层次人才引进力度"⟩
theorem rule_be9b4bb2d1ff_17 (e : Evidence) :
    review check_be9b4bb2d1ff_17 e = .met ↔ fulfilled check_be9b4bb2d1ff_17 e :=
  met_iff check_be9b4bb2d1ff_17 e
example : tests check_be9b4bb2d1ff_17 =
    [.pending, .met, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《阜新市查海文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808176d83e4a0176dfd2a9680be0
原文节选
第十五条（节选）　文物行政主管部门应当按照管理权限，制定查海文化遗址保护应急预案，
遵照依据核对
-/
def check_f1358fea9ff0_15 : Rule := ⟨"文物行政主管部门", .source, "按照", "管理权限", "制定查海文化遗址保护应急预案"⟩
theorem rule_f1358fea9ff0_15 (e : Evidence) :
    review check_f1358fea9ff0_15 e = .met ↔ fulfilled check_f1358fea9ff0_15 e :=
  met_iff check_f1358fea9ff0_15 e
example : tests check_f1358fea9ff0_15 =
    [.met, .pending, .pending, .pending, .omitted, .pending, .mismatch, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
