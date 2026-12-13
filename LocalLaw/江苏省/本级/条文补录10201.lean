import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《江苏省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b124b7a81
原文节选
第二十五条（节选）　违反本条例第十四条第二款规定，新建、扩建住宅区未按照规划要求建设全民健身设施的，由有关主管部门责令限期补建，并依照有关法律、法规的规定予以处罚。
同版引款前件
-/
def check_1e18a7c7c51a_25 : Rule :=
  ⟨⟨"1e18a7c7c51a", 14, 2, 0⟩, "新建、扩建住宅区未按照规划要求建设全民健身设施的，由有关主管部门责令限期补建，并依照有关法律、法规的规定予以处罚"⟩
theorem rule_1e18a7c7c51a_25 (e : Evidence) :
    review check_1e18a7c7c51a_25 e = .triggerMatched ↔
      e.basis = check_1e18a7c7c51a_25.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1e18a7c7c51a_25.remainder = .yes :=
  trigger_iff check_1e18a7c7c51a_25 e
example : tests check_1e18a7c7c51a_25 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第四十二条（节选）　违反本条例第三十五条规定的，由文物、规划等有关部门在各自的职责范围内依照国家有关法律、法规的规定予以处罚。
同版引条前件
-/
def check_2890a8c09f0c_42 : Rule :=
  ⟨⟨"2890a8c09f0c", 35, 0, 0⟩, "由文物、规划等有关部门在各自的职责范围内依照国家有关法律、法规的规定予以处罚"⟩
theorem rule_2890a8c09f0c_42 (e : Evidence) :
    review check_2890a8c09f0c_42 e = .triggerMatched ↔
      e.basis = check_2890a8c09f0c_42.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_2890a8c09f0c_42.remainder = .yes :=
  trigger_iff check_2890a8c09f0c_42 e
example : tests check_2890a8c09f0c_42 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第五十七条（节选）　违反本条例第二十五条第二款规定，城镇污水集中处理设施超过规定排放标准排放污水的，除依法责令改正违法行为，处以罚款外，对城镇污水集中处理设施主管部门有关责任人员依法追究责任。
同版引款前件
-/
def check_f5c26ac4078e_57 : Rule :=
  ⟨⟨"f5c26ac4078e", 25, 2, 0⟩, "城镇污水集中处理设施超过规定排放标准排放污水的，除依法责令改正违法行为，处以罚款外，对城镇污水集中处理设施主管部门有关责任人员依法追究责任"⟩
theorem rule_f5c26ac4078e_57 (e : Evidence) :
    review check_f5c26ac4078e_57 e = .triggerMatched ↔
      e.basis = check_f5c26ac4078e_57.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f5c26ac4078e_57.remainder = .yes :=
  trigger_iff check_f5c26ac4078e_57 e
example : tests check_f5c26ac4078e_57 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第三十九条（节选）　违反本办法第二十一条第一款规定，向农业劳动者、农业生产经营组织推广未经试验证明具有先进性、适用性或者安全性的农业技术，造成损失的，依法承担赔偿责任。
同版引款前件
-/
def check_ca67efd60384_39 : Rule :=
  ⟨⟨"ca67efd60384", 21, 1, 0⟩, "向农业劳动者、农业生产经营组织推广未经试验证明具有先进性、适用性或者安全性的农业技术，造成损失的，依法承担赔偿责任"⟩
theorem rule_ca67efd60384_39 (e : Evidence) :
    review check_ca67efd60384_39 e = .triggerMatched ↔
      e.basis = check_ca67efd60384_39.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ca67efd60384_39.remainder = .yes :=
  trigger_iff check_ca67efd60384_39 e
example : tests check_ca67efd60384_39 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《江苏省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612818233258ca
原文节选
第四十条（节选）　违反本办法第二十三条第二款规定，强迫农业劳动者、农业生产经营组织应用农业技术，造成损失的，依法承担赔偿责任。
同版引款前件
-/
def check_ca67efd60384_40 : Rule :=
  ⟨⟨"ca67efd60384", 23, 2, 0⟩, "强迫农业劳动者、农业生产经营组织应用农业技术，造成损失的，依法承担赔偿责任"⟩
theorem rule_ca67efd60384_40 (e : Evidence) :
    review check_ca67efd60384_40 e = .triggerMatched ↔
      e.basis = check_ca67efd60384_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ca67efd60384_40.remainder = .yes :=
  trigger_iff check_ca67efd60384_40 e
example : tests check_ca67efd60384_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《江苏省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283b59da7ac7
原文节选
第三十七条（节选）　违反本办法第十四条第二款规定，享受师范专业奖学金的毕业生在服务期内擅自离开教师岗位的，由教育行政部门或者有关部门向本人或者用人单位追回教育培养费。
同版引款前件
-/
def check_59e9445b233c_37 : Rule :=
  ⟨⟨"59e9445b233c", 14, 2, 0⟩, "享受师范专业奖学金的毕业生在服务期内擅自离开教师岗位的，由教育行政部门或者有关部门向本人或者用人单位追回教育培养费"⟩
theorem rule_59e9445b233c_37 (e : Evidence) :
    review check_59e9445b233c_37 e = .triggerMatched ↔
      e.basis = check_59e9445b233c_37.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_59e9445b233c_37.remainder = .yes :=
  trigger_iff check_59e9445b233c_37 e
example : tests check_59e9445b233c_37 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《江苏省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc9c9c8cf4b99
原文节选
第五十五条（节选）　违反本条例第十条第二款规定，对未完成上级人民政府下达的能源和煤炭消费、主要污染物排放、碳排放、建设用地和用水总量控制指标的地区，由省人民政府相关主管部门约谈当地人民政府的主要负责人，并将约谈情况向社会公开。
同版引款前件
-/
def check_e3de8dab7a2d_55 : Rule :=
  ⟨⟨"e3de8dab7a2d", 10, 2, 0⟩, "对未完成上级人民政府下达的能源和煤炭消费、主要污染物排放、碳排放、建设用地和用水总量控制指标的地区，由省人民政府相关主管部门约谈当地人民政府的主要负责人，并将约谈情况向社会公开"⟩
theorem rule_e3de8dab7a2d_55 (e : Evidence) :
    review check_e3de8dab7a2d_55 e = .triggerMatched ↔
      e.basis = check_e3de8dab7a2d_55.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e3de8dab7a2d_55.remainder = .yes :=
  trigger_iff check_e3de8dab7a2d_55 e
example : tests check_e3de8dab7a2d_55 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第五十一条（节选）　违反本条例第二十一条规定，在临时占用湿地上修建永久性建筑物，或者临时占用湿地期满后没有恢复湿地面积和生态条件的，由有关部门依照土地管理、水资源管理、河道管理、水库管理、湖泊保护、森林、海域使用管理等法律法规的规定处罚。
同版引条前件
-/
def check_76bd6ac33b75_51 : Rule :=
  ⟨⟨"76bd6ac33b75", 21, 0, 0⟩, "在临时占用湿地上修建永久性建筑物，或者临时占用湿地期满后没有恢复湿地面积和生态条件的，由有关部门依照土地管理、水资源管理、河道管理、水库管理、湖泊保护、森林、海域使用管理等法律法规的规定处罚"⟩
theorem rule_76bd6ac33b75_51 (e : Evidence) :
    review check_76bd6ac33b75_51 e = .triggerMatched ↔
      e.basis = check_76bd6ac33b75_51.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_76bd6ac33b75_51.remainder = .yes :=
  trigger_iff check_76bd6ac33b75_51 e
example : tests check_76bd6ac33b75_51 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第五十九条（节选）　违反本条例第三十六条第一款规定，在电力线路保护区内进行作业，未经批准或者虽经批准但未采取安全措施危及电力设施安全的，由电力行政管理部门责令停止作业、恢复原状并赔偿损失。
同版引款前件
-/
def check_f19cabe5c762_59 : Rule :=
  ⟨⟨"f19cabe5c762", 36, 1, 0⟩, "在电力线路保护区内进行作业，未经批准或者虽经批准但未采取安全措施危及电力设施安全的，由电力行政管理部门责令停止作业、恢复原状并赔偿损失"⟩
theorem rule_f19cabe5c762_59 (e : Evidence) :
    review check_f19cabe5c762_59 e = .triggerMatched ↔
      e.basis = check_f19cabe5c762_59.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f19cabe5c762_59.remainder = .yes :=
  trigger_iff check_f19cabe5c762_59 e
example : tests check_f19cabe5c762_59 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《江苏省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbc37603934
原文节选
第四十一条（节选）　违反本条例第十九条规定，在行洪区内设置有碍行洪的建筑物或者障碍物的，依照有关法律、行政法规的规定处罚。
同版引条前件
-/
def check_3744af96fb70_41 : Rule :=
  ⟨⟨"3744af96fb70", 19, 0, 0⟩, "在行洪区内设置有碍行洪的建筑物或者障碍物的，依照有关法律、行政法规的规定处罚"⟩
theorem rule_3744af96fb70_41 (e : Evidence) :
    review check_3744af96fb70_41 e = .triggerMatched ↔
      e.basis = check_3744af96fb70_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_3744af96fb70_41.remainder = .yes :=
  trigger_iff check_3744af96fb70_41 e
example : tests check_3744af96fb70_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
