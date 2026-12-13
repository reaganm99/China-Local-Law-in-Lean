import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《北京历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801786859faa717f1
原文节选
第四十八条（节选）　具备维护和修缮条件的历史建筑有损毁危险，但是保护责任人拒绝履行维护和修缮义务的，区住房和城乡建设主管部门应当采取措施排除危险，所需费用由保护责任人承担。
分句明示条件·完整前件与应办分支
-/
def check_dfbd274d6aa0_48 : Rule :=
  ⟨"具备维护和修缮条件的历史建筑有损毁危险，但是保护责任人拒绝履行维护和修缮义务的", "区住房和城乡建设主管部门应当采取措施排除危险，所需费用由保护责任人承担", .duty⟩
theorem rule_dfbd274d6aa0_48 (e : Evidence) :
    applyRule check_dfbd274d6aa0_48 e = result check_dfbd274d6aa0_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dfbd274d6aa0_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dfbd274d6aa0_48.response = .yes :=
  triggered_iff check_dfbd274d6aa0_48 e
example : tests check_dfbd274d6aa0_48 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c69018180274e0900aa
原文节选
第七十一条（节选）　从事住房租赁业务的企业、房地产经纪机构违反本条例规定受到行政处罚，情节严重的，住房和城乡建设或者房屋主管部门可以责令停业整顿。
分句明示条件·完整前件与可选分支
-/
def check_22d355d9b812_71 : Rule :=
  ⟨"从事住房租赁业务的企业、房地产经纪机构违反本条例规定受到行政处罚，情节严重的", "住房和城乡建设或者房屋主管部门可以责令停业整顿", .option⟩
theorem rule_22d355d9b812_71 (e : Evidence) :
    applyRule check_22d355d9b812_71 e = result check_22d355d9b812_71.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_22d355d9b812_71.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_22d355d9b812_71.response = .yes :=
  triggered_iff check_22d355d9b812_71 e
example : tests check_22d355d9b812_71 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第六十三条（节选）　国家机关信访工作人员违反本条例第二十二条规定的，由所在单位批评教育；
分句明示条件·完整前件与指定办理分支
-/
def check_dc11849470fc_63 : Rule :=
  ⟨"国家机关信访工作人员违反本条例第二十二条规定的", "由所在单位批评教育", .assignment⟩
theorem rule_dc11849470fc_63 (e : Evidence) :
    applyRule check_dc11849470fc_63 e = result check_dc11849470fc_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dc11849470fc_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dc11849470fc_63.response = .yes :=
  triggered_iff check_dc11849470fc_63 e
example : tests check_dc11849470fc_63 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市信访条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286e505b2c8e
原文节选
第六十四条（节选）　国家机关违反本条例第五十二条规定，经督办拒不纠正的，由有关国家机关予以通报批评；
分句明示条件·完整前件与指定办理分支
-/
def check_dc11849470fc_64 : Rule :=
  ⟨"国家机关违反本条例第五十二条规定，经督办拒不纠正的", "由有关国家机关予以通报批评", .assignment⟩
theorem rule_dc11849470fc_64 (e : Evidence) :
    applyRule check_dc11849470fc_64 e = result check_dc11849470fc_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dc11849470fc_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dc11849470fc_64.response = .yes :=
  triggered_iff check_dc11849470fc_64 e
example : tests check_dc11849470fc_64 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第三十四条（节选）　出租汽车驾驶员一年内违章记录达到两次或者被暂扣营运资格证件的时间在6个月以下的，由市交通行政主管部门对其进行培训，经考试合格方可重新上岗。
分句明示条件·完整前件与指定办理分支
-/
def check_c78ade3f8e20_34 : Rule :=
  ⟨"出租汽车驾驶员一年内违章记录达到两次或者被暂扣营运资格证件的时间在6个月以下的", "由市交通行政主管部门对其进行培训，经考试合格方可重新上岗", .assignment⟩
theorem rule_c78ade3f8e20_34 (e : Evidence) :
    applyRule check_c78ade3f8e20_34 e = result check_c78ade3f8e20_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c78ade3f8e20_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c78ade3f8e20_34.response = .yes :=
  triggered_iff check_c78ade3f8e20_34 e
example : tests check_c78ade3f8e20_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286d53a22bb4
原文节选
第三十六条（节选）　违反本条例，属于违反工商行政、税务、物价、劳动、公安、公安交通、技术监督和旅游等管理方面的法律、法规和规章的，由有关主管部门依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_c78ade3f8e20_36 : Rule :=
  ⟨"违反本条例，属于违反工商行政、税务、物价、劳动、公安、公安交通、技术监督和旅游等管理方面的法律、法规和规章的", "由有关主管部门依法处理", .assignment⟩
theorem rule_c78ade3f8e20_36 (e : Evidence) :
    applyRule check_c78ade3f8e20_36 e = result check_c78ade3f8e20_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c78ade3f8e20_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c78ade3f8e20_36.response = .yes :=
  triggered_iff check_c78ade3f8e20_36 e
example : tests check_c78ade3f8e20_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市区、乡、民族乡、镇人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80818179f5d3e70179f9fcb7be0301
原文节选
第三十五条（节选）　参加户口所在地选举的，由监狱、看守所分别负责审查，并发给选民权利证明，一般由本人将选民权利证明和委托书寄交户口所在地选区有选举权的亲属或者其他选民，委托其到选区登记，代为投票。
分句明示条件·完整前件与指定办理分支
-/
def check_ca5e1d356da0_35 : Rule :=
  ⟨"参加户口所在地选举的", "由监狱、看守所分别负责审查，并发给选民权利证明，一般由本人将选民权利证明和委托书寄交户口所在地选区有选举权的亲属或者其他选民，委托其到选区登记，代为投票", .assignment⟩
theorem rule_ca5e1d356da0_35 (e : Evidence) :
    applyRule check_ca5e1d356da0_35 e = result check_ca5e1d356da0_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ca5e1d356da0_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ca5e1d356da0_35.response = .yes :=
  triggered_iff check_ca5e1d356da0_35 e
example : tests check_ca5e1d356da0_35 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市医院安全秩序管理规定》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172e54ed30719cc
原文节选
第二十七条（节选）　其他人员制止违法犯罪行为，符合见义勇为条件的，依照有关规定认定。
分句明示条件·完整前件与适用依据分支
-/
def check_407049c81aa3_27 : Rule :=
  ⟨"其他人员制止违法犯罪行为，符合见义勇为条件的", "依照有关规定认定", .referral⟩
theorem rule_407049c81aa3_27 (e : Evidence) :
    applyRule check_407049c81aa3_27 e = result check_407049c81aa3_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_407049c81aa3_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_407049c81aa3_27.response = .yes :=
  triggered_iff check_407049c81aa3_27 e
example : tests check_407049c81aa3_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a056c8326a340a
原文节选
第八十三条（节选）　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以依法组织关于特定问题的调查委员会。
分句明示条件·完整前件与可选分支
-/
def check_40a96db71e92_83 : Rule :=
  ⟨"常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以依法组织关于特定问题的调查委员会", .option⟩
theorem rule_40a96db71e92_83 (e : Evidence) :
    applyRule check_40a96db71e92_83 e = result check_40a96db71e92_83.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_40a96db71e92_83.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_40a96db71e92_83.response = .yes :=
  triggered_iff check_40a96db71e92_83 e
example : tests check_40a96db71e92_83 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市地方金融监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181791b839c017964ab103e50f5
原文节选
第五十四条（节选）　地方金融组织及其工作人员阻碍地方金融监督管理部门工作人员依法执行职务的，依照《中华人民共和国治安管理处罚法》予以处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_29dd9e4fd8af_54 : Rule :=
  ⟨"地方金融组织及其工作人员阻碍地方金融监督管理部门工作人员依法执行职务的", "依照《中华人民共和国治安管理处罚法》予以处罚", .referral⟩
theorem rule_29dd9e4fd8af_54 (e : Evidence) :
    applyRule check_29dd9e4fd8af_54 e = result check_29dd9e4fd8af_54.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_29dd9e4fd8af_54.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_29dd9e4fd8af_54.response = .yes :=
  triggered_iff check_29dd9e4fd8af_54 e
example : tests check_29dd9e4fd8af_54 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第八十六条（节选）　执法机关在实施监督检查时，任何个人有阻碍执法机关依法执行职务的行为，或者隐藏、转移、变卖、损毁查封、扣押的财物的，依照《中华人民共和国治安管理处罚法》的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_6265f046b122_86 : Rule :=
  ⟨"执法机关在实施监督检查时，任何个人有阻碍执法机关依法执行职务的行为，或者隐藏、转移、变卖、损毁查封、扣押的财物的", "依照《中华人民共和国治安管理处罚法》的规定处罚", .referral⟩
theorem rule_6265f046b122_86 (e : Evidence) :
    applyRule check_6265f046b122_86 e = result check_6265f046b122_86.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6265f046b122_86.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6265f046b122_86.response = .yes :=
  triggered_iff check_6265f046b122_86 e
example : tests check_6265f046b122_86 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817c79349c017c81f5e8c733e0
原文节选
第八十七条（节选）　违法建设当事人在法定期限内不申请行政复议或者提起行政诉讼，又不缴纳罚款的，执法机关可以依法申请人民法院强制执行。
分句明示条件·完整前件与可选分支
-/
def check_6265f046b122_87 : Rule :=
  ⟨"违法建设当事人在法定期限内不申请行政复议或者提起行政诉讼，又不缴纳罚款的", "执法机关可以依法申请人民法院强制执行", .option⟩
theorem rule_6265f046b122_87 (e : Evidence) :
    applyRule check_6265f046b122_87 e = result check_6265f046b122_87.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6265f046b122_87.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6265f046b122_87.response = .yes :=
  triggered_iff check_6265f046b122_87 e
example : tests check_6265f046b122_87 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市大型群众性活动安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ccd862b2e
原文节选
第三十八条（节选）　参加大型活动的人员违反本条例第三十条规定的，公安机关可以予以批评教育；
分句明示条件·完整前件与可选分支
-/
def check_6975d7e377d9_38 : Rule :=
  ⟨"参加大型活动的人员违反本条例第三十条规定的", "公安机关可以予以批评教育", .option⟩
theorem rule_6975d7e377d9_38 (e : Evidence) :
    applyRule check_6975d7e377d9_38 e = result check_6975d7e377d9_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6975d7e377d9_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6975d7e377d9_38.response = .yes :=
  triggered_iff check_6975d7e377d9_38 e
example : tests check_6975d7e377d9_38 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855e0e6153e
原文节选
第二十条（节选）　经营者有本办法第十四条所列行为之一的，按照《消费者权益保护法》第五十条的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_6a7f1ac0321c_20 : Rule :=
  ⟨"经营者有本办法第十四条所列行为之一的", "按照《消费者权益保护法》第五十条的规定处罚", .referral⟩
theorem rule_6a7f1ac0321c_20 (e : Evidence) :
    applyRule check_6a7f1ac0321c_20 e = result check_6a7f1ac0321c_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6a7f1ac0321c_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6a7f1ac0321c_20.response = .yes :=
  triggered_iff check_6a7f1ac0321c_20 e
example : tests check_6a7f1ac0321c_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee6d6e18086d
原文节选
第九十条（节选）　在道路上使用动力装置驱动的平衡车、滑板车等器械的，公安机关交通管理部门可以扣留器械，处200元罚款。
分句明示条件·完整前件与可选分支
-/
def check_b63be49b9f98_90 : Rule :=
  ⟨"在道路上使用动力装置驱动的平衡车、滑板车等器械的", "公安机关交通管理部门可以扣留器械，处200元罚款", .option⟩
theorem rule_b63be49b9f98_90 (e : Evidence) :
    applyRule check_b63be49b9f98_90 e = result check_b63be49b9f98_90.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b63be49b9f98_90.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b63be49b9f98_90.response = .yes :=
  triggered_iff check_b63be49b9f98_90 e
example : tests check_b63be49b9f98_90 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d2f9017b3e9258f106de
原文节选
第十条（节选）　未经培训的，不得上岗。
分句明示条件·完整前件与禁止分支
-/
def check_114fb6490470_10 : Rule :=
  ⟨"未经培训的", "不得上岗", .ban⟩
theorem rule_114fb6490470_10 (e : Evidence) :
    applyRule check_114fb6490470_10 e = result check_114fb6490470_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_114fb6490470_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_114fb6490470_10.response = .yes :=
  triggered_iff check_114fb6490470_10 e
example : tests check_114fb6490470_10 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第十二条（节选）　适龄男性公民因特殊情况不能到兵役登记站登记的，可以书面委托其亲属或者所在单位代为登记。
分句明示条件·完整前件与可选分支
-/
def check_c8e0383d6045_12 : Rule :=
  ⟨"适龄男性公民因特殊情况不能到兵役登记站登记的", "可以书面委托其亲属或者所在单位代为登记", .option⟩
theorem rule_c8e0383d6045_12 (e : Evidence) :
    applyRule check_c8e0383d6045_12 e = result check_c8e0383d6045_12.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c8e0383d6045_12.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c8e0383d6045_12.response = .yes :=
  triggered_iff check_c8e0383d6045_12 e
example : tests check_c8e0383d6045_12 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280be3d24c9b
原文节选
第四十三条（节选）　对有扰乱征兵工作秩序，或者阻碍征兵工作人员依法执行职务行为，尚不构成犯罪的，由公安机关依照治安管理的有关规定给予处罚。
分句明示条件·完整前件与指定办理分支
-/
def check_c8e0383d6045_43 : Rule :=
  ⟨"对有扰乱征兵工作秩序，或者阻碍征兵工作人员依法执行职务行为，尚不构成犯罪的", "由公安机关依照治安管理的有关规定给予处罚", .assignment⟩
theorem rule_c8e0383d6045_43 (e : Evidence) :
    applyRule check_c8e0383d6045_43 e = result check_c8e0383d6045_43.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c8e0383d6045_43.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c8e0383d6045_43.response = .yes :=
  triggered_iff check_c8e0383d6045_43 e
example : tests check_c8e0383d6045_43 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市房屋建筑使用安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ae8b25b019aedafd2ca3c19
原文节选
第五十二条（节选）　违反本条例规定，阻碍国家机关工作人员依法履行房屋建筑使用安全监管职责，构成违反治安管理行为的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_0358d2cfdd3e_52 : Rule :=
  ⟨"违反本条例规定，阻碍国家机关工作人员依法履行房屋建筑使用安全监管职责，构成违反治安管理行为的", "由公安机关依法处理", .assignment⟩
theorem rule_0358d2cfdd3e_52 (e : Evidence) :
    applyRule check_0358d2cfdd3e_52 e = result check_0358d2cfdd3e_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0358d2cfdd3e_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0358d2cfdd3e_52.response = .yes :=
  triggered_iff check_0358d2cfdd3e_52 e
example : tests check_0358d2cfdd3e_52 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8080817217c6df01722ae016140866
原文节选
第五十七条（节选）　实施本条例第三章规定的不文明行为，拒不改正或者多次违反的，有关行政执法部门可以在法律、法规规定的行政处罚幅度范围内从重处罚。
分句明示条件·完整前件与可选分支
-/
def check_f169fc7964b5_57 : Rule :=
  ⟨"实施本条例第三章规定的不文明行为，拒不改正或者多次违反的", "有关行政执法部门可以在法律、法规规定的行政处罚幅度范围内从重处罚", .option⟩
theorem rule_f169fc7964b5_57 (e : Evidence) :
    applyRule check_f169fc7964b5_57 e = result check_f169fc7964b5_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f169fc7964b5_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f169fc7964b5_57.response = .yes :=
  triggered_iff check_f169fc7964b5_57 e
example : tests check_f169fc7964b5_57 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第四十二条（节选）　违反本条例第二十一条第二款规定，整改期间擅自向社会出具检验数据和检验结果，或者逾期未改正、改正后仍不符合要求的，由市场监督管理部门取消其检验资格。
分句明示条件·完整前件与指定办理分支
-/
def check_bb673a918136_42 : Rule :=
  ⟨"违反本条例第二十一条第二款规定，整改期间擅自向社会出具检验数据和检验结果，或者逾期未改正、改正后仍不符合要求的", "由市场监督管理部门取消其检验资格", .assignment⟩
theorem rule_bb673a918136_42 (e : Evidence) :
    applyRule check_bb673a918136_42 e = result check_bb673a918136_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bb673a918136_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bb673a918136_42.response = .yes :=
  triggered_iff check_bb673a918136_42 e
example : tests check_bb673a918136_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市机动车和非道路移动机械排放污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017176753e284977
原文节选
第四十八条（节选）　当事人违反机动车和非道路移动机械排放污染防治有关法律、法规，受到责令改正或者罚款处罚后，拒不履行处理决定并在法定期限内不申请行政复议或者提起行政诉讼的，执法机关可以依法申请人民法院强制执行。
分句明示条件·完整前件与可选分支
-/
def check_bb673a918136_48 : Rule :=
  ⟨"当事人违反机动车和非道路移动机械排放污染防治有关法律、法规，受到责令改正或者罚款处罚后，拒不履行处理决定并在法定期限内不申请行政复议或者提起行政诉讼的", "执法机关可以依法申请人民法院强制执行", .option⟩
theorem rule_bb673a918136_48 (e : Evidence) :
    applyRule check_bb673a918136_48 e = result check_bb673a918136_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bb673a918136_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bb673a918136_48.response = .yes :=
  triggered_iff check_bb673a918136_48 e
example : tests check_bb673a918136_48 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市查处非法客运若干规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301659e24e72310e0
原文节选
第六条（节选）　驾驶人员有第四条、第五条规定情形之一，从事非法客运经营被执法部门处罚两次的，由公安机关交通管理部门暂扣三个月机动车驾驶证；
分句明示条件·完整前件与指定办理分支
-/
def check_55e51e2ce587_6 : Rule :=
  ⟨"驾驶人员有第四条、第五条规定情形之一，从事非法客运经营被执法部门处罚两次的", "由公安机关交通管理部门暂扣三个月机动车驾驶证", .assignment⟩
theorem rule_55e51e2ce587_6 (e : Evidence) :
    applyRule check_55e51e2ce587_6 e = result check_55e51e2ce587_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_55e51e2ce587_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_55e51e2ce587_6.response = .yes :=
  triggered_iff check_55e51e2ce587_6 e
example : tests check_55e51e2ce587_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196561690e44c66
原文节选
第十四条（节选）　新兴行业、领域的消防安全管理职责不明确的，由市人民政府按照业务相近的原则确定管理部门。
分句明示条件·完整前件与指定办理分支
-/
def check_e9ae54ac125c_14 : Rule :=
  ⟨"新兴行业、领域的消防安全管理职责不明确的", "由市人民政府按照业务相近的原则确定管理部门", .assignment⟩
theorem rule_e9ae54ac125c_14 (e : Evidence) :
    applyRule check_e9ae54ac125c_14 e = result check_e9ae54ac125c_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e9ae54ac125c_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e9ae54ac125c_14.response = .yes :=
  triggered_iff check_e9ae54ac125c_14 e
example : tests check_e9ae54ac125c_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef52824412e07
原文节选
第八十八条（节选）　排除安全风险隐患需要使用专项维修资金的，按照本市相关规定办理。
分句明示条件·完整前件与适用依据分支
-/
def check_f6387d871123_88 : Rule :=
  ⟨"排除安全风险隐患需要使用专项维修资金的", "按照本市相关规定办理", .referral⟩
theorem rule_f6387d871123_88 (e : Evidence) :
    applyRule check_f6387d871123_88 e = result check_f6387d871123_88.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f6387d871123_88.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f6387d871123_88.response = .yes :=
  triggered_iff check_f6387d871123_88 e
example : tests check_f6387d871123_88 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017857d1e40c7657
原文节选
第六十三条（节选）　单位违反本条例受到行政处罚或者行政强制的，执法机关应当将相关信息共享到本市公共信用信息平台。
分句明示条件·完整前件与应办分支
-/
def check_1cbc7a1b3f49_63 : Rule :=
  ⟨"单位违反本条例受到行政处罚或者行政强制的", "执法机关应当将相关信息共享到本市公共信用信息平台", .duty⟩
theorem rule_1cbc7a1b3f49_63 (e : Evidence) :
    applyRule check_1cbc7a1b3f49_63 e = result check_1cbc7a1b3f49_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1cbc7a1b3f49_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1cbc7a1b3f49_63.response = .yes :=
  triggered_iff check_1cbc7a1b3f49_63 e
example : tests check_1cbc7a1b3f49_63 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市禁止赌博条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877c03035b3
原文节选
第十六条（节选）　当事人对公安机关根据本条例作出的行政处罚和行政强制措施决定不服的，可以依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_2b21dabd7d8d_16 : Rule :=
  ⟨"当事人对公安机关根据本条例作出的行政处罚和行政强制措施决定不服的", "可以依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_2b21dabd7d8d_16 (e : Evidence) :
    applyRule check_2b21dabd7d8d_16 e = result check_2b21dabd7d8d_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2b21dabd7d8d_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2b21dabd7d8d_16.response = .yes :=
  triggered_iff check_2b21dabd7d8d_16 e
example : tests check_2b21dabd7d8d_16 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第三十条（节选）　监护人或者近亲属拒绝重性精神疾病患者接受医学保护性住院治疗的，应当说明理由，并由医疗机构在病历中记录。
分句明示条件·完整前件与应办分支
-/
def check_20a816d10e6c_30 : Rule :=
  ⟨"监护人或者近亲属拒绝重性精神疾病患者接受医学保护性住院治疗的", "应当说明理由，并由医疗机构在病历中记录", .duty⟩
theorem rule_20a816d10e6c_30 (e : Evidence) :
    applyRule check_20a816d10e6c_30 e = result check_20a816d10e6c_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20a816d10e6c_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20a816d10e6c_30.response = .yes :=
  triggered_iff check_20a816d10e6c_30 e
example : tests check_20a816d10e6c_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f523b4fb8
原文节选
第三十二条（节选）　对无法通知到精神疾病患者监护人、近亲属的或者监护人、近亲属拒绝办理住院手续的，公安机关可以先行办理，并由医疗机构在病历中记录。
分句明示条件·完整前件与可选分支
-/
def check_20a816d10e6c_32 : Rule :=
  ⟨"对无法通知到精神疾病患者监护人、近亲属的或者监护人、近亲属拒绝办理住院手续的", "公安机关可以先行办理，并由医疗机构在病历中记录", .option⟩
theorem rule_20a816d10e6c_32 (e : Evidence) :
    applyRule check_20a816d10e6c_32 e = result check_20a816d10e6c_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_20a816d10e6c_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_20a816d10e6c_32.response = .yes :=
  triggered_iff check_20a816d10e6c_32 e
example : tests check_20a816d10e6c_32 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016eee5574550764
原文节选
第七十二条（节选）　市人民政府决定由城市管理综合行政执法部门行使行政处罚权的，由城市管理综合行政执法部门实施。
分句明示条件·完整前件与指定办理分支
-/
def check_0073d439641f_72 : Rule :=
  ⟨"市人民政府决定由城市管理综合行政执法部门行使行政处罚权的", "由城市管理综合行政执法部门实施", .assignment⟩
theorem rule_0073d439641f_72 (e : Evidence) :
    applyRule check_0073d439641f_72 e = result check_0073d439641f_72.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0073d439641f_72.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0073d439641f_72.response = .yes :=
  triggered_iff check_0073d439641f_72 e
example : tests check_0073d439641f_72 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7652a165d
原文节选
第二十三条（节选）　城市的老年人，无劳动能力、无生活来源、无法定扶养义务人或者虽有法定扶养义务人但无扶养能力的，由当地人民政府按照规定的标准给予社会救济。
分句明示条件·完整前件与指定办理分支
-/
def check_e5aafec255f5_23 : Rule :=
  ⟨"城市的老年人，无劳动能力、无生活来源、无法定扶养义务人或者虽有法定扶养义务人但无扶养能力的", "由当地人民政府按照规定的标准给予社会救济", .assignment⟩
theorem rule_e5aafec255f5_23 (e : Evidence) :
    applyRule check_e5aafec255f5_23 e = result check_e5aafec255f5_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e5aafec255f5_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e5aafec255f5_23.response = .yes :=
  triggered_iff check_e5aafec255f5_23 e
example : tests check_e5aafec255f5_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《北京市轨道交通运营安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128068bd34843
原文节选
第二十五条（节选）　采取措施后仍不能排除危险的，应当依法按照土地和房屋征收的相关规定予以处理。
分句明示条件·完整前件与应办分支
-/
def check_74c873796ae2_25 : Rule :=
  ⟨"采取措施后仍不能排除危险的", "应当依法按照土地和房屋征收的相关规定予以处理", .duty⟩
theorem rule_74c873796ae2_25 (e : Evidence) :
    applyRule check_74c873796ae2_25 e = result check_74c873796ae2_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_74c873796ae2_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_74c873796ae2_25.response = .yes :=
  triggered_iff check_74c873796ae2_25 e
example : tests check_74c873796ae2_25 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
