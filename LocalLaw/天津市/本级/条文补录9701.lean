import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《天津国家自主创新示范区条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8ec8e3282235
原文节选
第四条（节选）　示范区建设应当坚持创新体制机制、发展实体经济、提升开放水平、推动绿色发展，营造崇尚创新、合作协同、开放包容的创新环境，健全以企业为主体、市场为导向、产学研深度融合的创新体系，保护创新主体合法权益，激发全社会创新活力。
应为事项正反记录核对
-/
def check_3a3560ea55e1_4 : Rule :=
  ⟨"示范区建设", .duty, "坚持创新体制机制、发展实体经济、提升开放水平、推动绿色发展，营造崇尚创新、合作协同、开放包容的创新环境，健全以企业为主体、市场为导向、产学研深度融合的创新体系，保护创新主体合法权益，激发全社会创新活力"⟩
theorem rule_3a3560ea55e1_4 (e : Evidence) :
    (review check_3a3560ea55e1_4 e = present check_3a3560ea55e1_4.mode ↔ eligible check_3a3560ea55e1_4 e ∧
      e.confirms check_3a3560ea55e1_4.conduct = .yes ∧ e.refutes check_3a3560ea55e1_4.conduct = .no) ∧
    (review check_3a3560ea55e1_4 e = absent check_3a3560ea55e1_4.mode ↔ eligible check_3a3560ea55e1_4 e ∧
      e.confirms check_3a3560ea55e1_4.conduct = .no ∧ e.refutes check_3a3560ea55e1_4.conduct = .yes) ∧
    (review check_3a3560ea55e1_4 e = .conflict ↔ eligible check_3a3560ea55e1_4 e ∧
      e.confirms check_3a3560ea55e1_4.conduct = .yes ∧ e.refutes check_3a3560ea55e1_4.conduct = .yes) :=
  outcomes check_3a3560ea55e1_4 e
example : tests check_3a3560ea55e1_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第十四条（节选）　申请登记的事项记载于不动产登记簿前，全体申请人提出撤回登记申请的，不动产登记机构应当将登记申请书以及相关材料退还申请人。
应为事项正反记录核对
-/
def check_33d26e8efb13_14 : Rule :=
  ⟨"申请登记的事项记载于不动产登记簿前，全体申请人提出撤回登记申请的，不动产登记机构", .duty, "将登记申请书以及相关材料退还申请人"⟩
theorem rule_33d26e8efb13_14 (e : Evidence) :
    (review check_33d26e8efb13_14 e = present check_33d26e8efb13_14.mode ↔ eligible check_33d26e8efb13_14 e ∧
      e.confirms check_33d26e8efb13_14.conduct = .yes ∧ e.refutes check_33d26e8efb13_14.conduct = .no) ∧
    (review check_33d26e8efb13_14 e = absent check_33d26e8efb13_14.mode ↔ eligible check_33d26e8efb13_14 e ∧
      e.confirms check_33d26e8efb13_14.conduct = .no ∧ e.refutes check_33d26e8efb13_14.conduct = .yes) ∧
    (review check_33d26e8efb13_14 e = .conflict ↔ eligible check_33d26e8efb13_14 e ∧
      e.confirms check_33d26e8efb13_14.conduct = .yes ∧ e.refutes check_33d26e8efb13_14.conduct = .yes) :=
  outcomes check_33d26e8efb13_14 e
example : tests check_33d26e8efb13_14 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaccbfdc6b2c
原文节选
第五十一条（节选）　对符合规定条件的地役权登记，不动产登记机构应当将登记事项分别记载于需役地和供役地的不动产登记簿。
应为事项正反记录核对
-/
def check_33d26e8efb13_51 : Rule :=
  ⟨"对符合规定条件的地役权登记，不动产登记机构", .duty, "将登记事项分别记载于需役地和供役地的不动产登记簿"⟩
theorem rule_33d26e8efb13_51 (e : Evidence) :
    (review check_33d26e8efb13_51 e = present check_33d26e8efb13_51.mode ↔ eligible check_33d26e8efb13_51 e ∧
      e.confirms check_33d26e8efb13_51.conduct = .yes ∧ e.refutes check_33d26e8efb13_51.conduct = .no) ∧
    (review check_33d26e8efb13_51 e = absent check_33d26e8efb13_51.mode ↔ eligible check_33d26e8efb13_51 e ∧
      e.confirms check_33d26e8efb13_51.conduct = .no ∧ e.refutes check_33d26e8efb13_51.conduct = .yes) ∧
    (review check_33d26e8efb13_51 e = .conflict ↔ eligible check_33d26e8efb13_51 e ∧
      e.confirms check_33d26e8efb13_51.conduct = .yes ∧ e.refutes check_33d26e8efb13_51.conduct = .yes) :=
  outcomes check_33d26e8efb13_51 e
example : tests check_33d26e8efb13_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市专利促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199d21b2f4c6224
原文节选
第二十一条（节选）　被授予专利权的单位应当对职务发明创造的发明人或者设计人给予奖励、报酬。
应为事项正反记录核对
-/
def check_2e1a026705c4_21 : Rule :=
  ⟨"被授予专利权的单位", .duty, "对职务发明创造的发明人或者设计人给予奖励、报酬"⟩
theorem rule_2e1a026705c4_21 (e : Evidence) :
    (review check_2e1a026705c4_21 e = present check_2e1a026705c4_21.mode ↔ eligible check_2e1a026705c4_21 e ∧
      e.confirms check_2e1a026705c4_21.conduct = .yes ∧ e.refutes check_2e1a026705c4_21.conduct = .no) ∧
    (review check_2e1a026705c4_21 e = absent check_2e1a026705c4_21.mode ↔ eligible check_2e1a026705c4_21 e ∧
      e.confirms check_2e1a026705c4_21.conduct = .no ∧ e.refutes check_2e1a026705c4_21.conduct = .yes) ∧
    (review check_2e1a026705c4_21 e = .conflict ↔ eligible check_2e1a026705c4_21 e ∧
      e.confirms check_2e1a026705c4_21.conduct = .yes ∧ e.refutes check_2e1a026705c4_21.conduct = .yes) :=
  outcomes check_2e1a026705c4_21 e
example : tests check_2e1a026705c4_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第十五条（节选）　市和相关区人民政府应当合理谋划特色小镇布局，科学定位特色小镇主导产业，加快培育产业特色鲜明、人文气息浓厚、生态环境优美、兼具旅游与社区功能的特色小镇，推进特色小镇多元功能聚合和市场化运作，促进特色小镇规范健康发展。
应为事项正反记录核对
-/
def check_a8975c7c9aa4_15 : Rule :=
  ⟨"市和相关区人民政府", .duty, "合理谋划特色小镇布局，科学定位特色小镇主导产业，加快培育产业特色鲜明、人文气息浓厚、生态环境优美、兼具旅游与社区功能的特色小镇，推进特色小镇多元功能聚合和市场化运作，促进特色小镇规范健康发展"⟩
theorem rule_a8975c7c9aa4_15 (e : Evidence) :
    (review check_a8975c7c9aa4_15 e = present check_a8975c7c9aa4_15.mode ↔ eligible check_a8975c7c9aa4_15 e ∧
      e.confirms check_a8975c7c9aa4_15.conduct = .yes ∧ e.refutes check_a8975c7c9aa4_15.conduct = .no) ∧
    (review check_a8975c7c9aa4_15 e = absent check_a8975c7c9aa4_15.mode ↔ eligible check_a8975c7c9aa4_15 e ∧
      e.confirms check_a8975c7c9aa4_15.conduct = .no ∧ e.refutes check_a8975c7c9aa4_15.conduct = .yes) ∧
    (review check_a8975c7c9aa4_15 e = .conflict ↔ eligible check_a8975c7c9aa4_15 e ∧
      e.confirms check_a8975c7c9aa4_15.conduct = .yes ∧ e.refutes check_a8975c7c9aa4_15.conduct = .yes) :=
  outcomes check_a8975c7c9aa4_15 e
example : tests check_a8975c7c9aa4_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第二十七条（节选）　相关区人力资源社会保障部门应当优化服务，设立创业服务窗口，完善区以下公共就业服务机构创业服务功能，为返乡入乡创业人员就地就近提供政策咨询、社保接续等服务。
应为事项正反记录核对
-/
def check_a8975c7c9aa4_27 : Rule :=
  ⟨"相关区人力资源社会保障部门", .duty, "优化服务，设立创业服务窗口，完善区以下公共就业服务机构创业服务功能，为返乡入乡创业人员就地就近提供政策咨询、社保接续等服务"⟩
theorem rule_a8975c7c9aa4_27 (e : Evidence) :
    (review check_a8975c7c9aa4_27 e = present check_a8975c7c9aa4_27.mode ↔ eligible check_a8975c7c9aa4_27 e ∧
      e.confirms check_a8975c7c9aa4_27.conduct = .yes ∧ e.refutes check_a8975c7c9aa4_27.conduct = .no) ∧
    (review check_a8975c7c9aa4_27 e = absent check_a8975c7c9aa4_27.mode ↔ eligible check_a8975c7c9aa4_27 e ∧
      e.confirms check_a8975c7c9aa4_27.conduct = .no ∧ e.refutes check_a8975c7c9aa4_27.conduct = .yes) ∧
    (review check_a8975c7c9aa4_27 e = .conflict ↔ eligible check_a8975c7c9aa4_27 e ∧
      e.confirms check_a8975c7c9aa4_27.conduct = .yes ∧ e.refutes check_a8975c7c9aa4_27.conduct = .yes) :=
  outcomes check_a8975c7c9aa4_27 e
example : tests check_a8975c7c9aa4_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c790cc9d66537
原文节选
第四十四条（节选）　市和相关区人民政府应当构建简约高效的基层管理体制，科学设置乡镇机构，推行民主议事决策制度和每个行政村设立综合服务站、配备村级事务助理的工作方法，夯实乡村治理基础。
应为事项正反记录核对
-/
def check_a8975c7c9aa4_44 : Rule :=
  ⟨"市和相关区人民政府", .duty, "构建简约高效的基层管理体制，科学设置乡镇机构，推行民主议事决策制度和每个行政村设立综合服务站、配备村级事务助理的工作方法，夯实乡村治理基础"⟩
theorem rule_a8975c7c9aa4_44 (e : Evidence) :
    (review check_a8975c7c9aa4_44 e = present check_a8975c7c9aa4_44.mode ↔ eligible check_a8975c7c9aa4_44 e ∧
      e.confirms check_a8975c7c9aa4_44.conduct = .yes ∧ e.refutes check_a8975c7c9aa4_44.conduct = .no) ∧
    (review check_a8975c7c9aa4_44 e = absent check_a8975c7c9aa4_44.mode ↔ eligible check_a8975c7c9aa4_44 e ∧
      e.confirms check_a8975c7c9aa4_44.conduct = .no ∧ e.refutes check_a8975c7c9aa4_44.conduct = .yes) ∧
    (review check_a8975c7c9aa4_44 e = .conflict ↔ eligible check_a8975c7c9aa4_44 e ∧
      e.confirms check_a8975c7c9aa4_44.conduct = .yes ∧ e.refutes check_a8975c7c9aa4_44.conduct = .yes) :=
  outcomes check_a8975c7c9aa4_44 e
example : tests check_a8975c7c9aa4_44 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市人工影响天气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8ec045fe215f
原文节选
第十七条（节选）　实施人工影响天气作业，气象主管机构应当根据具体情况及时向社会公告。
应为事项正反记录核对
-/
def check_f6cb13ad1e55_17 : Rule :=
  ⟨"实施人工影响天气作业，气象主管机构", .duty, "根据具体情况及时向社会公告"⟩
theorem rule_f6cb13ad1e55_17 (e : Evidence) :
    (review check_f6cb13ad1e55_17 e = present check_f6cb13ad1e55_17.mode ↔ eligible check_f6cb13ad1e55_17 e ∧
      e.confirms check_f6cb13ad1e55_17.conduct = .yes ∧ e.refutes check_f6cb13ad1e55_17.conduct = .no) ∧
    (review check_f6cb13ad1e55_17 e = absent check_f6cb13ad1e55_17.mode ↔ eligible check_f6cb13ad1e55_17 e ∧
      e.confirms check_f6cb13ad1e55_17.conduct = .no ∧ e.refutes check_f6cb13ad1e55_17.conduct = .yes) ∧
    (review check_f6cb13ad1e55_17 e = .conflict ↔ eligible check_f6cb13ad1e55_17 e ∧
      e.confirms check_f6cb13ad1e55_17.conduct = .yes ∧ e.refutes check_f6cb13ad1e55_17.conduct = .yes) :=
  outcomes check_f6cb13ad1e55_17 e
example : tests check_f6cb13ad1e55_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第六条（节选）　工会、共产主义青年团、妇女联合会、文学艺术界联合会、科学技术协会、归国华侨联合会、残疾人联合会、工商业联合会、社会科学界联合会、作家协会等组织应当结合自身优势，做好人才的沟通、联络、推荐、服务等工作。
应为事项正反记录核对
-/
def check_78f151ec4977_6 : Rule :=
  ⟨"工会、共产主义青年团、妇女联合会、文学艺术界联合会、科学技术协会、归国华侨联合会、残疾人联合会、工商业联合会、社会科学界联合会、作家协会等组织", .duty, "结合自身优势，做好人才的沟通、联络、推荐、服务等工作"⟩
theorem rule_78f151ec4977_6 (e : Evidence) :
    (review check_78f151ec4977_6 e = present check_78f151ec4977_6.mode ↔ eligible check_78f151ec4977_6 e ∧
      e.confirms check_78f151ec4977_6.conduct = .yes ∧ e.refutes check_78f151ec4977_6.conduct = .no) ∧
    (review check_78f151ec4977_6 e = absent check_78f151ec4977_6.mode ↔ eligible check_78f151ec4977_6 e ∧
      e.confirms check_78f151ec4977_6.conduct = .no ∧ e.refutes check_78f151ec4977_6.conduct = .yes) ∧
    (review check_78f151ec4977_6 e = .conflict ↔ eligible check_78f151ec4977_6 e ∧
      e.confirms check_78f151ec4977_6.conduct = .yes ∧ e.refutes check_78f151ec4977_6.conduct = .yes) :=
  outcomes check_78f151ec4977_6 e
example : tests check_78f151ec4977_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第二十七条（节选）　市人力资源和社会保障部门应当会同有关部门和区人民政府，对接用人单位人才需求，制定发布人才需求目录，在人才密集地区建立招才工作站，组织开展校园招聘、创新创业大赛、人才交流对接会、高端人才论坛等招才引智活动。
应为事项正反记录核对
-/
def check_78f151ec4977_27 : Rule :=
  ⟨"市人力资源和社会保障部门", .duty, "会同有关部门和区人民政府，对接用人单位人才需求，制定发布人才需求目录，在人才密集地区建立招才工作站，组织开展校园招聘、创新创业大赛、人才交流对接会、高端人才论坛等招才引智活动"⟩
theorem rule_78f151ec4977_27 (e : Evidence) :
    (review check_78f151ec4977_27 e = present check_78f151ec4977_27.mode ↔ eligible check_78f151ec4977_27 e ∧
      e.confirms check_78f151ec4977_27.conduct = .yes ∧ e.refutes check_78f151ec4977_27.conduct = .no) ∧
    (review check_78f151ec4977_27 e = absent check_78f151ec4977_27.mode ↔ eligible check_78f151ec4977_27 e ∧
      e.confirms check_78f151ec4977_27.conduct = .no ∧ e.refutes check_78f151ec4977_27.conduct = .yes) ∧
    (review check_78f151ec4977_27 e = .conflict ↔ eligible check_78f151ec4977_27 e ∧
      e.confirms check_78f151ec4977_27.conduct = .yes ∧ e.refutes check_78f151ec4977_27.conduct = .yes) :=
  outcomes check_78f151ec4977_27 e
example : tests check_78f151ec4977_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818d6d7003018d72fff0ec10dd
原文节选
第四十一条（节选）　人力资源和社会保障等部门应当畅通非公有制经济组织、社会组织、自由职业人才申报参加职称评审渠道。
应为事项正反记录核对
-/
def check_78f151ec4977_41 : Rule :=
  ⟨"人力资源和社会保障等部门", .duty, "畅通非公有制经济组织、社会组织、自由职业人才申报参加职称评审渠道"⟩
theorem rule_78f151ec4977_41 (e : Evidence) :
    (review check_78f151ec4977_41 e = present check_78f151ec4977_41.mode ↔ eligible check_78f151ec4977_41 e ∧
      e.confirms check_78f151ec4977_41.conduct = .yes ∧ e.refutes check_78f151ec4977_41.conduct = .no) ∧
    (review check_78f151ec4977_41 e = absent check_78f151ec4977_41.mode ↔ eligible check_78f151ec4977_41 e ∧
      e.confirms check_78f151ec4977_41.conduct = .no ∧ e.refutes check_78f151ec4977_41.conduct = .yes) ∧
    (review check_78f151ec4977_41 e = .conflict ↔ eligible check_78f151ec4977_41 e ∧
      e.confirms check_78f151ec4977_41.conduct = .yes ∧ e.refutes check_78f151ec4977_41.conduct = .yes) :=
  outcomes check_78f151ec4977_41 e
example : tests check_78f151ec4977_41 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585d71e6d1acd
原文节选
第三十条（节选）　对问题重要、处理难度大，承办单位重新答复后代表仍反馈不满意的建议、批评和意见，有关机关应当由其负责人组织研究办理。
应为事项正反记录核对
-/
def check_6d1388a5ca37_30 : Rule :=
  ⟨"对问题重要、处理难度大，承办单位重新答复后代表仍反馈不满意的建议、批评和意见，有关机关", .duty, "由其负责人组织研究办理"⟩
theorem rule_6d1388a5ca37_30 (e : Evidence) :
    (review check_6d1388a5ca37_30 e = present check_6d1388a5ca37_30.mode ↔ eligible check_6d1388a5ca37_30 e ∧
      e.confirms check_6d1388a5ca37_30.conduct = .yes ∧ e.refutes check_6d1388a5ca37_30.conduct = .no) ∧
    (review check_6d1388a5ca37_30 e = absent check_6d1388a5ca37_30.mode ↔ eligible check_6d1388a5ca37_30 e ∧
      e.confirms check_6d1388a5ca37_30.conduct = .no ∧ e.refutes check_6d1388a5ca37_30.conduct = .yes) ∧
    (review check_6d1388a5ca37_30 e = .conflict ↔ eligible check_6d1388a5ca37_30 e ∧
      e.confirms check_6d1388a5ca37_30.conduct = .yes ∧ e.refutes check_6d1388a5ca37_30.conduct = .yes) :=
  outcomes check_6d1388a5ca37_30 e
example : tests check_6d1388a5ca37_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会听取和审议专项工作报告办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7e65095118c
原文节选
第十三条（节选）　人大常委会分组会议审议专项工作报告，人民政府或者有关部门、监察委员会、人民法院或者人民检察院应当派人到会，听取意见，回答询问。
应为事项正反记录核对
-/
def check_cbb8d993db2b_13 : Rule :=
  ⟨"人大常委会分组会议审议专项工作报告，人民政府或者有关部门、监察委员会、人民法院或者人民检察院", .duty, "派人到会，听取意见，回答询问"⟩
theorem rule_cbb8d993db2b_13 (e : Evidence) :
    (review check_cbb8d993db2b_13 e = present check_cbb8d993db2b_13.mode ↔ eligible check_cbb8d993db2b_13 e ∧
      e.confirms check_cbb8d993db2b_13.conduct = .yes ∧ e.refutes check_cbb8d993db2b_13.conduct = .no) ∧
    (review check_cbb8d993db2b_13 e = absent check_cbb8d993db2b_13.mode ↔ eligible check_cbb8d993db2b_13 e ∧
      e.confirms check_cbb8d993db2b_13.conduct = .no ∧ e.refutes check_cbb8d993db2b_13.conduct = .yes) ∧
    (review check_cbb8d993db2b_13 e = .conflict ↔ eligible check_cbb8d993db2b_13 e ∧
      e.confirms check_cbb8d993db2b_13.conduct = .yes ∧ e.refutes check_cbb8d993db2b_13.conduct = .yes) :=
  outcomes check_cbb8d993db2b_13 e
example : tests check_cbb8d993db2b_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会和区人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818192289187019275c3a1320958
原文节选
第十九条（节选）　市和区人大常委会及其相关工作机构应当畅通提出审查要求、审查建议的渠道，优化完善审查要求和审查建议的接收、登记、审查、处理、反馈等工作机制，提高人民群众普遍关注、有重大社会影响的审查建议的办理成效。
应为事项正反记录核对
-/
def check_0c36f6d1d318_19 : Rule :=
  ⟨"市和区人大常委会及其相关工作机构", .duty, "畅通提出审查要求、审查建议的渠道，优化完善审查要求和审查建议的接收、登记、审查、处理、反馈等工作机制，提高人民群众普遍关注、有重大社会影响的审查建议的办理成效"⟩
theorem rule_0c36f6d1d318_19 (e : Evidence) :
    (review check_0c36f6d1d318_19 e = present check_0c36f6d1d318_19.mode ↔ eligible check_0c36f6d1d318_19 e ∧
      e.confirms check_0c36f6d1d318_19.conduct = .yes ∧ e.refutes check_0c36f6d1d318_19.conduct = .no) ∧
    (review check_0c36f6d1d318_19 e = absent check_0c36f6d1d318_19.mode ↔ eligible check_0c36f6d1d318_19 e ∧
      e.confirms check_0c36f6d1d318_19.conduct = .no ∧ e.refutes check_0c36f6d1d318_19.conduct = .yes) ∧
    (review check_0c36f6d1d318_19 e = .conflict ↔ eligible check_0c36f6d1d318_19 e ∧
      e.confirms check_0c36f6d1d318_19.conduct = .yes ∧ e.refutes check_0c36f6d1d318_19.conduct = .yes) :=
  outcomes check_0c36f6d1d318_19 e
example : tests check_0c36f6d1d318_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会执法检查办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198a7ec59300013
原文节选
第二十四条（节选）　执法检查报告可以附背景材料、视听资料、电子数据等。
可选事项正反记录核对
-/
def check_9b878f7b56ad_24 : Rule :=
  ⟨"执法检查报告", .choice, "附背景材料、视听资料、电子数据等"⟩
theorem rule_9b878f7b56ad_24 (e : Evidence) :
    (review check_9b878f7b56ad_24 e = present check_9b878f7b56ad_24.mode ↔ eligible check_9b878f7b56ad_24 e ∧
      e.confirms check_9b878f7b56ad_24.conduct = .yes ∧ e.refutes check_9b878f7b56ad_24.conduct = .no) ∧
    (review check_9b878f7b56ad_24 e = absent check_9b878f7b56ad_24.mode ↔ eligible check_9b878f7b56ad_24 e ∧
      e.confirms check_9b878f7b56ad_24.conduct = .no ∧ e.refutes check_9b878f7b56ad_24.conduct = .yes) ∧
    (review check_9b878f7b56ad_24 e = .conflict ↔ eligible check_9b878f7b56ad_24 e ∧
      e.confirms check_9b878f7b56ad_24.conduct = .yes ∧ e.refutes check_9b878f7b56ad_24.conduct = .yes) :=
  outcomes check_9b878f7b56ad_24 e
example : tests check_9b878f7b56ad_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会常务委员会联系市人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7d936420fbd
原文节选
第三条（节选）　常务委员会应当坚持和发展全过程人民民主，采取多种方式同代表保持密切联系，扩大代表对常务委员会各项工作的参与，广泛听取代表的意见和建议，为代表执行代表职务提供服务和保障。
应为事项正反记录核对
-/
def check_a6680a482672_3 : Rule :=
  ⟨"常务委员会", .duty, "坚持和发展全过程人民民主，采取多种方式同代表保持密切联系，扩大代表对常务委员会各项工作的参与，广泛听取代表的意见和建议，为代表执行代表职务提供服务和保障"⟩
theorem rule_a6680a482672_3 (e : Evidence) :
    (review check_a6680a482672_3 e = present check_a6680a482672_3.mode ↔ eligible check_a6680a482672_3 e ∧
      e.confirms check_a6680a482672_3.conduct = .yes ∧ e.refutes check_a6680a482672_3.conduct = .no) ∧
    (review check_a6680a482672_3 e = absent check_a6680a482672_3.mode ↔ eligible check_a6680a482672_3 e ∧
      e.confirms check_a6680a482672_3.conduct = .no ∧ e.refutes check_a6680a482672_3.conduct = .yes) ∧
    (review check_a6680a482672_3 e = .conflict ↔ eligible check_a6680a482672_3 e ∧
      e.confirms check_a6680a482672_3.conduct = .yes ∧ e.refutes check_a6680a482672_3.conduct = .yes) :=
  outcomes check_a6680a482672_3 e
example : tests check_a6680a482672_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817f072383017f0b61343e289a
原文节选
第六十一条（节选）　市人民代表大会认为必要时，可以组织关于特定问题的调查委员会。
可选事项正反记录核对
-/
def check_afc2181346ad_61 : Rule :=
  ⟨"市人民代表大会认为必要时，", .choice, "组织关于特定问题的调查委员会"⟩
theorem rule_afc2181346ad_61 (e : Evidence) :
    (review check_afc2181346ad_61 e = present check_afc2181346ad_61.mode ↔ eligible check_afc2181346ad_61 e ∧
      e.confirms check_afc2181346ad_61.conduct = .yes ∧ e.refutes check_afc2181346ad_61.conduct = .no) ∧
    (review check_afc2181346ad_61 e = absent check_afc2181346ad_61.mode ↔ eligible check_afc2181346ad_61 e ∧
      e.confirms check_afc2181346ad_61.conduct = .no ∧ e.refutes check_afc2181346ad_61.conduct = .yes) ∧
    (review check_afc2181346ad_61 e = .conflict ↔ eligible check_afc2181346ad_61 e ∧
      e.confirms check_afc2181346ad_61.conduct = .yes ∧ e.refutes check_afc2181346ad_61.conduct = .yes) :=
  outcomes check_afc2181346ad_61 e
example : tests check_afc2181346ad_61 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市企业工资集体协商条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c415c804fa
原文节选
第三十二条（节选）　企业化管理的事业单位、民办非企业单位和个体经济组织，可以参照本条例进行工资集体协商。
可选事项正反记录核对
-/
def check_47fa301e08d2_32 : Rule :=
  ⟨"企业化管理的事业单位、民办非企业单位和个体经济组织，", .choice, "参照本条例进行工资集体协商"⟩
theorem rule_47fa301e08d2_32 (e : Evidence) :
    (review check_47fa301e08d2_32 e = present check_47fa301e08d2_32.mode ↔ eligible check_47fa301e08d2_32 e ∧
      e.confirms check_47fa301e08d2_32.conduct = .yes ∧ e.refutes check_47fa301e08d2_32.conduct = .no) ∧
    (review check_47fa301e08d2_32 e = absent check_47fa301e08d2_32.mode ↔ eligible check_47fa301e08d2_32 e ∧
      e.confirms check_47fa301e08d2_32.conduct = .no ∧ e.refutes check_47fa301e08d2_32.conduct = .yes) ∧
    (review check_47fa301e08d2_32 e = .conflict ↔ eligible check_47fa301e08d2_32 e ∧
      e.confirms check_47fa301e08d2_32.conduct = .yes ∧ e.refutes check_47fa301e08d2_32.conduct = .yes) :=
  outcomes check_47fa301e08d2_32 e
example : tests check_47fa301e08d2_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市促进商业发展若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c635f10704
原文节选
第十九条（节选）　对跨区县经营的直营连锁企业，符合规定条件的，可以由设在本市的企业总部统一办理相关纳税手续。
可选事项正反记录核对
-/
def check_40171d116b14_19 : Rule :=
  ⟨"对跨区县经营的直营连锁企业，符合规定条件的，", .choice, "由设在本市的企业总部统一办理相关纳税手续"⟩
theorem rule_40171d116b14_19 (e : Evidence) :
    (review check_40171d116b14_19 e = present check_40171d116b14_19.mode ↔ eligible check_40171d116b14_19 e ∧
      e.confirms check_40171d116b14_19.conduct = .yes ∧ e.refutes check_40171d116b14_19.conduct = .no) ∧
    (review check_40171d116b14_19 e = absent check_40171d116b14_19.mode ↔ eligible check_40171d116b14_19 e ∧
      e.confirms check_40171d116b14_19.conduct = .no ∧ e.refutes check_40171d116b14_19.conduct = .yes) ∧
    (review check_40171d116b14_19 e = .conflict ↔ eligible check_40171d116b14_19 e ∧
      e.confirms check_40171d116b14_19.conduct = .yes ∧ e.refutes check_40171d116b14_19.conduct = .yes) :=
  outcomes check_40171d116b14_19 e
example : tests check_40171d116b14_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第二十一条（节选）　文化部门应当增加公共文化服务供给，支持创作和传播讴歌党、讴歌祖国、讴歌人民、讴歌英雄的文化产品，倡导全民阅读，满足人民群众精神文化需求。
应为事项正反记录核对
-/
def check_11b3d906f18f_21 : Rule :=
  ⟨"文化部门", .duty, "增加公共文化服务供给，支持创作和传播讴歌党、讴歌祖国、讴歌人民、讴歌英雄的文化产品，倡导全民阅读，满足人民群众精神文化需求"⟩
theorem rule_11b3d906f18f_21 (e : Evidence) :
    (review check_11b3d906f18f_21 e = present check_11b3d906f18f_21.mode ↔ eligible check_11b3d906f18f_21 e ∧
      e.confirms check_11b3d906f18f_21.conduct = .yes ∧ e.refutes check_11b3d906f18f_21.conduct = .no) ∧
    (review check_11b3d906f18f_21 e = absent check_11b3d906f18f_21.mode ↔ eligible check_11b3d906f18f_21 e ∧
      e.confirms check_11b3d906f18f_21.conduct = .no ∧ e.refutes check_11b3d906f18f_21.conduct = .yes) ∧
    (review check_11b3d906f18f_21 e = .conflict ↔ eligible check_11b3d906f18f_21 e ∧
      e.confirms check_11b3d906f18f_21.conduct = .yes ∧ e.refutes check_11b3d906f18f_21.conduct = .yes) :=
  outcomes check_11b3d906f18f_21 e
example : tests check_11b3d906f18f_21 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第二十七条（节选）　人民法院、人民检察院应当在履行审判、检察职责过程中，开展法治教育和道德教育，公正文明司法，发挥司法的教育、评价、指引、规范功能。
应为事项正反记录核对
-/
def check_11b3d906f18f_27 : Rule :=
  ⟨"人民法院、人民检察院", .duty, "在履行审判、检察职责过程中，开展法治教育和道德教育，公正文明司法，发挥司法的教育、评价、指引、规范功能"⟩
theorem rule_11b3d906f18f_27 (e : Evidence) :
    (review check_11b3d906f18f_27 e = present check_11b3d906f18f_27.mode ↔ eligible check_11b3d906f18f_27 e ∧
      e.confirms check_11b3d906f18f_27.conduct = .yes ∧ e.refutes check_11b3d906f18f_27.conduct = .no) ∧
    (review check_11b3d906f18f_27 e = absent check_11b3d906f18f_27.mode ↔ eligible check_11b3d906f18f_27 e ∧
      e.confirms check_11b3d906f18f_27.conduct = .no ∧ e.refutes check_11b3d906f18f_27.conduct = .yes) ∧
    (review check_11b3d906f18f_27 e = .conflict ↔ eligible check_11b3d906f18f_27 e ∧
      e.confirms check_11b3d906f18f_27.conduct = .yes ∧ e.refutes check_11b3d906f18f_27.conduct = .yes) :=
  outcomes check_11b3d906f18f_27 e
example : tests check_11b3d906f18f_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第二十八条（节选）　国家机关及有关部门面向社会提供服务的办事机构，应当规范办事流程，简化办事程序，提供方便、高效、文明服务。
应为事项正反记录核对
-/
def check_11b3d906f18f_28 : Rule :=
  ⟨"国家机关及有关部门面向社会提供服务的办事机构，", .duty, "规范办事流程，简化办事程序，提供方便、高效、文明服务"⟩
theorem rule_11b3d906f18f_28 (e : Evidence) :
    (review check_11b3d906f18f_28 e = present check_11b3d906f18f_28.mode ↔ eligible check_11b3d906f18f_28 e ∧
      e.confirms check_11b3d906f18f_28.conduct = .yes ∧ e.refutes check_11b3d906f18f_28.conduct = .no) ∧
    (review check_11b3d906f18f_28 e = absent check_11b3d906f18f_28.mode ↔ eligible check_11b3d906f18f_28 e ∧
      e.confirms check_11b3d906f18f_28.conduct = .no ∧ e.refutes check_11b3d906f18f_28.conduct = .yes) ∧
    (review check_11b3d906f18f_28 e = .conflict ↔ eligible check_11b3d906f18f_28 e ∧
      e.confirms check_11b3d906f18f_28.conduct = .yes ∧ e.refutes check_11b3d906f18f_28.conduct = .yes) :=
  outcomes check_11b3d906f18f_28 e
example : tests check_11b3d906f18f_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第三十二条（节选）　文联、作协、科协、社科联等组织应当牢固树立正确的历史观、民族观、国家观、文化观，弘扬中华优秀传统文化，普及科学和人文社科知识，组织创作优秀文艺作品和科普作品。
应为事项正反记录核对
-/
def check_11b3d906f18f_32 : Rule :=
  ⟨"文联、作协、科协、社科联等组织", .duty, "牢固树立正确的历史观、民族观、国家观、文化观，弘扬中华优秀传统文化，普及科学和人文社科知识，组织创作优秀文艺作品和科普作品"⟩
theorem rule_11b3d906f18f_32 (e : Evidence) :
    (review check_11b3d906f18f_32 e = present check_11b3d906f18f_32.mode ↔ eligible check_11b3d906f18f_32 e ∧
      e.confirms check_11b3d906f18f_32.conduct = .yes ∧ e.refutes check_11b3d906f18f_32.conduct = .no) ∧
    (review check_11b3d906f18f_32 e = absent check_11b3d906f18f_32.mode ↔ eligible check_11b3d906f18f_32 e ∧
      e.confirms check_11b3d906f18f_32.conduct = .no ∧ e.refutes check_11b3d906f18f_32.conduct = .yes) ∧
    (review check_11b3d906f18f_32 e = .conflict ↔ eligible check_11b3d906f18f_32 e ∧
      e.confirms check_11b3d906f18f_32.conduct = .yes ∧ e.refutes check_11b3d906f18f_32.conduct = .yes) :=
  outcomes check_11b3d906f18f_32 e
example : tests check_11b3d906f18f_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市促进精神文明建设条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167c5e79fa63291
原文节选
第三十六条（节选）　各类学校和其他教育机构，应当坚持开展社会主义核心价值观教育，加强师风师德建设，结合自身特点，开展文明校园创建和文明教育实践活动，促进学生、儿童养成文明习惯。
应为事项正反记录核对
-/
def check_11b3d906f18f_36 : Rule :=
  ⟨"各类学校和其他教育机构，", .duty, "坚持开展社会主义核心价值观教育，加强师风师德建设，结合自身特点，开展文明校园创建和文明教育实践活动，促进学生、儿童养成文明习惯"⟩
theorem rule_11b3d906f18f_36 (e : Evidence) :
    (review check_11b3d906f18f_36 e = present check_11b3d906f18f_36.mode ↔ eligible check_11b3d906f18f_36 e ∧
      e.confirms check_11b3d906f18f_36.conduct = .yes ∧ e.refutes check_11b3d906f18f_36.conduct = .no) ∧
    (review check_11b3d906f18f_36 e = absent check_11b3d906f18f_36.mode ↔ eligible check_11b3d906f18f_36 e ∧
      e.confirms check_11b3d906f18f_36.conduct = .no ∧ e.refutes check_11b3d906f18f_36.conduct = .yes) ∧
    (review check_11b3d906f18f_36 e = .conflict ↔ eligible check_11b3d906f18f_36 e ∧
      e.confirms check_11b3d906f18f_36.conduct = .yes ∧ e.refutes check_11b3d906f18f_36.conduct = .yes) :=
  outcomes check_11b3d906f18f_36 e
example : tests check_11b3d906f18f_36 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018585ca3aa415ee
原文节选
第十八条（节选）　市和区人民政府及其体育等部门应当培育群众性冰雪运动品牌赛事活动，发展滑冰、冰球、滑雪等冰雪健身项目，为公众提供冰雪运动产品和服务，推广普及群众性冰雪体育活动。
应为事项正反记录核对
-/
def check_ccea61a72eec_18 : Rule :=
  ⟨"市和区人民政府及其体育等部门", .duty, "培育群众性冰雪运动品牌赛事活动，发展滑冰、冰球、滑雪等冰雪健身项目，为公众提供冰雪运动产品和服务，推广普及群众性冰雪体育活动"⟩
theorem rule_ccea61a72eec_18 (e : Evidence) :
    (review check_ccea61a72eec_18 e = present check_ccea61a72eec_18.mode ↔ eligible check_ccea61a72eec_18 e ∧
      e.confirms check_ccea61a72eec_18.conduct = .yes ∧ e.refutes check_ccea61a72eec_18.conduct = .no) ∧
    (review check_ccea61a72eec_18 e = absent check_ccea61a72eec_18.mode ↔ eligible check_ccea61a72eec_18 e ∧
      e.confirms check_ccea61a72eec_18.conduct = .no ∧ e.refutes check_ccea61a72eec_18.conduct = .yes) ∧
    (review check_ccea61a72eec_18 e = .conflict ↔ eligible check_ccea61a72eec_18 e ∧
      e.confirms check_ccea61a72eec_18.conduct = .yes ∧ e.refutes check_ccea61a72eec_18.conduct = .yes) :=
  outcomes check_ccea61a72eec_18 e
example : tests check_ccea61a72eec_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166a55e84f906dc
原文节选
第四十三条（节选）　市人民政府制定并适时调整政府购买公共文化服务的指导性意见和目录，市和区人民政府应当根据指导性意见和目录，结合实际情况，确定购买的具体项目和内容，并及时向社会公布。
应为事项正反记录核对
-/
def check_41fc1e2ce7db_43 : Rule :=
  ⟨"市人民政府制定并适时调整政府购买公共文化服务的指导性意见和目录，市和区人民政府", .duty, "根据指导性意见和目录，结合实际情况，确定购买的具体项目和内容，并及时向社会公布"⟩
theorem rule_41fc1e2ce7db_43 (e : Evidence) :
    (review check_41fc1e2ce7db_43 e = present check_41fc1e2ce7db_43.mode ↔ eligible check_41fc1e2ce7db_43 e ∧
      e.confirms check_41fc1e2ce7db_43.conduct = .yes ∧ e.refutes check_41fc1e2ce7db_43.conduct = .no) ∧
    (review check_41fc1e2ce7db_43 e = absent check_41fc1e2ce7db_43.mode ↔ eligible check_41fc1e2ce7db_43 e ∧
      e.confirms check_41fc1e2ce7db_43.conduct = .no ∧ e.refutes check_41fc1e2ce7db_43.conduct = .yes) ∧
    (review check_41fc1e2ce7db_43 e = .conflict ↔ eligible check_41fc1e2ce7db_43 e ∧
      e.confirms check_41fc1e2ce7db_43.conduct = .yes ∧ e.refutes check_41fc1e2ce7db_43.conduct = .yes) :=
  outcomes check_41fc1e2ce7db_43 e
example : tests check_41fc1e2ce7db_43 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第十一条（节选）　公路建设应当依据公路规划和计划，结合公路功能和地质情况，按照国家基本建设程序、质量标准和有关规定进行。
应为事项正反记录核对
-/
def check_14204e7dde11_11 : Rule :=
  ⟨"公路建设", .duty, "依据公路规划和计划，结合公路功能和地质情况，按照国家基本建设程序、质量标准和有关规定进行"⟩
theorem rule_14204e7dde11_11 (e : Evidence) :
    (review check_14204e7dde11_11 e = present check_14204e7dde11_11.mode ↔ eligible check_14204e7dde11_11 e ∧
      e.confirms check_14204e7dde11_11.conduct = .yes ∧ e.refutes check_14204e7dde11_11.conduct = .no) ∧
    (review check_14204e7dde11_11 e = absent check_14204e7dde11_11.mode ↔ eligible check_14204e7dde11_11 e ∧
      e.confirms check_14204e7dde11_11.conduct = .no ∧ e.refutes check_14204e7dde11_11.conduct = .yes) ∧
    (review check_14204e7dde11_11 e = .conflict ↔ eligible check_14204e7dde11_11 e ∧
      e.confirms check_14204e7dde11_11.conduct = .yes ∧ e.refutes check_14204e7dde11_11.conduct = .yes) :=
  outcomes check_14204e7dde11_11 e
example : tests check_14204e7dde11_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市公路管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016835beb3b10891
原文节选
第十七条（节选）　按照城市道路网规划同时承担城市道路功能的公路路段，公路管理部门可以按照城市道路管理。
可选事项正反记录核对
-/
def check_14204e7dde11_17 : Rule :=
  ⟨"按照城市道路网规划同时承担城市道路功能的公路路段，公路管理部门", .choice, "按照城市道路管理"⟩
theorem rule_14204e7dde11_17 (e : Evidence) :
    (review check_14204e7dde11_17 e = present check_14204e7dde11_17.mode ↔ eligible check_14204e7dde11_17 e ∧
      e.confirms check_14204e7dde11_17.conduct = .yes ∧ e.refutes check_14204e7dde11_17.conduct = .no) ∧
    (review check_14204e7dde11_17 e = absent check_14204e7dde11_17.mode ↔ eligible check_14204e7dde11_17 e ∧
      e.confirms check_14204e7dde11_17.conduct = .no ∧ e.refutes check_14204e7dde11_17.conduct = .yes) ∧
    (review check_14204e7dde11_17 e = .conflict ↔ eligible check_14204e7dde11_17 e ∧
      e.confirms check_14204e7dde11_17.conduct = .yes ∧ e.refutes check_14204e7dde11_17.conduct = .yes) :=
  outcomes check_14204e7dde11_17 e
example : tests check_14204e7dde11_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市农民教育培训条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf2aa20f0d
原文节选
第十二条（节选）　市和有农业的区、县人民政府应当对农民教育培训工作先进单位和个人，以及接受教育培训后取得显著成绩的人员，给予表彰和奖励。
应为事项正反记录核对
-/
def check_4cf63227d35b_12 : Rule :=
  ⟨"市和有农业的区、县人民政府", .duty, "对农民教育培训工作先进单位和个人，以及接受教育培训后取得显著成绩的人员，给予表彰和奖励"⟩
theorem rule_4cf63227d35b_12 (e : Evidence) :
    (review check_4cf63227d35b_12 e = present check_4cf63227d35b_12.mode ↔ eligible check_4cf63227d35b_12 e ∧
      e.confirms check_4cf63227d35b_12.conduct = .yes ∧ e.refutes check_4cf63227d35b_12.conduct = .no) ∧
    (review check_4cf63227d35b_12 e = absent check_4cf63227d35b_12.mode ↔ eligible check_4cf63227d35b_12 e ∧
      e.confirms check_4cf63227d35b_12.conduct = .no ∧ e.refutes check_4cf63227d35b_12.conduct = .yes) ∧
    (review check_4cf63227d35b_12 e = .conflict ↔ eligible check_4cf63227d35b_12 e ∧
      e.confirms check_4cf63227d35b_12.conduct = .yes ∧ e.refutes check_4cf63227d35b_12.conduct = .yes) :=
  outcomes check_4cf63227d35b_12 e
example : tests check_4cf63227d35b_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市区级以下人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d7647694e4f1d
原文节选
第五十一条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人再次投票，以得票多的当选。
应为事项正反记录核对
-/
def check_6c08b68ed8d9_51 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人再次投票，以得票多的当选"⟩
theorem rule_6c08b68ed8d9_51 (e : Evidence) :
    (review check_6c08b68ed8d9_51 e = present check_6c08b68ed8d9_51.mode ↔ eligible check_6c08b68ed8d9_51 e ∧
      e.confirms check_6c08b68ed8d9_51.conduct = .yes ∧ e.refutes check_6c08b68ed8d9_51.conduct = .no) ∧
    (review check_6c08b68ed8d9_51 e = absent check_6c08b68ed8d9_51.mode ↔ eligible check_6c08b68ed8d9_51 e ∧
      e.confirms check_6c08b68ed8d9_51.conduct = .no ∧ e.refutes check_6c08b68ed8d9_51.conduct = .yes) ∧
    (review check_6c08b68ed8d9_51 e = .conflict ↔ eligible check_6c08b68ed8d9_51 e ∧
      e.confirms check_6c08b68ed8d9_51.conduct = .yes ∧ e.refutes check_6c08b68ed8d9_51.conduct = .yes) :=
  outcomes check_6c08b68ed8d9_51 e
example : tests check_6c08b68ed8d9_51 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e018585bf79401a16
原文节选
第九条（节选）　有关部门和单位应当采取完善网络信息管理系统、优化办事程序等有效措施，为华侨办理相关事务提供便利。
应为事项正反记录核对
-/
def check_afcb3a1cbe7d_9 : Rule :=
  ⟨"有关部门和单位", .duty, "采取完善网络信息管理系统、优化办事程序等有效措施，为华侨办理相关事务提供便利"⟩
theorem rule_afcb3a1cbe7d_9 (e : Evidence) :
    (review check_afcb3a1cbe7d_9 e = present check_afcb3a1cbe7d_9.mode ↔ eligible check_afcb3a1cbe7d_9 e ∧
      e.confirms check_afcb3a1cbe7d_9.conduct = .yes ∧ e.refutes check_afcb3a1cbe7d_9.conduct = .no) ∧
    (review check_afcb3a1cbe7d_9 e = absent check_afcb3a1cbe7d_9.mode ↔ eligible check_afcb3a1cbe7d_9 e ∧
      e.confirms check_afcb3a1cbe7d_9.conduct = .no ∧ e.refutes check_afcb3a1cbe7d_9.conduct = .yes) ∧
    (review check_afcb3a1cbe7d_9 e = .conflict ↔ eligible check_afcb3a1cbe7d_9 e ∧
      e.confirms check_afcb3a1cbe7d_9.conduct = .yes ∧ e.refutes check_afcb3a1cbe7d_9.conduct = .yes) :=
  outcomes check_afcb3a1cbe7d_9 e
example : tests check_afcb3a1cbe7d_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e735a017d8e9144b21d00
原文节选
第七条（节选）　本市编制和实施国土空间规划应当坚持生态优先，绿色、可持续发展，科学有序统筹安排农业、生态、城镇等功能空间，优化国土空间结构和布局，提升国土空间开发、保护的质量和效率。
应为事项正反记录核对
-/
def check_a4b35057b5bb_7 : Rule :=
  ⟨"本市编制和实施国土空间规划", .duty, "坚持生态优先，绿色、可持续发展，科学有序统筹安排农业、生态、城镇等功能空间，优化国土空间结构和布局，提升国土空间开发、保护的质量和效率"⟩
theorem rule_a4b35057b5bb_7 (e : Evidence) :
    (review check_a4b35057b5bb_7 e = present check_a4b35057b5bb_7.mode ↔ eligible check_a4b35057b5bb_7 e ∧
      e.confirms check_a4b35057b5bb_7.conduct = .yes ∧ e.refutes check_a4b35057b5bb_7.conduct = .no) ∧
    (review check_a4b35057b5bb_7 e = absent check_a4b35057b5bb_7.mode ↔ eligible check_a4b35057b5bb_7 e ∧
      e.confirms check_a4b35057b5bb_7.conduct = .no ∧ e.refutes check_a4b35057b5bb_7.conduct = .yes) ∧
    (review check_a4b35057b5bb_7 e = .conflict ↔ eligible check_a4b35057b5bb_7 e ∧
      e.confirms check_a4b35057b5bb_7.conduct = .yes ∧ e.refutes check_a4b35057b5bb_7.conduct = .yes) :=
  outcomes check_a4b35057b5bb_7 e
example : tests check_a4b35057b5bb_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第三条（节选）　地下空间规划应当具有前瞻性，坚持合理分层，集约、高效、有序利用，保护地下空间资源。
应为事项正反记录核对
-/
def check_d03b7849f840_3 : Rule :=
  ⟨"地下空间规划", .duty, "具有前瞻性，坚持合理分层，集约、高效、有序利用，保护地下空间资源"⟩
theorem rule_d03b7849f840_3 (e : Evidence) :
    (review check_d03b7849f840_3 e = present check_d03b7849f840_3.mode ↔ eligible check_d03b7849f840_3 e ∧
      e.confirms check_d03b7849f840_3.conduct = .yes ∧ e.refutes check_d03b7849f840_3.conduct = .no) ∧
    (review check_d03b7849f840_3 e = absent check_d03b7849f840_3.mode ↔ eligible check_d03b7849f840_3 e ∧
      e.confirms check_d03b7849f840_3.conduct = .no ∧ e.refutes check_d03b7849f840_3.conduct = .yes) ∧
    (review check_d03b7849f840_3 e = .conflict ↔ eligible check_d03b7849f840_3 e ∧
      e.confirms check_d03b7849f840_3.conduct = .yes ∧ e.refutes check_d03b7849f840_3.conduct = .yes) :=
  outcomes check_d03b7849f840_3 e
example : tests check_d03b7849f840_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市地下空间规划管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebff09a0a63d6
原文节选
第三十条（节选）　涉及国家安全、公共安全、资源环境、城市重要基础设施的地下建设项目设计方案，建设单位应当进行可行性论证。
应为事项正反记录核对
-/
def check_d03b7849f840_30 : Rule :=
  ⟨"涉及国家安全、公共安全、资源环境、城市重要基础设施的地下建设项目设计方案，建设单位", .duty, "进行可行性论证"⟩
theorem rule_d03b7849f840_30 (e : Evidence) :
    (review check_d03b7849f840_30 e = present check_d03b7849f840_30.mode ↔ eligible check_d03b7849f840_30 e ∧
      e.confirms check_d03b7849f840_30.conduct = .yes ∧ e.refutes check_d03b7849f840_30.conduct = .no) ∧
    (review check_d03b7849f840_30 e = absent check_d03b7849f840_30.mode ↔ eligible check_d03b7849f840_30 e ∧
      e.confirms check_d03b7849f840_30.conduct = .no ∧ e.refutes check_d03b7849f840_30.conduct = .yes) ∧
    (review check_d03b7849f840_30 e = .conflict ↔ eligible check_d03b7849f840_30 e ∧
      e.confirms check_d03b7849f840_30.conduct = .yes ∧ e.refutes check_d03b7849f840_30.conduct = .yes) :=
  outcomes check_d03b7849f840_30 e
example : tests check_d03b7849f840_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市地名管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce128016835a607e108e0
原文节选
第六条（节选）　地名管理应当从本市地名的历史和现状出发，保持地名的稳定，逐步实现地名标准化。
应为事项正反记录核对
-/
def check_1deeda4d6617_6 : Rule :=
  ⟨"地名管理", .duty, "从本市地名的历史和现状出发，保持地名的稳定，逐步实现地名标准化"⟩
theorem rule_1deeda4d6617_6 (e : Evidence) :
    (review check_1deeda4d6617_6 e = present check_1deeda4d6617_6.mode ↔ eligible check_1deeda4d6617_6 e ∧
      e.confirms check_1deeda4d6617_6.conduct = .yes ∧ e.refutes check_1deeda4d6617_6.conduct = .no) ∧
    (review check_1deeda4d6617_6 e = absent check_1deeda4d6617_6.mode ↔ eligible check_1deeda4d6617_6 e ∧
      e.confirms check_1deeda4d6617_6.conduct = .no ∧ e.refutes check_1deeda4d6617_6.conduct = .yes) ∧
    (review check_1deeda4d6617_6 e = .conflict ↔ eligible check_1deeda4d6617_6 e ∧
      e.confirms check_1deeda4d6617_6.conduct = .yes ∧ e.refutes check_1deeda4d6617_6.conduct = .yes) :=
  outcomes check_1deeda4d6617_6 e
example : tests check_1deeda4d6617_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff8081818ada9fbf018b1c5c49b37e03
原文节选
第六十一条（节选）　地方性法规被修改的，应当公布新的法规文本。
应为事项正反记录核对
-/
def check_2f5eb3d9452c_61 : Rule :=
  ⟨"地方性法规被修改的，", .duty, "公布新的法规文本"⟩
theorem rule_2f5eb3d9452c_61 (e : Evidence) :
    (review check_2f5eb3d9452c_61 e = present check_2f5eb3d9452c_61.mode ↔ eligible check_2f5eb3d9452c_61 e ∧
      e.confirms check_2f5eb3d9452c_61.conduct = .yes ∧ e.refutes check_2f5eb3d9452c_61.conduct = .no) ∧
    (review check_2f5eb3d9452c_61 e = absent check_2f5eb3d9452c_61.mode ↔ eligible check_2f5eb3d9452c_61 e ∧
      e.confirms check_2f5eb3d9452c_61.conduct = .no ∧ e.refutes check_2f5eb3d9452c_61.conduct = .yes) ∧
    (review check_2f5eb3d9452c_61 e = .conflict ↔ eligible check_2f5eb3d9452c_61 e ∧
      e.confirms check_2f5eb3d9452c_61.conduct = .yes ∧ e.refutes check_2f5eb3d9452c_61.conduct = .yes) :=
  outcomes check_2f5eb3d9452c_61 e
example : tests check_2f5eb3d9452c_61 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8990c302e9a
原文节选
第二十七条（节选）　根据特殊需要，城市道路管理部门有权决定对临时占用城市道路的单位和个人缩小占用面积、减少占用时间或者停止占用。
权利行使正反记录核对
-/
def check_8bb03f697d33_27 : Rule :=
  ⟨"根据特殊需要，城市道路管理部门", .right, "决定对临时占用城市道路的单位和个人缩小占用面积、减少占用时间或者停止占用"⟩
theorem rule_8bb03f697d33_27 (e : Evidence) :
    (review check_8bb03f697d33_27 e = present check_8bb03f697d33_27.mode ↔ eligible check_8bb03f697d33_27 e ∧
      e.confirms check_8bb03f697d33_27.conduct = .yes ∧ e.refutes check_8bb03f697d33_27.conduct = .no) ∧
    (review check_8bb03f697d33_27 e = absent check_8bb03f697d33_27.mode ↔ eligible check_8bb03f697d33_27 e ∧
      e.confirms check_8bb03f697d33_27.conduct = .no ∧ e.refutes check_8bb03f697d33_27.conduct = .yes) ∧
    (review check_8bb03f697d33_27 e = .conflict ↔ eligible check_8bb03f697d33_27 e ∧
      e.confirms check_8bb03f697d33_27.conduct = .yes ∧ e.refutes check_8bb03f697d33_27.conduct = .yes) :=
  outcomes check_8bb03f697d33_27 e
example : tests check_8bb03f697d33_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第二条（节选）　大气污染防治应当以实现良好的大气环境质量为目标，坚持保护优先、预防为主、综合治理、公众参与、损害担责的原则。
应为事项正反记录核对
-/
def check_9a0d228dba15_2 : Rule :=
  ⟨"大气污染防治", .duty, "以实现良好的大气环境质量为目标，坚持保护优先、预防为主、综合治理、公众参与、损害担责的原则"⟩
theorem rule_9a0d228dba15_2 (e : Evidence) :
    (review check_9a0d228dba15_2 e = present check_9a0d228dba15_2.mode ↔ eligible check_9a0d228dba15_2 e ∧
      e.confirms check_9a0d228dba15_2.conduct = .yes ∧ e.refutes check_9a0d228dba15_2.conduct = .no) ∧
    (review check_9a0d228dba15_2 e = absent check_9a0d228dba15_2.mode ↔ eligible check_9a0d228dba15_2 e ∧
      e.confirms check_9a0d228dba15_2.conduct = .no ∧ e.refutes check_9a0d228dba15_2.conduct = .yes) ∧
    (review check_9a0d228dba15_2 e = .conflict ↔ eligible check_9a0d228dba15_2 e ∧
      e.confirms check_9a0d228dba15_2.conduct = .yes ∧ e.refutes check_9a0d228dba15_2.conduct = .yes) :=
  outcomes check_9a0d228dba15_2 e
example : tests check_9a0d228dba15_2 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ad5daa3046b
原文节选
第二十八条（节选）　对超过重点大气污染物排放总量控制指标的地区，市和区生态环境主管部门应当暂停该地区审批新增该重点大气污染物排放总量的建设项目环境影响评价文件。
应为事项正反记录核对
-/
def check_9a0d228dba15_28 : Rule :=
  ⟨"对超过重点大气污染物排放总量控制指标的地区，市和区生态环境主管部门", .duty, "暂停该地区审批新增该重点大气污染物排放总量的建设项目环境影响评价文件"⟩
theorem rule_9a0d228dba15_28 (e : Evidence) :
    (review check_9a0d228dba15_28 e = present check_9a0d228dba15_28.mode ↔ eligible check_9a0d228dba15_28 e ∧
      e.confirms check_9a0d228dba15_28.conduct = .yes ∧ e.refutes check_9a0d228dba15_28.conduct = .no) ∧
    (review check_9a0d228dba15_28 e = absent check_9a0d228dba15_28.mode ↔ eligible check_9a0d228dba15_28 e ∧
      e.confirms check_9a0d228dba15_28.conduct = .no ∧ e.refutes check_9a0d228dba15_28.conduct = .yes) ∧
    (review check_9a0d228dba15_28 e = .conflict ↔ eligible check_9a0d228dba15_28 e ∧
      e.confirms check_9a0d228dba15_28.conduct = .yes ∧ e.refutes check_9a0d228dba15_28.conduct = .yes) :=
  outcomes check_9a0d228dba15_28 e
example : tests check_9a0d228dba15_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174057aeb164dcf
原文节选
第十条（节选）　学习时间不满三个月的，应当提前向所在地的区宗教事务部门备案。
应为事项正反记录核对
-/
def check_8b3b780d39d7_10 : Rule :=
  ⟨"学习时间不满三个月的，", .duty, "提前向所在地的区宗教事务部门备案"⟩
theorem rule_8b3b780d39d7_10 (e : Evidence) :
    (review check_8b3b780d39d7_10 e = present check_8b3b780d39d7_10.mode ↔ eligible check_8b3b780d39d7_10 e ∧
      e.confirms check_8b3b780d39d7_10.conduct = .yes ∧ e.refutes check_8b3b780d39d7_10.conduct = .no) ∧
    (review check_8b3b780d39d7_10 e = absent check_8b3b780d39d7_10.mode ↔ eligible check_8b3b780d39d7_10 e ∧
      e.confirms check_8b3b780d39d7_10.conduct = .no ∧ e.refutes check_8b3b780d39d7_10.conduct = .yes) ∧
    (review check_8b3b780d39d7_10 e = .conflict ↔ eligible check_8b3b780d39d7_10 e ∧
      e.confirms check_8b3b780d39d7_10.conduct = .yes ∧ e.refutes check_8b3b780d39d7_10.conduct = .yes) :=
  outcomes check_8b3b780d39d7_10 e
example : tests check_8b3b780d39d7_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第二十条（节选）　对未完成义务教育的未成年犯和被采取强制性教育措施的未成年人，执行机关应当保证其继续接受义务教育。
应为事项正反记录核对
-/
def check_a5d0d9d206bc_20 : Rule :=
  ⟨"对未完成义务教育的未成年犯和被采取强制性教育措施的未成年人，执行机关", .duty, "保证其继续接受义务教育"⟩
theorem rule_a5d0d9d206bc_20 (e : Evidence) :
    (review check_a5d0d9d206bc_20 e = present check_a5d0d9d206bc_20.mode ↔ eligible check_a5d0d9d206bc_20 e ∧
      e.confirms check_a5d0d9d206bc_20.conduct = .yes ∧ e.refutes check_a5d0d9d206bc_20.conduct = .no) ∧
    (review check_a5d0d9d206bc_20 e = absent check_a5d0d9d206bc_20.mode ↔ eligible check_a5d0d9d206bc_20 e ∧
      e.confirms check_a5d0d9d206bc_20.conduct = .no ∧ e.refutes check_a5d0d9d206bc_20.conduct = .yes) ∧
    (review check_a5d0d9d206bc_20 e = .conflict ↔ eligible check_a5d0d9d206bc_20 e ∧
      e.confirms check_a5d0d9d206bc_20.conduct = .yes ∧ e.refutes check_a5d0d9d206bc_20.conduct = .yes) :=
  outcomes check_a5d0d9d206bc_20 e
example : tests check_a5d0d9d206bc_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612838a2617819
原文节选
第二十六条（节选）　市和区、县教育行政部门应当制定并完善校长聘任办法，加强对校长的培训，定期对校长进行考核，提高校长科学管理和组织实施素质教育的能力。
应为事项正反记录核对
-/
def check_a5d0d9d206bc_26 : Rule :=
  ⟨"市和区、县教育行政部门", .duty, "制定并完善校长聘任办法，加强对校长的培训，定期对校长进行考核，提高校长科学管理和组织实施素质教育的能力"⟩
theorem rule_a5d0d9d206bc_26 (e : Evidence) :
    (review check_a5d0d9d206bc_26 e = present check_a5d0d9d206bc_26.mode ↔ eligible check_a5d0d9d206bc_26 e ∧
      e.confirms check_a5d0d9d206bc_26.conduct = .yes ∧ e.refutes check_a5d0d9d206bc_26.conduct = .no) ∧
    (review check_a5d0d9d206bc_26 e = absent check_a5d0d9d206bc_26.mode ↔ eligible check_a5d0d9d206bc_26 e ∧
      e.confirms check_a5d0d9d206bc_26.conduct = .no ∧ e.refutes check_a5d0d9d206bc_26.conduct = .yes) ∧
    (review check_a5d0d9d206bc_26 e = .conflict ↔ eligible check_a5d0d9d206bc_26 e ∧
      e.confirms check_a5d0d9d206bc_26.conduct = .yes ∧ e.refutes check_a5d0d9d206bc_26.conduct = .yes) :=
  outcomes check_a5d0d9d206bc_26 e
example : tests check_a5d0d9d206bc_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第五条（节选）　本市各级人民代表大会代表应当坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督。
应为事项正反记录核对
-/
def check_05ecc0f8c64e_5 : Rule :=
  ⟨"本市各级人民代表大会代表", .duty, "坚持以人民为中心，践行全过程人民民主，始终同人民群众保持密切联系，忠实代表人民的利益和意志，自觉接受人民监督"⟩
theorem rule_05ecc0f8c64e_5 (e : Evidence) :
    (review check_05ecc0f8c64e_5 e = present check_05ecc0f8c64e_5.mode ↔ eligible check_05ecc0f8c64e_5 e ∧
      e.confirms check_05ecc0f8c64e_5.conduct = .yes ∧ e.refutes check_05ecc0f8c64e_5.conduct = .no) ∧
    (review check_05ecc0f8c64e_5 e = absent check_05ecc0f8c64e_5.mode ↔ eligible check_05ecc0f8c64e_5 e ∧
      e.confirms check_05ecc0f8c64e_5.conduct = .no ∧ e.refutes check_05ecc0f8c64e_5.conduct = .yes) ∧
    (review check_05ecc0f8c64e_5 e = .conflict ↔ eligible check_05ecc0f8c64e_5 e ∧
      e.confirms check_05ecc0f8c64e_5.conduct = .yes ∧ e.refutes check_05ecc0f8c64e_5.conduct = .yes) :=
  outcomes check_05ecc0f8c64e_5 e
example : tests check_05ecc0f8c64e_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第六条（节选）　本市各级人民代表大会代表应当忠于宪法，弘扬宪法精神，维护宪法权威，维护社会主义法制的统一和尊严，为推进全面依法治国、建设更高水平的社会主义法治国家贡献力量。
应为事项正反记录核对
-/
def check_05ecc0f8c64e_6 : Rule :=
  ⟨"本市各级人民代表大会代表", .duty, "忠于宪法，弘扬宪法精神，维护宪法权威，维护社会主义法制的统一和尊严，为推进全面依法治国、建设更高水平的社会主义法治国家贡献力量"⟩
theorem rule_05ecc0f8c64e_6 (e : Evidence) :
    (review check_05ecc0f8c64e_6 e = present check_05ecc0f8c64e_6.mode ↔ eligible check_05ecc0f8c64e_6 e ∧
      e.confirms check_05ecc0f8c64e_6.conduct = .yes ∧ e.refutes check_05ecc0f8c64e_6.conduct = .no) ∧
    (review check_05ecc0f8c64e_6 e = absent check_05ecc0f8c64e_6.mode ↔ eligible check_05ecc0f8c64e_6 e ∧
      e.confirms check_05ecc0f8c64e_6.conduct = .no ∧ e.refutes check_05ecc0f8c64e_6.conduct = .yes) ∧
    (review check_05ecc0f8c64e_6 e = .conflict ↔ eligible check_05ecc0f8c64e_6 e ∧
      e.confirms check_05ecc0f8c64e_6.conduct = .yes ∧ e.refutes check_05ecc0f8c64e_6.conduct = .yes) :=
  outcomes check_05ecc0f8c64e_6 e
example : tests check_05ecc0f8c64e_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第三十八条（节选）　代表依法执行代表职务占用本职工作的时间，其所在单位必须给予保障，按出勤对待，享受所在单位的工资和其他待遇。
应为事项正反记录核对
-/
def check_05ecc0f8c64e_38 : Rule :=
  ⟨"代表依法执行代表职务占用本职工作的时间，其所在单位", .duty, "给予保障，按出勤对待，享受所在单位的工资和其他待遇"⟩
theorem rule_05ecc0f8c64e_38 (e : Evidence) :
    (review check_05ecc0f8c64e_38 e = present check_05ecc0f8c64e_38.mode ↔ eligible check_05ecc0f8c64e_38 e ∧
      e.confirms check_05ecc0f8c64e_38.conduct = .yes ∧ e.refutes check_05ecc0f8c64e_38.conduct = .no) ∧
    (review check_05ecc0f8c64e_38 e = absent check_05ecc0f8c64e_38.mode ↔ eligible check_05ecc0f8c64e_38 e ∧
      e.confirms check_05ecc0f8c64e_38.conduct = .no ∧ e.refutes check_05ecc0f8c64e_38.conduct = .yes) ∧
    (review check_05ecc0f8c64e_38 e = .conflict ↔ eligible check_05ecc0f8c64e_38 e ∧
      e.confirms check_05ecc0f8c64e_38.conduct = .yes ∧ e.refutes check_05ecc0f8c64e_38.conduct = .yes) :=
  outcomes check_05ecc0f8c64e_38 e
example : tests check_05ecc0f8c64e_38 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198a7ef76cc001d
原文节选
第五十三条（节选）　代表应当坚定政治立场，履行政治责任，加强思想作风建设，自觉接受监督，自觉维护代表形象。
应为事项正反记录核对
-/
def check_05ecc0f8c64e_53 : Rule :=
  ⟨"代表", .duty, "坚定政治立场，履行政治责任，加强思想作风建设，自觉接受监督，自觉维护代表形象"⟩
theorem rule_05ecc0f8c64e_53 (e : Evidence) :
    (review check_05ecc0f8c64e_53 e = present check_05ecc0f8c64e_53.mode ↔ eligible check_05ecc0f8c64e_53 e ∧
      e.confirms check_05ecc0f8c64e_53.conduct = .yes ∧ e.refutes check_05ecc0f8c64e_53.conduct = .no) ∧
    (review check_05ecc0f8c64e_53 e = absent check_05ecc0f8c64e_53.mode ↔ eligible check_05ecc0f8c64e_53 e ∧
      e.confirms check_05ecc0f8c64e_53.conduct = .no ∧ e.refutes check_05ecc0f8c64e_53.conduct = .yes) ∧
    (review check_05ecc0f8c64e_53 e = .conflict ↔ eligible check_05ecc0f8c64e_53 e ∧
      e.confirms check_05ecc0f8c64e_53.conduct = .yes ∧ e.refutes check_05ecc0f8c64e_53.conduct = .yes) :=
  outcomes check_05ecc0f8c64e_53 e
example : tests check_05ecc0f8c64e_53 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff
原文节选
第二十六条（节选）　承担战略物资储备任务的单位，应当按照有关规定储备物资。
应为事项正反记录核对
-/
def check_3a0d0d1d67c3_26 : Rule :=
  ⟨"承担战略物资储备任务的单位，", .duty, "按照有关规定储备物资"⟩
theorem rule_3a0d0d1d67c3_26 (e : Evidence) :
    (review check_3a0d0d1d67c3_26 e = present check_3a0d0d1d67c3_26.mode ↔ eligible check_3a0d0d1d67c3_26 e ∧
      e.confirms check_3a0d0d1d67c3_26.conduct = .yes ∧ e.refutes check_3a0d0d1d67c3_26.conduct = .no) ∧
    (review check_3a0d0d1d67c3_26 e = absent check_3a0d0d1d67c3_26.mode ↔ eligible check_3a0d0d1d67c3_26 e ∧
      e.confirms check_3a0d0d1d67c3_26.conduct = .no ∧ e.refutes check_3a0d0d1d67c3_26.conduct = .yes) ∧
    (review check_3a0d0d1d67c3_26 e = .conflict ↔ eligible check_3a0d0d1d67c3_26 e ∧
      e.confirms check_3a0d0d1d67c3_26.conduct = .yes ∧ e.refutes check_3a0d0d1d67c3_26.conduct = .yes) :=
  outcomes check_3a0d0d1d67c3_26 e
example : tests check_3a0d0d1d67c3_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国国防动员法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5fe6314ff
原文节选
第三十七条（节选）　民用资源的所有者和管理者，应当予以配合。
应为事项正反记录核对
-/
def check_3a0d0d1d67c3_37 : Rule :=
  ⟨"民用资源的所有者和管理者，", .duty, "予以配合"⟩
theorem rule_3a0d0d1d67c3_37 (e : Evidence) :
    (review check_3a0d0d1d67c3_37 e = present check_3a0d0d1d67c3_37.mode ↔ eligible check_3a0d0d1d67c3_37 e ∧
      e.confirms check_3a0d0d1d67c3_37.conduct = .yes ∧ e.refutes check_3a0d0d1d67c3_37.conduct = .no) ∧
    (review check_3a0d0d1d67c3_37 e = absent check_3a0d0d1d67c3_37.mode ↔ eligible check_3a0d0d1d67c3_37 e ∧
      e.confirms check_3a0d0d1d67c3_37.conduct = .no ∧ e.refutes check_3a0d0d1d67c3_37.conduct = .yes) ∧
    (review check_3a0d0d1d67c3_37 e = .conflict ↔ eligible check_3a0d0d1d67c3_37 e ∧
      e.confirms check_3a0d0d1d67c3_37.conduct = .yes ∧ e.refutes check_3a0d0d1d67c3_37.conduct = .yes) :=
  outcomes check_3a0d0d1d67c3_37 e
example : tests check_3a0d0d1d67c3_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第十五条（节选）　如遇票数相等不能确定当选人时，应当就票数相等的候选人重新投票。
应为事项正反记录核对
-/
def check_20c636b1e497_15 : Rule :=
  ⟨"如遇票数相等不能确定当选人时，", .duty, "就票数相等的候选人重新投票"⟩
theorem rule_20c636b1e497_15 (e : Evidence) :
    (review check_20c636b1e497_15 e = present check_20c636b1e497_15.mode ↔ eligible check_20c636b1e497_15 e ∧
      e.confirms check_20c636b1e497_15.conduct = .yes ∧ e.refutes check_20c636b1e497_15.conduct = .no) ∧
    (review check_20c636b1e497_15 e = absent check_20c636b1e497_15.mode ↔ eligible check_20c636b1e497_15 e ∧
      e.confirms check_20c636b1e497_15.conduct = .no ∧ e.refutes check_20c636b1e497_15.conduct = .yes) ∧
    (review check_20c636b1e497_15 e = .conflict ↔ eligible check_20c636b1e497_15 e ∧
      e.confirms check_20c636b1e497_15.conduct = .yes ∧ e.refutes check_20c636b1e497_15.conduct = .yes) :=
  outcomes check_20c636b1e497_15 e
example : tests check_20c636b1e497_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba4852d46451
原文节选
第二十六条（节选）　各级人民政府及街道办事处对做出突出贡献的居民委员会及其成员应当给予表彰。
应为事项正反记录核对
-/
def check_20c636b1e497_26 : Rule :=
  ⟨"各级人民政府及街道办事处对做出突出贡献的居民委员会及其成员", .duty, "给予表彰"⟩
theorem rule_20c636b1e497_26 (e : Evidence) :
    (review check_20c636b1e497_26 e = present check_20c636b1e497_26.mode ↔ eligible check_20c636b1e497_26 e ∧
      e.confirms check_20c636b1e497_26.conduct = .yes ∧ e.refutes check_20c636b1e497_26.conduct = .no) ∧
    (review check_20c636b1e497_26 e = absent check_20c636b1e497_26.mode ↔ eligible check_20c636b1e497_26 e ∧
      e.confirms check_20c636b1e497_26.conduct = .no ∧ e.refutes check_20c636b1e497_26.conduct = .yes) ∧
    (review check_20c636b1e497_26 e = .conflict ↔ eligible check_20c636b1e497_26 e ∧
      e.confirms check_20c636b1e497_26.conduct = .yes ∧ e.refutes check_20c636b1e497_26.conduct = .yes) :=
  outcomes check_20c636b1e497_26 e
example : tests check_20c636b1e497_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e82327dff
原文节选
第八条（节选）　市人民代表大会和归侨、侨眷人数较多的区、县人民代表大会应当有适当名额的归侨、侨眷代表。
应为事项正反记录核对
-/
def check_c74f1b2cd4e7_8 : Rule :=
  ⟨"市人民代表大会和归侨、侨眷人数较多的区、县人民代表大会", .duty, "有适当名额的归侨、侨眷代表"⟩
theorem rule_c74f1b2cd4e7_8 (e : Evidence) :
    (review check_c74f1b2cd4e7_8 e = present check_c74f1b2cd4e7_8.mode ↔ eligible check_c74f1b2cd4e7_8 e ∧
      e.confirms check_c74f1b2cd4e7_8.conduct = .yes ∧ e.refutes check_c74f1b2cd4e7_8.conduct = .no) ∧
    (review check_c74f1b2cd4e7_8 e = absent check_c74f1b2cd4e7_8.mode ↔ eligible check_c74f1b2cd4e7_8 e ∧
      e.confirms check_c74f1b2cd4e7_8.conduct = .no ∧ e.refutes check_c74f1b2cd4e7_8.conduct = .yes) ∧
    (review check_c74f1b2cd4e7_8 e = .conflict ↔ eligible check_c74f1b2cd4e7_8 e ∧
      e.confirms check_c74f1b2cd4e7_8.conduct = .yes ∧ e.refutes check_c74f1b2cd4e7_8.conduct = .yes) :=
  outcomes check_c74f1b2cd4e7_8 e
example : tests check_c74f1b2cd4e7_8 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba96f55868ac
原文节选
第五条（节选）　村民委员会应当协助乡、民族乡、镇的人民政府开展工作。
应为事项正反记录核对
-/
def check_0cb8576f97a7_5 : Rule :=
  ⟨"村民委员会", .duty, "协助乡、民族乡、镇的人民政府开展工作"⟩
theorem rule_0cb8576f97a7_5 (e : Evidence) :
    (review check_0cb8576f97a7_5 e = present check_0cb8576f97a7_5.mode ↔ eligible check_0cb8576f97a7_5 e ∧
      e.confirms check_0cb8576f97a7_5.conduct = .yes ∧ e.refutes check_0cb8576f97a7_5.conduct = .no) ∧
    (review check_0cb8576f97a7_5 e = absent check_0cb8576f97a7_5.mode ↔ eligible check_0cb8576f97a7_5 e ∧
      e.confirms check_0cb8576f97a7_5.conduct = .no ∧ e.refutes check_0cb8576f97a7_5.conduct = .yes) ∧
    (review check_0cb8576f97a7_5 e = .conflict ↔ eligible check_0cb8576f97a7_5 e ∧
      e.confirms check_0cb8576f97a7_5.conduct = .yes ∧ e.refutes check_0cb8576f97a7_5.conduct = .yes) :=
  outcomes check_0cb8576f97a7_5 e
example : tests check_0cb8576f97a7_5 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8b939e82f5c
原文节选
第十条（节选）　集体所有的森林、林木和林地使用权的流转，村集体经济组织或者村民委员会必须依照法定程序办理。
应为事项正反记录核对
-/
def check_2e2c415bb730_10 : Rule :=
  ⟨"集体所有的森林、林木和林地使用权的流转，村集体经济组织或者村民委员会", .duty, "依照法定程序办理"⟩
theorem rule_2e2c415bb730_10 (e : Evidence) :
    (review check_2e2c415bb730_10 e = present check_2e2c415bb730_10.mode ↔ eligible check_2e2c415bb730_10 e ∧
      e.confirms check_2e2c415bb730_10.conduct = .yes ∧ e.refutes check_2e2c415bb730_10.conduct = .no) ∧
    (review check_2e2c415bb730_10 e = absent check_2e2c415bb730_10.mode ↔ eligible check_2e2c415bb730_10 e ∧
      e.confirms check_2e2c415bb730_10.conduct = .no ∧ e.refutes check_2e2c415bb730_10.conduct = .yes) ∧
    (review check_2e2c415bb730_10 e = .conflict ↔ eligible check_2e2c415bb730_10 e ∧
      e.confirms check_2e2c415bb730_10.conduct = .yes ∧ e.refutes check_2e2c415bb730_10.conduct = .yes) :=
  outcomes check_2e2c415bb730_10 e
example : tests check_2e2c415bb730_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国种子法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016835a14e09080a
原文节选
第二十七条（节选）　从事种子生产经营的，应当依法取得种子生产经营许可证。
应为事项正反记录核对
-/
def check_cde4d7109e23_27 : Rule :=
  ⟨"从事种子生产经营的，", .duty, "依法取得种子生产经营许可证"⟩
theorem rule_cde4d7109e23_27 (e : Evidence) :
    (review check_cde4d7109e23_27 e = present check_cde4d7109e23_27.mode ↔ eligible check_cde4d7109e23_27 e ∧
      e.confirms check_cde4d7109e23_27.conduct = .yes ∧ e.refutes check_cde4d7109e23_27.conduct = .no) ∧
    (review check_cde4d7109e23_27 e = absent check_cde4d7109e23_27.mode ↔ eligible check_cde4d7109e23_27 e ∧
      e.confirms check_cde4d7109e23_27.conduct = .no ∧ e.refutes check_cde4d7109e23_27.conduct = .yes) ∧
    (review check_cde4d7109e23_27 e = .conflict ↔ eligible check_cde4d7109e23_27 e ∧
      e.confirms check_cde4d7109e23_27.conduct = .yes ∧ e.refutes check_cde4d7109e23_27.conduct = .yes) :=
  outcomes check_cde4d7109e23_27 e
example : tests check_cde4d7109e23_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc2a9e0c7a
原文节选
第六条（节选）　在本市未登记常住户口或者未在本市持续合法居住半年以上的公民，不得发动、组织、参加本市公民举行的集会、游行、示威。
禁止事项正反记录核对
-/
def check_630fae7820ff_6 : Rule :=
  ⟨"在本市未登记常住户口或者未在本市持续合法居住半年以上的公民，", .ban, "发动、组织、参加本市公民举行的集会、游行、示威"⟩
theorem rule_630fae7820ff_6 (e : Evidence) :
    (review check_630fae7820ff_6 e = present check_630fae7820ff_6.mode ↔ eligible check_630fae7820ff_6 e ∧
      e.confirms check_630fae7820ff_6.conduct = .yes ∧ e.refutes check_630fae7820ff_6.conduct = .no) ∧
    (review check_630fae7820ff_6 e = absent check_630fae7820ff_6.mode ↔ eligible check_630fae7820ff_6 e ∧
      e.confirms check_630fae7820ff_6.conduct = .no ∧ e.refutes check_630fae7820ff_6.conduct = .yes) ∧
    (review check_630fae7820ff_6 e = .conflict ↔ eligible check_630fae7820ff_6 e ∧
      e.confirms check_630fae7820ff_6.conduct = .yes ∧ e.refutes check_630fae7820ff_6.conduct = .yes) :=
  outcomes check_630fae7820ff_6 e
example : tests check_630fae7820ff_6 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .forbiddenSeen, .pending, .forbiddenAbsent, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818996dba40189b036c3a87c12
原文节选
第十条（节选）　全国家庭教育宣传周期间，各级人民政府及其有关部门和单位，应当集中开展多种形式的家庭教育宣传活动。
应为事项正反记录核对
-/
def check_c3fd5a83cc88_10 : Rule :=
  ⟨"全国家庭教育宣传周期间，各级人民政府及其有关部门和单位，", .duty, "集中开展多种形式的家庭教育宣传活动"⟩
theorem rule_c3fd5a83cc88_10 (e : Evidence) :
    (review check_c3fd5a83cc88_10 e = present check_c3fd5a83cc88_10.mode ↔ eligible check_c3fd5a83cc88_10 e ∧
      e.confirms check_c3fd5a83cc88_10.conduct = .yes ∧ e.refutes check_c3fd5a83cc88_10.conduct = .no) ∧
    (review check_c3fd5a83cc88_10 e = absent check_c3fd5a83cc88_10.mode ↔ eligible check_c3fd5a83cc88_10 e ∧
      e.confirms check_c3fd5a83cc88_10.conduct = .no ∧ e.refutes check_c3fd5a83cc88_10.conduct = .yes) ∧
    (review check_c3fd5a83cc88_10 e = .conflict ↔ eligible check_c3fd5a83cc88_10 e ∧
      e.confirms check_c3fd5a83cc88_10.conduct = .yes ∧ e.refutes check_c3fd5a83cc88_10.conduct = .yes) :=
  outcomes check_c3fd5a83cc88_10 e
example : tests check_c3fd5a83cc88_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401763c62cf1956d9
原文节选
第十一条（节选）　工会劳动法律监督委员会、工会劳动法律监督员履行本条第一款第五项、第六项规定的职责确有困难的，可以提请上级工会代为履行。
可选事项正反记录核对
-/
def check_6583d99f1c45_11 : Rule :=
  ⟨"工会劳动法律监督委员会、工会劳动法律监督员履行本条第一款第五项、第六项规定的职责确有困难的，", .choice, "提请上级工会代为履行"⟩
theorem rule_6583d99f1c45_11 (e : Evidence) :
    (review check_6583d99f1c45_11 e = present check_6583d99f1c45_11.mode ↔ eligible check_6583d99f1c45_11 e ∧
      e.confirms check_6583d99f1c45_11.conduct = .yes ∧ e.refutes check_6583d99f1c45_11.conduct = .no) ∧
    (review check_6583d99f1c45_11 e = absent check_6583d99f1c45_11.mode ↔ eligible check_6583d99f1c45_11 e ∧
      e.confirms check_6583d99f1c45_11.conduct = .no ∧ e.refutes check_6583d99f1c45_11.conduct = .yes) ∧
    (review check_6583d99f1c45_11 e = .conflict ↔ eligible check_6583d99f1c45_11 e ∧
      e.confirms check_6583d99f1c45_11.conduct = .yes ∧ e.refutes check_6583d99f1c45_11.conduct = .yes) :=
  outcomes check_6583d99f1c45_11 e
example : tests check_6583d99f1c45_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市市场主体登记管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e6c10eaea0429
原文节选
第十一条（节选）　申请人应当对提交材料的真实性、合法性和有效性负责。
应为事项正反记录核对
-/
def check_7ca75783b055_11 : Rule :=
  ⟨"申请人", .duty, "对提交材料的真实性、合法性和有效性负责"⟩
theorem rule_7ca75783b055_11 (e : Evidence) :
    (review check_7ca75783b055_11 e = present check_7ca75783b055_11.mode ↔ eligible check_7ca75783b055_11 e ∧
      e.confirms check_7ca75783b055_11.conduct = .yes ∧ e.refutes check_7ca75783b055_11.conduct = .no) ∧
    (review check_7ca75783b055_11 e = absent check_7ca75783b055_11.mode ↔ eligible check_7ca75783b055_11 e ∧
      e.confirms check_7ca75783b055_11.conduct = .no ∧ e.refutes check_7ca75783b055_11.conduct = .yes) ∧
    (review check_7ca75783b055_11 e = .conflict ↔ eligible check_7ca75783b055_11 e ∧
      e.confirms check_7ca75783b055_11.conduct = .yes ∧ e.refutes check_7ca75783b055_11.conduct = .yes) :=
  outcomes check_7ca75783b055_11 e
example : tests check_7ca75783b055_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02fdc8770c0
原文节选
第三十二条（节选）　在建设工程合同中涉及工程造价调整的,双方当事人应当在建设工程合同中约定工程造价调整因素和调整方法。
应为事项正反记录核对
-/
def check_11269947277d_32 : Rule :=
  ⟨"在建设工程合同中涉及工程造价调整的,双方当事人", .duty, "在建设工程合同中约定工程造价调整因素和调整方法"⟩
theorem rule_11269947277d_32 (e : Evidence) :
    (review check_11269947277d_32 e = present check_11269947277d_32.mode ↔ eligible check_11269947277d_32 e ∧
      e.confirms check_11269947277d_32.conduct = .yes ∧ e.refutes check_11269947277d_32.conduct = .no) ∧
    (review check_11269947277d_32 e = absent check_11269947277d_32.mode ↔ eligible check_11269947277d_32 e ∧
      e.confirms check_11269947277d_32.conduct = .no ∧ e.refutes check_11269947277d_32.conduct = .yes) ∧
    (review check_11269947277d_32 e = .conflict ↔ eligible check_11269947277d_32 e ∧
      e.confirms check_11269947277d_32.conduct = .yes ∧ e.refutes check_11269947277d_32.conduct = .yes) :=
  outcomes check_11269947277d_32 e
example : tests check_11269947277d_32 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0410ed5748e
原文节选
第四条（节选）　建设工程施工安全管理应当坚持以人为本、安全第一、预防为主、综合治理的方针。
应为事项正反记录核对
-/
def check_a0e88c5e36be_4 : Rule :=
  ⟨"建设工程施工安全管理", .duty, "坚持以人为本、安全第一、预防为主、综合治理的方针"⟩
theorem rule_a0e88c5e36be_4 (e : Evidence) :
    (review check_a0e88c5e36be_4 e = present check_a0e88c5e36be_4.mode ↔ eligible check_a0e88c5e36be_4 e ∧
      e.confirms check_a0e88c5e36be_4.conduct = .yes ∧ e.refutes check_a0e88c5e36be_4.conduct = .no) ∧
    (review check_a0e88c5e36be_4 e = absent check_a0e88c5e36be_4.mode ↔ eligible check_a0e88c5e36be_4 e ∧
      e.confirms check_a0e88c5e36be_4.conduct = .no ∧ e.refutes check_a0e88c5e36be_4.conduct = .yes) ∧
    (review check_a0e88c5e36be_4 e = .conflict ↔ eligible check_a0e88c5e36be_4 e ∧
      e.confirms check_a0e88c5e36be_4.conduct = .yes ∧ e.refutes check_a0e88c5e36be_4.conduct = .yes) :=
  outcomes check_a0e88c5e36be_4 e
example : tests check_a0e88c5e36be_4 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市征兵工作若干规定》
https://flk.npc.gov.cn/detail?id=ff80818197ef49f70197f1fae9cb07ac
原文节选
第十七条（节选）　负责体格检查工作的医务人员，应当经区人民政府征兵办公室培训考核，严格执行应征公民体格检查标准、检查办法和其他有关规定，保证体格检查工作的质量。
应为事项正反记录核对
-/
def check_944667664713_17 : Rule :=
  ⟨"负责体格检查工作的医务人员，", .duty, "经区人民政府征兵办公室培训考核，严格执行应征公民体格检查标准、检查办法和其他有关规定，保证体格检查工作的质量"⟩
theorem rule_944667664713_17 (e : Evidence) :
    (review check_944667664713_17 e = present check_944667664713_17.mode ↔ eligible check_944667664713_17 e ∧
      e.confirms check_944667664713_17.conduct = .yes ∧ e.refutes check_944667664713_17.conduct = .no) ∧
    (review check_944667664713_17 e = absent check_944667664713_17.mode ↔ eligible check_944667664713_17 e ∧
      e.confirms check_944667664713_17.conduct = .no ∧ e.refutes check_944667664713_17.conduct = .yes) ∧
    (review check_944667664713_17 e = .conflict ↔ eligible check_944667664713_17 e ∧
      e.confirms check_944667664713_17.conduct = .yes ∧ e.refutes check_944667664713_17.conduct = .yes) :=
  outcomes check_944667664713_17 e
example : tests check_944667664713_17 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839758c78ee
原文节选
第三十条（节选）　房地产经纪机构需要对所委托的房地产进行实地勘察的，委托人应当予以配合。
应为事项正反记录核对
-/
def check_fd2c5a07b0f7_30 : Rule :=
  ⟨"房地产经纪机构需要对所委托的房地产进行实地勘察的，委托人", .duty, "予以配合"⟩
theorem rule_fd2c5a07b0f7_30 (e : Evidence) :
    (review check_fd2c5a07b0f7_30 e = present check_fd2c5a07b0f7_30.mode ↔ eligible check_fd2c5a07b0f7_30 e ∧
      e.confirms check_fd2c5a07b0f7_30.conduct = .yes ∧ e.refutes check_fd2c5a07b0f7_30.conduct = .no) ∧
    (review check_fd2c5a07b0f7_30 e = absent check_fd2c5a07b0f7_30.mode ↔ eligible check_fd2c5a07b0f7_30 e ∧
      e.confirms check_fd2c5a07b0f7_30.conduct = .no ∧ e.refutes check_fd2c5a07b0f7_30.conduct = .yes) ∧
    (review check_fd2c5a07b0f7_30 e = .conflict ↔ eligible check_fd2c5a07b0f7_30 e ∧
      e.confirms check_fd2c5a07b0f7_30.conduct = .yes ∧ e.refutes check_fd2c5a07b0f7_30.conduct = .yes) :=
  outcomes check_fd2c5a07b0f7_30 e
example : tests check_fd2c5a07b0f7_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第十二条（节选）　房屋所有人应当承担房屋修缮责任。
应为事项正反记录核对
-/
def check_e762b438bbcc_12 : Rule :=
  ⟨"房屋所有人", .duty, "承担房屋修缮责任"⟩
theorem rule_e762b438bbcc_12 (e : Evidence) :
    (review check_e762b438bbcc_12 e = present check_e762b438bbcc_12.mode ↔ eligible check_e762b438bbcc_12 e ∧
      e.confirms check_e762b438bbcc_12.conduct = .yes ∧ e.refutes check_e762b438bbcc_12.conduct = .no) ∧
    (review check_e762b438bbcc_12 e = absent check_e762b438bbcc_12.mode ↔ eligible check_e762b438bbcc_12 e ∧
      e.confirms check_e762b438bbcc_12.conduct = .no ∧ e.refutes check_e762b438bbcc_12.conduct = .yes) ∧
    (review check_e762b438bbcc_12 e = .conflict ↔ eligible check_e762b438bbcc_12 e ∧
      e.confirms check_e762b438bbcc_12.conduct = .yes ∧ e.refutes check_e762b438bbcc_12.conduct = .yes) :=
  outcomes check_e762b438bbcc_12 e
example : tests check_e762b438bbcc_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市房屋安全使用管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8ff415134c2
原文节选
第二十三条（节选）　有关单位或者个人对房屋安全鉴定工作应当予以配合。
应为事项正反记录核对
-/
def check_e762b438bbcc_23 : Rule :=
  ⟨"有关单位或者个人对房屋安全鉴定工作", .duty, "予以配合"⟩
theorem rule_e762b438bbcc_23 (e : Evidence) :
    (review check_e762b438bbcc_23 e = present check_e762b438bbcc_23.mode ↔ eligible check_e762b438bbcc_23 e ∧
      e.confirms check_e762b438bbcc_23.conduct = .yes ∧ e.refutes check_e762b438bbcc_23.conduct = .no) ∧
    (review check_e762b438bbcc_23 e = absent check_e762b438bbcc_23.mode ↔ eligible check_e762b438bbcc_23 e ∧
      e.confirms check_e762b438bbcc_23.conduct = .no ∧ e.refutes check_e762b438bbcc_23.conduct = .yes) ∧
    (review check_e762b438bbcc_23 e = .conflict ↔ eligible check_e762b438bbcc_23 e ∧
      e.confirms check_e762b438bbcc_23.conduct = .yes ∧ e.refutes check_e762b438bbcc_23.conduct = .yes) :=
  outcomes check_e762b438bbcc_23 e
example : tests check_e762b438bbcc_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市招标投标条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cfff600fcd
原文节选
第二十八条（节选）　特殊招标项目可以由招标人直接确定评标专家。
可选事项正反记录核对
-/
def check_ace1addfd1ec_28 : Rule :=
  ⟨"特殊招标项目", .choice, "由招标人直接确定评标专家"⟩
theorem rule_ace1addfd1ec_28 (e : Evidence) :
    (review check_ace1addfd1ec_28 e = present check_ace1addfd1ec_28.mode ↔ eligible check_ace1addfd1ec_28 e ∧
      e.confirms check_ace1addfd1ec_28.conduct = .yes ∧ e.refutes check_ace1addfd1ec_28.conduct = .no) ∧
    (review check_ace1addfd1ec_28 e = absent check_ace1addfd1ec_28.mode ↔ eligible check_ace1addfd1ec_28 e ∧
      e.confirms check_ace1addfd1ec_28.conduct = .no ∧ e.refutes check_ace1addfd1ec_28.conduct = .yes) ∧
    (review check_ace1addfd1ec_28 e = .conflict ↔ eligible check_ace1addfd1ec_28 e ∧
      e.confirms check_ace1addfd1ec_28.conduct = .yes ∧ e.refutes check_ace1addfd1ec_28.conduct = .yes) :=
  outcomes check_ace1addfd1ec_28 e
example : tests check_ace1addfd1ec_28 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市推进京津冀社会保障卡一卡通规定》
https://flk.npc.gov.cn/detail?id=ff80818192289516019275bcdec9700a
原文节选
第十六条（节选）　京津冀一卡通应用场所应当考虑老年人、残疾人等社会成员的需求，提供无障碍设施设备和便利服务。
应为事项正反记录核对
-/
def check_40bc20663135_16 : Rule :=
  ⟨"京津冀一卡通应用场所", .duty, "考虑老年人、残疾人等社会成员的需求，提供无障碍设施设备和便利服务"⟩
theorem rule_40bc20663135_16 (e : Evidence) :
    (review check_40bc20663135_16 e = present check_40bc20663135_16.mode ↔ eligible check_40bc20663135_16 e ∧
      e.confirms check_40bc20663135_16.conduct = .yes ∧ e.refutes check_40bc20663135_16.conduct = .no) ∧
    (review check_40bc20663135_16 e = absent check_40bc20663135_16.mode ↔ eligible check_40bc20663135_16 e ∧
      e.confirms check_40bc20663135_16.conduct = .no ∧ e.refutes check_40bc20663135_16.conduct = .yes) ∧
    (review check_40bc20663135_16 e = .conflict ↔ eligible check_40bc20663135_16 e ∧
      e.confirms check_40bc20663135_16.conduct = .yes ∧ e.refutes check_40bc20663135_16.conduct = .yes) :=
  outcomes check_40bc20663135_16 e
example : tests check_40bc20663135_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市推进北方国际航运枢纽建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149f83017b2a32be6f24a5
原文节选
第十一条（节选）　市交通运输部门应当会同有关部门，根据天津北方国际航运枢纽建设需要，科学统筹岸线、码头、航道和锚地等各项资源，提升集装箱、滚装、邮轮等泊位能级以及航道、锚地适应能力，提高港口综合通过能力。
应为事项正反记录核对
-/
def check_72f30b0c0fa3_11 : Rule :=
  ⟨"市交通运输部门", .duty, "会同有关部门，根据天津北方国际航运枢纽建设需要，科学统筹岸线、码头、航道和锚地等各项资源，提升集装箱、滚装、邮轮等泊位能级以及航道、锚地适应能力，提高港口综合通过能力"⟩
theorem rule_72f30b0c0fa3_11 (e : Evidence) :
    (review check_72f30b0c0fa3_11 e = present check_72f30b0c0fa3_11.mode ↔ eligible check_72f30b0c0fa3_11 e ∧
      e.confirms check_72f30b0c0fa3_11.conduct = .yes ∧ e.refutes check_72f30b0c0fa3_11.conduct = .no) ∧
    (review check_72f30b0c0fa3_11 e = absent check_72f30b0c0fa3_11.mode ↔ eligible check_72f30b0c0fa3_11 e ∧
      e.confirms check_72f30b0c0fa3_11.conduct = .no ∧ e.refutes check_72f30b0c0fa3_11.conduct = .yes) ∧
    (review check_72f30b0c0fa3_11 e = .conflict ↔ eligible check_72f30b0c0fa3_11 e ∧
      e.confirms check_72f30b0c0fa3_11.conduct = .yes ∧ e.refutes check_72f30b0c0fa3_11.conduct = .yes) :=
  outcomes check_72f30b0c0fa3_11 e
example : tests check_72f30b0c0fa3_11 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第三条（节选）　市级政府投资资金应当投向市场不能有效配置资源的社会公益服务、公共基础设施、农业农村、生态环境保护、重大科技进步、社会管理、国家安全等公共领域的项目，以非经营性项目为主。
应为事项正反记录核对
-/
def check_b1a2fea0e82d_3 : Rule :=
  ⟨"市级政府投资资金", .duty, "投向市场不能有效配置资源的社会公益服务、公共基础设施、农业农村、生态环境保护、重大科技进步、社会管理、国家安全等公共领域的项目，以非经营性项目为主"⟩
theorem rule_b1a2fea0e82d_3 (e : Evidence) :
    (review check_b1a2fea0e82d_3 e = present check_b1a2fea0e82d_3.mode ↔ eligible check_b1a2fea0e82d_3 e ∧
      e.confirms check_b1a2fea0e82d_3.conduct = .yes ∧ e.refutes check_b1a2fea0e82d_3.conduct = .no) ∧
    (review check_b1a2fea0e82d_3 e = absent check_b1a2fea0e82d_3.mode ↔ eligible check_b1a2fea0e82d_3 e ∧
      e.confirms check_b1a2fea0e82d_3.conduct = .no ∧ e.refutes check_b1a2fea0e82d_3.conduct = .yes) ∧
    (review check_b1a2fea0e82d_3 e = .conflict ↔ eligible check_b1a2fea0e82d_3 e ∧
      e.confirms check_b1a2fea0e82d_3.conduct = .yes ∧ e.refutes check_b1a2fea0e82d_3.conduct = .yes) :=
  outcomes check_b1a2fea0e82d_3 e
example : tests check_b1a2fea0e82d_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第十五条（节选）　可行性研究报告应当全面分析论证建设项目在技术和经济上的可行性以及社会效益、节能、资源综合利用、生态环境影响、社会稳定风险等，达到国家规定的深度，并对项目资金等主要建设条件的落实情况作出说明。
应为事项正反记录核对
-/
def check_b1a2fea0e82d_15 : Rule :=
  ⟨"可行性研究报告", .duty, "全面分析论证建设项目在技术和经济上的可行性以及社会效益、节能、资源综合利用、生态环境影响、社会稳定风险等，达到国家规定的深度，并对项目资金等主要建设条件的落实情况作出说明"⟩
theorem rule_b1a2fea0e82d_15 (e : Evidence) :
    (review check_b1a2fea0e82d_15 e = present check_b1a2fea0e82d_15.mode ↔ eligible check_b1a2fea0e82d_15 e ∧
      e.confirms check_b1a2fea0e82d_15.conduct = .yes ∧ e.refutes check_b1a2fea0e82d_15.conduct = .no) ∧
    (review check_b1a2fea0e82d_15 e = absent check_b1a2fea0e82d_15.mode ↔ eligible check_b1a2fea0e82d_15 e ∧
      e.confirms check_b1a2fea0e82d_15.conduct = .no ∧ e.refutes check_b1a2fea0e82d_15.conduct = .yes) ∧
    (review check_b1a2fea0e82d_15 e = .conflict ↔ eligible check_b1a2fea0e82d_15 e ∧
      e.confirms check_b1a2fea0e82d_15.conduct = .yes ∧ e.refutes check_b1a2fea0e82d_15.conduct = .yes) :=
  outcomes check_b1a2fea0e82d_15 e
example : tests check_b1a2fea0e82d_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市政府投资管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c8a35e13f3fc5
原文节选
第十九条（节选）　市发展改革部门和各行业主管部门应当通过在线平台列明与政府投资有关的规划、产业政策等，公开政府投资项目审批的办理流程、办理时限等，并为项目单位提供相关咨询服务。
应为事项正反记录核对
-/
def check_b1a2fea0e82d_19 : Rule :=
  ⟨"市发展改革部门和各行业主管部门", .duty, "通过在线平台列明与政府投资有关的规划、产业政策等，公开政府投资项目审批的办理流程、办理时限等，并为项目单位提供相关咨询服务"⟩
theorem rule_b1a2fea0e82d_19 (e : Evidence) :
    (review check_b1a2fea0e82d_19 e = present check_b1a2fea0e82d_19.mode ↔ eligible check_b1a2fea0e82d_19 e ∧
      e.confirms check_b1a2fea0e82d_19.conduct = .yes ∧ e.refutes check_b1a2fea0e82d_19.conduct = .no) ∧
    (review check_b1a2fea0e82d_19 e = absent check_b1a2fea0e82d_19.mode ↔ eligible check_b1a2fea0e82d_19 e ∧
      e.confirms check_b1a2fea0e82d_19.conduct = .no ∧ e.refutes check_b1a2fea0e82d_19.conduct = .yes) ∧
    (review check_b1a2fea0e82d_19 e = .conflict ↔ eligible check_b1a2fea0e82d_19 e ∧
      e.confirms check_b1a2fea0e82d_19.conduct = .yes ∧ e.refutes check_b1a2fea0e82d_19.conduct = .yes) :=
  outcomes check_b1a2fea0e82d_19 e
example : tests check_b1a2fea0e82d_19 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817d7e729d017d8eacbcbc20c5
原文节选
第十三条（节选）　教育督导委员会对本级人民政府有关部门、派出机构和下一级人民政府，应当每五年至少实施一次专项督导和综合督导。
应为事项正反记录核对
-/
def check_3335d2aa1361_13 : Rule :=
  ⟨"教育督导委员会对本级人民政府有关部门、派出机构和下一级人民政府，", .duty, "每五年至少实施一次专项督导和综合督导"⟩
theorem rule_3335d2aa1361_13 (e : Evidence) :
    (review check_3335d2aa1361_13 e = present check_3335d2aa1361_13.mode ↔ eligible check_3335d2aa1361_13 e ∧
      e.confirms check_3335d2aa1361_13.conduct = .yes ∧ e.refutes check_3335d2aa1361_13.conduct = .no) ∧
    (review check_3335d2aa1361_13 e = absent check_3335d2aa1361_13.mode ↔ eligible check_3335d2aa1361_13 e ∧
      e.confirms check_3335d2aa1361_13.conduct = .no ∧ e.refutes check_3335d2aa1361_13.conduct = .yes) ∧
    (review check_3335d2aa1361_13 e = .conflict ↔ eligible check_3335d2aa1361_13 e ∧
      e.confirms check_3335d2aa1361_13.conduct = .yes ∧ e.refutes check_3335d2aa1361_13.conduct = .yes) :=
  outcomes check_3335d2aa1361_13 e
example : tests check_3335d2aa1361_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebab3414c69b6
原文节选
第三十条（节选）　选民如果是文盲或者其他原因不能填写选票的，可以委托除正式候选人、竞选人和村民选举委员会成员之外的人员代写。
可选事项正反记录核对
-/
def check_86e101a0c174_30 : Rule :=
  ⟨"选民如果是文盲或者其他原因不能填写选票的，", .choice, "委托除正式候选人、竞选人和村民选举委员会成员之外的人员代写"⟩
theorem rule_86e101a0c174_30 (e : Evidence) :
    (review check_86e101a0c174_30 e = present check_86e101a0c174_30.mode ↔ eligible check_86e101a0c174_30 e ∧
      e.confirms check_86e101a0c174_30.conduct = .yes ∧ e.refutes check_86e101a0c174_30.conduct = .no) ∧
    (review check_86e101a0c174_30 e = absent check_86e101a0c174_30.mode ↔ eligible check_86e101a0c174_30 e ∧
      e.confirms check_86e101a0c174_30.conduct = .no ∧ e.refutes check_86e101a0c174_30.conduct = .yes) ∧
    (review check_86e101a0c174_30 e = .conflict ↔ eligible check_86e101a0c174_30 e ∧
      e.confirms check_86e101a0c174_30.conduct = .yes ∧ e.refutes check_86e101a0c174_30.conduct = .yes) :=
  outcomes check_86e101a0c174_30 e
example : tests check_86e101a0c174_30 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市标准化条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec01849e38d1302340
原文节选
第十二条（节选）　为适应本市经济社会高质量发展，对需要在农业、工业、服务业以及社会事业等领域满足本市自然条件、风俗习惯等特殊技术要求的，市标准化行政主管部门可以制定地方标准。
可选事项正反记录核对
-/
def check_59b6e4cc1dc8_12 : Rule :=
  ⟨"为适应本市经济社会高质量发展，对需要在农业、工业、服务业以及社会事业等领域满足本市自然条件、风俗习惯等特殊技术要求的，市标准化行政主管部门", .choice, "制定地方标准"⟩
theorem rule_59b6e4cc1dc8_12 (e : Evidence) :
    (review check_59b6e4cc1dc8_12 e = present check_59b6e4cc1dc8_12.mode ↔ eligible check_59b6e4cc1dc8_12 e ∧
      e.confirms check_59b6e4cc1dc8_12.conduct = .yes ∧ e.refutes check_59b6e4cc1dc8_12.conduct = .no) ∧
    (review check_59b6e4cc1dc8_12 e = absent check_59b6e4cc1dc8_12.mode ↔ eligible check_59b6e4cc1dc8_12 e ∧
      e.confirms check_59b6e4cc1dc8_12.conduct = .no ∧ e.refutes check_59b6e4cc1dc8_12.conduct = .yes) ∧
    (review check_59b6e4cc1dc8_12 e = .conflict ↔ eligible check_59b6e4cc1dc8_12 e ∧
      e.confirms check_59b6e4cc1dc8_12.conduct = .yes ∧ e.refutes check_59b6e4cc1dc8_12.conduct = .yes) :=
  outcomes check_59b6e4cc1dc8_12 e
example : tests check_59b6e4cc1dc8_12 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市民办教育促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dcefbe1bb5
原文节选
第二十六条（节选）　实施高级中等教育、义务教育的民办学校，可以自主开展教育教学活动。
可选事项正反记录核对
-/
def check_34d0618c519f_26 : Rule :=
  ⟨"实施高级中等教育、义务教育的民办学校，", .choice, "自主开展教育教学活动"⟩
theorem rule_34d0618c519f_26 (e : Evidence) :
    (review check_34d0618c519f_26 e = present check_34d0618c519f_26.mode ↔ eligible check_34d0618c519f_26 e ∧
      e.confirms check_34d0618c519f_26.conduct = .yes ∧ e.refutes check_34d0618c519f_26.conduct = .no) ∧
    (review check_34d0618c519f_26 e = absent check_34d0618c519f_26.mode ↔ eligible check_34d0618c519f_26 e ∧
      e.confirms check_34d0618c519f_26.conduct = .no ∧ e.refutes check_34d0618c519f_26.conduct = .yes) ∧
    (review check_34d0618c519f_26 e = .conflict ↔ eligible check_34d0618c519f_26 e ∧
      e.confirms check_34d0618c519f_26.conduct = .yes ∧ e.refutes check_34d0618c519f_26.conduct = .yes) :=
  outcomes check_34d0618c519f_26 e
example : tests check_34d0618c519f_26 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .optionUsed, .pending, .optionUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第三条（节选）　水污染防治应当以实现良好水环境质量为目标，坚持注重节水、保护优先、预防为主、综合治理、公众参与、损害担责的原则。
应为事项正反记录核对
-/
def check_6796228f520e_3 : Rule :=
  ⟨"水污染防治", .duty, "以实现良好水环境质量为目标，坚持注重节水、保护优先、预防为主、综合治理、公众参与、损害担责的原则"⟩
theorem rule_6796228f520e_3 (e : Evidence) :
    (review check_6796228f520e_3 e = present check_6796228f520e_3.mode ↔ eligible check_6796228f520e_3 e ∧
      e.confirms check_6796228f520e_3.conduct = .yes ∧ e.refutes check_6796228f520e_3.conduct = .no) ∧
    (review check_6796228f520e_3 e = absent check_6796228f520e_3.mode ↔ eligible check_6796228f520e_3 e ∧
      e.confirms check_6796228f520e_3.conduct = .no ∧ e.refutes check_6796228f520e_3.conduct = .yes) ∧
    (review check_6796228f520e_3 e = .conflict ↔ eligible check_6796228f520e_3 e ∧
      e.confirms check_6796228f520e_3.conduct = .yes ∧ e.refutes check_6796228f520e_3.conduct = .yes) :=
  outcomes check_6796228f520e_3 e
example : tests check_6796228f520e_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第十六条（节选）　纳入排污许可管理的直接或者间接向水体排放污染物的企业事业单位和其他生产经营者，应当按照规定向生态环境主管部门申请核发排污许可证，并按照排污许可证载明的污染物种类、排放总量指标、排放方式等要求排放污染物。
应为事项正反记录核对
-/
def check_6796228f520e_16 : Rule :=
  ⟨"纳入排污许可管理的直接或者间接向水体排放污染物的企业事业单位和其他生产经营者，", .duty, "按照规定向生态环境主管部门申请核发排污许可证，并按照排污许可证载明的污染物种类、排放总量指标、排放方式等要求排放污染物"⟩
theorem rule_6796228f520e_16 (e : Evidence) :
    (review check_6796228f520e_16 e = present check_6796228f520e_16.mode ↔ eligible check_6796228f520e_16 e ∧
      e.confirms check_6796228f520e_16.conduct = .yes ∧ e.refutes check_6796228f520e_16.conduct = .no) ∧
    (review check_6796228f520e_16 e = absent check_6796228f520e_16.mode ↔ eligible check_6796228f520e_16 e ∧
      e.confirms check_6796228f520e_16.conduct = .no ∧ e.refutes check_6796228f520e_16.conduct = .yes) ∧
    (review check_6796228f520e_16 e = .conflict ↔ eligible check_6796228f520e_16 e ∧
      e.confirms check_6796228f520e_16.conduct = .yes ∧ e.refutes check_6796228f520e_16.conduct = .yes) :=
  outcomes check_6796228f520e_16 e
example : tests check_6796228f520e_16 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301753091910c0391
原文节选
第五十五条（节选）　城镇污水集中处理设施运营单位或者污泥处理处置单位应当安全处理处置污泥，保证处理处置后的污泥符合国家有关标准，对产生的污泥以及处理处置后的污泥去向、用途、用量等进行跟踪、记录，并向城镇排水主管部门、生态环境主管部门报告。
应为事项正反记录核对
-/
def check_6796228f520e_55 : Rule :=
  ⟨"城镇污水集中处理设施运营单位或者污泥处理处置单位", .duty, "安全处理处置污泥，保证处理处置后的污泥符合国家有关标准，对产生的污泥以及处理处置后的污泥去向、用途、用量等进行跟踪、记录，并向城镇排水主管部门、生态环境主管部门报告"⟩
theorem rule_6796228f520e_55 (e : Evidence) :
    (review check_6796228f520e_55 e = present check_6796228f520e_55.mode ↔ eligible check_6796228f520e_55 e ∧
      e.confirms check_6796228f520e_55.conduct = .yes ∧ e.refutes check_6796228f520e_55.conduct = .no) ∧
    (review check_6796228f520e_55 e = absent check_6796228f520e_55.mode ↔ eligible check_6796228f520e_55 e ∧
      e.confirms check_6796228f520e_55.conduct = .no ∧ e.refutes check_6796228f520e_55.conduct = .yes) ∧
    (review check_6796228f520e_55 e = .conflict ↔ eligible check_6796228f520e_55 e ∧
      e.confirms check_6796228f520e_55.conduct = .yes ∧ e.refutes check_6796228f520e_55.conduct = .yes) :=
  outcomes check_6796228f520e_55 e
example : tests check_6796228f520e_55 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第三条（节选）　永定河流域保护应当坚持中国共产党的领导，贯彻落实京津冀协同发展重大国家战略，遵循节水优先、空间均衡、系统治理、两手发力的治水思路，将永定河建设成为流动的河、绿色的河、清洁的河、安全的河。
应为事项正反记录核对
-/
def check_1565e1b7abde_3 : Rule :=
  ⟨"永定河流域保护", .duty, "坚持中国共产党的领导，贯彻落实京津冀协同发展重大国家战略，遵循节水优先、空间均衡、系统治理、两手发力的治水思路，将永定河建设成为流动的河、绿色的河、清洁的河、安全的河"⟩
theorem rule_1565e1b7abde_3 (e : Evidence) :
    (review check_1565e1b7abde_3 e = present check_1565e1b7abde_3.mode ↔ eligible check_1565e1b7abde_3 e ∧
      e.confirms check_1565e1b7abde_3.conduct = .yes ∧ e.refutes check_1565e1b7abde_3.conduct = .no) ∧
    (review check_1565e1b7abde_3 e = absent check_1565e1b7abde_3.mode ↔ eligible check_1565e1b7abde_3 e ∧
      e.confirms check_1565e1b7abde_3.conduct = .no ∧ e.refutes check_1565e1b7abde_3.conduct = .yes) ∧
    (review check_1565e1b7abde_3 e = .conflict ↔ eligible check_1565e1b7abde_3 e ∧
      e.confirms check_1565e1b7abde_3.conduct = .yes ∧ e.refutes check_1565e1b7abde_3.conduct = .yes) :=
  outcomes check_1565e1b7abde_3 e
example : tests check_1565e1b7abde_3 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市永定河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ad93f33019ae84ef45739b0
原文节选
第五十二条（节选）　有关区人民政府及其相关部门应当与毗邻行政区域就防洪减灾、水生态保护、行政执法等事项加强沟通协商。
应为事项正反记录核对
-/
def check_1565e1b7abde_52 : Rule :=
  ⟨"有关区人民政府及其相关部门", .duty, "与毗邻行政区域就防洪减灾、水生态保护、行政执法等事项加强沟通协商"⟩
theorem rule_1565e1b7abde_52 (e : Evidence) :
    (review check_1565e1b7abde_52 e = present check_1565e1b7abde_52.mode ↔ eligible check_1565e1b7abde_52 e ∧
      e.confirms check_1565e1b7abde_52.conduct = .yes ∧ e.refutes check_1565e1b7abde_52.conduct = .no) ∧
    (review check_1565e1b7abde_52 e = absent check_1565e1b7abde_52.mode ↔ eligible check_1565e1b7abde_52 e ∧
      e.confirms check_1565e1b7abde_52.conduct = .no ∧ e.refutes check_1565e1b7abde_52.conduct = .yes) ∧
    (review check_1565e1b7abde_52 e = .conflict ↔ eligible check_1565e1b7abde_52 e ∧
      e.confirms check_1565e1b7abde_52.conduct = .yes ∧ e.refutes check_1565e1b7abde_52.conduct = .yes) :=
  outcomes check_1565e1b7abde_52 e
example : tests check_1565e1b7abde_52 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01927a6fbd835392
原文节选
第三十七条（节选）　对任何干涉法律援助人员履行职责的行为，法律援助人员有权拒绝，并按照规定如实记录和报告。
权利行使正反记录核对
-/
def check_8a4910fa2c92_37 : Rule :=
  ⟨"对任何干涉法律援助人员履行职责的行为，法律援助人员", .right, "拒绝，并按照规定如实记录和报告"⟩
theorem rule_8a4910fa2c92_37 (e : Evidence) :
    (review check_8a4910fa2c92_37 e = present check_8a4910fa2c92_37.mode ↔ eligible check_8a4910fa2c92_37 e ∧
      e.confirms check_8a4910fa2c92_37.conduct = .yes ∧ e.refutes check_8a4910fa2c92_37.conduct = .no) ∧
    (review check_8a4910fa2c92_37 e = absent check_8a4910fa2c92_37.mode ↔ eligible check_8a4910fa2c92_37 e ∧
      e.confirms check_8a4910fa2c92_37.conduct = .no ∧ e.refutes check_8a4910fa2c92_37.conduct = .yes) ∧
    (review check_8a4910fa2c92_37 e = .conflict ↔ eligible check_8a4910fa2c92_37 e ∧
      e.confirms check_8a4910fa2c92_37.conduct = .yes ∧ e.refutes check_8a4910fa2c92_37.conduct = .yes) :=
  outcomes check_8a4910fa2c92_37 e
example : tests check_8a4910fa2c92_37 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .rightExercised, .pending, .rightUnused, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市渔业管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf5556064b45
原文节选
第十五条（节选）　在本市行政区域内从事渔业捕捞的单位和个人，应当向船舶登记地县级以上渔业主管部门申请办理捕捞许可证。
应为事项正反记录核对
-/
def check_d30e0f7c973c_15 : Rule :=
  ⟨"在本市行政区域内从事渔业捕捞的单位和个人，", .duty, "向船舶登记地县级以上渔业主管部门申请办理捕捞许可证"⟩
theorem rule_d30e0f7c973c_15 (e : Evidence) :
    (review check_d30e0f7c973c_15 e = present check_d30e0f7c973c_15.mode ↔ eligible check_d30e0f7c973c_15 e ∧
      e.confirms check_d30e0f7c973c_15.conduct = .yes ∧ e.refutes check_d30e0f7c973c_15.conduct = .no) ∧
    (review check_d30e0f7c973c_15 e = absent check_d30e0f7c973c_15.mode ↔ eligible check_d30e0f7c973c_15 e ∧
      e.confirms check_d30e0f7c973c_15.conduct = .no ∧ e.refutes check_d30e0f7c973c_15.conduct = .yes) ∧
    (review check_d30e0f7c973c_15 e = .conflict ↔ eligible check_d30e0f7c973c_15 e ∧
      e.confirms check_d30e0f7c973c_15.conduct = .yes ∧ e.refutes check_d30e0f7c973c_15.conduct = .yes) :=
  outcomes check_d30e0f7c973c_15 e
example : tests check_d30e0f7c973c_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市生态环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96888241901689e3c27340665
原文节选
第二十条（节选）　对超过重点污染物排放总量控制指标或者未完成国家确定的环境质量目标的区域，市和区生态环境主管部门应当暂停审批该区域新增重点污染物排放总量的建设项目环境影响评价文件。
应为事项正反记录核对
-/
def check_bff3b40f8659_20 : Rule :=
  ⟨"对超过重点污染物排放总量控制指标或者未完成国家确定的环境质量目标的区域，市和区生态环境主管部门", .duty, "暂停审批该区域新增重点污染物排放总量的建设项目环境影响评价文件"⟩
theorem rule_bff3b40f8659_20 (e : Evidence) :
    (review check_bff3b40f8659_20 e = present check_bff3b40f8659_20.mode ↔ eligible check_bff3b40f8659_20 e ∧
      e.confirms check_bff3b40f8659_20.conduct = .yes ∧ e.refutes check_bff3b40f8659_20.conduct = .no) ∧
    (review check_bff3b40f8659_20 e = absent check_bff3b40f8659_20.mode ↔ eligible check_bff3b40f8659_20 e ∧
      e.confirms check_bff3b40f8659_20.conduct = .no ∧ e.refutes check_bff3b40f8659_20.conduct = .yes) ∧
    (review check_bff3b40f8659_20 e = .conflict ↔ eligible check_bff3b40f8659_20 e ∧
      e.confirms check_bff3b40f8659_20.conduct = .yes ∧ e.refutes check_bff3b40f8659_20.conduct = .yes) :=
  outcomes check_bff3b40f8659_20 e
example : tests check_bff3b40f8659_20 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e8736db9645d6
原文节选
第三十四条（节选）　信访工作机构应当畅通信访渠道，依法分类处理信访事项，跟踪、督促和协调信访事项的办理，推动信访事项办理与其他矛盾纠纷化解途径有效衔接，促进矛盾纠纷依法、及时化解。
应为事项正反记录核对
-/
def check_2aa8d306f41a_34 : Rule :=
  ⟨"信访工作机构", .duty, "畅通信访渠道，依法分类处理信访事项，跟踪、督促和协调信访事项的办理，推动信访事项办理与其他矛盾纠纷化解途径有效衔接，促进矛盾纠纷依法、及时化解"⟩
theorem rule_2aa8d306f41a_34 (e : Evidence) :
    (review check_2aa8d306f41a_34 e = present check_2aa8d306f41a_34.mode ↔ eligible check_2aa8d306f41a_34 e ∧
      e.confirms check_2aa8d306f41a_34.conduct = .yes ∧ e.refutes check_2aa8d306f41a_34.conduct = .no) ∧
    (review check_2aa8d306f41a_34 e = absent check_2aa8d306f41a_34.mode ↔ eligible check_2aa8d306f41a_34 e ∧
      e.confirms check_2aa8d306f41a_34.conduct = .no ∧ e.refutes check_2aa8d306f41a_34.conduct = .yes) ∧
    (review check_2aa8d306f41a_34 e = .conflict ↔ eligible check_2aa8d306f41a_34 e ∧
      e.confirms check_2aa8d306f41a_34.conduct = .yes ∧ e.refutes check_2aa8d306f41a_34.conduct = .yes) :=
  outcomes check_2aa8d306f41a_34 e
example : tests check_2aa8d306f41a_34 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda1fc1384755
原文节选
第十五条（节选）　绿化建设应当严格按照绿化规划实施，优化种植结构、提升绿化水平、注重生态效应，多种树木、崇尚自然，选用适应本市生长条件、经济合理、耐旱耐寒耐盐碱的植物种类，适应植物生态习性和植物群落的多样性、合理性。
应为事项正反记录核对
-/
def check_99faa2112e8c_15 : Rule :=
  ⟨"绿化建设", .duty, "严格按照绿化规划实施，优化种植结构、提升绿化水平、注重生态效应，多种树木、崇尚自然，选用适应本市生长条件、经济合理、耐旱耐寒耐盐碱的植物种类，适应植物生态习性和植物群落的多样性、合理性"⟩
theorem rule_99faa2112e8c_15 (e : Evidence) :
    (review check_99faa2112e8c_15 e = present check_99faa2112e8c_15.mode ↔ eligible check_99faa2112e8c_15 e ∧
      e.confirms check_99faa2112e8c_15.conduct = .yes ∧ e.refutes check_99faa2112e8c_15.conduct = .no) ∧
    (review check_99faa2112e8c_15 e = absent check_99faa2112e8c_15.mode ↔ eligible check_99faa2112e8c_15 e ∧
      e.confirms check_99faa2112e8c_15.conduct = .no ∧ e.refutes check_99faa2112e8c_15.conduct = .yes) ∧
    (review check_99faa2112e8c_15 e = .conflict ↔ eligible check_99faa2112e8c_15 e ∧
      e.confirms check_99faa2112e8c_15.conduct = .yes ∧ e.refutes check_99faa2112e8c_15.conduct = .yes) :=
  outcomes check_99faa2112e8c_15 e
example : tests check_99faa2112e8c_15 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c66137c5137b3
原文节选
第九条（节选）　职业教育活动周期间，市和区人民政府及其有关部门和单位，应当集中开展职业教育宣传活动。
应为事项正反记录核对
-/
def check_8b2b9d4ca953_9 : Rule :=
  ⟨"职业教育活动周期间，市和区人民政府及其有关部门和单位，", .duty, "集中开展职业教育宣传活动"⟩
theorem rule_8b2b9d4ca953_9 (e : Evidence) :
    (review check_8b2b9d4ca953_9 e = present check_8b2b9d4ca953_9.mode ↔ eligible check_8b2b9d4ca953_9 e ∧
      e.confirms check_8b2b9d4ca953_9.conduct = .yes ∧ e.refutes check_8b2b9d4ca953_9.conduct = .no) ∧
    (review check_8b2b9d4ca953_9 e = absent check_8b2b9d4ca953_9.mode ↔ eligible check_8b2b9d4ca953_9 e ∧
      e.confirms check_8b2b9d4ca953_9.conduct = .no ∧ e.refutes check_8b2b9d4ca953_9.conduct = .yes) ∧
    (review check_8b2b9d4ca953_9 e = .conflict ↔ eligible check_8b2b9d4ca953_9 e ∧
      e.confirms check_8b2b9d4ca953_9.conduct = .yes ∧ e.refutes check_8b2b9d4ca953_9.conduct = .yes) :=
  outcomes check_8b2b9d4ca953_9 e
example : tests check_8b2b9d4ca953_9 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第七条（节选）　蓄滞洪区的建设与发展必须严格按照规划进行。
应为事项正反记录核对
-/
def check_0445e0254d69_7 : Rule :=
  ⟨"蓄滞洪区的建设与发展", .duty, "严格按照规划进行"⟩
theorem rule_0445e0254d69_7 (e : Evidence) :
    (review check_0445e0254d69_7 e = present check_0445e0254d69_7.mode ↔ eligible check_0445e0254d69_7 e ∧
      e.confirms check_0445e0254d69_7.conduct = .yes ∧ e.refutes check_0445e0254d69_7.conduct = .no) ∧
    (review check_0445e0254d69_7 e = absent check_0445e0254d69_7.mode ↔ eligible check_0445e0254d69_7 e ∧
      e.confirms check_0445e0254d69_7.conduct = .no ∧ e.refutes check_0445e0254d69_7.conduct = .yes) ∧
    (review check_0445e0254d69_7 e = .conflict ↔ eligible check_0445e0254d69_7 e ∧
      e.confirms check_0445e0254d69_7.conduct = .yes ∧ e.refutes check_0445e0254d69_7.conduct = .yes) :=
  outcomes check_0445e0254d69_7 e
example : tests check_0445e0254d69_7 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第十三条（节选）　蓄滞洪区所在地的区、县人民政府，应当根据避洪撤离的需要，结合城乡建设，有计划地修建公路，指定居民撤离线路，落实居民临时安置地点。
应为事项正反记录核对
-/
def check_0445e0254d69_13 : Rule :=
  ⟨"蓄滞洪区所在地的区、县人民政府，", .duty, "根据避洪撤离的需要，结合城乡建设，有计划地修建公路，指定居民撤离线路，落实居民临时安置地点"⟩
theorem rule_0445e0254d69_13 (e : Evidence) :
    (review check_0445e0254d69_13 e = present check_0445e0254d69_13.mode ↔ eligible check_0445e0254d69_13 e ∧
      e.confirms check_0445e0254d69_13.conduct = .yes ∧ e.refutes check_0445e0254d69_13.conduct = .no) ∧
    (review check_0445e0254d69_13 e = absent check_0445e0254d69_13.mode ↔ eligible check_0445e0254d69_13 e ∧
      e.confirms check_0445e0254d69_13.conduct = .no ∧ e.refutes check_0445e0254d69_13.conduct = .yes) ∧
    (review check_0445e0254d69_13 e = .conflict ↔ eligible check_0445e0254d69_13 e ∧
      e.confirms check_0445e0254d69_13.conduct = .yes ∧ e.refutes check_0445e0254d69_13.conduct = .yes) :=
  outcomes check_0445e0254d69_13 e
example : tests check_0445e0254d69_13 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市蓄滞洪区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef8bb95f72f72
原文节选
第十八条（节选）　市、区县、乡镇人民政府应当将蓄滞洪区安全建设和无线通讯、预警所需资金，列入年度财政预算。
应为事项正反记录核对
-/
def check_0445e0254d69_18 : Rule :=
  ⟨"市、区县、乡镇人民政府", .duty, "将蓄滞洪区安全建设和无线通讯、预警所需资金，列入年度财政预算"⟩
theorem rule_0445e0254d69_18 (e : Evidence) :
    (review check_0445e0254d69_18 e = present check_0445e0254d69_18.mode ↔ eligible check_0445e0254d69_18 e ∧
      e.confirms check_0445e0254d69_18.conduct = .yes ∧ e.refutes check_0445e0254d69_18.conduct = .no) ∧
    (review check_0445e0254d69_18 e = absent check_0445e0254d69_18.mode ↔ eligible check_0445e0254d69_18 e ∧
      e.confirms check_0445e0254d69_18.conduct = .no ∧ e.refutes check_0445e0254d69_18.conduct = .yes) ∧
    (review check_0445e0254d69_18 e = .conflict ↔ eligible check_0445e0254d69_18 e ∧
      e.confirms check_0445e0254d69_18.conduct = .yes ∧ e.refutes check_0445e0254d69_18.conduct = .yes) :=
  outcomes check_0445e0254d69_18 e
example : tests check_0445e0254d69_18 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市防洪抗旱条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb9cac621c9e
原文节选
第二十二条（节选）　水库和重要闸坝、泵站的管理部门应当根据批准后的洪水调度方案和防洪预案，以及工程设施实际情况，制定调度运用计划，报有管辖权的防汛抗旱指挥机构批准，并报上一级防汛抗旱指挥机构备案。
应为事项正反记录核对
-/
def check_9a1738c56eb8_22 : Rule :=
  ⟨"水库和重要闸坝、泵站的管理部门", .duty, "根据批准后的洪水调度方案和防洪预案，以及工程设施实际情况，制定调度运用计划，报有管辖权的防汛抗旱指挥机构批准，并报上一级防汛抗旱指挥机构备案"⟩
theorem rule_9a1738c56eb8_22 (e : Evidence) :
    (review check_9a1738c56eb8_22 e = present check_9a1738c56eb8_22.mode ↔ eligible check_9a1738c56eb8_22 e ∧
      e.confirms check_9a1738c56eb8_22.conduct = .yes ∧ e.refutes check_9a1738c56eb8_22.conduct = .no) ∧
    (review check_9a1738c56eb8_22 e = absent check_9a1738c56eb8_22.mode ↔ eligible check_9a1738c56eb8_22 e ∧
      e.confirms check_9a1738c56eb8_22.conduct = .no ∧ e.refutes check_9a1738c56eb8_22.conduct = .yes) ∧
    (review check_9a1738c56eb8_22 e = .conflict ↔ eligible check_9a1738c56eb8_22 e ∧
      e.confirms check_9a1738c56eb8_22.conduct = .yes ∧ e.refutes check_9a1738c56eb8_22.conduct = .yes) :=
  outcomes check_9a1738c56eb8_22 e
example : tests check_9a1738c56eb8_22 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c5f80d38325c
原文节选
第十条（节选）　各级人民代表大会应当围绕国家重大方针政策和决策部署，对预算进行审查，重点审查支出预算和支出政策。
应为事项正反记录核对
-/
def check_83d7a4b95db2_10 : Rule :=
  ⟨"各级人民代表大会", .duty, "围绕国家重大方针政策和决策部署，对预算进行审查，重点审查支出预算和支出政策"⟩
theorem rule_83d7a4b95db2_10 (e : Evidence) :
    (review check_83d7a4b95db2_10 e = present check_83d7a4b95db2_10.mode ↔ eligible check_83d7a4b95db2_10 e ∧
      e.confirms check_83d7a4b95db2_10.conduct = .yes ∧ e.refutes check_83d7a4b95db2_10.conduct = .no) ∧
    (review check_83d7a4b95db2_10 e = absent check_83d7a4b95db2_10.mode ↔ eligible check_83d7a4b95db2_10 e ∧
      e.confirms check_83d7a4b95db2_10.conduct = .no ∧ e.refutes check_83d7a4b95db2_10.conduct = .yes) ∧
    (review check_83d7a4b95db2_10 e = .conflict ↔ eligible check_83d7a4b95db2_10 e ∧
      e.confirms check_83d7a4b95db2_10.conduct = .yes ∧ e.refutes check_83d7a4b95db2_10.conduct = .yes) :=
  outcomes check_83d7a4b95db2_10 e
example : tests check_83d7a4b95db2_10 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第二十三条（节选）　在华苑产业区兴办的生产性企业，必须是经过初审合格的高新技术企业。
应为事项正反记录核对
-/
def check_680d457bf860_23 : Rule :=
  ⟨"在华苑产业区兴办的生产性企业，", .duty, "是经过初审合格的高新技术企业"⟩
theorem rule_680d457bf860_23 (e : Evidence) :
    (review check_680d457bf860_23 e = present check_680d457bf860_23.mode ↔ eligible check_680d457bf860_23 e ∧
      e.confirms check_680d457bf860_23.conduct = .yes ∧ e.refutes check_680d457bf860_23.conduct = .no) ∧
    (review check_680d457bf860_23 e = absent check_680d457bf860_23.mode ↔ eligible check_680d457bf860_23 e ∧
      e.confirms check_680d457bf860_23.conduct = .no ∧ e.refutes check_680d457bf860_23.conduct = .yes) ∧
    (review check_680d457bf860_23 e = .conflict ↔ eligible check_680d457bf860_23 e ∧
      e.confirms check_680d457bf860_23.conduct = .yes ∧ e.refutes check_680d457bf860_23.conduct = .yes) :=
  outcomes check_680d457bf860_23 e
example : tests check_680d457bf860_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《天津新技术产业园区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016efcdd97223bbb
原文节选
第二十四条（节选）　在华苑产业区内兴办的为高新技术企业提供配套服务的非高新技术企业，应当依法到园区工商、税务管理部门办理工商、税务登记。
应为事项正反记录核对
-/
def check_680d457bf860_24 : Rule :=
  ⟨"在华苑产业区内兴办的为高新技术企业提供配套服务的非高新技术企业，", .duty, "依法到园区工商、税务管理部门办理工商、税务登记"⟩
theorem rule_680d457bf860_24 (e : Evidence) :
    (review check_680d457bf860_24 e = present check_680d457bf860_24.mode ↔ eligible check_680d457bf860_24 e ∧
      e.confirms check_680d457bf860_24.conduct = .yes ∧ e.refutes check_680d457bf860_24.conduct = .no) ∧
    (review check_680d457bf860_24 e = absent check_680d457bf860_24.mode ↔ eligible check_680d457bf860_24 e ∧
      e.confirms check_680d457bf860_24.conduct = .no ∧ e.refutes check_680d457bf860_24.conduct = .yes) ∧
    (review check_680d457bf860_24 e = .conflict ↔ eligible check_680d457bf860_24 e ∧
      e.confirms check_680d457bf860_24.conduct = .yes ∧ e.refutes check_680d457bf860_24.conduct = .yes) :=
  outcomes check_680d457bf860_24 e
example : tests check_680d457bf860_24 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
