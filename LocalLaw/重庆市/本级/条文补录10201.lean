import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《重庆市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179f5d52f0179f9fe5e21051a
原文节选
第五十三条（节选）　违反本条例第四十条规定，占用、拆除公共建筑和市政公用设施上建成的立体绿化或者未恢复原有立体绿化的，责令限期改正。
同版引条前件
-/
def check_11d468cecb90_53 : Rule :=
  ⟨⟨"11d468cecb90", 40, 0, 0⟩, "占用、拆除公共建筑和市政公用设施上建成的立体绿化或者未恢复原有立体绿化的，责令限期改正"⟩
theorem rule_11d468cecb90_53 (e : Evidence) :
    review check_11d468cecb90_53 e = .triggerMatched ↔
      e.basis = check_11d468cecb90_53.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_11d468cecb90_53.remainder = .yes :=
  trigger_iff check_11d468cecb90_53 e
example : tests check_11d468cecb90_53 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第五十五条（节选）　违反本条例第十一条规定，未经批准擅自变更房屋基本单元进行转让的，由规划自然资源、住房城乡建设等部门按照相关规定给予行政处罚。
同版引条前件
-/
def check_5ac1555f3637_55 : Rule :=
  ⟨⟨"5ac1555f3637", 11, 0, 0⟩, "未经批准擅自变更房屋基本单元进行转让的，由规划自然资源、住房城乡建设等部门按照相关规定给予行政处罚"⟩
theorem rule_5ac1555f3637_55 (e : Evidence) :
    review check_5ac1555f3637_55 e = .triggerMatched ↔
      e.basis = check_5ac1555f3637_55.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_5ac1555f3637_55.remainder = .yes :=
  trigger_iff check_5ac1555f3637_55 e
example : tests check_5ac1555f3637_55 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《重庆市实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172b60315840008
原文节选
第四十八条（节选）　违反本办法第十五条规定，新建、改建、扩建居民住宅区，未按照公共文化服务设施专项规划要求建设配套公共文化设施的，或者擅自改变居民住宅区配套公共文化设施用途的，由规划自然资源、城市管理等部门依据各自职责依法处理。
同版引条前件
-/
def check_e5e70d0fa486_48 : Rule :=
  ⟨⟨"e5e70d0fa486", 15, 0, 0⟩, "新建、改建、扩建居民住宅区，未按照公共文化服务设施专项规划要求建设配套公共文化设施的，或者擅自改变居民住宅区配套公共文化设施用途的，由规划自然资源、城市管理等部门依据各自职责依法处理"⟩
theorem rule_e5e70d0fa486_48 (e : Evidence) :
    review check_e5e70d0fa486_48 e = .triggerMatched ↔
      e.basis = check_e5e70d0fa486_48.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e5e70d0fa486_48.remainder = .yes :=
  trigger_iff check_e5e70d0fa486_48 e
example : tests check_e5e70d0fa486_48 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《重庆市实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdae5fb2bab
原文节选
第三十五条（节选）　违反本办法第二十三条规定，强制农业生产者使用农业技术，给农业生产者造成损失的，对直接责任者由所在单位或上级机关给予行政处分，并依法承担赔偿责任。
同版引条前件
-/
def check_103868b70616_35 : Rule :=
  ⟨⟨"103868b70616", 23, 0, 0⟩, "强制农业生产者使用农业技术，给农业生产者造成损失的，对直接责任者由所在单位或上级机关给予行政处分，并依法承担赔偿责任"⟩
theorem rule_103868b70616_35 (e : Evidence) :
    review check_103868b70616_35 e = .triggerMatched ↔
      e.basis = check_103868b70616_35.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_103868b70616_35.remainder = .yes :=
  trigger_iff check_103868b70616_35 e
example : tests check_103868b70616_35 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《重庆市特种设备安全条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a235994f76b52
原文节选
第五十九条（节选）　违反本条例第二十八条规定，使用不符合环境保护标准或者要求的锅炉，由特种设备安全监督管理部门、生态环境保护部门按照各自职责依据环境保护相关法律法规处罚。
同版引条前件
-/
def check_27101f8a98b3_59 : Rule :=
  ⟨⟨"27101f8a98b3", 28, 0, 0⟩, "使用不符合环境保护标准或者要求的锅炉，由特种设备安全监督管理部门、生态环境保护部门按照各自职责依据环境保护相关法律法规处罚"⟩
theorem rule_27101f8a98b3_59 (e : Evidence) :
    review check_27101f8a98b3_59 e = .triggerMatched ↔
      e.basis = check_27101f8a98b3_59.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_27101f8a98b3_59.remainder = .yes :=
  trigger_iff check_27101f8a98b3_59 e
example : tests check_27101f8a98b3_59 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《重庆市蚕种管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128696d962809
原文节选
第三十八条（节选）　违反本条例第十五条规定，未经批准新建或扩建蚕种场、蚕种冷库的，责令改正，并不得核发蚕种生产许可证、蚕种冷藏许可证或核准扩大蚕种生产、冷藏规模。
同版引条前件
-/
def check_bc4b0a915e8e_38 : Rule :=
  ⟨⟨"bc4b0a915e8e", 15, 0, 0⟩, "未经批准新建或扩建蚕种场、蚕种冷库的，责令改正，并不得核发蚕种生产许可证、蚕种冷藏许可证或核准扩大蚕种生产、冷藏规模"⟩
theorem rule_bc4b0a915e8e_38 (e : Evidence) :
    review check_bc4b0a915e8e_38 e = .triggerMatched ↔
      e.basis = check_bc4b0a915e8e_38.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_bc4b0a915e8e_38.remainder = .yes :=
  trigger_iff check_bc4b0a915e8e_38 e
example : tests check_bc4b0a915e8e_38 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
