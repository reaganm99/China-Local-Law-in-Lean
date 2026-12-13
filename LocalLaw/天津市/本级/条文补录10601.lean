import LocalLaw.HandlingStages

/- 按原文核对同一事项、所列前件或办理节点，以及“由”字后的承办主体与具体办理记录。
外部先核明适用范围、完整条件和例外。具体时间、期限与是否包含边界按原文另核。
事项句不推定时间要求。有办理记录不推定整条已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.HandlingStages
open LocalLaw.Conditional (Fact)

/- 《天津市义务植树条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bcb44b2f7d
原文节选
第二十三条（节选）　在义务植树活动中做出显著成绩或者捐资支持义务植树的，由市和区、县人民政府或者义务植树主管部门给予表彰和奖励。
明示前提的承办核对
-/
def check_89eb8488d368_23 : Rule :=
  ⟨"在义务植树活动中做出显著成绩或者捐资支持义务植树的", .ifCase, "市和区、县人民政府或者义务植树主管部门给予表彰和奖励"⟩
theorem rule_89eb8488d368_23 (e : Evidence) :
    review check_89eb8488d368_23 e = .recorded ↔ e.scope check_89eb8488d368_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_89eb8488d368_23 e = .yes ∧ e.office check_89eb8488d368_23.handling = .yes ∧
      e.action check_89eb8488d368_23.handling = .yes :=
  recorded_iff check_89eb8488d368_23 e
example : tests check_89eb8488d368_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbe413ee2e03
原文节选
第十条（节选）　市人大常委会主任因为健康情况不能工作或者缺位的时候，由市人大常委会在副主任中推选一人代理主任的职务，直到主任恢复健康或者市人民代表大会选出新的主任为止。
明列事项的承办核对
-/
def check_989fe93b7488_10 : Rule :=
  ⟨"市人大常委会主任因为健康情况不能工作或者缺位的时候", .matter, "市人大常委会在副主任中推选一人代理主任的职务，直到主任恢复健康或者市人民代表大会选出新的主任为止"⟩
theorem rule_989fe93b7488_10 (e : Evidence) :
    review check_989fe93b7488_10 e = .recorded ↔ e.scope check_989fe93b7488_10.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_989fe93b7488_10 e = .yes ∧ e.office check_989fe93b7488_10.handling = .yes ∧
      e.action check_989fe93b7488_10.handling = .yes :=
  recorded_iff check_989fe93b7488_10 e
example : tests check_989fe93b7488_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第二十九条（节选）　执法检查报告经市人大常委会会议审议后修改完善，连同审议意见，由市人大常委会办公厅送交市人民政府、市监察委员会、市高级人民法院或者市人民检察院研究处理。
明列事项的承办核对
-/
def check_9b878f7b56ad_29 : Rule :=
  ⟨"执法检查报告经市人大常委会会议审议后修改完善，连同审议意见", .matter, "市人大常委会办公厅送交市人民政府、市监察委员会、市高级人民法院或者市人民检察院研究处理"⟩
theorem rule_9b878f7b56ad_29 (e : Evidence) :
    review check_9b878f7b56ad_29 e = .recorded ↔ e.scope check_9b878f7b56ad_29.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9b878f7b56ad_29 e = .yes ∧ e.office check_9b878f7b56ad_29.handling = .yes ∧
      e.action check_9b878f7b56ad_29.handling = .yes :=
  recorded_iff check_9b878f7b56ad_29 e
example : tests check_9b878f7b56ad_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市人民代表大会常务委员会讨论、决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01683590ee2e0852
原文节选
第八条（节选）　市人民政府、市高级人民法院、市人民检察院、市人大各专门委员会，向市人大常委会提出讨论、决定重大事项的议案，由市人大常委会主任会议决定提请常委会会议审议，或者先交市人大有关专门委员会审议、提出报告，再提请常委会会议审议。
明列事项的承办核对
-/
def check_d4c2df3fc5cd_8 : Rule :=
  ⟨"市人民政府、市高级人民法院、市人民检察院、市人大各专门委员会，向市人大常委会提出讨论、决定重大事项的议案", .matter, "市人大常委会主任会议决定提请常委会会议审议，或者先交市人大有关专门委员会审议、提出报告，再提请常委会会议审议"⟩
theorem rule_d4c2df3fc5cd_8 (e : Evidence) :
    review check_d4c2df3fc5cd_8 e = .recorded ↔ e.scope check_d4c2df3fc5cd_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d4c2df3fc5cd_8 e = .yes ∧ e.office check_d4c2df3fc5cd_8.handling = .yes ∧
      e.action check_d4c2df3fc5cd_8.handling = .yes :=
  recorded_iff check_d4c2df3fc5cd_8 e
example : tests check_d4c2df3fc5cd_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第四十四条（节选）　各专门委员会主任委员、副主任委员和委员的人选，由主席团在代表中提名。
明列事项的承办核对
-/
def check_afc2181346ad_44 : Rule :=
  ⟨"各专门委员会主任委员、副主任委员和委员的人选", .matter, "主席团在代表中提名"⟩
theorem rule_afc2181346ad_44 (e : Evidence) :
    review check_afc2181346ad_44 e = .recorded ↔ e.scope check_afc2181346ad_44.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_afc2181346ad_44 e = .yes ∧ e.office check_afc2181346ad_44.handling = .yes ∧
      e.action check_afc2181346ad_44.handling = .yes :=
  recorded_iff check_afc2181346ad_44 e
example : tests check_afc2181346ad_44 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市公共消防设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181922895160192799bd23478c6
原文节选
第十八条（节选）　农村地区设有生产生活供水管网的，由所在区人民政府组织水务、农业农村等部门按照相关标准设置室外消火栓。
明示前提的承办核对
-/
def check_dfe24e93943f_18 : Rule :=
  ⟨"农村地区设有生产生活供水管网的", .ifCase, "所在区人民政府组织水务、农业农村等部门按照相关标准设置室外消火栓"⟩
theorem rule_dfe24e93943f_18 (e : Evidence) :
    review check_dfe24e93943f_18 e = .recorded ↔ e.scope check_dfe24e93943f_18.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_dfe24e93943f_18 e = .yes ∧ e.office check_dfe24e93943f_18.handling = .yes ∧
      e.action check_dfe24e93943f_18.handling = .yes :=
  recorded_iff check_dfe24e93943f_18 e
example : tests check_dfe24e93943f_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第五十四条（节选）　对当选代表的代表资格经依法确认后，由区人民代表大会常务委员会或者乡、民族乡、镇人民代表大会主席团颁发代表证。
所列节点之后的承办核对
-/
def check_6c08b68ed8d9_54 : Rule :=
  ⟨"对当选代表的代表资格经依法确认后", .later, "区人民代表大会常务委员会或者乡、民族乡、镇人民代表大会主席团颁发代表证"⟩
theorem rule_6c08b68ed8d9_54 (e : Evidence) :
    review check_6c08b68ed8d9_54 e = .recorded ↔ e.scope check_6c08b68ed8d9_54.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_6c08b68ed8d9_54 e = .yes ∧ e.office check_6c08b68ed8d9_54.handling = .yes ∧
      e.action check_6c08b68ed8d9_54.handling = .yes :=
  recorded_iff check_6c08b68ed8d9_54 e
example : tests check_6c08b68ed8d9_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .differentStage, .differentStage, .recorded, .pending] := by rfl

/- 《天津市历史风貌建筑保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebffaec346638
原文节选
第九条（节选）　历史风貌建筑的保护利用、腾迁、整理等工作，由市人民政府授权的历史风貌建筑整理机构组织实施。
明列事项的承办核对
-/
def check_69180cb24895_9 : Rule :=
  ⟨"历史风貌建筑的保护利用、腾迁、整理等工作", .matter, "市人民政府授权的历史风貌建筑整理机构组织实施"⟩
theorem rule_69180cb24895_9 (e : Evidence) :
    review check_69180cb24895_9 e = .recorded ↔ e.scope check_69180cb24895_9.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_69180cb24895_9 e = .yes ∧ e.office check_69180cb24895_9.handling = .yes ∧
      e.action check_69180cb24895_9.handling = .yes :=
  recorded_iff check_69180cb24895_9 e
example : tests check_69180cb24895_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市图书报刊管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcca493b3b8a
原文节选
第八条（节选）　报刊出版单位登记后未出版报刊满九十日或者停刊满一百八十日的，由市出版行政部门注销登记，并报国务院出版行政部门备案。
明示前提的承办核对
-/
def check_b45572ad6059_8 : Rule :=
  ⟨"报刊出版单位登记后未出版报刊满九十日或者停刊满一百八十日的", .ifCase, "市出版行政部门注销登记，并报国务院出版行政部门备案"⟩
theorem rule_b45572ad6059_8 (e : Evidence) :
    review check_b45572ad6059_8 e = .recorded ↔ e.scope check_b45572ad6059_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_b45572ad6059_8 e = .yes ∧ e.office check_b45572ad6059_8.handling = .yes ∧
      e.action check_b45572ad6059_8.handling = .yes :=
  recorded_iff check_b45572ad6059_8 e
example : tests check_b45572ad6059_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第二十三条（节选）　涉及地下设施与周边地区设施相互联通的，由城乡规划主管部门在规划设计条件中予以明确。
明示前提的承办核对
-/
def check_d03b7849f840_23 : Rule :=
  ⟨"涉及地下设施与周边地区设施相互联通的", .ifCase, "城乡规划主管部门在规划设计条件中予以明确"⟩
theorem rule_d03b7849f840_23 (e : Evidence) :
    review check_d03b7849f840_23 e = .recorded ↔ e.scope check_d03b7849f840_23.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_d03b7849f840_23 e = .yes ∧ e.office check_d03b7849f840_23.handling = .yes ∧
      e.action check_d03b7849f840_23.handling = .yes :=
  recorded_iff check_d03b7849f840_23 e
example : tests check_d03b7849f840_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第八条（节选）　城市道路的远期、近期建设规划和年度建设计划，由城市道路管理部门依据交通发展的需求编制草案，报市建设行政主管部门审批。
明列事项的承办核对
-/
def check_8bb03f697d33_8 : Rule :=
  ⟨"城市道路的远期、近期建设规划和年度建设计划", .matter, "城市道路管理部门依据交通发展的需求编制草案，报市建设行政主管部门审批"⟩
theorem rule_8bb03f697d33_8 (e : Evidence) :
    review check_8bb03f697d33_8 e = .recorded ↔ e.scope check_8bb03f697d33_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8bb03f697d33_8 e = .yes ∧ e.office check_8bb03f697d33_8.handling = .yes ∧
      e.action check_8bb03f697d33_8.handling = .yes :=
  recorded_iff check_8bb03f697d33_8 e
example : tests check_8bb03f697d33_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市城镇企业职工养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef89a2ae42ea5
原文节选
第八条（节选）　（二）职工按照本人工资的百分之八缴纳，由所在单位按月在职工工资中代为扣缴。
明列事项的承办核对
-/
def check_8f06f2d45a09_8 : Rule :=
  ⟨"（二）职工按照本人工资的百分之八缴纳", .matter, "所在单位按月在职工工资中代为扣缴"⟩
theorem rule_8f06f2d45a09_8 (e : Evidence) :
    review check_8f06f2d45a09_8 e = .recorded ↔ e.scope check_8f06f2d45a09_8.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_8f06f2d45a09_8 e = .yes ∧ e.office check_8f06f2d45a09_8.handling = .yes ∧
      e.action check_8f06f2d45a09_8.handling = .yes :=
  recorded_iff check_8f06f2d45a09_8 e
example : tests check_8f06f2d45a09_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第三十条（节选）　国家批准的本市年森林采伐限额，由市人民政府下达到区、县人民政府和铁路、公路、城市绿化主管部门。
明列事项的承办核对
-/
def check_2e2c415bb730_30 : Rule :=
  ⟨"国家批准的本市年森林采伐限额", .matter, "市人民政府下达到区、县人民政府和铁路、公路、城市绿化主管部门"⟩
theorem rule_2e2c415bb730_30 (e : Evidence) :
    review check_2e2c415bb730_30 e = .recorded ↔ e.scope check_2e2c415bb730_30.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_2e2c415bb730_30 e = .yes ∧ e.office check_2e2c415bb730_30.handling = .yes ∧
      e.action check_2e2c415bb730_30.handling = .yes :=
  recorded_iff check_2e2c415bb730_30 e
example : tests check_2e2c415bb730_30 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第二十二条（节选）　民办学校教师的职称评审，由区、县以上教育行政部门、人力资源和社会保障行政部门在规定的职权范围内与公办学校同批次组织实施。
明列事项的承办核对
-/
def check_34d0618c519f_22 : Rule :=
  ⟨"民办学校教师的职称评审", .matter, "区、县以上教育行政部门、人力资源和社会保障行政部门在规定的职权范围内与公办学校同批次组织实施"⟩
theorem rule_34d0618c519f_22 (e : Evidence) :
    review check_34d0618c519f_22 e = .recorded ↔ e.scope check_34d0618c519f_22.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_34d0618c519f_22 e = .yes ∧ e.office check_34d0618c519f_22.handling = .yes ∧
      e.action check_34d0618c519f_22.handling = .yes :=
  recorded_iff check_34d0618c519f_22 e
example : tests check_34d0618c519f_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbcc0bf826c2
原文节选
第四十八条（节选）　因经营者责任引起的消费争议，消费者为解决该争议而产生的交通费、邮寄费、运输费、误工费等合理费用，由经营者承担。
明列事项的承办核对
-/
def check_25aa9dd86caf_48 : Rule :=
  ⟨"因经营者责任引起的消费争议，消费者为解决该争议而产生的交通费、邮寄费、运输费、误工费等合理费用", .matter, "经营者承担"⟩
theorem rule_25aa9dd86caf_48 (e : Evidence) :
    review check_25aa9dd86caf_48 e = .recorded ↔ e.scope check_25aa9dd86caf_48.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_25aa9dd86caf_48 e = .yes ∧ e.office check_25aa9dd86caf_48.handling = .yes ∧
      e.action check_25aa9dd86caf_48.handling = .yes :=
  recorded_iff check_25aa9dd86caf_48 e
example : tests check_25aa9dd86caf_48 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市知识产权保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d81e6ec662f0b
原文节选
第四十七条（节选）　侵犯计算机软件著作权同时损害社会公共利益的，由文化和旅游部门依照有关法律、行政法规进行查处。
明示前提的承办核对
-/
def check_9845eba9a994_47 : Rule :=
  ⟨"侵犯计算机软件著作权同时损害社会公共利益的", .ifCase, "文化和旅游部门依照有关法律、行政法规进行查处"⟩
theorem rule_9845eba9a994_47 (e : Evidence) :
    review check_9845eba9a994_47 e = .recorded ↔ e.scope check_9845eba9a994_47.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_9845eba9a994_47 e = .yes ∧ e.office check_9845eba9a994_47.handling = .yes ∧
      e.action check_9845eba9a994_47.handling = .yes :=
  recorded_iff check_9845eba9a994_47 e
example : tests check_9845eba9a994_47 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .differentStage, .pending, .recorded, .recorded, .recorded, .recorded] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第三十四条（节选）　（二）公路用地范围内的绿地，由其养护管理责任单位负责。
明列事项的承办核对
-/
def check_99faa2112e8c_34 : Rule :=
  ⟨"（二）公路用地范围内的绿地", .matter, "其养护管理责任单位负责"⟩
theorem rule_99faa2112e8c_34 (e : Evidence) :
    review check_99faa2112e8c_34 e = .recorded ↔ e.scope check_99faa2112e8c_34.context = .yes ∧ e.sameCase = .yes ∧
      permittedStage check_99faa2112e8c_34 e = .yes ∧ e.office check_99faa2112e8c_34.handling = .yes ∧
      e.action check_99faa2112e8c_34.handling = .yes :=
  recorded_iff check_99faa2112e8c_34 e
example : tests check_99faa2112e8c_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending,
     .noRecord, .pending, .recorded, .recorded, .recorded, .recorded, .recorded, .recorded] := by rfl

end LocalLaw.Supplement
