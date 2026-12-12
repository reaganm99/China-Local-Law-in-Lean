import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《长治市城市照明管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179cab7c2dd1101
原文节选
第三十三条（节选）　建设和维护城市照明设施，应当优先采用高效节能产品和节能控制技术，
履行方式限定核对
-/
def check_d4a65dce4aa6_33 : Rule :=
  ⟨"建设和维护城市照明设施，应当", "采用高效节能产品和节能控制技术", .priority, none⟩
theorem rule_d4a65dce4aa6_33 (e : Evidence) :
    review check_d4a65dce4aa6_33 e = .met ↔ fulfilled check_d4a65dce4aa6_33 e :=
  met_iff check_d4a65dce4aa6_33 e
example : tests check_d4a65dce4aa6_33 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长治市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b746ecf79a4
原文节选
第二十九条（节选）　市场监督管理部门应当每年制定安全监督检查计划，
履行时间限定核对
-/
def check_c8d1b7493e21_29 : Rule :=
  ⟨"市场监督管理部门应当", "制定安全监督检查计划", .annual, none⟩
theorem rule_c8d1b7493e21_29 (e : Evidence) :
    review check_c8d1b7493e21_29 e = .met ↔ fulfilled check_c8d1b7493e21_29 e :=
  met_iff check_c8d1b7493e21_29 e
example : tests check_c8d1b7493e21_29 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长治市见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dd4eb066547d9
原文节选
第三十七条（节选）　市、县（区）人民政府对符合经济适用住房或者廉租住房、公共租赁住房保障条件的见义勇为人员家庭，应当优先配售、配租；
履行方式限定核对
-/
def check_510a1c28f8af_37 : Rule :=
  ⟨"市、县（区）人民政府对符合经济适用住房或者廉租住房、公共租赁住房保障条件的见义勇为人员家庭，应当", "配售、配租", .priority, none⟩
theorem rule_510a1c28f8af_37 (e : Evidence) :
    review check_510a1c28f8af_37 e = .met ↔ fulfilled check_510a1c28f8af_37 e :=
  met_iff check_510a1c28f8af_37 e
example : tests check_510a1c28f8af_37 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《长治市辛安泉饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01941b84ede7685d
原文节选
第二十四条（节选）　市人民政府应当优先保障城乡居民生活用水，
履行方式限定核对
-/
def check_2d76088cec0c_24 : Rule :=
  ⟨"市人民政府应当", "保障城乡居民生活用水", .priority, none⟩
theorem rule_2d76088cec0c_24 (e : Evidence) :
    review check_2d76088cec0c_24 e = .met ↔ fulfilled check_2d76088cec0c_24 e :=
  met_iff check_2d76088cec0c_24 e
example : tests check_2d76088cec0c_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
