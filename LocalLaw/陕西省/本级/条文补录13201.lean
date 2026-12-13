import LocalLaw.ConditionalRoutes

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第二十条（节选）　实行政府定价的涉企行政事业性收费标准有上下限设置的，按下限标准收取。
完整前件与适用依据分支
-/
def check_7d5f79c19065_20 : Rule :=
  ⟨"实行政府定价的涉企行政事业性收费标准有上下限设置的", "按下限标准收取", .referral⟩
theorem rule_7d5f79c19065_20 (e : Evidence) :
    applyRule check_7d5f79c19065_20 e = result check_7d5f79c19065_20.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7d5f79c19065_20.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7d5f79c19065_20.response = .yes :=
  triggered_iff check_7d5f79c19065_20 e
example : tests check_7d5f79c19065_20 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401769974b1141ef2
原文节选
第六十一条（节选）　县级以上人民政府对其所属部门有关招标投标活动的监督职责分工另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_7d5f79c19065_61 : Rule :=
  ⟨"县级以上人民政府对其所属部门有关招标投标活动的监督职责分工另有规定的", "从其规定", .referral⟩
theorem rule_7d5f79c19065_61 (e : Evidence) :
    applyRule check_7d5f79c19065_61 e = result check_7d5f79c19065_61.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_7d5f79c19065_61.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_7d5f79c19065_61.response = .yes :=
  triggered_iff check_7d5f79c19065_61 e
example : tests check_7d5f79c19065_61 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第十条（节选）　申报省级历史文化名城的，在所申报的历史文化名城保护范围内还应当至少有一个历史文化街区。
完整前件与应办分支
-/
def check_d3e0ed22b841_10 : Rule :=
  ⟨"申报省级历史文化名城的", "在所申报的历史文化名城保护范围内还应当至少有一个历史文化街区", .duty⟩
theorem rule_d3e0ed22b841_10 (e : Evidence) :
    applyRule check_d3e0ed22b841_10 e = result check_d3e0ed22b841_10.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d3e0ed22b841_10.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d3e0ed22b841_10.response = .yes :=
  triggered_iff check_d3e0ed22b841_10 e
example : tests check_d3e0ed22b841_10 =
    [.required, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省国家建设项目审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019400cb493b073b
原文节选
第九条（节选）　国家建设项目申请调整概算，调增幅度超过原批复概算百分之十及以上的，项目审批部门可以商同级审计机关审计后，根据审计结果予以处理。
完整前件与可选分支
-/
def check_17f1625481ff_9 : Rule :=
  ⟨"国家建设项目申请调整概算，调增幅度超过原批复概算百分之十及以上的", "项目审批部门可以商同级审计机关审计后，根据审计结果予以处理", .option⟩
theorem rule_17f1625481ff_9 (e : Evidence) :
    applyRule check_17f1625481ff_9 e = result check_17f1625481ff_9.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_17f1625481ff_9.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_17f1625481ff_9.response = .yes :=
  triggered_iff check_17f1625481ff_9 e
example : tests check_17f1625481ff_9 =
    [.possible, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省国有土地使用权出让和转让办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612837680176e8
原文节选
第十三条（节选）　评估小组认为所有设计方案不符合要求或全部标价低于出让底价的，有权废标。
完整前件与行权分支
-/
def check_550fe6edd2e0_13 : Rule :=
  ⟨"评估小组认为所有设计方案不符合要求或全部标价低于出让底价的", "有权废标", .right⟩
theorem rule_550fe6edd2e0_13 (e : Evidence) :
    applyRule check_550fe6edd2e0_13 e = result check_550fe6edd2e0_13.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_550fe6edd2e0_13.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_550fe6edd2e0_13.response = .yes :=
  triggered_iff check_550fe6edd2e0_13 e
example : tests check_550fe6edd2e0_13 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第四十八条（节选）　违反本办法规定的其他行为，《中华人民共和国义务教育法》以及其他法律、法规另有规定的，从其规定。
完整前件与适用依据分支
-/
def check_d267e6151080_48 : Rule :=
  ⟨"违反本办法规定的其他行为，《中华人民共和国义务教育法》以及其他法律、法规另有规定的", "从其规定", .referral⟩
theorem rule_d267e6151080_48 (e : Evidence) :
    applyRule check_d267e6151080_48 e = result check_d267e6151080_48.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_d267e6151080_48.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_d267e6151080_48.response = .yes :=
  triggered_iff check_d267e6151080_48 e
example : tests check_d267e6151080_48 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c507e512b41bc
原文节选
第三十四条（节选）　本办法对农民专业合作社联合社没有规定的，适用《中华人民共和国农民专业合作社法》有关规定。
完整前件与适用依据分支
-/
def check_b9076149f48b_34 : Rule :=
  ⟨"本办法对农民专业合作社联合社没有规定的", "适用《中华人民共和国农民专业合作社法》有关规定", .referral⟩
theorem rule_b9076149f48b_34 (e : Evidence) :
    applyRule check_b9076149f48b_34 e = result check_b9076149f48b_34.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_b9076149f48b_34.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_b9076149f48b_34.response = .yes :=
  triggered_iff check_b9076149f48b_34 e
example : tests check_b9076149f48b_34 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第二十五条（节选）　在省人民政府批准的国土空间总体规划确定的城市和村庄、集镇建设用地范围内，为实施该规划，按照土地利用年度计划将永久基本农田以外的农用地转为建设用地的，由设区的市、县（市、区）人民政府组织自然资源等行政主管部门拟订农用地转用方案，报省人民政府批准。
完整前件与指定办理分支
-/
def check_1882bff3fd14_25 : Rule :=
  ⟨"在省人民政府批准的国土空间总体规划确定的城市和村庄、集镇建设用地范围内，为实施该规划，按照土地利用年度计划将永久基本农田以外的农用地转为建设用地的", "由设区的市、县（市、区）人民政府组织自然资源等行政主管部门拟订农用地转用方案，报省人民政府批准", .assignment⟩
theorem rule_1882bff3fd14_25 (e : Evidence) :
    applyRule check_1882bff3fd14_25 e = result check_1882bff3fd14_25.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1882bff3fd14_25.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1882bff3fd14_25.response = .yes :=
  triggered_iff check_1882bff3fd14_25 e
example : tests check_1882bff3fd14_25 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第二十六条（节选）　企业、事业单位、社会组织处分职工时，工会认为不适当的，有权提出意见。
完整前件与行权分支
-/
def check_1e5dcf0eaa52_26 : Rule :=
  ⟨"企业、事业单位、社会组织处分职工时，工会认为不适当的", "有权提出意见", .right⟩
theorem rule_1e5dcf0eaa52_26 (e : Evidence) :
    applyRule check_1e5dcf0eaa52_26 e = result check_1e5dcf0eaa52_26.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e5dcf0eaa52_26.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e5dcf0eaa52_26.response = .yes :=
  triggered_iff check_1e5dcf0eaa52_26 e
example : tests check_1e5dcf0eaa52_26 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975e8d591e7271
原文节选
第四十九条（节选）　工会对违反本办法规定侵犯其合法权益的，有权提请人民政府或者有关部门予以处理，或者向人民法院提起诉讼。
完整前件与行权分支
-/
def check_1e5dcf0eaa52_49 : Rule :=
  ⟨"工会对违反本办法规定侵犯其合法权益的", "有权提请人民政府或者有关部门予以处理，或者向人民法院提起诉讼", .right⟩
theorem rule_1e5dcf0eaa52_49 (e : Evidence) :
    applyRule check_1e5dcf0eaa52_49 e = result check_1e5dcf0eaa52_49.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_1e5dcf0eaa52_49.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_1e5dcf0eaa52_49.response = .yes :=
  triggered_iff check_1e5dcf0eaa52_49 e
example : tests check_1e5dcf0eaa52_49 =
    [.available, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d4f42113f9
原文节选
第四十一条（节选）　投标人在投标有效期内撤回投标的，投标保证金不予退回。
完整前件与排除分支
-/
def check_cea0dbc5abea_41 : Rule :=
  ⟨"投标人在投标有效期内撤回投标的", "投标保证金不予退回", .exclusion⟩
theorem rule_cea0dbc5abea_41 (e : Evidence) :
    applyRule check_cea0dbc5abea_41 e = result check_cea0dbc5abea_41.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cea0dbc5abea_41.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cea0dbc5abea_41.response = .yes :=
  triggered_iff check_cea0dbc5abea_41 e
example : tests check_cea0dbc5abea_41 =
    [.excluded, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283606d275ec
原文节选
第十七条（节选）　非师范学校毕业生到中小学或者职业中学任教满五年的，由县级教育行政部门参照师范学校学制和在校学生专业奖学金标准，发给一次性奖金。
完整前件与指定办理分支
-/
def check_e0bc554e1d1d_17 : Rule :=
  ⟨"非师范学校毕业生到中小学或者职业中学任教满五年的", "由县级教育行政部门参照师范学校学制和在校学生专业奖学金标准，发给一次性奖金", .assignment⟩
theorem rule_e0bc554e1d1d_17 (e : Evidence) :
    applyRule check_e0bc554e1d1d_17 e = result check_e0bc554e1d1d_17.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_e0bc554e1d1d_17.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_e0bc554e1d1d_17.response = .yes :=
  triggered_iff check_e0bc554e1d1d_17 e
example : tests check_e0bc554e1d1d_17 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省民办教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9ce7992e1f
原文节选
第二十七条（节选）　民办学校、审批机关和有关行政部门违反法律、法规及本条例规定的，依照《中华人民共和国民办教育促进法》等有关法律、法规的规定，承担法律责任。
完整前件与适用依据分支
-/
def check_87562f6119c7_27 : Rule :=
  ⟨"民办学校、审批机关和有关行政部门违反法律、法规及本条例规定的", "依照《中华人民共和国民办教育促进法》等有关法律、法规的规定，承担法律责任", .referral⟩
theorem rule_87562f6119c7_27 (e : Evidence) :
    applyRule check_87562f6119c7_27 e = result check_87562f6119c7_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_87562f6119c7_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_87562f6119c7_27.response = .yes :=
  triggered_iff check_87562f6119c7_27 e
example : tests check_87562f6119c7_27 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省渭河保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dd28c7c7a6e
原文节选
第一百一十四条（节选）　省三门峡库区河道管理，法律法规另有规定的，按照法律法规有关规定执行。
完整前件与适用依据分支
-/
def check_872bf1468634_114 : Rule :=
  ⟨"省三门峡库区河道管理，法律法规另有规定的", "按照法律法规有关规定执行", .referral⟩
theorem rule_872bf1468634_114 (e : Evidence) :
    applyRule check_872bf1468634_114 e = result check_872bf1468634_114.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_872bf1468634_114.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_872bf1468634_114.response = .yes :=
  triggered_iff check_872bf1468634_114 e
example : tests check_872bf1468634_114 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fee65512a0efa
原文节选
第二十七条（节选）　违反本条例第十四条第二款规定，擅自移动或者破坏重点保护野生植物的保护设施和保护标志的，由县级以上野生植物保护主管部门修复或者恢复，所需费用由违法者承担。
完整前件与指定办理分支
-/
def check_dfa9e110d150_27 : Rule :=
  ⟨"违反本条例第十四条第二款规定，擅自移动或者破坏重点保护野生植物的保护设施和保护标志的", "由县级以上野生植物保护主管部门修复或者恢复，所需费用由违法者承担", .assignment⟩
theorem rule_dfa9e110d150_27 (e : Evidence) :
    applyRule check_dfa9e110d150_27 e = result check_dfa9e110d150_27.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_dfa9e110d150_27.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_dfa9e110d150_27.response = .yes :=
  triggered_iff check_dfa9e110d150_27 e
example : tests check_dfa9e110d150_27 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

/- 《陕西省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de59031d1c
原文节选
第三条（节选）　属于非物质文化遗产组成部分的实物和场所，凡属文物的，适用文物保护的有关法律法规。
完整前件与适用依据分支
-/
def check_cd97ca87bbe7_3 : Rule :=
  ⟨"属于非物质文化遗产组成部分的实物和场所，凡属文物的", "适用文物保护的有关法律法规", .referral⟩
theorem rule_cd97ca87bbe7_3 (e : Evidence) :
    applyRule check_cd97ca87bbe7_3 e = result check_cd97ca87bbe7_3.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_cd97ca87bbe7_3.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_cd97ca87bbe7_3.response = .yes :=
  triggered_iff check_cd97ca87bbe7_3 e
example : tests check_cd97ca87bbe7_3 =
    [.referred, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement
