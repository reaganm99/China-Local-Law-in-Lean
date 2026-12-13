import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《郑州市公路路政管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284851cf0760
原文节选
第三十一条（节选）　公路路政管理人员徇私舞弊、敲诈勒索、滥用职权、收受贿赂、失职渎职的，由其主管部门或监察部门按照有关规定给予行政处分，构成犯罪的，由司法机关依法追究刑事责任。
按条内指引核对完整前件与指定办理分支
-/
def check_af0f8ff53a8a_31 : Rule :=
  ⟨"公路路政管理人员徇私舞弊、敲诈勒索、滥用职权、收受贿赂、失职渎职的，由其主管部门或监察部门按照有关规定给予行政处分，构成犯罪的", "由司法机关依法追究刑事责任", .assignment⟩
theorem rule_af0f8ff53a8a_31 (e : Evidence) :
    applyRule check_af0f8ff53a8a_31 e = result check_af0f8ff53a8a_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_af0f8ff53a8a_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_af0f8ff53a8a_31.response = .yes :=
  triggered_iff check_af0f8ff53a8a_31 e
example : tests check_af0f8ff53a8a_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017ed8dc41162d8e
原文节选
第四十一条（节选）　有前款行为的，可以建议发证机关责令停业整顿、降低资质等级或者吊销资质证书。
按条内指引核对完整前件与可选分支
-/
def check_3cff60a6dfe5_41 : Rule :=
  ⟨"有前款行为的", "可以建议发证机关责令停业整顿、降低资质等级或者吊销资质证书", .option⟩
theorem rule_3cff60a6dfe5_41 (e : Evidence) :
    applyRule check_3cff60a6dfe5_41 e = result check_3cff60a6dfe5_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3cff60a6dfe5_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3cff60a6dfe5_41.response = .yes :=
  triggered_iff check_3cff60a6dfe5_41 e
example : tests check_3cff60a6dfe5_41 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第三十五条（节选）　编制项目建议书、可行性研究报告、初步设计的单位或者对项目进行咨询、评估的机构出具的结论性意见严重失实的，有关法律、法规对法律责任已作出规定的，从其规定，未作规定的，由市投资主管部门或者其他有关部门给予警告；
按条内指引核对完整前件与指定办理分支
-/
def check_e6eb2030c465_35 : Rule :=
  ⟨"编制项目建议书、可行性研究报告、初步设计的单位或者对项目进行咨询、评估的机构出具的结论性意见严重失实的，有关法律、法规对法律责任已作出规定的，从其规定，未作规定的", "由市投资主管部门或者其他有关部门给予警告", .assignment⟩
theorem rule_e6eb2030c465_35 (e : Evidence) :
    applyRule check_e6eb2030c465_35 e = result check_e6eb2030c465_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e6eb2030c465_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e6eb2030c465_35.response = .yes :=
  triggered_iff check_e6eb2030c465_35 e
example : tests check_e6eb2030c465_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市政府投资项目管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168ad53fe490abc
原文节选
第三十七条（节选）　政府投资项目发生重大质量事故的，除依法追究建设、勘察、设计、施工和监理单位及其法定代表人和直接责任人的法律责任外，还应当依法追究有关行政领导人在执行建设程序和工程建设监督管理等方面的行政责任；
按条内指引核对完整前件与应办分支
-/
def check_e6eb2030c465_37 : Rule :=
  ⟨"政府投资项目发生重大质量事故的", "除依法追究建设、勘察、设计、施工和监理单位及其法定代表人和直接责任人的法律责任外，还应当依法追究有关行政领导人在执行建设程序和工程建设监督管理等方面的行政责任", .duty⟩
theorem rule_e6eb2030c465_37 (e : Evidence) :
    applyRule check_e6eb2030c465_37 e = result check_e6eb2030c465_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e6eb2030c465_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e6eb2030c465_37.response = .yes :=
  triggered_iff check_e6eb2030c465_37 e
example : tests check_e6eb2030c465_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第四十六条（节选）　因违反本条例规定应当受到罚款处罚，违法行为人自愿参加与文明行为促进工作相关的社会服务的，有关行政主管部门可以安排其参加相应的社会服务；
按条内指引核对完整前件与可选分支
-/
def check_e743afd45c70_46 : Rule :=
  ⟨"因违反本条例规定应当受到罚款处罚，违法行为人自愿参加与文明行为促进工作相关的社会服务的", "有关行政主管部门可以安排其参加相应的社会服务", .option⟩
theorem rule_e743afd45c70_46 (e : Evidence) :
    applyRule check_e743afd45c70_46 e = result check_e743afd45c70_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e743afd45c70_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e743afd45c70_46.response = .yes :=
  triggered_iff check_e743afd45c70_46 e
example : tests check_e743afd45c70_46 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第七十条（节选）　物业管理主管部门、其他有关部门和单位及其工作人员，有下列情形之一的，由监察机关或者任免机关依法给予处分；
按条内指引核对完整前件与指定办理分支
-/
def check_b41c2e8766ba_70 : Rule :=
  ⟨"物业管理主管部门、其他有关部门和单位及其工作人员，有下列情形之一的", "由监察机关或者任免机关依法给予处分", .assignment⟩
theorem rule_b41c2e8766ba_70 (e : Evidence) :
    applyRule check_b41c2e8766ba_70 e = result check_b41c2e8766ba_70.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b41c2e8766ba_70.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b41c2e8766ba_70.response = .yes :=
  triggered_iff check_b41c2e8766ba_70 e
example : tests check_b41c2e8766ba_70 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第三十八条（节选）　当事人对行政处罚不服的，可依法申请行政复议，或向人民法院起诉，逾期不申请复议、不起诉又不执行处罚决定的，由作出处罚决定的机关申请人民法院强制执行。
按条内指引核对完整前件与指定办理分支
-/
def check_f1bcee1d83e9_38 : Rule :=
  ⟨"当事人对行政处罚不服的，可依法申请行政复议，或向人民法院起诉，逾期不申请复议、不起诉又不执行处罚决定的", "由作出处罚决定的机关申请人民法院强制执行", .assignment⟩
theorem rule_f1bcee1d83e9_38 (e : Evidence) :
    applyRule check_f1bcee1d83e9_38 e = result check_f1bcee1d83e9_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f1bcee1d83e9_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f1bcee1d83e9_38.response = .yes :=
  triggered_iff check_f1bcee1d83e9_38 e
example : tests check_f1bcee1d83e9_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
