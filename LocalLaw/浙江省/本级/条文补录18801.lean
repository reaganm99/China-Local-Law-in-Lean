import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《浙江省乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a025b39574101
原文节选
第三条（节选）　乡镇人民代表大会是地方国家权力机关，由选民直接选举的代表组成，实行民主集中制。
事项与原文指定办理方
-/
def check_9b4fa6d2f573_3 : Rule :=
  ⟨"乡镇人民代表大会是地方国家权力机关，", "由选民直接选举的代表组成，实行民主集中制", .assignment⟩
theorem rule_9b4fa6d2f573_3 (e : Evidence) :
    applyRule check_9b4fa6d2f573_3 e = result check_9b4fa6d2f573_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9b4fa6d2f573_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9b4fa6d2f573_3.response = .yes :=
  triggered_iff check_9b4fa6d2f573_3 e
example : tests check_9b4fa6d2f573_3 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第四十五条（节选）　其招聘使用、职责规范和管理监督等，由省高级人民法院、省人民检察院和省司法行政部门参照本条例确定的原则规定。
事项与原文指定办理方
-/
def check_27ae4f0e088d_45 : Rule :=
  ⟨"其招聘使用、职责规范和管理监督等，", "由省高级人民法院、省人民检察院和省司法行政部门参照本条例确定的原则规定", .assignment⟩
theorem rule_27ae4f0e088d_45 (e : Evidence) :
    applyRule check_27ae4f0e088d_45 e = result check_27ae4f0e088d_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_27ae4f0e088d_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_27ae4f0e088d_45.response = .yes :=
  triggered_iff check_27ae4f0e088d_45 e
example : tests check_27ae4f0e088d_45 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817b14a0ad017b1a599bec0fd0
原文节选
第十六条（节选）　结合已有生猪定点屠宰厂（场）增设的牛、羊屠宰加工场所，其设置条件和审批程序由省农业农村主管部门参照《生猪屠宰管理条例》相关规定制定，报省人民政府同意后实施。
事项与原文指定办理方
-/
def check_9948e00ffb02_16 : Rule :=
  ⟨"结合已有生猪定点屠宰厂（场）增设的牛、羊屠宰加工场所，其设置条件和审批程序", "由省农业农村主管部门参照《生猪屠宰管理条例》相关规定制定，报省人民政府同意后实施", .assignment⟩
theorem rule_9948e00ffb02_16 (e : Evidence) :
    applyRule check_9948e00ffb02_16 e = result check_9948e00ffb02_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9948e00ffb02_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9948e00ffb02_16.response = .yes :=
  triggered_iff check_9948e00ffb02_16 e
example : tests check_9948e00ffb02_16 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第四十条（节选）　对国家机关、事业单位、社会团体执行劳动保障法律、法规、规章的情况进行监督检查，由人力资源社会保障主管部门根据其职责，依照本条例规定实施。
事项与原文指定办理方
-/
def check_6dd90267e2bc_40 : Rule :=
  ⟨"对国家机关、事业单位、社会团体执行劳动保障法律、法规、规章的情况进行监督检查，", "由人力资源社会保障主管部门根据其职责，依照本条例规定实施", .assignment⟩
theorem rule_6dd90267e2bc_40 (e : Evidence) :
    applyRule check_6dd90267e2bc_40 e = result check_6dd90267e2bc_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6dd90267e2bc_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6dd90267e2bc_40.response = .yes :=
  triggered_iff check_6dd90267e2bc_40 e
example : tests check_6dd90267e2bc_40 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d49faef81488
原文节选
第二十六条（节选）　大病保险资金由职工基本医疗保险和城乡居民基本医疗保险参保人员按照规定标准筹集，实行专账管理和独立核算。
事项与原文指定办理方
-/
def check_52971fd3a364_26 : Rule :=
  ⟨"大病保险资金", "由职工基本医疗保险和城乡居民基本医疗保险参保人员按照规定标准筹集，实行专账管理和独立核算", .assignment⟩
theorem rule_52971fd3a364_26 (e : Evidence) :
    applyRule check_52971fd3a364_26 e = result check_52971fd3a364_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52971fd3a364_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52971fd3a364_26.response = .yes :=
  triggered_iff check_52971fd3a364_26 e
example : tests check_52971fd3a364_26 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省县、乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc8a0b9a48e5
原文节选
第四条（节选）　县、乡两级人民代表大会的代表，由选民直接选举产生。
事项与原文指定办理方
-/
def check_9ec180083ac7_4 : Rule :=
  ⟨"县、乡两级人民代表大会的代表，", "由选民直接选举产生", .assignment⟩
theorem rule_9ec180083ac7_4 (e : Evidence) :
    applyRule check_9ec180083ac7_4 e = result check_9ec180083ac7_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9ec180083ac7_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9ec180083ac7_4.response = .yes :=
  triggered_iff check_9ec180083ac7_4 e
example : tests check_9ec180083ac7_4 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a064ef3a70097b
原文节选
第六条（节选）　本条例规定的行政处罚以及与行政处罚相关的行政强制等职权，除本条例有特别规定的外，由市容环境卫生主管部门实施。
事项与原文指定办理方
-/
def check_6d2c6d399ac6_6 : Rule :=
  ⟨"本条例规定的行政处罚以及与行政处罚相关的行政强制等职权，除本条例有特别规定的外，", "由市容环境卫生主管部门实施", .assignment⟩
theorem rule_6d2c6d399ac6_6 (e : Evidence) :
    applyRule check_6d2c6d399ac6_6 e = result check_6d2c6d399ac6_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6d2c6d399ac6_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6d2c6d399ac6_6.response = .yes :=
  triggered_iff check_6d2c6d399ac6_6 e
example : tests check_6d2c6d399ac6_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第三十九条（节选）　经办机构开展失业保险和促进就业工作所需经费及税务机关征收失业保险费所需经费列入预算，由同级财政拨付。
事项与原文指定办理方
-/
def check_42b2993ab379_39 : Rule :=
  ⟨"经办机构开展失业保险和促进就业工作所需经费及税务机关征收失业保险费所需经费列入预算，", "由同级财政拨付", .assignment⟩
theorem rule_42b2993ab379_39 (e : Evidence) :
    applyRule check_42b2993ab379_39 e = result check_42b2993ab379_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_42b2993ab379_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_42b2993ab379_39.response = .yes :=
  triggered_iff check_42b2993ab379_39 e
example : tests check_42b2993ab379_39 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第六十三条（节选）　本条例规定的行政处罚，由应急管理部门和其他负有安全生产监督管理职责的部门按照职责分工决定。
事项与原文指定办理方
-/
def check_b5167ffa0dff_63 : Rule :=
  ⟨"本条例规定的行政处罚，", "由应急管理部门和其他负有安全生产监督管理职责的部门按照职责分工决定", .assignment⟩
theorem rule_b5167ffa0dff_63 (e : Evidence) :
    applyRule check_b5167ffa0dff_63 e = result check_b5167ffa0dff_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b5167ffa0dff_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b5167ffa0dff_63.response = .yes :=
  triggered_iff check_b5167ffa0dff_63 e
example : tests check_b5167ffa0dff_63 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第三十二条（节选）　公民变更民族成份，由县级以上民族事务行政主管部门、公安机关按照相关规定执行。
事项与原文指定办理方
-/
def check_adda88e9c657_32 : Rule :=
  ⟨"公民变更民族成份，", "由县级以上民族事务行政主管部门、公安机关按照相关规定执行", .assignment⟩
theorem rule_adda88e9c657_32 (e : Evidence) :
    applyRule check_adda88e9c657_32 e = result check_adda88e9c657_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_adda88e9c657_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_adda88e9c657_32.response = .yes :=
  triggered_iff check_adda88e9c657_32 e
example : tests check_adda88e9c657_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第十条（节选）　在征兵工作中作出显著成绩的单位和个人，由县级以上人民政府和兵役机关予以表彰、奖励。
事项与原文指定办理方
-/
def check_639556777e20_10 : Rule :=
  ⟨"在征兵工作中作出显著成绩的单位和个人，", "由县级以上人民政府和兵役机关予以表彰、奖励", .assignment⟩
theorem rule_639556777e20_10 (e : Evidence) :
    applyRule check_639556777e20_10 e = result check_639556777e20_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_639556777e20_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_639556777e20_10.response = .yes :=
  triggered_iff check_639556777e20_10 e
example : tests check_639556777e20_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128002839416f
原文节选
第四十四条（节选）　县（市、区）人民政府依照有关兵役法律、行政法规及本条例实施的行政处罚，由县（市、区）兵役机关具体办理。
事项与原文指定办理方
-/
def check_639556777e20_44 : Rule :=
  ⟨"县（市、区）人民政府依照有关兵役法律、行政法规及本条例实施的行政处罚，", "由县（市、区）兵役机关具体办理", .assignment⟩
theorem rule_639556777e20_44 (e : Evidence) :
    applyRule check_639556777e20_44 e = result check_639556777e20_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_639556777e20_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_639556777e20_44.response = .yes :=
  triggered_iff check_639556777e20_44 e
example : tests check_639556777e20_44 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省港口管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0652b3fc76412
原文节选
第四十九条（节选）　渔业港口由县级以上人民政府渔业主管部门按照国家有关规定管理。
事项与原文指定办理方
-/
def check_8c2858cb0fb8_49 : Rule :=
  ⟨"渔业港口", "由县级以上人民政府渔业主管部门按照国家有关规定管理", .assignment⟩
theorem rule_8c2858cb0fb8_49 (e : Evidence) :
    applyRule check_8c2858cb0fb8_49 e = result check_8c2858cb0fb8_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8c2858cb0fb8_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8c2858cb0fb8_49.response = .yes :=
  triggered_iff check_8c2858cb0fb8_49 e
example : tests check_8c2858cb0fb8_49 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第二十五条（节选）　基本养老保险个人账户储存额，每年按记账利率计息一次，记账利率由省人民政府参考城乡居民银行存款同期利率和职工平均工资增长率确定并予公布。
事项与原文指定办理方
-/
def check_e81b1a594a42_25 : Rule :=
  ⟨"基本养老保险个人账户储存额，每年按记账利率计息一次，记账利率", "由省人民政府参考城乡居民银行存款同期利率和职工平均工资增长率确定并予公布", .assignment⟩
theorem rule_e81b1a594a42_25 (e : Evidence) :
    applyRule check_e81b1a594a42_25 e = result check_e81b1a594a42_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e81b1a594a42_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e81b1a594a42_25.response = .yes :=
  triggered_iff check_e81b1a594a42_25 e
example : tests check_e81b1a594a42_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省航道管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176888db0911552
原文节选
第四十七条（节选）　港口等企业事业单位自行建设的专用航道由建设单位或者使用单位养护和管理，并接受航道主管部门的监督检查。
事项与原文指定办理方
-/
def check_ca370df2a79b_47 : Rule :=
  ⟨"港口等企业事业单位自行建设的专用航道", "由建设单位或者使用单位养护和管理，并接受航道主管部门的监督检查", .assignment⟩
theorem rule_ca370df2a79b_47 (e : Evidence) :
    applyRule check_ca370df2a79b_47 e = result check_ca370df2a79b_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ca370df2a79b_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ca370df2a79b_47.response = .yes :=
  triggered_iff check_ca370df2a79b_47 e
example : tests check_ca370df2a79b_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《浙江省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176843db29103b1
原文节选
第六条（节选）　见义勇为行为的确认，由行为发生地的公安机关负责。
事项与原文指定办理方
-/
def check_a218555e218d_6 : Rule :=
  ⟨"见义勇为行为的确认，", "由行为发生地的公安机关负责", .assignment⟩
theorem rule_a218555e218d_6 (e : Evidence) :
    applyRule check_a218555e218d_6 e = result check_a218555e218d_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a218555e218d_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a218555e218d_6.response = .yes :=
  triggered_iff check_a218555e218d_6 e
example : tests check_a218555e218d_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
