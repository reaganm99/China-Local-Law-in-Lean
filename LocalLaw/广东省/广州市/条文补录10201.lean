import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第五十九条（节选）　违反本条例第十五条第二款规定，市人民政府有关行政管理部门对由其上报的知识城建设和发展的事项未及时上报，或者对由管委会上报的有关事项，未提供便利和支持，影响或者延误工作的，由上级行政机关或者监察机关责令改正、通报批评。
同版引款前件
-/
def check_49c462488d24_59 : Rule :=
  ⟨⟨"49c462488d24", 15, 2, 0⟩, "市人民政府有关行政管理部门对由其上报的知识城建设和发展的事项未及时上报，或者对由管委会上报的有关事项，未提供便利和支持，影响或者延误工作的，由上级行政机关或者监察机关责令改正、通报批评"⟩
theorem rule_49c462488d24_59 (e : Evidence) :
    review check_49c462488d24_59 e = .triggerMatched ↔
      e.basis = check_49c462488d24_59.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_49c462488d24_59.remainder = .yes :=
  trigger_iff check_49c462488d24_59 e
example : tests check_49c462488d24_59 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第六十一条（节选）　违反本条例第三十条第（一）项规定，企业在取得企业法人主体资格但未取得经营资格期间开展经营活动的，由工商行政管理部门依据《中华人民共和国公司登记管理条例》等有关法律、法规的规定给予行政处罚。
同版引项前件
-/
def check_49c462488d24_61 : Rule :=
  ⟨⟨"49c462488d24", 30, 0, 1⟩, "企业在取得企业法人主体资格但未取得经营资格期间开展经营活动的，由工商行政管理部门依据《中华人民共和国公司登记管理条例》等有关法律、法规的规定给予行政处罚"⟩
theorem rule_49c462488d24_61 (e : Evidence) :
    review check_49c462488d24_61 e = .triggerMatched ↔
      e.basis = check_49c462488d24_61.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_49c462488d24_61.remainder = .yes :=
  trigger_iff check_49c462488d24_61 e
example : tests check_49c462488d24_61 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文节选
第二十五条（节选）　违反本条例第十二条规定的，由价格行政主管部门依照有关的法律、法规处罚。
同版引条前件
-/
def check_ae28ce52073e_25 : Rule :=
  ⟨⟨"ae28ce52073e", 12, 0, 0⟩, "由价格行政主管部门依照有关的法律、法规处罚"⟩
theorem rule_ae28ce52073e_25 (e : Evidence) :
    review check_ae28ce52073e_25 e = .triggerMatched ↔
      e.basis = check_ae28ce52073e_25.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ae28ce52073e_25.remainder = .yes :=
  trigger_iff check_ae28ce52073e_25 e
example : tests check_ae28ce52073e_25 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文节选
第二十六条（节选）　违反本条例第二十二条规定的，由人事行政管理部门会同有关部门，依照法律、法规的规定处理。
同版引条前件
-/
def check_ae28ce52073e_26 : Rule :=
  ⟨⟨"ae28ce52073e", 22, 0, 0⟩, "由人事行政管理部门会同有关部门，依照法律、法规的规定处理"⟩
theorem rule_ae28ce52073e_26 (e : Evidence) :
    review check_ae28ce52073e_26 e = .triggerMatched ↔
      e.basis = check_ae28ce52073e_26.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ae28ce52073e_26.remainder = .yes :=
  trigger_iff check_ae28ce52073e_26 e
example : tests check_ae28ce52073e_26 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市低空经济发展条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2b73c660ef
原文节选
第三十七条（节选）　违反本条例第三十一条规定，未按照飞行管理有关规定开展低空飞行活动的，由有权部门依照《中华人民共和国民用航空法》、《中华人民共和国飞行基本规则》、《无人驾驶航空器飞行管理暂行条例》等的规定处理。
同版引条前件
-/
def check_565ba11932a5_37 : Rule :=
  ⟨⟨"565ba11932a5", 31, 0, 0⟩, "未按照飞行管理有关规定开展低空飞行活动的，由有权部门依照《中华人民共和国民用航空法》、《中华人民共和国飞行基本规则》、《无人驾驶航空器飞行管理暂行条例》等的规定处理"⟩
theorem rule_565ba11932a5_37 (e : Evidence) :
    review check_565ba11932a5_37 e = .triggerMatched ↔
      e.basis = check_565ba11932a5_37.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_565ba11932a5_37.remainder = .yes :=
  trigger_iff check_565ba11932a5_37 e
example : tests check_565ba11932a5_37 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市供用电条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b500187f9527fd60622
原文节选
第四十三条（节选）　违反本条例第三十三条第一款规定，加价或者变相加价收取电费的，依据《中华人民共和国电力法》予以处理。
同版引款前件
-/
def check_29dd1a75d8ad_43 : Rule :=
  ⟨⟨"29dd1a75d8ad", 33, 1, 0⟩, "加价或者变相加价收取电费的，依据《中华人民共和国电力法》予以处理"⟩
theorem rule_29dd1a75d8ad_43 (e : Evidence) :
    review check_29dd1a75d8ad_43 e = .triggerMatched ↔
      e.basis = check_29dd1a75d8ad_43.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_29dd1a75d8ad_43.remainder = .yes :=
  trigger_iff check_29dd1a75d8ad_43 e
example : tests check_29dd1a75d8ad_43 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市停车场条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde326b555f68
原文节选
第三十四条（节选）　违反本条例第十八条规定，擅自改变公共停车场和专用停车场的使用性质或者使用范围的，由有权查处机关依照《广州市国土空间规划条例》的有关规定予以处罚。
同版引条前件
-/
def check_bf1f06d0e7b9_34 : Rule :=
  ⟨⟨"bf1f06d0e7b9", 18, 0, 0⟩, "擅自改变公共停车场和专用停车场的使用性质或者使用范围的，由有权查处机关依照《广州市国土空间规划条例》的有关规定予以处罚"⟩
theorem rule_bf1f06d0e7b9_34 (e : Evidence) :
    review check_bf1f06d0e7b9_34 e = .triggerMatched ↔
      e.basis = check_bf1f06d0e7b9_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_bf1f06d0e7b9_34.remainder = .yes :=
  trigger_iff check_bf1f06d0e7b9_34 e
example : tests check_bf1f06d0e7b9_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第四十二条（节选）　违反本条例第二十条规定，城乡规划行政管理部门未规划公共体育设施的，由本级人民政府、上级人民政府城乡规划主管部门依据职权责令改正，通报批评。
同版引条前件
-/
def check_f8e710213dd4_42 : Rule :=
  ⟨⟨"f8e710213dd4", 20, 0, 0⟩, "城乡规划行政管理部门未规划公共体育设施的，由本级人民政府、上级人民政府城乡规划主管部门依据职权责令改正，通报批评"⟩
theorem rule_f8e710213dd4_42 (e : Evidence) :
    review check_f8e710213dd4_42 e = .triggerMatched ↔
      e.basis = check_f8e710213dd4_42.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f8e710213dd4_42.remainder = .yes :=
  trigger_iff check_f8e710213dd4_42 e
example : tests check_f8e710213dd4_42 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b972234a7b77
原文节选
第四十六条（节选）　违反本条例第二十九条规定，新建、扩建、改建居民住宅区，未按照规定建设配套体育设施的，由规划行政管理部门依照《中华人民共和国城乡规划法》的有关规定处理。
同版引条前件
-/
def check_f8e710213dd4_46 : Rule :=
  ⟨⟨"f8e710213dd4", 29, 0, 0⟩, "新建、扩建、改建居民住宅区，未按照规定建设配套体育设施的，由规划行政管理部门依照《中华人民共和国城乡规划法》的有关规定处理"⟩
theorem rule_f8e710213dd4_46 (e : Evidence) :
    review check_f8e710213dd4_46 e = .triggerMatched ↔
      e.basis = check_f8e710213dd4_46.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f8e710213dd4_46.remainder = .yes :=
  trigger_iff check_f8e710213dd4_46 e
example : tests check_f8e710213dd4_46 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市公共休闲场地安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce70e73a52ee0
原文节选
第七条（节选）　违反本规定第三条第一款规定，行为人具有公职人员身份的，作出行政处罚的行政管理部门应当将其违法行为通知其所在单位。
同版引款前件
-/
def check_30aecd2efb42_7 : Rule :=
  ⟨⟨"30aecd2efb42", 3, 1, 0⟩, "行为人具有公职人员身份的，作出行政处罚的行政管理部门应当将其违法行为通知其所在单位"⟩
theorem rule_30aecd2efb42_7 (e : Evidence) :
    review check_30aecd2efb42_7 e = .triggerMatched ↔
      e.basis = check_30aecd2efb42_7.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_30aecd2efb42_7.remainder = .yes :=
  trigger_iff check_30aecd2efb42_7 e
example : tests check_30aecd2efb42_7 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第四十六条（节选）　违反本条例第十四条规定，公园建设工程初步设计未按照规定办理审批手续，或者未按照批准的公园建设工程初步设计进行施工的，由园林行政主管部门按照《广州市绿化条例》第五十九条的规定予以处罚。
同版引条前件
-/
def check_7f49e8eb3eca_46 : Rule :=
  ⟨⟨"7f49e8eb3eca", 14, 0, 0⟩, "公园建设工程初步设计未按照规定办理审批手续，或者未按照批准的公园建设工程初步设计进行施工的，由园林行政主管部门按照《广州市绿化条例》第五十九条的规定予以处罚"⟩
theorem rule_7f49e8eb3eca_46 (e : Evidence) :
    review check_7f49e8eb3eca_46 e = .triggerMatched ↔
      e.basis = check_7f49e8eb3eca_46.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7f49e8eb3eca_46.remainder = .yes :=
  trigger_iff check_7f49e8eb3eca_46 e
example : tests check_7f49e8eb3eca_46 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市公园条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b969ff207b2a
原文节选
第五十二条（节选）　违反本条例第二十二条规定，未经批准临时占用公园用地，临时占用公园用地期满后不退出，或者擅自砍伐、迁移、修剪公园树木的，由园林行政主管部门按照《广州市绿化条例》第六十四条和第六十五条的规定予以处罚。
同版引条前件
-/
def check_7f49e8eb3eca_52 : Rule :=
  ⟨⟨"7f49e8eb3eca", 22, 0, 0⟩, "未经批准临时占用公园用地，临时占用公园用地期满后不退出，或者擅自砍伐、迁移、修剪公园树木的，由园林行政主管部门按照《广州市绿化条例》第六十四条和第六十五条的规定予以处罚"⟩
theorem rule_7f49e8eb3eca_52 (e : Evidence) :
    review check_7f49e8eb3eca_52 e = .triggerMatched ↔
      e.basis = check_7f49e8eb3eca_52.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_7f49e8eb3eca_52.remainder = .yes :=
  trigger_iff check_7f49e8eb3eca_52 e
example : tests check_7f49e8eb3eca_52 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第七十一条（节选）　违反本条例第八条第二款规定，市人民政府有关行政管理部门对由其上报的南沙新区建设和发展的事项未优先上报，或者对由南沙新区管理机构上报的有关事项，未提供便利和支持，影响或者延误工作的，由上级行政机关或者有关部门责令改正、通报批评。
同版引款前件
-/
def check_2779f59e98d6_71 : Rule :=
  ⟨⟨"2779f59e98d6", 8, 2, 0⟩, "市人民政府有关行政管理部门对由其上报的南沙新区建设和发展的事项未优先上报，或者对由南沙新区管理机构上报的有关事项，未提供便利和支持，影响或者延误工作的，由上级行政机关或者有关部门责令改正、通报批评"⟩
theorem rule_2779f59e98d6_71 (e : Evidence) :
    review check_2779f59e98d6_71 e = .triggerMatched ↔
      e.basis = check_2779f59e98d6_71.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_2779f59e98d6_71.remainder = .yes :=
  trigger_iff check_2779f59e98d6_71 e
example : tests check_2779f59e98d6_71 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市博物馆规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128270fcd69bf
原文节选
第五十三条（节选）　违反本规定第十二条规定的，依照《中华人民共和国公共文化服务保障法》的有关规定予以处罚。
同版引条前件
-/
def check_a7d4bffbd845_53 : Rule :=
  ⟨⟨"a7d4bffbd845", 12, 0, 0⟩, "依照《中华人民共和国公共文化服务保障法》的有关规定予以处罚"⟩
theorem rule_a7d4bffbd845_53 (e : Evidence) :
    review check_a7d4bffbd845_53 e = .triggerMatched ↔
      e.basis = check_a7d4bffbd845_53.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_a7d4bffbd845_53.remainder = .yes :=
  trigger_iff check_a7d4bffbd845_53 e
example : tests check_a7d4bffbd845_53 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第五十九条（节选）　违反本条例第三十九条第一款规定，未办理建设工程规划许可证或者乡村建设规划许可证修缮历史建筑的，由城市管理综合执法部门、镇人民政府按照违法建设查处的相关规定予以处理。
同版引款前件
-/
def check_f9130055c8cc_59 : Rule :=
  ⟨⟨"f9130055c8cc", 39, 1, 0⟩, "未办理建设工程规划许可证或者乡村建设规划许可证修缮历史建筑的，由城市管理综合执法部门、镇人民政府按照违法建设查处的相关规定予以处理"⟩
theorem rule_f9130055c8cc_59 (e : Evidence) :
    review check_f9130055c8cc_59 e = .triggerMatched ↔
      e.basis = check_f9130055c8cc_59.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f9130055c8cc_59.remainder = .yes :=
  trigger_iff check_f9130055c8cc_59 e
example : tests check_f9130055c8cc_59 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ce70011195ce8
原文节选
第六十四条（节选）　违反本条例第三十五条规定，未经批准，擅自拆除核心保护范围内历史建筑以外的建筑物、构筑物或者其他设施的，由城市管理综合执法部门按照《历史文化名城名镇名村保护条例》的有关规定进行处罚。
同版引条前件
-/
def check_f9130055c8cc_64 : Rule :=
  ⟨⟨"f9130055c8cc", 35, 0, 0⟩, "未经批准，擅自拆除核心保护范围内历史建筑以外的建筑物、构筑物或者其他设施的，由城市管理综合执法部门按照《历史文化名城名镇名村保护条例》的有关规定进行处罚"⟩
theorem rule_f9130055c8cc_64 (e : Evidence) :
    review check_f9130055c8cc_64 e = .triggerMatched ↔
      e.basis = check_f9130055c8cc_64.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f9130055c8cc_64.remainder = .yes :=
  trigger_iff check_f9130055c8cc_64 e
example : tests check_f9130055c8cc_64 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第七十一条（节选）　违反本条例第三十一条第三款规定，单位和个人非法侵占政府储备土地的，土地储备机构应当通知限期交还。
同版引款前件
-/
def check_394abda6a156_71 : Rule :=
  ⟨⟨"394abda6a156", 31, 3, 0⟩, "单位和个人非法侵占政府储备土地的，土地储备机构应当通知限期交还"⟩
theorem rule_394abda6a156_71 (e : Evidence) :
    review check_394abda6a156_71 e = .triggerMatched ↔
      e.basis = check_394abda6a156_71.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_394abda6a156_71.remainder = .yes :=
  trigger_iff check_394abda6a156_71 e
example : tests check_394abda6a156_71 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第二十二条（节选）　违反本规定第八条第一款规定，擅自命名、更名地名或者公开使用未经批准的地名的，由民政部门依照《广东省地名管理条例》的有关规定予以处罚。
同版引款前件
-/
def check_0bddd17f4d7f_22 : Rule :=
  ⟨⟨"0bddd17f4d7f", 8, 1, 0⟩, "擅自命名、更名地名或者公开使用未经批准的地名的，由民政部门依照《广东省地名管理条例》的有关规定予以处罚"⟩
theorem rule_0bddd17f4d7f_22 (e : Evidence) :
    review check_0bddd17f4d7f_22 e = .triggerMatched ↔
      e.basis = check_0bddd17f4d7f_22.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0bddd17f4d7f_22.remainder = .yes :=
  trigger_iff check_0bddd17f4d7f_22 e
example : tests check_0bddd17f4d7f_22 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市地名管理规定》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b82a59f7b0106
原文节选
第二十四条（节选）　违反本规定第十二条规定，在公开使用时不按国家规定书写、拼写地名的，由民政部门依照《广东省地名管理条例》的有关规定予以处罚。
同版引条前件
-/
def check_0bddd17f4d7f_24 : Rule :=
  ⟨⟨"0bddd17f4d7f", 12, 0, 0⟩, "在公开使用时不按国家规定书写、拼写地名的，由民政部门依照《广东省地名管理条例》的有关规定予以处罚"⟩
theorem rule_0bddd17f4d7f_24 (e : Evidence) :
    review check_0bddd17f4d7f_24 e = .triggerMatched ↔
      e.basis = check_0bddd17f4d7f_24.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0bddd17f4d7f_24.remainder = .yes :=
  trigger_iff check_0bddd17f4d7f_24 e
example : tests check_0bddd17f4d7f_24 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第二十二条（节选）　违反本条例第十二条规定，拒绝或者拖延抢救见义勇为负伤人员的，由其所在单位或者上级主管部门对责任人和主管人员给予处分或者依法追究法律责任。
同版引条前件
-/
def check_c3c0c3cf606d_22 : Rule :=
  ⟨⟨"c3c0c3cf606d", 12, 0, 0⟩, "拒绝或者拖延抢救见义勇为负伤人员的，由其所在单位或者上级主管部门对责任人和主管人员给予处分或者依法追究法律责任"⟩
theorem rule_c3c0c3cf606d_22 (e : Evidence) :
    review check_c3c0c3cf606d_22 e = .triggerMatched ↔
      e.basis = check_c3c0c3cf606d_22.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c3c0c3cf606d_22.remainder = .yes :=
  trigger_iff check_c3c0c3cf606d_22 e
example : tests check_c3c0c3cf606d_22 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96b0ad076e6
原文节选
第二十三条（节选）　违反本条例第十七条规定，造成损害后果的，由有关部门对责任人和主管人员给予处分或者依法追究法律责任。
同版引条前件
-/
def check_c3c0c3cf606d_23 : Rule :=
  ⟨⟨"c3c0c3cf606d", 17, 0, 0⟩, "造成损害后果的，由有关部门对责任人和主管人员给予处分或者依法追究法律责任"⟩
theorem rule_c3c0c3cf606d_23 (e : Evidence) :
    review check_c3c0c3cf606d_23 e = .triggerMatched ↔
      e.basis = check_c3c0c3cf606d_23.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c3c0c3cf606d_23.remainder = .yes :=
  trigger_iff check_c3c0c3cf606d_23 e
example : tests check_c3c0c3cf606d_23 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第三十八条（节选）　违反本条例第二十四条第二款规定，非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点，组织、举行宗教活动，接受宗教性的捐赠，设置用于集体宗教活动的宗教设施的，依照有关法律、法规的规定处理。
同版引款前件
-/
def check_e73e734fcea9_38 : Rule :=
  ⟨⟨"e73e734fcea9", 24, 2, 0⟩, "非宗教团体、非宗教院校、非宗教活动场所、非指定的临时活动地点，组织、举行宗教活动，接受宗教性的捐赠，设置用于集体宗教活动的宗教设施的，依照有关法律、法规的规定处理"⟩
theorem rule_e73e734fcea9_38 (e : Evidence) :
    review check_e73e734fcea9_38 e = .triggerMatched ↔
      e.basis = check_e73e734fcea9_38.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e73e734fcea9_38.remainder = .yes :=
  trigger_iff check_e73e734fcea9_38 e
example : tests check_e73e734fcea9_38 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第三十九条（节选）　违反本条例第二十七条规定，擅自开展宗教教育培训，为违法开展的宗教教育培训提供师资、资料、场所、设施、经费和服务等，依照有关法律、法规的规定处理。
同版引条前件
-/
def check_e73e734fcea9_39 : Rule :=
  ⟨⟨"e73e734fcea9", 27, 0, 0⟩, "擅自开展宗教教育培训，为违法开展的宗教教育培训提供师资、资料、场所、设施、经费和服务等，依照有关法律、法规的规定处理"⟩
theorem rule_e73e734fcea9_39 (e : Evidence) :
    review check_e73e734fcea9_39 e = .triggerMatched ↔
      e.basis = check_e73e734fcea9_39.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e73e734fcea9_39.remainder = .yes :=
  trigger_iff check_e73e734fcea9_39 e
example : tests check_e73e734fcea9_39 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市宗教事务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e907dfbc80e33
原文节选
第四十一条（节选）　违反本条例第三十一条第二款规定，宗教团体、宗教院校、宗教活动场所以外的其他组织或者个人以宗教名义开展经营活动的，由市场监督管理等部门会同宗教事务部门依照有关法律、法规的规定处理。
同版引款前件
-/
def check_e73e734fcea9_41 : Rule :=
  ⟨⟨"e73e734fcea9", 31, 2, 0⟩, "宗教团体、宗教院校、宗教活动场所以外的其他组织或者个人以宗教名义开展经营活动的，由市场监督管理等部门会同宗教事务部门依照有关法律、法规的规定处理"⟩
theorem rule_e73e734fcea9_41 (e : Evidence) :
    review check_e73e734fcea9_41 e = .triggerMatched ↔
      e.basis = check_e73e734fcea9_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e73e734fcea9_41.remainder = .yes :=
  trigger_iff check_e73e734fcea9_41 e
example : tests check_e73e734fcea9_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市控制吸烟条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b87dc3df972e5
原文节选
第二十七条（节选）　违反本条例第十九条规定，未在显著位置设置不向未成年人出售烟草制品标志或者向未成年人出售烟草制品的，由市场监督管理部门按照规定予以行政处罚。
同版引条前件
-/
def check_6da637f67460_27 : Rule :=
  ⟨⟨"6da637f67460", 19, 0, 0⟩, "未在显著位置设置不向未成年人出售烟草制品标志或者向未成年人出售烟草制品的，由市场监督管理部门按照规定予以行政处罚"⟩
theorem rule_6da637f67460_27 (e : Evidence) :
    review check_6da637f67460_27 e = .triggerMatched ↔
      e.basis = check_6da637f67460_27.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_6da637f67460_27.remainder = .yes :=
  trigger_iff check_6da637f67460_27 e
example : tests check_6da637f67460_27 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市教育经费投入与管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b96c57a776f6
原文节选
第二十六条（节选）　违反本条例第二十条第二款规定，增加收费项目，或者提高收费标准的，由价格部门依照有关规定处理。
同版引款前件
-/
def check_82e2f0530a7e_26 : Rule :=
  ⟨⟨"82e2f0530a7e", 20, 2, 0⟩, "增加收费项目，或者提高收费标准的，由价格部门依照有关规定处理"⟩
theorem rule_82e2f0530a7e_26 (e : Evidence) :
    review check_82e2f0530a7e_26 e = .triggerMatched ↔
      e.basis = check_82e2f0530a7e_26.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_82e2f0530a7e_26.remainder = .yes :=
  trigger_iff check_82e2f0530a7e_26 e
example : tests check_82e2f0530a7e_26 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市数据条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de326f21619f
原文节选
第四十三条（节选）　违反本条例第十八条规定的，由相关部门按照《中华人民共和国数据安全法》、《中华人民共和国个人信息保护法》、《网络数据安全管理条例》等的规定予以处罚。
同版引条前件
-/
def check_97846c2bffa8_43 : Rule :=
  ⟨⟨"97846c2bffa8", 18, 0, 0⟩, "由相关部门按照《中华人民共和国数据安全法》、《中华人民共和国个人信息保护法》、《网络数据安全管理条例》等的规定予以处罚"⟩
theorem rule_97846c2bffa8_43 (e : Evidence) :
    review check_97846c2bffa8_43 e = .triggerMatched ↔
      e.basis = check_97846c2bffa8_43.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_97846c2bffa8_43.remainder = .yes :=
  trigger_iff check_97846c2bffa8_43 e
example : tests check_97846c2bffa8_43 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第六十二条（节选）　违反本条例第四十七条第二款规定，旅游商店违法给予旅行社或者导游人员回扣的，由相关行政管理部门按照《中华人民共和国反不正当竞争法》的有关规定处理。
同版引款前件
-/
def check_f7b9a5611aae_62 : Rule :=
  ⟨⟨"f7b9a5611aae", 47, 2, 0⟩, "旅游商店违法给予旅行社或者导游人员回扣的，由相关行政管理部门按照《中华人民共和国反不正当竞争法》的有关规定处理"⟩
theorem rule_f7b9a5611aae_62 (e : Evidence) :
    review check_f7b9a5611aae_62 e = .triggerMatched ↔
      e.basis = check_f7b9a5611aae_62.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f7b9a5611aae_62.remainder = .yes :=
  trigger_iff check_f7b9a5611aae_62 e
example : tests check_f7b9a5611aae_62 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第六十四条（节选）　违反本条例第四十九条第三款规定，旅行社向导游人员收取任何形式的出团费用的，由旅游行政主管部门按照《中华人民共和国旅游法》的有关规定进行处罚。
同版引款前件
-/
def check_f7b9a5611aae_64 : Rule :=
  ⟨⟨"f7b9a5611aae", 49, 3, 0⟩, "旅行社向导游人员收取任何形式的出团费用的，由旅游行政主管部门按照《中华人民共和国旅游法》的有关规定进行处罚"⟩
theorem rule_f7b9a5611aae_64 (e : Evidence) :
    review check_f7b9a5611aae_64 e = .triggerMatched ↔
      e.basis = check_f7b9a5611aae_64.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f7b9a5611aae_64.remainder = .yes :=
  trigger_iff check_f7b9a5611aae_64 e
example : tests check_f7b9a5611aae_64 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea66e8017cfec1341b44b6
原文节选
第六十六条（节选）　违反本条例第五十条第二款规定，旅行社不为带团导游人员提供符合公序良俗和人身安全要求的工作、住宿等条件的，由人力资源和社会保障行政管理部门按照有关法律、法规的规定处理。
同版引款前件
-/
def check_f7b9a5611aae_66 : Rule :=
  ⟨⟨"f7b9a5611aae", 50, 2, 0⟩, "旅行社不为带团导游人员提供符合公序良俗和人身安全要求的工作、住宿等条件的，由人力资源和社会保障行政管理部门按照有关法律、法规的规定处理"⟩
theorem rule_f7b9a5611aae_66 (e : Evidence) :
    review check_f7b9a5611aae_66 e = .triggerMatched ↔
      e.basis = check_f7b9a5611aae_66.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f7b9a5611aae_66.remainder = .yes :=
  trigger_iff check_f7b9a5611aae_66 e
example : tests check_f7b9a5611aae_66 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第二十七条（节选）　违反本规定第十五条规定，生产、进口、销售不符合标准的车用燃料的，由工商行政管理等部门依照《中华人民共和国大气污染防治法》《中华人民共和国产品质量法》和《广东省查处生产销售假冒伪劣商品违法行为条例》等有关法律、法规的规定处罚。
同版引条前件
-/
def check_a1515c96c81a_27 : Rule :=
  ⟨⟨"a1515c96c81a", 15, 0, 0⟩, "生产、进口、销售不符合标准的车用燃料的，由工商行政管理等部门依照《中华人民共和国大气污染防治法》《中华人民共和国产品质量法》和《广东省查处生产销售假冒伪劣商品违法行为条例》等有关法律、法规的规定处罚"⟩
theorem rule_a1515c96c81a_27 (e : Evidence) :
    review check_a1515c96c81a_27 e = .triggerMatched ↔
      e.basis = check_a1515c96c81a_27.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_a1515c96c81a_27.remainder = .yes :=
  trigger_iff check_a1515c96c81a_27 e
example : tests check_a1515c96c81a_27 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市机动车排气污染防治规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bd4a203552f6e
原文节选
第二十八条（节选）　违反本规定第十九条第一款规定，未取得资质认定从事机动车排气污染检测的，由质量技术监督等行政管理部门依照《中华人民共和国计量法》等有关法律、法规和规章的规定处罚。
同版引款前件
-/
def check_a1515c96c81a_28 : Rule :=
  ⟨⟨"a1515c96c81a", 19, 1, 0⟩, "未取得资质认定从事机动车排气污染检测的，由质量技术监督等行政管理部门依照《中华人民共和国计量法》等有关法律、法规和规章的规定处罚"⟩
theorem rule_a1515c96c81a_28 (e : Evidence) :
    review check_a1515c96c81a_28 e = .triggerMatched ↔
      e.basis = check_a1515c96c81a_28.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_a1515c96c81a_28.remainder = .yes :=
  trigger_iff check_a1515c96c81a_28 e
example : tests check_a1515c96c81a_28 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市水务管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfc56369590a
原文节选
第五十六条（节选）　违反本条例第二十二条规定，在河道、河涌、湖泊、山塘、水库等水域内进行违法建设活动的，由相关单位依法进行处理。
同版引条前件
-/
def check_ec3525720597_56 : Rule :=
  ⟨⟨"ec3525720597", 22, 0, 0⟩, "在河道、河涌、湖泊、山塘、水库等水域内进行违法建设活动的，由相关单位依法进行处理"⟩
theorem rule_ec3525720597_56 (e : Evidence) :
    review check_ec3525720597_56 e = .triggerMatched ↔
      e.basis = check_ec3525720597_56.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ec3525720597_56.remainder = .yes :=
  trigger_iff check_ec3525720597_56 e
example : tests check_ec3525720597_56 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市水域市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ea1d78854a8
原文节选
第四十三条（节选）　违反本条例第二十条规定，施工现场未采取相应围蔽、围堰等水域市容环境卫生保障措施的，或者工程完工后不及时清理施工现场的，由城市管理行政主管部门依照《中华人民共和国固体废物污染环境防治法》《广东省环境保护条例》等相关法律、法规的规定处理。
同版引条前件
-/
def check_d3b001ac09d2_43 : Rule :=
  ⟨⟨"d3b001ac09d2", 20, 0, 0⟩, "施工现场未采取相应围蔽、围堰等水域市容环境卫生保障措施的，或者工程完工后不及时清理施工现场的，由城市管理行政主管部门依照《中华人民共和国固体废物污染环境防治法》《广东省环境保护条例》等相关法律、法规的规定处理"⟩
theorem rule_d3b001ac09d2_43 (e : Evidence) :
    review check_d3b001ac09d2_43 e = .triggerMatched ↔
      e.basis = check_d3b001ac09d2_43.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_d3b001ac09d2_43.remainder = .yes :=
  trigger_iff check_d3b001ac09d2_43 e
example : tests check_d3b001ac09d2_43 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市流溪河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a3b9a3c710158
原文节选
第六十四条（节选）　违反本条例第五十二条第一款规定，擅自采伐流溪河流域内生态公益林的，依照《中华人民共和国森林法》《中华人民共和国森林法实施条例》的有关规定处罚。
同版引款前件
-/
def check_d74ff28c1361_64 : Rule :=
  ⟨⟨"d74ff28c1361", 52, 1, 0⟩, "擅自采伐流溪河流域内生态公益林的，依照《中华人民共和国森林法》《中华人民共和国森林法实施条例》的有关规定处罚"⟩
theorem rule_d74ff28c1361_64 (e : Evidence) :
    review check_d74ff28c1361_64 e = .triggerMatched ↔
      e.basis = check_d74ff28c1361_64.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_d74ff28c1361_64.remainder = .yes :=
  trigger_iff check_d74ff28c1361_64 e
example : tests check_d74ff28c1361_64 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97839757bae
原文节选
第三十条（节选）　违反本条例第二十一条规定，擅自改变生态公益林林地用途的，依照《中华人民共和国森林法实施条例》第四十三条的规定处罚。
同版引条前件
-/
def check_94541b94951b_30 : Rule :=
  ⟨⟨"94541b94951b", 21, 0, 0⟩, "擅自改变生态公益林林地用途的，依照《中华人民共和国森林法实施条例》第四十三条的规定处罚"⟩
theorem rule_94541b94951b_30 (e : Evidence) :
    review check_94541b94951b_30 e = .triggerMatched ↔
      e.basis = check_94541b94951b_30.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_94541b94951b_30.remainder = .yes :=
  trigger_iff check_94541b94951b_30 e
example : tests check_94541b94951b_30 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第三十七条（节选）　违反本条例第十四条规定，自定项目和超出标准收费的，由物价部门依法处罚。
同版引条前件
-/
def check_03f283a6cda7_37 : Rule :=
  ⟨⟨"03f283a6cda7", 14, 0, 0⟩, "自定项目和超出标准收费的，由物价部门依法处罚"⟩
theorem rule_03f283a6cda7_37 (e : Evidence) :
    review check_03f283a6cda7_37 e = .triggerMatched ↔
      e.basis = check_03f283a6cda7_37.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_03f283a6cda7_37.remainder = .yes :=
  trigger_iff check_03f283a6cda7_37 e
example : tests check_03f283a6cda7_37 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市生猪屠宰和生猪产品流通管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612855713d14d5
原文节选
第四十一条（节选）　违反本条例第二十四条第四款规定，以加工、销售为目的运输非法屠宰厂（场）出厂（场）的生猪产品的，依照《广东省查处生产销售假冒伪劣商品违法行为条例》的有关规定处罚。
同版引款前件
-/
def check_03f283a6cda7_41 : Rule :=
  ⟨⟨"03f283a6cda7", 24, 4, 0⟩, "以加工、销售为目的运输非法屠宰厂（场）出厂（场）的生猪产品的，依照《广东省查处生产销售假冒伪劣商品违法行为条例》的有关规定处罚"⟩
theorem rule_03f283a6cda7_41 (e : Evidence) :
    review check_03f283a6cda7_41 e = .triggerMatched ↔
      e.basis = check_03f283a6cda7_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_03f283a6cda7_41.remainder = .yes :=
  trigger_iff check_03f283a6cda7_41 e
example : tests check_03f283a6cda7_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市社会工作服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa83130165b1cea2151247
原文节选
第四十三条（节选）　违反本条例第七条规定，未经登记，擅自以社会工作服务机构名义开展活动的，依照《民办非企业单位登记管理暂行条例》第二十七条的规定处罚。
同版引条前件
-/
def check_6b7cfa451e48_43 : Rule :=
  ⟨⟨"6b7cfa451e48", 7, 0, 0⟩, "未经登记，擅自以社会工作服务机构名义开展活动的，依照《民办非企业单位登记管理暂行条例》第二十七条的规定处罚"⟩
theorem rule_6b7cfa451e48_43 (e : Evidence) :
    review check_6b7cfa451e48_43 e = .triggerMatched ↔
      e.basis = check_6b7cfa451e48_43.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_6b7cfa451e48_43.remainder = .yes :=
  trigger_iff check_6b7cfa451e48_43 e
example : tests check_6b7cfa451e48_43 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第二十四条（节选）　违反本规定第十条规定，在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，依照《中华人民共和国大气污染防治法》的有关规定处理。
同版引条前件
-/
def check_daa0d0b27457_24 : Rule :=
  ⟨⟨"daa0d0b27457", 10, 0, 0⟩, "在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目的，依照《中华人民共和国大气污染防治法》的有关规定处理"⟩
theorem rule_daa0d0b27457_24 (e : Evidence) :
    review check_daa0d0b27457_24 e = .triggerMatched ↔
      e.basis = check_daa0d0b27457_24.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_daa0d0b27457_24.remainder = .yes :=
  trigger_iff check_daa0d0b27457_24 e
example : tests check_daa0d0b27457_24 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第二十五条（节选）　违反本规定第十五条第一款规定，封堵、改变专用烟道或者向城市地下排水管道排放油烟的，依照《广东省大气污染防治条例》的有关规定处理。
同版引款前件
-/
def check_daa0d0b27457_25 : Rule :=
  ⟨⟨"daa0d0b27457", 15, 1, 0⟩, "封堵、改变专用烟道或者向城市地下排水管道排放油烟的，依照《广东省大气污染防治条例》的有关规定处理"⟩
theorem rule_daa0d0b27457_25 (e : Evidence) :
    review check_daa0d0b27457_25 e = .triggerMatched ↔
      e.basis = check_daa0d0b27457_25.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_daa0d0b27457_25.remainder = .yes :=
  trigger_iff check_daa0d0b27457_25 e
example : tests check_daa0d0b27457_25 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第二十六条（节选）　违反本规定第十七条第一款规定，未按照要求安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，依照《中华人民共和国大气污染防治法》的有关规定处理。
同版引款前件
-/
def check_daa0d0b27457_26 : Rule :=
  ⟨⟨"daa0d0b27457", 17, 1, 0⟩, "未按照要求安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟的，依照《中华人民共和国大气污染防治法》的有关规定处理"⟩
theorem rule_daa0d0b27457_26 (e : Evidence) :
    review check_daa0d0b27457_26 e = .triggerMatched ↔
      e.basis = check_daa0d0b27457_26.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_daa0d0b27457_26.remainder = .yes :=
  trigger_iff check_daa0d0b27457_26 e
example : tests check_daa0d0b27457_26 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第二十七条（节选）　违反本规定第十八条规定，未依法清洗维护专用烟道、油烟净化设施和异味处理设施，或者未依法保存记录材料的，依照《广东省环境保护条例》的有关规定处理。
同版引条前件
-/
def check_daa0d0b27457_27 : Rule :=
  ⟨⟨"daa0d0b27457", 18, 0, 0⟩, "未依法清洗维护专用烟道、油烟净化设施和异味处理设施，或者未依法保存记录材料的，依照《广东省环境保护条例》的有关规定处理"⟩
theorem rule_daa0d0b27457_27 (e : Evidence) :
    review check_daa0d0b27457_27 e = .triggerMatched ↔
      e.basis = check_daa0d0b27457_27.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_daa0d0b27457_27.remainder = .yes :=
  trigger_iff check_daa0d0b27457_27 e
example : tests check_daa0d0b27457_27 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《广州市餐饮场所污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a6ebc83dd7251
原文节选
第二十八条（节选）　违反本规定第十九条第一款规定，餐饮场所未按照规定将污水排入公共污水设施的，依照《广州市排水条例》的有关规定处理。
同版引款前件
-/
def check_daa0d0b27457_28 : Rule :=
  ⟨⟨"daa0d0b27457", 19, 1, 0⟩, "餐饮场所未按照规定将污水排入公共污水设施的，依照《广州市排水条例》的有关规定处理"⟩
theorem rule_daa0d0b27457_28 (e : Evidence) :
    review check_daa0d0b27457_28 e = .triggerMatched ↔
      e.basis = check_daa0d0b27457_28.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_daa0d0b27457_28.remainder = .yes :=
  trigger_iff check_daa0d0b27457_28 e
example : tests check_daa0d0b27457_28 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
