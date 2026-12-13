import LocalLaw.OptionRoutes

/- 只讨论“可以”给出的选项。主体、适用条件、例外和必要的前置同意均须另行核实。
区分未选用、选择尚待核实、已经选用但缺少办理记录。暂缓表决不等于否决，委托和会同分别核对。
未选用不代表违反义务，也不评价其他途径是否合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OptionRoutes
open LocalLaw.Conditional (Fact)

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第三十七条（节选）　民营资本和外国资本可以依照法律、行政法规和国家政策在自贸试验区内设立法人金融机构总部、专门机构和分支机构。
可选行为记录
-/
def check_ad3144615eaa_37 : Rule :=
  ⟨"民营资本和外国资本", "依照法律、行政法规和国家政策在自贸试验区内设立法人金融机构总部、专门机构和分支机构", .ordinary⟩
theorem rule_ad3144615eaa_37 (e : Evidence) :
    (review check_ad3144615eaa_37 e = success check_ad3144615eaa_37.mode ↔
      e.scope check_ad3144615eaa_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ad3144615eaa_37 e = .yes ∧ e.actionRecord check_ad3144615eaa_37.action = .yes) ∧
    (review check_ad3144615eaa_37 e = .unused ↔
      e.scope check_ad3144615eaa_37.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ad3144615eaa_37 e, unused_iff check_ad3144615eaa_37 e⟩
example : tests check_ad3144615eaa_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第二十六条（节选）　高等学校、科研机构、专业技术推广机构等事业单位专业技术人员开展创新创业活动，离岗在本省行政区域内创办中小企业的，或者到小型微型企业提供技术支持任职的，经批准可以在规定期限内保留人事关系。
可选行为记录
-/
def check_34ba5e16deec_26 : Rule :=
  ⟨"高等学校、科研机构、专业技术推广机构等事业单位专业技术人员开展创新创业活动，离岗在本省行政区域内创办中小企业的，或者到小型微型企业提供技术支持任职的，经批准", "在规定期限内保留人事关系", .ordinary⟩
theorem rule_34ba5e16deec_26 (e : Evidence) :
    (review check_34ba5e16deec_26 e = success check_34ba5e16deec_26.mode ↔
      e.scope check_34ba5e16deec_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_34ba5e16deec_26 e = .yes ∧ e.actionRecord check_34ba5e16deec_26.action = .yes) ∧
    (review check_34ba5e16deec_26 e = .unused ↔
      e.scope check_34ba5e16deec_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_34ba5e16deec_26 e, unused_iff check_34ba5e16deec_26 e⟩
example : tests check_34ba5e16deec_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd8a122c4f8d
原文节选
第二十一条（节选）　驻在乡、民族乡、镇的设区的市、自治州以上人民政府所属的企业、事业单位的选民，可以只参加县级人民代表大会代表的选举，不参加所在乡级的人民代表大会代表的选举。
可选行为记录
-/
def check_9dd5f7b353fc_21 : Rule :=
  ⟨"驻在乡、民族乡、镇的设区的市、自治州以上人民政府所属的企业、事业单位的选民，", "只参加县级人民代表大会代表的选举，不参加所在乡级的人民代表大会代表的选举", .ordinary⟩
theorem rule_9dd5f7b353fc_21 (e : Evidence) :
    (review check_9dd5f7b353fc_21 e = success check_9dd5f7b353fc_21.mode ↔
      e.scope check_9dd5f7b353fc_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9dd5f7b353fc_21 e = .yes ∧ e.actionRecord check_9dd5f7b353fc_21.action = .yes) ∧
    (review check_9dd5f7b353fc_21 e = .unused ↔
      e.scope check_9dd5f7b353fc_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9dd5f7b353fc_21 e, unused_iff check_9dd5f7b353fc_21 e⟩
example : tests check_9dd5f7b353fc_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省《中华人民共和国台湾同胞投资保护法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da1401837c7dbecf5641
原文节选
第十八条（节选）　台湾同胞投资者依法投资、经营获得的利润、股息、红利、租金、清算后的资金及其他合法收益，可以依法汇回台湾或者汇往境外。
可选行为记录
-/
def check_831bb188b522_18 : Rule :=
  ⟨"台湾同胞投资者依法投资、经营获得的利润、股息、红利、租金、清算后的资金及其他合法收益，", "依法汇回台湾或者汇往境外", .ordinary⟩
theorem rule_831bb188b522_18 (e : Evidence) :
    (review check_831bb188b522_18 e = success check_831bb188b522_18.mode ↔
      e.scope check_831bb188b522_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_831bb188b522_18 e = .yes ∧ e.actionRecord check_831bb188b522_18.action = .yes) ∧
    (review check_831bb188b522_18 e = .unused ↔
      e.scope check_831bb188b522_18.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_831bb188b522_18 e, unused_iff check_831bb188b522_18 e⟩
example : tests check_831bb188b522_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省《中华人民共和国各级人民代表大会常务委员会监督法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a78ddc9901ec
原文节选
第六十八条（节选）　专题询问可以结合审议专项工作报告、执法检查报告或者其他报告进行。
可选行为记录
-/
def check_c8f68368cb0a_68 : Rule :=
  ⟨"专题询问", "结合审议专项工作报告、执法检查报告或者其他报告进行", .ordinary⟩
theorem rule_c8f68368cb0a_68 (e : Evidence) :
    (review check_c8f68368cb0a_68 e = success check_c8f68368cb0a_68.mode ↔
      e.scope check_c8f68368cb0a_68.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_c8f68368cb0a_68 e = .yes ∧ e.actionRecord check_c8f68368cb0a_68.action = .yes) ∧
    (review check_c8f68368cb0a_68 e = .unused ↔
      e.scope check_c8f68368cb0a_68.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_c8f68368cb0a_68 e, unused_iff check_c8f68368cb0a_68 e⟩
example : tests check_c8f68368cb0a_68 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第十四条（节选）　经居民会议同意，也可以从居民委员会的经济收入中适当补助。
可选行为记录
-/
def check_28a1b24ab163_14 : Rule :=
  ⟨"经居民会议同意，也", "从居民委员会的经济收入中适当补助", .ordinary⟩
theorem rule_28a1b24ab163_14 (e : Evidence) :
    (review check_28a1b24ab163_14 e = success check_28a1b24ab163_14.mode ↔
      e.scope check_28a1b24ab163_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_28a1b24ab163_14 e = .yes ∧ e.actionRecord check_28a1b24ab163_14.action = .yes) ∧
    (review check_28a1b24ab163_14 e = .unused ↔
      e.scope check_28a1b24ab163_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_28a1b24ab163_14 e, unused_iff check_28a1b24ab163_14 e⟩
example : tests check_28a1b24ab163_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第二十二条（节选）　如果提名的候选人数和应选人数相等，也可以实行等额选举。
可选行为记录
-/
def check_28a1b24ab163_22 : Rule :=
  ⟨"如果提名的候选人数和应选人数相等，也", "实行等额选举", .ordinary⟩
theorem rule_28a1b24ab163_22 (e : Evidence) :
    (review check_28a1b24ab163_22 e = success check_28a1b24ab163_22.mode ↔
      e.scope check_28a1b24ab163_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_28a1b24ab163_22 e = .yes ∧ e.actionRecord check_28a1b24ab163_22.action = .yes) ∧
    (review check_28a1b24ab163_22 e = .unused ↔
      e.scope check_28a1b24ab163_22.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_28a1b24ab163_22 e, unused_iff check_28a1b24ab163_22 e⟩
example : tests check_28a1b24ab163_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第二十六条（节选）　居民小组长由居民小组会议推选，每届任期五年，可以连选连任。
可选行为记录
-/
def check_28a1b24ab163_26 : Rule :=
  ⟨"居民小组长由居民小组会议推选，每届任期五年，", "连选连任", .ordinary⟩
theorem rule_28a1b24ab163_26 (e : Evidence) :
    (review check_28a1b24ab163_26 e = success check_28a1b24ab163_26.mode ↔
      e.scope check_28a1b24ab163_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_28a1b24ab163_26 e = .yes ∧ e.actionRecord check_28a1b24ab163_26.action = .yes) ∧
    (review check_28a1b24ab163_26 e = .unused ↔
      e.scope check_28a1b24ab163_26.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_28a1b24ab163_26 e, unused_iff check_28a1b24ab163_26 e⟩
example : tests check_28a1b24ab163_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第三十一条（节选）　居民委员会根据需要可以召集各居民小组的部分居民商议居民依法自治的有关事项。
可选行为记录
-/
def check_28a1b24ab163_31 : Rule :=
  ⟨"居民委员会根据需要", "召集各居民小组的部分居民商议居民依法自治的有关事项", .ordinary⟩
theorem rule_28a1b24ab163_31 (e : Evidence) :
    (review check_28a1b24ab163_31 e = success check_28a1b24ab163_31.mode ↔
      e.scope check_28a1b24ab163_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_28a1b24ab163_31 e = .yes ∧ e.actionRecord check_28a1b24ab163_31.action = .yes) ∧
    (review check_28a1b24ab163_31 e = .unused ↔
      e.scope check_28a1b24ab163_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_28a1b24ab163_31 e, unused_iff check_28a1b24ab163_31 e⟩
example : tests check_28a1b24ab163_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省《中华人民共和国教师法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288315783bc4
原文节选
第二十四条（节选）　有条件的地区也可以对其他从事教育教学工作男满三十年，女满二十五年的退休教师在其原退休金的基础上给予补贴。
可选行为记录
-/
def check_76e25cb8a3bc_24 : Rule :=
  ⟨"有条件的地区也", "对其他从事教育教学工作男满三十年，女满二十五年的退休教师在其原退休金的基础上给予补贴", .ordinary⟩
theorem rule_76e25cb8a3bc_24 (e : Evidence) :
    (review check_76e25cb8a3bc_24 e = success check_76e25cb8a3bc_24.mode ↔
      e.scope check_76e25cb8a3bc_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_76e25cb8a3bc_24 e = .yes ∧ e.actionRecord check_76e25cb8a3bc_24.action = .yes) ∧
    (review check_76e25cb8a3bc_24 e = .unused ↔
      e.scope check_76e25cb8a3bc_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_76e25cb8a3bc_24 e, unused_iff check_76e25cb8a3bc_24 e⟩
example : tests check_76e25cb8a3bc_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省《中华人民共和国村民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288cfbca4361
原文节选
第三十一条（节选）　民主评议村民委员会成员工作情况，由村务监督机构主持，召开村民会议或者村民代表会议进行，可以邀请居住在本村的人大代表以及辖区内的单位代表列席。
可选行为记录
-/
def check_e485c6895669_31 : Rule :=
  ⟨"民主评议村民委员会成员工作情况，由村务监督机构主持，召开村民会议或者村民代表会议进行，", "邀请居住在本村的人大代表以及辖区内的单位代表列席", .ordinary⟩
theorem rule_e485c6895669_31 (e : Evidence) :
    (review check_e485c6895669_31 e = success check_e485c6895669_31.mode ↔
      e.scope check_e485c6895669_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_e485c6895669_31 e = .yes ∧ e.actionRecord check_e485c6895669_31.action = .yes) ∧
    (review check_e485c6895669_31 e = .unused ↔
      e.scope check_e485c6895669_31.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_e485c6895669_31 e, unused_iff check_e485c6895669_31 e⟩
example : tests check_e485c6895669_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省乡镇人民代表大会主席团工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f0fa203617
原文节选
第十条（节选）　乡、民族乡、镇人民代表大会主席召集并主持主席团会议，也可以委托副主席或者其他主席团成员召集、主持。
可选委托记录
-/
def check_f551fca05c1d_10 : Rule :=
  ⟨"乡、民族乡、镇人民代表大会主席召集并主持主席团会议，也", "委托副主席或者其他主席团成员召集、主持", .delegate⟩
theorem rule_f551fca05c1d_10 (e : Evidence) :
    (review check_f551fca05c1d_10 e = success check_f551fca05c1d_10.mode ↔
      e.scope check_f551fca05c1d_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f551fca05c1d_10 e = .yes ∧ e.actionRecord check_f551fca05c1d_10.action = .yes) ∧
    (review check_f551fca05c1d_10 e = .unused ↔
      e.scope check_f551fca05c1d_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f551fca05c1d_10 e, unused_iff check_f551fca05c1d_10 e⟩
example : tests check_f551fca05c1d_10 =
    [.delegated, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .delegated, .wrongRoute, .delegated, .pending] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第九条（节选）　临时召集的会议，可以临时通知。
可选行为记录
-/
def check_ccd1be703674_9 : Rule :=
  ⟨"临时召集的会议，", "临时通知", .ordinary⟩
theorem rule_ccd1be703674_9 (e : Evidence) :
    (review check_ccd1be703674_9 e = success check_ccd1be703674_9.mode ↔
      e.scope check_ccd1be703674_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ccd1be703674_9 e = .yes ∧ e.actionRecord check_ccd1be703674_9.action = .yes) ∧
    (review check_ccd1be703674_9 e = .unused ↔
      e.scope check_ccd1be703674_9.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ccd1be703674_9 e, unused_iff check_ccd1be703674_9 e⟩
example : tests check_ccd1be703674_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第三十条（节选）　提议案机关的负责人可以在常务委员会全体会议、联组会议上对议案作补充说明。
可选行为记录
-/
def check_ccd1be703674_30 : Rule :=
  ⟨"提议案机关的负责人", "在常务委员会全体会议、联组会议上对议案作补充说明", .ordinary⟩
theorem rule_ccd1be703674_30 (e : Evidence) :
    (review check_ccd1be703674_30 e = success check_ccd1be703674_30.mode ↔
      e.scope check_ccd1be703674_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ccd1be703674_30 e = .yes ∧ e.actionRecord check_ccd1be703674_30.action = .yes) ∧
    (review check_ccd1be703674_30 e = .unused ↔
      e.scope check_ccd1be703674_30.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ccd1be703674_30 e, unused_iff check_ccd1be703674_30 e⟩
example : tests check_ccd1be703674_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第三十二条（节选）　列入常务委员会会议议程需要作出决议、决定的议案，在审议中发现有重要问题需要进一步研究的，经主任会议提出，常务委员会同意，可以暂不付表决，交有关的专门委员会进一步审议，提出审议报告。
暂缓表决记录
-/
def check_ccd1be703674_32 : Rule :=
  ⟨"列入常务委员会会议议程需要作出决议、决定的议案，在审议中发现有重要问题需要进一步研究的，经主任会议提出，常务委员会同意，", "暂不付表决，交有关的专门委员会进一步审议，提出审议报告", .deferVote⟩
theorem rule_ccd1be703674_32 (e : Evidence) :
    (review check_ccd1be703674_32 e = success check_ccd1be703674_32.mode ↔
      e.scope check_ccd1be703674_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ccd1be703674_32 e = .yes ∧ e.actionRecord check_ccd1be703674_32.action = .yes) ∧
    (review check_ccd1be703674_32 e = .unused ↔
      e.scope check_ccd1be703674_32.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ccd1be703674_32 e, unused_iff check_ccd1be703674_32 e⟩
example : tests check_ccd1be703674_32 =
    [.voteDeferred, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .wrongRoute, .voteDeferred, .voteDeferred, .pending] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第四十一条（节选）　根据常务委员会工作安排或者受主任会议委托，专门委员会可以就有关问题开展调研询问，并提出开展调研询问情况的报告。
可选行为记录
-/
def check_ccd1be703674_41 : Rule :=
  ⟨"根据常务委员会工作安排或者受主任会议委托，专门委员会", "就有关问题开展调研询问，并提出开展调研询问情况的报告", .ordinary⟩
theorem rule_ccd1be703674_41 (e : Evidence) :
    (review check_ccd1be703674_41 e = success check_ccd1be703674_41.mode ↔
      e.scope check_ccd1be703674_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ccd1be703674_41 e = .yes ∧ e.actionRecord check_ccd1be703674_41.action = .yes) ∧
    (review check_ccd1be703674_41 e = .unused ↔
      e.scope check_ccd1be703674_41.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ccd1be703674_41 e, unused_iff check_ccd1be703674_41 e⟩
example : tests check_ccd1be703674_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b1cb0e53e41
原文节选
第四十九条（节选）　任免案逐人表决，也可以根据情况合并表决。
可选行为记录
-/
def check_ccd1be703674_49 : Rule :=
  ⟨"任免案逐人表决，也", "根据情况合并表决", .ordinary⟩
theorem rule_ccd1be703674_49 (e : Evidence) :
    (review check_ccd1be703674_49 e = success check_ccd1be703674_49.mode ↔
      e.scope check_ccd1be703674_49.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_ccd1be703674_49 e = .yes ∧ e.actionRecord check_ccd1be703674_49.action = .yes) ∧
    (review check_ccd1be703674_49 e = .unused ↔
      e.scope check_ccd1be703674_49.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_ccd1be703674_49 e, unused_iff check_ccd1be703674_49 e⟩
example : tests check_ccd1be703674_49 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第十一条（节选）　省人民代表大会常务委员会主任会议根据各代表团提出的意见，可以对主席团和秘书长名单草案、会议议程草案以及会议的其他准备事项提出调整意见，提请预备会议审议。
可选行为记录
-/
def check_9e9f764b8b56_11 : Rule :=
  ⟨"省人民代表大会常务委员会主任会议根据各代表团提出的意见，", "对主席团和秘书长名单草案、会议议程草案以及会议的其他准备事项提出调整意见，提请预备会议审议", .ordinary⟩
theorem rule_9e9f764b8b56_11 (e : Evidence) :
    (review check_9e9f764b8b56_11 e = success check_9e9f764b8b56_11.mode ↔
      e.scope check_9e9f764b8b56_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9e9f764b8b56_11 e = .yes ∧ e.actionRecord check_9e9f764b8b56_11.action = .yes) ∧
    (review check_9e9f764b8b56_11 e = .unused ↔
      e.scope check_9e9f764b8b56_11.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9e9f764b8b56_11 e, unused_iff check_9e9f764b8b56_11 e⟩
example : tests check_9e9f764b8b56_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第五十三条（节选）　省人民代表大会会议期间，一个代表团或者十名以上的代表书面联名，可以书面提出对省人民政府及其所属各工作部门以及省监察委员会、省高级人民法院、省人民检察院的质询案。
可选行为记录
-/
def check_9e9f764b8b56_53 : Rule :=
  ⟨"省人民代表大会会议期间，一个代表团或者十名以上的代表书面联名，", "书面提出对省人民政府及其所属各工作部门以及省监察委员会、省高级人民法院、省人民检察院的质询案", .ordinary⟩
theorem rule_9e9f764b8b56_53 (e : Evidence) :
    (review check_9e9f764b8b56_53 e = success check_9e9f764b8b56_53.mode ↔
      e.scope check_9e9f764b8b56_53.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9e9f764b8b56_53 e = .yes ∧ e.actionRecord check_9e9f764b8b56_53.action = .yes) ∧
    (review check_9e9f764b8b56_53 e = .unused ↔
      e.scope check_9e9f764b8b56_53.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9e9f764b8b56_53 e, unused_iff check_9e9f764b8b56_53 e⟩
example : tests check_9e9f764b8b56_53 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第六十七条（节选）　省人民代表大会举行会议的时候，代表或者代表团推选的代表在大会全体会议上的发言，不超过十五分钟，事先经会议主持人许可，可以延长五分钟。
可选行为记录
-/
def check_9e9f764b8b56_67 : Rule :=
  ⟨"省人民代表大会举行会议的时候，代表或者代表团推选的代表在大会全体会议上的发言，不超过十五分钟，事先经会议主持人许可，", "延长五分钟", .ordinary⟩
theorem rule_9e9f764b8b56_67 (e : Evidence) :
    (review check_9e9f764b8b56_67 e = success check_9e9f764b8b56_67.mode ↔
      e.scope check_9e9f764b8b56_67.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9e9f764b8b56_67 e = .yes ∧ e.actionRecord check_9e9f764b8b56_67.action = .yes) ∧
    (review check_9e9f764b8b56_67 e = .unused ↔
      e.scope check_9e9f764b8b56_67.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9e9f764b8b56_67 e, unused_iff check_9e9f764b8b56_67 e⟩
example : tests check_9e9f764b8b56_67 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181865494e90186588bba8342df
原文节选
第六十八条（节选）　经会议主持人许可，发言时间可以适当延长。
可选行为记录
-/
def check_9e9f764b8b56_68 : Rule :=
  ⟨"经会议主持人许可，发言时间", "适当延长", .ordinary⟩
theorem rule_9e9f764b8b56_68 (e : Evidence) :
    (review check_9e9f764b8b56_68 e = success check_9e9f764b8b56_68.mode ↔
      e.scope check_9e9f764b8b56_68.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9e9f764b8b56_68 e = .yes ∧ e.actionRecord check_9e9f764b8b56_68.action = .yes) ∧
    (review check_9e9f764b8b56_68 e = .unused ↔
      e.scope check_9e9f764b8b56_68.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9e9f764b8b56_68 e, unused_iff check_9e9f764b8b56_68 e⟩
example : tests check_9e9f764b8b56_68 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第七条（节选）　人民调解委员会由委员3至9名组成，设主任1名，必要时可以设副主任。
可选行为记录
-/
def check_93e482a949c5_7 : Rule :=
  ⟨"人民调解委员会由委员3至9名组成，设主任1名，必要时", "设副主任", .ordinary⟩
theorem rule_93e482a949c5_7 (e : Evidence) :
    (review check_93e482a949c5_7 e = success check_93e482a949c5_7.mode ↔
      e.scope check_93e482a949c5_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_93e482a949c5_7 e = .yes ∧ e.actionRecord check_93e482a949c5_7.action = .yes) ∧
    (review check_93e482a949c5_7 e = .unused ↔
      e.scope check_93e482a949c5_7.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_93e482a949c5_7 e, unused_iff check_93e482a949c5_7 e⟩
example : tests check_93e482a949c5_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省人民调解条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74c47dd7060f
原文节选
第二十五条（节选）　人民调解委员会调解矛盾纠纷，可以在固定场所或者便利当事人的其他场所进行。
可选行为记录
-/
def check_93e482a949c5_25 : Rule :=
  ⟨"人民调解委员会调解矛盾纠纷，", "在固定场所或者便利当事人的其他场所进行", .ordinary⟩
theorem rule_93e482a949c5_25 (e : Evidence) :
    (review check_93e482a949c5_25 e = success check_93e482a949c5_25.mode ↔
      e.scope check_93e482a949c5_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_93e482a949c5_25 e = .yes ∧ e.actionRecord check_93e482a949c5_25.action = .yes) ∧
    (review check_93e482a949c5_25 e = .unused ↔
      e.scope check_93e482a949c5_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_93e482a949c5_25 e, unused_iff check_93e482a949c5_25 e⟩
example : tests check_93e482a949c5_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第十二条（节选）　市场准入负面清单以外的领域，各类市场主体均可以依法平等进入。
可选行为记录
-/
def check_09cb5b8524e2_12 : Rule :=
  ⟨"市场准入负面清单以外的领域，各类市场主体均", "依法平等进入", .ordinary⟩
theorem rule_09cb5b8524e2_12 (e : Evidence) :
    (review check_09cb5b8524e2_12 e = success check_09cb5b8524e2_12.mode ↔
      e.scope check_09cb5b8524e2_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_09cb5b8524e2_12 e = .yes ∧ e.actionRecord check_09cb5b8524e2_12.action = .yes) ∧
    (review check_09cb5b8524e2_12 e = .unused ↔
      e.scope check_09cb5b8524e2_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_09cb5b8524e2_12 e, unused_iff check_09cb5b8524e2_12 e⟩
example : tests check_09cb5b8524e2_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第五十条（节选）　对社会投资小型低风险建设项目，建设工程规划许可和施工许可可以合并办理，建设单位一次性获取建设工程规划许可证、工程施工许可证等审批证照。
可选行为记录
-/
def check_09cb5b8524e2_50 : Rule :=
  ⟨"对社会投资小型低风险建设项目，建设工程规划许可和施工许可", "合并办理，建设单位一次性获取建设工程规划许可证、工程施工许可证等审批证照", .ordinary⟩
theorem rule_09cb5b8524e2_50 (e : Evidence) :
    (review check_09cb5b8524e2_50 e = success check_09cb5b8524e2_50.mode ↔
      e.scope check_09cb5b8524e2_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_09cb5b8524e2_50 e = .yes ∧ e.actionRecord check_09cb5b8524e2_50.action = .yes) ∧
    (review check_09cb5b8524e2_50 e = .unused ↔
      e.scope check_09cb5b8524e2_50.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_09cb5b8524e2_50 e, unused_iff check_09cb5b8524e2_50 e⟩
example : tests check_09cb5b8524e2_50 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176929ccc61147e
原文节选
第三十五条（节选）　地方人民政府财政扶持的农业产业和农村基础设施建设项目，可以向符合条件的传统村落倾斜。
可选行为记录
-/
def check_2faf9ab3acd2_35 : Rule :=
  ⟨"地方人民政府财政扶持的农业产业和农村基础设施建设项目，", "向符合条件的传统村落倾斜", .ordinary⟩
theorem rule_2faf9ab3acd2_35 (e : Evidence) :
    (review check_2faf9ab3acd2_35 e = success check_2faf9ab3acd2_35.mode ↔
      e.scope check_2faf9ab3acd2_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_2faf9ab3acd2_35 e = .yes ∧ e.actionRecord check_2faf9ab3acd2_35.action = .yes) ∧
    (review check_2faf9ab3acd2_35 e = .unused ↔
      e.scope check_2faf9ab3acd2_35.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_2faf9ab3acd2_35 e, unused_iff check_2faf9ab3acd2_35 e⟩
example : tests check_2faf9ab3acd2_35 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第十九条（节选）　具有完全民事行为能力的公民，以及与基层供销合作社业务直接相关的组织，能够利用基层供销合作社提供的服务，承认并遵守基层供销合作社章程的，可以申请加入基层供销合作社，履行章程规定的入社手续后成为社员。
可选行为记录
-/
def check_cb02cc99a150_19 : Rule :=
  ⟨"具有完全民事行为能力的公民，以及与基层供销合作社业务直接相关的组织，能够利用基层供销合作社提供的服务，承认并遵守基层供销合作社章程的，", "申请加入基层供销合作社，履行章程规定的入社手续后成为社员", .ordinary⟩
theorem rule_cb02cc99a150_19 (e : Evidence) :
    (review check_cb02cc99a150_19 e = success check_cb02cc99a150_19.mode ↔
      e.scope check_cb02cc99a150_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cb02cc99a150_19 e = .yes ∧ e.actionRecord check_cb02cc99a150_19.action = .yes) ∧
    (review check_cb02cc99a150_19 e = .unused ↔
      e.scope check_cb02cc99a150_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cb02cc99a150_19 e, unused_iff check_cb02cc99a150_19 e⟩
example : tests check_cb02cc99a150_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第三十九条（节选）　供销合作社联合社取得的财政扶持资金，可以依法以股权形式投入本级社有企业和成员社。
可选行为记录
-/
def check_cb02cc99a150_39 : Rule :=
  ⟨"供销合作社联合社取得的财政扶持资金，", "依法以股权形式投入本级社有企业和成员社", .ordinary⟩
theorem rule_cb02cc99a150_39 (e : Evidence) :
    (review check_cb02cc99a150_39 e = success check_cb02cc99a150_39.mode ↔
      e.scope check_cb02cc99a150_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cb02cc99a150_39 e = .yes ∧ e.actionRecord check_cb02cc99a150_39.action = .yes) ∧
    (review check_cb02cc99a150_39 e = .unused ↔
      e.scope check_cb02cc99a150_39.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cb02cc99a150_39 e, unused_iff check_cb02cc99a150_39 e⟩
example : tests check_cb02cc99a150_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第二十五条（节选）　实施国有单位的职务科技成果转化，可以按照混合所有制改革的原则依法确定职务科技成果权属。
可选行为记录
-/
def check_f0cd6d75015f_25 : Rule :=
  ⟨"实施国有单位的职务科技成果转化，", "按照混合所有制改革的原则依法确定职务科技成果权属", .ordinary⟩
theorem rule_f0cd6d75015f_25 (e : Evidence) :
    (review check_f0cd6d75015f_25 e = success check_f0cd6d75015f_25.mode ↔
      e.scope check_f0cd6d75015f_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f0cd6d75015f_25 e = .yes ∧ e.actionRecord check_f0cd6d75015f_25.action = .yes) ∧
    (review check_f0cd6d75015f_25 e = .unused ↔
      e.scope check_f0cd6d75015f_25.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f0cd6d75015f_25 e, unused_iff check_f0cd6d75015f_25 e⟩
example : tests check_f0cd6d75015f_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第七十条（节选）　利用本省财政资金设立的研究开发机构、高等院校以市场委托或者政府采购方式取得的技术开发以及在科技成果转化工作中开展的技术咨询、技术服务、技术培训等技术活动收入，纳入单位财务管理，按照协议约定扣除经费支出后，可以根据本单位规定对完成项目的科技人员给予奖励。
可选行为记录
-/
def check_f0cd6d75015f_70 : Rule :=
  ⟨"利用本省财政资金设立的研究开发机构、高等院校以市场委托或者政府采购方式取得的技术开发以及在科技成果转化工作中开展的技术咨询、技术服务、技术培训等技术活动收入，纳入单位财务管理，按照协议约定扣除经费支出后，", "根据本单位规定对完成项目的科技人员给予奖励", .ordinary⟩
theorem rule_f0cd6d75015f_70 (e : Evidence) :
    (review check_f0cd6d75015f_70 e = success check_f0cd6d75015f_70.mode ↔
      e.scope check_f0cd6d75015f_70.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_f0cd6d75015f_70 e = .yes ∧ e.actionRecord check_f0cd6d75015f_70.action = .yes) ∧
    (review check_f0cd6d75015f_70 e = .unused ↔
      e.scope check_f0cd6d75015f_70.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_f0cd6d75015f_70 e, unused_iff check_f0cd6d75015f_70 e⟩
example : tests check_f0cd6d75015f_70 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第五十八条（节选）　捐赠人单独捐赠或者主要由捐赠人出资建设的公共文化设施，可以由捐赠人提出公共文化设施名称，按程序报县级以上地方人民政府批准。
可选行为记录
-/
def check_82476df2b9e5_58 : Rule :=
  ⟨"捐赠人单独捐赠或者主要由捐赠人出资建设的公共文化设施，", "由捐赠人提出公共文化设施名称，按程序报县级以上地方人民政府批准", .ordinary⟩
theorem rule_82476df2b9e5_58 (e : Evidence) :
    (review check_82476df2b9e5_58 e = success check_82476df2b9e5_58.mode ↔
      e.scope check_82476df2b9e5_58.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_82476df2b9e5_58 e = .yes ∧ e.actionRecord check_82476df2b9e5_58.action = .yes) ∧
    (review check_82476df2b9e5_58 e = .unused ↔
      e.scope check_82476df2b9e5_58.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_82476df2b9e5_58 e, unused_iff check_82476df2b9e5_58 e⟩
example : tests check_82476df2b9e5_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第二十四条（节选）　集体或者个人经营的农村机电提灌站的服务收费，可以在自愿、互利的原则下协商议定。
可选行为记录
-/
def check_b6471b7a2ca4_24 : Rule :=
  ⟨"集体或者个人经营的农村机电提灌站的服务收费，", "在自愿、互利的原则下协商议定", .ordinary⟩
theorem rule_b6471b7a2ca4_24 (e : Evidence) :
    (review check_b6471b7a2ca4_24 e = success check_b6471b7a2ca4_24.mode ↔
      e.scope check_b6471b7a2ca4_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_b6471b7a2ca4_24 e = .yes ∧ e.actionRecord check_b6471b7a2ca4_24.action = .yes) ∧
    (review check_b6471b7a2ca4_24 e = .unused ↔
      e.scope check_b6471b7a2ca4_24.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_b6471b7a2ca4_24 e, unused_iff check_b6471b7a2ca4_24 e⟩
example : tests check_b6471b7a2ca4_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7fb7017bde29d17e2de1
原文节选
第二十一条（节选）　农村集体经济组织的理事会成员、监事会成员由成员大会从本集体经济组织成员中选举产生，每届任期五年，可以连选连任。
可选行为记录
-/
def check_54a20cbc41e7_21 : Rule :=
  ⟨"农村集体经济组织的理事会成员、监事会成员由成员大会从本集体经济组织成员中选举产生，每届任期五年，", "连选连任", .ordinary⟩
theorem rule_54a20cbc41e7_21 (e : Evidence) :
    (review check_54a20cbc41e7_21 e = success check_54a20cbc41e7_21.mode ↔
      e.scope check_54a20cbc41e7_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_54a20cbc41e7_21 e = .yes ∧ e.actionRecord check_54a20cbc41e7_21.action = .yes) ∧
    (review check_54a20cbc41e7_21 e = .unused ↔
      e.scope check_54a20cbc41e7_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_54a20cbc41e7_21 e, unused_iff check_54a20cbc41e7_21 e⟩
example : tests check_54a20cbc41e7_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第十三条（节选）　华侨投资者在本省投资的财产、知识产权、投资收益和其他合法收益，可以依法转让或者继承。
可选行为记录
-/
def check_3b792411e3e0_13 : Rule :=
  ⟨"华侨投资者在本省投资的财产、知识产权、投资收益和其他合法收益，", "依法转让或者继承", .ordinary⟩
theorem rule_3b792411e3e0_13 (e : Evidence) :
    (review check_3b792411e3e0_13 e = success check_3b792411e3e0_13.mode ↔
      e.scope check_3b792411e3e0_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3b792411e3e0_13 e = .yes ∧ e.actionRecord check_3b792411e3e0_13.action = .yes) ∧
    (review check_3b792411e3e0_13 e = .unused ↔
      e.scope check_3b792411e3e0_13.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3b792411e3e0_13 e, unused_iff check_3b792411e3e0_13 e⟩
example : tests check_3b792411e3e0_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第十四条（节选）　华侨投资者在本省投资、经营获得的利润、股息、红利、租金、清算后的资金及其他合法收益，可以依法兑换外汇，汇往境外。
可选行为记录
-/
def check_3b792411e3e0_14 : Rule :=
  ⟨"华侨投资者在本省投资、经营获得的利润、股息、红利、租金、清算后的资金及其他合法收益，", "依法兑换外汇，汇往境外", .ordinary⟩
theorem rule_3b792411e3e0_14 (e : Evidence) :
    (review check_3b792411e3e0_14 e = success check_3b792411e3e0_14.mode ↔
      e.scope check_3b792411e3e0_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3b792411e3e0_14 e = .yes ∧ e.actionRecord check_3b792411e3e0_14.action = .yes) ∧
    (review check_3b792411e3e0_14 e = .unused ↔
      e.scope check_3b792411e3e0_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3b792411e3e0_14 e, unused_iff check_3b792411e3e0_14 e⟩
example : tests check_3b792411e3e0_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd6bc7294e42
原文节选
第十九条（节选）　华侨在境外从事专业技术工作的年限和成果可以作为评定职称的依据。
可选行为记录
-/
def check_3b792411e3e0_19 : Rule :=
  ⟨"华侨在境外从事专业技术工作的年限和成果", "作为评定职称的依据", .ordinary⟩
theorem rule_3b792411e3e0_19 (e : Evidence) :
    (review check_3b792411e3e0_19 e = success check_3b792411e3e0_19.mode ↔
      e.scope check_3b792411e3e0_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_3b792411e3e0_19 e = .yes ∧ e.actionRecord check_3b792411e3e0_19.action = .yes) ∧
    (review check_3b792411e3e0_19 e = .unused ↔
      e.scope check_3b792411e3e0_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_3b792411e3e0_19 e, unused_iff check_3b792411e3e0_19 e⟩
example : tests check_3b792411e3e0_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第十九条（节选）　县人民政府所在地镇以外的其他镇控制性详细规划可以根据实际情况，适当调整或者减少控制要求和指标。
可选行为记录
-/
def check_8797dac80494_19 : Rule :=
  ⟨"县人民政府所在地镇以外的其他镇控制性详细规划", "根据实际情况，适当调整或者减少控制要求和指标", .ordinary⟩
theorem rule_8797dac80494_19 (e : Evidence) :
    (review check_8797dac80494_19 e = success check_8797dac80494_19.mode ↔
      e.scope check_8797dac80494_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_8797dac80494_19 e = .yes ∧ e.actionRecord check_8797dac80494_19.action = .yes) ∧
    (review check_8797dac80494_19 e = .unused ↔
      e.scope check_8797dac80494_19.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_8797dac80494_19 e, unused_iff check_8797dac80494_19 e⟩
example : tests check_8797dac80494_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc8525e6222e
原文节选
第四十二条（节选）　确需在宗教活动场所外举行的集体宗教活动，也可以在县级人民政府宗教事务部门指定的临时地点举行。
可选行为记录
-/
def check_41b71eea06fb_42 : Rule :=
  ⟨"确需在宗教活动场所外举行的集体宗教活动，也", "在县级人民政府宗教事务部门指定的临时地点举行", .ordinary⟩
theorem rule_41b71eea06fb_42 (e : Evidence) :
    (review check_41b71eea06fb_42 e = success check_41b71eea06fb_42.mode ↔
      e.scope check_41b71eea06fb_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_41b71eea06fb_42 e = .yes ∧ e.actionRecord check_41b71eea06fb_42.action = .yes) ∧
    (review check_41b71eea06fb_42 e = .unused ↔
      e.scope check_41b71eea06fb_42.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_41b71eea06fb_42 e, unused_iff check_41b71eea06fb_42 e⟩
example : tests check_41b71eea06fb_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省家庭农场促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2b4f02412e48
原文节选
第十四条（节选）　家庭农场依法投资改良土壤，建设农业生产附属、配套设施，可以通过土地经营权流转合同约定或者双方商定方式获得合理补偿。
可选行为记录
-/
def check_bbe9936eb733_14 : Rule :=
  ⟨"家庭农场依法投资改良土壤，建设农业生产附属、配套设施，", "通过土地经营权流转合同约定或者双方商定方式获得合理补偿", .ordinary⟩
theorem rule_bbe9936eb733_14 (e : Evidence) :
    (review check_bbe9936eb733_14 e = success check_bbe9936eb733_14.mode ↔
      e.scope check_bbe9936eb733_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_bbe9936eb733_14 e = .yes ∧ e.actionRecord check_bbe9936eb733_14.action = .yes) ∧
    (review check_bbe9936eb733_14 e = .unused ↔
      e.scope check_bbe9936eb733_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_bbe9936eb733_14 e, unused_iff check_bbe9936eb733_14 e⟩
example : tests check_bbe9936eb733_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省港口管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612821190562cb
原文节选
第四十四条（节选）　港口岸线依据防洪墙、堤界或者陆地坐标点确定，可以整段或者分段划定。
可选行为记录
-/
def check_23adc7135764_44 : Rule :=
  ⟨"港口岸线依据防洪墙、堤界或者陆地坐标点确定，", "整段或者分段划定", .ordinary⟩
theorem rule_23adc7135764_44 (e : Evidence) :
    (review check_23adc7135764_44 e = success check_23adc7135764_44.mode ↔
      e.scope check_23adc7135764_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_23adc7135764_44 e = .yes ∧ e.actionRecord check_23adc7135764_44.action = .yes) ∧
    (review check_23adc7135764_44 e = .unused ↔
      e.scope check_23adc7135764_44.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_23adc7135764_44 e, unused_iff check_23adc7135764_44 e⟩
example : tests check_23adc7135764_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第二十一条（节选）　生态环境影响登记表可以由建设单位自行填写。
可选行为记录
-/
def check_138321ee86d2_21 : Rule :=
  ⟨"生态环境影响登记表", "由建设单位自行填写", .ordinary⟩
theorem rule_138321ee86d2_21 (e : Evidence) :
    (review check_138321ee86d2_21 e = success check_138321ee86d2_21.mode ↔
      e.scope check_138321ee86d2_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_138321ee86d2_21 e = .yes ∧ e.actionRecord check_138321ee86d2_21.action = .yes) ∧
    (review check_138321ee86d2_21 e = .unused ↔
      e.scope check_138321ee86d2_21.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_138321ee86d2_21 e, unused_iff check_138321ee86d2_21 e⟩
example : tests check_138321ee86d2_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第十四条（节选）　利用财政性资金设立的科学技术计划项目所形成的科技成果，在不损害国家安全、国家利益和重大社会公共利益的前提下，授权项目承担者依法取得相关知识产权，项目承担者可以依法自行投资实施转化、向他人转让、联合他人共同实施转化、许可他人使用或者作价投资等。
可选行为记录
-/
def check_679f42f8e08b_14 : Rule :=
  ⟨"利用财政性资金设立的科学技术计划项目所形成的科技成果，在不损害国家安全、国家利益和重大社会公共利益的前提下，授权项目承担者依法取得相关知识产权，项目承担者", "依法自行投资实施转化、向他人转让、联合他人共同实施转化、许可他人使用或者作价投资等", .ordinary⟩
theorem rule_679f42f8e08b_14 (e : Evidence) :
    (review check_679f42f8e08b_14 e = success check_679f42f8e08b_14.mode ↔
      e.scope check_679f42f8e08b_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_679f42f8e08b_14 e = .yes ∧ e.actionRecord check_679f42f8e08b_14.action = .yes) ∧
    (review check_679f42f8e08b_14 e = .unused ↔
      e.scope check_679f42f8e08b_14.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_679f42f8e08b_14 e, unused_iff check_679f42f8e08b_14 e⟩
example : tests check_679f42f8e08b_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第三十八条（节选）　人民法院、人民检察院、负责知识产权管理的部门处理专业技术性较强的知识产权案件，可以邀请、选聘相关专业技术人员担任技术调查官，提出技术调查意见，为认定技术事实提供参考。
可选行为记录
-/
def check_679f42f8e08b_38 : Rule :=
  ⟨"人民法院、人民检察院、负责知识产权管理的部门处理专业技术性较强的知识产权案件，", "邀请、选聘相关专业技术人员担任技术调查官，提出技术调查意见，为认定技术事实提供参考", .ordinary⟩
theorem rule_679f42f8e08b_38 (e : Evidence) :
    (review check_679f42f8e08b_38 e = success check_679f42f8e08b_38.mode ↔
      e.scope check_679f42f8e08b_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_679f42f8e08b_38 e = .yes ∧ e.actionRecord check_679f42f8e08b_38.action = .yes) ∧
    (review check_679f42f8e08b_38 e = .unused ↔
      e.scope check_679f42f8e08b_38.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_679f42f8e08b_38 e, unused_iff check_679f42f8e08b_38 e⟩
example : tests check_679f42f8e08b_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第二十七条（节选）　非公共信用信息的公开、查询，可以通过依法公开、信用主体主动公开、信用服务机构依法提供或者按照约定的其他方式进行。
可选行为记录
-/
def check_cce8bf4aba01_27 : Rule :=
  ⟨"非公共信用信息的公开、查询，", "通过依法公开、信用主体主动公开、信用服务机构依法提供或者按照约定的其他方式进行", .ordinary⟩
theorem rule_cce8bf4aba01_27 (e : Evidence) :
    (review check_cce8bf4aba01_27 e = success check_cce8bf4aba01_27.mode ↔
      e.scope check_cce8bf4aba01_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cce8bf4aba01_27 e = .yes ∧ e.actionRecord check_cce8bf4aba01_27.action = .yes) ∧
    (review check_cce8bf4aba01_27 e = .unused ↔
      e.scope check_cce8bf4aba01_27.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cce8bf4aba01_27 e, unused_iff check_cce8bf4aba01_27 e⟩
example : tests check_cce8bf4aba01_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第二十八条（节选）　信用主体可以以声明、自主申报、社会承诺等形式，向社会信用信息平台、信用服务机构、行业协会、商会等提供自身社会信用信息，并对提供的社会信用信息的合法性、真实性、准确性、完整性负责。
可选行为记录
-/
def check_cce8bf4aba01_28 : Rule :=
  ⟨"信用主体", "以声明、自主申报、社会承诺等形式，向社会信用信息平台、信用服务机构、行业协会、商会等提供自身社会信用信息，并对提供的社会信用信息的合法性、真实性、准确性、完整性负责", .ordinary⟩
theorem rule_cce8bf4aba01_28 (e : Evidence) :
    (review check_cce8bf4aba01_28 e = success check_cce8bf4aba01_28.mode ↔
      e.scope check_cce8bf4aba01_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_cce8bf4aba01_28 e = .yes ∧ e.actionRecord check_cce8bf4aba01_28.action = .yes) ∧
    (review check_cce8bf4aba01_28 e = .unused ↔
      e.scope check_cce8bf4aba01_28.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_cce8bf4aba01_28 e, unused_iff check_cce8bf4aba01_28 e⟩
example : tests check_cce8bf4aba01_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第二十三条（节选）　国家机关、人民团体以及具有行政管理职能的组织，可以依法通过购买服务等方式，将纠纷化解工作委托给其他依法成立的纠纷化解组织承担。
可选行为记录
-/
def check_626c251a338b_23 : Rule :=
  ⟨"国家机关、人民团体以及具有行政管理职能的组织，", "依法通过购买服务等方式，将纠纷化解工作委托给其他依法成立的纠纷化解组织承担", .ordinary⟩
theorem rule_626c251a338b_23 (e : Evidence) :
    (review check_626c251a338b_23 e = success check_626c251a338b_23.mode ↔
      e.scope check_626c251a338b_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_626c251a338b_23 e = .yes ∧ e.actionRecord check_626c251a338b_23.action = .yes) ∧
    (review check_626c251a338b_23 e = .unused ↔
      e.scope check_626c251a338b_23.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_626c251a338b_23 e, unused_iff check_626c251a338b_23 e⟩
example : tests check_626c251a338b_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第十条（节选）　确有困难的经县级人民政府同意可以配置兼职综合统计人员。
可选行为记录
-/
def check_931a7814ace7_10 : Rule :=
  ⟨"确有困难的经县级人民政府同意", "配置兼职综合统计人员", .ordinary⟩
theorem rule_931a7814ace7_10 (e : Evidence) :
    (review check_931a7814ace7_10 e = success check_931a7814ace7_10.mode ↔
      e.scope check_931a7814ace7_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_931a7814ace7_10 e = .yes ∧ e.actionRecord check_931a7814ace7_10.action = .yes) ∧
    (review check_931a7814ace7_10 e = .unused ↔
      e.scope check_931a7814ace7_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_931a7814ace7_10 e, unused_iff check_931a7814ace7_10 e⟩
example : tests check_931a7814ace7_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省财政收支审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873f14c31e3
原文节选
第十二条（节选）　审计综合报告向本级人民政府和上一级审计机关报送，可以同时向有关部门通报。
可选行为记录
-/
def check_1efee7485f97_12 : Rule :=
  ⟨"审计综合报告向本级人民政府和上一级审计机关报送，", "同时向有关部门通报", .ordinary⟩
theorem rule_1efee7485f97_12 (e : Evidence) :
    (review check_1efee7485f97_12 e = success check_1efee7485f97_12.mode ↔
      e.scope check_1efee7485f97_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_1efee7485f97_12 e = .yes ∧ e.actionRecord check_1efee7485f97_12.action = .yes) ∧
    (review check_1efee7485f97_12 e = .unused ↔
      e.scope check_1efee7485f97_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_1efee7485f97_12 e, unused_iff check_1efee7485f97_12 e⟩
example : tests check_1efee7485f97_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第十二条（节选）　经起讫地共同的上一级道路运输管理机构批准，旅游包车可以在车籍所在地之外开展团队旅游运输服务。
可选行为记录
-/
def check_64d4165d6897_12 : Rule :=
  ⟨"经起讫地共同的上一级道路运输管理机构批准，旅游包车", "在车籍所在地之外开展团队旅游运输服务", .ordinary⟩
theorem rule_64d4165d6897_12 (e : Evidence) :
    (review check_64d4165d6897_12 e = success check_64d4165d6897_12.mode ↔
      e.scope check_64d4165d6897_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_64d4165d6897_12 e = .yes ∧ e.actionRecord check_64d4165d6897_12.action = .yes) ∧
    (review check_64d4165d6897_12 e = .unused ↔
      e.scope check_64d4165d6897_12.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_64d4165d6897_12 e, unused_iff check_64d4165d6897_12 e⟩
example : tests check_64d4165d6897_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第二十九条（节选）　签订集体合同的双方协商组成监督检查委员会，也可以根据需要选择其他形式。
可选行为记录
-/
def check_88b13df21348_29 : Rule :=
  ⟨"签订集体合同的双方协商组成监督检查委员会，也", "根据需要选择其他形式", .ordinary⟩
theorem rule_88b13df21348_29 (e : Evidence) :
    (review check_88b13df21348_29 e = success check_88b13df21348_29.mode ↔
      e.scope check_88b13df21348_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_88b13df21348_29 e = .yes ∧ e.actionRecord check_88b13df21348_29.action = .yes) ∧
    (review check_88b13df21348_29 e = .unused ↔
      e.scope check_88b13df21348_29.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_88b13df21348_29 e, unused_iff check_88b13df21348_29 e⟩
example : tests check_88b13df21348_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第十条（节选）　分散式饮用水水源，可以根据实际需要划定保护区域，并参照集中式饮用水水源保护区的规定进行管理。
可选行为记录
-/
def check_9a7ad601dfb4_10 : Rule :=
  ⟨"分散式饮用水水源，", "根据实际需要划定保护区域，并参照集中式饮用水水源保护区的规定进行管理", .ordinary⟩
theorem rule_9a7ad601dfb4_10 (e : Evidence) :
    (review check_9a7ad601dfb4_10 e = success check_9a7ad601dfb4_10.mode ↔
      e.scope check_9a7ad601dfb4_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .yes ∧
      route check_9a7ad601dfb4_10 e = .yes ∧ e.actionRecord check_9a7ad601dfb4_10.action = .yes) ∧
    (review check_9a7ad601dfb4_10 e = .unused ↔
      e.scope check_9a7ad601dfb4_10.context = .yes ∧ e.linked = .yes ∧ e.selected = .no) :=
  ⟨success_iff check_9a7ad601dfb4_10 e, unused_iff check_9a7ad601dfb4_10 e⟩
example : tests check_9a7ad601dfb4_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .unused, .pending, .chosenNoRecord,
     .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
