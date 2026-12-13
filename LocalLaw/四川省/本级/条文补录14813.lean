import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第二十四条（节选）　技术创新中介机构承担政府委托工作的，应当接受委托部门的监管，并按独立、公正、公平、公开的原则提供相应服务。
完整前件与应办分支
-/
def check_6672fb9fa0a5_24 : Rule :=
  ⟨"技术创新中介机构承担政府委托工作的", "应当接受委托部门的监管，并按独立、公正、公平、公开的原则提供相应服务", .duty⟩
theorem rule_6672fb9fa0a5_24 (e : Evidence) :
    applyRule check_6672fb9fa0a5_24 e = result check_6672fb9fa0a5_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6672fb9fa0a5_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6672fb9fa0a5_24.response = .yes :=
  triggered_iff check_6672fb9fa0a5_24 e
example : tests check_6672fb9fa0a5_24 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第四十一条（节选）　未按照本条例规定取得选址意见书或者选址意见书过期的，有关部门不得批准或者核准建设项目。
完整前件与禁止分支
-/
def check_8797dac80494_41 : Rule :=
  ⟨"未按照本条例规定取得选址意见书或者选址意见书过期的", "有关部门不得批准或者核准建设项目", .ban⟩
theorem rule_8797dac80494_41 (e : Evidence) :
    applyRule check_8797dac80494_41 e = result check_8797dac80494_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8797dac80494_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8797dac80494_41.response = .yes :=
  triggered_iff check_8797dac80494_41 e
example : tests check_8797dac80494_41 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第六十九条（节选）　在选址意见书、建设用地规划许可证、建设工程规划许可证或者乡村建设规划许可证发放后有效期内，因依法修改城乡规划给被许可人合法权益造成损失的，应当依法给予补偿。
完整前件与应办分支
-/
def check_8797dac80494_69 : Rule :=
  ⟨"在选址意见书、建设用地规划许可证、建设工程规划许可证或者乡村建设规划许可证发放后有效期内，因依法修改城乡规划给被许可人合法权益造成损失的", "应当依法给予补偿", .duty⟩
theorem rule_8797dac80494_69 (e : Evidence) :
    applyRule check_8797dac80494_69 e = result check_8797dac80494_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8797dac80494_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8797dac80494_69.response = .yes :=
  triggered_iff check_8797dac80494_69 e
example : tests check_8797dac80494_69 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省村镇供水条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813204e53ab
原文节选
第十四条（节选）　建筑高度对水压要求超过村镇供水水压标准的，建设单位应当配套建设符合相关技术标准、规范的二次供水设施，并报水行政主管部门进行技术审查。
完整前件与应办分支
-/
def check_1bf635de57c3_14 : Rule :=
  ⟨"建筑高度对水压要求超过村镇供水水压标准的", "建设单位应当配套建设符合相关技术标准、规范的二次供水设施，并报水行政主管部门进行技术审查", .duty⟩
theorem rule_1bf635de57c3_14 (e : Evidence) :
    applyRule check_1bf635de57c3_14 e = result check_1bf635de57c3_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1bf635de57c3_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1bf635de57c3_14.response = .yes :=
  triggered_iff check_1bf635de57c3_14 e
example : tests check_1bf635de57c3_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第四十五条（节选）　违反本条例规定的行为，法律、行政法规已有规定的，从其规定。
完整前件与适用依据分支
-/
def check_b96fa3783d71_45 : Rule :=
  ⟨"违反本条例规定的行为，法律、行政法规已有规定的", "从其规定", .referral⟩
theorem rule_b96fa3783d71_45 (e : Evidence) :
    applyRule check_b96fa3783d71_45 e = result check_b96fa3783d71_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b96fa3783d71_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b96fa3783d71_45.response = .yes :=
  triggered_iff check_b96fa3783d71_45 e
example : tests check_b96fa3783d71_45 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省涉及国家安全事项的建设项目管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d118355652b
原文节选
第九条（节选）　土地所有权人拟出让、出租安全控制区域内集体经营性建设用地使用权的，市（州）、县（市、区）人民政府自然资源部门在编制用地规划条件时应当征求市（州）国家安全机关的意见。
完整前件与应办分支
-/
def check_728a3ac85c09_9 : Rule :=
  ⟨"土地所有权人拟出让、出租安全控制区域内集体经营性建设用地使用权的", "市（州）、县（市、区）人民政府自然资源部门在编制用地规划条件时应当征求市（州）国家安全机关的意见", .duty⟩
theorem rule_728a3ac85c09_9 (e : Evidence) :
    applyRule check_728a3ac85c09_9 e = result check_728a3ac85c09_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_728a3ac85c09_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_728a3ac85c09_9.response = .yes :=
  triggered_iff check_728a3ac85c09_9 e
example : tests check_728a3ac85c09_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第六条（节选）　经批准养犬的，由批准机关发给准养证书。
完整前件与指定办理分支
-/
def check_875c5f4972a4_6 : Rule :=
  ⟨"经批准养犬的", "由批准机关发给准养证书", .assignment⟩
theorem rule_875c5f4972a4_6 (e : Evidence) :
    applyRule check_875c5f4972a4_6 e = result check_875c5f4972a4_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_875c5f4972a4_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_875c5f4972a4_6.response = .yes :=
  triggered_iff check_875c5f4972a4_6 e
example : tests check_875c5f4972a4_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《四川省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb801890b84da9a5fe6
原文节选
第七条（节选）　对有关行业、领域的食品安全监督管理职责不明确的，由县级以上地方人民政府按照业务相近的原则确定监督管理部门。
完整前件与指定办理分支
-/
def check_d040942681ff_7 : Rule :=
  ⟨"对有关行业、领域的食品安全监督管理职责不明确的", "由县级以上地方人民政府按照业务相近的原则确定监督管理部门", .assignment⟩
theorem rule_d040942681ff_7 (e : Evidence) :
    applyRule check_d040942681ff_7 e = result check_d040942681ff_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d040942681ff_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d040942681ff_7.response = .yes :=
  triggered_iff check_d040942681ff_7 e
example : tests check_d040942681ff_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
