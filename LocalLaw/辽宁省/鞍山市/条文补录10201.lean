import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《鞍山市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8c64af41285
原文节选
第四十四条（节选）　违反本条例第三十五条第一款规定，造成环卫设施损坏、丢失或者影响使用功能的，市容和环境卫生行政主管部门除责令其恢复原状，赔偿损失外，并可处以罚款。
同版引款前件
-/
def check_04c0d6be4552_44 : Rule :=
  ⟨⟨"04c0d6be4552", 35, 1, 0⟩, "造成环卫设施损坏、丢失或者影响使用功能的，市容和环境卫生行政主管部门除责令其恢复原状，赔偿损失外，并可处以罚款"⟩
theorem rule_04c0d6be4552_44 (e : Evidence) :
    review check_04c0d6be4552_44 e = .triggerMatched ↔
      e.basis = check_04c0d6be4552_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_04c0d6be4552_44.remainder = .yes :=
  trigger_iff check_04c0d6be4552_44 e
example : tests check_04c0d6be4552_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《鞍山市城市房产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fa61f03b2a
原文节选
第三十三条（节选）　违反本条例第十二条规定，未将物业管理办公用房、自行车棚、停车场、车库等共用设施设备和共用场地移交给物业管理委员会的，按《辽宁省城市住宅区物业管理条例》有关规定处罚。
同版引条前件
-/
def check_0b7d940cc60a_33 : Rule :=
  ⟨⟨"0b7d940cc60a", 12, 0, 0⟩, "未将物业管理办公用房、自行车棚、停车场、车库等共用设施设备和共用场地移交给物业管理委员会的，按《辽宁省城市住宅区物业管理条例》有关规定处罚"⟩
theorem rule_0b7d940cc60a_33 (e : Evidence) :
    review check_0b7d940cc60a_33 e = .triggerMatched ↔
      e.basis = check_0b7d940cc60a_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0b7d940cc60a_33.remainder = .yes :=
  trigger_iff check_0b7d940cc60a_33 e
example : tests check_0b7d940cc60a_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《鞍山市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168833c2caf18c9
原文节选
第四十三条（节选）　违反本条例第三十二条规定，砍伐、擅自迁移古树名木或者因养护不善致使古树名木受到损伤或者死亡的，依法承担赔偿责任，由城市管理行政执法主管部门按照评估价值三倍以上五倍以下处以罚款。
同版引条前件
-/
def check_b6151985deb4_43 : Rule :=
  ⟨⟨"b6151985deb4", 32, 0, 0⟩, "砍伐、擅自迁移古树名木或者因养护不善致使古树名木受到损伤或者死亡的，依法承担赔偿责任，由城市管理行政执法主管部门按照评估价值三倍以上五倍以下处以罚款"⟩
theorem rule_b6151985deb4_43 (e : Evidence) :
    review check_b6151985deb4_43 e = .triggerMatched ↔
      e.basis = check_b6151985deb4_43.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_b6151985deb4_43.remainder = .yes :=
  trigger_iff check_b6151985deb4_43 e
example : tests check_b6151985deb4_43 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《鞍山市技术市场促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c8cce00512d2
原文节选
第二十七条（节选）　违反本条例第六条规定的，由市场监督管理部门和其他有关行政主管部门在各自的职权范围内，依照法律、法规的规定，负责监督和查处。
同版引条前件
-/
def check_2b88db53c693_27 : Rule :=
  ⟨⟨"2b88db53c693", 6, 0, 0⟩, "由市场监督管理部门和其他有关行政主管部门在各自的职权范围内，依照法律、法规的规定，负责监督和查处"⟩
theorem rule_2b88db53c693_27 (e : Evidence) :
    review check_2b88db53c693_27 e = .triggerMatched ↔
      e.basis = check_2b88db53c693_27.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_2b88db53c693_27.remainder = .yes :=
  trigger_iff check_2b88db53c693_27 e
example : tests check_2b88db53c693_27 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第二十一条（节选）　违反本条例第七条规定，新建国家明令禁止的高耗能工业项目的，由县级以上人民政府管理节能工作的部门提出意见，报请同级人民政府责令停止投入生产或者停止使用。
同版引条前件
-/
def check_8849bf7d82dd_21 : Rule :=
  ⟨⟨"8849bf7d82dd", 7, 0, 0⟩, "新建国家明令禁止的高耗能工业项目的，由县级以上人民政府管理节能工作的部门提出意见，报请同级人民政府责令停止投入生产或者停止使用"⟩
theorem rule_8849bf7d82dd_21 (e : Evidence) :
    review check_8849bf7d82dd_21 e = .triggerMatched ↔
      e.basis = check_8849bf7d82dd_21.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8849bf7d82dd_21.remainder = .yes :=
  trigger_iff check_8849bf7d82dd_21 e
example : tests check_8849bf7d82dd_21 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《鞍山市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c8c9e79a22de
原文节选
第二十三条（节选）　违反本条例第十一条规定，超过单位产品能耗限额用能，情节严重，经限期治理，逾期不治理或治理未达到要求的，可以由市、县（市）管理节能工作的部门提出意见，报请同级人民政府责令停业整顿或者关闭。
同版引条前件
-/
def check_8849bf7d82dd_23 : Rule :=
  ⟨⟨"8849bf7d82dd", 11, 0, 0⟩, "超过单位产品能耗限额用能，情节严重，经限期治理，逾期不治理或治理未达到要求的，可以由市、县（市）管理节能工作的部门提出意见，报请同级人民政府责令停业整顿或者关闭"⟩
theorem rule_8849bf7d82dd_23 (e : Evidence) :
    review check_8849bf7d82dd_23 e = .triggerMatched ↔
      e.basis = check_8849bf7d82dd_23.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_8849bf7d82dd_23.remainder = .yes :=
  trigger_iff check_8849bf7d82dd_23 e
example : tests check_8849bf7d82dd_23 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
