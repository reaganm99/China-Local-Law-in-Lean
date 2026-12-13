import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《贵州省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195037644ec60c0
原文节选
第四十六条（节选）　国民经济和社会发展计划、省级预算经省人民代表大会批准后，在执行过程中必须作部分调整的，省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准。
按条内指引核对完整前件与应办分支
-/
def check_98c09cfc92aa_46 : Rule :=
  ⟨"国民经济和社会发展计划、省级预算经省人民代表大会批准后，在执行过程中必须作部分调整的", "省人民政府应当将调整方案提请省人民代表大会常务委员会审查和批准", .duty⟩
theorem rule_98c09cfc92aa_46 (e : Evidence) :
    applyRule check_98c09cfc92aa_46 e = result check_98c09cfc92aa_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_98c09cfc92aa_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_98c09cfc92aa_46.response = .yes :=
  triggered_iff check_98c09cfc92aa_46 e
example : tests check_98c09cfc92aa_46 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116d92c01657
原文节选
第九条（节选）　禁止生产区标示牌载明内容发生变更或者产地环境改善并符合农产品产地安全标准的，县级以上人民政府农业行政主管部门应当及时提出调整建议，报本级人民政府批准公布。
按条内指引核对完整前件与应办分支
-/
def check_3e277fbdb6ae_9 : Rule :=
  ⟨"禁止生产区标示牌载明内容发生变更或者产地环境改善并符合农产品产地安全标准的", "县级以上人民政府农业行政主管部门应当及时提出调整建议，报本级人民政府批准公布", .duty⟩
theorem rule_3e277fbdb6ae_9 (e : Evidence) :
    applyRule check_3e277fbdb6ae_9 e = result check_3e277fbdb6ae_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3e277fbdb6ae_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3e277fbdb6ae_9.response = .yes :=
  triggered_iff check_3e277fbdb6ae_9 e
example : tests check_3e277fbdb6ae_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d019a7055b
原文节选
第十四条（节选）　所有权和经营权分离的，由所有权人与经营权人约定管护责任，没有约定的，由经营权人承担管护责任。
按条内指引核对完整前件与指定办理分支
-/
def check_6ef9cc845d8f_14 : Rule :=
  ⟨"所有权和经营权分离的，由所有权人与经营权人约定管护责任，没有约定的", "由经营权人承担管护责任", .assignment⟩
theorem rule_6ef9cc845d8f_14 (e : Evidence) :
    applyRule check_6ef9cc845d8f_14 e = result check_6ef9cc845d8f_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6ef9cc845d8f_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6ef9cc845d8f_14.response = .yes :=
  triggered_iff check_6ef9cc845d8f_14 e
example : tests check_6ef9cc845d8f_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省各级人民代表大会代表选举条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c1087dc34243a
原文节选
第五十五条（节选）　国家工作人员有前款所列行为的，还应当依法给予处分。
按条内指引核对完整前件与应办分支
-/
def check_e5d95655f0a8_55 : Rule :=
  ⟨"国家工作人员有前款所列行为的", "还应当依法给予处分", .duty⟩
theorem rule_e5d95655f0a8_55 (e : Evidence) :
    applyRule check_e5d95655f0a8_55 e = result check_e5d95655f0a8_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e5d95655f0a8_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e5d95655f0a8_55.response = .yes :=
  triggered_iff check_e5d95655f0a8_55 e
example : tests check_e5d95655f0a8_55 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116dd49c1ce7
原文节选
第四十八条（节选）　城乡规划主管部门在查处违反《中华人民共和国城乡规划法》及本条例规定的行为时，发现国家机关工作人员依法应当给予行政处分的，应当向其任免机关或者监察机关提出处分建议。
按条内指引核对完整前件与应办分支
-/
def check_92bb440979f4_48 : Rule :=
  ⟨"城乡规划主管部门在查处违反《中华人民共和国城乡规划法》及本条例规定的行为时，发现国家机关工作人员依法应当给予行政处分的", "应当向其任免机关或者监察机关提出处分建议", .duty⟩
theorem rule_92bb440979f4_48 (e : Evidence) :
    applyRule check_92bb440979f4_48 e = result check_92bb440979f4_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_92bb440979f4_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_92bb440979f4_48.response = .yes :=
  triggered_iff check_92bb440979f4_48 e
example : tests check_92bb440979f4_48 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省大数据安全保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d13ff31d657d6
原文节选
第十七条（节选）　留存的数据应当用于合法目的，不得非法向他人提供、查阅、复制和传播。
按条内指引核对完整前件与禁止分支
-/
def check_a29264758ec6_17 : Rule :=
  ⟨"留存的数据应当用于合法目的", "不得非法向他人提供、查阅、复制和传播", .ban⟩
theorem rule_a29264758ec6_17 (e : Evidence) :
    applyRule check_a29264758ec6_17 e = result check_a29264758ec6_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a29264758ec6_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a29264758ec6_17.response = .yes :=
  triggered_iff check_a29264758ec6_17 e
example : tests check_a29264758ec6_17 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省数据流通交易促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019159fd59ef1762
原文节选
第三十五条（节选）　省人民政府数据主管部门应当会同网信、公安、国家安全等部门定期对数据交易场所履行数据流通交易安全责任、落实数据流通交易安全管理制度和保护技术措施等情况进行检查，发现数据交易场所存在安全风险的，应当提出整改要求并督促落实。
按条内指引核对完整前件与应办分支
-/
def check_10153274ecca_35 : Rule :=
  ⟨"省人民政府数据主管部门应当会同网信、公安、国家安全等部门定期对数据交易场所履行数据流通交易安全责任、落实数据流通交易安全管理制度和保护技术措施等情况进行检查，发现数据交易场所存在安全风险的", "应当提出整改要求并督促落实", .duty⟩
theorem rule_10153274ecca_35 (e : Evidence) :
    applyRule check_10153274ecca_35 e = result check_10153274ecca_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_10153274ecca_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_10153274ecca_35.response = .yes :=
  triggered_iff check_10153274ecca_35 e
example : tests check_10153274ecca_35 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a538a4e0604e6
原文节选
第十三条（节选）　销售依法应当取得型号核准的无线电发射设备的，销售商应当按照有关规定通过书面或者网络等方式，将经营主体的名称、统一社会信用代码、联系方式、经营地址以及销售设备的类型型号、生产厂商名称、型号核准代码等信息向注册地派出机构备案，并对备案信息的真实性负责。
按条内指引核对完整前件与应办分支
-/
def check_930d5c4b7697_13 : Rule :=
  ⟨"销售依法应当取得型号核准的无线电发射设备的", "销售商应当按照有关规定通过书面或者网络等方式，将经营主体的名称、统一社会信用代码、联系方式、经营地址以及销售设备的类型型号、生产厂商名称、型号核准代码等信息向注册地派出机构备案，并对备案信息的真实性负责", .duty⟩
theorem rule_930d5c4b7697_13 (e : Evidence) :
    applyRule check_930d5c4b7697_13 e = result check_930d5c4b7697_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_930d5c4b7697_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_930d5c4b7697_13.response = .yes :=
  triggered_iff check_930d5c4b7697_13 e
example : tests check_930d5c4b7697_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801784446fe5162d9
原文节选
第三十条（节选）　县级以上人民政府司法行政部门发现前款规定单位不履行法治宣传教育工作职责的，应当及时通报其主管单位。
按条内指引核对完整前件与应办分支
-/
def check_5b26eb0e5cc7_30 : Rule :=
  ⟨"县级以上人民政府司法行政部门发现前款规定单位不履行法治宣传教育工作职责的", "应当及时通报其主管单位", .duty⟩
theorem rule_5b26eb0e5cc7_30 (e : Evidence) :
    applyRule check_5b26eb0e5cc7_30 e = result check_5b26eb0e5cc7_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5b26eb0e5cc7_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5b26eb0e5cc7_30.response = .yes :=
  triggered_iff check_5b26eb0e5cc7_30 e
example : tests check_5b26eb0e5cc7_30 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019efc8467a24f4d
原文节选
第二十条（节选）　经营者以先消费后结算提供服务的，除按照相关规定进行明码标价外，还应当在结算前向消费者出具结算清单，列明所消费的服务项目、价格以及总收费金额等信息。
按条内指引核对完整前件与应办分支
-/
def check_e89378e5bdcf_20 : Rule :=
  ⟨"经营者以先消费后结算提供服务的", "除按照相关规定进行明码标价外，还应当在结算前向消费者出具结算清单，列明所消费的服务项目、价格以及总收费金额等信息", .duty⟩
theorem rule_e89378e5bdcf_20 (e : Evidence) :
    applyRule check_e89378e5bdcf_20 e = result check_e89378e5bdcf_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e89378e5bdcf_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e89378e5bdcf_20.response = .yes :=
  triggered_iff check_e89378e5bdcf_20 e
example : tests check_e89378e5bdcf_20 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《贵州省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d1164fff41c67
原文节选
第二十二条（节选）　道路运输经营者承担前款任务的，由车辆实际使用单位或者县级以上人民政府给予补偿。
按条内指引核对完整前件与指定办理分支
-/
def check_af7c70afe5e8_22 : Rule :=
  ⟨"道路运输经营者承担前款任务的", "由车辆实际使用单位或者县级以上人民政府给予补偿", .assignment⟩
theorem rule_af7c70afe5e8_22 (e : Evidence) :
    applyRule check_af7c70afe5e8_22 e = result check_af7c70afe5e8_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_af7c70afe5e8_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_af7c70afe5e8_22.response = .yes :=
  triggered_iff check_af7c70afe5e8_22 e
example : tests check_af7c70afe5e8_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
