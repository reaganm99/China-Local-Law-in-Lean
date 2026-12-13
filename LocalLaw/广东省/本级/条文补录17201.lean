import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第三条（节选）　自贸试验区应当依托港澳、服务内地、面向世界，建立符合国际标准的投资贸易规则体系，培育国际化、市场化、法治化营商环境，推进粤港澳服务贸易自由化，强化国际贸易功能集成，深化金融领域开放创新，增强辐射带动功能，建设成为粤港澳深度合作示范区、二十一世纪海上丝绸之路重要枢纽和全国新一轮改革开放先行地。
明确要求的主语或事项与履行记录
-/
def check_15853e7aa7af_3 : Rule :=
  ⟨"自贸试验区", .subject, "应当依托港澳、服务内地、面向世界，建立符合国际标准的投资贸易规则体系，培育国际化、市场化、法治化营商环境，推进粤港澳服务贸易自由化，强化国际贸易功能集成，深化金融领域开放创新，增强辐射带动功能，建设成为粤港澳深度合作示范区、二十一世纪海上丝绸之路重要枢纽和全国新一轮改革开放先行地"⟩
theorem rule_15853e7aa7af_3 (e : Evidence) :
    review check_15853e7aa7af_3 e = .supports ↔ e.scope check_15853e7aa7af_3.lead = .yes ∧
      e.subject check_15853e7aa7af_3.lead = .yes ∧ frameMatches check_15853e7aa7af_3 e = .yes ∧ e.excepted = .no ∧
      found check_15853e7aa7af_3 e true = true ∧ found check_15853e7aa7af_3 e false = false :=
  support_iff check_15853e7aa7af_3 e
set_option maxRecDepth 4096 in
example : tests check_15853e7aa7af_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第二十六条（节选）　自贸试验区应当建立有利于第三方检验鉴定机构规范发展的管理制度。
明确要求的主语或事项与履行记录
-/
def check_15853e7aa7af_26 : Rule :=
  ⟨"自贸试验区", .subject, "应当建立有利于第三方检验鉴定机构规范发展的管理制度"⟩
theorem rule_15853e7aa7af_26 (e : Evidence) :
    review check_15853e7aa7af_26 e = .supports ↔ e.scope check_15853e7aa7af_26.lead = .yes ∧
      e.subject check_15853e7aa7af_26.lead = .yes ∧ frameMatches check_15853e7aa7af_26 e = .yes ∧ e.excepted = .no ∧
      found check_15853e7aa7af_26 e true = true ∧ found check_15853e7aa7af_26 e false = false :=
  support_iff check_15853e7aa7af_26 e
example : tests check_15853e7aa7af_26 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第四十六条（节选）　自贸试验区应当配合国家金融管理部门完善金融风险监测和评估机制，建立与金融业务发展相适应的风险防范机制。
明确要求的主语或事项与履行记录
-/
def check_15853e7aa7af_46 : Rule :=
  ⟨"自贸试验区", .subject, "应当配合国家金融管理部门完善金融风险监测和评估机制，建立与金融业务发展相适应的风险防范机制"⟩
theorem rule_15853e7aa7af_46 (e : Evidence) :
    review check_15853e7aa7af_46 e = .supports ↔ e.scope check_15853e7aa7af_46.lead = .yes ∧
      e.subject check_15853e7aa7af_46.lead = .yes ∧ frameMatches check_15853e7aa7af_46 e = .yes ∧ e.excepted = .no ∧
      found check_15853e7aa7af_46 e true = true ∧ found check_15853e7aa7af_46 e false = false :=
  support_iff check_15853e7aa7af_46 e
example : tests check_15853e7aa7af_46 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第五十六条（节选）　自贸试验区应当创新粤港澳口岸通关模式，推进粤港、粤澳查验单位之间信息互换、监管互认、执法互助。
明确要求的主语或事项与履行记录
-/
def check_15853e7aa7af_56 : Rule :=
  ⟨"自贸试验区", .subject, "应当创新粤港澳口岸通关模式，推进粤港、粤澳查验单位之间信息互换、监管互认、执法互助"⟩
theorem rule_15853e7aa7af_56 (e : Evidence) :
    review check_15853e7aa7af_56 e = .supports ↔ e.scope check_15853e7aa7af_56.lead = .yes ∧
      e.subject check_15853e7aa7af_56.lead = .yes ∧ frameMatches check_15853e7aa7af_56 e = .yes ∧ e.excepted = .no ∧
      found check_15853e7aa7af_56 e true = true ∧ found check_15853e7aa7af_56 e false = false :=
  support_iff check_15853e7aa7af_56 e
example : tests check_15853e7aa7af_56 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（广东）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f226017df0554
原文节选
第七十条（节选）　自贸试验区应当制定高层次人才、创新创业人才认定办法及人才引进、培养、服务、激励等相关配套办法，为人才签证、停居留、技术移民、项目与奖励申报、执业、创新创业、购买或者租赁住房、子女入学、医疗保障等提供便利。
明确要求的主语或事项与履行记录
-/
def check_15853e7aa7af_70 : Rule :=
  ⟨"自贸试验区", .subject, "应当制定高层次人才、创新创业人才认定办法及人才引进、培养、服务、激励等相关配套办法，为人才签证、停居留、技术移民、项目与奖励申报、执业、创新创业、购买或者租赁住房、子女入学、医疗保障等提供便利"⟩
theorem rule_15853e7aa7af_70 (e : Evidence) :
    review check_15853e7aa7af_70 e = .supports ↔ e.scope check_15853e7aa7af_70.lead = .yes ∧
      e.subject check_15853e7aa7af_70.lead = .yes ∧ frameMatches check_15853e7aa7af_70 e = .yes ∧ e.excepted = .no ∧
      found check_15853e7aa7af_70 e true = true ∧ found check_15853e7aa7af_70 e false = false :=
  support_iff check_15853e7aa7af_70 e
example : tests check_15853e7aa7af_70 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819150444501915518dbd50834
原文节选
第二十七条（节选）　销售伪劣种子、种苗、肥料、农药、兽药、饲料、种畜禽等农业生产资料，造成农民减产、绝收或者畜禽死亡的，经营者应当依法承担赔偿责任。
明确要求的前件与履行记录
-/
def check_4b7ae1f89117_27 : Rule :=
  ⟨"销售伪劣种子、种苗、肥料、农药、兽药、饲料、种畜禽等农业生产资料，造成农民减产、绝收或者畜禽死亡的，经营者", .condition, "应当依法承担赔偿责任"⟩
theorem rule_4b7ae1f89117_27 (e : Evidence) :
    review check_4b7ae1f89117_27 e = .supports ↔ e.scope check_4b7ae1f89117_27.lead = .yes ∧
      e.subject check_4b7ae1f89117_27.lead = .yes ∧ frameMatches check_4b7ae1f89117_27 e = .yes ∧ e.excepted = .no ∧
      found check_4b7ae1f89117_27 e true = true ∧ found check_4b7ae1f89117_27 e false = false :=
  support_iff check_4b7ae1f89117_27 e
example : tests check_4b7ae1f89117_27 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第二十三条（节选）　歌舞娱乐放映游艺场所及其包房内应当设置声音或者视像警报，在火灾发生初期及时播送火灾警报，引导人员安全疏散。
明确要求的主语或事项与履行记录
-/
def check_376e2d9f083a_23 : Rule :=
  ⟨"歌舞娱乐放映游艺场所及其包房内", .subject, "应当设置声音或者视像警报，在火灾发生初期及时播送火灾警报，引导人员安全疏散"⟩
theorem rule_376e2d9f083a_23 (e : Evidence) :
    review check_376e2d9f083a_23 e = .supports ↔ e.scope check_376e2d9f083a_23.lead = .yes ∧
      e.subject check_376e2d9f083a_23.lead = .yes ∧ frameMatches check_376e2d9f083a_23 e = .yes ∧ e.excepted = .no ∧
      found check_376e2d9f083a_23 e true = true ∧ found check_376e2d9f083a_23 e false = false :=
  support_iff check_376e2d9f083a_23 e
example : tests check_376e2d9f083a_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817fd9834101803bfff59559a0
原文节选
第二十九条（节选）　对因参加扑救火灾、执勤训练或者应急救援受伤、致残或者死亡的人员，事故发生地或者伤亡人员工作生活地的人民政府和有关部门、所在单位，应当按照规定给予工伤、医疗、抚恤待遇或者妥善安置。
明确要求的主语或事项与履行记录
-/
def check_376e2d9f083a_29 : Rule :=
  ⟨"对因参加扑救火灾、执勤训练或者应急救援受伤、致残或者死亡的人员，事故发生地或者伤亡人员工作生活地的人民政府和有关部门、所在单位，", .subject, "应当按照规定给予工伤、医疗、抚恤待遇或者妥善安置"⟩
theorem rule_376e2d9f083a_29 (e : Evidence) :
    review check_376e2d9f083a_29 e = .supports ↔ e.scope check_376e2d9f083a_29.lead = .yes ∧
      e.subject check_376e2d9f083a_29.lead = .yes ∧ frameMatches check_376e2d9f083a_29 e = .yes ∧ e.excepted = .no ∧
      found check_376e2d9f083a_29 e true = true ∧ found check_376e2d9f083a_29 e false = false :=
  support_iff check_376e2d9f083a_29 e
example : tests check_376e2d9f083a_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省实验动物管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f225200b60429
原文节选
第二十二条（节选）　当发生人畜共患病时，还应当立即报告当地疾病预防控制机构。
明确要求的办理场合与履行记录
-/
def check_ffc39548f648_22 : Rule :=
  ⟨"当发生人畜共患病时，还", .event, "应当立即报告当地疾病预防控制机构"⟩
theorem rule_ffc39548f648_22 (e : Evidence) :
    review check_ffc39548f648_22 e = .supports ↔ e.scope check_ffc39548f648_22.lead = .yes ∧
      e.subject check_ffc39548f648_22.lead = .yes ∧ frameMatches check_ffc39548f648_22 e = .yes ∧ e.excepted = .no ∧
      found check_ffc39548f648_22 e true = true ∧ found check_ffc39548f648_22 e false = false :=
  support_iff check_ffc39548f648_22 e
example : tests check_ffc39548f648_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《广东省工资支付条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845bb5c04fa
原文节选
第三十六条（节选）　不具备本条例第二条规定的用人单位资格的承包人拖欠或者克扣劳动者工资，作为发包方的用人单位应当先支付工资，再依法向承包人追偿。
明确要求的主语或事项与履行记录
-/
def check_f9550d03b971_36 : Rule :=
  ⟨"不具备本条例第二条规定的用人单位资格的承包人拖欠或者克扣劳动者工资，作为发包方的用人单位", .subject, "应当先支付工资，再依法向承包人追偿"⟩
theorem rule_f9550d03b971_36 (e : Evidence) :
    review check_f9550d03b971_36 e = .supports ↔ e.scope check_f9550d03b971_36.lead = .yes ∧
      e.subject check_f9550d03b971_36.lead = .yes ∧ frameMatches check_f9550d03b971_36 e = .yes ∧ e.excepted = .no ∧
      found check_f9550d03b971_36 e true = true ∧ found check_f9550d03b971_36 e false = false :=
  support_iff check_f9550d03b971_36 e
example : tests check_f9550d03b971_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省森林保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188c1f333ec3439
原文节选
第三十条（节选）　属于永久性建设用地的，用地单位或者个人应当在应急处置工作结束后六个月内补办使用林地审核和建设用地审批手续。
明确要求的前件与履行记录
-/
def check_3dc273cf44ae_30 : Rule :=
  ⟨"属于永久性建设用地的，用地单位或者个人", .condition, "应当在应急处置工作结束后六个月内补办使用林地审核和建设用地审批手续"⟩
theorem rule_3dc273cf44ae_30 (e : Evidence) :
    review check_3dc273cf44ae_30 e = .supports ↔ e.scope check_3dc273cf44ae_30.lead = .yes ∧
      e.subject check_3dc273cf44ae_30.lead = .yes ∧ frameMatches check_3dc273cf44ae_30 e = .yes ∧ e.excepted = .no ∧
      found check_3dc273cf44ae_30 e true = true ∧ found check_3dc273cf44ae_30 e false = false :=
  support_iff check_3dc273cf44ae_30 e
example : tests check_3dc273cf44ae_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广东省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca70bfdb90f7a
原文节选
第七条（节选）　村民委员会、居民委员会应当根据森林防火需要组织制定村规民约、居民公约，采取措施预防森林火灾，并协助做好森林火灾应急处置工作。
明确要求的主语或事项与履行记录
-/
def check_c93d9065b1c4_7 : Rule :=
  ⟨"村民委员会、居民委员会", .subject, "应当根据森林防火需要组织制定村规民约、居民公约，采取措施预防森林火灾，并协助做好森林火灾应急处置工作"⟩
theorem rule_c93d9065b1c4_7 (e : Evidence) :
    review check_c93d9065b1c4_7 e = .supports ↔ e.scope check_c93d9065b1c4_7.lead = .yes ∧
      e.subject check_c93d9065b1c4_7.lead = .yes ∧ frameMatches check_c93d9065b1c4_7 e = .yes ∧ e.excepted = .no ∧
      found check_c93d9065b1c4_7 e true = true ∧ found check_c93d9065b1c4_7 e false = false :=
  support_iff check_c93d9065b1c4_7 e
example : tests check_c93d9065b1c4_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省深汕特别合作区条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b37a7c6db1e3c
原文节选
第三十三条（节选）　合作区应当加快建立自然灾害、事故灾难、公共卫生事件和社会安全事件应急处置工作协调机制，提升综合应急处置能力。
明确要求的主语或事项与履行记录
-/
def check_4b047e1ff6a9_33 : Rule :=
  ⟨"合作区", .subject, "应当加快建立自然灾害、事故灾难、公共卫生事件和社会安全事件应急处置工作协调机制，提升综合应急处置能力"⟩
theorem rule_4b047e1ff6a9_33 (e : Evidence) :
    review check_4b047e1ff6a9_33 e = .supports ↔ e.scope check_4b047e1ff6a9_33.lead = .yes ∧
      e.subject check_4b047e1ff6a9_33.lead = .yes ∧ frameMatches check_4b047e1ff6a9_33 e = .yes ∧ e.excepted = .no ∧
      found check_4b047e1ff6a9_33 e true = true ∧ found check_4b047e1ff6a9_33 e false = false :=
  support_iff check_4b047e1ff6a9_33 e
example : tests check_4b047e1ff6a9_33 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第八条（节选）　渔港航道和航标、导航、通信预警、消防等安全设施和环境保护设施，应当与渔港主体工程同时设计、同时施工、同时投入使用。
明确要求的主语或事项与履行记录
-/
def check_1f04223f90c3_8 : Rule :=
  ⟨"渔港航道和航标、导航、通信预警、消防等安全设施和环境保护设施，", .subject, "应当与渔港主体工程同时设计、同时施工、同时投入使用"⟩
theorem rule_1f04223f90c3_8 (e : Evidence) :
    review check_1f04223f90c3_8 e = .supports ↔ e.scope check_1f04223f90c3_8.lead = .yes ∧
      e.subject check_1f04223f90c3_8.lead = .yes ∧ frameMatches check_1f04223f90c3_8 e = .yes ∧ e.excepted = .no ∧
      found check_1f04223f90c3_8 e true = true ∧ found check_1f04223f90c3_8 e false = false :=
  support_iff check_1f04223f90c3_8 e
example : tests check_1f04223f90c3_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175643b8fe43044
原文节选
第三十一条（节选）　渔业船舶应当按照规定配备船员，配置消防、救生、无线电通信、信号、航行设备，以及渔业安全生产通信指挥系统终端等安全设备。
明确要求的主语或事项与履行记录
-/
def check_1f04223f90c3_31 : Rule :=
  ⟨"渔业船舶", .subject, "应当按照规定配备船员，配置消防、救生、无线电通信、信号、航行设备，以及渔业安全生产通信指挥系统终端等安全设备"⟩
theorem rule_1f04223f90c3_31 (e : Evidence) :
    review check_1f04223f90c3_31 e = .supports ↔ e.scope check_1f04223f90c3_31.lead = .yes ∧
      e.subject check_1f04223f90c3_31.lead = .yes ∧ frameMatches check_1f04223f90c3_31 e = .yes ∧ e.excepted = .no ∧
      found check_1f04223f90c3_31 e true = true ∧ found check_1f04223f90c3_31 e false = false :=
  support_iff check_1f04223f90c3_31 e
example : tests check_1f04223f90c3_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《广东省突发事件应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819b5e1d61019b695612dd37c4
原文节选
第五十五条（节选）　突发事件的威胁和危害得到控制或者消除后，宣布启动应急响应的人民政府应当及时宣布解除应急响应，停止执行应急处置措施。
明确要求的办理场合与履行记录
-/
def check_200647ffa78f_55 : Rule :=
  ⟨"突发事件的威胁和危害得到控制或者消除后，宣布启动应急响应的人民政府", .event, "应当及时宣布解除应急响应，停止执行应急处置措施"⟩
theorem rule_200647ffa78f_55 (e : Evidence) :
    review check_200647ffa78f_55 e = .supports ↔ e.scope check_200647ffa78f_55.lead = .yes ∧
      e.subject check_200647ffa78f_55.lead = .yes ∧ frameMatches check_200647ffa78f_55 e = .yes ∧ e.excepted = .no ∧
      found check_200647ffa78f_55 e true = true ∧ found check_200647ffa78f_55 e false = false :=
  support_iff check_200647ffa78f_55 e
example : tests check_200647ffa78f_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《广东省防汛防旱防风条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb692e8155016a0a6ce5f37161
原文节选
第三十九条（节选）　应急响应启动后，需要告知公众前往应急避难场所的，县级以上人民政府或者其自然灾害应急救援综合协调机构应当通过报刊、广播、电视、手机短信、电子显示屏、互联网等方式，及时公告应急避难场所的具体地址和到达路径。
明确要求的前件与履行记录
-/
def check_86217c80e785_39 : Rule :=
  ⟨"应急响应启动后，需要告知公众前往应急避难场所的，县级以上人民政府或者其自然灾害应急救援综合协调机构", .condition, "应当通过报刊、广播、电视、手机短信、电子显示屏、互联网等方式，及时公告应急避难场所的具体地址和到达路径"⟩
theorem rule_86217c80e785_39 (e : Evidence) :
    review check_86217c80e785_39 e = .supports ↔ e.scope check_86217c80e785_39.lead = .yes ∧
      e.subject check_86217c80e785_39.lead = .yes ∧ frameMatches check_86217c80e785_39 e = .yes ∧ e.excepted = .no ∧
      found check_86217c80e785_39 e true = true ∧ found check_86217c80e785_39 e false = false :=
  support_iff check_86217c80e785_39 e
example : tests check_86217c80e785_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《广东省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612892cffb496f
原文节选
第四十一条（节选）　地震灾害发生后，所在地各级人民政府应当立即按照地震应急预案的要求，成立抗震救灾指挥机构，组织开展紧急救援行动，动员社会力量进行抢险救灾；
明确要求的办理场合与履行记录
-/
def check_eb38f7e91d65_41 : Rule :=
  ⟨"地震灾害发生后，所在地各级人民政府", .event, "应当立即按照地震应急预案的要求，成立抗震救灾指挥机构，组织开展紧急救援行动，动员社会力量进行抢险救灾"⟩
theorem rule_eb38f7e91d65_41 (e : Evidence) :
    review check_eb38f7e91d65_41 e = .supports ↔ e.scope check_eb38f7e91d65_41.lead = .yes ∧
      e.subject check_eb38f7e91d65_41.lead = .yes ∧ frameMatches check_eb38f7e91d65_41 e = .yes ∧ e.excepted = .no ∧
      found check_eb38f7e91d65_41 e true = true ∧ found check_eb38f7e91d65_41 e false = false :=
  support_iff check_eb38f7e91d65_41 e
example : tests check_eb38f7e91d65_41 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

end LocalLaw.Supplement
