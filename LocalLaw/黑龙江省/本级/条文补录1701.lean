import LocalLaw.Activities

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《黑龙江省促进旅游业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33430d2b01ce
原文节选
第四十九条（节选）　行业协会、旅游经营者应当加强对从业人员职业道德、业务技能的教育培训，
加强工作
-/
def check_1d49744e4d96_49 : Rule := ⟨"行业协会、旅游经营者", .strengthen, "对从业人员职业道德、业务技能的教育培训"⟩
theorem rule_1d49744e4d96_49 (e : Evidence) :
    review check_1d49744e4d96_49 e = .missing ↔ gap check_1d49744e4d96_49 e :=
  gap_iff check_1d49744e4d96_49 e
example : tests check_1d49744e4d96_49 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省农村扶贫开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3bbe704a1
原文节选
第八条（节选）　集中连片特殊困难地区县和扶贫开发工作重点县人民政府应当加强扶贫开发机构队伍建设，
加强工作
-/
def check_3fe91283670b_8 : Rule := ⟨"集中连片特殊困难地区县和扶贫开发工作重点县人民政府", .strengthen, "扶贫开发机构队伍建设"⟩
theorem rule_3fe91283670b_8 (e : Evidence) :
    review check_3fe91283670b_8 e = .missing ↔ gap check_3fe91283670b_8 e :=
  gap_iff check_3fe91283670b_8 e
example : tests check_3fe91283670b_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省农村集体经济组织条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174b9d25b050c17
原文节选
第四十一条（节选）　农村集体经济组织应当加强档案建设和管理，
加强工作
-/
def check_dfdb2f762c2a_41 : Rule := ⟨"农村集体经济组织", .strengthen, "档案建设和管理"⟩
theorem rule_dfdb2f762c2a_41 (e : Evidence) :
    review check_dfdb2f762c2a_41 e = .missing ↔ gap check_dfdb2f762c2a_41 e :=
  gap_iff check_dfdb2f762c2a_41 e
example : tests check_dfdb2f762c2a_41 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaac6f5c6977
原文节选
第十六条（节选）　工商行政管理部门、农业行政主管部门和有关部门应当加强沟通协调，
加强工作
-/
def check_6d6745983cbc_16 : Rule := ⟨"工商行政管理部门、农业行政主管部门和有关部门", .strengthen, "沟通协调"⟩
theorem rule_6d6745983cbc_16 (e : Evidence) :
    review check_6d6745983cbc_16 e = .missing ↔ gap check_6d6745983cbc_16 e :=
  gap_iff check_6d6745983cbc_16 e
example : tests check_6d6745983cbc_16 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c397b24226
原文节选
第十四条（节选）　人力资源和社会保障行政部门应当加强劳动保障监察信息化建设，
加强工作
-/
def check_87247e0a3ac6_14 : Rule := ⟨"人力资源和社会保障行政部门", .strengthen, "劳动保障监察信息化建设"⟩
theorem rule_87247e0a3ac6_14 (e : Evidence) :
    review check_87247e0a3ac6_14 e = .missing ↔ gap check_87247e0a3ac6_14 e :=
  gap_iff check_87247e0a3ac6_14 e
example : tests check_87247e0a3ac6_14 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省历史文化建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280819484a05
原文节选
第十一条（节选）　城市、县人民政府应当组织文物和城乡规划等主管部门，
组织活动
-/
def check_6a7768162515_11 : Rule := ⟨"城市、县人民政府", .organize, "文物和城乡规划等主管部门"⟩
theorem rule_6a7768162515_11 (e : Evidence) :
    review check_6a7768162515_11 e = .missing ↔ gap check_6a7768162515_11 e :=
  gap_iff check_6a7768162515_11 e
example : tests check_6a7768162515_11 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《黑龙江省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f36493113d
原文节选
第三条（节选）　各级人民政府应当加强对土地管理工作的领导，
加强工作
-/
def check_c35184502caf_3 : Rule := ⟨"各级人民政府", .strengthen, "对土地管理工作的领导"⟩
theorem rule_c35184502caf_3 (e : Evidence) :
    review check_c35184502caf_3 e = .missing ↔ gap check_c35184502caf_3 e :=
  gap_iff check_c35184502caf_3 e
example : tests check_c35184502caf_3 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb4f56930495
原文节选
第八条（节选）　省、市燃气管理部门应当加强对下级燃气发展规划编制、审批、实施、修改的监督检查，
加强工作
-/
def check_0a5e361c8c30_8 : Rule := ⟨"省、市燃气管理部门", .strengthen, "对下级燃气发展规划编制、审批、实施、修改的监督检查"⟩
theorem rule_0a5e361c8c30_8 (e : Evidence) :
    review check_0a5e361c8c30_8 e = .missing ↔ gap check_0a5e361c8c30_8 e :=
  gap_iff check_0a5e361c8c30_8 e
example : tests check_0a5e361c8c30_8 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03cab51ef35c7
原文节选
第三十六条（节选）　县级人民政府应当加强对畜禽养殖废弃物综合利用和无害化处理的宣传，
加强工作
-/
def check_97badc8bd6e7_36 : Rule := ⟨"县级人民政府", .strengthen, "对畜禽养殖废弃物综合利用和无害化处理的宣传"⟩
theorem rule_97badc8bd6e7_36 (e : Evidence) :
    review check_97badc8bd6e7_36 e = .missing ↔ gap check_97badc8bd6e7_36 e :=
  gap_iff check_97badc8bd6e7_36 e
example : tests check_97badc8bd6e7_36 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf0c1d00b1d46
原文节选
第五条（节选）　宗教团体、宗教院校、宗教活动场所和宗教教职人员应当加强自我教育、自我管理、自我约束。
加强工作
-/
def check_38e54e2cbd06_5 : Rule := ⟨"宗教团体、宗教院校、宗教活动场所和宗教教职人员", .strengthen, "自我教育、自我管理、自我约束"⟩
theorem rule_38e54e2cbd06_5 (e : Evidence) :
    review check_38e54e2cbd06_5 e = .missing ↔ gap check_38e54e2cbd06_5 e :=
  gap_iff check_38e54e2cbd06_5 e
example : tests check_38e54e2cbd06_5 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省实施《中华人民共和国水法》条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec02de5517006
原文节选
第三十八条（节选）　供水企业和自建供水设施的单位应当加强供水设施的检修和维护，
加强工作
-/
def check_abb45b412ec9_38 : Rule := ⟨"供水企业和自建供水设施的单位", .strengthen, "供水设施的检修和维护"⟩
theorem rule_abb45b412ec9_38 (e : Evidence) :
    review check_abb45b412ec9_38 e = .missing ↔ gap check_abb45b412ec9_38 e :=
  gap_iff check_abb45b412ec9_38 e
example : tests check_abb45b412ec9_38 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第十三条（节选）　县级以上人民政府应当开展投资项目投资前评估，
开展活动
-/
def check_bd7007b3b854_13 : Rule := ⟨"县级以上人民政府", .conduct, "投资项目投资前评估"⟩
theorem rule_bd7007b3b854_13 (e : Evidence) :
    review check_bd7007b3b854_13 e = .missing ↔ gap check_bd7007b3b854_13 e :=
  gap_iff check_bd7007b3b854_13 e
example : tests check_bd7007b3b854_13 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第二十五条（节选）　县级以上人民政府有关部门应当加强对公用服务价格监管，
加强工作
-/
def check_bd7007b3b854_25 : Rule := ⟨"县级以上人民政府有关部门", .strengthen, "对公用服务价格监管"⟩
theorem rule_bd7007b3b854_25 (e : Evidence) :
    review check_bd7007b3b854_25 e = .missing ↔ gap check_bd7007b3b854_25 e :=
  gap_iff check_bd7007b3b854_25 e
example : tests check_bd7007b3b854_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf08ae0281a54
原文节选
第四条（节选）　县级以上人民政府应当加强对教育督导工作的领导，
加强工作
-/
def check_48947e66ee34_4 : Rule := ⟨"县级以上人民政府", .strengthen, "对教育督导工作的领导"⟩
theorem rule_48947e66ee34_4 (e : Evidence) :
    review check_48947e66ee34_4 e = .missing ↔ gap check_48947e66ee34_4 e :=
  gap_iff check_48947e66ee34_4 e
example : tests check_48947e66ee34_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省民营经济发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019d85a9cb0d785f
原文节选
第七十四条（节选）　司法行政部门应当组织开展涉及民营经济组织普法宣传教育活动，
组织开展活动
-/
def check_ed5cd00fb3b2_74 : Rule := ⟨"司法行政部门", .organizeConduct, "涉及民营经济组织普法宣传教育活动"⟩
theorem rule_ed5cd00fb3b2_74 (e : Evidence) :
    review check_ed5cd00fb3b2_74 e = .missing ↔ gap check_ed5cd00fb3b2_74 e :=
  gap_iff check_ed5cd00fb3b2_74 e
example : tests check_ed5cd00fb3b2_74 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《黑龙江省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a317ded32354
原文节选
第四条（节选）　县级以上人民政府应当加强对河道管理工作的领导，
加强工作
-/
def check_e30c4a30459d_4 : Rule := ⟨"县级以上人民政府", .strengthen, "对河道管理工作的领导"⟩
theorem rule_e30c4a30459d_4 (e : Evidence) :
    review check_e30c4a30459d_4 e = .missing ↔ gap check_e30c4a30459d_4 e :=
  gap_iff check_e30c4a30459d_4 e
example : tests check_e30c4a30459d_4 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省电动车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f018584fbf411112b
原文节选
第二十四条（节选）　设区的市、县（市）级人民政府应当组织公安、工业和信息化、市场监管、消防救援、住房和城乡建设、生态环境、交通运输、邮政管理、城市管理等机关和部门建立信息共享和执法协作机制，
组织活动
-/
def check_687c4032369b_24 : Rule := ⟨"设区的市、县（市）级人民政府", .organize, "公安、工业和信息化、市场监管、消防救援、住房和城乡建设、生态环境、交通运输、邮政管理、城市管理等机关和部门建立信息共享和执法协作机制"⟩
theorem rule_687c4032369b_24 (e : Evidence) :
    review check_687c4032369b_24 e = .missing ↔ gap check_687c4032369b_24 e :=
  gap_iff check_687c4032369b_24 e
example : tests check_687c4032369b_24 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《黑龙江省电梯安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167e997b2de4802
原文节选
第六条（节选）　县级以上人民政府及其有关部门和电梯生产、使用单位应当加强电梯安全知识宣传，
加强工作
-/
def check_d706d33accc0_6 : Rule := ⟨"县级以上人民政府及其有关部门和电梯生产、使用单位", .strengthen, "电梯安全知识宣传"⟩
theorem rule_d706d33accc0_6 (e : Evidence) :
    review check_d706d33accc0_6 e = .missing ↔ gap check_d706d33accc0_6 e :=
  gap_iff check_d706d33accc0_6 e
example : tests check_d706d33accc0_6 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省知识产权保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194679b21195d6a
原文节选
第二十八条（节选）　人民检察院应当加强知识产权法律监督，
加强工作
-/
def check_7035628d2f11_28 : Rule := ⟨"人民检察院", .strengthen, "知识产权法律监督"⟩
theorem rule_7035628d2f11_28 (e : Evidence) :
    review check_7035628d2f11_28 e = .missing ↔ gap check_7035628d2f11_28 e :=
  gap_iff check_7035628d2f11_28 e
example : tests check_7035628d2f11_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省石油天然气田治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed518c1644a6f
原文节选
第九条（节选）　各级公安部门应当加强对油气田的治安保卫工作；
加强工作
-/
def check_99e94f673fd2_9 : Rule := ⟨"各级公安部门", .strengthen, "对油气田的治安保卫工作"⟩
theorem rule_99e94f673fd2_9 (e : Evidence) :
    review check_99e94f673fd2_9 e = .missing ↔ gap check_99e94f673fd2_9 e :=
  gap_iff check_99e94f673fd2_9 e
example : tests check_99e94f673fd2_9 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806143947c2
原文节选
第二十五条（节选）　卫生计生部门应当加强医疗市场和医疗秩序的管理和监督工作，
加强工作
-/
def check_ee201675896d_25 : Rule := ⟨"卫生计生部门", .strengthen, "医疗市场和医疗秩序的管理和监督工作"⟩
theorem rule_ee201675896d_25 (e : Evidence) :
    review check_ee201675896d_25 e = .missing ↔ gap check_ee201675896d_25 e :=
  gap_iff check_ee201675896d_25 e
example : tests check_ee201675896d_25 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省社会矛盾纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d6107709f
原文节选
第四十四条（节选）　各级人民政府所属部门、人民法院、人民检察院、人民团体、新闻媒体和其他社会组织应当开展社会矛盾纠纷多元化解工作的宣传，
开展活动
-/
def check_982cf178c284_44 : Rule := ⟨"各级人民政府所属部门、人民法院、人民检察院、人民团体、新闻媒体和其他社会组织", .conduct, "社会矛盾纠纷多元化解工作的宣传"⟩
theorem rule_982cf178c284_44 (e : Evidence) :
    review check_982cf178c284_44 e = .missing ↔ gap check_982cf178c284_44 e :=
  gap_iff check_982cf178c284_44 e
example : tests check_982cf178c284_44 =
    [.met, .missing, .missing, .met, .missing, .met, .outside, .pending] := by rfl

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第十条（节选）　省人民政府应当组织本级人民政府自然资源主管部门、农业农村主管部门对补充耕地的数量进行认定、对补充耕地的质量进行验收，
组织活动
-/
def check_7a7488f3677f_10 : Rule := ⟨"省人民政府", .organize, "本级人民政府自然资源主管部门、农业农村主管部门对补充耕地的数量进行认定、对补充耕地的质量进行验收"⟩
theorem rule_7a7488f3677f_10 (e : Evidence) :
    review check_7a7488f3677f_10 e = .missing ↔ gap check_7a7488f3677f_10 e :=
  gap_iff check_7a7488f3677f_10 e
example : tests check_7a7488f3677f_10 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第十三条（节选）　县级以上人民政府应当实施有关高标准农田建设保障机制，
实施事项
-/
def check_7a7488f3677f_13 : Rule := ⟨"县级以上人民政府", .implement, "有关高标准农田建设保障机制"⟩
theorem rule_7a7488f3677f_13 (e : Evidence) :
    review check_7a7488f3677f_13 e = .missing ↔ gap check_7a7488f3677f_13 e :=
  gap_iff check_7a7488f3677f_13 e
example : tests check_7a7488f3677f_13 =
    [.met, .missing, .missing, .missing, .met, .met, .outside, .pending] := by rfl

/- 《黑龙江省粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101936664039c44de
原文节选
第二十八条（节选）　省、设区的市级人民政府应当加强地方政府粮食储备体系建设，
加强工作
-/
def check_7a7488f3677f_28 : Rule := ⟨"省、设区的市级人民政府", .strengthen, "地方政府粮食储备体系建设"⟩
theorem rule_7a7488f3677f_28 (e : Evidence) :
    review check_7a7488f3677f_28 e = .missing ↔ gap check_7a7488f3677f_28 e :=
  gap_iff check_7a7488f3677f_28 e
example : tests check_7a7488f3677f_28 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282970c66c47
原文节选
第五十八条（节选）　县级以上文化主管部门应当组织群众文化工作者免费指导老年人开展文化娱乐活动。
组织活动
-/
def check_73a0691bbe17_58 : Rule := ⟨"县级以上文化主管部门", .organize, "群众文化工作者免费指导老年人开展文化娱乐活动"⟩
theorem rule_73a0691bbe17_58 (e : Evidence) :
    review check_73a0691bbe17_58 e = .missing ↔ gap check_73a0691bbe17_58 e :=
  gap_iff check_73a0691bbe17_58 e
example : tests check_73a0691bbe17_58 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第十条（节选）　县级以上人民政府应当加强对耕地保护、永久基本农田和高标准农田建设、农业技术推广的科研支持和资金投入；
加强工作
-/
def check_cb770fcd9e39_10 : Rule := ⟨"县级以上人民政府", .strengthen, "对耕地保护、永久基本农田和高标准农田建设、农业技术推广的科研支持和资金投入"⟩
theorem rule_cb770fcd9e39_10 (e : Evidence) :
    review check_cb770fcd9e39_10 e = .missing ↔ gap check_cb770fcd9e39_10 e :=
  gap_iff check_cb770fcd9e39_10 e
example : tests check_cb770fcd9e39_10 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4c114bd41e0
原文节选
第三十四条（节选）　县级以上人民政府建设行政主管部门应当加强施工过程中建筑节能标准执行情况的监督检查，
加强工作
-/
def check_bfb2189f743e_34 : Rule := ⟨"县级以上人民政府建设行政主管部门", .strengthen, "施工过程中建筑节能标准执行情况的监督检查"⟩
theorem rule_bfb2189f743e_34 (e : Evidence) :
    review check_bfb2189f743e_34 e = .missing ↔ gap check_bfb2189f743e_34 e :=
  gap_iff check_bfb2189f743e_34 e
example : tests check_bfb2189f743e_34 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《黑龙江省边境管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018d0ac1e01f38cd
原文节选
第二十五条（节选）　边境所在地设区的市级、县级人民政府应当组织外事部门、公安机关、移民管理机构以及自然资源、交通运输、水利、农业农村等部门建立信息共享和执法协作机制，
组织活动
-/
def check_745591c921d2_25 : Rule := ⟨"边境所在地设区的市级、县级人民政府", .organize, "外事部门、公安机关、移民管理机构以及自然资源、交通运输、水利、农业农村等部门建立信息共享和执法协作机制"⟩
theorem rule_745591c921d2_25 (e : Evidence) :
    review check_745591c921d2_25 e = .missing ↔ gap check_745591c921d2_25 e :=
  gap_iff check_745591c921d2_25 e
example : tests check_745591c921d2_25 =
    [.met, .missing, .met, .missing, .missing, .met, .outside, .pending] := by rfl

/- 《龙凤山区域大气本底站气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804b1234651
原文节选
第七条（节选）　本底站所在地的林业、草原等行政主管部门应当加强本底站气象设施及气象探测环境保护范围内植被保护和生态建设。
加强工作
-/
def check_baa0f220def7_7 : Rule := ⟨"本底站所在地的林业、草原等行政主管部门", .strengthen, "本底站气象设施及气象探测环境保护范围内植被保护和生态建设"⟩
theorem rule_baa0f220def7_7 (e : Evidence) :
    review check_baa0f220def7_7 e = .missing ↔ gap check_baa0f220def7_7 e :=
  gap_iff check_baa0f220def7_7 e
example : tests check_baa0f220def7_7 =
    [.met, .missing, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
