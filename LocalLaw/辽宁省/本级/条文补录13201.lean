import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第十八条（节选）　代表向代表大会提出的议案作为建议、批评和意见办理的，按照代表建议、批评和意见办理程序办理。
完整前件与适用依据分支
-/
def check_e9a340d2d2fb_18 : Rule :=
  ⟨"代表向代表大会提出的议案作为建议、批评和意见办理的", "按照代表建议、批评和意见办理程序办理", .referral⟩
theorem rule_e9a340d2d2fb_18 (e : Evidence) :
    applyRule check_e9a340d2d2fb_18 e = result check_e9a340d2d2fb_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e9a340d2d2fb_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e9a340d2d2fb_18.response = .yes :=
  triggered_iff check_e9a340d2d2fb_18 e
example : tests check_e9a340d2d2fb_18 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第五十三条（节选）　报请批准的地方性法规、自治条例、单行条例，列入常务委员会会议议程的，一般应当经一次常务委员会会议审议即交付表决。
完整前件与应办分支
-/
def check_98337048664b_53 : Rule :=
  ⟨"报请批准的地方性法规、自治条例、单行条例，列入常务委员会会议议程的", "一般应当经一次常务委员会会议审议即交付表决", .duty⟩
theorem rule_98337048664b_53 (e : Evidence) :
    applyRule check_98337048664b_53 e = result check_98337048664b_53.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_98337048664b_53.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_98337048664b_53.response = .yes :=
  triggered_iff check_98337048664b_53 e
example : tests check_98337048664b_53 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c0192660bb9a91f13
原文节选
第二十八条（节选）　省人民政府、省监察委员会、省高级人民法院和省人民检察院提出撤职案的，由其负责人在常务委员会会议上作关于撤职案的说明。
完整前件与指定办理分支
-/
def check_8b1f4985a375_28 : Rule :=
  ⟨"省人民政府、省监察委员会、省高级人民法院和省人民检察院提出撤职案的", "由其负责人在常务委员会会议上作关于撤职案的说明", .assignment⟩
theorem rule_8b1f4985a375_28 (e : Evidence) :
    applyRule check_8b1f4985a375_28 e = result check_8b1f4985a375_28.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8b1f4985a375_28.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8b1f4985a375_28.response = .yes :=
  triggered_iff check_8b1f4985a375_28 e
example : tests check_8b1f4985a375_28 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第六十七条（节选）　国家机关组成人员在省人民代表大会会议期间辞职或者被罢免的，适用本规则第六十六条规定的公布程序。
完整前件与适用依据分支
-/
def check_43e1d2b81e64_67 : Rule :=
  ⟨"国家机关组成人员在省人民代表大会会议期间辞职或者被罢免的", "适用本规则第六十六条规定的公布程序", .referral⟩
theorem rule_43e1d2b81e64_67 (e : Evidence) :
    applyRule check_43e1d2b81e64_67 e = result check_43e1d2b81e64_67.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_43e1d2b81e64_67.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_43e1d2b81e64_67.response = .yes :=
  triggered_iff check_43e1d2b81e64_67 e
example : tests check_43e1d2b81e64_67 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01744df69ec60d3e
原文节选
第二十三条（节选）　违反本条例规定，侵害职工和企业合法权益的，依据有关法律、法规的规定处理。
完整前件与适用依据分支
-/
def check_4b53a8c74d37_23 : Rule :=
  ⟨"违反本条例规定，侵害职工和企业合法权益的", "依据有关法律、法规的规定处理", .referral⟩
theorem rule_4b53a8c74d37_23 (e : Evidence) :
    applyRule check_4b53a8c74d37_23 e = result check_4b53a8c74d37_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b53a8c74d37_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b53a8c74d37_23.response = .yes :=
  triggered_iff check_4b53a8c74d37_23 e
example : tests check_4b53a8c74d37_23 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a1b15e5757fde
原文节选
第六十四条（节选）　违反本条例规定的行为，党内法规和国家法律、法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_40647c718fb4_64 : Rule :=
  ⟨"违反本条例规定的行为，党内法规和国家法律、法规另有规定的", "从其规定", .referral⟩
theorem rule_40647c718fb4_64 (e : Evidence) :
    applyRule check_40647c718fb4_64 e = result check_40647c718fb4_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_40647c718fb4_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_40647c718fb4_64.response = .yes :=
  triggered_iff check_40647c718fb4_64 e
example : tests check_40647c718fb4_64 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省劳动监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866c70f258d
原文节选
第二十二条（节选）　用人单位未按照国家和省的有关规定参加社会保险和缴纳社会保险费的，按照国务院《社会保险费征缴暂行条例》和省的有关规定处理。
完整前件与适用依据分支
-/
def check_507fe8d4dca0_22 : Rule :=
  ⟨"用人单位未按照国家和省的有关规定参加社会保险和缴纳社会保险费的", "按照国务院《社会保险费征缴暂行条例》和省的有关规定处理", .referral⟩
theorem rule_507fe8d4dca0_22 (e : Evidence) :
    applyRule check_507fe8d4dca0_22 e = result check_507fe8d4dca0_22.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_507fe8d4dca0_22.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_507fe8d4dca0_22.response = .yes :=
  triggered_iff check_507fe8d4dca0_22 e
example : tests check_507fe8d4dca0_22 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省学校安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee237a2dee
原文节选
第四十一条（节选）　对违反本条例的行为，国家有关法律、法规明确规定了法律责任的，遵照法律、法规的规定执行。
完整前件与适用依据分支
-/
def check_343cf70ce6f5_41 : Rule :=
  ⟨"对违反本条例的行为，国家有关法律、法规明确规定了法律责任的", "遵照法律、法规的规定执行", .referral⟩
theorem rule_343cf70ce6f5_41 (e : Evidence) :
    applyRule check_343cf70ce6f5_41 e = result check_343cf70ce6f5_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_343cf70ce6f5_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_343cf70ce6f5_41.response = .yes :=
  triggered_iff check_343cf70ce6f5_41 e
example : tests check_343cf70ce6f5_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第十七条（节选）　农业技术推广机构、农业科研单位和有关学校以及科技人员推广农业技术实行有偿服务的，按照《推广法》第二十二条第二款执行。
完整前件与适用依据分支
-/
def check_32defba479e6_17 : Rule :=
  ⟨"农业技术推广机构、农业科研单位和有关学校以及科技人员推广农业技术实行有偿服务的", "按照《推广法》第二十二条第二款执行", .referral⟩
theorem rule_32defba479e6_17 (e : Evidence) :
    applyRule check_32defba479e6_17 e = result check_32defba479e6_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_32defba479e6_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_32defba479e6_17.response = .yes :=
  triggered_iff check_32defba479e6_17 e
example : tests check_32defba479e6_17 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省实施《中华人民共和国工会法》规定》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a1b1376ce734f
原文节选
第四十一条（节选）　违反本规定，侵犯职工或者工会合法权益的，依据《工会法》的有关规定处理。
完整前件与适用依据分支
-/
def check_d70e081f13f4_41 : Rule :=
  ⟨"违反本规定，侵犯职工或者工会合法权益的", "依据《工会法》的有关规定处理", .referral⟩
theorem rule_d70e081f13f4_41 (e : Evidence) :
    applyRule check_d70e081f13f4_41 e = result check_d70e081f13f4_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d70e081f13f4_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d70e081f13f4_41.response = .yes :=
  triggered_iff check_d70e081f13f4_41 e
example : tests check_d70e081f13f4_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280984c34b60
原文节选
第三十五条（节选）　违反本办法规定，侵害残疾人合法权益的，依照《中华人民共和国残疾人保障法》和有关法律、法规的规定处理。
完整前件与适用依据分支
-/
def check_2bc7a145b9b5_35 : Rule :=
  ⟨"违反本办法规定，侵害残疾人合法权益的", "依照《中华人民共和国残疾人保障法》和有关法律、法规的规定处理", .referral⟩
theorem rule_2bc7a145b9b5_35 (e : Evidence) :
    applyRule check_2bc7a145b9b5_35 e = result check_2bc7a145b9b5_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2bc7a145b9b5_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2bc7a145b9b5_35.response = .yes :=
  triggered_iff check_2bc7a145b9b5_35 e
example : tests check_2bc7a145b9b5_35 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第三十一条（节选）　经过两次投票，当选人数仍不足应选名额时，当选人数已经达到三人以上的，不足名额可以暂缺。
完整前件与可选分支
-/
def check_444f7ceef8f3_31 : Rule :=
  ⟨"经过两次投票，当选人数仍不足应选名额时，当选人数已经达到三人以上的", "不足名额可以暂缺", .option⟩
theorem rule_444f7ceef8f3_31 (e : Evidence) :
    applyRule check_444f7ceef8f3_31 e = result check_444f7ceef8f3_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_444f7ceef8f3_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_444f7ceef8f3_31.response = .yes :=
  triggered_iff check_444f7ceef8f3_31 e
example : tests check_444f7ceef8f3_31 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285443b413c7
原文节选
第三十一条（节选）　民办学校、学校审批机关和其他有关部门违反法律、法规及本条例规定的，依照《中华人民共和国民办教育促进法》等有关法律、法规的规定处理。
完整前件与适用依据分支
-/
def check_91b213a26f54_31 : Rule :=
  ⟨"民办学校、学校审批机关和其他有关部门违反法律、法规及本条例规定的", "依照《中华人民共和国民办教育促进法》等有关法律、法规的规定处理", .referral⟩
theorem rule_91b213a26f54_31 (e : Evidence) :
    applyRule check_91b213a26f54_31 e = result check_91b213a26f54_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_91b213a26f54_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_91b213a26f54_31.response = .yes :=
  triggered_iff check_91b213a26f54_31 e
example : tests check_91b213a26f54_31 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197969848642f65
原文节选
第七十三条（节选）　物业出租的，业主或者物业使用人应当在签订物业租赁合同后，及时将物业承租人、出租期限、物业服务费用支付的约定等情况告知业主委员会、物业服务企业。
完整前件与应办分支
-/
def check_c717c743a0b1_73 : Rule :=
  ⟨"物业出租的", "业主或者物业使用人应当在签订物业租赁合同后，及时将物业承租人、出租期限、物业服务费用支付的约定等情况告知业主委员会、物业服务企业", .duty⟩
theorem rule_c717c743a0b1_73 (e : Evidence) :
    applyRule check_c717c743a0b1_73 e = result check_c717c743a0b1_73.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c717c743a0b1_73.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c717c743a0b1_73.response = .yes :=
  triggered_iff check_c717c743a0b1_73 e
example : tests check_c717c743a0b1_73 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省边境沿海地区边防管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd1b7e1714083
原文节选
第三十二条（节选）　在边防管理工作中，我国与邻国签订的条约、协定、协议或者法律、行政法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_3f707828146f_32 : Rule :=
  ⟨"在边防管理工作中，我国与邻国签订的条约、协定、协议或者法律、行政法规另有规定的", "从其规定", .referral⟩
theorem rule_3f707828146f_32 (e : Evidence) :
    applyRule check_3f707828146f_32 e = result check_3f707828146f_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3f707828146f_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3f707828146f_32.response = .yes :=
  triggered_iff check_3f707828146f_32 e
example : tests check_3f707828146f_32 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《辽宁省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fab5613b8c
原文节选
第三条（节选）　属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用文物保护的有关法律法规。
完整前件与适用依据分支
-/
def check_2465e5b3a339_3 : Rule :=
  ⟨"属于非物质文化遗产组成部分的实物和场所，凡属文物的", "适用文物保护的有关法律法规", .referral⟩
theorem rule_2465e5b3a339_3 (e : Evidence) :
    applyRule check_2465e5b3a339_3 e = result check_2465e5b3a339_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2465e5b3a339_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2465e5b3a339_3.response = .yes :=
  triggered_iff check_2465e5b3a339_3 e
example : tests check_2465e5b3a339_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
