import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《广州市不动产登记办法》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb514eb8f6e55
原文节选
第十六条（节选）　以出让等有偿方式取得的国有建设用地使用权首次转让，已完成的投资开发未达到投资总额百分之二十五的，当事人可以申请办理国有建设用地使用权转移预告登记，
同一记录可选事项核对
-/
def check_7def60b050f4_16 : Rule :=
  ⟨"以出让等有偿方式取得的国有建设用地使用权首次转让，已完成的投资开发未达到投资总额百分之二十五的，当事人可以", true, .actApplyFor, "办理国有建设用地使用权转移预告登记"⟩
theorem rule_7def60b050f4_16 (e : Evidence) :
    review check_7def60b050f4_16 e = .matched ↔ backed check_7def60b050f4_16 e :=
  matched_iff check_7def60b050f4_16 e
example : tests check_7def60b050f4_16 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第十八条（节选）　知识城的城乡规划应当遵循城乡统筹、节约集约用地、推进资源能源节约和综合利用等原则，
同一记录办理事项核对
-/
def check_49c462488d24_18 : Rule :=
  ⟨"知识城的城乡规划应当", false, .actFollow, "城乡统筹、节约集约用地、推进资源能源节约和综合利用等原则"⟩
theorem rule_49c462488d24_18 (e : Evidence) :
    review check_49c462488d24_18 e = .matched ↔ backed check_49c462488d24_18 e :=
  matched_iff check_49c462488d24_18 e
example : tests check_49c462488d24_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市中新广州知识城条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284cb21b0b76
原文节选
第二十四条（节选）　知识城管委会应当建立企业土地使用的退出机制，
同一记录办理事项核对
-/
def check_49c462488d24_24 : Rule :=
  ⟨"知识城管委会应当", false, .actBuild, "企业土地使用的退出机制"⟩
theorem rule_49c462488d24_24 (e : Evidence) :
    review check_49c462488d24_24 e = .matched ↔ backed check_49c462488d24_24 e :=
  matched_iff check_49c462488d24_24 e
example : tests check_49c462488d24_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市临空经济区条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc1d1a3d72817
原文节选
第十七条（节选）　管委会应当建立企业土地使用的退出机制，
同一记录办理事项核对
-/
def check_4c678874e1e1_17 : Rule :=
  ⟨"管委会应当", false, .actBuild, "企业土地使用的退出机制"⟩
theorem rule_4c678874e1e1_17 (e : Evidence) :
    review check_4c678874e1e1_17 e = .matched ↔ backed check_4c678874e1e1_17 e :=
  matched_iff check_4c678874e1e1_17 e
example : tests check_4c678874e1e1_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市人才市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d7a548169c
原文节选
第三条（节选）　从事人才市场活动应当遵循自愿、平等、公平和诚实信用的原则。
同一记录办理事项核对
-/
def check_ae28ce52073e_3 : Rule :=
  ⟨"从事人才市场活动应当", false, .actFollow, "自愿、平等、公平和诚实信用的原则"⟩
theorem rule_ae28ce52073e_3 (e : Evidence) :
    review check_ae28ce52073e_3 e = .matched ↔ backed check_ae28ce52073e_3 e :=
  matched_iff check_ae28ce52073e_3 e
example : tests check_ae28ce52073e_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第十八条（节选）　有关委员会审议或者审查代表议案时，应当邀请议案领衔代表列席会议，
同一记录办理事项核对
-/
def check_9fcdfb0695fa_18 : Rule :=
  ⟨"有关委员会审议或者审查代表议案时，应当", false, .actInvite, "议案领衔代表列席会议"⟩
theorem rule_9fcdfb0695fa_18 (e : Evidence) :
    review check_9fcdfb0695fa_18 e = .matched ↔ backed check_9fcdfb0695fa_18 e :=
  matched_iff check_9fcdfb0695fa_18 e
example : tests check_9fcdfb0695fa_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第二十四条（节选）　各代表团应当配备专门工作人员，
同一记录办理事项核对
-/
def check_9fcdfb0695fa_24 : Rule :=
  ⟨"各代表团应当", false, .actEquip, "专门工作人员"⟩
theorem rule_9fcdfb0695fa_24 (e : Evidence) :
    review check_9fcdfb0695fa_24 e = .matched ↔ backed check_9fcdfb0695fa_24 e :=
  matched_iff check_9fcdfb0695fa_24 e
example : tests check_9fcdfb0695fa_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第十三条（节选）　行政决策起草部门应当开展调查研究，
同一记录办理事项核对
-/
def check_d6ee9170b8fc_13 : Rule :=
  ⟨"行政决策起草部门应当", false, .actCarryOut, "调查研究"⟩
theorem rule_d6ee9170b8fc_13 (e : Evidence) :
    review check_d6ee9170b8fc_13 e = .matched ↔ backed check_d6ee9170b8fc_13 e :=
  matched_iff check_d6ee9170b8fc_13 e
example : tests check_d6ee9170b8fc_13 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第三十五条（节选）　行政执法主体应当建立健全行政执法公示制度，
同一记录办理事项核对
-/
def check_d6ee9170b8fc_35 : Rule :=
  ⟨"行政执法主体应当", false, .actBuildAndImprove, "行政执法公示制度"⟩
theorem rule_d6ee9170b8fc_35 (e : Evidence) :
    review check_d6ee9170b8fc_35 e = .matched ↔ backed check_d6ee9170b8fc_35 e :=
  matched_iff check_d6ee9170b8fc_35 e
example : tests check_d6ee9170b8fc_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第三十六条（节选）　行政执法主体应当执行行政执法全过程记录制度，
同一记录办理事项核对
-/
def check_d6ee9170b8fc_36 : Rule :=
  ⟨"行政执法主体应当", false, .actExecute, "行政执法全过程记录制度"⟩
theorem rule_d6ee9170b8fc_36 (e : Evidence) :
    review check_d6ee9170b8fc_36 e = .matched ↔ backed check_d6ee9170b8fc_36 e :=
  matched_iff check_d6ee9170b8fc_36 e
example : tests check_d6ee9170b8fc_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市依法行政条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f2d95cd60ff4
原文节选
第五十三条（节选）　市司法行政部门应当完善全市统一的行政执法监督信息系统，
同一记录办理事项核对
-/
def check_d6ee9170b8fc_53 : Rule :=
  ⟨"市司法行政部门应当", false, .actImprove, "全市统一的行政执法监督信息系统"⟩
theorem rule_d6ee9170b8fc_53 (e : Evidence) :
    review check_d6ee9170b8fc_53 e = .matched ↔ backed check_d6ee9170b8fc_53 e :=
  matched_iff check_d6ee9170b8fc_53 e
example : tests check_d6ee9170b8fc_53 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b968a5337b22
原文节选
第四十八条（节选）　中心馆、区域总馆应当设置盲人阅览室和残疾人专座。
同一记录办理事项核对
-/
def check_c0555304d246_48 : Rule :=
  ⟨"中心馆、区域总馆应当", false, .actSetUp, "盲人阅览室和残疾人专座"⟩
theorem rule_c0555304d246_48 (e : Evidence) :
    review check_c0555304d246_48 e = .matched ↔ backed check_c0555304d246_48 e :=
  matched_iff check_c0555304d246_48 e
example : tests check_c0555304d246_48 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第七条（节选）　制定公共汽车电车专项规划和公共汽车电车客运服务设施建设计划，应当遵循适度超前和方便市民出行的原则，
同一记录办理事项核对
-/
def check_ac70a1a9a5c4_7 : Rule :=
  ⟨"制定公共汽车电车专项规划和公共汽车电车客运服务设施建设计划，应当", false, .actFollow, "适度超前和方便市民出行的原则"⟩
theorem rule_ac70a1a9a5c4_7 (e : Evidence) :
    review check_ac70a1a9a5c4_7 e = .matched ↔ backed check_ac70a1a9a5c4_7 e :=
  matched_iff check_ac70a1a9a5c4_7 e
example : tests check_ac70a1a9a5c4_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市养犬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612858e3d81843
原文节选
第十二条（节选）　严格管理区内养犬，犬龄满三个月的，养犬人应当申请养犬登记。
同一记录办理事项核对
-/
def check_c559b71113f0_12 : Rule :=
  ⟨"严格管理区内养犬，犬龄满三个月的，养犬人应当", false, .actApplyFor, "养犬登记"⟩
theorem rule_c559b71113f0_12 (e : Evidence) :
    review check_c559b71113f0_12 e = .matched ↔ backed check_c559b71113f0_12 e :=
  matched_iff check_c559b71113f0_12 e
example : tests check_c559b71113f0_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市南沙新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e652cf2572
原文节选
第二十二条（节选）　南沙新区管理机构应当建立企业土地使用的退出机制，
同一记录办理事项核对
-/
def check_2779f59e98d6_22 : Rule :=
  ⟨"南沙新区管理机构应当", false, .actBuild, "企业土地使用的退出机制"⟩
theorem rule_2779f59e98d6_22 (e : Evidence) :
    review check_2779f59e98d6_22 e = .matched ↔ backed check_2779f59e98d6_22 e :=
  matched_iff check_2779f59e98d6_22 e
example : tests check_2779f59e98d6_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75f609d67a5e
原文节选
第十六条（节选）　村庄规划应当落实底线管控要求，
同一记录办理事项核对
-/
def check_394abda6a156_16 : Rule :=
  ⟨"村庄规划应当", false, .actImplement, "底线管控要求"⟩
theorem rule_394abda6a156_16 (e : Evidence) :
    review check_394abda6a156_16 e = .matched ↔ backed check_394abda6a156_16 e :=
  matched_iff check_394abda6a156_16 e
example : tests check_394abda6a156_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第四条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》规定的基本原则，
同一记录办理事项核对
-/
def check_c864b564e634_4 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "《中华人民共和国立法法》规定的基本原则"⟩
theorem rule_c864b564e634_4 (e : Evidence) :
    review check_c864b564e634_4 e = .matched ↔ backed check_c864b564e634_4 e :=
  matched_iff check_c864b564e634_4 e
example : tests check_c864b564e634_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市地方性法规制定办法》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905cc90a5d2664
原文节选
第三十八条（节选）　法制委员会以及有关的专门委员会审议地方性法规案时，应当召开全体会议审议，
同一记录办理事项核对
-/
def check_c864b564e634_38 : Rule :=
  ⟨"法制委员会以及有关的专门委员会审议地方性法规案时，应当", false, .actConvene, "全体会议审议"⟩
theorem rule_c864b564e634_38 (e : Evidence) :
    review check_c864b564e634_38 e = .matched ↔ backed check_c864b564e634_38 e :=
  matched_iff check_c864b564e634_38 e
example : tests check_c864b564e634_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市城市快速路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b95d61047668
原文节选
第九条（节选）　机动车辆通行快速路时，必须遵守交通规则和快速路行车的有关规定，
同一记录办理事项核对
-/
def check_2697bb2360ec_9 : Rule :=
  ⟨"机动车辆通行快速路时，必须", false, .actObserve, "交通规则和快速路行车的有关规定"⟩
theorem rule_2697bb2360ec_9 (e : Evidence) :
    review check_2697bb2360ec_9 e = .matched ↔ backed check_2697bb2360ec_9 e :=
  matched_iff check_2697bb2360ec_9 e
example : tests check_2697bb2360ec_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a54a0093a
原文节选
第九条（节选）　城市管理综合执法机关实施行政强制应当遵循当事人权益最小损失的原则，
同一记录办理事项核对
-/
def check_cc21165aaf13_9 : Rule :=
  ⟨"城市管理综合执法机关实施行政强制应当", false, .actFollow, "当事人权益最小损失的原则"⟩
theorem rule_cc21165aaf13_9 (e : Evidence) :
    review check_cc21165aaf13_9 e = .matched ↔ backed check_cc21165aaf13_9 e :=
  matched_iff check_cc21165aaf13_9 e
example : tests check_cc21165aaf13_9 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市城镇房地产登记办法》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b962cec14ddc
原文节选
第八条（节选）　房地产登记应当遵循土地使用权和土地上房屋所有权权利主体一致的原则。
同一记录办理事项核对
-/
def check_05334fdfe300_8 : Rule :=
  ⟨"房地产登记应当", false, .actFollow, "土地使用权和土地上房屋所有权权利主体一致的原则"⟩
theorem rule_05334fdfe300_8 (e : Evidence) :
    review check_05334fdfe300_8 e = .matched ↔ backed check_05334fdfe300_8 e :=
  matched_iff check_05334fdfe300_8 e
example : tests check_05334fdfe300_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市妇女权益保障规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b9662bbf4dfa
原文节选
第十八条（节选）　区农业行政管理部门在向农村集体经济组织核发或者变更农村集体经济组织证明书前，应当检查农村集体经济组织章程中涉及妇女权益的内容，
同一记录办理事项核对
-/
def check_9b8b8c0ce158_18 : Rule :=
  ⟨"区农业行政管理部门在向农村集体经济组织核发或者变更农村集体经济组织证明书前，应当", false, .actInspect, "农村集体经济组织章程中涉及妇女权益的内容"⟩
theorem rule_9b8b8c0ce158_18 (e : Evidence) :
    review check_9b8b8c0ce158_18 e = .matched ↔ backed check_9b8b8c0ce158_18 e :=
  matched_iff check_9b8b8c0ce158_18 e
example : tests check_9b8b8c0ce158_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市市容环境卫生管理规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173eb33f53939b1
原文节选
第三十七条（节选）　集贸市场的开办者应当设置垃圾收集容器，
同一记录办理事项核对
-/
def check_96bfb17d468d_37 : Rule :=
  ⟨"集贸市场的开办者应当", false, .actSetUp, "垃圾收集容器"⟩
theorem rule_96bfb17d468d_37 (e : Evidence) :
    review check_96bfb17d468d_37 e = .matched ↔ backed check_96bfb17d468d_37 e :=
  matched_iff check_96bfb17d468d_37 e
example : tests check_96bfb17d468d_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第二十六条（节选）　幼儿园应当遵循幼儿身心发展规律，
同一记录办理事项核对
-/
def check_9d783a2744d0_26 : Rule :=
  ⟨"幼儿园应当", false, .actFollow, "幼儿身心发展规律"⟩
theorem rule_9d783a2744d0_26 (e : Evidence) :
    review check_9d783a2744d0_26 e = .matched ↔ backed check_9d783a2744d0_26 e :=
  matched_iff check_9d783a2744d0_26 e
example : tests check_9d783a2744d0_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市幼儿园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fdc796ea546d
原文节选
第三十六条（节选）　幼儿园聘任外籍教师应当遵守外籍人士来华工作的有关规定，
同一记录办理事项核对
-/
def check_9d783a2744d0_36 : Rule :=
  ⟨"幼儿园聘任外籍教师应当", false, .actObserve, "外籍人士来华工作的有关规定"⟩
theorem rule_9d783a2744d0_36 (e : Evidence) :
    review check_9d783a2744d0_36 e = .matched ↔ backed check_9d783a2744d0_36 e :=
  matched_iff check_9d783a2744d0_36 e
example : tests check_9d783a2744d0_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第五十条（节选）　在古树名木树干边缘外五米范围，古树名木的保护和管理责任人应当设置保护标志，
同一记录办理事项核对
-/
def check_68e198947cb1_50 : Rule :=
  ⟨"在古树名木树干边缘外五米范围，古树名木的保护和管理责任人应当", false, .actSetUp, "保护标志"⟩
theorem rule_68e198947cb1_50 (e : Evidence) :
    review check_68e198947cb1_50 e = .matched ↔ backed check_68e198947cb1_50 e :=
  matched_iff check_68e198947cb1_50 e
example : tests check_68e198947cb1_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州市邮政管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b97f40487c20
原文节选
第十四条（节选）　经营集邮票品、代办邮政业务的单位或者个人应当接受邮政管理部门的监督管理，
同一记录办理事项核对
-/
def check_34af9452b85c_14 : Rule :=
  ⟨"经营集邮票品、代办邮政业务的单位或者个人应当", false, .actUndergo, "邮政管理部门的监督管理"⟩
theorem rule_34af9452b85c_14 (e : Evidence) :
    review check_34af9452b85c_14 e = .matched ↔ backed check_34af9452b85c_14 e :=
  matched_iff check_34af9452b85c_14 e
example : tests check_34af9452b85c_14 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《广州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193046351d30e94
原文节选
第十二条（节选）　开发区内符合国土空间规划和产业政策的新增工业用地及存量工业用地，可以采取先租赁后出让、弹性年期出让等灵活机制。
同一记录可选事项核对
-/
def check_fcb849798720_12 : Rule :=
  ⟨"开发区内符合国土空间规划和产业政策的新增工业用地及存量工业用地，可以", true, .actTake, "先租赁后出让、弹性年期出让等灵活机制"⟩
theorem rule_fcb849798720_12 (e : Evidence) :
    review check_fcb849798720_12 e = .matched ↔ backed check_fcb849798720_12 e :=
  matched_iff check_fcb849798720_12 e
example : tests check_fcb849798720_12 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
