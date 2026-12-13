import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《上海市促进大型科学仪器设施共享规定》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f84ed113012
原文节选
第二十九条（节选）　逾期不改正的，由市科技行政管理部门给予警告、通报批评，其所在单位或者上级主管部门对负有直接责任的主管人员和其他直接责任人员依法给予处分。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_3530722c2e52_29 : Rule :=
  ⟨"逾期不改正的", "由市科技行政管理部门给予警告、通报批评，其所在单位或者上级主管部门对负有直接责任的主管人员和其他直接责任人员依法给予处分", .assignment⟩
theorem rule_3530722c2e52_29 (e : Evidence) :
    applyRule check_3530722c2e52_29 e = result check_3530722c2e52_29.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3530722c2e52_29.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3530722c2e52_29.response = .yes :=
  triggered_iff check_3530722c2e52_29 e
example : tests check_3530722c2e52_29 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第四十二条（节选）　启动三级应急响应的，由市卫生健康部门负责组织实施公共卫生事件应急处置工作。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ebc060a6c84f_42 : Rule :=
  ⟨"启动三级应急响应的", "由市卫生健康部门负责组织实施公共卫生事件应急处置工作", .assignment⟩
theorem rule_ebc060a6c84f_42 (e : Evidence) :
    applyRule check_ebc060a6c84f_42 e = result check_ebc060a6c84f_42.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ebc060a6c84f_42.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ebc060a6c84f_42.response = .yes :=
  triggered_iff check_ebc060a6c84f_42 e
example : tests check_ebc060a6c84f_42 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第六十一条（节选）　拒不配合的，由公安机关依法协助强制执行。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ebc060a6c84f_61 : Rule :=
  ⟨"拒不配合的", "由公安机关依法协助强制执行", .assignment⟩
theorem rule_ebc060a6c84f_61 (e : Evidence) :
    applyRule check_ebc060a6c84f_61 e = result check_ebc060a6c84f_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ebc060a6c84f_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ebc060a6c84f_61.response = .yes :=
  triggered_iff check_ebc060a6c84f_61 e
example : tests check_ebc060a6c84f_61 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第七十二条（节选）　患者未参加基本医疗保险的，按照国家有关规定执行。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_ebc060a6c84f_72 : Rule :=
  ⟨"患者未参加基本医疗保险的", "按照国家有关规定执行", .referral⟩
theorem rule_ebc060a6c84f_72 (e : Evidence) :
    applyRule check_ebc060a6c84f_72 e = result check_ebc060a6c84f_72.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ebc060a6c84f_72.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ebc060a6c84f_72.response = .yes :=
  triggered_iff check_ebc060a6c84f_72 e
example : tests check_ebc060a6c84f_72 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第十三条（节选）　灵活就业人员参加职工基本医疗保险的，由个人按照规定缴纳基本医疗保险费。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_ce5b2d44e722_13 : Rule :=
  ⟨"灵活就业人员参加职工基本医疗保险的", "由个人按照规定缴纳基本医疗保险费", .assignment⟩
theorem rule_ce5b2d44e722_13 (e : Evidence) :
    applyRule check_ce5b2d44e722_13 e = result check_ce5b2d44e722_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ce5b2d44e722_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ce5b2d44e722_13.response = .yes :=
  triggered_iff check_ce5b2d44e722_13 e
example : tests check_ce5b2d44e722_13 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市司法鉴定管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051e1326660b9
原文节选
第三十八条（节选）　没有相应的程序或者标准规定的，参照本章的相关规定执行。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_48d2c42b3aa9_38 : Rule :=
  ⟨"没有相应的程序或者标准规定的", "参照本章的相关规定执行", .referral⟩
theorem rule_48d2c42b3aa9_38 (e : Evidence) :
    applyRule check_48d2c42b3aa9_38 e = result check_48d2c42b3aa9_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_48d2c42b3aa9_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_48d2c42b3aa9_38.response = .yes :=
  triggered_iff check_48d2c42b3aa9_38 e
example : tests check_48d2c42b3aa9_38 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4d7f6cfd1801
原文节选
第二十二条（节选）　需要转产、停产、搬迁、关闭的，由市或者区人民政府组织有关部门实施。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_52431c4bad2c_22 : Rule :=
  ⟨"需要转产、停产、搬迁、关闭的", "由市或者区人民政府组织有关部门实施", .assignment⟩
theorem rule_52431c4bad2c_22 (e : Evidence) :
    applyRule check_52431c4bad2c_22 e = result check_52431c4bad2c_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_52431c4bad2c_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_52431c4bad2c_22.response = .yes :=
  triggered_iff check_52431c4bad2c_22 e
example : tests check_52431c4bad2c_22 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f47cb43496
原文节选
第四条（节选）　游行、示威路线和集会地点跨两个以上区、县的，由市公安局主管。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_eb353d980f9d_4 : Rule :=
  ⟨"游行、示威路线和集会地点跨两个以上区、县的", "由市公安局主管", .assignment⟩
theorem rule_eb353d980f9d_4 (e : Evidence) :
    applyRule check_eb353d980f9d_4 e = result check_eb353d980f9d_4.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_eb353d980f9d_4.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_eb353d980f9d_4.response = .yes :=
  triggered_iff check_eb353d980f9d_4 e
example : tests check_eb353d980f9d_4 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c518eb28e4d7d
原文节选
第七十二条（节选）　对违法犯罪的未成年人依法处罚后，在升学、就业等方面不得歧视；
条件或办理时点对应的完整前件与禁止分支
-/
def check_c997d5bb5253_72 : Rule :=
  ⟨"对违法犯罪的未成年人依法处罚后", "在升学、就业等方面不得歧视", .ban⟩
theorem rule_c997d5bb5253_72 (e : Evidence) :
    applyRule check_c997d5bb5253_72 e = result check_c997d5bb5253_72.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c997d5bb5253_72.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c997d5bb5253_72.response = .yes :=
  triggered_iff check_c997d5bb5253_72 e
example : tests check_c997d5bb5253_72 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817be907d8017bee36c4b2076a
原文节选
第三十条（节选）　违反《中华人民共和国治安管理处罚法》的，由公安机关依法给予处罚；
条件或办理时点对应的完整前件与指定办理分支
-/
def check_c9dfe2428413_30 : Rule :=
  ⟨"违反《中华人民共和国治安管理处罚法》的", "由公安机关依法给予处罚", .assignment⟩
theorem rule_c9dfe2428413_30 (e : Evidence) :
    applyRule check_c9dfe2428413_30 e = result check_c9dfe2428413_30.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c9dfe2428413_30.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c9dfe2428413_30.response = .yes :=
  triggered_iff check_c9dfe2428413_30 e
example : tests check_c9dfe2428413_30 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275570a8e06a7
原文节选
第十条（节选）　经批准建设的殡仪馆、公墓、骨灰堂、殡仪服务站建成后，由主管的民政部门发给殡葬服务证。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_39929d89fc2b_10 : Rule :=
  ⟨"经批准建设的殡仪馆、公墓、骨灰堂、殡仪服务站建成后", "由主管的民政部门发给殡葬服务证", .assignment⟩
theorem rule_39929d89fc2b_10 (e : Evidence) :
    applyRule check_39929d89fc2b_10 e = result check_39929d89fc2b_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_39929d89fc2b_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_39929d89fc2b_10.response = .yes :=
  triggered_iff check_39929d89fc2b_10 e
example : tests check_39929d89fc2b_10 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市母婴保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c95af1bd5
原文节选
第二十一条（节选）　经男女双方同意，采取长效避孕措施后，可以结婚。
条件或办理时点对应的完整前件与可选分支
-/
def check_014077948906_21 : Rule :=
  ⟨"经男女双方同意，采取长效避孕措施后", "可以结婚", .option⟩
theorem rule_014077948906_21 (e : Evidence) :
    applyRule check_014077948906_21 e = result check_014077948906_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_014077948906_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_014077948906_21.response = .yes :=
  triggered_iff check_014077948906_21 e
example : tests check_014077948906_21 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第三十七条（节选）　违反本条例第十九条规定，传播公众气象预报、灾害性天气警报或者气象灾害预警信号不符合国家要求的，传播虚假的或者通过非法渠道获取的灾害性天气信息和气象灾害灾情的，按照国家规定处理。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_3d1bc764b829_37 : Rule :=
  ⟨"违反本条例第十九条规定，传播公众气象预报、灾害性天气警报或者气象灾害预警信号不符合国家要求的，传播虚假的或者通过非法渠道获取的灾害性天气信息和气象灾害灾情的", "按照国家规定处理", .referral⟩
theorem rule_3d1bc764b829_37 (e : Evidence) :
    applyRule check_3d1bc764b829_37 e = result check_3d1bc764b829_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3d1bc764b829_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3d1bc764b829_37.response = .yes :=
  triggered_iff check_3d1bc764b829_37 e
example : tests check_3d1bc764b829_37 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市消防条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018d786659b61654
原文节选
第十八条（节选）　未成立业主委员会的，应当及时告知全体业主；
条件或办理时点对应的完整前件与应办分支
-/
def check_7fa2c991aff9_18 : Rule :=
  ⟨"未成立业主委员会的", "应当及时告知全体业主", .duty⟩
theorem rule_7fa2c991aff9_18 (e : Evidence) :
    applyRule check_7fa2c991aff9_18 e = result check_7fa2c991aff9_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7fa2c991aff9_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7fa2c991aff9_18.response = .yes :=
  triggered_iff check_7fa2c991aff9_18 e
example : tests check_7fa2c991aff9_18 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市漕河泾新兴技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc907042cc9
原文节选
第二十一条（节选）　国家对新兴技术开发区实行新的规定时，按该规定办理。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_572b20767c6d_21 : Rule :=
  ⟨"国家对新兴技术开发区实行新的规定时", "按该规定办理", .referral⟩
theorem rule_572b20767c6d_21 (e : Evidence) :
    applyRule check_572b20767c6d_21 e = result check_572b20767c6d_21.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_572b20767c6d_21.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_572b20767c6d_21.response = .yes :=
  triggered_iff check_572b20767c6d_21 e
example : tests check_572b20767c6d_21 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第五十三条（节选）　发现被用于非法目的，未立即停止开具、调配并向卫生健康和公安等部门报告的，由卫生健康部门予以警告，处一万元以上五万元以下的罚款。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_65323869b786_53 : Rule :=
  ⟨"发现被用于非法目的，未立即停止开具、调配并向卫生健康和公安等部门报告的", "由卫生健康部门予以警告，处一万元以上五万元以下的罚款", .assignment⟩
theorem rule_65323869b786_53 (e : Evidence) :
    applyRule check_65323869b786_53 e = result check_65323869b786_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65323869b786_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65323869b786_53.response = .yes :=
  triggered_iff check_65323869b786_53 e
example : tests check_65323869b786_53 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183ea86403c2e00
原文节选
第五十五条（节选）　国家另有规定的，从其规定。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_65323869b786_55 : Rule :=
  ⟨"国家另有规定的", "从其规定", .referral⟩
theorem rule_65323869b786_55 (e : Evidence) :
    applyRule check_65323869b786_55 e = result check_65323869b786_55.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_65323869b786_55.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_65323869b786_55.response = .yes :=
  triggered_iff check_65323869b786_55 e
example : tests check_65323869b786_55 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d784e8b281887
原文节选
第十四条（节选）　在人民代表大会闭会期间，分别由市和区人民代表大会常务委员会进行补选。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_a0cea540447a_14 : Rule :=
  ⟨"在人民代表大会闭会期间", "分别由市和区人民代表大会常务委员会进行补选", .assignment⟩
theorem rule_a0cea540447a_14 (e : Evidence) :
    applyRule check_a0cea540447a_14 e = result check_a0cea540447a_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a0cea540447a_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a0cea540447a_14.response = .yes :=
  triggered_iff check_a0cea540447a_14 e
example : tests check_a0cea540447a_14 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市街道办事处条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a018432989d0819d8
原文节选
第二十四条（节选）　情节较重的，由同级人民政府或者监察机关对负有直接责任的主管人员和其他直接责任人员，依法予以处分。
条件或办理时点对应的完整前件与指定办理分支
-/
def check_bc3d8a37042e_24 : Rule :=
  ⟨"情节较重的", "由同级人民政府或者监察机关对负有直接责任的主管人员和其他直接责任人员，依法予以处分", .assignment⟩
theorem rule_bc3d8a37042e_24 (e : Evidence) :
    applyRule check_bc3d8a37042e_24 e = result check_bc3d8a37042e_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_bc3d8a37042e_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_bc3d8a37042e_24.response = .yes :=
  triggered_iff check_bc3d8a37042e_24 e
example : tests check_bc3d8a37042e_24 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市防汛条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f543337602b05
原文节选
第三十九条（节选）　造成损坏或者无法归还的，按照国家有关规定给予适当补偿或者作其他处理。
条件或办理时点对应的完整前件与适用依据分支
-/
def check_80cb2a349fed_39 : Rule :=
  ⟨"造成损坏或者无法归还的", "按照国家有关规定给予适当补偿或者作其他处理", .referral⟩
theorem rule_80cb2a349fed_39 (e : Evidence) :
    applyRule check_80cb2a349fed_39 e = result check_80cb2a349fed_39.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_80cb2a349fed_39.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_80cb2a349fed_39.response = .yes :=
  triggered_iff check_80cb2a349fed_39 e
example : tests check_80cb2a349fed_39 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《上海市非机动车安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c823018ff218bdad3dd4
原文节选
第四十六条（节选）　公安机关依法通过电子技术设备，收集、固定非机动车道路交通违法行为的证据的，其固定式电子技术设备设置地点应当向社会公布。
条件或办理时点对应的完整前件与应办分支
-/
def check_6ce655c35f24_46 : Rule :=
  ⟨"公安机关依法通过电子技术设备，收集、固定非机动车道路交通违法行为的证据的", "其固定式电子技术设备设置地点应当向社会公布", .duty⟩
theorem rule_6ce655c35f24_46 (e : Evidence) :
    applyRule check_6ce655c35f24_46 e = result check_6ce655c35f24_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6ce655c35f24_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6ce655c35f24_46.response = .yes :=
  triggered_iff check_6ce655c35f24_46 e
example : tests check_6ce655c35f24_46 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
