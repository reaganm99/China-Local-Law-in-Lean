import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《安徽省企业和企业经营管理者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cd58140d75
原文节选
第十九条（节选）　违反本条例规定的行为，有关法律、法规规定法律责任的，依照其规定处理。
完整前件与适用依据分支
-/
def check_7a3bfb0c86f2_19 : Rule :=
  ⟨"违反本条例规定的行为，有关法律、法规规定法律责任的", "依照其规定处理", .referral⟩
theorem rule_7a3bfb0c86f2_19 (e : Evidence) :
    applyRule check_7a3bfb0c86f2_19 e = result check_7a3bfb0c86f2_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7a3bfb0c86f2_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7a3bfb0c86f2_19.response = .yes :=
  triggered_iff check_7a3bfb0c86f2_19 e
example : tests check_7a3bfb0c86f2_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第三十一条（节选）　对违法增加个体工商户负担的，参照本条例处理。
完整前件与适用依据分支
-/
def check_638c84fa5d80_31 : Rule :=
  ⟨"对违法增加个体工商户负担的", "参照本条例处理", .referral⟩
theorem rule_638c84fa5d80_31 (e : Evidence) :
    applyRule check_638c84fa5d80_31 e = result check_638c84fa5d80_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_638c84fa5d80_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_638c84fa5d80_31.response = .yes :=
  triggered_iff check_638c84fa5d80_31 e
example : tests check_638c84fa5d80_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省促进长三角政务服务“一网通办”规定》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dd811b3e36706
原文节选
第十三条（节选）　本省在制定地方性法规、规章以及重大政策、地方标准时，涉及长三角政务服务“一网通办”的，应当加强与上海市、江苏省和浙江省的沟通与协作。
完整前件与应办分支
-/
def check_d681ea955b8e_13 : Rule :=
  ⟨"本省在制定地方性法规、规章以及重大政策、地方标准时，涉及长三角政务服务“一网通办”的", "应当加强与上海市、江苏省和浙江省的沟通与协作", .duty⟩
theorem rule_d681ea955b8e_13 (e : Evidence) :
    applyRule check_d681ea955b8e_13 e = result check_d681ea955b8e_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d681ea955b8e_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d681ea955b8e_13.response = .yes :=
  triggered_iff check_d681ea955b8e_13 e
example : tests check_d681ea955b8e_13 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第三十一条（节选）　法律、行政法规规定未经公证的事项不具有法律效力的，依照其规定。
完整前件与适用依据分支
-/
def check_76c26e2caae5_31 : Rule :=
  ⟨"法律、行政法规规定未经公证的事项不具有法律效力的", "依照其规定", .referral⟩
theorem rule_76c26e2caae5_31 (e : Evidence) :
    applyRule check_76c26e2caae5_31 e = result check_76c26e2caae5_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_76c26e2caae5_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_76c26e2caae5_31.response = .yes :=
  triggered_iff check_76c26e2caae5_31 e
example : tests check_76c26e2caae5_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第二十七条（节选）　经营者违反本条例第六条规定假冒他人注册商标的，依照《中华人民共和国商标法实施条例》的有关规定处理。
完整前件与适用依据分支
-/
def check_9dac0ab1fb2e_27 : Rule :=
  ⟨"经营者违反本条例第六条规定假冒他人注册商标的", "依照《中华人民共和国商标法实施条例》的有关规定处理", .referral⟩
theorem rule_9dac0ab1fb2e_27 (e : Evidence) :
    applyRule check_9dac0ab1fb2e_27 e = result check_9dac0ab1fb2e_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9dac0ab1fb2e_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9dac0ab1fb2e_27.response = .yes :=
  triggered_iff check_9dac0ab1fb2e_27 e
example : tests check_9dac0ab1fb2e_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省各级人民代表大会常务委员会监督司法工作的若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019ba05aa6db493d
原文节选
第十四条（节选）　违反本规定的，依照《安徽省各级人民代表大会常务委员会监督条例》的有关规定处理。
完整前件与适用依据分支
-/
def check_2610cae826b7_14 : Rule :=
  ⟨"违反本规定的", "依照《安徽省各级人民代表大会常务委员会监督条例》的有关规定处理", .referral⟩
theorem rule_2610cae826b7_14 (e : Evidence) :
    applyRule check_2610cae826b7_14 e = result check_2610cae826b7_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2610cae826b7_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2610cae826b7_14.response = .yes :=
  triggered_iff check_2610cae826b7_14 e
example : tests check_2610cae826b7_14 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省土地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a503a19dd12e0
原文节选
第七条（节选）　对发生权属争议的土地，各方均无权属凭证，或依各方提供的凭证难以认定土地权属，经协商达不成协议的，由县级以上人民政府裁定。
完整前件与指定办理分支
-/
def check_a790cf29f769_7 : Rule :=
  ⟨"对发生权属争议的土地，各方均无权属凭证，或依各方提供的凭证难以认定土地权属，经协商达不成协议的", "由县级以上人民政府裁定", .assignment⟩
theorem rule_a790cf29f769_7 (e : Evidence) :
    applyRule check_a790cf29f769_7 e = result check_a790cf29f769_7.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a790cf29f769_7.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a790cf29f769_7.response = .yes :=
  triggered_iff check_a790cf29f769_7 e
example : tests check_a790cf29f769_7 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省土地监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c8a13ca7f66bc
原文节选
第二十六条（节选）　农业农村部门、乡镇人民政府、街道办事处开展土地监督检查的，适用本条例关于自然资源主管部门监督检查的规定。
完整前件与适用依据分支
-/
def check_6cdff15f2dab_26 : Rule :=
  ⟨"农业农村部门、乡镇人民政府、街道办事处开展土地监督检查的", "适用本条例关于自然资源主管部门监督检查的规定", .referral⟩
theorem rule_6cdff15f2dab_26 (e : Evidence) :
    applyRule check_6cdff15f2dab_26 e = result check_6cdff15f2dab_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_6cdff15f2dab_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_6cdff15f2dab_26.response = .yes :=
  triggered_iff check_6cdff15f2dab_26 e
example : tests check_6cdff15f2dab_26 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bdf905a6d1b
原文节选
第三十四条（节选）　非金融企业存在资金周转困难或者资不抵债等情况，可能引发或者已经形成重大金融风险的，由非金融企业所在地设区的市、县级人民政府组织协调有关行业主管部门、监督管理部门开展风险处置相关工作。
完整前件与指定办理分支
-/
def check_1397b993d278_34 : Rule :=
  ⟨"非金融企业存在资金周转困难或者资不抵债等情况，可能引发或者已经形成重大金融风险的", "由非金融企业所在地设区的市、县级人民政府组织协调有关行业主管部门、监督管理部门开展风险处置相关工作", .assignment⟩
theorem rule_1397b993d278_34 (e : Evidence) :
    applyRule check_1397b993d278_34 e = result check_1397b993d278_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1397b993d278_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1397b993d278_34.response = .yes :=
  triggered_iff check_1397b993d278_34 e
example : tests check_1397b993d278_34 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9b6980a91
原文节选
第四十五条（节选）　居民委员会、村民委员会、物业服务企业发现本区域内有违法建设行为的，有权予以劝阻，并及时向城乡规划主管部门、其他有关部门或者镇、乡人民政府报告。
完整前件与行权分支
-/
def check_c6e0413dde15_45 : Rule :=
  ⟨"居民委员会、村民委员会、物业服务企业发现本区域内有违法建设行为的", "有权予以劝阻，并及时向城乡规划主管部门、其他有关部门或者镇、乡人民政府报告", .right⟩
theorem rule_c6e0413dde15_45 (e : Evidence) :
    applyRule check_c6e0413dde15_45 e = result check_c6e0413dde15_45.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c6e0413dde15_45.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c6e0413dde15_45.response = .yes :=
  triggered_iff check_c6e0413dde15_45 e
example : tests check_c6e0413dde15_45 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0d01b56126a
原文节选
第四十八条（节选）　社会组织或者个人依法举办的民办学校实施义务教育，《中华人民共和国民办教育促进法》未作规定的，适用《中华人民共和国义务教育法》和本办法。
完整前件与适用依据分支
-/
def check_32660792da83_48 : Rule :=
  ⟨"社会组织或者个人依法举办的民办学校实施义务教育，《中华人民共和国民办教育促进法》未作规定的", "适用《中华人民共和国义务教育法》和本办法", .referral⟩
theorem rule_32660792da83_48 (e : Evidence) :
    applyRule check_32660792da83_48 e = result check_32660792da83_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_32660792da83_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_32660792da83_48.response = .yes :=
  triggered_iff check_32660792da83_48 e
example : tests check_32660792da83_48 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第七十条（节选）　街道办事处履行土地管理相关职责的，适用本办法关于乡镇人民政府的有关规定。
完整前件与适用依据分支
-/
def check_9f8569187095_70 : Rule :=
  ⟨"街道办事处履行土地管理相关职责的", "适用本办法关于乡镇人民政府的有关规定", .referral⟩
theorem rule_9f8569187095_70 (e : Evidence) :
    applyRule check_9f8569187095_70 e = result check_9f8569187095_70.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_9f8569187095_70.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_9f8569187095_70.response = .yes :=
  triggered_iff check_9f8569187095_70 e
example : tests check_9f8569187095_70 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省引江济淮工程管理和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e5817ac017e6ff274dc7be6
原文节选
第四十七条（节选）　引江济淮工程建设、管理中涉及文物保护的，按照有关法律法规执行。
完整前件与适用依据分支
-/
def check_69948308459d_47 : Rule :=
  ⟨"引江济淮工程建设、管理中涉及文物保护的", "按照有关法律法规执行", .referral⟩
theorem rule_69948308459d_47 (e : Evidence) :
    applyRule check_69948308459d_47 e = result check_69948308459d_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_69948308459d_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_69948308459d_47.response = .yes :=
  triggered_iff check_69948308459d_47 e
example : tests check_69948308459d_47 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b8be286b00da5
原文节选
第八十二条（节选）　物业出租的，业主或者物业使用人应当在签订物业租赁合同后，及时将物业承租人、出租期限、物业费交纳的约定等情况书面告知业主委员会和物业服务企业。
完整前件与应办分支
-/
def check_4e5abe519af4_82 : Rule :=
  ⟨"物业出租的", "业主或者物业使用人应当在签订物业租赁合同后，及时将物业承租人、出租期限、物业费交纳的约定等情况书面告知业主委员会和物业服务企业", .duty⟩
theorem rule_4e5abe519af4_82 (e : Evidence) :
    applyRule check_4e5abe519af4_82 e = result check_4e5abe519af4_82.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4e5abe519af4_82.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4e5abe519af4_82.response = .yes :=
  triggered_iff check_4e5abe519af4_82 e
example : tests check_4e5abe519af4_82 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第三十八条（节选）　林业主管部门、生态环境等有关部门及其工作人员在自然保护区的建设和管理工作中滥用职权、玩忽职守、徇私舞弊的，由有权机关依法给予处理。
完整前件与指定办理分支
-/
def check_49216ee8e179_38 : Rule :=
  ⟨"林业主管部门、生态环境等有关部门及其工作人员在自然保护区的建设和管理工作中滥用职权、玩忽职守、徇私舞弊的", "由有权机关依法给予处理", .assignment⟩
theorem rule_49216ee8e179_38 (e : Evidence) :
    applyRule check_49216ee8e179_38 e = result check_49216ee8e179_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_49216ee8e179_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_49216ee8e179_38.response = .yes :=
  triggered_iff check_49216ee8e179_38 e
example : tests check_49216ee8e179_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
