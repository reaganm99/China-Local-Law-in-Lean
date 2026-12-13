import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第五十六条（节选）　代表被依法暂时停止执行代表职务或者在任期内恢复其执行代表职务，由本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团通知代表本人，并通知原选举单位或者原选区。
明列事项的承办核对
-/
def check_2b47bed82cb9_56 : Rule :=
  ⟨"代表被依法暂时停止执行代表职务或者在任期内恢复其执行代表职务", .matter, "本级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团通知代表本人，并通知原选举单位或者原选区"⟩
theorem rule_2b47bed82cb9_56 (e : Evidence) :
    review check_2b47bed82cb9_56 e = .recorded ↔ e.scope check_2b47bed82cb9_56.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2b47bed82cb9_56 e = .yes ∧ e.office check_2b47bed82cb9_56.handling = .yes ∧
      e.action check_2b47bed82cb9_56.handling = .yes :=
  recorded_iff check_2b47bed82cb9_56 e
example : tests check_2b47bed82cb9_56 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省《中华人民共和国土地管理法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859aff76d93de9
原文节选
第十二条（节选）　城镇开发边界内的详细规划，由市（州）、县（市、区）人民政府自然资源主管部门组织编制，报本级人民政府批准。
明列事项的承办核对
-/
def check_151546df6503_12 : Rule :=
  ⟨"城镇开发边界内的详细规划", .matter, "市（州）、县（市、区）人民政府自然资源主管部门组织编制，报本级人民政府批准"⟩
theorem rule_151546df6503_12 (e : Evidence) :
    review check_151546df6503_12 e = .recorded ↔ e.scope check_151546df6503_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_151546df6503_12 e = .yes ∧ e.office check_151546df6503_12.handling = .yes ∧
      e.action check_151546df6503_12.handling = .yes :=
  recorded_iff check_151546df6503_12 e
example : tests check_151546df6503_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第二十一条（节选）　选举领导小组的人选，由街道办事处提名，与居民会议协商确定。
明列事项的承办核对
-/
def check_28a1b24ab163_21 : Rule :=
  ⟨"选举领导小组的人选", .matter, "街道办事处提名，与居民会议协商确定"⟩
theorem rule_28a1b24ab163_21 (e : Evidence) :
    review check_28a1b24ab163_21 e = .recorded ↔ e.scope check_28a1b24ab163_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_28a1b24ab163_21 e = .yes ∧ e.office check_28a1b24ab163_21.handling = .yes ∧
      e.action check_28a1b24ab163_21.handling = .yes :=
  recorded_iff check_28a1b24ab163_21 e
example : tests check_28a1b24ab163_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省《中华人民共和国气象法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612813163953a1
原文节选
第十三条（节选）　向社会公众播发的各类气象预报电视节目，由各级气象主管机构所属的气象台站负责制作提供，并保证其制作质量。
明列事项的承办核对
-/
def check_d23a15aa40df_13 : Rule :=
  ⟨"向社会公众播发的各类气象预报电视节目", .matter, "各级气象主管机构所属的气象台站负责制作提供，并保证其制作质量"⟩
theorem rule_d23a15aa40df_13 (e : Evidence) :
    review check_d23a15aa40df_13 e = .recorded ↔ e.scope check_d23a15aa40df_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d23a15aa40df_13 e = .yes ∧ e.office check_d23a15aa40df_13.handling = .yes ∧
      e.action check_d23a15aa40df_13.handling = .yes :=
  recorded_iff check_d23a15aa40df_13 e
example : tests check_d23a15aa40df_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612882621e3b66
原文节选
第十六条（节选）　省渔业行政主管部门每年应对渔饲料和渔饲料添加剂的质量抽查提出意见，列入全省饲料、饲料添加剂年度质量监督抽查工作计划，由质量技术监督部门会同畜牧、渔业行政主管部门组织进行抽查，并将抽查结果向社会公布。
明列事项的承办核对
-/
def check_9fa4ccb2e777_16 : Rule :=
  ⟨"省渔业行政主管部门每年应对渔饲料和渔饲料添加剂的质量抽查提出意见，列入全省饲料、饲料添加剂年度质量监督抽查工作计划", .matter, "质量技术监督部门会同畜牧、渔业行政主管部门组织进行抽查，并将抽查结果向社会公布"⟩
theorem rule_9fa4ccb2e777_16 (e : Evidence) :
    review check_9fa4ccb2e777_16 e = .recorded ↔ e.scope check_9fa4ccb2e777_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9fa4ccb2e777_16 e = .yes ∧ e.office check_9fa4ccb2e777_16.handling = .yes ∧
      e.action check_9fa4ccb2e777_16.handling = .yes :=
  recorded_iff check_9fa4ccb2e777_16 e
example : tests check_9fa4ccb2e777_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第四条（节选）　市（州）、县（市、区）管的江河、湖泊的防洪规划，由本级水行政主管部门分别依据流域综合规划和区域综合规划会同同级有关部门编制，报同级人民政府批准，并报上一级人民政府水行政主管部门备案。
明列事项的承办核对
-/
def check_45377f78dd0a_4 : Rule :=
  ⟨"市（州）、县（市、区）管的江河、湖泊的防洪规划", .matter, "本级水行政主管部门分别依据流域综合规划和区域综合规划会同同级有关部门编制，报同级人民政府批准，并报上一级人民政府水行政主管部门备案"⟩
theorem rule_45377f78dd0a_4 (e : Evidence) :
    review check_45377f78dd0a_4 e = .recorded ↔ e.scope check_45377f78dd0a_4.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_45377f78dd0a_4 e = .yes ∧ e.office check_45377f78dd0a_4.handling = .yes ∧
      e.action check_45377f78dd0a_4.handling = .yes :=
  recorded_iff check_45377f78dd0a_4 e
example : tests check_45377f78dd0a_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省人民代表大会常务委员会任免国家机关工作人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fada018359f560143674
原文节选
第七条（节选）　设区的市、自治州的人民检察院检察长在本级人民代表大会选出或者罢免职务后，由省人民检察院检察长提请省人民代表大会常务委员会批准任免。
所列节点之后的承办核对
-/
def check_18882679a19f_7 : Rule :=
  ⟨"设区的市、自治州的人民检察院检察长在本级人民代表大会选出或者罢免职务后", .later, "省人民检察院检察长提请省人民代表大会常务委员会批准任免"⟩
theorem rule_18882679a19f_7 (e : Evidence) :
    review check_18882679a19f_7 e = .recorded ↔ e.scope check_18882679a19f_7.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_18882679a19f_7 e = .yes ∧ e.office check_18882679a19f_7.handling = .yes ∧
      e.action check_18882679a19f_7.handling = .yes :=
  recorded_iff check_18882679a19f_7 e
example : tests check_18882679a19f_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第十六条（节选）　基层供销合作社理事会成员、监事会成员或者监事，由社员大会从本社社员中选举产生。
明列事项的承办核对
-/
def check_cb02cc99a150_16 : Rule :=
  ⟨"基层供销合作社理事会成员、监事会成员或者监事", .matter, "社员大会从本社社员中选举产生"⟩
theorem rule_cb02cc99a150_16 (e : Evidence) :
    review check_cb02cc99a150_16 e = .recorded ↔ e.scope check_cb02cc99a150_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_cb02cc99a150_16 e = .yes ∧ e.office check_cb02cc99a150_16.handling = .yes ∧
      e.action check_cb02cc99a150_16.handling = .yes :=
  recorded_iff check_cb02cc99a150_16 e
example : tests check_cb02cc99a150_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省保护和奖励见义勇为条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd5c4017a74bd177105e6
原文节选
第十四条（节选）　参加了工伤保险的，经县以上劳动鉴定机构确认和评定伤残等级，由社会保险部门按有关规定给予工伤保险待遇。
明列事项的承办核对
-/
def check_4596a561c399_14 : Rule :=
  ⟨"参加了工伤保险的，经县以上劳动鉴定机构确认和评定伤残等级", .matter, "社会保险部门按有关规定给予工伤保险待遇"⟩
theorem rule_4596a561c399_14 (e : Evidence) :
    review check_4596a561c399_14 e = .recorded ↔ e.scope check_4596a561c399_14.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_4596a561c399_14 e = .yes ∧ e.office check_4596a561c399_14.handling = .yes ∧
      e.action check_4596a561c399_14.handling = .yes :=
  recorded_iff check_4596a561c399_14 e
example : tests check_4596a561c399_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省公民旁听省人民代表大会及其常务委员会会议规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0b8104325fc
原文节选
第六条（节选）　旁听公民凭有效身份证件，由工作人员组织有序入场，佩戴旁听证件并在旁听席就座。
明列事项的承办核对
-/
def check_b5e5433c1ca5_6 : Rule :=
  ⟨"旁听公民凭有效身份证件", .matter, "工作人员组织有序入场，佩戴旁听证件并在旁听席就座"⟩
theorem rule_b5e5433c1ca5_6 (e : Evidence) :
    review check_b5e5433c1ca5_6 e = .recorded ↔ e.scope check_b5e5433c1ca5_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b5e5433c1ca5_6 e = .yes ∧ e.office check_b5e5433c1ca5_6.handling = .yes ∧
      e.action check_b5e5433c1ca5_6.handling = .yes :=
  recorded_iff check_b5e5433c1ca5_6 e
example : tests check_b5e5433c1ca5_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省公民旁听省人民代表大会及其常务委员会会议规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0b8104325fc
原文节选
第八条（节选）　旁听公民在座谈会上提出的建议意见，以会议简报形式分送相关部门，由相关部门及时梳理研究，必要时将处理情况反馈旁听公民。
明列事项的承办核对
-/
def check_b5e5433c1ca5_8 : Rule :=
  ⟨"旁听公民在座谈会上提出的建议意见，以会议简报形式分送相关部门", .matter, "相关部门及时梳理研究，必要时将处理情况反馈旁听公民"⟩
theorem rule_b5e5433c1ca5_8 (e : Evidence) :
    review check_b5e5433c1ca5_8 e = .recorded ↔ e.scope check_b5e5433c1ca5_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b5e5433c1ca5_8 e = .yes ∧ e.office check_b5e5433c1ca5_8.handling = .yes ∧
      e.action check_b5e5433c1ca5_8.handling = .yes :=
  recorded_iff check_b5e5433c1ca5_8 e
example : tests check_b5e5433c1ca5_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省农村机电提灌管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288573c53d53
原文节选
第三十二条（节选）　国有农村机电提灌站的设备及其附属设施，由农业机械主管部门设置的农村机电提灌站负责管护。
明列事项的承办核对
-/
def check_b6471b7a2ca4_32 : Rule :=
  ⟨"国有农村机电提灌站的设备及其附属设施", .matter, "农业机械主管部门设置的农村机电提灌站负责管护"⟩
theorem rule_b6471b7a2ca4_32 (e : Evidence) :
    review check_b6471b7a2ca4_32 e = .recorded ↔ e.scope check_b6471b7a2ca4_32.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b6471b7a2ca4_32 e = .yes ∧ e.office check_b6471b7a2ca4_32.handling = .yes ∧
      e.action check_b6471b7a2ca4_32.handling = .yes :=
  recorded_iff check_b6471b7a2ca4_32 e
example : tests check_b6471b7a2ca4_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第十九条（节选）　（八）个人所有的古树名木，由个人负责养护。
明列事项的承办核对
-/
def check_b4d576b45b1a_19 : Rule :=
  ⟨"（八）个人所有的古树名木", .matter, "个人负责养护"⟩
theorem rule_b4d576b45b1a_19 (e : Evidence) :
    review check_b4d576b45b1a_19 e = .recorded ↔ e.scope check_b4d576b45b1a_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b4d576b45b1a_19 e = .yes ∧ e.office check_b4d576b45b1a_19.handling = .yes ∧
      e.action check_b4d576b45b1a_19.handling = .yes :=
  recorded_iff check_b4d576b45b1a_19 e
example : tests check_b4d576b45b1a_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第二十七条（节选）　房地产价格评估机构选定或者确定后，由房屋征收部门作为委托人，向房地产价格评估机构出具房屋征收评估委托书，并与其签订房屋征收评估委托合同。
所列节点之后的承办核对
-/
def check_22082081f069_27 : Rule :=
  ⟨"房地产价格评估机构选定或者确定后", .later, "房屋征收部门作为委托人，向房地产价格评估机构出具房屋征收评估委托书，并与其签订房屋征收评估委托合同"⟩
theorem rule_22082081f069_27 (e : Evidence) :
    review check_22082081f069_27 e = .recorded ↔ e.scope check_22082081f069_27.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_22082081f069_27 e = .yes ∧ e.office check_22082081f069_27.handling = .yes ∧
      e.action check_22082081f069_27.handling = .yes :=
  recorded_iff check_22082081f069_27 e
example : tests check_22082081f069_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《四川省大中型水利水电工程移民工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128154f245607
原文节选
第四十三条（节选）　移民后期扶持项目建成后，由项目审批单位根据项目类型组织相关单位进行验收确认，并按照规定移交管理。
所列节点之后的承办核对
-/
def check_eec87d4dc73c_43 : Rule :=
  ⟨"移民后期扶持项目建成后", .later, "项目审批单位根据项目类型组织相关单位进行验收确认，并按照规定移交管理"⟩
theorem rule_eec87d4dc73c_43 (e : Evidence) :
    review check_eec87d4dc73c_43 e = .recorded ↔ e.scope check_eec87d4dc73c_43.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_eec87d4dc73c_43 e = .yes ∧ e.office check_eec87d4dc73c_43.handling = .yes ∧
      e.action check_eec87d4dc73c_43.handling = .yes :=
  recorded_iff check_eec87d4dc73c_43 e
example : tests check_eec87d4dc73c_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《四川省宪法宣誓制度实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01631ed6259240fa
原文节选
第十三条（节选）　自治州、设区的市、县（市、区）人民代表大会常务委员会任命的本级人民法院审判委员会委员、庭长、副庭长、审判员的宪法宣誓仪式，由本级人民代表大会常务委员会主任会议或者本级人民法院组织。
明列事项的承办核对
-/
def check_26a56d2cdbd4_13 : Rule :=
  ⟨"自治州、设区的市、县（市、区）人民代表大会常务委员会任命的本级人民法院审判委员会委员、庭长、副庭长、审判员的宪法宣誓仪式", .matter, "本级人民代表大会常务委员会主任会议或者本级人民法院组织"⟩
theorem rule_26a56d2cdbd4_13 (e : Evidence) :
    review check_26a56d2cdbd4_13 e = .recorded ↔ e.scope check_26a56d2cdbd4_13.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_26a56d2cdbd4_13 e = .yes ∧ e.office check_26a56d2cdbd4_13.handling = .yes ∧
      e.action check_26a56d2cdbd4_13.handling = .yes :=
  recorded_iff check_26a56d2cdbd4_13 e
example : tests check_26a56d2cdbd4_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第三十八条（节选）　在劳动关系存续期间，一级至四级工伤职工本人自愿的，由用人单位和个人以伤残津贴为基数缴纳职工基本养老保险费。
明示前提的承办核对
-/
def check_0b3ea3538ae3_38 : Rule :=
  ⟨"在劳动关系存续期间，一级至四级工伤职工本人自愿的", .ifCase, "用人单位和个人以伤残津贴为基数缴纳职工基本养老保险费"⟩
theorem rule_0b3ea3538ae3_38 (e : Evidence) :
    review check_0b3ea3538ae3_38 e = .recorded ↔ e.scope check_0b3ea3538ae3_38.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_0b3ea3538ae3_38 e = .yes ∧ e.office check_0b3ea3538ae3_38.handling = .yes ∧
      e.action check_0b3ea3538ae3_38.handling = .yes :=
  recorded_iff check_0b3ea3538ae3_38 e
example : tests check_0b3ea3538ae3_38 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128732275311b
原文节选
第十九条（节选）　（二）使用原有宅基地、村内空闲地的，由乡级人民政府根据村镇规划和土地利用规划批准。
明示前提的承办核对
-/
def check_2ae89507143a_19 : Rule :=
  ⟨"（二）使用原有宅基地、村内空闲地的", .ifCase, "乡级人民政府根据村镇规划和土地利用规划批准"⟩
theorem rule_2ae89507143a_19 (e : Evidence) :
    review check_2ae89507143a_19 e = .recorded ↔ e.scope check_2ae89507143a_19.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2ae89507143a_19 e = .yes ∧ e.office check_2ae89507143a_19.handling = .yes ∧
      e.action check_2ae89507143a_19.handling = .yes :=
  recorded_iff check_2ae89507143a_19 e
example : tests check_2ae89507143a_19 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省植物检疫条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7aab7f3e9c
原文节选
第四十三条（节选）　本条例具体应用中的问题，由省农业农村主管部门、林业草原主管部门负责解释。
明列事项的承办核对
-/
def check_e3255757ff90_43 : Rule :=
  ⟨"本条例具体应用中的问题", .matter, "省农业农村主管部门、林业草原主管部门负责解释"⟩
theorem rule_e3255757ff90_43 (e : Evidence) :
    review check_e3255757ff90_43 e = .recorded ↔ e.scope check_e3255757ff90_43.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_e3255757ff90_43 e = .yes ∧ e.office check_e3255757ff90_43.handling = .yes ∧
      e.action check_e3255757ff90_43.handling = .yes :=
  recorded_iff check_e3255757ff90_43 e
example : tests check_e3255757ff90_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第四十四条（节选）　从公共供水管网取用规模以上水量的单位，实行计划用水管理，由县级以上地方各级人民政府有关主管部门下达用水计划。
明列事项的承办核对
-/
def check_f870708159c4_44 : Rule :=
  ⟨"从公共供水管网取用规模以上水量的单位，实行计划用水管理", .matter, "县级以上地方各级人民政府有关主管部门下达用水计划"⟩
theorem rule_f870708159c4_44 (e : Evidence) :
    review check_f870708159c4_44 e = .recorded ↔ e.scope check_f870708159c4_44.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_f870708159c4_44 e = .yes ∧ e.office check_f870708159c4_44.handling = .yes ∧
      e.action check_f870708159c4_44.handling = .yes :=
  recorded_iff check_f870708159c4_44 e
example : tests check_f870708159c4_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第四十二条（节选）　业主委员会成员资格终止或者被罢免的，由业主委员会依照业主大会议事规则增补、公示，并向业主大会、街道办事处（乡镇人民政府）报告。
明示前提的承办核对
-/
def check_c3961b007c34_42 : Rule :=
  ⟨"业主委员会成员资格终止或者被罢免的", .ifCase, "业主委员会依照业主大会议事规则增补、公示，并向业主大会、街道办事处（乡镇人民政府）报告"⟩
theorem rule_c3961b007c34_42 (e : Evidence) :
    review check_c3961b007c34_42 e = .recorded ↔ e.scope check_c3961b007c34_42.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_c3961b007c34_42 e = .yes ∧ e.office check_c3961b007c34_42.handling = .yes ∧
      e.action check_c3961b007c34_42.handling = .yes :=
  recorded_iff check_c3961b007c34_42 e
example : tests check_c3961b007c34_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省统计管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c90d38070dbc
原文节选
第二十一条（节选）　国家普查，由地方各级人民政府统一领导并组织统计机构和有关部门共同实施。
明列事项的承办核对
-/
def check_931a7814ace7_21 : Rule :=
  ⟨"国家普查", .matter, "地方各级人民政府统一领导并组织统计机构和有关部门共同实施"⟩
theorem rule_931a7814ace7_21 (e : Evidence) :
    review check_931a7814ace7_21 e = .recorded ↔ e.scope check_931a7814ace7_21.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_931a7814ace7_21 e = .yes ∧ e.office check_931a7814ace7_21.handling = .yes ∧
      e.action check_931a7814ace7_21.handling = .yes :=
  recorded_iff check_931a7814ace7_21 e
example : tests check_931a7814ace7_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第四十条（节选）　各项绿化资金，除财政拨款外，均纳入预算外资金管理，实行财政专户储存，由财政、银行、绿化委员会监督使用，专项用于绿化事业。
明列事项的承办核对
-/
def check_1da57659e7a6_40 : Rule :=
  ⟨"各项绿化资金，除财政拨款外，均纳入预算外资金管理，实行财政专户储存", .matter, "财政、银行、绿化委员会监督使用，专项用于绿化事业"⟩
theorem rule_1da57659e7a6_40 (e : Evidence) :
    review check_1da57659e7a6_40 e = .recorded ↔ e.scope check_1da57659e7a6_40.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1da57659e7a6_40 e = .yes ∧ e.office check_1da57659e7a6_40.handling = .yes ∧
      e.action check_1da57659e7a6_40.handling = .yes :=
  recorded_iff check_1da57659e7a6_40 e
example : tests check_1da57659e7a6_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930063dfb64209
原文节选
第四十一条（节选）　义务植树所需苗木费、管护费，由林权所有单位自行解决。
明列事项的承办核对
-/
def check_1da57659e7a6_41 : Rule :=
  ⟨"义务植树所需苗木费、管护费", .matter, "林权所有单位自行解决"⟩
theorem rule_1da57659e7a6_41 (e : Evidence) :
    review check_1da57659e7a6_41 e = .recorded ↔ e.scope check_1da57659e7a6_41.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_1da57659e7a6_41 e = .yes ∧ e.office check_1da57659e7a6_41.handling = .yes ∧
      e.action check_1da57659e7a6_41.handling = .yes :=
  recorded_iff check_1da57659e7a6_41 e
example : tests check_1da57659e7a6_41 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省职工代表大会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281dab745ef4
原文节选
第二十三条（节选）　职工代表大会闭会期间，需要临时解决的重要间题，由企业、事业单位工会委员会召集职工代表团（组）长和专门工作小组负责人联席会议，协商处理，并向下一次职工代表大会报告予以确认。
明列事项的承办核对
-/
def check_74559b725473_23 : Rule :=
  ⟨"职工代表大会闭会期间，需要临时解决的重要间题", .matter, "企业、事业单位工会委员会召集职工代表团（组）长和专门工作小组负责人联席会议，协商处理，并向下一次职工代表大会报告予以确认"⟩
theorem rule_74559b725473_23 (e : Evidence) :
    review check_74559b725473_23 e = .recorded ↔ e.scope check_74559b725473_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_74559b725473_23 e = .yes ∧ e.office check_74559b725473_23.handling = .yes ∧
      e.action check_74559b725473_23.handling = .yes :=
  recorded_iff check_74559b725473_23 e
example : tests check_74559b725473_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第五条（节选）　在蚕种生产、经营、质量管理和科学研究、技术推广等工作中成绩显著的单位和个人，由县级以上地方人民政府按规定给予表彰或者奖励。
明列事项的承办核对
-/
def check_d25c6b33b03c_5 : Rule :=
  ⟨"在蚕种生产、经营、质量管理和科学研究、技术推广等工作中成绩显著的单位和个人", .matter, "县级以上地方人民政府按规定给予表彰或者奖励"⟩
theorem rule_d25c6b33b03c_5 (e : Evidence) :
    review check_d25c6b33b03c_5 e = .recorded ↔ e.scope check_d25c6b33b03c_5.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d25c6b33b03c_5 e = .yes ∧ e.office check_d25c6b33b03c_5.handling = .yes ∧
      e.action check_d25c6b33b03c_5.handling = .yes :=
  recorded_iff check_d25c6b33b03c_5 e
example : tests check_d25c6b33b03c_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省蚕种管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0166c29d49280b1f
原文节选
第二十二条（节选）　普通蚕种的经营实行合同定购，由蚕种生产单位与蚕种经营单位签订销售合同，纳入各级蚕种机构的产销计划管理。
明列事项的承办核对
-/
def check_d25c6b33b03c_22 : Rule :=
  ⟨"普通蚕种的经营实行合同定购", .matter, "蚕种生产单位与蚕种经营单位签订销售合同，纳入各级蚕种机构的产销计划管理"⟩
theorem rule_d25c6b33b03c_22 (e : Evidence) :
    review check_d25c6b33b03c_22 e = .recorded ↔ e.scope check_d25c6b33b03c_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d25c6b33b03c_22 e = .yes ∧ e.office check_d25c6b33b03c_22.handling = .yes ∧
      e.action check_d25c6b33b03c_22.handling = .yes :=
  recorded_iff check_d25c6b33b03c_22 e
example : tests check_d25c6b33b03c_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823b5c565d9
原文节选
第十二条（节选）　尚未建立工会的企业，由职工推举的代表与企业签订。
明列事项的承办核对
-/
def check_88b13df21348_12 : Rule :=
  ⟨"尚未建立工会的企业", .matter, "职工推举的代表与企业签订"⟩
theorem rule_88b13df21348_12 (e : Evidence) :
    review check_88b13df21348_12 e = .recorded ↔ e.scope check_88b13df21348_12.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_88b13df21348_12 e = .yes ∧ e.office check_88b13df21348_12.handling = .yes ∧
      e.action check_88b13df21348_12.handling = .yes :=
  recorded_iff check_88b13df21348_12 e
example : tests check_88b13df21348_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省非税收入征收管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128248ca366ce
原文节选
第十六条（节选）　跨行政区域征收非税收入的执收单位，由涉及的相关人民政府协商确定，或者报请共同的上一级人民政府确定。
明列事项的承办核对
-/
def check_9285a0a8458d_16 : Rule :=
  ⟨"跨行政区域征收非税收入的执收单位", .matter, "涉及的相关人民政府协商确定，或者报请共同的上一级人民政府确定"⟩
theorem rule_9285a0a8458d_16 (e : Evidence) :
    review check_9285a0a8458d_16 e = .recorded ↔ e.scope check_9285a0a8458d_16.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9285a0a8458d_16 e = .yes ∧ e.office check_9285a0a8458d_16.handling = .yes ∧
      e.action check_9285a0a8458d_16.handling = .yes :=
  recorded_iff check_9285a0a8458d_16 e
example : tests check_9285a0a8458d_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省预防控制狂犬病条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f41e17ebc
原文节选
第十七条（节选）　凡连续3年经省考核达到基本消灭狂犬病标准的县（市、区），由省人民政府给予表彰。
明列事项的承办核对
-/
def check_875c5f4972a4_17 : Rule :=
  ⟨"凡连续3年经省考核达到基本消灭狂犬病标准的县（市、区）", .matter, "省人民政府给予表彰"⟩
theorem rule_875c5f4972a4_17 (e : Evidence) :
    review check_875c5f4972a4_17 e = .recorded ↔ e.scope check_875c5f4972a4_17.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_875c5f4972a4_17 e = .yes ∧ e.office check_875c5f4972a4_17.handling = .yes ∧
      e.action check_875c5f4972a4_17.handling = .yes :=
  recorded_iff check_875c5f4972a4_17 e
example : tests check_875c5f4972a4_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《四川省风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7c4af3487a
原文节选
第六条（节选）　省内跨行政区域的风景名胜区管理机构的设置，由省人民政府林业草原主管部门会同有关部门按规定确定。
明列事项的承办核对
-/
def check_176ca4b79cef_6 : Rule :=
  ⟨"省内跨行政区域的风景名胜区管理机构的设置", .matter, "省人民政府林业草原主管部门会同有关部门按规定确定"⟩
theorem rule_176ca4b79cef_6 (e : Evidence) :
    review check_176ca4b79cef_6 e = .recorded ↔ e.scope check_176ca4b79cef_6.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_176ca4b79cef_6 e = .yes ∧ e.office check_176ca4b79cef_6.handling = .yes ∧
      e.action check_176ca4b79cef_6.handling = .yes :=
  recorded_iff check_176ca4b79cef_6 e
example : tests check_176ca4b79cef_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
