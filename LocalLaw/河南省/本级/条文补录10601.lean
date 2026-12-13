import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第十一条（节选）　省人民代表大会闭会期间提出辞职的，由省人民代表大会常务委员会主任会议将辞职请求提请省人民代表大会常务委员会决定。
明示前提的承办核对
-/
def check_5030e1fb82bc_11 : Rule :=
  ⟨"省人民代表大会闭会期间提出辞职的", .ifCase, "省人民代表大会常务委员会主任会议将辞职请求提请省人民代表大会常务委员会决定"⟩
theorem rule_5030e1fb82bc_11 (e : Evidence) :
    review check_5030e1fb82bc_11 e = .recorded ↔ e.scope check_5030e1fb82bc_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5030e1fb82bc_11 e = .yes ∧ e.office check_5030e1fb82bc_11.handling = .yes ∧
      e.action check_5030e1fb82bc_11.handling = .yes :=
  recorded_iff check_5030e1fb82bc_11 e
example : tests check_5030e1fb82bc_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第十七条（节选）　设区的市报请批准的地方性法规，由法制委员会进行审议，按照程序提出审查情况报告、审查结果报告和批准的决议草案等。
明列事项的承办核对
-/
def check_5030e1fb82bc_17 : Rule :=
  ⟨"设区的市报请批准的地方性法规", .matter, "法制委员会进行审议，按照程序提出审查情况报告、审查结果报告和批准的决议草案等"⟩
theorem rule_5030e1fb82bc_17 (e : Evidence) :
    review check_5030e1fb82bc_17 e = .recorded ↔ e.scope check_5030e1fb82bc_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5030e1fb82bc_17 e = .yes ∧ e.office check_5030e1fb82bc_17.handling = .yes ∧
      e.action check_5030e1fb82bc_17.handling = .yes :=
  recorded_iff check_5030e1fb82bc_17 e
example : tests check_5030e1fb82bc_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f04f4bb115693
原文节选
第二十五条（节选）　主任委员出缺时，由主持工作的副主任委员召集并主持。
所列场合的承办核对
-/
def check_5030e1fb82bc_25 : Rule :=
  ⟨"主任委员出缺时", .atOccasion, "主持工作的副主任委员召集并主持"⟩
theorem rule_5030e1fb82bc_25 (e : Evidence) :
    review check_5030e1fb82bc_25 e = .recorded ↔ e.scope check_5030e1fb82bc_25.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_5030e1fb82bc_25 e = .yes ∧ e.office check_5030e1fb82bc_25.handling = .yes ∧
      e.action check_5030e1fb82bc_25.handling = .yes :=
  recorded_iff check_5030e1fb82bc_25 e
example : tests check_5030e1fb82bc_25 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .recorded, .differentStage, .pending] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第十二条（节选）　在省人民代表大会闭会期间，省长因故不能担任职务时，根据主任会议的提名，由常务委员会从副省长中决定代理省长。
明列事项的承办核对
-/
def check_a3d9d05d8c08_12 : Rule :=
  ⟨"在省人民代表大会闭会期间，省长因故不能担任职务时，根据主任会议的提名", .matter, "常务委员会从副省长中决定代理省长"⟩
theorem rule_a3d9d05d8c08_12 (e : Evidence) :
    review check_a3d9d05d8c08_12 e = .recorded ↔ e.scope check_a3d9d05d8c08_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a3d9d05d8c08_12 e = .yes ∧ e.office check_a3d9d05d8c08_12.handling = .yes ∧
      e.action check_a3d9d05d8c08_12.handling = .yes :=
  recorded_iff check_a3d9d05d8c08_12 e
example : tests check_a3d9d05d8c08_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第十七条（节选）　在省人民代表大会闭会期间，省监察委员会主任因故不能担任职务时，根据主任会议的提名，由常务委员会从省监察委员会副主任中决定代理主任。
明列事项的承办核对
-/
def check_a3d9d05d8c08_17 : Rule :=
  ⟨"在省人民代表大会闭会期间，省监察委员会主任因故不能担任职务时，根据主任会议的提名", .matter, "常务委员会从省监察委员会副主任中决定代理主任"⟩
theorem rule_a3d9d05d8c08_17 (e : Evidence) :
    review check_a3d9d05d8c08_17 e = .recorded ↔ e.scope check_a3d9d05d8c08_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a3d9d05d8c08_17 e = .yes ∧ e.office check_a3d9d05d8c08_17.handling = .yes ∧
      e.action check_a3d9d05d8c08_17.handling = .yes :=
  recorded_iff check_a3d9d05d8c08_17 e
example : tests check_a3d9d05d8c08_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省人民代表大会常务委员会任免地方国家机关工作人员办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018900e012563ac5
原文节选
第二十一条（节选）　在省人民代表大会闭会期间，省高级人民法院院长因故不能担任职务时，根据主任会议的提名，由常务委员会从副院长中决定代理院长。
明列事项的承办核对
-/
def check_a3d9d05d8c08_21 : Rule :=
  ⟨"在省人民代表大会闭会期间，省高级人民法院院长因故不能担任职务时，根据主任会议的提名", .matter, "常务委员会从副院长中决定代理院长"⟩
theorem rule_a3d9d05d8c08_21 (e : Evidence) :
    review check_a3d9d05d8c08_21 e = .recorded ↔ e.scope check_a3d9d05d8c08_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_a3d9d05d8c08_21 e = .yes ∧ e.office check_a3d9d05d8c08_21.handling = .yes ∧
      e.action check_a3d9d05d8c08_21.handling = .yes :=
  recorded_iff check_a3d9d05d8c08_21 e
example : tests check_a3d9d05d8c08_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第四十四条（节选）　省人民代表大会各专门委员会的主任委员、副主任委员和委员的人选，由主席团在省人民代表大会代表中提名，大会全体会议通过。
明列事项的承办核对
-/
def check_f58f26040028_44 : Rule :=
  ⟨"省人民代表大会各专门委员会的主任委员、副主任委员和委员的人选", .matter, "主席团在省人民代表大会代表中提名，大会全体会议通过"⟩
theorem rule_f58f26040028_44 (e : Evidence) :
    review check_f58f26040028_44 e = .recorded ↔ e.scope check_f58f26040028_44.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f58f26040028_44 e = .yes ∧ e.office check_f58f26040028_44.handling = .yes ∧
      e.action check_f58f26040028_44.handling = .yes :=
  recorded_iff check_f58f26040028_44 e
example : tests check_f58f26040028_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc478328b48dc
原文节选
第五十八条（节选）　省人民代表大会闭会期间提出辞职的，由主任会议将其辞职请求提请省人民代表大会常务委员会审议决定。
明示前提的承办核对
-/
def check_f58f26040028_58 : Rule :=
  ⟨"省人民代表大会闭会期间提出辞职的", .ifCase, "主任会议将其辞职请求提请省人民代表大会常务委员会审议决定"⟩
theorem rule_f58f26040028_58 (e : Evidence) :
    review check_f58f26040028_58 e = .recorded ↔ e.scope check_f58f26040028_58.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f58f26040028_58 e = .yes ∧ e.office check_f58f26040028_58.handling = .yes ∧
      e.action check_f58f26040028_58.handling = .yes :=
  recorded_iff check_f58f26040028_58 e
example : tests check_f58f26040028_58 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省企业集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc5d9c1b26
原文节选
第六条（节选）　尚未建立工会的企业，由职工推举的代表与企业签订。
明列事项的承办核对
-/
def check_7badb2e6bccf_6 : Rule :=
  ⟨"尚未建立工会的企业", .matter, "职工推举的代表与企业签订"⟩
theorem rule_7badb2e6bccf_6 (e : Evidence) :
    review check_7badb2e6bccf_6 e = .recorded ↔ e.scope check_7badb2e6bccf_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_7badb2e6bccf_6 e = .yes ∧ e.office check_7badb2e6bccf_6.handling = .yes ∧
      e.action check_7badb2e6bccf_6.handling = .yes :=
  recorded_iff check_7badb2e6bccf_6 e
example : tests check_7badb2e6bccf_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019402286b2f1501
原文节选
第二十六条（节选）　备案审查工作机构和相关专委、工委的审查意见存在较大分歧，不能形成一致意见的，由备案审查工作机构报请人大常委会主任会议决定。
明示前提的承办核对
-/
def check_d76a9909748f_26 : Rule :=
  ⟨"备案审查工作机构和相关专委、工委的审查意见存在较大分歧，不能形成一致意见的", .ifCase, "备案审查工作机构报请人大常委会主任会议决定"⟩
theorem rule_d76a9909748f_26 (e : Evidence) :
    review check_d76a9909748f_26 e = .recorded ↔ e.scope check_d76a9909748f_26.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d76a9909748f_26 e = .yes ∧ e.office check_d76a9909748f_26.handling = .yes ∧
      e.action check_d76a9909748f_26.handling = .yes :=
  recorded_iff check_d76a9909748f_26 e
example : tests check_d76a9909748f_26 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc48c44085066
原文节选
第二十九条（节选）　地方性法规草案修改稿经各代表团审议后，由法制委员会根据各代表团的审议意见进行修改，向主席团提出审议结果的报告和地方性法规草案表决稿。
所列节点之后的承办核对
-/
def check_8f72b9c1c125_29 : Rule :=
  ⟨"地方性法规草案修改稿经各代表团审议后", .later, "法制委员会根据各代表团的审议意见进行修改，向主席团提出审议结果的报告和地方性法规草案表决稿"⟩
theorem rule_8f72b9c1c125_29 (e : Evidence) :
    review check_8f72b9c1c125_29 e = .recorded ↔ e.scope check_8f72b9c1c125_29.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8f72b9c1c125_29 e = .yes ∧ e.office check_8f72b9c1c125_29.handling = .yes ∧
      e.action check_8f72b9c1c125_29.handling = .yes :=
  recorded_iff check_8f72b9c1c125_29 e
example : tests check_8f72b9c1c125_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《河南省城镇国有土地使用权出让和转让管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03c7ed6c4f32
原文节选
第三十四条（节选）　土地使用权出租的期限，应在土地使用权出让合同约定的使用年限内，由出租人与承租人双方协商约定。
明列事项的承办核对
-/
def check_169e13b00238_34 : Rule :=
  ⟨"土地使用权出租的期限，应在土地使用权出让合同约定的使用年限内", .matter, "出租人与承租人双方协商约定"⟩
theorem rule_169e13b00238_34 (e : Evidence) :
    review check_169e13b00238_34 e = .recorded ↔ e.scope check_169e13b00238_34.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_169e13b00238_34 e = .yes ∧ e.office check_169e13b00238_34.handling = .yes ∧
      e.action check_169e13b00238_34.handling = .yes :=
  recorded_iff check_169e13b00238_34 e
example : tests check_169e13b00238_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c67af40744
原文节选
第十一条（节选）　随同父母或者其他法定监护人在非户籍所在地居住的接受义务教育的适龄儿童、少年，由居住地县级教育行政部门按规定安排就读。
明列事项的承办核对
-/
def check_4f5560a58513_11 : Rule :=
  ⟨"随同父母或者其他法定监护人在非户籍所在地居住的接受义务教育的适龄儿童、少年", .matter, "居住地县级教育行政部门按规定安排就读"⟩
theorem rule_4f5560a58513_11 (e : Evidence) :
    review check_4f5560a58513_11 e = .recorded ↔ e.scope check_4f5560a58513_11.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4f5560a58513_11 e = .yes ∧ e.office check_4f5560a58513_11.handling = .yes ∧
      e.action check_4f5560a58513_11.handling = .yes :=
  recorded_iff check_4f5560a58513_11 e
example : tests check_4f5560a58513_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040edd7ac55ec
原文节选
第五十三条（节选）　代表因法定情形而终止代表资格、被暂时停止执行代表职务的，由代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会报告。
明示前提的承办核对
-/
def check_f1c7849e8b92_53 : Rule :=
  ⟨"代表因法定情形而终止代表资格、被暂时停止执行代表职务的", .ifCase, "代表资格审查委员会向本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会报告"⟩
theorem rule_f1c7849e8b92_53 (e : Evidence) :
    review check_f1c7849e8b92_53 e = .recorded ↔ e.scope check_f1c7849e8b92_53.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f1c7849e8b92_53 e = .yes ∧ e.office check_f1c7849e8b92_53.handling = .yes ∧
      e.action check_f1c7849e8b92_53.handling = .yes :=
  recorded_iff check_f1c7849e8b92_53 e
example : tests check_f1c7849e8b92_53 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff8081817ca258e9017ca71998200ff0
原文节选
第十八条（节选）　地方各级人民代表大会代表名额，由本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配。
明列事项的承办核对
-/
def check_e172c3ca7463_18 : Rule :=
  ⟨"地方各级人民代表大会代表名额", .matter, "本级人民代表大会常务委员会或者本级选举委员会根据本行政区域所辖的下一级各行政区域或者各选区的人口数，按照每一代表所代表的城乡人口数相同的原则，以及保证各地区、各民族、各方面都有适当数量代表的要求进行分配"⟩
theorem rule_e172c3ca7463_18 (e : Evidence) :
    review check_e172c3ca7463_18 e = .recorded ↔ e.scope check_e172c3ca7463_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e172c3ca7463_18 e = .yes ∧ e.office check_e172c3ca7463_18.handling = .yes ∧
      e.action check_e172c3ca7463_18.handling = .yes :=
  recorded_iff check_e172c3ca7463_18 e
example : tests check_e172c3ca7463_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198eecff867741d
原文节选
第六十三条（节选）　质询案以口头答复的，由受质询机关的负责人到会答复。
明示前提的承办核对
-/
def check_139da42093eb_63 : Rule :=
  ⟨"质询案以口头答复的", .ifCase, "受质询机关的负责人到会答复"⟩
theorem rule_139da42093eb_63 (e : Evidence) :
    review check_139da42093eb_63 e = .recorded ↔ e.scope check_139da42093eb_63.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_139da42093eb_63 e = .yes ∧ e.office check_139da42093eb_63.handling = .yes ∧
      e.action check_139da42093eb_63.handling = .yes :=
  recorded_iff check_139da42093eb_63 e
example : tests check_139da42093eb_63 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第三条（节选）　居民委员会的设立、撤销、规模调整，由街道办事处提出，报不设区的市、市辖区的人民政府批准。
明列事项的承办核对
-/
def check_d2dd28b37cc8_3 : Rule :=
  ⟨"居民委员会的设立、撤销、规模调整", .matter, "街道办事处提出，报不设区的市、市辖区的人民政府批准"⟩
theorem rule_d2dd28b37cc8_3 (e : Evidence) :
    review check_d2dd28b37cc8_3 e = .recorded ↔ e.scope check_d2dd28b37cc8_3.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d2dd28b37cc8_3 e = .yes ∧ e.office check_d2dd28b37cc8_3.handling = .yes ∧
      e.action check_d2dd28b37cc8_3.handling = .yes :=
  recorded_iff check_d2dd28b37cc8_3 e
example : tests check_d2dd28b37cc8_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040f236ce5633
原文节选
第三十九条（节选）　居民委员会日常运转经费、成员报酬及其标准，由不设区的市、市辖区的人民政府或者上级人民政府规定并拨付。
明列事项的承办核对
-/
def check_d2dd28b37cc8_39 : Rule :=
  ⟨"居民委员会日常运转经费、成员报酬及其标准", .matter, "不设区的市、市辖区的人民政府或者上级人民政府规定并拨付"⟩
theorem rule_d2dd28b37cc8_39 (e : Evidence) :
    review check_d2dd28b37cc8_39 e = .recorded ↔ e.scope check_d2dd28b37cc8_39.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d2dd28b37cc8_39 e = .yes ∧ e.office check_d2dd28b37cc8_39.handling = .yes ∧
      e.action check_d2dd28b37cc8_39.handling = .yes :=
  recorded_iff check_d2dd28b37cc8_39 e
example : tests check_d2dd28b37cc8_39 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018594c9aabf3323
原文节选
第三条（节选）　对符合归侨、侨眷身份条件的，由省人民政府侨务工作机构发给《归侨侨眷证》。
明示前提的承办核对
-/
def check_89606e9ec8ea_3 : Rule :=
  ⟨"对符合归侨、侨眷身份条件的", .ifCase, "省人民政府侨务工作机构发给《归侨侨眷证》"⟩
theorem rule_89606e9ec8ea_3 (e : Evidence) :
    review check_89606e9ec8ea_3 e = .recorded ↔ e.scope check_89606e9ec8ea_3.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_89606e9ec8ea_3 e = .yes ∧ e.office check_89606e9ec8ea_3.handling = .yes ∧
      e.action check_89606e9ec8ea_3.handling = .yes :=
  recorded_iff check_89606e9ec8ea_3 e
example : tests check_89606e9ec8ea_3 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040f988c7031e
原文节选
第三十条（节选）　村民选举委员会不当场宣布结果的，由乡、民族乡、镇的换届选举指导机构当场宣布。
明示前提的承办核对
-/
def check_d0c5150030bb_30 : Rule :=
  ⟨"村民选举委员会不当场宣布结果的", .ifCase, "乡、民族乡、镇的换届选举指导机构当场宣布"⟩
theorem rule_d0c5150030bb_30 (e : Evidence) :
    review check_d0c5150030bb_30 e = .recorded ↔ e.scope check_d0c5150030bb_30.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d0c5150030bb_30 e = .yes ∧ e.office check_d0c5150030bb_30.handling = .yes ∧
      e.action check_d0c5150030bb_30.handling = .yes :=
  recorded_iff check_d0c5150030bb_30 e
example : tests check_d0c5150030bb_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省实施《矿产资源法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e24b97da1
原文节选
第三十一条（节选）　采矿权申请人采取欺骗手段领取的采矿许可证无效，由原颁发采矿许可证的机关予以撤销。
明列事项的承办核对
-/
def check_82a48a07c49f_31 : Rule :=
  ⟨"采矿权申请人采取欺骗手段领取的采矿许可证无效", .matter, "原颁发采矿许可证的机关予以撤销"⟩
theorem rule_82a48a07c49f_31 (e : Evidence) :
    review check_82a48a07c49f_31 e = .recorded ↔ e.scope check_82a48a07c49f_31.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_82a48a07c49f_31 e = .yes ∧ e.office check_82a48a07c49f_31.handling = .yes ∧
      e.action check_82a48a07c49f_31.handling = .yes :=
  recorded_iff check_82a48a07c49f_31 e
example : tests check_82a48a07c49f_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839545578ce
原文节选
第十四条（节选）　民族区、乡（镇）长，由建立民族区、乡（镇）的少数民族公民担任。
明列事项的承办核对
-/
def check_07f843d22685_14 : Rule :=
  ⟨"民族区、乡（镇）长", .matter, "建立民族区、乡（镇）的少数民族公民担任"⟩
theorem rule_07f843d22685_14 (e : Evidence) :
    review check_07f843d22685_14 e = .recorded ↔ e.scope check_07f843d22685_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_07f843d22685_14 e = .yes ∧ e.office check_07f843d22685_14.handling = .yes ∧
      e.action check_07f843d22685_14.handling = .yes :=
  recorded_iff check_07f843d22685_14 e
example : tests check_07f843d22685_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0e73e90eb0
原文节选
第五十一条（节选）　省辖市、县级人民政府未完成年度就业工作主要目标任务的，由上级人民政府给予通报批评。
明示前提的承办核对
-/
def check_c4e74e50d9c5_51 : Rule :=
  ⟨"省辖市、县级人民政府未完成年度就业工作主要目标任务的", .ifCase, "上级人民政府给予通报批评"⟩
theorem rule_c4e74e50d9c5_51 (e : Evidence) :
    review check_c4e74e50d9c5_51 e = .recorded ↔ e.scope check_c4e74e50d9c5_51.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c4e74e50d9c5_51 e = .yes ∧ e.office check_c4e74e50d9c5_51.handling = .yes ∧
      e.action check_c4e74e50d9c5_51.handling = .yes :=
  recorded_iff check_c4e74e50d9c5_51 e
example : tests check_c4e74e50d9c5_51 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919327a5531b13
原文节选
第三十三条（节选）　馆藏档案的开放审核，由档案馆会同档案形成单位或者移交单位共同负责。
明列事项的承办核对
-/
def check_072672fd3846_33 : Rule :=
  ⟨"馆藏档案的开放审核", .matter, "档案馆会同档案形成单位或者移交单位共同负责"⟩
theorem rule_072672fd3846_33 (e : Evidence) :
    review check_072672fd3846_33 e = .recorded ↔ e.scope check_072672fd3846_33.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_072672fd3846_33 e = .yes ∧ e.office check_072672fd3846_33.handling = .yes ∧
      e.action check_072672fd3846_33.handling = .yes :=
  recorded_iff check_072672fd3846_33 e
example : tests check_072672fd3846_33 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《河南省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040de5e004692
原文节选
第二十四条（节选）　在国家和省级湿地自然保护区范围内的监督管理活动，由湿地自然保护区管理机构按照有关自然保护区的规定和本条例的规定执行。
明列事项的承办核对
-/
def check_759913f3cad4_24 : Rule :=
  ⟨"在国家和省级湿地自然保护区范围内的监督管理活动", .matter, "湿地自然保护区管理机构按照有关自然保护区的规定和本条例的规定执行"⟩
theorem rule_759913f3cad4_24 (e : Evidence) :
    review check_759913f3cad4_24 e = .recorded ↔ e.scope check_759913f3cad4_24.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_759913f3cad4_24 e = .yes ∧ e.office check_759913f3cad4_24.handling = .yes ∧
      e.action check_759913f3cad4_24.handling = .yes :=
  recorded_iff check_759913f3cad4_24 e
example : tests check_759913f3cad4_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
