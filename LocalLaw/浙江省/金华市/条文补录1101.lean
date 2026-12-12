import LocalLaw.JointTasks

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强金华两头乌产业发展工作的领导，建立统筹协调机制，研究解决产业融合发展中的重大问题，制定全产业链发展扶持政策。
并列四项任务
-/
def check_97f0a9cbc776_4 : Rule := ⟨"市、县（市、区）人民政府", "加强金华两头乌产业发展工作的领导", "建立统筹协调机制", ["研究解决产业融合发展中的重大问题", "制定全产业链发展扶持政策"]⟩
theorem rule_97f0a9cbc776_4 (x : Record) :
    review check_97f0a9cbc776_4 x = .missing ↔ gap check_97f0a9cbc776_4 x :=
  missing_iff check_97f0a9cbc776_4 x
example : tests check_97f0a9cbc776_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文节选
第六条（节选）　市、县（市、区）生猪行业协会应当加强行业自律，开展金华两头乌肉质评价、市场研究分析、品牌推广、职业培训与技能竞赛等活动，促进行业交流，推动行业发展。
并列四项任务
-/
def check_97f0a9cbc776_6 : Rule := ⟨"市、县（市、区）生猪行业协会", "加强行业自律", "开展金华两头乌肉质评价、市场研究分析、品牌推广、职业培训与技能竞赛等活动", ["促进行业交流", "推动行业发展"]⟩
theorem rule_97f0a9cbc776_6 (x : Record) :
    review check_97f0a9cbc776_6 x = .missing ↔ gap check_97f0a9cbc776_6 x :=
  missing_iff check_97f0a9cbc776_6 x
example : tests check_97f0a9cbc776_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文节选
第十四条（节选）　市、县（市、区）农业农村主管部门应当指导养殖单位按照国家标准、行业标准、地方标准进行规范化生态化养殖，推广农牧循环、圈放结合等养殖模式，鼓励异地养殖，推动金华两头乌产业规模化、集约化、一体化发展。
并列四项任务
-/
def check_97f0a9cbc776_14 : Rule := ⟨"市、县（市、区）农业农村主管部门", "指导养殖单位按照国家标准、行业标准、地方标准进行规范化生态化养殖", "推广农牧循环、圈放结合等养殖模式", ["鼓励异地养殖", "推动金华两头乌产业规模化、集约化、一体化发展"]⟩
theorem rule_97f0a9cbc776_14 (x : Record) :
    review check_97f0a9cbc776_14 x = .missing ↔ gap check_97f0a9cbc776_14 x :=
  missing_iff check_97f0a9cbc776_14 x
example : tests check_97f0a9cbc776_14 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华两头乌猪产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196c884ce4a70b0
原文节选
第二十条（节选）　市、县（市、区）人民政府应当采取多种用地方式保障金华两头乌产业用地需求，支持利用荒山、荒地发展金华两头乌养殖，推广立体养殖模式，提高用地效率。
并列四项任务
-/
def check_97f0a9cbc776_20 : Rule := ⟨"市、县（市、区）人民政府", "采取多种用地方式保障金华两头乌产业用地需求", "支持利用荒山、荒地发展金华两头乌养殖", ["推广立体养殖模式", "提高用地效率"]⟩
theorem rule_97f0a9cbc776_20 (x : Record) :
    review check_97f0a9cbc776_20 x = .missing ↔ gap check_97f0a9cbc776_20 x :=
  missing_iff check_97f0a9cbc776_20 x
example : tests check_97f0a9cbc776_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第十八条（节选）　市、县（市、区）人民政府应当强化企业科技创新成果在生命健康、城市建设、生态环保、农业生产、公共安全等领域的示范推广，推进新技术、新产品、新服务、新模式的规模化应用。
并列两项任务
-/
def check_c1dca7bc2f89_18 : Rule := ⟨"市、县（市、区）人民政府", "强化企业科技创新成果在生命健康、城市建设、生态环保、农业生产、公共安全等领域的示范推广", "推进新技术、新产品、新服务、新模式的规模化应用", []⟩
theorem rule_c1dca7bc2f89_18 (x : Record) :
    review check_c1dca7bc2f89_18 x = .missing ↔ gap check_c1dca7bc2f89_18 x :=
  missing_iff check_c1dca7bc2f89_18 x
example : tests check_c1dca7bc2f89_18 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立科技创新综合服务平台，构建创新创业、办公空间和人才安居支持体系。
并列两项任务
-/
def check_c1dca7bc2f89_19 : Rule := ⟨"市、县（市、区）人民政府", "建立科技创新综合服务平台", "构建创新创业、办公空间和人才安居支持体系", []⟩
theorem rule_c1dca7bc2f89_19 (x : Record) :
    review check_c1dca7bc2f89_19 x = .missing ↔ gap check_c1dca7bc2f89_19 x :=
  missing_iff check_c1dca7bc2f89_19 x
example : tests check_c1dca7bc2f89_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市企业科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818197ef4c3f019817312c390504
原文节选
第二十四条（节选）　市、县（市、区）人民政府和有关部门应当建立专利快速预审、知识产权风险预警、快速保护和纠纷多元化解机制，加强知识产权的行政执法、司法、仲裁、调解等工作的有效衔接，开展海外知识产权维权援助服务。
并列三项任务
-/
def check_c1dca7bc2f89_24 : Rule := ⟨"市、县（市、区）人民政府和有关部门", "建立专利快速预审、知识产权风险预警、快速保护和纠纷多元化解机制", "加强知识产权的行政执法、司法、仲裁、调解等工作的有效衔接", ["开展海外知识产权维权援助服务"]⟩
theorem rule_c1dca7bc2f89_24 (x : Record) :
    review check_c1dca7bc2f89_24 x = .missing ↔ gap check_c1dca7bc2f89_24 x :=
  missing_iff check_c1dca7bc2f89_24 x
example : tests check_c1dca7bc2f89_24 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b9c0cce6e2889
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强对传统村落保护工作的领导，加大对传统村落保护的资金投入和扶持力度，建立传统村落保护工作协调机制，研究解决传统村落保护中的重大问题。
并列四项任务
-/
def check_caf39de3900f_4 : Rule := ⟨"市、县（市、区）人民政府", "加强对传统村落保护工作的领导", "加大对传统村落保护的资金投入和扶持力度", ["建立传统村落保护工作协调机制", "研究解决传统村落保护中的重大问题"]⟩
theorem rule_caf39de3900f_4 (x : Record) :
    review check_caf39de3900f_4 x = .missing ↔ gap check_caf39de3900f_4 x :=
  missing_iff check_caf39de3900f_4 x
example : tests check_caf39de3900f_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文节选
第七条（节选）　市、县（市、区）人民政府应当加强城市市容和环境卫生信息化建设，提高城市管理和服务的数字化水平。
并列两项任务
-/
def check_51bfe6fd98bd_7 : Rule := ⟨"市、县（市、区）人民政府", "加强城市市容和环境卫生信息化建设", "提高城市管理和服务的数字化水平", []⟩
theorem rule_51bfe6fd98bd_7 (x : Record) :
    review check_51bfe6fd98bd_7 x = .missing ↔ gap check_51bfe6fd98bd_7 x :=
  missing_iff check_51bfe6fd98bd_7 x
example : tests check_51bfe6fd98bd_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市城市市容和环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101709e4e28072dda
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立健全大件垃圾收集处置机制，确定并公布大件垃圾的收集地点和方式。
并列两项任务
-/
def check_51bfe6fd98bd_19 : Rule := ⟨"市、县（市、区）人民政府", "建立健全大件垃圾收集处置机制", "确定并公布大件垃圾的收集地点和方式", []⟩
theorem rule_51bfe6fd98bd_19 (x : Record) :
    review check_51bfe6fd98bd_19 x = .missing ↔ gap check_51bfe6fd98bd_19 x :=
  missing_iff check_51bfe6fd98bd_19 x
example : tests check_51bfe6fd98bd_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第十五条（节选）　市、县（市、区）人民政府应当建立婺剧人才培养机制，加强婺剧编剧、导演、舞美、音乐、表演、经营管理等人才培育。
并列两项任务
-/
def check_cf9ac6fcf076_15 : Rule := ⟨"市、县（市、区）人民政府", "建立婺剧人才培养机制", "加强婺剧编剧、导演、舞美、音乐、表演、经营管理等人才培育", []⟩
theorem rule_cf9ac6fcf076_15 (x : Record) :
    review check_cf9ac6fcf076_15 x = .missing ↔ gap check_cf9ac6fcf076_15 x :=
  missing_iff check_cf9ac6fcf076_15 x
example : tests check_cf9ac6fcf076_15 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第十七条（节选）　市、县（市、区）人民政府应当建立婺剧人才引进机制，制定婺剧专业技术中高级职称的职数激励政策。
并列两项任务
-/
def check_cf9ac6fcf076_17 : Rule := ⟨"市、县（市、区）人民政府", "建立婺剧人才引进机制", "制定婺剧专业技术中高级职称的职数激励政策", []⟩
theorem rule_cf9ac6fcf076_17 (x : Record) :
    review check_cf9ac6fcf076_17 x = .missing ↔ gap check_cf9ac6fcf076_17 x :=
  missing_iff check_cf9ac6fcf076_17 x
example : tests check_cf9ac6fcf076_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第二十条（节选）　市、县（市、区）人民政府应当支持婺剧院团、专业院校创作精品剧目、制作婺剧影视，提高婺剧影响力和传播力。
并列两项任务
-/
def check_cf9ac6fcf076_20 : Rule := ⟨"市、县（市、区）人民政府", "支持婺剧院团、专业院校创作精品剧目、制作婺剧影视", "提高婺剧影响力和传播力", []⟩
theorem rule_cf9ac6fcf076_20 (x : Record) :
    review check_cf9ac6fcf076_20 x = .missing ↔ gap check_cf9ac6fcf076_20 x :=
  missing_iff check_cf9ac6fcf076_20 x
example : tests check_cf9ac6fcf076_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第二十八条（节选）　市、县（市、区）人民政府应当建立和完善国有婺剧院团的考评激励机制，制定支持民营婺剧院团发展政策。
并列两项任务
-/
def check_cf9ac6fcf076_28 : Rule := ⟨"市、县（市、区）人民政府", "建立和完善国有婺剧院团的考评激励机制", "制定支持民营婺剧院团发展政策", []⟩
theorem rule_cf9ac6fcf076_28 (x : Record) :
    review check_cf9ac6fcf076_28 x = .missing ↔ gap check_cf9ac6fcf076_28 x :=
  missing_iff check_cf9ac6fcf076_28 x
example : tests check_cf9ac6fcf076_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市婺剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f2ccec35a5167
原文节选
第二十九条（节选）　文化旅游、市场监督管理等部门应当加强对婺剧演出市场、演出内容的监督管理，保障婺剧演出市场健康有序发展。
并列两项任务
-/
def check_cf9ac6fcf076_29 : Rule := ⟨"文化旅游、市场监督管理等部门", "加强对婺剧演出市场、演出内容的监督管理", "保障婺剧演出市场健康有序发展", []⟩
theorem rule_cf9ac6fcf076_29 (x : Record) :
    review check_cf9ac6fcf076_29 x = .missing ↔ gap check_cf9ac6fcf076_29 x :=
  missing_iff check_cf9ac6fcf076_29 x
example : tests check_cf9ac6fcf076_29 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市无偿施救规定》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a60170603a4
原文节选
第七条（节选）　市、县（市、区）人民政府应当加强无偿施救体系和能力建设，保障必要的经费。
并列两项任务
-/
def check_e03528d0807d_7 : Rule := ⟨"市、县（市、区）人民政府", "加强无偿施救体系和能力建设", "保障必要的经费", []⟩
theorem rule_e03528d0807d_7 (x : Record) :
    review check_e03528d0807d_7 x = .missing ↔ gap check_e03528d0807d_7 x :=
  missing_iff check_e03528d0807d_7 x
example : tests check_e03528d0807d_7 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b41cbec432a
原文节选
第三十二条（节选）　毗邻县（市、区）人民政府应当加强沟通协调，协调解决跨界水污染纠纷。
并列两项任务
-/
def check_9e23f9250b2d_32 : Rule := ⟨"毗邻县（市、区）人民政府", "加强沟通协调", "协调解决跨界水污染纠纷", []⟩
theorem rule_9e23f9250b2d_32 (x : Record) :
    review check_9e23f9250b2d_32 x = .missing ↔ gap check_9e23f9250b2d_32 x :=
  missing_iff check_9e23f9250b2d_32 x
example : tests check_9e23f9250b2d_32 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文节选
第四条（节选）　市、县（市、区）人民政府应当加强海绵城市建设的领导，建立健全统筹协调推进机制，研究解决海绵城市规划建设管理中的重大问题。
并列三项任务
-/
def check_bc4afa78558e_4 : Rule := ⟨"市、县（市、区）人民政府", "加强海绵城市建设的领导", "建立健全统筹协调推进机制", ["研究解决海绵城市规划建设管理中的重大问题"]⟩
theorem rule_bc4afa78558e_4 (x : Record) :
    review check_bc4afa78558e_4 x = .missing ↔ gap check_bc4afa78558e_4 x :=
  missing_iff check_bc4afa78558e_4 x
example : tests check_bc4afa78558e_4 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文节选
第十九条（节选）　市、县（市、区）人民政府应当建立海绵城市建设多元化资金投入和保障机制，鼓励金融机构提供海绵城市建设中长期信贷，引导社会资本参与海绵城市建设。
并列三项任务
-/
def check_bc4afa78558e_19 : Rule := ⟨"市、县（市、区）人民政府", "建立海绵城市建设多元化资金投入和保障机制", "鼓励金融机构提供海绵城市建设中长期信贷", ["引导社会资本参与海绵城市建设"]⟩
theorem rule_bc4afa78558e_19 (x : Record) :
    review check_bc4afa78558e_19 x = .missing ↔ gap check_bc4afa78558e_19 x :=
  missing_iff check_bc4afa78558e_19 x
example : tests check_bc4afa78558e_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市海绵城市规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cfc71ab9238d1
原文节选
第二十条（节选）　市、县（市、区）人民政府应当加强海绵城市建设的人才培养和引进，开展业务培训、技术交流等活动。
并列两项任务
-/
def check_bc4afa78558e_20 : Rule := ⟨"市、县（市、区）人民政府", "加强海绵城市建设的人才培养和引进", "开展业务培训、技术交流等活动", []⟩
theorem rule_bc4afa78558e_20 (x : Record) :
    review check_bc4afa78558e_20 x = .missing ↔ gap check_bc4afa78558e_20 x :=
  missing_iff check_bc4afa78558e_20 x
example : tests check_bc4afa78558e_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第六条（节选）　火腿行业协会应当推动产业创新和产品开发，组织开展技术培训、质量评比、技术交流等活动，促进行业信息交流与合作。
并列三项任务
-/
def check_35b2ebe6b803_6 : Rule := ⟨"火腿行业协会", "推动产业创新和产品开发", "组织开展技术培训、质量评比、技术交流等活动", ["促进行业信息交流与合作"]⟩
theorem rule_35b2ebe6b803_6 (x : Record) :
    review check_35b2ebe6b803_6 x = .missing ↔ gap check_35b2ebe6b803_6 x :=
  missing_iff check_35b2ebe6b803_6 x
example : tests check_35b2ebe6b803_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第十七条（节选）　市、县（市、区）人民政府及其有关部门应当支持火腿产业与文化创意、旅游观光、研学实践、健康养生等融合发展，提升火腿文化价值与产业价值。
并列两项任务
-/
def check_35b2ebe6b803_17 : Rule := ⟨"市、县（市、区）人民政府及其有关部门", "支持火腿产业与文化创意、旅游观光、研学实践、健康养生等融合发展", "提升火腿文化价值与产业价值", []⟩
theorem rule_35b2ebe6b803_17 (x : Record) :
    review check_35b2ebe6b803_17 x = .missing ↔ gap check_35b2ebe6b803_17 x :=
  missing_iff check_35b2ebe6b803_17 x
example : tests check_35b2ebe6b803_17 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第十九条（节选）　市、县（市、区）人民政府应当统筹安排火腿产业发展资金，制定并实施产业扶持政策，支持良种繁育、生猪养殖、屠宰分割、精深加工、工艺创新、产品开发、品牌培育、冷链物流等事项，引导社会资本参与火腿产业发展。
并列四项任务
-/
def check_35b2ebe6b803_19 : Rule := ⟨"市、县（市、区）人民政府", "统筹安排火腿产业发展资金", "制定并实施产业扶持政策", ["支持良种繁育、生猪养殖、屠宰分割、精深加工、工艺创新、产品开发、品牌培育、冷链物流等事项", "引导社会资本参与火腿产业发展"]⟩
theorem rule_35b2ebe6b803_19 (x : Record) :
    review check_35b2ebe6b803_19 x = .missing ↔ gap check_35b2ebe6b803_19 x :=
  missing_iff check_35b2ebe6b803_19 x
example : tests check_35b2ebe6b803_19 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市火腿产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a215a24d82245a
原文节选
第二十一条（节选）　市、县（市、区）人民政府应当支持高等学校、中等职业学校设置火腿产业相关专业和课程，建设实训基地；
并列两项任务
-/
def check_35b2ebe6b803_21 : Rule := ⟨"市、县（市、区）人民政府", "支持高等学校、中等职业学校设置火腿产业相关专业和课程", "建设实训基地", []⟩
theorem rule_35b2ebe6b803_21 (x : Record) :
    review check_35b2ebe6b803_21 x = .missing ↔ gap check_35b2ebe6b803_21 x :=
  missing_iff check_35b2ebe6b803_21 x
example : tests check_35b2ebe6b803_21 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第二十条（节选）　业主委员会应当定期公布业主大会、业主委员会工作经费的收支情况，接受全体业主监督。
并列两项任务
-/
def check_9d30557dfcb1_20 : Rule := ⟨"业主委员会", "定期公布业主大会、业主委员会工作经费的收支情况", "接受全体业主监督", []⟩
theorem rule_9d30557dfcb1_20 (x : Record) :
    review check_9d30557dfcb1_20 x = .missing ↔ gap check_9d30557dfcb1_20 x :=
  missing_iff check_9d30557dfcb1_20 x
example : tests check_9d30557dfcb1_20 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第三十六条（节选）　市、县（市、区）人民政府应当制定配套设施不齐全的老旧住宅小区物业整治改造计划，完善配套基础设施和公共服务设施。
并列两项任务
-/
def check_9d30557dfcb1_36 : Rule := ⟨"市、县（市、区）人民政府", "制定配套设施不齐全的老旧住宅小区物业整治改造计划", "完善配套基础设施和公共服务设施", []⟩
theorem rule_9d30557dfcb1_36 (x : Record) :
    review check_9d30557dfcb1_36 x = .missing ↔ gap check_9d30557dfcb1_36 x :=
  missing_iff check_9d30557dfcb1_36 x
example : tests check_9d30557dfcb1_36 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市电梯安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128299dbe6c79
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强对本行政区域内电梯安全工作的领导，建立健全电梯事故及重大隐患应急处置协调机制和应急处置体系，督促各有关部门依法履行职责，保障电梯安全监督管理必需的经费。
并列四项任务
-/
def check_d935fa7b2b65_3 : Rule := ⟨"市、县（市、区）人民政府", "加强对本行政区域内电梯安全工作的领导", "建立健全电梯事故及重大隐患应急处置协调机制和应急处置体系", ["督促各有关部门依法履行职责", "保障电梯安全监督管理必需的经费"]⟩
theorem rule_d935fa7b2b65_3 (x : Record) :
    review check_d935fa7b2b65_3 x = .missing ↔ gap check_d935fa7b2b65_3 x :=
  missing_iff check_d935fa7b2b65_3 x
example : tests check_d935fa7b2b65_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

/- 《金华市租赁厂房消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f127601931a9b0d690acb
原文节选
第三条（节选）　市、县（市、区）人民政府应当加强租赁厂房消防安全管理工作的组织领导，建立健全综合协调机制，统筹解决租赁厂房消防安全管理中的重大事项。
并列三项任务
-/
def check_742a06ddc224_3 : Rule := ⟨"市、县（市、区）人民政府", "加强租赁厂房消防安全管理工作的组织领导", "建立健全综合协调机制", ["统筹解决租赁厂房消防安全管理中的重大事项"]⟩
theorem rule_742a06ddc224_3 (x : Record) :
    review check_742a06ddc224_3 x = .missing ↔ gap check_742a06ddc224_3 x :=
  missing_iff check_742a06ddc224_3 x
example : tests check_742a06ddc224_3 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement
