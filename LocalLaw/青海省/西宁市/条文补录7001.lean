import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《西宁市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f3197ec77157f
原文节选
第二十八条（节选）　不符合本条例规定的饲养条件或者放弃饲养犬只的，养犬人应当将犬只转送符合本条例规定条件的个人、单位饲养或者送交犬只收容所。
条件与规范方向核对
-/
def check_b4919a16664c_28 : Rule :=
  ⟨"不符合本条例规定的饲养条件或者放弃饲养犬只", .condition, "养犬人", .duty, "将犬只转送符合本条例规定条件的个人、单位饲养或者送交犬只收容所"⟩
theorem rule_b4919a16664c_28 (e : Evidence) :
    (review check_b4919a16664c_28 e = .missing ∨ review check_b4919a16664c_28 e = .prohibited) ↔
    conflict check_b4919a16664c_28 e := conflict_iff check_b4919a16664c_28 e
example : tests check_b4919a16664c_28 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西宁市城乡规划管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f3fef06e76d1
原文节选
第三十四条（节选）　建设单位或者个人在城市规划区内进行临时建设的，应当由建设单位或个人提出申请，经村（社区）、乡（镇）或街道办事处、区人民政府逐级审核后报由市自然资源规划主管部门进行审批，发放（临时）建设工程规划许可证。
条件与规范方向核对
-/
def check_162beafa22b5_34 : Rule :=
  ⟨"建设单位或者个人在城市规划区内进行临时建设", .condition, "", .duty, "由建设单位或个人提出申请，经村（社区）、乡（镇）或街道办事处、区人民政府逐级审核后报由市自然资源规划主管部门进行审批，发放（临时）建设工程规划许可证"⟩
theorem rule_162beafa22b5_34 (e : Evidence) :
    (review check_162beafa22b5_34 e = .missing ∨ review check_162beafa22b5_34 e = .prohibited) ↔
    conflict check_162beafa22b5_34 e := conflict_iff check_162beafa22b5_34 e
example : tests check_162beafa22b5_34 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西宁市城市供水用水条例》
https://flk.npc.gov.cn/detail?id=ff8080816e885374016e8ba71e970330
原文节选
第三十一条（节选）　不符合国家标准的，由供水企业承担并负责更换注册水表，造成用户多缴水费的，供水企业应当退还多缴水费。
条件与规范方向核对
-/
def check_a9b90ffd6e59_31 : Rule :=
  ⟨"不符合国家标准的，由供水企业承担并负责更换注册水表，造成用户多缴水费", .condition, "供水企业", .duty, "退还多缴水费"⟩
theorem rule_a9b90ffd6e59_31 (e : Evidence) :
    (review check_a9b90ffd6e59_31 e = .missing ∨ review check_a9b90ffd6e59_31 e = .prohibited) ↔
    conflict check_a9b90ffd6e59_31 e := conflict_iff check_a9b90ffd6e59_31 e
example : tests check_a9b90ffd6e59_31 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西宁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196cda5087c3883
原文节选
第十六条（节选）　大气污染防治设施未经验收或者验收不合格的，主体工程不得投入生产或者使用。
条件与规范方向核对
-/
def check_28e72d5853b2_16 : Rule :=
  ⟨"大气污染防治设施未经验收或者验收不合格", .condition, "主体工程", .ban, "投入生产或者使用"⟩
theorem rule_28e72d5853b2_16 (e : Evidence) :
    (review check_28e72d5853b2_16 e = .missing ∨ review check_28e72d5853b2_16 e = .prohibited) ↔
    conflict check_28e72d5853b2_16 e := conflict_iff check_28e72d5853b2_16 e
example : tests check_28e72d5853b2_16 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第七条（节选）　自愿改革丧葬习俗的，他人不得干涉。
条件与规范方向核对
-/
def check_907ec1880fad_7 : Rule :=
  ⟨"自愿改革丧葬习俗", .condition, "他人", .ban, "干涉"⟩
theorem rule_907ec1880fad_7 (e : Evidence) :
    (review check_907ec1880fad_7 e = .missing ∨ review check_907ec1880fad_7 e = .prohibited) ↔
    conflict check_907ec1880fad_7 e := conflict_iff check_907ec1880fad_7 e
example : tests check_907ec1880fad_7 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《西宁市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179f404ed9176fe
原文节选
第二十五条（节选）　遗体火化后，殡仪馆应当通知丧属或者丧事承办人领取骨灰；
事项发生阶段核对
-/
def check_907ec1880fad_25 : Rule :=
  ⟨"遗体火化", .after, "殡仪馆", .duty, "通知丧属或者丧事承办人领取骨灰"⟩
theorem rule_907ec1880fad_25 (e : Evidence) :
    (review check_907ec1880fad_25 e = .missing ∨ review check_907ec1880fad_25 e = .prohibited) ↔
    conflict check_907ec1880fad_25 e := conflict_iff check_907ec1880fad_25 e
example : tests check_907ec1880fad_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .wrongPhase, .fulfilled] := by rfl

/- 《西宁市水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190e99f2e861f60
原文节选
第十一条（节选）　新设、改设或者扩大可能影响防洪、供水、堤防安全、河势稳定的排污口的，审批时应当征求有管辖权的水行政主管部门或者黄河流域管理机构的意见。
条件与规范方向核对
-/
def check_87d5b40165a1_11 : Rule :=
  ⟨"新设、改设或者扩大可能影响防洪、供水、堤防安全、河势稳定的排污口", .condition, "审批时", .duty, "征求有管辖权的水行政主管部门或者黄河流域管理机构的意见"⟩
theorem rule_87d5b40165a1_11 (e : Evidence) :
    (review check_87d5b40165a1_11 e = .missing ∨ review check_87d5b40165a1_11 e = .prohibited) ↔
    conflict check_87d5b40165a1_11 e := conflict_iff check_87d5b40165a1_11 e
example : tests check_87d5b40165a1_11 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《西宁市电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167e3135f2c44fb
原文节选
第三十四条（节选）　在安全检验合格有效期内的电梯，负责特种设备安全监督管理的部门接到故障举报，并且经确认故障影响安全运行的，应当要求电梯使用单位提前进行检验。
条件与规范方向核对
-/
def check_fa6a11f072a8_34 : Rule :=
  ⟨"在安全检验合格有效期内的电梯，负责特种设备安全监督管理的部门接到故障举报，并且经确认故障影响安全运行", .condition, "", .duty, "要求电梯使用单位提前进行检验"⟩
theorem rule_fa6a11f072a8_34 (e : Evidence) :
    (review check_fa6a11f072a8_34 e = .missing ∨ review check_fa6a11f072a8_34 e = .prohibited) ↔
    conflict check_fa6a11f072a8_34 e := conflict_iff check_fa6a11f072a8_34 e
example : tests check_fa6a11f072a8_34 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
