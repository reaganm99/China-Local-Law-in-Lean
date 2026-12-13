import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第四十五条（节选）　乡、民族乡、镇人民代表大会代表，在出席本级人民代表大会会议和执行代表职务时，国家应当给予物质上的补贴和便利。
事项发生阶段核对
-/
def check_9b97a36c3f65_45 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会代表，在出席本级人民代表大会会议和执行代表职务", .during, "国家", .duty, "给予物质上的补贴和便利"⟩
theorem rule_9b97a36c3f65_45 (e : Evidence) :
    (review check_9b97a36c3f65_45 e = .missing ∨ review check_9b97a36c3f65_45 e = .prohibited) ↔
    conflict check_9b97a36c3f65_45 e := conflict_iff check_9b97a36c3f65_45 e
example : tests check_9b97a36c3f65_45 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第三十九条（节选）　常务委员会会议审议议案和有关报告时，有关机关负责人或者相关负责人员应当到会听取意见，回答询问。
事项发生阶段核对
-/
def check_e2000a668a9f_39 : Rule :=
  ⟨"常务委员会会议审议议案和有关报告", .during, "有关机关负责人或者相关负责人员", .duty, "到会听取意见，回答询问"⟩
theorem rule_e2000a668a9f_39 (e : Evidence) :
    (review check_e2000a668a9f_39 e = .missing ∨ review check_e2000a668a9f_39 e = .prohibited) ↔
    conflict check_e2000a668a9f_39 e := conflict_iff check_e2000a668a9f_39 e
example : tests check_e2000a668a9f_39 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第二十条（节选）　以具有土地使用年限的房地产抵押的，其抵押期限应当为土地出让合同规定的使用年限减去已使用年限的剩余年限。
条件与规范方向核对
-/
def check_fbe7b8f32a14_20 : Rule :=
  ⟨"以具有土地使用年限的房地产抵押", .condition, "其抵押期限", .duty, "为土地出让合同规定的使用年限减去已使用年限的剩余年限"⟩
theorem rule_fbe7b8f32a14_20 (e : Evidence) :
    (review check_fbe7b8f32a14_20 e = .missing ∨ review check_fbe7b8f32a14_20 e = .prohibited) ↔
    conflict check_fbe7b8f32a14_20 e := conflict_iff check_fbe7b8f32a14_20 e
example : tests check_fbe7b8f32a14_20 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《青海省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104a82a65fbf
原文节选
第二十五条（节选）　售出的产品发现有不符合产品质量标准或者合同标明的质量状况的，销售者应当承担包修、包换、包退或者赔偿责任。
条件与规范方向核对
-/
def check_21f017c20b8f_25 : Rule :=
  ⟨"售出的产品发现有不符合产品质量标准或者合同标明的质量状况", .condition, "销售者", .duty, "承担包修、包换、包退或者赔偿责任"⟩
theorem rule_21f017c20b8f_25 (e : Evidence) :
    (review check_21f017c20b8f_25 e = .missing ∨ review check_21f017c20b8f_25 e = .prohibited) ↔
    conflict check_21f017c20b8f_25 e := conflict_iff check_21f017c20b8f_25 e
example : tests check_21f017c20b8f_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《青海省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0475c5b417567
原文节选
第三十三条（节选）　代表不在原选区居住或者不在原选举单位所在地工作的，每年应当回原选区或者原选举单位至少参加一次代表活动。
条件与规范方向核对
-/
def check_934efe060df5_33 : Rule :=
  ⟨"代表不在原选区居住或者不在原选举单位所在地工作", .condition, "每年", .duty, "回原选区或者原选举单位至少参加一次代表活动"⟩
theorem rule_934efe060df5_33 (e : Evidence) :
    (review check_934efe060df5_33 e = .missing ∨ review check_934efe060df5_33 e = .prohibited) ↔
    conflict check_934efe060df5_33 e := conflict_iff check_934efe060df5_33 e
example : tests check_934efe060df5_33 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第四十一条（节选）　罢免要求未能获得通过的，六个月内不得以同一事实和理由再次提出罢免要求。
条件与规范方向核对
-/
def check_a93a589f7836_41 : Rule :=
  ⟨"罢免要求未能获得通过", .condition, "六个月内", .ban, "以同一事实和理由再次提出罢免要求"⟩
theorem rule_a93a589f7836_41 (e : Evidence) :
    (review check_a93a589f7836_41 e = .missing ∨ review check_a93a589f7836_41 e = .prohibited) ↔
    conflict check_a93a589f7836_41 e := conflict_iff check_a93a589f7836_41 e
example : tests check_a93a589f7836_41 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《青海省电信设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174108071b75e78
原文节选
第十六条（节选）　有关单位或者部门规划建设项目时，应当事先通知省电信管理机构和电信业务经营者，协商预留电信管线等事宜。
事项发生阶段核对
-/
def check_78c568db1442_16 : Rule :=
  ⟨"有关单位或者部门规划建设项目", .during, "", .duty, "事先通知省电信管理机构和电信业务经营者，协商预留电信管线等事宜"⟩
theorem rule_78c568db1442_16 (e : Evidence) :
    (review check_78c568db1442_16 e = .missing ∨ review check_78c568db1442_16 e = .prohibited) ↔
    conflict check_78c568db1442_16 e := conflict_iff check_78c568db1442_16 e
example : tests check_78c568db1442_16 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第十八条（节选）　未明确电梯使用单位的，电梯不得投入使用。
条件与规范方向核对
-/
def check_f59bb485620d_18 : Rule :=
  ⟨"未明确电梯使用单位", .condition, "电梯", .ban, "投入使用"⟩
theorem rule_f59bb485620d_18 (e : Evidence) :
    (review check_f59bb485620d_18 e = .missing ∨ review check_f59bb485620d_18 e = .prohibited) ↔
    conflict check_f59bb485620d_18 e := conflict_iff check_f59bb485620d_18 e
example : tests check_f59bb485620d_18 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第十六条（节选）　有独立生活能力的成年子女或者其他亲属要求老年人经济资助的，老年人有权拒绝。
条件与规范方向核对
-/
def check_c62b7ada4f1a_16 : Rule :=
  ⟨"有独立生活能力的成年子女或者其他亲属要求老年人经济资助", .condition, "老年人", .right, "拒绝"⟩
theorem rule_c62b7ada4f1a_16 (e : Evidence) :
    (review check_c62b7ada4f1a_16 e = .missing ∨ review check_c62b7ada4f1a_16 e = .prohibited) ↔
    conflict check_c62b7ada4f1a_16 e := conflict_iff check_c62b7ada4f1a_16 e
example : tests check_c62b7ada4f1a_16 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

/- 《青海省行政许可监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e99a6e0a651ec
原文节选
第二十条（节选）　实施行政许可，依法需要委托中介服务机构开展技术审查、论证、评估、评价、检验、检测、鉴证、鉴定、证明、咨询、实验等中介服务的，行政许可实施机关不得指定或者变相指定人员、机构。
条件与规范方向核对
-/
def check_3b67ee5ada2f_20 : Rule :=
  ⟨"实施行政许可，依法需要委托中介服务机构开展技术审查、论证、评估、评价、检验、检测、鉴证、鉴定、证明、咨询、实验等中介服务", .condition, "行政许可实施机关", .ban, "指定或者变相指定人员、机构"⟩
theorem rule_3b67ee5ada2f_20 (e : Evidence) :
    (review check_3b67ee5ada2f_20 e = .missing ∨ review check_3b67ee5ada2f_20 e = .prohibited) ↔
    conflict check_3b67ee5ada2f_20 e := conflict_iff check_3b67ee5ada2f_20 e
example : tests check_3b67ee5ada2f_20 =
    [.prohibited, .clear, .pending, .outside, .pending, .inactive, .pending,
     .prohibited, .prohibited, .prohibited, .prohibited, .prohibited] := by rfl

/- 《青海省非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd36fcc119d4
原文节选
第十六条（节选）　不出具财政票据的，缴款人有权拒绝缴款。
条件与规范方向核对
-/
def check_a90a90ede142_16 : Rule :=
  ⟨"不出具财政票据", .condition, "缴款人", .right, "拒绝缴款"⟩
theorem rule_a90a90ede142_16 (e : Evidence) :
    (review check_a90a90ede142_16 e = .missing ∨ review check_a90a90ede142_16 e = .prohibited) ↔
    conflict check_a90a90ede142_16 e := conflict_iff check_a90a90ede142_16 e
example : tests check_a90a90ede142_16 =
    [.exercised, .unexercised, .pending, .outside, .pending, .inactive, .pending,
     .exercised, .exercised, .exercised, .exercised, .exercised] := by rfl

end LocalLaw.Supplement
