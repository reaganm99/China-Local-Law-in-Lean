import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第四十五条（节选）　对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的，应当按照保护方案的要求编制实施方案，经资源规划主管部门会同同级文物行政部门批准，并依照有关法律法规的规定办理相关手续。
分句明示条件·完整前件与应办分支
-/
def check_d27836e9ba4b_45 : Rule :=
  ⟨"对历史建筑进行外部修缮装饰、添加设施以及改变历史建筑的结构或者使用性质的", "应当按照保护方案的要求编制实施方案，经资源规划主管部门会同同级文物行政部门批准，并依照有关法律法规的规定办理相关手续", .duty⟩
theorem rule_d27836e9ba4b_45 (e : Evidence) :
    applyRule check_d27836e9ba4b_45 e = result check_d27836e9ba4b_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d27836e9ba4b_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d27836e9ba4b_45.response = .yes :=
  triggered_iff check_d27836e9ba4b_45 e
example : tests check_d27836e9ba4b_45 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b8d4cd5922612
原文节选
第五十五条（节选）　确因保护需要，无法按照标准和规范设置的，由应急管理部门、消防救援机构会同资源规划主管部门，开展安全风险评估和专家评审，制定相应的安全保障方案和应急预案。
分句明示条件·完整前件与指定办理分支
-/
def check_d27836e9ba4b_55 : Rule :=
  ⟨"确因保护需要，无法按照标准和规范设置的", "由应急管理部门、消防救援机构会同资源规划主管部门，开展安全风险评估和专家评审，制定相应的安全保障方案和应急预案", .assignment⟩
theorem rule_d27836e9ba4b_55 (e : Evidence) :
    applyRule check_d27836e9ba4b_55 e = result check_d27836e9ba4b_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d27836e9ba4b_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d27836e9ba4b_55.response = .yes :=
  triggered_iff check_d27836e9ba4b_55 e
example : tests check_d27836e9ba4b_55 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市住房公积金管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e1173f1ff9
原文节选
第四十二条（节选）　违反本条例规定，西安住房公积金管理委员会、管理中心不依法履行职责的，由市人民政府、市监察部门对直接负责的主管人员和其他直接责任人员通报批评；
分句明示条件·完整前件与指定办理分支
-/
def check_aa3fb0c3dd9d_42 : Rule :=
  ⟨"违反本条例规定，西安住房公积金管理委员会、管理中心不依法履行职责的", "由市人民政府、市监察部门对直接负责的主管人员和其他直接责任人员通报批评", .assignment⟩
theorem rule_aa3fb0c3dd9d_42 (e : Evidence) :
    applyRule check_aa3fb0c3dd9d_42 e = result check_aa3fb0c3dd9d_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aa3fb0c3dd9d_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aa3fb0c3dd9d_42.response = .yes :=
  triggered_iff check_aa3fb0c3dd9d_42 e
example : tests check_aa3fb0c3dd9d_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dcc1283
原文节选
第四十四条（节选）　出租汽车经营者、驾驶员被投诉的，应当接到出租汽车行业管理机构通知后，在规定的期限、指定的地点接受调查处理。
分句明示条件·完整前件与应办分支
-/
def check_64a2967834fa_44 : Rule :=
  ⟨"出租汽车经营者、驾驶员被投诉的", "应当接到出租汽车行业管理机构通知后，在规定的期限、指定的地点接受调查处理", .duty⟩
theorem rule_64a2967834fa_44 (e : Evidence) :
    applyRule check_64a2967834fa_44 e = result check_64a2967834fa_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_64a2967834fa_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_64a2967834fa_44.response = .yes :=
  triggered_iff check_64a2967834fa_44 e
example : tests check_64a2967834fa_44 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f796f22df7e09
原文节选
第二十九条（节选）　当事人对古树名木保护行政管理部门的行政处罚决定不服的，可依法申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_61d81efdf0f2_29 : Rule :=
  ⟨"当事人对古树名木保护行政管理部门的行政处罚决定不服的", "可依法申请行政复议或者提起行政诉讼", .option⟩
theorem rule_61d81efdf0f2_29 (e : Evidence) :
    applyRule check_61d81efdf0f2_29 e = result check_61d81efdf0f2_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_61d81efdf0f2_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_61d81efdf0f2_29.response = .yes :=
  triggered_iff check_61d81efdf0f2_29 e
example : tests check_61d81efdf0f2_29 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd98625017fda6d12c22301
原文节选
第七十一条（节选）　城市管理部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的，建设工程所在地的人民政府可以责成有关部门采取查封施工现场、强制拆除等措施，有关部门也可依法申请人民法院强制执行。
分句明示条件·完整前件与可选分支
-/
def check_c9ea1e6622f2_71 : Rule :=
  ⟨"城市管理部门作出责令停止建设或者限期拆除的决定后，当事人不停止建设或者逾期不拆除的", "建设工程所在地的人民政府可以责成有关部门采取查封施工现场、强制拆除等措施，有关部门也可依法申请人民法院强制执行", .option⟩
theorem rule_c9ea1e6622f2_71 (e : Evidence) :
    applyRule check_c9ea1e6622f2_71 e = result check_c9ea1e6622f2_71.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c9ea1e6622f2_71.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c9ea1e6622f2_71.response = .yes :=
  triggered_iff check_c9ea1e6622f2_71 e
example : tests check_c9ea1e6622f2_71 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a00d68d98e6bbf
原文节选
第二十一条（节选）　对建筑外部进行修缮、装饰施工的，按照建筑施工扬尘防治措施执行。
分句明示条件·完整前件与适用依据分支
-/
def check_725e4391ea74_21 : Rule :=
  ⟨"对建筑外部进行修缮、装饰施工的", "按照建筑施工扬尘防治措施执行", .referral⟩
theorem rule_725e4391ea74_21 (e : Evidence) :
    applyRule check_725e4391ea74_21 e = result check_725e4391ea74_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_725e4391ea74_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_725e4391ea74_21.response = .yes :=
  triggered_iff check_725e4391ea74_21 e
example : tests check_725e4391ea74_21 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市授予荣誉市民称号规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a98dc352fd
原文节选
第九条（节选）　西安市荣誉市民因触犯法律受到刑事追究或者有其他有损于荣誉市民称号行为，造成严重后果或者影响恶劣的，由市人民政府提请市人民代表大会常务委员会撤销其西安市荣誉市民称号。
分句明示条件·完整前件与指定办理分支
-/
def check_890ec2f34624_9 : Rule :=
  ⟨"西安市荣誉市民因触犯法律受到刑事追究或者有其他有损于荣誉市民称号行为，造成严重后果或者影响恶劣的", "由市人民政府提请市人民代表大会常务委员会撤销其西安市荣誉市民称号", .assignment⟩
theorem rule_890ec2f34624_9 (e : Evidence) :
    applyRule check_890ec2f34624_9 e = result check_890ec2f34624_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_890ec2f34624_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_890ec2f34624_9.response = .yes :=
  triggered_iff check_890ec2f34624_9 e
example : tests check_890ec2f34624_9 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f7a02b78e55d9
原文节选
第三十二条（节选）　因城市基础设施建设、大型群体性活动等需要临时占用道路路内停车泊位的，由公安机关交通管理部门向社会公告。
分句明示条件·完整前件与指定办理分支
-/
def check_e298ba20766e_32 : Rule :=
  ⟨"因城市基础设施建设、大型群体性活动等需要临时占用道路路内停车泊位的", "由公安机关交通管理部门向社会公告", .assignment⟩
theorem rule_e298ba20766e_32 (e : Evidence) :
    applyRule check_e298ba20766e_32 e = result check_e298ba20766e_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e298ba20766e_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e298ba20766e_32.response = .yes :=
  triggered_iff check_e298ba20766e_32 e
example : tests check_e298ba20766e_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第二十条（节选）　在河湖管理范围内倾倒、填埋、堆放、弃置、处理固体废物，涉及长江流域的，依照《中华人民共和国长江保护法》执行。
分句明示条件·完整前件与适用依据分支
-/
def check_13c7196527c7_20 : Rule :=
  ⟨"在河湖管理范围内倾倒、填埋、堆放、弃置、处理固体废物，涉及长江流域的", "依照《中华人民共和国长江保护法》执行", .referral⟩
theorem rule_13c7196527c7_20 (e : Evidence) :
    applyRule check_13c7196527c7_20 e = result check_13c7196527c7_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_13c7196527c7_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_13c7196527c7_20.response = .yes :=
  triggered_iff check_13c7196527c7_20 e
example : tests check_13c7196527c7_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970695f8240e
原文节选
第六十九条（节选）　依照本条例规定，对个人处三万元以上罚款、单位处二十万元以上罚款或者作出责令停产停业等处罚决定的，应当告知当事人有要求举行听证的权利。
分句明示条件·完整前件与应办分支
-/
def check_13c7196527c7_69 : Rule :=
  ⟨"依照本条例规定，对个人处三万元以上罚款、单位处二十万元以上罚款或者作出责令停产停业等处罚决定的", "应当告知当事人有要求举行听证的权利", .duty⟩
theorem rule_13c7196527c7_69 (e : Evidence) :
    applyRule check_13c7196527c7_69 e = result check_13c7196527c7_69.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_13c7196527c7_69.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_13c7196527c7_69.response = .yes :=
  triggered_iff check_13c7196527c7_69 e
example : tests check_13c7196527c7_69 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第三条（节选）　国家对涉案物品的价格鉴证另有规定的，按有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_c82fa09f88f7_3 : Rule :=
  ⟨"国家对涉案物品的价格鉴证另有规定的", "按有关规定执行", .referral⟩
theorem rule_c82fa09f88f7_3 (e : Evidence) :
    applyRule check_c82fa09f88f7_3 e = result check_c82fa09f88f7_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c82fa09f88f7_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c82fa09f88f7_3.response = .yes :=
  triggered_iff check_c82fa09f88f7_3 e
example : tests check_c82fa09f88f7_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第二十二条（节选）　司法机关、行政执法机关、海关和仲裁机构工作人员违反本条例规定，委托非价格认证中心进行价格鉴证的，由有关部门视其情节给予行政处分；
分句明示条件·完整前件与指定办理分支
-/
def check_c82fa09f88f7_22 : Rule :=
  ⟨"司法机关、行政执法机关、海关和仲裁机构工作人员违反本条例规定，委托非价格认证中心进行价格鉴证的", "由有关部门视其情节给予行政处分", .assignment⟩
theorem rule_c82fa09f88f7_22 (e : Evidence) :
    applyRule check_c82fa09f88f7_22 e = result check_c82fa09f88f7_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c82fa09f88f7_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c82fa09f88f7_22.response = .yes :=
  triggered_iff check_c82fa09f88f7_22 e
example : tests check_c82fa09f88f7_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市涉案物品价格鉴证条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79a53ee8521e
原文节选
第二十三条（节选）　非价格认证中心从事涉案物品价格鉴证的，由价格行政管理部门给予警告，没收违法所得。
分句明示条件·完整前件与指定办理分支
-/
def check_c82fa09f88f7_23 : Rule :=
  ⟨"非价格认证中心从事涉案物品价格鉴证的", "由价格行政管理部门给予警告，没收违法所得", .assignment⟩
theorem rule_c82fa09f88f7_23 (e : Evidence) :
    applyRule check_c82fa09f88f7_23 e = result check_c82fa09f88f7_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c82fa09f88f7_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c82fa09f88f7_23.response = .yes :=
  triggered_iff check_c82fa09f88f7_23 e
example : tests check_c82fa09f88f7_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第三十四条（节选）　暂存点的有害垃圾属于危险废物的，由生态环境部门按照危险废物依法管理。
分句明示条件·完整前件与指定办理分支
-/
def check_bd90f033091b_34 : Rule :=
  ⟨"暂存点的有害垃圾属于危险废物的", "由生态环境部门按照危险废物依法管理", .assignment⟩
theorem rule_bd90f033091b_34 (e : Evidence) :
    applyRule check_bd90f033091b_34 e = result check_bd90f033091b_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bd90f033091b_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bd90f033091b_34.response = .yes :=
  triggered_iff check_bd90f033091b_34 e
example : tests check_bd90f033091b_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176096991d632bd
原文节选
第三十五条（节选）　生活垃圾收集、转运场所位于城市道路两侧的，公安机关交通管理部门应当根据生活垃圾收集、转运的需要，划定禁止其他车辆停放的范围。
分句明示条件·完整前件与应办分支
-/
def check_bd90f033091b_35 : Rule :=
  ⟨"生活垃圾收集、转运场所位于城市道路两侧的", "公安机关交通管理部门应当根据生活垃圾收集、转运的需要，划定禁止其他车辆停放的范围", .duty⟩
theorem rule_bd90f033091b_35 (e : Evidence) :
    applyRule check_bd90f033091b_35 e = result check_bd90f033091b_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bd90f033091b_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bd90f033091b_35.response = .yes :=
  triggered_iff check_bd90f033091b_35 e
example : tests check_bd90f033091b_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市秦岭生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191504445019193468dc31281
原文节选
第九十八条（节选）　本条例有关秦岭分区保护的规定与生态保护红线的有关规定不一致的，按照从严管理的原则执行。
分句明示条件·完整前件与适用依据分支
-/
def check_d3c2dd0ec7f5_98 : Rule :=
  ⟨"本条例有关秦岭分区保护的规定与生态保护红线的有关规定不一致的", "按照从严管理的原则执行", .referral⟩
theorem rule_d3c2dd0ec7f5_98 (e : Evidence) :
    applyRule check_d3c2dd0ec7f5_98 e = result check_d3c2dd0ec7f5_98.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d3c2dd0ec7f5_98.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d3c2dd0ec7f5_98.response = .yes :=
  triggered_iff check_d3c2dd0ec7f5_98 e
example : tests check_d3c2dd0ec7f5_98 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市统计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79affda20685
原文节选
第三十八条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_96b0e35bfeda_38 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或提起行政诉讼", .option⟩
theorem rule_96b0e35bfeda_38 (e : Evidence) :
    applyRule check_96b0e35bfeda_38 e = result check_96b0e35bfeda_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_96b0e35bfeda_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_96b0e35bfeda_38.response = .yes :=
  triggered_iff check_96b0e35bfeda_38 e
example : tests check_96b0e35bfeda_38 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第四十七条（节选）　单位或者一般限养区内的个人未对烈性犬、大型犬实行拴养或者圈养的，由公安机关责令改正；
分句明示条件·完整前件与指定办理分支
-/
def check_763c0c26e42b_47 : Rule :=
  ⟨"单位或者一般限养区内的个人未对烈性犬、大型犬实行拴养或者圈养的", "由公安机关责令改正", .assignment⟩
theorem rule_763c0c26e42b_47 (e : Evidence) :
    applyRule check_763c0c26e42b_47 e = result check_763c0c26e42b_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_763c0c26e42b_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_763c0c26e42b_47.response = .yes :=
  triggered_iff check_763c0c26e42b_47 e
example : tests check_763c0c26e42b_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
