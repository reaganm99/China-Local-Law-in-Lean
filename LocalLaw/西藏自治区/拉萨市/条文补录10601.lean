import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第四十条（节选）　代表向有关国家机关提出的建议、批评和意见，由市人民代表大会常务委员会工作机构及时交有关机关、组织研究办理并负责答复。
明列事项的承办核对
-/
def check_fc288d91b5cd_40 : Rule :=
  ⟨"代表向有关国家机关提出的建议、批评和意见", .matter, "市人民代表大会常务委员会工作机构及时交有关机关、组织研究办理并负责答复"⟩
theorem rule_fc288d91b5cd_40 (e : Evidence) :
    review check_fc288d91b5cd_40 e = .recorded ↔ e.scope check_fc288d91b5cd_40.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fc288d91b5cd_40 e = .yes ∧ e.office check_fc288d91b5cd_40.handling = .yes ∧
      e.action check_fc288d91b5cd_40.handling = .yes :=
  recorded_iff check_fc288d91b5cd_40 e
example : tests check_fc288d91b5cd_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《拉萨市人民代表大会代表工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f609563654
原文节选
第五十七条（节选）　代表在人民代表大会闭会期间的活动经费，由市人民政府列入财政预算，每年按时拨付，并根据实际需要和财政收入增长状况，逐步增加。
明列事项的承办核对
-/
def check_fc288d91b5cd_57 : Rule :=
  ⟨"代表在人民代表大会闭会期间的活动经费", .matter, "市人民政府列入财政预算，每年按时拨付，并根据实际需要和财政收入增长状况，逐步增加"⟩
theorem rule_fc288d91b5cd_57 (e : Evidence) :
    review check_fc288d91b5cd_57 e = .recorded ↔ e.scope check_fc288d91b5cd_57.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_fc288d91b5cd_57 e = .yes ∧ e.office check_fc288d91b5cd_57.handling = .yes ∧
      e.action check_fc288d91b5cd_57.handling = .yes :=
  recorded_iff check_fc288d91b5cd_57 e
example : tests check_fc288d91b5cd_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第九条（节选）　任免市人大常委会副秘书长、代表资格审查委员会的组成人员、特定问题调查委员会主任委员、副主任委员和委员、补充任命市人大专委会个别副主任委员和部分委员，由市人大常委会主任会议提名，提请市人大常委会会议审议通过。
明列事项的承办核对
-/
def check_bf5276af94bf_9 : Rule :=
  ⟨"任免市人大常委会副秘书长、代表资格审查委员会的组成人员、特定问题调查委员会主任委员、副主任委员和委员、补充任命市人大专委会个别副主任委员和部分委员", .matter, "市人大常委会主任会议提名，提请市人大常委会会议审议通过"⟩
theorem rule_bf5276af94bf_9 (e : Evidence) :
    review check_bf5276af94bf_9 e = .recorded ↔ e.scope check_bf5276af94bf_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_bf5276af94bf_9 e = .yes ∧ e.office check_bf5276af94bf_9.handling = .yes ∧
      e.action check_bf5276af94bf_9.handling = .yes :=
  recorded_iff check_bf5276af94bf_9 e
example : tests check_bf5276af94bf_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《拉萨市人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811e3df5267
原文节选
第十三条（节选）　市人大常委会主任因健康情况不能工作或者缺位的时候，由市人大常委会主任会议在市人大常委会副主任中提名，提请市人大常委会会议推选一人代理主任职务。
明列事项的承办核对
-/
def check_bf5276af94bf_13 : Rule :=
  ⟨"市人大常委会主任因健康情况不能工作或者缺位的时候", .matter, "市人大常委会主任会议在市人大常委会副主任中提名，提请市人大常委会会议推选一人代理主任职务"⟩
theorem rule_bf5276af94bf_13 (e : Evidence) :
    review check_bf5276af94bf_13 e = .recorded ↔ e.scope check_bf5276af94bf_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_bf5276af94bf_13 e = .yes ∧ e.office check_bf5276af94bf_13.handling = .yes ∧
      e.action check_bf5276af94bf_13.handling = .yes :=
  recorded_iff check_bf5276af94bf_13 e
example : tests check_bf5276af94bf_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《拉萨市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018942acb4bf050e
原文节选
第三十七条（节选）　市人民代表大会常务委员会主任、副主任、秘书长和委员的人选，市人民政府市长、副市长的人选，市监察委员会主任人选，市中级人民法院院长和市人民检察院检察长的人选，由主席团或者代表二十人以上联合书面提名。
明列事项的承办核对
-/
def check_ebd26707a46a_37 : Rule :=
  ⟨"市人民代表大会常务委员会主任、副主任、秘书长和委员的人选，市人民政府市长、副市长的人选，市监察委员会主任人选，市中级人民法院院长和市人民检察院检察长的人选", .matter, "主席团或者代表二十人以上联合书面提名"⟩
theorem rule_ebd26707a46a_37 (e : Evidence) :
    review check_ebd26707a46a_37 e = .recorded ↔ e.scope check_ebd26707a46a_37.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_ebd26707a46a_37 e = .yes ∧ e.office check_ebd26707a46a_37.handling = .yes ∧
      e.action check_ebd26707a46a_37.handling = .yes :=
  recorded_iff check_ebd26707a46a_37 e
example : tests check_ebd26707a46a_37 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第十八条（节选）　铁路、公路、江河两侧和湖泊水库周围的绿化，由各有关部门按照有关规定因地制宜合理搭配乔灌花草，提高生态功能和景观功能。
明列事项的承办核对
-/
def check_e4e2300e5ea0_18 : Rule :=
  ⟨"铁路、公路、江河两侧和湖泊水库周围的绿化", .matter, "各有关部门按照有关规定因地制宜合理搭配乔灌花草，提高生态功能和景观功能"⟩
theorem rule_e4e2300e5ea0_18 (e : Evidence) :
    review check_e4e2300e5ea0_18 e = .recorded ↔ e.scope check_e4e2300e5ea0_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e4e2300e5ea0_18 e = .yes ∧ e.office check_e4e2300e5ea0_18.handling = .yes ∧
      e.action check_e4e2300e5ea0_18.handling = .yes :=
  recorded_iff check_e4e2300e5ea0_18 e
example : tests check_e4e2300e5ea0_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《拉萨市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a203b2a2405e7
原文节选
第二十八条（节选）　对养护管理责任不清楚或者有争议的绿地，由市、县（区）人民政府确定责任人。
明列事项的承办核对
-/
def check_e4e2300e5ea0_28 : Rule :=
  ⟨"对养护管理责任不清楚或者有争议的绿地", .matter, "市、县（区）人民政府确定责任人"⟩
theorem rule_e4e2300e5ea0_28 (e : Evidence) :
    review check_e4e2300e5ea0_28 e = .recorded ↔ e.scope check_e4e2300e5ea0_28.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e4e2300e5ea0_28 e = .yes ∧ e.office check_e4e2300e5ea0_28.handling = .yes ∧
      e.action check_e4e2300e5ea0_28.handling = .yes :=
  recorded_iff check_e4e2300e5ea0_28 e
example : tests check_e4e2300e5ea0_28 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
