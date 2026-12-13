import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《伊犁哈萨克自治州全域旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176cccebae3546b
原文节选
第五十五条（节选）　州、地区、县(市)人民政府（行政公署）应当依法将旅游应急管理纳入政府应急管理体系，制定应急预案，建立旅游风险预警机制和旅游突发事件应急救援体系，配备安全应急保障设备设施，设立旅游应急救援点，组织应急预案演练。
明确要求的主语或事项与履行记录
-/
def check_9fa4ed44f19b_55 : Rule :=
  ⟨"州、地区、县(市)人民政府（行政公署）", .subject, "应当依法将旅游应急管理纳入政府应急管理体系，制定应急预案，建立旅游风险预警机制和旅游突发事件应急救援体系，配备安全应急保障设备设施，设立旅游应急救援点，组织应急预案演练"⟩
theorem rule_9fa4ed44f19b_55 (e : Evidence) :
    review check_9fa4ed44f19b_55 e = .supports ↔ e.scope check_9fa4ed44f19b_55.lead = .yes ∧
      e.subject check_9fa4ed44f19b_55.lead = .yes ∧ frameMatches check_9fa4ed44f19b_55 e = .yes ∧ e.excepted = .no ∧
      found check_9fa4ed44f19b_55 e true = true ∧ found check_9fa4ed44f19b_55 e false = false :=
  support_iff check_9fa4ed44f19b_55 e
example : tests check_9fa4ed44f19b_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第十一条（节选）　保护区应当建设和配备科研监测、防灾减灾、管理保护等方面的设施设备，提升管护能力。
明确要求的主语或事项与履行记录
-/
def check_08700f950505_11 : Rule :=
  ⟨"保护区", .subject, "应当建设和配备科研监测、防灾减灾、管理保护等方面的设施设备，提升管护能力"⟩
theorem rule_08700f950505_11 (e : Evidence) :
    review check_08700f950505_11 e = .supports ↔ e.scope check_08700f950505_11.lead = .yes ∧
      e.subject check_08700f950505_11.lead = .yes ∧ frameMatches check_08700f950505_11 e = .yes ∧ e.excepted = .no ∧
      found check_08700f950505_11 e true = true ∧ found check_08700f950505_11 e false = false :=
  support_iff check_08700f950505_11 e
example : tests check_08700f950505_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《伊犁哈萨克自治州新疆黑蜂遗传资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181809ca44801809cd0e6e501b6
原文节选
第十七条（节选）　离开隔离区外出放养的单位和个人，应当及时交回《养蜂证》。
明确要求的主语或事项与履行记录
-/
def check_08700f950505_17 : Rule :=
  ⟨"离开隔离区外出放养的单位和个人，", .subject, "应当及时交回《养蜂证》"⟩
theorem rule_08700f950505_17 (e : Evidence) :
    review check_08700f950505_17 e = .supports ↔ e.scope check_08700f950505_17.lead = .yes ∧
      e.subject check_08700f950505_17.lead = .yes ∧ frameMatches check_08700f950505_17 e = .yes ∧ e.excepted = .no ∧
      found check_08700f950505_17 e true = true ∧ found check_08700f950505_17 e false = false :=
  support_iff check_08700f950505_17 e
example : tests check_08700f950505_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《伊犁哈萨克自治州渔业资源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba692e7f8201699a3d47d868ba
原文节选
第十二条（节选）　渔业水域遭受突发性污染时，渔业行政主管部门应当依法启动应急预案，按照规定权限及时发布水质监测及水产品质量安全监测信息，在规定的区域和期限内采取禁捕水产品等应急处置措施，并及时向同级人民政府和上级渔业行政主管部门报告。
明确要求的办理场合与履行记录
-/
def check_44a28eeead2a_12 : Rule :=
  ⟨"渔业水域遭受突发性污染时，渔业行政主管部门", .event, "应当依法启动应急预案，按照规定权限及时发布水质监测及水产品质量安全监测信息，在规定的区域和期限内采取禁捕水产品等应急处置措施，并及时向同级人民政府和上级渔业行政主管部门报告"⟩
theorem rule_44a28eeead2a_12 (e : Evidence) :
    review check_44a28eeead2a_12 e = .supports ↔ e.scope check_44a28eeead2a_12.lead = .yes ∧
      e.subject check_44a28eeead2a_12.lead = .yes ∧ frameMatches check_44a28eeead2a_12 e = .yes ∧ e.excepted = .no ∧
      found check_44a28eeead2a_12 e true = true ∧ found check_44a28eeead2a_12 e false = false :=
  support_iff check_44a28eeead2a_12 e
example : tests check_44a28eeead2a_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .frameAbsent, .pending, .supports, .supports] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第三十八条（节选）　工业园区应当做好突发环境事件的风险控制、应急准备、应急处置和事后恢复等工作，在发生重大环境影响事件时启动应急措施，防止危害发生或者扩大，并及时向当地人民政府报告。
明确要求的主语或事项与履行记录
-/
def check_b9019dab9155_38 : Rule :=
  ⟨"工业园区", .subject, "应当做好突发环境事件的风险控制、应急准备、应急处置和事后恢复等工作，在发生重大环境影响事件时启动应急措施，防止危害发生或者扩大，并及时向当地人民政府报告"⟩
theorem rule_b9019dab9155_38 (e : Evidence) :
    review check_b9019dab9155_38 e = .supports ↔ e.scope check_b9019dab9155_38.lead = .yes ∧
      e.subject check_b9019dab9155_38.lead = .yes ∧ frameMatches check_b9019dab9155_38 e = .yes ∧ e.excepted = .no ∧
      found check_b9019dab9155_38 e true = true ∧ found check_b9019dab9155_38 e false = false :=
  support_iff check_b9019dab9155_38 e
example : tests check_b9019dab9155_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《伊犁河谷生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d3201823348a1131a48
原文节选
第四十条（节选）　河谷内的交通建设项目应当按照环境影响评价文件提出的各项保护措施，不占或者少占耕地、林地、草地、湿地；
明确要求的主语或事项与履行记录
-/
def check_b9019dab9155_40 : Rule :=
  ⟨"河谷内的交通建设项目", .subject, "应当按照环境影响评价文件提出的各项保护措施，不占或者少占耕地、林地、草地、湿地"⟩
theorem rule_b9019dab9155_40 (e : Evidence) :
    review check_b9019dab9155_40 e = .supports ↔ e.scope check_b9019dab9155_40.lead = .yes ∧
      e.subject check_b9019dab9155_40.lead = .yes ∧ frameMatches check_b9019dab9155_40 e = .yes ∧ e.excepted = .no ∧
      found check_b9019dab9155_40 e true = true ∧ found check_b9019dab9155_40 e false = false :=
  support_iff check_b9019dab9155_40 e
example : tests check_b9019dab9155_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
