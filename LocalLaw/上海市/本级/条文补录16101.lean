import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《上海市中华鲟保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201739dada33e1847
原文节选
第三十七条（节选）　任何单位和个人，违反生态环境法律、法规，除依法承担相应的行政责任、刑事责任外，造成中华鲟栖息水域生态环境损害的，还应当依法承担相应的生态环境损害赔偿责任。
分句明示条件·完整前件与应办分支
-/
def check_33c7f98e845e_37 : Rule :=
  ⟨"任何单位和个人，违反生态环境法律、法规，除依法承担相应的行政责任、刑事责任外，造成中华鲟栖息水域生态环境损害的", "还应当依法承担相应的生态环境损害赔偿责任", .duty⟩
theorem rule_33c7f98e845e_37 (e : Evidence) :
    applyRule check_33c7f98e845e_37 e = result check_33c7f98e845e_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_33c7f98e845e_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_33c7f98e845e_37.response = .yes :=
  triggered_iff check_33c7f98e845e_37 e
example : tests check_33c7f98e845e_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市人口与计划生育条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4f90542e04f4
原文节选
第四十四条（节选）　机构和个人开展非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠手术的，按照国家有关法律、法规处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_638d23623fa4_44 : Rule :=
  ⟨"机构和个人开展非医学需要的胎儿性别鉴定或者选择性别的人工终止妊娠手术的", "按照国家有关法律、法规处罚", .referral⟩
theorem rule_638d23623fa4_44 (e : Evidence) :
    applyRule check_638d23623fa4_44 e = result check_638d23623fa4_44.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_638d23623fa4_44.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_638d23623fa4_44.response = .yes :=
  triggered_iff check_638d23623fa4_44 e
example : tests check_638d23623fa4_44 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市价格管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285cc89f1c03
原文节选
第三十七条（节选）　阻碍价格监督检查人员执行公务，伤害价格监督检查人员的，由公安机关依照《中华人民共和国治安管理处罚法》的规定给予处罚；
分句明示条件·完整前件与指定办理分支
-/
def check_af5ba4684db7_37 : Rule :=
  ⟨"阻碍价格监督检查人员执行公务，伤害价格监督检查人员的", "由公安机关依照《中华人民共和国治安管理处罚法》的规定给予处罚", .assignment⟩
theorem rule_af5ba4684db7_37 (e : Evidence) :
    applyRule check_af5ba4684db7_37 e = result check_af5ba4684db7_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_af5ba4684db7_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_af5ba4684db7_37.response = .yes :=
  triggered_iff check_af5ba4684db7_37 e
example : tests check_af5ba4684db7_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第四十五条（节选）　本条例第四十二条、第四十四条中的工资收入按劳动者解除或者终止劳动合同前十二个月的平均工资收入计算，劳动者月平均工资收入低于本市职工最低工资标准的，按本市职工最低工资标准计算。
分句明示条件·完整前件与适用依据分支
-/
def check_0c5515efa38c_45 : Rule :=
  ⟨"本条例第四十二条、第四十四条中的工资收入按劳动者解除或者终止劳动合同前十二个月的平均工资收入计算，劳动者月平均工资收入低于本市职工最低工资标准的", "按本市职工最低工资标准计算", .referral⟩
theorem rule_0c5515efa38c_45 (e : Evidence) :
    applyRule check_0c5515efa38c_45 e = result check_0c5515efa38c_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0c5515efa38c_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0c5515efa38c_45.response = .yes :=
  triggered_iff check_0c5515efa38c_45 e
example : tests check_0c5515efa38c_45 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第五十条（节选）　具有本条例第四十八条、第四十九条情形之一并造成严重后果的，依法按照本条第一款的规定处罚。
分句明示条件·完整前件与适用依据分支
-/
def check_48d2c42b3aa9_50 : Rule :=
  ⟨"具有本条例第四十八条、第四十九条情形之一并造成严重后果的", "依法按照本条第一款的规定处罚", .referral⟩
theorem rule_48d2c42b3aa9_50 (e : Evidence) :
    applyRule check_48d2c42b3aa9_50 e = result check_48d2c42b3aa9_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_48d2c42b3aa9_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_48d2c42b3aa9_50.response = .yes :=
  triggered_iff check_48d2c42b3aa9_50 e
example : tests check_48d2c42b3aa9_50 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市各级人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c517332c04c82
原文节选
第五十七条（节选）　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以依法组织关于特定问题的调查委员会。
分句明示条件·完整前件与可选分支
-/
def check_c63def2813fc_57 : Rule :=
  ⟨"常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以依法组织关于特定问题的调查委员会", .option⟩
theorem rule_c63def2813fc_57 (e : Evidence) :
    applyRule check_c63def2813fc_57 e = result check_c63def2813fc_57.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c63def2813fc_57.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c63def2813fc_57.response = .yes :=
  triggered_iff check_c63def2813fc_57 e
example : tests check_c63def2813fc_57 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第二条（节选）　有关法律、法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全等另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_52431c4bad2c_2 : Rule :=
  ⟨"有关法律、法规对消防安全、道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全等另有规定的", "适用其规定", .referral⟩
theorem rule_52431c4bad2c_2 (e : Evidence) :
    applyRule check_52431c4bad2c_2 e = result check_52431c4bad2c_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52431c4bad2c_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52431c4bad2c_2.response = .yes :=
  triggered_iff check_52431c4bad2c_2 e
example : tests check_52431c4bad2c_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128598b6018ec
原文节选
第八条（节选）　户籍在本市的归侨、归侨子女或者华侨子女，其户籍在其他省市的配偶要求来本市落户的，公安机关应当依据有关规定优先办理户籍。
分句明示条件·完整前件与应办分支
-/
def check_ddbce27c6e02_8 : Rule :=
  ⟨"户籍在本市的归侨、归侨子女或者华侨子女，其户籍在其他省市的配偶要求来本市落户的", "公安机关应当依据有关规定优先办理户籍", .duty⟩
theorem rule_ddbce27c6e02_8 (e : Evidence) :
    applyRule check_ddbce27c6e02_8 e = result check_ddbce27c6e02_8.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ddbce27c6e02_8.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ddbce27c6e02_8.response = .yes :=
  triggered_iff check_ddbce27c6e02_8 e
example : tests check_ddbce27c6e02_8 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第七十条（节选）　违反本条例第二十九条第二款、第三款规定，个人虚构事实、夸大困难骗取他人捐赠，或者募款金额达到上限，个人求助目的已经实现或者消失，但未主动申明不再继续接受捐赠的，依法承担相应法律责任。
分句明示条件·完整前件与适用依据分支
-/
def check_c72788648042_70 : Rule :=
  ⟨"违反本条例第二十九条第二款、第三款规定，个人虚构事实、夸大困难骗取他人捐赠，或者募款金额达到上限，个人求助目的已经实现或者消失，但未主动申明不再继续接受捐赠的", "依法承担相应法律责任", .referral⟩
theorem rule_c72788648042_70 (e : Evidence) :
    applyRule check_c72788648042_70 e = result check_c72788648042_70.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c72788648042_70.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c72788648042_70.response = .yes :=
  triggered_iff check_c72788648042_70 e
example : tests check_c72788648042_70 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市慈善条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b7de6d6605
原文节选
第七十一条（节选）　自然人、法人和非法人组织假借慈善名义或者假冒慈善组织骗取财产，或者虚构个人求助事实骗取财产的，由公安机关依法查处。
分句明示条件·完整前件与指定办理分支
-/
def check_c72788648042_71 : Rule :=
  ⟨"自然人、法人和非法人组织假借慈善名义或者假冒慈善组织骗取财产，或者虚构个人求助事实骗取财产的", "由公安机关依法查处", .assignment⟩
theorem rule_c72788648042_71 (e : Evidence) :
    applyRule check_c72788648042_71 e = result check_c72788648042_71.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c72788648042_71.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c72788648042_71.response = .yes :=
  triggered_iff check_c72788648042_71 e
example : tests check_c72788648042_71 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市技术市场条例》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a38157edb075b
原文节选
第二十五条（节选）　技术交易服务机构在业务活动中有欺骗、胁迫等行为的，由市场监管行政部门根据情节轻重，没收其违法所得，责令改正，责令停业，并处以违法所得一至三倍的罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_2c0142faf49a_25 : Rule :=
  ⟨"技术交易服务机构在业务活动中有欺骗、胁迫等行为的", "由市场监管行政部门根据情节轻重，没收其违法所得，责令改正，责令停业，并处以违法所得一至三倍的罚款", .assignment⟩
theorem rule_2c0142faf49a_25 (e : Evidence) :
    applyRule check_2c0142faf49a_25 e = result check_2c0142faf49a_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2c0142faf49a_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2c0142faf49a_25.response = .yes :=
  triggered_iff check_2c0142faf49a_25 e
example : tests check_2c0142faf49a_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市文化娱乐市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852ccf31278
原文节选
第三十六条（节选）　营业性文化娱乐场所进行转承包经营的，由市或者区、县文化行政管理部门暂扣或者吊销其《文化经营许可证》。
分句明示条件·完整前件与指定办理分支
-/
def check_108575d75441_36 : Rule :=
  ⟨"营业性文化娱乐场所进行转承包经营的", "由市或者区、县文化行政管理部门暂扣或者吊销其《文化经营许可证》", .assignment⟩
theorem rule_108575d75441_36 (e : Evidence) :
    applyRule check_108575d75441_36 e = result check_108575d75441_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_108575d75441_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_108575d75441_36.response = .yes :=
  triggered_iff check_108575d75441_36 e
example : tests check_108575d75441_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市检验检测条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901955fdc5f097a50
原文节选
第六条（节选）　国家和本市对检验检测机构的监督管理部门未作明确规定的，由市场监管部门负责监督管理。
分句明示条件·完整前件与指定办理分支
-/
def check_7efc45a17005_6 : Rule :=
  ⟨"国家和本市对检验检测机构的监督管理部门未作明确规定的", "由市场监管部门负责监督管理", .assignment⟩
theorem rule_7efc45a17005_6 (e : Evidence) :
    applyRule check_7efc45a17005_6 e = result check_7efc45a17005_6.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7efc45a17005_6.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7efc45a17005_6.response = .yes :=
  triggered_iff check_7efc45a17005_6 e
example : tests check_7efc45a17005_6 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市民用机场地区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b90411ae4
原文节选
第五十三条（节选）　违反本条例规定，有破坏机场地区内治安秩序、影响民用航空安全、违反消防和道路交通管理规定的违法行为的，由机场地区公安部门依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_a263785f8cf4_53 : Rule :=
  ⟨"违反本条例规定，有破坏机场地区内治安秩序、影响民用航空安全、违反消防和道路交通管理规定的违法行为的", "由机场地区公安部门依法处理", .assignment⟩
theorem rule_a263785f8cf4_53 (e : Evidence) :
    applyRule check_a263785f8cf4_53 e = result check_a263785f8cf4_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a263785f8cf4_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a263785f8cf4_53.response = .yes :=
  triggered_iff check_a263785f8cf4_53 e
example : tests check_a263785f8cf4_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市水产养殖保护规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe51e136127
原文节选
第二十七条（节选）　当事人对渔业行政管理部门或者其所属的渔政监督管理机构作出的行政处罚决定不服的，可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_9902f1bb7bab_27 : Rule :=
  ⟨"当事人对渔业行政管理部门或者其所属的渔政监督管理机构作出的行政处罚决定不服的", "可以依照《中华人民共和国行政复议法》或者《中华人民共和国行政诉讼法》的规定，申请行政复议或者提起行政诉讼", .option⟩
theorem rule_9902f1bb7bab_27 (e : Evidence) :
    applyRule check_9902f1bb7bab_27 e = result check_9902f1bb7bab_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9902f1bb7bab_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9902f1bb7bab_27.response = .yes :=
  triggered_iff check_9902f1bb7bab_27 e
example : tests check_9902f1bb7bab_27 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市水路运输管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f780f83807
原文节选
第四十一条（节选）　违反本条例规定，其他行政管理部门根据法律、法规对同一违法行为已经作了处罚的，不再重复罚款处罚。
分句明示条件·完整前件与排除分支
-/
def check_8e8be50d9280_41 : Rule :=
  ⟨"违反本条例规定，其他行政管理部门根据法律、法规对同一违法行为已经作了处罚的", "不再重复罚款处罚", .exclusion⟩
theorem rule_8e8be50d9280_41 (e : Evidence) :
    applyRule check_8e8be50d9280_41 e = result check_8e8be50d9280_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8e8be50d9280_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8e8be50d9280_41.response = .yes :=
  triggered_iff check_8e8be50d9280_41 e
example : tests check_8e8be50d9280_41 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285b73ac1ac8
原文节选
第二十二条（节选）　举办焰火晚会以及其他大型焰火燃放活动的，主办单位应当依法向市或者区、县公安部门提出申请，取得《焰火燃放许可证》，并由符合行业标准规定条件的燃放作业单位燃放。
分句明示条件·完整前件与应办分支
-/
def check_0ff6f9b14ffd_22 : Rule :=
  ⟨"举办焰火晚会以及其他大型焰火燃放活动的", "主办单位应当依法向市或者区、县公安部门提出申请，取得《焰火燃放许可证》，并由符合行业标准规定条件的燃放作业单位燃放", .duty⟩
theorem rule_0ff6f9b14ffd_22 (e : Evidence) :
    applyRule check_0ff6f9b14ffd_22 e = result check_0ff6f9b14ffd_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0ff6f9b14ffd_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0ff6f9b14ffd_22.response = .yes :=
  triggered_iff check_0ff6f9b14ffd_22 e
example : tests check_0ff6f9b14ffd_22 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184e0e08477363c
原文节选
第五十三条（节选）　出现污染天气或者预报出现重污染天气以及根据国家要求保障重大活动的，有关行政管理部门应当根据应急预案的规定，采取暂停或者限制排污单位生产，停止易产生扬尘的作业活动或者采取降尘措施，限制高污染机动车行驶等应急措施，并向社会公告。
分句明示条件·完整前件与应办分支
-/
def check_5065a928fc91_53 : Rule :=
  ⟨"出现污染天气或者预报出现重污染天气以及根据国家要求保障重大活动的", "有关行政管理部门应当根据应急预案的规定，采取暂停或者限制排污单位生产，停止易产生扬尘的作业活动或者采取降尘措施，限制高污染机动车行驶等应急措施，并向社会公告", .duty⟩
theorem rule_5065a928fc91_53 (e : Evidence) :
    applyRule check_5065a928fc91_53 e = result check_5065a928fc91_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_5065a928fc91_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_5065a928fc91_53.response = .yes :=
  triggered_iff check_5065a928fc91_53 e
example : tests check_5065a928fc91_53 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第十六条（节选）　最低生活保障家庭有医疗、教育、住房、就业等特殊困难的，按照有关规定，给予相应专项救助。
分句明示条件·完整前件与适用依据分支
-/
def check_f63336d1b683_16 : Rule :=
  ⟨"最低生活保障家庭有医疗、教育、住房、就业等特殊困难的", "按照有关规定，给予相应专项救助", .referral⟩
theorem rule_f63336d1b683_16 (e : Evidence) :
    applyRule check_f63336d1b683_16 e = result check_f63336d1b683_16.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f63336d1b683_16.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f63336d1b683_16.response = .yes :=
  triggered_iff check_f63336d1b683_16 e
example : tests check_f63336d1b683_16 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第十七条（节选）　最低生活保障边缘家庭有医疗、教育、住房、就业等特殊困难的，按照有关规定，给予相应专项救助。
分句明示条件·完整前件与适用依据分支
-/
def check_f63336d1b683_17 : Rule :=
  ⟨"最低生活保障边缘家庭有医疗、教育、住房、就业等特殊困难的", "按照有关规定，给予相应专项救助", .referral⟩
theorem rule_f63336d1b683_17 (e : Evidence) :
    applyRule check_f63336d1b683_17 e = result check_f63336d1b683_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f63336d1b683_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f63336d1b683_17.response = .yes :=
  triggered_iff check_f63336d1b683_17 e
example : tests check_f63336d1b683_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市社会救助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01955fc0738f62e9
原文节选
第十八条（节选）　刚性支出困难家庭有医疗、住房等特殊困难的，按照本市有关规定，给予相应专项救助。
分句明示条件·完整前件与适用依据分支
-/
def check_f63336d1b683_18 : Rule :=
  ⟨"刚性支出困难家庭有医疗、住房等特殊困难的", "按照本市有关规定，给予相应专项救助", .referral⟩
theorem rule_f63336d1b683_18 (e : Evidence) :
    applyRule check_f63336d1b683_18 e = result check_f63336d1b683_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f63336d1b683_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f63336d1b683_18.response = .yes :=
  triggered_iff check_f63336d1b683_18 e
example : tests check_f63336d1b683_18 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285355ba12f4
原文节选
第三十三条（节选）　在疑似精神障碍患者留院观察期间，精神卫生医疗机构认为需要治疗的，应当经疑似精神障碍患者或者其近亲属书面同意，方可实施治疗。
分句明示条件·完整前件与应办分支
-/
def check_fa1fa3a5574d_33 : Rule :=
  ⟨"在疑似精神障碍患者留院观察期间，精神卫生医疗机构认为需要治疗的", "应当经疑似精神障碍患者或者其近亲属书面同意，方可实施治疗", .duty⟩
theorem rule_fa1fa3a5574d_33 (e : Evidence) :
    applyRule check_fa1fa3a5574d_33 e = result check_fa1fa3a5574d_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_fa1fa3a5574d_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_fa1fa3a5574d_33.response = .yes :=
  triggered_iff check_fa1fa3a5574d_33 e
example : tests check_fa1fa3a5574d_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第三十七条（节选）　卫生行政管理部门对违反本条例的单位进行行政处罚时，凡涉及其他行政管理部门监督分工范围的，应当会同其他行政管理部门处理。
分句明示条件·完整前件与应办分支
-/
def check_7e65e32e17f3_37 : Rule :=
  ⟨"卫生行政管理部门对违反本条例的单位进行行政处罚时，凡涉及其他行政管理部门监督分工范围的", "应当会同其他行政管理部门处理", .duty⟩
theorem rule_7e65e32e17f3_37 (e : Evidence) :
    applyRule check_7e65e32e17f3_37 e = result check_7e65e32e17f3_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7e65e32e17f3_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7e65e32e17f3_37.response = .yes :=
  triggered_iff check_7e65e32e17f3_37 e
example : tests check_7e65e32e17f3_37 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第七十九条（节选）　执行职务的公安民警发现机动车在本市有道路交通违法行为逾期未接受处理记录累积达到五起以上的，可以先予扣留机动车行驶证，并通知机动车所有人、管理人或者驾驶人及时接受处理，处理完毕后，发还机动车行驶证。
分句明示条件·完整前件与可选分支
-/
def check_6554fedcb342_79 : Rule :=
  ⟨"执行职务的公安民警发现机动车在本市有道路交通违法行为逾期未接受处理记录累积达到五起以上的", "可以先予扣留机动车行驶证，并通知机动车所有人、管理人或者驾驶人及时接受处理，处理完毕后，发还机动车行驶证", .option⟩
theorem rule_6554fedcb342_79 (e : Evidence) :
    applyRule check_6554fedcb342_79 e = result check_6554fedcb342_79.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6554fedcb342_79.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6554fedcb342_79.response = .yes :=
  triggered_iff check_6554fedcb342_79 e
example : tests check_6554fedcb342_79 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市道路交通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612852dc7f1285
原文节选
第八十一条（节选）　当事人逾期未接受处理，并经公告三个月仍未接受处理的，由公安机关将拼装、加装、改装的非机动车送交有资质的企业拆解，将其他车辆和通行工具依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_6554fedcb342_81 : Rule :=
  ⟨"当事人逾期未接受处理，并经公告三个月仍未接受处理的", "由公安机关将拼装、加装、改装的非机动车送交有资质的企业拆解，将其他车辆和通行工具依法处理", .assignment⟩
theorem rule_6554fedcb342_81 (e : Evidence) :
    applyRule check_6554fedcb342_81 e = result check_6554fedcb342_81.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6554fedcb342_81.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6554fedcb342_81.response = .yes :=
  triggered_iff check_6554fedcb342_81 e
example : tests check_6554fedcb342_81 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140184079108763296
原文节选
第五十二条（节选）　公安机关、人民检察院、人民法院对无固定住所、无法提供保证人的未成年人适用取保候审，并依法指定青少年事务社会工作者、观护基地帮教人员、教师或者其他合适成年人担任保证人的，保证人应当履行保证人义务，并配合开展相关矫治教育工作。
分句明示条件·完整前件与应办分支
-/
def check_861079669184_52 : Rule :=
  ⟨"公安机关、人民检察院、人民法院对无固定住所、无法提供保证人的未成年人适用取保候审，并依法指定青少年事务社会工作者、观护基地帮教人员、教师或者其他合适成年人担任保证人的", "保证人应当履行保证人义务，并配合开展相关矫治教育工作", .duty⟩
theorem rule_861079669184_52 (e : Evidence) :
    applyRule check_861079669184_52 e = result check_861079669184_52.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_861079669184_52.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_861079669184_52.response = .yes :=
  triggered_iff check_861079669184_52 e
example : tests check_861079669184_52 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c516dfe294cb5
原文节选
第一百零七条（节选）　市场监督管理、农业农村等部门按照本条例第七十八条开展监督管理工作中，发现食品生产经营者不再符合法定条件、要求，仍继续从事生产经营活动的，由各部门按照各自职责分工责令限期改正；
分句明示条件·完整前件与指定办理分支
-/
def check_aabc3adf7d85_107 : Rule :=
  ⟨"市场监督管理、农业农村等部门按照本条例第七十八条开展监督管理工作中，发现食品生产经营者不再符合法定条件、要求，仍继续从事生产经营活动的", "由各部门按照各自职责分工责令限期改正", .assignment⟩
theorem rule_aabc3adf7d85_107 (e : Evidence) :
    applyRule check_aabc3adf7d85_107 e = result check_aabc3adf7d85_107.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_aabc3adf7d85_107.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_aabc3adf7d85_107.response = .yes :=
  triggered_iff check_aabc3adf7d85_107 e
example : tests check_aabc3adf7d85_107 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
