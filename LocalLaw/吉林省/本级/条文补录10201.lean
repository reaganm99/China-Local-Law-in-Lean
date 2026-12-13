import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第三十六条（节选）　违反本条例第十二条规定，截留、挪用、挤占水利建设资金的，水行政主管部门会同有关部门有权制止，责令限期改正，逾期不改正的，追回或停止投资，并视情节轻重，依法追究有关责任者的法律责任。
同版引条前件
-/
def check_0499cfb75e65_36 : Rule :=
  ⟨⟨"0499cfb75e65", 12, 0, 0⟩, "截留、挪用、挤占水利建设资金的，水行政主管部门会同有关部门有权制止，责令限期改正，逾期不改正的，追回或停止投资，并视情节轻重，依法追究有关责任者的法律责任"⟩
theorem rule_0499cfb75e65_36 (e : Evidence) :
    review check_0499cfb75e65_36 e = .triggerMatched ↔
      e.basis = check_0499cfb75e65_36.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0499cfb75e65_36.remainder = .yes :=
  trigger_iff check_0499cfb75e65_36 e
example : tests check_0499cfb75e65_36 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第三十八条（节选）　违反本条例第二十四条规定，未经工程竣工验收，擅自启用农村水利工程的，处以500元至2000元罚款。
同版引条前件
-/
def check_0499cfb75e65_38 : Rule :=
  ⟨⟨"0499cfb75e65", 24, 0, 0⟩, "未经工程竣工验收，擅自启用农村水利工程的，处以500元至2000元罚款"⟩
theorem rule_0499cfb75e65_38 (e : Evidence) :
    review check_0499cfb75e65_38 e = .triggerMatched ↔
      e.basis = check_0499cfb75e65_38.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0499cfb75e65_38.remainder = .yes :=
  trigger_iff check_0499cfb75e65_38 e
example : tests check_0499cfb75e65_38 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第三十九条（节选）　违反本条例第二十六条规定，受益单位或个人隐瞒受益面积或用水量，未按标准交纳水费的，农村水利工程管理单位或工程经营者有权停止供水，造成损失由用水单位和个人负责。
同版引条前件
-/
def check_0499cfb75e65_39 : Rule :=
  ⟨⟨"0499cfb75e65", 26, 0, 0⟩, "受益单位或个人隐瞒受益面积或用水量，未按标准交纳水费的，农村水利工程管理单位或工程经营者有权停止供水，造成损失由用水单位和个人负责"⟩
theorem rule_0499cfb75e65_39 (e : Evidence) :
    review check_0499cfb75e65_39 e = .triggerMatched ↔
      e.basis = check_0499cfb75e65_39.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0499cfb75e65_39.remainder = .yes :=
  trigger_iff check_0499cfb75e65_39 e
example : tests check_0499cfb75e65_39 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第四十条（节选）　违反本条例第二十九条规定，未经水行政主管部门批准，占用农业灌溉水源、灌排工程设施的，除责令停止违法行为外，并可处以1000元至5000元罚款。
同版引条前件
-/
def check_0499cfb75e65_40 : Rule :=
  ⟨⟨"0499cfb75e65", 29, 0, 0⟩, "未经水行政主管部门批准，占用农业灌溉水源、灌排工程设施的，除责令停止违法行为外，并可处以1000元至5000元罚款"⟩
theorem rule_0499cfb75e65_40 (e : Evidence) :
    review check_0499cfb75e65_40 e = .triggerMatched ↔
      e.basis = check_0499cfb75e65_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0499cfb75e65_40.remainder = .yes :=
  trigger_iff check_0499cfb75e65_40 e
example : tests check_0499cfb75e65_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第四十一条（节选）　违反本条例第三十一条规定，未经核准报废农村水利工程的，除限期补办手续外，并可处以100元至1000元罚款。
同版引条前件
-/
def check_0499cfb75e65_41 : Rule :=
  ⟨⟨"0499cfb75e65", 31, 0, 0⟩, "未经核准报废农村水利工程的，除限期补办手续外，并可处以100元至1000元罚款"⟩
theorem rule_0499cfb75e65_41 (e : Evidence) :
    review check_0499cfb75e65_41 e = .triggerMatched ↔
      e.basis = check_0499cfb75e65_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0499cfb75e65_41.remainder = .yes :=
  trigger_iff check_0499cfb75e65_41 e
example : tests check_0499cfb75e65_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《吉林省农村水利管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128567cb115d1
原文节选
第四十三条（节选）　违反本条例第三十五条规定，向农村水利工程排放污水、污物的，水行政主管部门有权制止，并限期改正，逾期不改的，交由有关部门处罚。
同版引条前件
-/
def check_0499cfb75e65_43 : Rule :=
  ⟨⟨"0499cfb75e65", 35, 0, 0⟩, "向农村水利工程排放污水、污物的，水行政主管部门有权制止，并限期改正，逾期不改的，交由有关部门处罚"⟩
theorem rule_0499cfb75e65_43 (e : Evidence) :
    review check_0499cfb75e65_43 e = .triggerMatched ↔
      e.basis = check_0499cfb75e65_43.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_0499cfb75e65_43.remainder = .yes :=
  trigger_iff check_0499cfb75e65_43 e
example : tests check_0499cfb75e65_43 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《吉林省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f27d903254
原文节选
第五十二条（节选）　违反本条例第三十四条第二款规定，学前教育机构场所、设施存在安全隐患或者教具、玩具和用具不符合安全、卫生要求的，由县级教育主管部门会同相关部门依法处罚。
同版引款前件
-/
def check_fa9cb7ce2361_52 : Rule :=
  ⟨⟨"fa9cb7ce2361", 34, 2, 0⟩, "学前教育机构场所、设施存在安全隐患或者教具、玩具和用具不符合安全、卫生要求的，由县级教育主管部门会同相关部门依法处罚"⟩
theorem rule_fa9cb7ce2361_52 (e : Evidence) :
    review check_fa9cb7ce2361_52 e = .triggerMatched ↔
      e.basis = check_fa9cb7ce2361_52.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_fa9cb7ce2361_52.remainder = .yes :=
  trigger_iff check_fa9cb7ce2361_52 e
example : tests check_fa9cb7ce2361_52 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《吉林省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f93901860191a5683f06
原文节选
第四十条（节选）　违反本条例第二十二条规定，中断通航条件的，由建设单位或者个人赔偿损失，并在规定的期限内负责恢复通航。
同版引条前件
-/
def check_b768892dad70_40 : Rule :=
  ⟨⟨"b768892dad70", 22, 0, 0⟩, "中断通航条件的，由建设单位或者个人赔偿损失，并在规定的期限内负责恢复通航"⟩
theorem rule_b768892dad70_40 (e : Evidence) :
    review check_b768892dad70_40 e = .triggerMatched ↔
      e.basis = check_b768892dad70_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_b768892dad70_40.remainder = .yes :=
  trigger_iff check_b768892dad70_40 e
example : tests check_b768892dad70_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《吉林省节约能源条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612887af183f06
原文节选
第五十五条（节选）　违反本条例第四十九条规定，不按照国家规定配备和使用合格能源计量器具或者不按规定方法计算、统计能源计量数据的，瞒报、伪造、篡改能源统计资料或者编造虚假能源统计数据的，由统计、计量部门依照统计和计量有关法律、法规的规定处罚。
同版引条前件
-/
def check_208942c30fe6_55 : Rule :=
  ⟨⟨"208942c30fe6", 49, 0, 0⟩, "不按照国家规定配备和使用合格能源计量器具或者不按规定方法计算、统计能源计量数据的，瞒报、伪造、篡改能源统计资料或者编造虚假能源统计数据的，由统计、计量部门依照统计和计量有关法律、法规的规定处罚"⟩
theorem rule_208942c30fe6_55 (e : Evidence) :
    review check_208942c30fe6_55 e = .triggerMatched ↔
      e.basis = check_208942c30fe6_55.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_208942c30fe6_55.remainder = .yes :=
  trigger_iff check_208942c30fe6_55 e
example : tests check_208942c30fe6_55 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《吉林省贸易计量监督条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186019210313f13
原文节选
第二十四条（节选）　违反本条例第七条规定的，责令改正，处每台（件）二百元罚款，罚款总额不得超过五万元。
同版引条前件
-/
def check_b7724ec948d2_24 : Rule :=
  ⟨⟨"b7724ec948d2", 7, 0, 0⟩, "责令改正，处每台（件）二百元罚款，罚款总额不得超过五万元"⟩
theorem rule_b7724ec948d2_24 (e : Evidence) :
    review check_b7724ec948d2_24 e = .triggerMatched ↔
      e.basis = check_b7724ec948d2_24.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_b7724ec948d2_24.remainder = .yes :=
  trigger_iff check_b7724ec948d2_24 e
example : tests check_b7724ec948d2_24 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《吉林省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b6dfb7fde1ef8
原文节选
第三十条（节选）　违反本条例第二十五条规定，在边境前沿地带通过声音、光照、展示标示物、投掷或者传递物品、擅自处理漂流物或者空飘物等方式从事危害国家安全或者影响我国与邻国友好关系的活动的，依照《中华人民共和国陆地国界法》有关规定进行处罚。
同版引条前件
-/
def check_002ece5ef011_30 : Rule :=
  ⟨⟨"002ece5ef011", 25, 0, 0⟩, "在边境前沿地带通过声音、光照、展示标示物、投掷或者传递物品、擅自处理漂流物或者空飘物等方式从事危害国家安全或者影响我国与邻国友好关系的活动的，依照《中华人民共和国陆地国界法》有关规定进行处罚"⟩
theorem rule_002ece5ef011_30 (e : Evidence) :
    review check_002ece5ef011_30 e = .triggerMatched ↔
      e.basis = check_002ece5ef011_30.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_002ece5ef011_30.remainder = .yes :=
  trigger_iff check_002ece5ef011_30 e
example : tests check_002ece5ef011_30 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《吉林省高速公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f9390186018e2ea93e8f
原文节选
第四十条（节选）　违反本条例第九条规定，高速公路养护工程项目未经验收或者经验收不合格即投入使用的，由省人民政府交通运输主管部门责令停止使用。
同版引条前件
-/
def check_b7611b55c640_40 : Rule :=
  ⟨⟨"b7611b55c640", 9, 0, 0⟩, "高速公路养护工程项目未经验收或者经验收不合格即投入使用的，由省人民政府交通运输主管部门责令停止使用"⟩
theorem rule_b7611b55c640_40 (e : Evidence) :
    review check_b7611b55c640_40 e = .triggerMatched ↔
      e.basis = check_b7611b55c640_40.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_b7611b55c640_40.remainder = .yes :=
  trigger_iff check_b7611b55c640_40 e
example : tests check_b7611b55c640_40 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
