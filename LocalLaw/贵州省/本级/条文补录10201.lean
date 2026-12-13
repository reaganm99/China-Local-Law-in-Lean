import LocalLaw.CitedTriggers

/- 只核对与本法规同一版本的引条前件。所引条款是否适用、是否违反以及其余前提
均以同一事项的外部核验为准，未逐项引用时要求按所指整体提供证据。
后文中的程序与后果不作为既成事实。不能从本模型推定应当处罚或计算处罚金额。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedTriggers
open LocalLaw.Conditional (Fact)

/- 《贵州省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d116da97d165e
原文节选
第三十一条（节选）　违反本条例第二十五条规定的，由县级以上人民政府交通运输行政主管部门依法处罚。
同版引条前件
-/
def check_ab3ae86e2ad9_31 : Rule :=
  ⟨⟨"ab3ae86e2ad9", 25, 0, 0⟩, "由县级以上人民政府交通运输行政主管部门依法处罚"⟩
theorem rule_ab3ae86e2ad9_31 (e : Evidence) :
    review check_ab3ae86e2ad9_31 e = .triggerMatched ↔
      e.basis = check_ab3ae86e2ad9_31.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_ab3ae86e2ad9_31.remainder = .yes :=
  trigger_iff check_ab3ae86e2ad9_31 e
example : tests check_ab3ae86e2ad9_31 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《贵州省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05ad4eae34f53
原文节选
第六十七条（节选）　违反本条例第三十五条规定的，由批准该项目生态环境影响报告书、生态环境影响报告表的生态环境主管部门责令其停止生产或者运行，并按替代吨位数每吨一万元处以罚款。
同版引条前件
-/
def check_af8aece8f9ad_67 : Rule :=
  ⟨⟨"af8aece8f9ad", 35, 0, 0⟩, "由批准该项目生态环境影响报告书、生态环境影响报告表的生态环境主管部门责令其停止生产或者运行，并按替代吨位数每吨一万元处以罚款"⟩
theorem rule_af8aece8f9ad_67 (e : Evidence) :
    review check_af8aece8f9ad_67 e = .triggerMatched ↔
      e.basis = check_af8aece8f9ad_67.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_af8aece8f9ad_67.remainder = .yes :=
  trigger_iff check_af8aece8f9ad_67 e
example : tests check_af8aece8f9ad_67 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《贵州省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701848a7452ef1a74
原文节选
第六十九条（节选）　违反本条例第五十二条规定的，发包人有权终止合同，由此给发包人造成损失的，承包人应当依法承担赔偿责任。
同版引条前件
-/
def check_314e16b7b217_69 : Rule :=
  ⟨⟨"314e16b7b217", 52, 0, 0⟩, "发包人有权终止合同，由此给发包人造成损失的，承包人应当依法承担赔偿责任"⟩
theorem rule_314e16b7b217_69 (e : Evidence) :
    review check_314e16b7b217_69 e = .triggerMatched ↔
      e.basis = check_314e16b7b217_69.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_314e16b7b217_69.remainder = .yes :=
  trigger_iff check_314e16b7b217_69 e
example : tests check_314e16b7b217_69 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第四十七条（节选）　违反本条例第四条第二款规定的，责令限期改正，对单位直接负责的主管人员和其他直接责任人员依法给予处分。
同版引款前件
-/
def check_f3c80488bb5b_47 : Rule :=
  ⟨⟨"f3c80488bb5b", 4, 2, 0⟩, "责令限期改正，对单位直接负责的主管人员和其他直接责任人员依法给予处分"⟩
theorem rule_f3c80488bb5b_47 (e : Evidence) :
    review check_f3c80488bb5b_47 e = .triggerMatched ↔
      e.basis = check_f3c80488bb5b_47.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f3c80488bb5b_47.remainder = .yes :=
  trigger_iff check_f3c80488bb5b_47 e
example : tests check_f3c80488bb5b_47 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第四十八条（节选）　违反本条例第十条规定的，责令限期改正，对全部或者部分使用国有资金的项目，可以暂停项目执行或者暂停资金拨付，情节严重的可以宣布中标无效，对单位直接负责的主管人员和其他直接责任人员依法给予处分。
同版引条前件
-/
def check_f3c80488bb5b_48 : Rule :=
  ⟨⟨"f3c80488bb5b", 10, 0, 0⟩, "责令限期改正，对全部或者部分使用国有资金的项目，可以暂停项目执行或者暂停资金拨付，情节严重的可以宣布中标无效，对单位直接负责的主管人员和其他直接责任人员依法给予处分"⟩
theorem rule_f3c80488bb5b_48 (e : Evidence) :
    review check_f3c80488bb5b_48 e = .triggerMatched ↔
      e.basis = check_f3c80488bb5b_48.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f3c80488bb5b_48.remainder = .yes :=
  trigger_iff check_f3c80488bb5b_48 e
example : tests check_f3c80488bb5b_48 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《贵州省招标投标条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931e4f39c116dd
原文节选
第四十九条（节选）　违反本条例第十八条规定的，责令限期改正，对单位直接负责的主管人员和其他直接责任人员依法给予处分。
同版引条前件
-/
def check_f3c80488bb5b_49 : Rule :=
  ⟨⟨"f3c80488bb5b", 18, 0, 0⟩, "责令限期改正，对单位直接负责的主管人员和其他直接责任人员依法给予处分"⟩
theorem rule_f3c80488bb5b_49 (e : Evidence) :
    review check_f3c80488bb5b_49 e = .triggerMatched ↔
      e.basis = check_f3c80488bb5b_49.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_f3c80488bb5b_49.remainder = .yes :=
  trigger_iff check_f3c80488bb5b_49 e
example : tests check_f3c80488bb5b_49 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《贵州省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e2d72f31d73f7
原文节选
第四十四条（节选）　违反本条例第三十六条规定的，由县级以上市场监管部门按照《中华人民共和国广告法》的规定处罚。
同版引条前件
-/
def check_e776f1680922_44 : Rule :=
  ⟨⟨"e776f1680922", 36, 0, 0⟩, "由县级以上市场监管部门按照《中华人民共和国广告法》的规定处罚"⟩
theorem rule_e776f1680922_44 (e : Evidence) :
    review check_e776f1680922_44 e = .triggerMatched ↔
      e.basis = check_e776f1680922_44.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e776f1680922_44.remainder = .yes :=
  trigger_iff check_e776f1680922_44 e
example : tests check_e776f1680922_44 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第四十一条（节选）　违反本条例第十七条第一款规定，指令、授意、引导统计调查对象填报虚假统计资料或者冒名填报的，由任免机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分，并由县级以上人民政府或者政府统计机构予以通报。
同版引款前件
-/
def check_5cb2b48239ab_41 : Rule :=
  ⟨⟨"5cb2b48239ab", 17, 1, 0⟩, "指令、授意、引导统计调查对象填报虚假统计资料或者冒名填报的，由任免机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分，并由县级以上人民政府或者政府统计机构予以通报"⟩
theorem rule_5cb2b48239ab_41 (e : Evidence) :
    review check_5cb2b48239ab_41 e = .triggerMatched ↔
      e.basis = check_5cb2b48239ab_41.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_5cb2b48239ab_41.remainder = .yes :=
  trigger_iff check_5cb2b48239ab_41 e
example : tests check_5cb2b48239ab_41 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《贵州省绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d116c27d91ca9
原文节选
第三十三条（节选）　违反本条例第二十九条规定，未经批准占用林地、草坪草地、园林绿地和苗圃地的，按照有关规定处理。
同版引条前件
-/
def check_e9f8a6ff89a5_33 : Rule :=
  ⟨⟨"e9f8a6ff89a5", 29, 0, 0⟩, "未经批准占用林地、草坪草地、园林绿地和苗圃地的，按照有关规定处理"⟩
theorem rule_e9f8a6ff89a5_33 (e : Evidence) :
    review check_e9f8a6ff89a5_33 e = .triggerMatched ↔
      e.basis = check_e9f8a6ff89a5_33.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_e9f8a6ff89a5_33.remainder = .yes :=
  trigger_iff check_e9f8a6ff89a5_33 e
example : tests check_e9f8a6ff89a5_33 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第八十条（节选）　违反本条例第三十二条规定，擅自变更生态公益林用途的，责令限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用三倍以下的罚款。
同版引条前件
-/
def check_346715be7abf_80 : Rule :=
  ⟨⟨"346715be7abf", 32, 0, 0⟩, "擅自变更生态公益林用途的，责令限期恢复植被和林业生产条件，可以处恢复植被和林业生产条件所需费用三倍以下的罚款"⟩
theorem rule_346715be7abf_80 (e : Evidence) :
    review check_346715be7abf_80 e = .triggerMatched ↔
      e.basis = check_346715be7abf_80.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_346715be7abf_80.remainder = .yes :=
  trigger_iff check_346715be7abf_80 e
example : tests check_346715be7abf_80 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第六十四条（节选）　违反本条例第七条规定的，对机动车驾驶人处以100元罚款，没收非法装置。
同版引条前件
-/
def check_38af5d638033_64 : Rule :=
  ⟨⟨"38af5d638033", 7, 0, 0⟩, "对机动车驾驶人处以100元罚款，没收非法装置"⟩
theorem rule_38af5d638033_64 (e : Evidence) :
    review check_38af5d638033_64 e = .triggerMatched ↔
      e.basis = check_38af5d638033_64.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_38af5d638033_64.remainder = .yes :=
  trigger_iff check_38af5d638033_64 e
example : tests check_38af5d638033_64 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《贵州省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c93b6018d11636d971c55
原文节选
第七十一条（节选）　违反本条例第三十二条规定的，对机动车驾驶人处以200元罚款。
同版引条前件
-/
def check_38af5d638033_71 : Rule :=
  ⟨⟨"38af5d638033", 32, 0, 0⟩, "对机动车驾驶人处以200元罚款"⟩
theorem rule_38af5d638033_71 (e : Evidence) :
    review check_38af5d638033_71 e = .triggerMatched ↔
      e.basis = check_38af5d638033_71.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_38af5d638033_71.remainder = .yes :=
  trigger_iff check_38af5d638033_71 e
example : tests check_38af5d638033_71 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

/- 《贵州省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf86a960549f
原文节选
第三十九条（节选）　违反本条例第十四条规定的，由县级以上人民政府水行政部门责令其停止违法行为，并限期排除阻碍或者采取其他补救措施，可以处以5000元以上５万元以下罚款。
同版引条前件
-/
def check_a817a50ad380_39 : Rule :=
  ⟨⟨"a817a50ad380", 14, 0, 0⟩, "由县级以上人民政府水行政部门责令其停止违法行为，并限期排除阻碍或者采取其他补救措施，可以处以5000元以上５万元以下罚款"⟩
theorem rule_a817a50ad380_39 (e : Evidence) :
    review check_a817a50ad380_39 e = .triggerMatched ↔
      e.basis = check_a817a50ad380_39.target ∧ e.applicable = .yes ∧ e.breach = .yes ∧
      e.related = .yes ∧ e.conditions check_a817a50ad380_39.remainder = .yes :=
  trigger_iff check_a817a50ad380_39 e
example : tests check_a817a50ad380_39 =
    [.triggerMatched, .differentCitation, .differentCitation, .differentCitation,
     .differentCitation, .outside, .pending, .noBreach, .pending, .unrelated, .pending,
     .missingCondition, .pending] := by rfl

end LocalLaw.Supplement
