import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《西藏自治区人民代表大会常务委员会人事任免办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a5d3c0942
原文节选
第四条（节选）　上述任免事项由自治区人民政府报国务院备案。
办理事项与权限核对
-/
def check_6075cdd2f89f_4 : Rule :=
  ⟨"上述任免事项", "自治区人民政府", none, "报国务院备案", false⟩
theorem rule_6075cdd2f89f_4 (e : Evidence) :
    review check_6075cdd2f89f_4 e = seen check_6075cdd2f89f_4 ↔
    e.scope check_6075cdd2f89f_4.context = .yes ∧ e.linked = .yes ∧
    e.actor check_6075cdd2f89f_4.principal = .yes ∧ e.competent check_6075cdd2f89f_4.principal check_6075cdd2f89f_4.act = .yes ∧
    partnerStatus check_6075cdd2f89f_4 e = .yes ∧ e.recorded check_6075cdd2f89f_4.act = .yes :=
  seen_iff check_6075cdd2f89f_4 e
example : tests check_6075cdd2f89f_4 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856bd2c1613
原文节选
第五条（节选）　办事机构和工作机构负责人由人大地区工作委员会按照干部管理权限报有关机关任免。
办理事项与权限核对
-/
def check_0e96f363da99_5 : Rule :=
  ⟨"办事机构和工作机构负责人", "人大地区工作委员会", none, "按照干部管理权限报有关机关任免", false⟩
theorem rule_0e96f363da99_5 (e : Evidence) :
    review check_0e96f363da99_5 e = seen check_0e96f363da99_5 ↔
    e.scope check_0e96f363da99_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0e96f363da99_5.principal = .yes ∧ e.competent check_0e96f363da99_5.principal check_0e96f363da99_5.act = .yes ∧
    partnerStatus check_0e96f363da99_5 e = .yes ∧ e.recorded check_0e96f363da99_5.act = .yes :=
  seen_iff check_0e96f363da99_5 e
example : tests check_0e96f363da99_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会地区工作委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612856bd2c1613
原文节选
第十条（节选）　地区行政公署、地区中级人民法院、地区检察分院对人大地区工作委员会意见和建议的研究处理情况，由其办事机构报告人大地区工作委员会。
办理事项与权限核对
-/
def check_0e96f363da99_10 : Rule :=
  ⟨"地区行政公署、地区中级人民法院、地区检察分院对人大地区工作委员会意见和建议的研究处理情况，", "其办事机构", none, "报告人大地区工作委员会", false⟩
theorem rule_0e96f363da99_10 (e : Evidence) :
    review check_0e96f363da99_10 e = seen check_0e96f363da99_10 ↔
    e.scope check_0e96f363da99_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_0e96f363da99_10.principal = .yes ∧ e.competent check_0e96f363da99_10.principal check_0e96f363da99_10.act = .yes ∧
    partnerStatus check_0e96f363da99_10 e = .yes ∧ e.recorded check_0e96f363da99_10.act = .yes :=
  seen_iff check_0e96f363da99_10 e
example : tests check_0e96f363da99_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西藏自治区人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024e960186160e172e60a8
原文节选
第四十二条（节选）　常务委员会审议通过的地方性法规，由常务委员会办事机构报全国人民代表大会常务委员会和国务院备案。
办理事项与权限核对
-/
def check_fa0928595963_42 : Rule :=
  ⟨"常务委员会审议通过的地方性法规，", "常务委员会办事机构", none, "报全国人民代表大会常务委员会和国务院备案", false⟩
theorem rule_fa0928595963_42 (e : Evidence) :
    review check_fa0928595963_42 e = seen check_fa0928595963_42 ↔
    e.scope check_fa0928595963_42.context = .yes ∧ e.linked = .yes ∧
    e.actor check_fa0928595963_42.principal = .yes ∧ e.competent check_fa0928595963_42.principal check_fa0928595963_42.act = .yes ∧
    partnerStatus check_fa0928595963_42 e = .yes ∧ e.recorded check_fa0928595963_42.act = .yes :=
  seen_iff check_fa0928595963_42 e
example : tests check_fa0928595963_42 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西藏自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818186024df3018615f74d9a03f0
原文节选
第四十三条（节选）　宣誓仪式由主席团组织。
办理事项与权限核对
-/
def check_e0f536742ce6_43 : Rule :=
  ⟨"宣誓仪式", "主席团", none, "组织", false⟩
theorem rule_e0f536742ce6_43 (e : Evidence) :
    review check_e0f536742ce6_43 e = seen check_e0f536742ce6_43 ↔
    e.scope check_e0f536742ce6_43.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e0f536742ce6_43.principal = .yes ∧ e.competent check_e0f536742ce6_43.principal check_e0f536742ce6_43.act = .yes ∧
    partnerStatus check_e0f536742ce6_43 e = .yes ∧ e.recorded check_e0f536742ce6_43.act = .yes :=
  seen_iff check_e0f536742ce6_43 e
example : tests check_e0f536742ce6_43 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第五条（节选）　镇人民政府所在地，居民100户以下的，由所在地人民政府根据实际情况设立居民委员会。
办理事项与权限核对
-/
def check_67c994c5df06_5 : Rule :=
  ⟨"镇人民政府所在地，居民100户以下的，", "所在地人民政府", none, "根据实际情况设立居民委员会", false⟩
theorem rule_67c994c5df06_5 (e : Evidence) :
    review check_67c994c5df06_5 e = seen check_67c994c5df06_5 ↔
    e.scope check_67c994c5df06_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_67c994c5df06_5.principal = .yes ∧ e.competent check_67c994c5df06_5.principal check_67c994c5df06_5.act = .yes ∧
    partnerStatus check_67c994c5df06_5 e = .yes ∧ e.recorded check_67c994c5df06_5.act = .yes :=
  seen_iff check_67c994c5df06_5 e
example : tests check_67c994c5df06_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081774c72b301776c0f83eb15d9
原文节选
第十五条（节选）　居民委员会成员的候选人，由选民10人以上联名推荐或居民小组提名或选举领导小组提名。
办理事项与权限核对
-/
def check_67c994c5df06_15 : Rule :=
  ⟨"居民委员会成员的候选人，", "选民10人以上联名推荐或居民小组", none, "提名或选举领导小组提名", false⟩
theorem rule_67c994c5df06_15 (e : Evidence) :
    review check_67c994c5df06_15 e = seen check_67c994c5df06_15 ↔
    e.scope check_67c994c5df06_15.context = .yes ∧ e.linked = .yes ∧
    e.actor check_67c994c5df06_15.principal = .yes ∧ e.competent check_67c994c5df06_15.principal check_67c994c5df06_15.act = .yes ∧
    partnerStatus check_67c994c5df06_15 e = .yes ∧ e.recorded check_67c994c5df06_15.act = .yes :=
  seen_iff check_67c994c5df06_15 e
example : tests check_67c994c5df06_15 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第十条（节选）　对在档案工作中做出突出贡献的单位和个人或者向国家捐赠重要、珍贵档案的单位和个人，由县级以上人民政府给予奖励。
办理事项与权限核对
-/
def check_2baa97a9bbce_10 : Rule :=
  ⟨"对在档案工作中做出突出贡献的单位和个人或者向国家捐赠重要、珍贵档案的单位和个人，", "县级以上人民政府", none, "给予奖励", false⟩
theorem rule_2baa97a9bbce_10 (e : Evidence) :
    review check_2baa97a9bbce_10 e = seen check_2baa97a9bbce_10 ↔
    e.scope check_2baa97a9bbce_10.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2baa97a9bbce_10.principal = .yes ∧ e.competent check_2baa97a9bbce_10.principal check_2baa97a9bbce_10.act = .yes ∧
    partnerStatus check_2baa97a9bbce_10 e = .yes ∧ e.recorded check_2baa97a9bbce_10.act = .yes :=
  seen_iff check_2baa97a9bbce_10 e
example : tests check_2baa97a9bbce_10 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国档案法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f56fa535a3
原文节选
第十二条（节选）　企业档案馆的设置由企业决定。
办理事项与权限核对
-/
def check_2baa97a9bbce_12 : Rule :=
  ⟨"企业档案馆的设置", "企业", none, "决定", false⟩
theorem rule_2baa97a9bbce_12 (e : Evidence) :
    review check_2baa97a9bbce_12 e = seen check_2baa97a9bbce_12 ↔
    e.scope check_2baa97a9bbce_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2baa97a9bbce_12.principal = .yes ∧ e.competent check_2baa97a9bbce_12.principal check_2baa97a9bbce_12.act = .yes ∧
    partnerStatus check_2baa97a9bbce_12 e = .yes ∧ e.recorded check_2baa97a9bbce_12.act = .yes :=
  seen_iff check_2baa97a9bbce_12 e
example : tests check_2baa97a9bbce_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第二十一条（节选）　用地单位与批准单位相同时，由上一级人民政府林业草原主管部门批准。
办理事项与权限核对
-/
def check_e48b5233847f_21 : Rule :=
  ⟨"用地单位与批准单位相同时，", "上一级人民政府林业草原主管部门", none, "批准", false⟩
theorem rule_e48b5233847f_21 (e : Evidence) :
    review check_e48b5233847f_21 e = seen check_e48b5233847f_21 ↔
    e.scope check_e48b5233847f_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e48b5233847f_21.principal = .yes ∧ e.competent check_e48b5233847f_21.principal check_e48b5233847f_21.act = .yes ∧
    partnerStatus check_e48b5233847f_21 e = .yes ∧ e.recorded check_e48b5233847f_21.act = .yes :=
  seen_iff check_e48b5233847f_21 e
example : tests check_e48b5233847f_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed102b2cce
原文节选
第二十二条（节选）　老年人健康补贴所需资金纳入自治区财政预算，由各级人民政府民政部门统一发放。
办理事项与权限核对
-/
def check_d526e8aaf9ea_22 : Rule :=
  ⟨"老年人健康补贴所需资金纳入自治区财政预算，", "各级人民政府民政部门", none, "统一发放", false⟩
theorem rule_d526e8aaf9ea_22 (e : Evidence) :
    review check_d526e8aaf9ea_22 e = seen check_d526e8aaf9ea_22 ↔
    e.scope check_d526e8aaf9ea_22.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d526e8aaf9ea_22.principal = .yes ∧ e.competent check_d526e8aaf9ea_22.principal check_d526e8aaf9ea_22.act = .yes ∧
    partnerStatus check_d526e8aaf9ea_22 e = .yes ∧ e.recorded check_d526e8aaf9ea_22.act = .yes :=
  seen_iff check_d526e8aaf9ea_22 e
example : tests check_d526e8aaf9ea_22 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b8973019780ed630c76ce
原文节选
第十六条（节选）　猎捕证由自治区人民政府林业主管部门统一印制。
办理事项与权限核对
-/
def check_87584af74f84_16 : Rule :=
  ⟨"猎捕证", "自治区人民政府林业主管部门", none, "统一印制", false⟩
theorem rule_87584af74f84_16 (e : Evidence) :
    review check_87584af74f84_16 e = seen check_87584af74f84_16 ↔
    e.scope check_87584af74f84_16.context = .yes ∧ e.linked = .yes ∧
    e.actor check_87584af74f84_16.principal = .yes ∧ e.competent check_87584af74f84_16.principal check_87584af74f84_16.act = .yes ∧
    partnerStatus check_87584af74f84_16 e = .yes ∧ e.recorded check_87584af74f84_16.act = .yes :=
  seen_iff check_87584af74f84_16 e
example : tests check_87584af74f84_16 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西藏自治区实施宪法宣誓制度办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eabe1e13b201c
原文节选
第七条（节选）　宣誓仪式由自治区监察委员会、自治区高级人民法院、自治区人民检察院分别组织。
办理事项与权限核对
-/
def check_8f54429fa6d9_7 : Rule :=
  ⟨"宣誓仪式", "自治区监察委员会、自治区高级人民法院、自治区人民检察院", none, "分别组织", false⟩
theorem rule_8f54429fa6d9_7 (e : Evidence) :
    review check_8f54429fa6d9_7 e = seen check_8f54429fa6d9_7 ↔
    e.scope check_8f54429fa6d9_7.context = .yes ∧ e.linked = .yes ∧
    e.actor check_8f54429fa6d9_7.principal = .yes ∧ e.competent check_8f54429fa6d9_7.principal check_8f54429fa6d9_7.act = .yes ∧
    partnerStatus check_8f54429fa6d9_7 e = .yes ∧ e.recorded check_8f54429fa6d9_7.act = .yes :=
  seen_iff check_8f54429fa6d9_7 e
example : tests check_8f54429fa6d9_7 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西藏自治区气象条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf018616a04d97752a
原文节选
第十七条（节选）　气象预报的图文电视节目由发布气象预报的气象主管机构所属的气象台站组织制作。
办理事项与权限核对
-/
def check_dab0a617fa17_17 : Rule :=
  ⟨"气象预报的图文电视节目", "发布气象预报的气象主管机构所属的气象台站组织", none, "制作", false⟩
theorem rule_dab0a617fa17_17 (e : Evidence) :
    review check_dab0a617fa17_17 e = seen check_dab0a617fa17_17 ↔
    e.scope check_dab0a617fa17_17.context = .yes ∧ e.linked = .yes ∧
    e.actor check_dab0a617fa17_17.principal = .yes ∧ e.competent check_dab0a617fa17_17.principal check_dab0a617fa17_17.act = .yes ∧
    partnerStatus check_dab0a617fa17_17 e = .yes ∧ e.recorded check_dab0a617fa17_17.act = .yes :=
  seen_iff check_dab0a617fa17_17 e
example : tests check_dab0a617fa17_17 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《西藏自治区见义勇为人员表彰奖励和权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d483b7081
原文节选
第二十四条（节选）　见义勇为人员因见义勇为牺牲的、完全丧失劳动能力的、大部分丧失劳动能力的，可由行为发生地人民政府另行发给一次性奖励。
办理事项与权限核对
-/
def check_9964549933cd_24 : Rule :=
  ⟨"见义勇为人员因见义勇为牺牲的、完全丧失劳动能力的、大部分丧失劳动能力的，可", "行为发生地人民政府", none, "另行发给一次性奖励", false⟩
theorem rule_9964549933cd_24 (e : Evidence) :
    review check_9964549933cd_24 e = seen check_9964549933cd_24 ↔
    e.scope check_9964549933cd_24.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9964549933cd_24.principal = .yes ∧ e.competent check_9964549933cd_24.principal check_9964549933cd_24.act = .yes ∧
    partnerStatus check_9964549933cd_24 e = .yes ∧ e.recorded check_9964549933cd_24.act = .yes :=
  seen_iff check_9964549933cd_24 e
example : tests check_9964549933cd_24 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
