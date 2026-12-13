import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第四条（节选）　义务教育所需要的经费、师资、校舍和设施等由政府提供保障。
办理事项与权限核对
-/
def check_97cce4475a5f_4 : Rule :=
  ⟨"义务教育所需要的经费、师资、校舍和设施等", "政府", none, "提供保障", false⟩
theorem rule_97cce4475a5f_4 (e : Evidence) :
    review check_97cce4475a5f_4 e = seen check_97cce4475a5f_4 ↔
    e.scope check_97cce4475a5f_4.context = .yes ∧ e.linked = .yes ∧
    e.actor check_97cce4475a5f_4.principal = .yes ∧ e.competent check_97cce4475a5f_4.principal check_97cce4475a5f_4.act = .yes ∧
    partnerStatus check_97cce4475a5f_4 e = .yes ∧ e.recorded check_97cce4475a5f_4.act = .yes :=
  seen_iff check_97cce4475a5f_4 e
example : tests check_97cce4475a5f_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《辽宁省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800402f418b
原文节选
第三十四条（节选）　对农村义务教育阶段学生和城市义务教育阶段困难家庭学生免费提供教科书，逐步实现对城市义务教育阶段学生全部免费提供教科书，所需经费除中央财政转移支付外，由省人民政府和计划单列市人民政府承担。
办理事项与权限核对
-/
def check_97cce4475a5f_34 : Rule :=
  ⟨"对农村义务教育阶段学生和城市义务教育阶段困难家庭学生免费提供教科书，逐步实现对城市义务教育阶段学生全部免费提供教科书，所需经费除中央财政转移支付外，", "省人民政府和计划单列市人民政府", none, "承担", false⟩
theorem rule_97cce4475a5f_34 (e : Evidence) :
    review check_97cce4475a5f_34 e = seen check_97cce4475a5f_34 ↔
    e.scope check_97cce4475a5f_34.context = .yes ∧ e.linked = .yes ∧
    e.actor check_97cce4475a5f_34.principal = .yes ∧ e.competent check_97cce4475a5f_34.principal check_97cce4475a5f_34.act = .yes ∧
    partnerStatus check_97cce4475a5f_34 e = .yes ∧ e.recorded check_97cce4475a5f_34.act = .yes :=
  seen_iff check_97cce4475a5f_34 e
example : tests check_97cce4475a5f_34 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《辽宁省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df7f32e8d00d7
原文节选
第五十七条（节选）　设区的市的人民代表大会及其常务委员会制定的地方性法规报经批准后，由设区的市的人民代表大会常务委员会根据省人民代表大会常务委员会的批准决定发布公告予以公布。
办理事项与权限核对
-/
def check_98337048664b_57 : Rule :=
  ⟨"设区的市的人民代表大会及其常务委员会制定的地方性法规报经批准后，", "设区的市的人民代表大会常务委员会", none, "根据省人民代表大会常务委员会的批准决定发布公告予以公布", false⟩
theorem rule_98337048664b_57 (e : Evidence) :
    review check_98337048664b_57 e = seen check_98337048664b_57 ↔
    e.scope check_98337048664b_57.context = .yes ∧ e.linked = .yes ∧
    e.actor check_98337048664b_57.principal = .yes ∧ e.competent check_98337048664b_57.principal check_98337048664b_57.act = .yes ∧
    partnerStatus check_98337048664b_57 e = .yes ∧ e.recorded check_98337048664b_57.act = .yes :=
  seen_iff check_98337048664b_57 e
example : tests check_98337048664b_57 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《辽宁省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862969ca6304a1
原文节选
第十五条（节选）　会议推选主席团常务主席后，由主席团常务主席主持。
办理事项与权限核对
-/
def check_43e1d2b81e64_15 : Rule :=
  ⟨"会议推选主席团常务主席后，", "主席团常务主席", none, "主持", false⟩
theorem rule_43e1d2b81e64_15 (e : Evidence) :
    review check_43e1d2b81e64_15 e = seen check_43e1d2b81e64_15 ↔
    e.scope check_43e1d2b81e64_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_43e1d2b81e64_15.principal = .yes ∧ e.competent check_43e1d2b81e64_15.principal check_43e1d2b81e64_15.act = .yes ∧
    partnerStatus check_43e1d2b81e64_15 e = .yes ∧ e.recorded check_43e1d2b81e64_15.act = .yes :=
  seen_iff check_43e1d2b81e64_15 e
example : tests check_43e1d2b81e64_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《辽宁省价格监督检查条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612869056a27ab
原文节选
第十六条（节选）　对模范执行价格法规和政策的单位和个人，以及举报、协助查处价格违法行为的有功人员，由价格主管部门给予表彰或者奖励。
办理事项与权限核对
-/
def check_74eb9f6ab263_16 : Rule :=
  ⟨"对模范执行价格法规和政策的单位和个人，以及举报、协助查处价格违法行为的有功人员，", "价格主管部门", none, "给予表彰或者奖励", false⟩
theorem rule_74eb9f6ab263_16 (e : Evidence) :
    review check_74eb9f6ab263_16 e = seen check_74eb9f6ab263_16 ↔
    e.scope check_74eb9f6ab263_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_74eb9f6ab263_16.principal = .yes ∧ e.competent check_74eb9f6ab263_16.principal check_74eb9f6ab263_16.act = .yes ∧
    partnerStatus check_74eb9f6ab263_16 e = .yes ∧ e.recorded check_74eb9f6ab263_16.act = .yes :=
  seen_iff check_74eb9f6ab263_16 e
example : tests check_74eb9f6ab263_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《辽宁省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193255aafa76d97
原文节选
第二十三条（节选）　国家机关对规范性文件提出审查要求的，审查工作结束后，由接收登记机构根据有关专门委员会、常务委员会工作机构的审查意见进行反馈。
办理事项与权限核对
-/
def check_21c4442da8a2_23 : Rule :=
  ⟨"国家机关对规范性文件提出审查要求的，审查工作结束后，", "接收登记机构", none, "根据有关专门委员会、常务委员会工作机构的审查意见进行反馈", false⟩
theorem rule_21c4442da8a2_23 (e : Evidence) :
    review check_21c4442da8a2_23 e = seen check_21c4442da8a2_23 ↔
    e.scope check_21c4442da8a2_23.context = .yes ∧ e.linked = .yes ∧
    e.actor check_21c4442da8a2_23.principal = .yes ∧ e.competent check_21c4442da8a2_23.principal check_21c4442da8a2_23.act = .yes ∧
    partnerStatus check_21c4442da8a2_23 e = .yes ∧ e.recorded check_21c4442da8a2_23.act = .yes :=
  seen_iff check_21c4442da8a2_23 e
example : tests check_21c4442da8a2_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《辽宁省国家工作人员宪法宣誓组织办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f9f6ea7ab1
原文节选
第十条（节选）　地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，人民法院、人民检察院派出机构和专门法院、专门检察院任命的国家工作人员，在就职时进行宪法宣誓，宣誓仪式由任命机关组织。
办理事项与权限核对
-/
def check_9c526e742e3f_10 : Rule :=
  ⟨"地方各级人民政府、监察委员会、人民法院、人民检察院任命的国家工作人员，人民法院、人民检察院派出机构和专门法院、专门检察院任命的国家工作人员，在就职时进行宪法宣誓，宣誓仪式", "任命机关", none, "组织", false⟩
theorem rule_9c526e742e3f_10 (e : Evidence) :
    review check_9c526e742e3f_10 e = seen check_9c526e742e3f_10 ↔
    e.scope check_9c526e742e3f_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9c526e742e3f_10.principal = .yes ∧ e.competent check_9c526e742e3f_10.principal check_9c526e742e3f_10.act = .yes ∧
    partnerStatus check_9c526e742e3f_10 e = .yes ∧ e.recorded check_9c526e742e3f_10.act = .yes :=
  seen_iff check_9c526e742e3f_10 e
example : tests check_9c526e742e3f_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《辽宁省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a441018113ff782c0e65
原文节选
第十七条（节选）　排污单位的重点大气污染物排放总量控制指标，由生态环境主管部门根据本行政区域重点大气污染物总量控制指标、排污单位现有排放量和改善大气环境质量的目标核定。
办理事项与权限核对
-/
def check_c35d5f74b45e_17 : Rule :=
  ⟨"排污单位的重点大气污染物排放总量控制指标，", "生态环境主管部门", none, "根据本行政区域重点大气污染物总量控制指标、排污单位现有排放量和改善大气环境质量的目标核定", false⟩
theorem rule_c35d5f74b45e_17 (e : Evidence) :
    review check_c35d5f74b45e_17 e = seen check_c35d5f74b45e_17 ↔
    e.scope check_c35d5f74b45e_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c35d5f74b45e_17.principal = .yes ∧ e.competent check_c35d5f74b45e_17.principal check_c35d5f74b45e_17.act = .yes ∧
    partnerStatus check_c35d5f74b45e_17 e = .yes ∧ e.recorded check_c35d5f74b45e_17.act = .yes :=
  seen_iff check_c35d5f74b45e_17 e
example : tests check_c35d5f74b45e_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《辽宁省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a6c0a6d57
原文节选
第二十条（节选）　普惠性民办幼儿园的保育教育费，按照教育主管部门与举办者签订的协议收取，收费标准和核定方法由市物价主管部门会同财政、教育主管部门根据幼儿园等级和本地区居民收入水平等因素制定。
会同办理事项与权限核对
-/
def check_c9f258317277_20 : Rule :=
  ⟨"普惠性民办幼儿园的保育教育费，按照教育主管部门与举办者签订的协议收取，收费标准和核定方法", "市物价主管部门", some "财政、教育主管部门", "根据幼儿园等级和本地区居民收入水平等因素制定", false⟩
theorem rule_c9f258317277_20 (e : Evidence) :
    review check_c9f258317277_20 e = seen check_c9f258317277_20 ↔
    e.scope check_c9f258317277_20.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c9f258317277_20.principal = .yes ∧ e.competent check_c9f258317277_20.principal check_c9f258317277_20.act = .yes ∧
    partnerStatus check_c9f258317277_20 e = .yes ∧ e.recorded check_c9f258317277_20.act = .yes :=
  seen_iff check_c9f258317277_20 e
example : tests check_c9f258317277_20 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第二条（节选）　居民委员会是在宪法和法律范围内由居民进行自我管理、自我教育、自我服务的基层群众性自治组织。
办理事项与权限核对
-/
def check_db8fea1af39f_2 : Rule :=
  ⟨"居民委员会是在宪法和法律范围内", "居民", none, "进行自我管理、自我教育、自我服务的基层群众性自治组织", false⟩
theorem rule_db8fea1af39f_2 (e : Evidence) :
    review check_db8fea1af39f_2 e = seen check_db8fea1af39f_2 ↔
    e.scope check_db8fea1af39f_2.context = .yes ∧ e.linked = .yes ∧
    e.actor check_db8fea1af39f_2.principal = .yes ∧ e.competent check_db8fea1af39f_2.principal check_db8fea1af39f_2.act = .yes ∧
    partnerStatus check_db8fea1af39f_2 e = .yes ∧ e.recorded check_db8fea1af39f_2.act = .yes :=
  seen_iff check_db8fea1af39f_2 e
example : tests check_db8fea1af39f_2 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第五条（节选）　居民委员会的设立、撤销、规模调整，由不设区的市、市辖区人民政府批准。
办理事项与权限核对
-/
def check_db8fea1af39f_5 : Rule :=
  ⟨"居民委员会的设立、撤销、规模调整，", "不设区的市、市辖区人民政府", none, "批准", false⟩
theorem rule_db8fea1af39f_5 (e : Evidence) :
    review check_db8fea1af39f_5 e = seen check_db8fea1af39f_5 ↔
    e.scope check_db8fea1af39f_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_db8fea1af39f_5.principal = .yes ∧ e.competent check_db8fea1af39f_5.principal check_db8fea1af39f_5.act = .yes ∧
    partnerStatus check_db8fea1af39f_5 e = .yes ∧ e.recorded check_db8fea1af39f_5.act = .yes :=
  seen_iff check_db8fea1af39f_5 e
example : tests check_db8fea1af39f_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第六条（节选）　具体名额由不设区的市、市辖区人民政府根据居民人数及工作任务确定。
办理事项与权限核对
-/
def check_db8fea1af39f_6 : Rule :=
  ⟨"具体名额", "不设区的市、市辖区人民政府", none, "根据居民人数及工作任务确定", false⟩
theorem rule_db8fea1af39f_6 (e : Evidence) :
    review check_db8fea1af39f_6 e = seen check_db8fea1af39f_6 ↔
    e.scope check_db8fea1af39f_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_db8fea1af39f_6.principal = .yes ∧ e.competent check_db8fea1af39f_6.principal check_db8fea1af39f_6.act = .yes ∧
    partnerStatus check_db8fea1af39f_6 e = .yes ∧ e.recorded check_db8fea1af39f_6.act = .yes :=
  seen_iff check_db8fea1af39f_6 e
example : tests check_db8fea1af39f_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第十三条（节选）　居民小组长由本组居民推选。
办理事项与权限核对
-/
def check_db8fea1af39f_13 : Rule :=
  ⟨"居民小组长", "本组居民", none, "推选", false⟩
theorem rule_db8fea1af39f_13 (e : Evidence) :
    review check_db8fea1af39f_13 e = seen check_db8fea1af39f_13 ↔
    e.scope check_db8fea1af39f_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_db8fea1af39f_13.principal = .yes ∧ e.competent check_db8fea1af39f_13.principal check_db8fea1af39f_13.act = .yes ∧
    partnerStatus check_db8fea1af39f_13 e = .yes ∧ e.recorded check_db8fea1af39f_13.act = .yes :=
  seen_iff check_db8fea1af39f_13 e
example : tests check_db8fea1af39f_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286462152352
原文节选
第四条（节选）　归侨、侨眷身份由其户籍所在地县级以上人民政府负责侨务工作的机构认定。
办理事项与权限核对
-/
def check_81124c499603_4 : Rule :=
  ⟨"归侨、侨眷身份", "其户籍所在地县级以上人民政府", none, "负责侨务工作的机构认定", false⟩
theorem rule_81124c499603_4 (e : Evidence) :
    review check_81124c499603_4 e = seen check_81124c499603_4 ↔
    e.scope check_81124c499603_4.context = .yes ∧ e.linked = .yes ∧
    e.actor check_81124c499603_4.principal = .yes ∧ e.competent check_81124c499603_4.principal check_81124c499603_4.act = .yes ∧
    partnerStatus check_81124c499603_4 e = .yes ∧ e.recorded check_81124c499603_4.act = .yes :=
  seen_iff check_81124c499603_4 e
example : tests check_81124c499603_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c1e1cb0018c1ff485120d87
原文节选
第七条（节选）　全省水资源的综合考察和调查评价，由省水行政主管部门会同有关部门统一进行。
会同办理事项与权限核对
-/
def check_4f3523a4c652_7 : Rule :=
  ⟨"全省水资源的综合考察和调查评价，", "省水行政主管部门", some "有关部门", "统一进行", false⟩
theorem rule_4f3523a4c652_7 (e : Evidence) :
    review check_4f3523a4c652_7 e = seen check_4f3523a4c652_7 ↔
    e.scope check_4f3523a4c652_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_4f3523a4c652_7.principal = .yes ∧ e.competent check_4f3523a4c652_7.principal check_4f3523a4c652_7.act = .yes ∧
    partnerStatus check_4f3523a4c652_7 e = .yes ∧ e.recorded check_4f3523a4c652_7.act = .yes :=
  seen_iff check_4f3523a4c652_7 e
example : tests check_4f3523a4c652_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第十三条（节选）　按照防洪规划进行河道整治需要占用的土地，由土地行政主管部门按照国家和省的有关规定划拨或者调剂解决。
办理事项与权限核对
-/
def check_74cae7631d21_13 : Rule :=
  ⟨"按照防洪规划进行河道整治需要占用的土地，", "土地行政主管部门", none, "按照国家和省的有关规定划拨或者调剂解决", false⟩
theorem rule_74cae7631d21_13 (e : Evidence) :
    review check_74cae7631d21_13 e = seen check_74cae7631d21_13 ↔
    e.scope check_74cae7631d21_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_74cae7631d21_13.principal = .yes ∧ e.competent check_74cae7631d21_13.principal check_74cae7631d21_13.act = .yes ∧
    partnerStatus check_74cae7631d21_13 e = .yes ∧ e.recorded check_74cae7631d21_13.act = .yes :=
  seen_iff check_74cae7631d21_13 e
example : tests check_74cae7631d21_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《辽宁省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280d46d84dbc
原文节选
第十一条（节选）　民族乡的财政体制由上级人民政府按照现行财政管理体制和优待民族乡的原则确定。
办理事项与权限核对
-/
def check_9c78eff26d9c_11 : Rule :=
  ⟨"民族乡的财政体制", "上级人民政府", none, "按照现行财政管理体制和优待民族乡的原则确定", false⟩
theorem rule_9c78eff26d9c_11 (e : Evidence) :
    review check_9c78eff26d9c_11 e = seen check_9c78eff26d9c_11 ↔
    e.scope check_9c78eff26d9c_11.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9c78eff26d9c_11.principal = .yes ∧ e.competent check_9c78eff26d9c_11.principal check_9c78eff26d9c_11.act = .yes ∧
    partnerStatus check_9c78eff26d9c_11 e = .yes ∧ e.recorded check_9c78eff26d9c_11.act = .yes :=
  seen_iff check_9c78eff26d9c_11 e
example : tests check_9c78eff26d9c_11 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《辽宁省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0046b5566bf7
原文节选
第九条（节选）　村民委员会的选举，由村民选举委员会主持。
办理事项与权限核对
-/
def check_444f7ceef8f3_9 : Rule :=
  ⟨"村民委员会的选举，", "村民", none, "选举委员会主持", false⟩
theorem rule_444f7ceef8f3_9 (e : Evidence) :
    review check_444f7ceef8f3_9 e = seen check_444f7ceef8f3_9 ↔
    e.scope check_444f7ceef8f3_9.context = .yes ∧ e.linked = .yes ∧
    e.actor check_444f7ceef8f3_9.principal = .yes ∧ e.competent check_444f7ceef8f3_9.principal check_444f7ceef8f3_9.act = .yes ∧
    partnerStatus check_444f7ceef8f3_9 e = .yes ∧ e.recorded check_444f7ceef8f3_9.act = .yes :=
  seen_iff check_444f7ceef8f3_9 e
example : tests check_444f7ceef8f3_9 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《辽宁省罢免和补选各级人民代表大会代表程序的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128610bd3202d
原文节选
第二十四条（节选）　本规定由辽宁省人民代表大会常务委员会解释。
办理事项与权限核对
-/
def check_9fd599223f74_24 : Rule :=
  ⟨"本规定", "辽宁省人民代表大会常务委员会", none, "解释", false⟩
theorem rule_9fd599223f74_24 (e : Evidence) :
    review check_9fd599223f74_24 e = seen check_9fd599223f74_24 ↔
    e.scope check_9fd599223f74_24.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9fd599223f74_24.principal = .yes ∧ e.competent check_9fd599223f74_24.principal check_9fd599223f74_24.act = .yes ∧
    partnerStatus check_9fd599223f74_24 e = .yes ∧ e.recorded check_9fd599223f74_24.act = .yes :=
  seen_iff check_9fd599223f74_24 e
example : tests check_9fd599223f74_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
