import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第四十条（节选）　违反本办法第十六条第二款规定的，依照《中华人民共和国生态环境法典》等法律的规定处理。
同版引款前件
-/
def check_86573cdf3649_40 : Rule :=
  ⟨⟨"86573cdf3649", 16, 2, 0⟩, "依照《中华人民共和国生态环境法典》等法律的规定处理"⟩
theorem rule_86573cdf3649_40 (e : Evidence) :
    review check_86573cdf3649_40 e = .triggerMatched ↔
      e.basis = check_86573cdf3649_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_86573cdf3649_40.remainder = .yes :=
  trigger_iff check_86573cdf3649_40 e
example : tests check_86573cdf3649_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《四川省《中华人民共和国矿山安全法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823e89d6610
原文节选
第二十七条（节选）　违反本办法第八条规定，未依法取得矿长安全资格证担任矿长的，依照《中华人民共和国矿山安全法》第四十一条规定处理。
同版引条前件
-/
def check_c96271d04ce1_27 : Rule :=
  ⟨⟨"c96271d04ce1", 8, 0, 0⟩, "未依法取得矿长安全资格证担任矿长的，依照《中华人民共和国矿山安全法》第四十一条规定处理"⟩
theorem rule_c96271d04ce1_27 (e : Evidence) :
    review check_c96271d04ce1_27 e = .triggerMatched ↔
      e.basis = check_c96271d04ce1_27.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_c96271d04ce1_27.remainder = .yes :=
  trigger_iff check_c96271d04ce1_27 e
example : tests check_c96271d04ce1_27 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第二十七条（节选）　违反本实施办法第七条第三款规定的，城市人民政府应当责令停止违法行为，限期恢复原状或采取其他补救措施。
同版引款前件
-/
def check_45377f78dd0a_27 : Rule :=
  ⟨⟨"45377f78dd0a", 7, 3, 0⟩, "城市人民政府应当责令停止违法行为，限期恢复原状或采取其他补救措施"⟩
theorem rule_45377f78dd0a_27 (e : Evidence) :
    review check_45377f78dd0a_27 e = .triggerMatched ↔
      e.basis = check_45377f78dd0a_27.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_45377f78dd0a_27.remainder = .yes :=
  trigger_iff check_45377f78dd0a_27 e
example : tests check_45377f78dd0a_27 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第四十三条（节选）　违反本条例第三十二条规定的，由相关行政主管部门依照自然保护地管理、土地管理、规划管理、矿产资源管理等相关法律法规规定从重处罚。
同版引条前件
-/
def check_bd567fc22f64_43 : Rule :=
  ⟨⟨"bd567fc22f64", 32, 0, 0⟩, "由相关行政主管部门依照自然保护地管理、土地管理、规划管理、矿产资源管理等相关法律法规规定从重处罚"⟩
theorem rule_bd567fc22f64_43 (e : Evidence) :
    review check_bd567fc22f64_43 e = .triggerMatched ↔
      e.basis = check_bd567fc22f64_43.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_bd567fc22f64_43.remainder = .yes :=
  trigger_iff check_bd567fc22f64_43 e
example : tests check_bd567fc22f64_43 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《四川省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873476b313f
原文节选
第四十条（节选）　违反本条例第二十九条规定，侵占公共体育设施用地或者改变其用途的，由县级以上人民政府国土资源、城乡规划建设行政主管部门依法处理。
同版引条前件
-/
def check_b9927828a38e_40 : Rule :=
  ⟨⟨"b9927828a38e", 29, 0, 0⟩, "侵占公共体育设施用地或者改变其用途的，由县级以上人民政府国土资源、城乡规划建设行政主管部门依法处理"⟩
theorem rule_b9927828a38e_40 (e : Evidence) :
    review check_b9927828a38e_40 e = .triggerMatched ↔
      e.basis = check_b9927828a38e_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_b9927828a38e_40.remainder = .yes :=
  trigger_iff check_b9927828a38e_40 e
example : tests check_b9927828a38e_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第六十三条（节选）　违反本条例第十五条规定，新建、改建、扩建居民住宅区，未按照规定建设配套公共文化设施的，由有关主管部门依据各自职责依法处理。
同版引条前件
-/
def check_82476df2b9e5_63 : Rule :=
  ⟨⟨"82476df2b9e5", 15, 0, 0⟩, "新建、改建、扩建居民住宅区，未按照规定建设配套公共文化设施的，由有关主管部门依据各自职责依法处理"⟩
theorem rule_82476df2b9e5_63 (e : Evidence) :
    review check_82476df2b9e5_63 e = .triggerMatched ↔
      e.basis = check_82476df2b9e5_63.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_82476df2b9e5_63.remainder = .yes :=
  trigger_iff check_82476df2b9e5_63 e
example : tests check_82476df2b9e5_63 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第七十五条（节选）　违反本条例第六十四条规定，未按照国家有关规定设立并以养老机构名义开展活动的，由民政、市场监管等部门依法查处。
同版引条前件
-/
def check_45cf83735c66_75 : Rule :=
  ⟨⟨"45cf83735c66", 64, 0, 0⟩, "未按照国家有关规定设立并以养老机构名义开展活动的，由民政、市场监管等部门依法查处"⟩
theorem rule_45cf83735c66_75 (e : Evidence) :
    review check_45cf83735c66_75 e = .triggerMatched ↔
      e.basis = check_45cf83735c66_75.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_45cf83735c66_75.remainder = .yes :=
  trigger_iff check_45cf83735c66_75 e
example : tests check_45cf83735c66_75 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第三十九条（节选）　违反本条例第三十四条的规定，非法出售、收购废旧机电提灌设备及其主要零配件的，由县级以上人民政府农业机械主管部门没收实物和违法所得，可并处相当于实物价值2至5倍的罚款。
同版引条前件
-/
def check_b6471b7a2ca4_39 : Rule :=
  ⟨⟨"b6471b7a2ca4", 34, 0, 0⟩, "非法出售、收购废旧机电提灌设备及其主要零配件的，由县级以上人民政府农业机械主管部门没收实物和违法所得，可并处相当于实物价值2至5倍的罚款"⟩
theorem rule_b6471b7a2ca4_39 (e : Evidence) :
    review check_b6471b7a2ca4_39 e = .triggerMatched ↔
      e.basis = check_b6471b7a2ca4_39.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_b6471b7a2ca4_39.remainder = .yes :=
  trigger_iff check_b6471b7a2ca4_39 e
example : tests check_b6471b7a2ca4_39 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《四川省国家投资工程建设项目招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128209e736242
原文节选
第四十八条（节选）　违反本条例第三十三条规定，招标人与中标人不按照招标文件和投标文件订立合同的，或者再行订立背离合同实质性内容的其他协议的，责令改正，可并处中标项目金额5‰以上10‰以下的罚款。
同版引条前件
-/
def check_14484e8f536d_48 : Rule :=
  ⟨⟨"14484e8f536d", 33, 0, 0⟩, "招标人与中标人不按照招标文件和投标文件订立合同的，或者再行订立背离合同实质性内容的其他协议的，责令改正，可并处中标项目金额5‰以上10‰以下的罚款"⟩
theorem rule_14484e8f536d_48 (e : Evidence) :
    review check_14484e8f536d_48 e = .triggerMatched ↔
      e.basis = check_14484e8f536d_48.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_14484e8f536d_48.remainder = .yes :=
  trigger_iff check_14484e8f536d_48 e
example : tests check_14484e8f536d_48 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第五十三条（节选）　违反本条例第二十九条规定的，按照《中华人民共和国水法》有关规定处理。
同版引条前件
-/
def check_1ef748246169_53 : Rule :=
  ⟨⟨"1ef748246169", 29, 0, 0⟩, "按照《中华人民共和国水法》有关规定处理"⟩
theorem rule_1ef748246169_53 (e : Evidence) :
    review check_1ef748246169_53 e = .triggerMatched ↔
      e.basis = check_1ef748246169_53.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1ef748246169_53.remainder = .yes :=
  trigger_iff check_1ef748246169_53 e
example : tests check_1ef748246169_53 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《四川省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887dd933f33
原文节选
第六十四条（节选）　违反本条例第十五条规定，对消费者造成精神损害的，经营者应当停止侵害、恢复名誉、消除影响、赔礼道歉，并根据情节依法给予精神损害赔偿。
同版引条前件
-/
def check_4ba3cd5029e6_64 : Rule :=
  ⟨⟨"4ba3cd5029e6", 15, 0, 0⟩, "对消费者造成精神损害的，经营者应当停止侵害、恢复名誉、消除影响、赔礼道歉，并根据情节依法给予精神损害赔偿"⟩
theorem rule_4ba3cd5029e6_64 (e : Evidence) :
    review check_4ba3cd5029e6_64 e = .triggerMatched ↔
      e.basis = check_4ba3cd5029e6_64.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_4ba3cd5029e6_64.remainder = .yes :=
  trigger_iff check_4ba3cd5029e6_64 e
example : tests check_4ba3cd5029e6_64 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《四川省生态环境影响评价条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76ed0773f7
原文节选
第三十四条（节选）　违反本条例第十六条规定，在生态环境影响评价论证和审查中弄虚作假的专家，由生态环境主管部门将其从生态环境影响评价专家库中除名，并予以公告。
同版引条前件
-/
def check_138321ee86d2_34 : Rule :=
  ⟨⟨"138321ee86d2", 16, 0, 0⟩, "在生态环境影响评价论证和审查中弄虚作假的专家，由生态环境主管部门将其从生态环境影响评价专家库中除名，并予以公告"⟩
theorem rule_138321ee86d2_34 (e : Evidence) :
    review check_138321ee86d2_34 e = .triggerMatched ↔
      e.basis = check_138321ee86d2_34.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_138321ee86d2_34.remainder = .yes :=
  trigger_iff check_138321ee86d2_34 e
example : tests check_138321ee86d2_34 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第四十六条（节选）　违反本条例第二十九条的规定，未经同意占用林地、草地和园林绿地的，由有关主管部门责令限期退出、恢复原状，并依法予以处罚。
同版引条前件
-/
def check_1da57659e7a6_46 : Rule :=
  ⟨⟨"1da57659e7a6", 29, 0, 0⟩, "未经同意占用林地、草地和园林绿地的，由有关主管部门责令限期退出、恢复原状，并依法予以处罚"⟩
theorem rule_1da57659e7a6_46 (e : Evidence) :
    review check_1da57659e7a6_46 e = .triggerMatched ↔
      e.basis = check_1da57659e7a6_46.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_1da57659e7a6_46.remainder = .yes :=
  trigger_iff check_1da57659e7a6_46 e
example : tests check_1da57659e7a6_46 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第三十三条（节选）　违反本条例第二十条的规定，允许无证的蚕种入库或者对无证单位发放蚕种的，封存或者销毁无证的蚕种，没收违法发放的蚕种和违法所得，并处相当于违法所得三至六倍的罚款。
同版引条前件
-/
def check_d25c6b33b03c_33 : Rule :=
  ⟨⟨"d25c6b33b03c", 20, 0, 0⟩, "允许无证的蚕种入库或者对无证单位发放蚕种的，封存或者销毁无证的蚕种，没收违法发放的蚕种和违法所得，并处相当于违法所得三至六倍的罚款"⟩
theorem rule_d25c6b33b03c_33 (e : Evidence) :
    review check_d25c6b33b03c_33 e = .triggerMatched ↔
      e.basis = check_d25c6b33b03c_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_d25c6b33b03c_33.remainder = .yes :=
  trigger_iff check_d25c6b33b03c_33 e
example : tests check_d25c6b33b03c_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第五十四条（节选）　违反本条例第三十条规定，高速公路经营者在入口放行违法超限车辆驶入高速公路的，由高速公路管理机构没收放行车辆的全部通行费，并按照放行车辆数每辆处以二千元罚款。
同版引条前件
-/
def check_e5669cdbddaf_54 : Rule :=
  ⟨⟨"e5669cdbddaf", 30, 0, 0⟩, "高速公路经营者在入口放行违法超限车辆驶入高速公路的，由高速公路管理机构没收放行车辆的全部通行费，并按照放行车辆数每辆处以二千元罚款"⟩
theorem rule_e5669cdbddaf_54 (e : Evidence) :
    review check_e5669cdbddaf_54 e = .triggerMatched ↔
      e.basis = check_e5669cdbddaf_54.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e5669cdbddaf_54.remainder = .yes :=
  trigger_iff check_e5669cdbddaf_54 e
example : tests check_e5669cdbddaf_54 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
