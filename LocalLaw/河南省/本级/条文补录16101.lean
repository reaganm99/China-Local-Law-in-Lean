import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《河南省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018f03c76a011eee
原文节选
第二十六条（节选）　上级价格监督检查机构对下级价格监督检查机构已生效的行政处罚决定，发现确有错误的，有权予以纠正，或者责令其重新处理。
分句明示条件·完整前件与行权分支
-/
def check_36cc2c82e290_26 : Rule :=
  ⟨"上级价格监督检查机构对下级价格监督检查机构已生效的行政处罚决定，发现确有错误的", "有权予以纠正，或者责令其重新处理", .right⟩
theorem rule_36cc2c82e290_26 (e : Evidence) :
    applyRule check_36cc2c82e290_26 e = result check_36cc2c82e290_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_36cc2c82e290_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_36cc2c82e290_26.response = .yes :=
  triggered_iff check_36cc2c82e290_26 e
example : tests check_36cc2c82e290_26 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第十三条（节选）　集体协商双方代表均有义务向对方提供有关情况和资料，涉及保密规定或商业秘密的，按国家有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_7badb2e6bccf_13 : Rule :=
  ⟨"集体协商双方代表均有义务向对方提供有关情况和资料，涉及保密规定或商业秘密的", "按国家有关规定执行", .referral⟩
theorem rule_7badb2e6bccf_13 (e : Evidence) :
    applyRule check_7badb2e6bccf_13 e = result check_7badb2e6bccf_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7badb2e6bccf_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7badb2e6bccf_13.response = .yes :=
  triggered_iff check_7badb2e6bccf_13 e
example : tests check_7badb2e6bccf_13 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283cbbea7c32
原文节选
第十九条（节选）　公共场所经营单位或者治安责任人受罚款处罚的，按照《中华人民共和国行政处罚法》的规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_3cac3d42e318_19 : Rule :=
  ⟨"公共场所经营单位或者治安责任人受罚款处罚的", "按照《中华人民共和国行政处罚法》的规定执行", .referral⟩
theorem rule_3cac3d42e318_19 (e : Evidence) :
    applyRule check_3cac3d42e318_19 e = result check_3cac3d42e318_19.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3cac3d42e318_19.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3cac3d42e318_19.response = .yes :=
  triggered_iff check_3cac3d42e318_19 e
example : tests check_3cac3d42e318_19 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省内河航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d99382ada1913
原文节选
第二条（节选）　本条例未作规定的，适用有关法律、法规的规定。
分句明示条件·完整前件与适用依据分支
-/
def check_35f68b6191dd_2 : Rule :=
  ⟨"本条例未作规定的", "适用有关法律、法规的规定", .referral⟩
theorem rule_35f68b6191dd_2 (e : Evidence) :
    applyRule check_35f68b6191dd_2 e = result check_35f68b6191dd_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_35f68b6191dd_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_35f68b6191dd_2.response = .yes :=
  triggered_iff check_35f68b6191dd_2 e
example : tests check_35f68b6191dd_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第十三条（节选）　符合载入功勋簿、荣誉册、年鉴、纪念碑等其他史志条件的，按照国家和本省有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_8de74ae6bae2_13 : Rule :=
  ⟨"符合载入功勋簿、荣誉册、年鉴、纪念碑等其他史志条件的", "按照国家和本省有关规定执行", .referral⟩
theorem rule_8de74ae6bae2_13 (e : Evidence) :
    applyRule check_8de74ae6bae2_13 e = result check_8de74ae6bae2_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8de74ae6bae2_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8de74ae6bae2_13.response = .yes :=
  triggered_iff check_8de74ae6bae2_13 e
example : tests check_8de74ae6bae2_13 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省军人地位和权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca50d80906a91
原文节选
第三十四条（节选）　军人子女报考普通高中、中等职业学校的，按照国家和本省规定的条件享受录取等方面的优待。
分句明示条件·完整前件与适用依据分支
-/
def check_8de74ae6bae2_34 : Rule :=
  ⟨"军人子女报考普通高中、中等职业学校的", "按照国家和本省规定的条件享受录取等方面的优待", .referral⟩
theorem rule_8de74ae6bae2_34 (e : Evidence) :
    applyRule check_8de74ae6bae2_34 e = result check_8de74ae6bae2_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8de74ae6bae2_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8de74ae6bae2_34.response = .yes :=
  triggered_iff check_8de74ae6bae2_34 e
example : tests check_8de74ae6bae2_34 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182ee735dcd00a5
原文节选
第三十一条（节选）　当事人是无民事行为能力人、限制民事行为能力人，或者因年老、残疾、重病、受到强制、威吓等原因无法提出临时庇护请求的，其近亲属、公安机关、村（居）民委员会、妇女联合会可以代为申请。
分句明示条件·完整前件与可选分支
-/
def check_88c8522c2377_31 : Rule :=
  ⟨"当事人是无民事行为能力人、限制民事行为能力人，或者因年老、残疾、重病、受到强制、威吓等原因无法提出临时庇护请求的", "其近亲属、公安机关、村（居）民委员会、妇女联合会可以代为申请", .option⟩
theorem rule_88c8522c2377_31 (e : Evidence) :
    applyRule check_88c8522c2377_31 e = result check_88c8522c2377_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_88c8522c2377_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_88c8522c2377_31.response = .yes :=
  triggered_iff check_88c8522c2377_31 e
example : tests check_88c8522c2377_31 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040dcec2c466c
原文节选
第二条（节选）　法律、行政法规对固体废物污染环境防治已有规定的，依照其规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_044d9136fc0b_2 : Rule :=
  ⟨"法律、行政法规对固体废物污染环境防治已有规定的", "依照其规定执行", .referral⟩
theorem rule_044d9136fc0b_2 (e : Evidence) :
    applyRule check_044d9136fc0b_2 e = result check_044d9136fc0b_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_044d9136fc0b_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_044d9136fc0b_2.response = .yes :=
  triggered_iff check_044d9136fc0b_2 e
example : tests check_044d9136fc0b_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c823564b08
原文节选
第二十四条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或提起行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_da4667a964d0_24 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或提起行政诉讼", .option⟩
theorem rule_da4667a964d0_24 (e : Evidence) :
    applyRule check_da4667a964d0_24 e = result check_da4667a964d0_24.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_da4667a964d0_24.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_da4667a964d0_24.response = .yes :=
  triggered_iff check_da4667a964d0_24 e
example : tests check_da4667a964d0_24 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省地方铁路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283730e076b4
原文节选
第四十条（节选）　当事人对地方铁路公安机关、地方公安机关的处罚决定不服的，依照《行政复议法》和《行政诉讼法》的有关规定办理。
分句明示条件·完整前件与适用依据分支
-/
def check_0a94fb1f6351_40 : Rule :=
  ⟨"当事人对地方铁路公安机关、地方公安机关的处罚决定不服的", "依照《行政复议法》和《行政诉讼法》的有关规定办理", .referral⟩
theorem rule_0a94fb1f6351_40 (e : Evidence) :
    applyRule check_0a94fb1f6351_40 e = result check_0a94fb1f6351_40.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0a94fb1f6351_40.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0a94fb1f6351_40.response = .yes :=
  triggered_iff check_0a94fb1f6351_40 e
example : tests check_0a94fb1f6351_40 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a843579fe
原文节选
第三十五条（节选）　当事人对处罚决定不服的，可按照《中华人民共和国行政复议法》申请行政复议；
分句明示条件·完整前件与可选分支
-/
def check_f35c2731f1ab_35 : Rule :=
  ⟨"当事人对处罚决定不服的", "可按照《中华人民共和国行政复议法》申请行政复议", .option⟩
theorem rule_f35c2731f1ab_35 (e : Evidence) :
    applyRule check_f35c2731f1ab_35 e = result check_f35c2731f1ab_35.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_f35c2731f1ab_35.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_f35c2731f1ab_35.response = .yes :=
  triggered_iff check_f35c2731f1ab_35 e
example : tests check_f35c2731f1ab_35 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187c5bb30701280
原文节选
第二条（节选）　有关法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的，适用其规定。
分句明示条件·完整前件与适用依据分支
-/
def check_7112b0c8b543_2 : Rule :=
  ⟨"有关法律、法规对消防安全和道路交通安全、铁路交通安全、水上交通安全、民用航空安全以及核与辐射安全、特种设备安全另有规定的", "适用其规定", .referral⟩
theorem rule_7112b0c8b543_2 (e : Evidence) :
    applyRule check_7112b0c8b543_2 e = result check_7112b0c8b543_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7112b0c8b543_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7112b0c8b543_2.response = .yes :=
  triggered_iff check_7112b0c8b543_2 e
example : tests check_7112b0c8b543_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第六十二条（节选）　擅自开展宗教培训或者擅自组织公民出境参加宗教方面的培训、会议、朝觐等活动的，由人民政府宗教事务部门会同教育、公安、住房城乡建设、文化和旅游等部门依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_8ac7202f8442_62 : Rule :=
  ⟨"擅自开展宗教培训或者擅自组织公民出境参加宗教方面的培训、会议、朝觐等活动的", "由人民政府宗教事务部门会同教育、公安、住房城乡建设、文化和旅游等部门依法处理", .assignment⟩
theorem rule_8ac7202f8442_62 (e : Evidence) :
    applyRule check_8ac7202f8442_62 e = result check_8ac7202f8442_62.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8ac7202f8442_62.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8ac7202f8442_62.response = .yes :=
  triggered_iff check_8ac7202f8442_62 e
example : tests check_8ac7202f8442_62 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4a49ce1e9a
原文节选
第六十三条（节选）　在宗教院校以外的学校及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所的，由其审批机关会同宗教事务、公安等部门依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_8ac7202f8442_63 : Rule :=
  ⟨"在宗教院校以外的学校及其他教育机构传教、举行宗教活动、成立宗教组织、设立宗教活动场所的", "由其审批机关会同宗教事务、公安等部门依法处理", .assignment⟩
theorem rule_8ac7202f8442_63 (e : Evidence) :
    applyRule check_8ac7202f8442_63 e = result check_8ac7202f8442_63.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8ac7202f8442_63.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8ac7202f8442_63.response = .yes :=
  triggered_iff check_8ac7202f8442_63 e
example : tests check_8ac7202f8442_63 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第六十四条（节选）　常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的，可以组织关于特定问题的调查委员会。
分句明示条件·完整前件与可选分支
-/
def check_139da42093eb_64 : Rule :=
  ⟨"常务委员会对属于其职权范围内的事项，需要作出决议、决定，但有关重大事实不清的", "可以组织关于特定问题的调查委员会", .option⟩
theorem rule_139da42093eb_64 (e : Evidence) :
    applyRule check_139da42093eb_64 e = result check_139da42093eb_64.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_139da42093eb_64.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_139da42093eb_64.response = .yes :=
  triggered_iff check_139da42093eb_64 e
example : tests check_139da42093eb_64 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844efa30456
原文节选
第三十三条（节选）　教师侮辱、殴打、体罚或者变相体罚学生的，由所在单位或者教育行政部门视其情节给予批评教育、行政处分或者解聘；
分句明示条件·完整前件与指定办理分支
-/
def check_4b1068a9293d_33 : Rule :=
  ⟨"教师侮辱、殴打、体罚或者变相体罚学生的", "由所在单位或者教育行政部门视其情节给予批评教育、行政处分或者解聘", .assignment⟩
theorem rule_4b1068a9293d_33 (e : Evidence) :
    applyRule check_4b1068a9293d_33 e = result check_4b1068a9293d_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4b1068a9293d_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4b1068a9293d_33.response = .yes :=
  triggered_iff check_4b1068a9293d_33 e
example : tests check_4b1068a9293d_33 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040debfcc7efe
原文节选
第三十二条（节选）　未经批准，出售、收购、加工、运输、携带有重要生态、科学、社会价值的陆生野生动物及其制品的，由工商行政管理部门或者野生动物主管部门没收实物和违法所得，并处以实物价值七倍以下的罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_e509b97f3bfb_32 : Rule :=
  ⟨"未经批准，出售、收购、加工、运输、携带有重要生态、科学、社会价值的陆生野生动物及其制品的", "由工商行政管理部门或者野生动物主管部门没收实物和违法所得，并处以实物价值七倍以下的罚款", .assignment⟩
theorem rule_e509b97f3bfb_32 (e : Evidence) :
    applyRule check_e509b97f3bfb_32 e = result check_e509b97f3bfb_32.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e509b97f3bfb_32.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e509b97f3bfb_32.response = .yes :=
  triggered_iff check_e509b97f3bfb_32 e
example : tests check_e509b97f3bfb_32 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第四十七条（节选）　违反本条例第二条第二款擅自更改民族成份的，不予承认，并由公安机关依照《治安管理处罚法》处理。
分句明示条件·完整前件与排除分支
-/
def check_07f843d22685_47 : Rule :=
  ⟨"违反本条例第二条第二款擅自更改民族成份的", "不予承认，并由公安机关依照《治安管理处罚法》处理", .exclusion⟩
theorem rule_07f843d22685_47 (e : Evidence) :
    applyRule check_07f843d22685_47 e = result check_07f843d22685_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_07f843d22685_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_07f843d22685_47.response = .yes :=
  triggered_iff check_07f843d22685_47 e
example : tests check_07f843d22685_47 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省工会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ace302a7004c
原文节选
第四十七条（节选）　违反本条例规定，侵占、挪用、私分或者任意调拨工会财产、经费，以及将工会财产、经费作为所在单位的财产、经费予以冻结、查封、扣押和清偿债务的，工会可以向有关部门提出依法纠正的建议，或者向人民法院提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_7ed7c9915be5_47 : Rule :=
  ⟨"违反本条例规定，侵占、挪用、私分或者任意调拨工会财产、经费，以及将工会财产、经费作为所在单位的财产、经费予以冻结、查封、扣押和清偿债务的", "工会可以向有关部门提出依法纠正的建议，或者向人民法院提起诉讼", .option⟩
theorem rule_7ed7c9915be5_47 (e : Evidence) :
    applyRule check_7ed7c9915be5_47 e = result check_7ed7c9915be5_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7ed7c9915be5_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7ed7c9915be5_47.response = .yes :=
  triggered_iff check_7ed7c9915be5_47 e
example : tests check_7ed7c9915be5_47 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040fd57680354
原文节选
第三十一条（节选）　因战因公致残的残疾退役军人到用人单位后旧伤复发的，由其户籍所在地设区的市级以上人民政府退役军人事务部门组织医疗卫生专家小组进行确认，在取得旧伤复发医学鉴定意见后，按照国务院《工伤保险条例》和本条例规定申请工伤认定。
分句明示条件·完整前件与指定办理分支
-/
def check_8c347c7af640_31 : Rule :=
  ⟨"因战因公致残的残疾退役军人到用人单位后旧伤复发的", "由其户籍所在地设区的市级以上人民政府退役军人事务部门组织医疗卫生专家小组进行确认，在取得旧伤复发医学鉴定意见后，按照国务院《工伤保险条例》和本条例规定申请工伤认定", .assignment⟩
theorem rule_8c347c7af640_31 (e : Evidence) :
    applyRule check_8c347c7af640_31 e = result check_8c347c7af640_31.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_8c347c7af640_31.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_8c347c7af640_31.response = .yes :=
  triggered_iff check_8c347c7af640_31 e
example : tests check_8c347c7af640_31 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612834f46674ff
原文节选
第五十六条（节选）　当事人对广播电视行政部门依照本条例作出的行政处罚决定不服的，可以依法申请行政复议或者向人民法院提出行政诉讼。
分句明示条件·完整前件与可选分支
-/
def check_ea0cb3dc4372_56 : Rule :=
  ⟨"当事人对广播电视行政部门依照本条例作出的行政处罚决定不服的", "可以依法申请行政复议或者向人民法院提出行政诉讼", .option⟩
theorem rule_ea0cb3dc4372_56 (e : Evidence) :
    applyRule check_ea0cb3dc4372_56 e = result check_ea0cb3dc4372_56.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ea0cb3dc4372_56.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ea0cb3dc4372_56.response = .yes :=
  triggered_iff check_ea0cb3dc4372_56 e
example : tests check_ea0cb3dc4372_56 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第十八条（节选）　应征公民缓征、不征集的，依照有关法律的规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_84b20201eed3_18 : Rule :=
  ⟨"应征公民缓征、不征集的", "依照有关法律的规定执行", .referral⟩
theorem rule_84b20201eed3_18 (e : Evidence) :
    applyRule check_84b20201eed3_18 e = result check_84b20201eed3_18.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_84b20201eed3_18.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_84b20201eed3_18.response = .yes :=
  triggered_iff check_84b20201eed3_18 e
example : tests check_84b20201eed3_18 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b4e0129bc37e2
原文节选
第四十七条（节选）　应征公民拒绝、逃避征集服现役的，由县（市、区）人民政府责令限期改正；
分句明示条件·完整前件与指定办理分支
-/
def check_84b20201eed3_47 : Rule :=
  ⟨"应征公民拒绝、逃避征集服现役的", "由县（市、区）人民政府责令限期改正", .assignment⟩
theorem rule_84b20201eed3_47 (e : Evidence) :
    applyRule check_84b20201eed3_47 e = result check_84b20201eed3_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_84b20201eed3_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_84b20201eed3_47.response = .yes :=
  triggered_iff check_84b20201eed3_47 e
example : tests check_84b20201eed3_47 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe0907364
原文节选
第六十八条（节选）　违反本条例规定，采取弄虚作假或者胁迫等不正当手段，骗取扶贫政策待遇的，由相关部门列入诚信黑名单并取消其政策待遇；
分句明示条件·完整前件与指定办理分支
-/
def check_67d22869f36d_68 : Rule :=
  ⟨"违反本条例规定，采取弄虚作假或者胁迫等不正当手段，骗取扶贫政策待遇的", "由相关部门列入诚信黑名单并取消其政策待遇", .assignment⟩
theorem rule_67d22869f36d_68 (e : Evidence) :
    applyRule check_67d22869f36d_68 e = result check_67d22869f36d_68.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_67d22869f36d_68.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_67d22869f36d_68.response = .yes :=
  triggered_iff check_67d22869f36d_68 e
example : tests check_67d22869f36d_68 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e324537f74
原文节选
第五十一条（节选）　公民实施见义勇为、紧急现场救护、扶助等救助行为，被助人及其近亲属故意隐瞒真相，捏造事实，企图谋取不正当利益，违反治安管理规定的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_ac54bbdeaf28_51 : Rule :=
  ⟨"公民实施见义勇为、紧急现场救护、扶助等救助行为，被助人及其近亲属故意隐瞒真相，捏造事实，企图谋取不正当利益，违反治安管理规定的", "由公安机关依法处理", .assignment⟩
theorem rule_ac54bbdeaf28_51 (e : Evidence) :
    applyRule check_ac54bbdeaf28_51 e = result check_ac54bbdeaf28_51.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_ac54bbdeaf28_51.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_ac54bbdeaf28_51.response = .yes :=
  triggered_iff check_ac54bbdeaf28_51 e
example : tests check_ac54bbdeaf28_51 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第三十六条（节选）　因扑救森林火灾需要征用物资、设备、交通运输工具的，由县级以上人民政府决定。
分句明示条件·完整前件与指定办理分支
-/
def check_af5eaa2da33e_36 : Rule :=
  ⟨"因扑救森林火灾需要征用物资、设备、交通运输工具的", "由县级以上人民政府决定", .assignment⟩
theorem rule_af5eaa2da33e_36 (e : Evidence) :
    applyRule check_af5eaa2da33e_36 e = result check_af5eaa2da33e_36.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_af5eaa2da33e_36.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_af5eaa2da33e_36.response = .yes :=
  triggered_iff check_af5eaa2da33e_36 e
example : tests check_af5eaa2da33e_36 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省森林防火条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040ddb21b7edc
原文节选
第四十一条（节选）　对在扑救森林火灾中牺牲符合烈士条件的，依照国家有关规定执行。
分句明示条件·完整前件与适用依据分支
-/
def check_af5eaa2da33e_41 : Rule :=
  ⟨"对在扑救森林火灾中牺牲符合烈士条件的", "依照国家有关规定执行", .referral⟩
theorem rule_af5eaa2da33e_41 (e : Evidence) :
    applyRule check_af5eaa2da33e_41 e = result check_af5eaa2da33e_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_af5eaa2da33e_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_af5eaa2da33e_41.response = .yes :=
  triggered_iff check_af5eaa2da33e_41 e
example : tests check_af5eaa2da33e_41 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第二十三条（节选）　违反规定收费的，由物价部门依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_64bafba1d763_23 : Rule :=
  ⟨"违反规定收费的", "由物价部门依法处理", .assignment⟩
theorem rule_64bafba1d763_23 (e : Evidence) :
    applyRule check_64bafba1d763_23 e = result check_64bafba1d763_23.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_64bafba1d763_23.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_64bafba1d763_23.response = .yes :=
  triggered_iff check_64bafba1d763_23 e
example : tests check_64bafba1d763_23 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省殡葬管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e289c7da5
原文节选
第三十八条（节选）　在城市街道、居民住宅区等公共场所停放遗体、搭设灵棚，播放或者吹奏哀乐，抛撒、焚烧冥币、纸钱的，由民政部门会同公安机关、城市市容环境卫生主管部门和街道办事处予以制止；
分句明示条件·完整前件与指定办理分支
-/
def check_64bafba1d763_38 : Rule :=
  ⟨"在城市街道、居民住宅区等公共场所停放遗体、搭设灵棚，播放或者吹奏哀乐，抛撒、焚烧冥币、纸钱的", "由民政部门会同公安机关、城市市容环境卫生主管部门和街道办事处予以制止", .assignment⟩
theorem rule_64bafba1d763_38 (e : Evidence) :
    applyRule check_64bafba1d763_38 e = result check_64bafba1d763_38.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_64bafba1d763_38.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_64bafba1d763_38.response = .yes :=
  triggered_iff check_64bafba1d763_38 e
example : tests check_64bafba1d763_38 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省民用运输机场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040e2d4347f6f
原文节选
第四十六条（节选）　违反本条例规定，有危害机场治安秩序、影响民用航空安全、违反消防和道路交通安全管理规定的违法行为的，由公安机关依法处理。
分句明示条件·完整前件与指定办理分支
-/
def check_4f52c375c26f_46 : Rule :=
  ⟨"违反本条例规定，有危害机场治安秩序、影响民用航空安全、违反消防和道路交通安全管理规定的违法行为的", "由公安机关依法处理", .assignment⟩
theorem rule_4f52c375c26f_46 (e : Evidence) :
    applyRule check_4f52c375c26f_46 e = result check_4f52c375c26f_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_4f52c375c26f_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_4f52c375c26f_46.response = .yes :=
  triggered_iff check_4f52c375c26f_46 e
example : tests check_4f52c375c26f_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164d433ad4a066c
原文节选
第十五条（节选）　经检测认定的超限超载货运车辆，载运可解体物品的，交通运输综合执法机构或者公安机关交通管理部门应当扣留车辆并责令承运人自行卸载、分装；
分句明示条件·完整前件与应办分支
-/
def check_980af972a570_15 : Rule :=
  ⟨"经检测认定的超限超载货运车辆，载运可解体物品的", "交通运输综合执法机构或者公安机关交通管理部门应当扣留车辆并责令承运人自行卸载、分装", .duty⟩
theorem rule_980af972a570_15 (e : Evidence) :
    applyRule check_980af972a570_15 e = result check_980af972a570_15.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_980af972a570_15.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_980af972a570_15.response = .yes :=
  triggered_iff check_980af972a570_15 e
example : tests check_980af972a570_15 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199e733a3df0077
原文节选
第十四条（节选）　刑事案件的犯罪嫌疑人、被告人因经济困难或者其他原因没有委托辩护人的，本人及其近亲属可以向法律援助机构申请法律援助。
分句明示条件·完整前件与可选分支
-/
def check_72ee10df47e5_14 : Rule :=
  ⟨"刑事案件的犯罪嫌疑人、被告人因经济困难或者其他原因没有委托辩护人的", "本人及其近亲属可以向法律援助机构申请法律援助", .option⟩
theorem rule_72ee10df47e5_14 (e : Evidence) :
    applyRule check_72ee10df47e5_14 e = result check_72ee10df47e5_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_72ee10df47e5_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_72ee10df47e5_14.response = .yes :=
  triggered_iff check_72ee10df47e5_14 e
example : tests check_72ee10df47e5_14 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第十四条（节选）　司法机关在办理刑事案件过程中，对不构成犯罪、需要交由行政执法机关处理的，涉案财物应当按照规定随案移送行政执法机关。
分句明示条件·完整前件与应办分支
-/
def check_7a7a9e3bc31f_14 : Rule :=
  ⟨"司法机关在办理刑事案件过程中，对不构成犯罪、需要交由行政执法机关处理的", "涉案财物应当按照规定随案移送行政执法机关", .duty⟩
theorem rule_7a7a9e3bc31f_14 (e : Evidence) :
    applyRule check_7a7a9e3bc31f_14 e = result check_7a7a9e3bc31f_14.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7a7a9e3bc31f_14.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7a7a9e3bc31f_14.response = .yes :=
  triggered_iff check_7a7a9e3bc31f_14 e
example : tests check_7a7a9e3bc31f_14 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省涉案财物管理条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198ef848ba456f2
原文节选
第三十三条（节选）　监察机关、司法机关、行政执法机关在办理案件过程中，需要对相关有偿服务项目进行价格认定的，适用本章规定。
分句明示条件·完整前件与适用依据分支
-/
def check_7a7a9e3bc31f_33 : Rule :=
  ⟨"监察机关、司法机关、行政执法机关在办理案件过程中，需要对相关有偿服务项目进行价格认定的", "适用本章规定", .referral⟩
theorem rule_7a7a9e3bc31f_33 (e : Evidence) :
    applyRule check_7a7a9e3bc31f_33 e = result check_7a7a9e3bc31f_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7a7a9e3bc31f_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7a7a9e3bc31f_33.response = .yes :=
  triggered_iff check_7a7a9e3bc31f_33 e
example : tests check_7a7a9e3bc31f_33 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省禁止赌博条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018f03c51c414ab0
原文节选
第二条（节选）　凡在本省行政区域内赌博或为赌博提供条件的，依照《中华人民共和国治安管理处罚法》等法律、法规和本条例处理。
分句明示条件·完整前件与适用依据分支
-/
def check_0c0869e07a9b_2 : Rule :=
  ⟨"凡在本省行政区域内赌博或为赌博提供条件的", "依照《中华人民共和国治安管理处罚法》等法律、法规和本条例处理", .referral⟩
theorem rule_0c0869e07a9b_2 (e : Evidence) :
    applyRule check_0c0869e07a9b_2 e = result check_0c0869e07a9b_2.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_0c0869e07a9b_2.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_0c0869e07a9b_2.response = .yes :=
  triggered_iff check_0c0869e07a9b_2 e
example : tests check_0c0869e07a9b_2 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文节选
第九条（节选）　医疗保健机构对妊娠十四周以上的妇女要求终止妊娠的，应当在手术前查验、登记受术者身份证，以及第八条规定的有关证明材料，并将有关证明材料或者复印件与医疗文书一并存档。
分句明示条件·完整前件与应办分支
-/
def check_009fc2d4fca4_9 : Rule :=
  ⟨"医疗保健机构对妊娠十四周以上的妇女要求终止妊娠的", "应当在手术前查验、登记受术者身份证，以及第八条规定的有关证明材料，并将有关证明材料或者复印件与医疗文书一并存档", .duty⟩
theorem rule_009fc2d4fca4_9 (e : Evidence) :
    applyRule check_009fc2d4fca4_9 e = result check_009fc2d4fca4_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_009fc2d4fca4_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_009fc2d4fca4_9.response = .yes :=
  triggered_iff check_009fc2d4fca4_9 e
example : tests check_009fc2d4fca4_9 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省禁止非医学需要胎儿性别鉴定和选择性别人工终止妊娠条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594c95f892c35
原文节选
第二十条（节选）　采用染色体检测技术或者其他手段进行非医学需要胎儿性别鉴定和选择性别人工终止妊娠的，参照本条例规定予以处理。
分句明示条件·完整前件与适用依据分支
-/
def check_009fc2d4fca4_20 : Rule :=
  ⟨"采用染色体检测技术或者其他手段进行非医学需要胎儿性别鉴定和选择性别人工终止妊娠的", "参照本条例规定予以处理", .referral⟩
theorem rule_009fc2d4fca4_20 (e : Evidence) :
    applyRule check_009fc2d4fca4_20 e = result check_009fc2d4fca4_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_009fc2d4fca4_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_009fc2d4fca4_20.response = .yes :=
  triggered_iff check_009fc2d4fca4_20 e
example : tests check_009fc2d4fca4_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282fe4cb7368
原文节选
第四十六条（节选）　《中华人民共和国节约能源法》等法律、法规和本条例规定由发展改革部门行使的行政处罚权，已设立节能监察机构的，由发展改革部门委托节能监察机构行使。
分句明示条件·完整前件与指定办理分支
-/
def check_2c3736ee30c7_46 : Rule :=
  ⟨"《中华人民共和国节约能源法》等法律、法规和本条例规定由发展改革部门行使的行政处罚权，已设立节能监察机构的", "由发展改革部门委托节能监察机构行使", .assignment⟩
theorem rule_2c3736ee30c7_46 (e : Evidence) :
    applyRule check_2c3736ee30c7_46 e = result check_2c3736ee30c7_46.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_2c3736ee30c7_46.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_2c3736ee30c7_46.response = .yes :=
  triggered_iff check_2c3736ee30c7_46 e
example : tests check_2c3736ee30c7_46 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283d7f717cfb
原文节选
第四十七条（节选）　当事人对行政处罚决定不服的，可依法申请行政复议或者提起诉讼。
分句明示条件·完整前件与可选分支
-/
def check_12406aee531a_47 : Rule :=
  ⟨"当事人对行政处罚决定不服的", "可依法申请行政复议或者提起诉讼", .option⟩
theorem rule_12406aee531a_47 (e : Evidence) :
    applyRule check_12406aee531a_47 e = result check_12406aee531a_47.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_12406aee531a_47.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_12406aee531a_47.response = .yes :=
  triggered_iff check_12406aee531a_47 e
example : tests check_12406aee531a_47 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df35d91e10
原文节选
第三十三条（节选）　确因需要在禁止或者限制通行的路段行驶的，应当到公安机关交通管理部门办理通行证件，并按照公安机关交通管理部门指定的时间、路线行驶。
分句明示条件·完整前件与应办分支
-/
def check_3964195a0ce9_33 : Rule :=
  ⟨"确因需要在禁止或者限制通行的路段行驶的", "应当到公安机关交通管理部门办理通行证件，并按照公安机关交通管理部门指定的时间、路线行驶", .duty⟩
theorem rule_3964195a0ce9_33 (e : Evidence) :
    applyRule check_3964195a0ce9_33 e = result check_3964195a0ce9_33.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_3964195a0ce9_33.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_3964195a0ce9_33.response = .yes :=
  triggered_iff check_3964195a0ce9_33 e
example : tests check_3964195a0ce9_33 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省食品小作坊、小经营店和小摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128303b1873c4
原文节选
第五十条（节选）　小作坊、小经营店在一年内两次受到责令停产停业处罚的，其业主及其他直接责任人员五年内不得从事食品生产经营活动。
分句明示条件·完整前件与禁止分支
-/
def check_a3d89c95c867_50 : Rule :=
  ⟨"小作坊、小经营店在一年内两次受到责令停产停业处罚的", "其业主及其他直接责任人员五年内不得从事食品生产经营活动", .ban⟩
theorem rule_a3d89c95c867_50 (e : Evidence) :
    applyRule check_a3d89c95c867_50 e = result check_a3d89c95c867_50.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_a3d89c95c867_50.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_a3d89c95c867_50.response = .yes :=
  triggered_iff check_a3d89c95c867_50 e
example : tests check_a3d89c95c867_50 =
    [.prohibited, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《河南省黄河工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194ddeb137c0359
原文节选
第十七条（节选）　禁止向河道内倾倒工业废渣、城市垃圾和其他废弃物，已倾倒的，由负有监督管理职责的行政管理部门依照有关法律、法规处理。
分句明示条件·完整前件与指定办理分支
-/
def check_c05832e41427_17 : Rule :=
  ⟨"禁止向河道内倾倒工业废渣、城市垃圾和其他废弃物，已倾倒的", "由负有监督管理职责的行政管理部门依照有关法律、法规处理", .assignment⟩
theorem rule_c05832e41427_17 (e : Evidence) :
    applyRule check_c05832e41427_17 e = result check_c05832e41427_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_c05832e41427_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_c05832e41427_17.response = .yes :=
  triggered_iff check_c05832e41427_17 e
example : tests check_c05832e41427_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
