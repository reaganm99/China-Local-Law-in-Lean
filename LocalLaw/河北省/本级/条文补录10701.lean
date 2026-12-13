import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第五条（节选）　自贸试验区应当加强与本省重点发展区域、周边经济区域的改革联动、开放联动、发展联动，积极复制推广各类改革创新成果，促进自贸试验区高水平开放，引领全省高质量发展，推动京津冀城市群建设。
主语或事项与履行记录
-/
def check_655c23a0381a_5 : Rule :=
  ⟨"自贸试验区", .subject, "应当加强与本省重点发展区域、周边经济区域的改革联动、开放联动、发展联动，积极复制推广各类改革创新成果，促进自贸试验区高水平开放，引领全省高质量发展，推动京津冀城市群建设"⟩
theorem rule_655c23a0381a_5 (e : Evidence) :
    review check_655c23a0381a_5 e = .supports ↔ e.scope check_655c23a0381a_5.lead = .yes ∧
      e.subject check_655c23a0381a_5.lead = .yes ∧ frameMatches check_655c23a0381a_5 e = .yes ∧ e.excepted = .no ∧
      found check_655c23a0381a_5 e true = true ∧ found check_655c23a0381a_5 e false = false :=
  support_iff check_655c23a0381a_5 e
example : tests check_655c23a0381a_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《中国（河北）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401756e40fc1a3d97
原文节选
第六十四条（节选）　各片区所在地设区的市人民政府和雄安新区管委会应当根据《中国（河北）自由贸易试验区总体方案》和本条例，结合本地实际，制定具体落实措施。
主语或事项与履行记录
-/
def check_655c23a0381a_64 : Rule :=
  ⟨"各片区所在地设区的市人民政府和雄安新区管委会", .subject, "应当根据《中国（河北）自由贸易试验区总体方案》和本条例，结合本地实际，制定具体落实措施"⟩
theorem rule_655c23a0381a_64 (e : Evidence) :
    review check_655c23a0381a_64 e = .supports ↔ e.scope check_655c23a0381a_64.lead = .yes ∧
      e.subject check_655c23a0381a_64.lead = .yes ∧ frameMatches check_655c23a0381a_64 e = .yes ∧ e.excepted = .no ∧
      found check_655c23a0381a_64 e true = true ∧ found check_655c23a0381a_64 e false = false :=
  support_iff check_655c23a0381a_64 e
example : tests check_655c23a0381a_64 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192ada6fb3b5f44
原文节选
第三条（节选）　省人民代表大会常务委员会讨论、决定重大事项，应当坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，坚持民主集中制，坚持发展全过程人民民主，坚持围绕中心、服务大局，坚持从实际出发，依照法定权限和程序行使职权。
主语或事项与履行记录
-/
def check_f9c78d68042c_3 : Rule :=
  ⟨"省人民代表大会常务委员会讨论、决定重大事项，", .subject, "应当坚持以习近平新时代中国特色社会主义思想为指导，坚持党的领导、人民当家作主、依法治国有机统一，坚持民主集中制，坚持发展全过程人民民主，坚持围绕中心、服务大局，坚持从实际出发，依照法定权限和程序行使职权"⟩
theorem rule_f9c78d68042c_3 (e : Evidence) :
    review check_f9c78d68042c_3 e = .supports ↔ e.scope check_f9c78d68042c_3.lead = .yes ∧
      e.subject check_f9c78d68042c_3.lead = .yes ∧ frameMatches check_f9c78d68042c_3 e = .yes ∧ e.excepted = .no ∧
      found check_f9c78d68042c_3 e true = true ∧ found check_f9c78d68042c_3 e false = false :=
  support_iff check_f9c78d68042c_3 e
example : tests check_f9c78d68042c_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0164e9a943ab087a
原文节选
第三条（节选）　常务委员会审议议案、决定事项，应当充分发扬民主，按照民主集中制的原则，集体行使职权。
主语或事项与履行记录
-/
def check_f3694bfb8133_3 : Rule :=
  ⟨"常务委员会审议议案、决定事项，", .subject, "应当充分发扬民主，按照民主集中制的原则，集体行使职权"⟩
theorem rule_f3694bfb8133_3 (e : Evidence) :
    review check_f3694bfb8133_3 e = .supports ↔ e.scope check_f3694bfb8133_3.lead = .yes ∧
      e.subject check_f3694bfb8133_3.lead = .yes ∧ frameMatches check_f3694bfb8133_3 e = .yes ∧ e.excepted = .no ∧
      found check_f3694bfb8133_3 e true = true ∧ found check_f3694bfb8133_3 e false = false :=
  support_iff check_f3694bfb8133_3 e
example : tests check_f3694bfb8133_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省体育设施管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612875d36933b6
原文节选
第十六条（节选）　公共体育设施竣工验收，应当有同级人民政府体育行政主管部门参加。
主语或事项与履行记录
-/
def check_d0ae82183e88_16 : Rule :=
  ⟨"公共体育设施竣工验收，", .subject, "应当有同级人民政府体育行政主管部门参加"⟩
theorem rule_d0ae82183e88_16 (e : Evidence) :
    review check_d0ae82183e88_16 e = .supports ↔ e.scope check_d0ae82183e88_16.lead = .yes ∧
      e.subject check_d0ae82183e88_16.lead = .yes ∧ frameMatches check_d0ae82183e88_16 e = .yes ∧ e.excepted = .no ∧
      found check_d0ae82183e88_16 e true = true ∧ found check_d0ae82183e88_16 e false = false :=
  support_iff check_d0ae82183e88_16 e
example : tests check_d0ae82183e88_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第三条（节选）　促进先进制造业发展，应当坚持智能化、绿色化、融合化发展方向，遵循市场主导、政府引导，创新驱动、融合集聚，区域协同、开放合作，质量为先、安全高效的原则。
主语或事项与履行记录
-/
def check_094226f769fc_3 : Rule :=
  ⟨"促进先进制造业发展，", .subject, "应当坚持智能化、绿色化、融合化发展方向，遵循市场主导、政府引导，创新驱动、融合集聚，区域协同、开放合作，质量为先、安全高效的原则"⟩
theorem rule_094226f769fc_3 (e : Evidence) :
    review check_094226f769fc_3 e = .supports ↔ e.scope check_094226f769fc_3.lead = .yes ∧
      e.subject check_094226f769fc_3.lead = .yes ∧ frameMatches check_094226f769fc_3 e = .yes ∧ e.excepted = .no ∧
      found check_094226f769fc_3 e true = true ∧ found check_094226f769fc_3 e false = false :=
  support_iff check_094226f769fc_3 e
example : tests check_094226f769fc_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第十一条（节选）　本省应当根据不同地区的区位优势和资源禀赋，明确产业定位，突出比较优势，优化空间布局，构建特色化差异化的产业发展格局。
主语或事项与履行记录
-/
def check_094226f769fc_11 : Rule :=
  ⟨"本省", .subject, "应当根据不同地区的区位优势和资源禀赋，明确产业定位，突出比较优势，优化空间布局，构建特色化差异化的产业发展格局"⟩
theorem rule_094226f769fc_11 (e : Evidence) :
    review check_094226f769fc_11 e = .supports ↔ e.scope check_094226f769fc_11.lead = .yes ∧
      e.subject check_094226f769fc_11.lead = .yes ∧ frameMatches check_094226f769fc_11 e = .yes ∧ e.excepted = .no ∧
      found check_094226f769fc_11 e true = true ∧ found check_094226f769fc_11 e false = false :=
  support_iff check_094226f769fc_11 e
example : tests check_094226f769fc_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291ef20d70a18
原文节选
第三条（节选）　全民健身应当以人民健康为中心，坚持政府主导、社会参与，科学文明、共建共享，因地制宜、方便群众的原则。
主语或事项与履行记录
-/
def check_0ddd2fef7141_3 : Rule :=
  ⟨"全民健身", .subject, "应当以人民健康为中心，坚持政府主导、社会参与，科学文明、共建共享，因地制宜、方便群众的原则"⟩
theorem rule_0ddd2fef7141_3 (e : Evidence) :
    review check_0ddd2fef7141_3 e = .supports ↔ e.scope check_0ddd2fef7141_3.lead = .yes ∧
      e.subject check_0ddd2fef7141_3.lead = .yes ∧ frameMatches check_0ddd2fef7141_3 e = .yes ∧ e.excepted = .no ∧
      found check_0ddd2fef7141_3 e true = true ∧ found check_0ddd2fef7141_3 e false = false :=
  support_iff check_0ddd2fef7141_3 e
example : tests check_0ddd2fef7141_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省农民工权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193d2517b883bcc
原文节选
第五条（节选）　用人单位职工代表大会中，应当有农民工代表，保障农民工参与企业民主管理权利。
主语或事项与履行记录
-/
def check_452f45bcf5e9_5 : Rule :=
  ⟨"用人单位职工代表大会中，", .subject, "应当有农民工代表，保障农民工参与企业民主管理权利"⟩
theorem rule_452f45bcf5e9_5 (e : Evidence) :
    review check_452f45bcf5e9_5 e = .supports ↔ e.scope check_452f45bcf5e9_5.lead = .yes ∧
      e.subject check_452f45bcf5e9_5.lead = .yes ∧ frameMatches check_452f45bcf5e9_5 e = .yes ∧ e.excepted = .no ∧
      found check_452f45bcf5e9_5 e true = true ∧ found check_452f45bcf5e9_5 e false = false :=
  support_iff check_452f45bcf5e9_5 e
example : tests check_452f45bcf5e9_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省国家机关联系省人民代表大会代表办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fc23dc3d1e
原文节选
第十二条（节选）　省人大常委会组成人员每年至少应当深入到原选举单位１至２次，参加代表小组活动，联系当地的省人大代表。
主语或事项与履行记录
-/
def check_595d2e57a812_12 : Rule :=
  ⟨"省人大常委会组成人员每年至少", .subject, "应当深入到原选举单位１至２次，参加代表小组活动，联系当地的省人大代表"⟩
theorem rule_595d2e57a812_12 (e : Evidence) :
    review check_595d2e57a812_12 e = .supports ↔ e.scope check_595d2e57a812_12.lead = .yes ∧
      e.subject check_595d2e57a812_12.lead = .yes ∧ frameMatches check_595d2e57a812_12 e = .yes ∧ e.excepted = .no ∧
      found check_595d2e57a812_12 e true = true ∧ found check_595d2e57a812_12 e false = false :=
  support_iff check_595d2e57a812_12 e
example : tests check_595d2e57a812_12 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第二十一条（节选）　起草地方性法规案，应当就需要立法解决的问题进行调查研究，通过召开座谈会、论证会、听证会、协商会或者向社会公开法规草案等形式征求人民代表大会代表、相关部门、基层单位、有关专家和社会公众等方面意见。
主语或事项与履行记录
-/
def check_acb76ce5812d_21 : Rule :=
  ⟨"起草地方性法规案，", .subject, "应当就需要立法解决的问题进行调查研究，通过召开座谈会、论证会、听证会、协商会或者向社会公开法规草案等形式征求人民代表大会代表、相关部门、基层单位、有关专家和社会公众等方面意见"⟩
theorem rule_acb76ce5812d_21 (e : Evidence) :
    review check_acb76ce5812d_21 e = .supports ↔ e.scope check_acb76ce5812d_21.lead = .yes ∧
      e.subject check_acb76ce5812d_21.lead = .yes ∧ frameMatches check_acb76ce5812d_21 e = .yes ∧ e.excepted = .no ∧
      found check_acb76ce5812d_21 e true = true ∧ found check_acb76ce5812d_21 e false = false :=
  support_iff check_acb76ce5812d_21 e
example : tests check_acb76ce5812d_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第六十二条（节选）　报经批准的地方性法规、自治条例和单行条例的解释，应当报省人民代表大会常务委员会批准。
主语或事项与履行记录
-/
def check_acb76ce5812d_62 : Rule :=
  ⟨"报经批准的地方性法规、自治条例和单行条例的解释，", .subject, "应当报省人民代表大会常务委员会批准"⟩
theorem rule_acb76ce5812d_62 (e : Evidence) :
    review check_acb76ce5812d_62 e = .supports ↔ e.scope check_acb76ce5812d_62.lead = .yes ∧
      e.subject check_acb76ce5812d_62.lead = .yes ∧ frameMatches check_acb76ce5812d_62 e = .yes ∧ e.excepted = .no ∧
      found check_acb76ce5812d_62 e true = true ∧ found check_acb76ce5812d_62 e false = false :=
  support_iff check_acb76ce5812d_62 e
example : tests check_acb76ce5812d_62 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287fc04839bd
原文节选
第五十二条（节选）　建设单位和个人在城市、镇规划区内进行工程建设，应当向城市或者县人民政府城乡规划主管部门申请办理建设工程规划许可证。
主语或事项与履行记录
-/
def check_0713ee63705a_52 : Rule :=
  ⟨"建设单位和个人在城市、镇规划区内进行工程建设，", .subject, "应当向城市或者县人民政府城乡规划主管部门申请办理建设工程规划许可证"⟩
theorem rule_0713ee63705a_52 (e : Evidence) :
    review check_0713ee63705a_52 e = .supports ↔ e.scope check_0713ee63705a_52.lead = .yes ∧
      e.subject check_0713ee63705a_52.lead = .yes ∧ frameMatches check_0713ee63705a_52 e = .yes ∧ e.excepted = .no ∧
      found check_0713ee63705a_52 e true = true ∧ found check_0713ee63705a_52 e false = false :=
  support_iff check_0713ee63705a_52 e
example : tests check_0713ee63705a_52 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省城市地下管网条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804a9974648
原文节选
第三十八条（节选）　设区的市、县（市）人民政府城市地下管线行业主管部门及其权属单位，应当重点改造使用年限超过五十年、材质落后和漏损严重的供水、排水管线。
主语或事项与履行记录
-/
def check_18369956bb4f_38 : Rule :=
  ⟨"设区的市、县（市）人民政府城市地下管线行业主管部门及其权属单位，", .subject, "应当重点改造使用年限超过五十年、材质落后和漏损严重的供水、排水管线"⟩
theorem rule_18369956bb4f_38 (e : Evidence) :
    review check_18369956bb4f_38 e = .supports ↔ e.scope check_18369956bb4f_38.lead = .yes ∧
      e.subject check_18369956bb4f_38.lead = .yes ∧ frameMatches check_18369956bb4f_38 e = .yes ∧ e.excepted = .no ∧
      found check_18369956bb4f_38 e true = true ∧ found check_18369956bb4f_38 e false = false :=
  support_iff check_18369956bb4f_38 e
example : tests check_18369956bb4f_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省城市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196e30833d7f
原文节选
第三十条（节选）　城市环境卫生设施规划设计方案的审查和环境卫生设施的竣工验收，应当有市容和环境卫生行政主管部门参加。
主语或事项与履行记录
-/
def check_204ded70c591_30 : Rule :=
  ⟨"城市环境卫生设施规划设计方案的审查和环境卫生设施的竣工验收，", .subject, "应当有市容和环境卫生行政主管部门参加"⟩
theorem rule_204ded70c591_30 (e : Evidence) :
    review check_204ded70c591_30 e = .supports ↔ e.scope check_204ded70c591_30.lead = .yes ∧
      e.subject check_204ded70c591_30.lead = .yes ∧ frameMatches check_204ded70c591_30 e = .yes ∧ e.excepted = .no ∧
      found check_204ded70c591_30 e true = true ∧ found check_204ded70c591_30 e false = false :=
  support_iff check_204ded70c591_30 e
example : tests check_204ded70c591_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第三条（节选）　防治大气污染，应当以改善大气环境质量为目标，遵循源头治理、规划先行，突出重点、防治结合，政府主导、公众参与的原则。
主语或事项与履行记录
-/
def check_72943cdb3206_3 : Rule :=
  ⟨"防治大气污染，", .subject, "应当以改善大气环境质量为目标，遵循源头治理、规划先行，突出重点、防治结合，政府主导、公众参与的原则"⟩
theorem rule_72943cdb3206_3 (e : Evidence) :
    review check_72943cdb3206_3 e = .supports ↔ e.scope check_72943cdb3206_3.lead = .yes ∧
      e.subject check_72943cdb3206_3.lead = .yes ∧ frameMatches check_72943cdb3206_3 e = .yes ∧ e.excepted = .no ∧
      found check_72943cdb3206_3 e true = true ∧ found check_72943cdb3206_3 e false = false :=
  support_iff check_72943cdb3206_3 e
example : tests check_72943cdb3206_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省大运河文化遗产保护利用条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068ec40920322
原文节选
第五十五条（节选）　各级河长应当组织、协调、督导有关部门开展责任河段的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复、执法监督等工作。
主语或事项与履行记录
-/
def check_c9a2d7f9d701_55 : Rule :=
  ⟨"各级河长", .subject, "应当组织、协调、督导有关部门开展责任河段的水资源保护、水域岸线管理、水污染防治、水环境治理、水生态修复、执法监督等工作"⟩
theorem rule_c9a2d7f9d701_55 (e : Evidence) :
    review check_c9a2d7f9d701_55 e = .supports ↔ e.scope check_c9a2d7f9d701_55.lead = .yes ∧
      e.subject check_c9a2d7f9d701_55.lead = .yes ∧ frameMatches check_c9a2d7f9d701_55 e = .yes ∧ e.excepted = .no ∧
      found check_c9a2d7f9d701_55 e true = true ∧ found check_c9a2d7f9d701_55 e false = false :=
  support_iff check_c9a2d7f9d701_55 e
example : tests check_c9a2d7f9d701_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128300b617394
原文节选
第四十条（节选）　全社会应当关注残疾妇女，失能、独居的老年妇女，生活困难的单亲母亲和女性精神障碍患者等特殊妇女群体的权益保障，在物质或者精神上给予必要的帮助。
主语或事项与履行记录
-/
def check_efb3addc320f_40 : Rule :=
  ⟨"全社会", .subject, "应当关注残疾妇女，失能、独居的老年妇女，生活困难的单亲母亲和女性精神障碍患者等特殊妇女群体的权益保障，在物质或者精神上给予必要的帮助"⟩
theorem rule_efb3addc320f_40 (e : Evidence) :
    review check_efb3addc320f_40 e = .supports ↔ e.scope check_efb3addc320f_40.lead = .yes ∧
      e.subject check_efb3addc320f_40.lead = .yes ∧ frameMatches check_efb3addc320f_40 e = .yes ∧ e.excepted = .no ∧
      found check_efb3addc320f_40 e true = true ∧ found check_efb3addc320f_40 e false = false :=
  support_iff check_efb3addc320f_40 e
example : tests check_efb3addc320f_40 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601963c9b93ad2d14
原文节选
第三十四条（节选）　县级以上的各级人民代表大会常务委员会、乡镇的人民代表大会主席团根据本级人民代表大会的授权，应当为本级人民代表大会代表制发代表证，便于代表执行代表职务。
主语或事项与履行记录
-/
def check_ba99343dfed8_34 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会、乡镇的人民代表大会主席团根据本级人民代表大会的授权，", .subject, "应当为本级人民代表大会代表制发代表证，便于代表执行代表职务"⟩
theorem rule_ba99343dfed8_34 (e : Evidence) :
    review check_ba99343dfed8_34 e = .supports ↔ e.scope check_ba99343dfed8_34.lead = .yes ∧
      e.subject check_ba99343dfed8_34.lead = .yes ∧ frameMatches check_ba99343dfed8_34 e = .yes ∧ e.excepted = .no ∧
      found check_ba99343dfed8_34 e true = true ∧ found check_ba99343dfed8_34 e false = false :=
  support_iff check_ba99343dfed8_34 e
example : tests check_ba99343dfed8_34 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281850555902
原文节选
第七条（节选）　广播、电视、报刊、网络等新闻媒体应当经常进行国家通用语言文字的宣传教育，适时发布相关公益广告，增强公民学习和使用国家通用语言文字的意识。
主语或事项与履行记录
-/
def check_e8c2bda906c2_7 : Rule :=
  ⟨"广播、电视、报刊、网络等新闻媒体", .subject, "应当经常进行国家通用语言文字的宣传教育，适时发布相关公益广告，增强公民学习和使用国家通用语言文字的意识"⟩
theorem rule_e8c2bda906c2_7 (e : Evidence) :
    review check_e8c2bda906c2_7 e = .supports ↔ e.scope check_e8c2bda906c2_7.lead = .yes ∧
      e.subject check_e8c2bda906c2_7.lead = .yes ∧ frameMatches check_e8c2bda906c2_7 e = .yes ∧ e.excepted = .no ∧
      found check_e8c2bda906c2_7 e true = true ∧ found check_e8c2bda906c2_7 e false = false :=
  support_iff check_e8c2bda906c2_7 e
example : tests check_e8c2bda906c2_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd955a3e9b
原文节选
第二十三条（节选）　教师考核结果分为优秀、称职、不称职三个等级，考核结果应当记入本人档案，作为教师受聘任教、职务变动、工资调整、实施奖惩的重要依据。
主语或事项与履行记录
-/
def check_63b1c111e238_23 : Rule :=
  ⟨"教师考核结果分为优秀、称职、不称职三个等级，考核结果", .subject, "应当记入本人档案，作为教师受聘任教、职务变动、工资调整、实施奖惩的重要依据"⟩
theorem rule_63b1c111e238_23 (e : Evidence) :
    review check_63b1c111e238_23 e = .supports ↔ e.scope check_63b1c111e238_23.lead = .yes ∧
      e.subject check_63b1c111e238_23.lead = .yes ∧ frameMatches check_63b1c111e238_23 e = .yes ∧ e.excepted = .no ∧
      found check_63b1c111e238_23 e true = true ∧ found check_63b1c111e238_23 e false = false :=
  support_iff check_63b1c111e238_23 e
example : tests check_63b1c111e238_23 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第三十八条（节选）　残疾人福利企业事业组织对减免的各种税费，应当用于扩大再生产、技术改造、残疾职工培训和残疾人福利事业。
主语或事项与履行记录
-/
def check_cfdf99c13294_38 : Rule :=
  ⟨"残疾人福利企业事业组织对减免的各种税费，", .subject, "应当用于扩大再生产、技术改造、残疾职工培训和残疾人福利事业"⟩
theorem rule_cfdf99c13294_38 (e : Evidence) :
    review check_cfdf99c13294_38 e = .supports ↔ e.scope check_cfdf99c13294_38.lead = .yes ∧
      e.subject check_cfdf99c13294_38.lead = .yes ∧ frameMatches check_cfdf99c13294_38 e = .yes ∧ e.excepted = .no ∧
      found check_cfdf99c13294_38 e true = true ∧ found check_cfdf99c13294_38 e false = false :=
  support_iff check_cfdf99c13294_38 e
example : tests check_cfdf99c13294_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第四十四条（节选）　残疾人较多的企业事业单位，职工代表大会应当有残疾职工代表。
主语或事项与履行记录
-/
def check_cfdf99c13294_44 : Rule :=
  ⟨"残疾人较多的企业事业单位，职工代表大会", .subject, "应当有残疾职工代表"⟩
theorem rule_cfdf99c13294_44 (e : Evidence) :
    review check_cfdf99c13294_44 e = .supports ↔ e.scope check_cfdf99c13294_44.lead = .yes ∧
      e.subject check_cfdf99c13294_44.lead = .yes ∧ frameMatches check_cfdf99c13294_44 e = .yes ∧ e.excepted = .no ∧
      found check_cfdf99c13294_44 e true = true ∧ found check_cfdf99c13294_44 e false = false :=
  support_iff check_cfdf99c13294_44 e
example : tests check_cfdf99c13294_44 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188fc0ce1a32a33
原文节选
第六十七条（节选）　设有无障碍设施或者提供无障碍服务的公共场所，应当设置符合国际标准的无障碍标识。
主语或事项与履行记录
-/
def check_cfdf99c13294_67 : Rule :=
  ⟨"设有无障碍设施或者提供无障碍服务的公共场所，", .subject, "应当设置符合国际标准的无障碍标识"⟩
theorem rule_cfdf99c13294_67 (e : Evidence) :
    review check_cfdf99c13294_67 e = .supports ↔ e.scope check_cfdf99c13294_67.lead = .yes ∧
      e.subject check_cfdf99c13294_67.lead = .yes ∧ frameMatches check_cfdf99c13294_67 e = .yes ∧ e.excepted = .no ∧
      found check_cfdf99c13294_67 e true = true ∧ found check_cfdf99c13294_67 e false = false :=
  support_iff check_cfdf99c13294_67 e
example : tests check_cfdf99c13294_67 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第五条（节选）　报刊、广播、电视、网络等新闻媒体应当经常进行道路交通安全宣传教育，及时发布道路交通安全公益广告、道路交通安全信息和道路交通安全管理措施。
主语或事项与履行记录
-/
def check_50416c5d08e1_5 : Rule :=
  ⟨"报刊、广播、电视、网络等新闻媒体", .subject, "应当经常进行道路交通安全宣传教育，及时发布道路交通安全公益广告、道路交通安全信息和道路交通安全管理措施"⟩
theorem rule_50416c5d08e1_5 (e : Evidence) :
    review check_50416c5d08e1_5 e = .supports ↔ e.scope check_50416c5d08e1_5.lead = .yes ∧
      e.subject check_50416c5d08e1_5.lead = .yes ∧ frameMatches check_50416c5d08e1_5 e = .yes ∧ e.excepted = .no ∧
      found check_50416c5d08e1_5 e true = true ∧ found check_50416c5d08e1_5 e false = false :=
  support_iff check_50416c5d08e1_5 e
example : tests check_50416c5d08e1_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第二十九条（节选）　机动车在道路上转弯、变更车道、超车、掉头或者靠路边停车，应当提前一百米至五十米开启转向灯。
主语或事项与履行记录
-/
def check_50416c5d08e1_29 : Rule :=
  ⟨"机动车在道路上转弯、变更车道、超车、掉头或者靠路边停车，", .subject, "应当提前一百米至五十米开启转向灯"⟩
theorem rule_50416c5d08e1_29 (e : Evidence) :
    review check_50416c5d08e1_29 e = .supports ↔ e.scope check_50416c5d08e1_29.lead = .yes ∧
      e.subject check_50416c5d08e1_29.lead = .yes ∧ frameMatches check_50416c5d08e1_29 e = .yes ∧ e.excepted = .no ∧
      found check_50416c5d08e1_29 e true = true ∧ found check_50416c5d08e1_29 e false = false :=
  support_iff check_50416c5d08e1_29 e
example : tests check_50416c5d08e1_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b
原文节选
第七条（节选）　举行集会、游行、示威的负责人，必须持本人的居民身份证或者能证明身份的证件，在举行集会、游行、示威的五日前到主管机关递交申请书，并填写《集会游行示威申请登记表》，回答有关询问。
主语或事项与履行记录
-/
def check_899137d7a792_7 : Rule :=
  ⟨"举行集会、游行、示威的负责人，", .subject, "必须持本人的居民身份证或者能证明身份的证件，在举行集会、游行、示威的五日前到主管机关递交申请书，并填写《集会游行示威申请登记表》，回答有关询问"⟩
theorem rule_899137d7a792_7 (e : Evidence) :
    review check_899137d7a792_7 e = .supports ↔ e.scope check_899137d7a792_7.lead = .yes ∧
      e.subject check_899137d7a792_7.lead = .yes ∧ frameMatches check_899137d7a792_7 e = .yes ∧ e.excepted = .no ∧
      found check_899137d7a792_7 e true = true ∧ found check_899137d7a792_7 e false = false :=
  support_iff check_899137d7a792_7 e
example : tests check_899137d7a792_7 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省建筑条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4f7cb1d7f69
原文节选
第二十九条（节选）　建设单位拨付与建筑工程有关的款项或者对建筑工程进行竣工验收，应当经总监理工程师签字。
主语或事项与履行记录
-/
def check_71241f330ea1_29 : Rule :=
  ⟨"建设单位拨付与建筑工程有关的款项或者对建筑工程进行竣工验收，", .subject, "应当经总监理工程师签字"⟩
theorem rule_71241f330ea1_29 (e : Evidence) :
    review check_71241f330ea1_29 e = .supports ↔ e.scope check_71241f330ea1_29.lead = .yes ∧
      e.subject check_71241f330ea1_29.lead = .yes ∧ frameMatches check_71241f330ea1_29 e = .yes ∧ e.excepted = .no ∧
      found check_71241f330ea1_29 e true = true ∧ found check_71241f330ea1_29 e false = false :=
  support_iff check_71241f330ea1_29 e
example : tests check_71241f330ea1_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第十七条（节选）　散居少数民族人口较多地方的乡、镇人民政府组成人员和城市街道办事处领导成员中，应当有少数民族人员。
主语或事项与履行记录
-/
def check_3a2385d78f22_17 : Rule :=
  ⟨"散居少数民族人口较多地方的乡、镇人民政府组成人员和城市街道办事处领导成员中，", .subject, "应当有少数民族人员"⟩
theorem rule_3a2385d78f22_17 (e : Evidence) :
    review check_3a2385d78f22_17 e = .supports ↔ e.scope check_3a2385d78f22_17.lead = .yes ∧
      e.subject check_3a2385d78f22_17.lead = .yes ∧ frameMatches check_3a2385d78f22_17 e = .yes ∧ e.excepted = .no ∧
      found check_3a2385d78f22_17 e true = true ∧ found check_3a2385d78f22_17 e false = false :=
  support_iff check_3a2385d78f22_17 e
example : tests check_3a2385d78f22_17 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省散居少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128767d9e3468
原文节选
第二十一条（节选）　上级国家机关和部门在散居少数民族人口较多的地方开发资源、兴办企业的时候，应当照顾当地少数民族的利益，安排好他们的生产和生活，促进当地经济的发展。
主语或事项与履行记录
-/
def check_3a2385d78f22_21 : Rule :=
  ⟨"上级国家机关和部门在散居少数民族人口较多的地方开发资源、兴办企业的时候，", .subject, "应当照顾当地少数民族的利益，安排好他们的生产和生活，促进当地经济的发展"⟩
theorem rule_3a2385d78f22_21 (e : Evidence) :
    review check_3a2385d78f22_21 e = .supports ↔ e.scope check_3a2385d78f22_21.lead = .yes ∧
      e.subject check_3a2385d78f22_21.lead = .yes ∧ frameMatches check_3a2385d78f22_21 e = .yes ∧ e.excepted = .no ∧
      found check_3a2385d78f22_21 e true = true ∧ found check_3a2385d78f22_21 e false = false :=
  support_iff check_3a2385d78f22_21 e
example : tests check_3a2385d78f22_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第五条（节选）　新闻工作应当遵守和宣传宪法、法律、法规和国家方针、政策，弘扬爱国主义、集体主义、社会主义精神，传播政治、经济、文化、社会生活等方面的新闻、信息和知识，反映公民的意见和要求，发挥新闻舆论的监督作用，促进经济发展和社会进步。
主语或事项与履行记录
-/
def check_8a75f6250797_5 : Rule :=
  ⟨"新闻工作", .subject, "应当遵守和宣传宪法、法律、法规和国家方针、政策，弘扬爱国主义、集体主义、社会主义精神，传播政治、经济、文化、社会生活等方面的新闻、信息和知识，反映公民的意见和要求，发挥新闻舆论的监督作用，促进经济发展和社会进步"⟩
theorem rule_8a75f6250797_5 (e : Evidence) :
    review check_8a75f6250797_5 e = .supports ↔ e.scope check_8a75f6250797_5.lead = .yes ∧
      e.subject check_8a75f6250797_5.lead = .yes ∧ frameMatches check_8a75f6250797_5 e = .yes ∧ e.excepted = .no ∧
      found check_8a75f6250797_5 e true = true ∧ found check_8a75f6250797_5 e false = false :=
  support_iff check_8a75f6250797_5 e
example : tests check_8a75f6250797_5 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省村镇规划建设管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286931df27d0
原文节选
第二十九条（节选）　本条例第二十一条规定的建设项目竣工后，建设单位或者村镇居民应当向县级人民政府建设行政主管部门或者由其委托的乡级人民政府备案。
主语或事项与履行记录
-/
def check_b963c3a0416f_29 : Rule :=
  ⟨"本条例第二十一条规定的建设项目竣工后，建设单位或者村镇居民", .subject, "应当向县级人民政府建设行政主管部门或者由其委托的乡级人民政府备案"⟩
theorem rule_b963c3a0416f_29 (e : Evidence) :
    review check_b963c3a0416f_29 e = .supports ↔ e.scope check_b963c3a0416f_29.lead = .yes ∧
      e.subject check_b963c3a0416f_29.lead = .yes ∧ frameMatches check_b963c3a0416f_29 e = .yes ∧ e.excepted = .no ∧
      found check_b963c3a0416f_29 e true = true ∧ found check_b963c3a0416f_29 e false = false :=
  support_iff check_b963c3a0416f_29 e
example : tests check_b963c3a0416f_29 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省村集体财务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ebc8d4ae15564
原文节选
第十一条（节选）　财务计划应当经乡农经管理机构审查，村集体经济组织成员会议或者其代表会议、村民会议或者其代表会议通过。
主语或事项与履行记录
-/
def check_59bcded3f42a_11 : Rule :=
  ⟨"财务计划", .subject, "应当经乡农经管理机构审查，村集体经济组织成员会议或者其代表会议、村民会议或者其代表会议通过"⟩
theorem rule_59bcded3f42a_11 (e : Evidence) :
    review check_59bcded3f42a_11 e = .supports ↔ e.scope check_59bcded3f42a_11.lead = .yes ∧
      e.subject check_59bcded3f42a_11.lead = .yes ∧ frameMatches check_59bcded3f42a_11 e = .yes ∧ e.excepted = .no ∧
      found check_59bcded3f42a_11 e true = true ∧ found check_59bcded3f42a_11 e false = false :=
  support_iff check_59bcded3f42a_11 e
example : tests check_59bcded3f42a_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819e60d5ad3
原文节选
第八条（节选）　民用建筑项目可行性研究报告或者项目申请报告以及民用建筑初步设计文件应当设建筑节能专篇。
主语或事项与履行记录
-/
def check_b8f215997880_8 : Rule :=
  ⟨"民用建筑项目可行性研究报告或者项目申请报告以及民用建筑初步设计文件", .subject, "应当设建筑节能专篇"⟩
theorem rule_b8f215997880_8 (e : Evidence) :
    review check_b8f215997880_8 e = .supports ↔ e.scope check_b8f215997880_8.lead = .yes ∧
      e.subject check_b8f215997880_8.lead = .yes ∧ frameMatches check_b8f215997880_8 e = .yes ∧ e.excepted = .no ∧
      found check_b8f215997880_8 e true = true ∧ found check_b8f215997880_8 e false = false :=
  support_iff check_b8f215997880_8 e
example : tests check_b8f215997880_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省民用建筑装饰装修安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818d170bdb018d5eb8ca8332ad
原文节选
第八条（节选）　民用建筑达到设计使用年限或者承重结构出现明显下沉、裂缝、变形、腐蚀等影响建筑安全情形的，装修人应当在开工前委托具有相应能力的单位进行安全性鉴定。
前件与履行记录
-/
def check_a922e41480ae_8 : Rule :=
  ⟨"民用建筑达到设计使用年限或者承重结构出现明显下沉、裂缝、变形、腐蚀等影响建筑安全情形的，装修人", .condition, "应当在开工前委托具有相应能力的单位进行安全性鉴定"⟩
theorem rule_a922e41480ae_8 (e : Evidence) :
    review check_a922e41480ae_8 e = .supports ↔ e.scope check_a922e41480ae_8.lead = .yes ∧
      e.subject check_a922e41480ae_8.lead = .yes ∧ frameMatches check_a922e41480ae_8 e = .yes ∧ e.excepted = .no ∧
      found check_a922e41480ae_8 e true = true ∧ found check_a922e41480ae_8 e false = false :=
  support_iff check_a922e41480ae_8 e
example : tests check_a922e41480ae_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第六条（节选）　民营经济组织及其经营者从事生产经营活动，应当遵守法律、法规，遵守社会公德、商业道德，诚实守信、公平竞争，履行社会责任，保障劳动者合法权益，维护国家利益和社会公共利益，接受政府和社会监督。
主语或事项与履行记录
-/
def check_f6a8a87281b7_6 : Rule :=
  ⟨"民营经济组织及其经营者从事生产经营活动，", .subject, "应当遵守法律、法规，遵守社会公德、商业道德，诚实守信、公平竞争，履行社会责任，保障劳动者合法权益，维护国家利益和社会公共利益，接受政府和社会监督"⟩
theorem rule_f6a8a87281b7_6 (e : Evidence) :
    review check_f6a8a87281b7_6 e = .supports ↔ e.scope check_f6a8a87281b7_6.lead = .yes ∧
      e.subject check_f6a8a87281b7_6.lead = .yes ∧ frameMatches check_f6a8a87281b7_6 e = .yes ∧ e.excepted = .no ∧
      found check_f6a8a87281b7_6 e true = true ∧ found check_f6a8a87281b7_6 e false = false :=
  support_iff check_f6a8a87281b7_6 e
example : tests check_f6a8a87281b7_6 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第三十条（节选）　县级以上人民政府及其有关部门制定实施国土空间规划、城市和交通管理、市容环境治理、产业升级等相关政策，应当考虑个体工商户经营需要和实际困难。
主语或事项与履行记录
-/
def check_f6a8a87281b7_30 : Rule :=
  ⟨"县级以上人民政府及其有关部门制定实施国土空间规划、城市和交通管理、市容环境治理、产业升级等相关政策，", .subject, "应当考虑个体工商户经营需要和实际困难"⟩
theorem rule_f6a8a87281b7_30 (e : Evidence) :
    review check_f6a8a87281b7_30 e = .supports ↔ e.scope check_f6a8a87281b7_30.lead = .yes ∧
      e.subject check_f6a8a87281b7_30.lead = .yes ∧ frameMatches check_f6a8a87281b7_30 e = .yes ∧ e.excepted = .no ∧
      found check_f6a8a87281b7_30 e true = true ∧ found check_f6a8a87281b7_30 e false = false :=
  support_iff check_f6a8a87281b7_30 e
example : tests check_f6a8a87281b7_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401902e789e6f10ae
原文节选
第九条（节选）　多渠道投资兴建的水利工程，应当根据不同的投资主体，建立多种形式的管理运行机制，自主经营，自我发展。
主语或事项与履行记录
-/
def check_7c2b09fcee1e_9 : Rule :=
  ⟨"多渠道投资兴建的水利工程，", .subject, "应当根据不同的投资主体，建立多种形式的管理运行机制，自主经营，自我发展"⟩
theorem rule_7c2b09fcee1e_9 (e : Evidence) :
    review check_7c2b09fcee1e_9 e = .supports ↔ e.scope check_7c2b09fcee1e_9.lead = .yes ∧
      e.subject check_7c2b09fcee1e_9.lead = .yes ∧ frameMatches check_7c2b09fcee1e_9 e = .yes ∧ e.excepted = .no ∧
      found check_7c2b09fcee1e_9 e true = true ∧ found check_7c2b09fcee1e_9 e false = false :=
  support_iff check_7c2b09fcee1e_9 e
example : tests check_7c2b09fcee1e_9 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a1535da5d13488
原文节选
第三条（节选）　水污染防治应当坚持统筹规划、预防为主、防治结合、综合治理、公众参与、损害担责的原则，优先保护饮用水水源，严格控制工业污染，防治城镇生活污染，减少农业面源污染，推进生态治理和修复，预防、控制和减少水环境污染和生态破坏。
主语或事项与履行记录
-/
def check_2fc163dd2369_3 : Rule :=
  ⟨"水污染防治", .subject, "应当坚持统筹规划、预防为主、防治结合、综合治理、公众参与、损害担责的原则，优先保护饮用水水源，严格控制工业污染，防治城镇生活污染，减少农业面源污染，推进生态治理和修复，预防、控制和减少水环境污染和生态破坏"⟩
theorem rule_2fc163dd2369_3 (e : Evidence) :
    review check_2fc163dd2369_3 e = .supports ↔ e.scope check_2fc163dd2369_3.lead = .yes ∧
      e.subject check_2fc163dd2369_3.lead = .yes ∧ frameMatches check_2fc163dd2369_3 e = .yes ∧ e.excepted = .no ∧
      found check_2fc163dd2369_3 e true = true ∧ found check_2fc163dd2369_3 e false = false :=
  support_iff check_2fc163dd2369_3 e
example : tests check_2fc163dd2369_3 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0c42d3088
原文节选
第二十一条（节选）　从事科技、教育工作的专家、学者应当走向社会，带头宣传科技知识，传授科学技术。
主语或事项与履行记录
-/
def check_a84fe293e96d_21 : Rule :=
  ⟨"从事科技、教育工作的专家、学者", .subject, "应当走向社会，带头宣传科技知识，传授科学技术"⟩
theorem rule_a84fe293e96d_21 (e : Evidence) :
    review check_a84fe293e96d_21 e = .supports ↔ e.scope check_a84fe293e96d_21.lead = .yes ∧
      e.subject check_a84fe293e96d_21.lead = .yes ∧ frameMatches check_a84fe293e96d_21 e = .yes ∧ e.excepted = .no ∧
      found check_a84fe293e96d_21 e true = true ∧ found check_a84fe293e96d_21 e false = false :=
  support_iff check_a84fe293e96d_21 e
example : tests check_a84fe293e96d_21 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e544cf228f1
原文节选
第三十二条（节选）　省级科技计划应当对接国家科技创新及京津冀协同发展重大战略，根据全省经济社会发展需求，优化整合、合理配置、统筹使用科技资金，强化基础研究和应用基础研究、重大专项、重点研发、技术创新引导、创新能力提升等计划支撑，实施分类管理。
主语或事项与履行记录
-/
def check_cbd3cffa2f55_32 : Rule :=
  ⟨"省级科技计划", .subject, "应当对接国家科技创新及京津冀协同发展重大战略，根据全省经济社会发展需求，优化整合、合理配置、统筹使用科技资金，强化基础研究和应用基础研究、重大专项、重点研发、技术创新引导、创新能力提升等计划支撑，实施分类管理"⟩
theorem rule_cbd3cffa2f55_32 (e : Evidence) :
    review check_cbd3cffa2f55_32 e = .supports ↔ e.scope check_cbd3cffa2f55_32.lead = .yes ∧
      e.subject check_cbd3cffa2f55_32.lead = .yes ∧ frameMatches check_cbd3cffa2f55_32 e = .yes ∧ e.excepted = .no ∧
      found check_cbd3cffa2f55_32 e true = true ∧ found check_cbd3cffa2f55_32 e false = false :=
  support_iff check_cbd3cffa2f55_32 e
example : tests check_cbd3cffa2f55_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第八条（节选）　老年人应当遵纪守法，依法行使权利和履行义务，树立自尊、自立、自强、自爱意识，遵守社会公德、传承家庭美德。
主语或事项与履行记录
-/
def check_278e2a2c3dd0_8 : Rule :=
  ⟨"老年人", .subject, "应当遵纪守法，依法行使权利和履行义务，树立自尊、自立、自强、自爱意识，遵守社会公德、传承家庭美德"⟩
theorem rule_278e2a2c3dd0_8 (e : Evidence) :
    review check_278e2a2c3dd0_8 e = .supports ↔ e.scope check_278e2a2c3dd0_8.lead = .yes ∧
      e.subject check_278e2a2c3dd0_8.lead = .yes ∧ frameMatches check_278e2a2c3dd0_8 e = .yes ∧ e.excepted = .no ∧
      found check_278e2a2c3dd0_8 e true = true ∧ found check_278e2a2c3dd0_8 e false = false :=
  support_iff check_278e2a2c3dd0_8 e
example : tests check_278e2a2c3dd0_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第三十九条（节选）　各级人民政府以及有关部门政务大厅、服务窗口应当为老年人提供咨询引导、操作指导、优先办理等服务，根据实际情况对行动不便的老年人办理证件、产权登记等事项提供上门服务。
主语或事项与履行记录
-/
def check_278e2a2c3dd0_39 : Rule :=
  ⟨"各级人民政府以及有关部门政务大厅、服务窗口", .subject, "应当为老年人提供咨询引导、操作指导、优先办理等服务，根据实际情况对行动不便的老年人办理证件、产权登记等事项提供上门服务"⟩
theorem rule_278e2a2c3dd0_39 (e : Evidence) :
    review check_278e2a2c3dd0_39 e = .supports ↔ e.scope check_278e2a2c3dd0_39.lead = .yes ∧
      e.subject check_278e2a2c3dd0_39.lead = .yes ∧ frameMatches check_278e2a2c3dd0_39 e = .yes ∧ e.excepted = .no ∧
      found check_278e2a2c3dd0_39 e true = true ∧ found check_278e2a2c3dd0_39 e false = false :=
  support_iff check_278e2a2c3dd0_39 e
example : tests check_278e2a2c3dd0_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190fdca026d5c3d
原文节选
第十六条（节选）　向社会开展计量检定工作，必须经县级以上计量行政主管部门授权。
主语或事项与履行记录
-/
def check_e319d6a5d829_16 : Rule :=
  ⟨"向社会开展计量检定工作，", .subject, "必须经县级以上计量行政主管部门授权"⟩
theorem rule_e319d6a5d829_16 (e : Evidence) :
    review check_e319d6a5d829_16 e = .supports ↔ e.scope check_e319d6a5d829_16.lead = .yes ∧
      e.subject check_e319d6a5d829_16.lead = .yes ∧ frameMatches check_e319d6a5d829_16 e = .yes ∧ e.excepted = .no ∧
      found check_e319d6a5d829_16 e true = true ∧ found check_e319d6a5d829_16 e false = false :=
  support_iff check_e319d6a5d829_16 e
example : tests check_e319d6a5d829_16 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第三十六条（节选）　长城国家文化公园建设和运行应当引导和鼓励社会资本参与，激发市场主体活力，建立多元化投入机制。
主语或事项与履行记录
-/
def check_ef59704e481b_36 : Rule :=
  ⟨"长城国家文化公园建设和运行", .subject, "应当引导和鼓励社会资本参与，激发市场主体活力，建立多元化投入机制"⟩
theorem rule_ef59704e481b_36 (e : Evidence) :
    review check_ef59704e481b_36 e = .supports ↔ e.scope check_ef59704e481b_36.lead = .yes ∧
      e.subject check_ef59704e481b_36.lead = .yes ∧ frameMatches check_ef59704e481b_36 e = .yes ∧ e.excepted = .no ∧
      found check_ef59704e481b_36 e true = true ∧ found check_ef59704e481b_36 e false = false :=
  support_iff check_ef59704e481b_36 e
example : tests check_ef59704e481b_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省非煤矿山综合治理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730e4a20a228e3
原文节选
第十五条（节选）　新建非煤矿山，应当按照绿色矿山建设规范建设。
主语或事项与履行记录
-/
def check_7508e01623e8_15 : Rule :=
  ⟨"新建非煤矿山，", .subject, "应当按照绿色矿山建设规范建设"⟩
theorem rule_7508e01623e8_15 (e : Evidence) :
    review check_7508e01623e8_15 e = .supports ↔ e.scope check_7508e01623e8_15.lead = .yes ∧
      e.subject check_7508e01623e8_15.lead = .yes ∧ frameMatches check_7508e01623e8_15 e = .yes ∧ e.excepted = .no ∧
      found check_7508e01623e8_15 e true = true ∧ found check_7508e01623e8_15 e false = false :=
  support_iff check_7508e01623e8_15 e
example : tests check_7508e01623e8_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省食品小作坊小餐饮小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b1feee02144a2
原文节选
第三十条（节选）　从事小摊点经营，应当具有与其经营的食品品种、数量相适应的工具、容器、工作台面以及防蝇、防虫、防雨、防尘等设备设施。
主语或事项与履行记录
-/
def check_aa22771d1c87_30 : Rule :=
  ⟨"从事小摊点经营，", .subject, "应当具有与其经营的食品品种、数量相适应的工具、容器、工作台面以及防蝇、防虫、防雨、防尘等设备设施"⟩
theorem rule_aa22771d1c87_30 (e : Evidence) :
    review check_aa22771d1c87_30 e = .supports ↔ e.scope check_aa22771d1c87_30.lead = .yes ∧
      e.subject check_aa22771d1c87_30.lead = .yes ∧ frameMatches check_aa22771d1c87_30 e = .yes ∧ e.excepted = .no ∧
      found check_aa22771d1c87_30 e true = true ∧ found check_aa22771d1c87_30 e false = false :=
  support_iff check_aa22771d1c87_30 e
example : tests check_aa22771d1c87_30 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北省食盐加碘消除碘缺乏危害监督管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d24ec9de1da7
原文节选
第十三条（节选）　对经济区域和行政区域不一致的缺碘地区，应当按照盐业运销渠道供应碘盐。
主语或事项与履行记录
-/
def check_47ccbc2a936c_13 : Rule :=
  ⟨"对经济区域和行政区域不一致的缺碘地区，", .subject, "应当按照盐业运销渠道供应碘盐"⟩
theorem rule_47ccbc2a936c_13 (e : Evidence) :
    review check_47ccbc2a936c_13 e = .supports ↔ e.scope check_47ccbc2a936c_13.lead = .yes ∧
      e.subject check_47ccbc2a936c_13.lead = .yes ∧ frameMatches check_47ccbc2a936c_13 e = .yes ∧ e.excepted = .no ∧
      found check_47ccbc2a936c_13 e true = true ∧ found check_47ccbc2a936c_13 e false = false :=
  support_iff check_47ccbc2a936c_13 e
example : tests check_47ccbc2a936c_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第十一条（节选）　雄安新区规划建设应当根据国家和省确定的发展规划和功能定位，坚持以资源环境承载能力为刚性约束条件，统筹生产、生活、生态三大空间，科学确定开发边界、人口规模、用地规模和开发强度，严守生态保护红线、严格保护永久基本农田、严格控制城镇开发边界，构建蓝绿交织、和谐自然的国土空间格局。
主语或事项与履行记录
-/
def check_c3cbbfd622d8_11 : Rule :=
  ⟨"雄安新区规划建设", .subject, "应当根据国家和省确定的发展规划和功能定位，坚持以资源环境承载能力为刚性约束条件，统筹生产、生活、生态三大空间，科学确定开发边界、人口规模、用地规模和开发强度，严守生态保护红线、严格保护永久基本农田、严格控制城镇开发边界，构建蓝绿交织、和谐自然的国土空间格局"⟩
theorem rule_c3cbbfd622d8_11 (e : Evidence) :
    review check_c3cbbfd622d8_11 e = .supports ↔ e.scope check_c3cbbfd622d8_11.lead = .yes ∧
      e.subject check_c3cbbfd622d8_11.lead = .yes ∧ frameMatches check_c3cbbfd622d8_11 e = .yes ∧ e.excepted = .no ∧
      found check_c3cbbfd622d8_11 e true = true ∧ found check_c3cbbfd622d8_11 e false = false :=
  support_iff check_c3cbbfd622d8_11 e
set_option maxRecDepth 4096 in
example : tests check_c3cbbfd622d8_11 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第三十二条（节选）　雄安新区应当制定与住房制度相配套、与开发建设方式相适应的土地供应政策，完善土地出让、租赁、租让结合、混合空间出让、作价出资入股等多元化土地利用和供应模式，以及不同土地供应方式下的不动产登记模式。
主语或事项与履行记录
-/
def check_c3cbbfd622d8_32 : Rule :=
  ⟨"雄安新区", .subject, "应当制定与住房制度相配套、与开发建设方式相适应的土地供应政策，完善土地出让、租赁、租让结合、混合空间出让、作价出资入股等多元化土地利用和供应模式，以及不同土地供应方式下的不动产登记模式"⟩
theorem rule_c3cbbfd622d8_32 (e : Evidence) :
    review check_c3cbbfd622d8_32 e = .supports ↔ e.scope check_c3cbbfd622d8_32.lead = .yes ∧
      e.subject check_c3cbbfd622d8_32.lead = .yes ∧ frameMatches check_c3cbbfd622d8_32 e = .yes ∧ e.excepted = .no ∧
      found check_c3cbbfd622d8_32 e true = true ∧ found check_c3cbbfd622d8_32 e false = false :=
  support_iff check_c3cbbfd622d8_32 e
example : tests check_c3cbbfd622d8_32 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第三十九条（节选）　雄安新区应当扩大对内对外开放，鼓励国际国内各类资本参与建设，完善企业投资服务机制，促进投资贸易便利化，构建开放型经济体系。
主语或事项与履行记录
-/
def check_c3cbbfd622d8_39 : Rule :=
  ⟨"雄安新区", .subject, "应当扩大对内对外开放，鼓励国际国内各类资本参与建设，完善企业投资服务机制，促进投资贸易便利化，构建开放型经济体系"⟩
theorem rule_c3cbbfd622d8_39 (e : Evidence) :
    review check_c3cbbfd622d8_39 e = .supports ↔ e.scope check_c3cbbfd622d8_39.lead = .yes ∧
      e.subject check_c3cbbfd622d8_39.lead = .yes ∧ frameMatches check_c3cbbfd622d8_39 e = .yes ∧ e.excepted = .no ∧
      found check_c3cbbfd622d8_39 e true = true ∧ found check_c3cbbfd622d8_39 e false = false :=
  support_iff check_c3cbbfd622d8_39 e
example : tests check_c3cbbfd622d8_39 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第四十五条（节选）　雄安新区应当在中国（河北）自由贸易试验区（雄安片区）推进制度集成创新，开展首创性、差别化改革探索，积极推进雄安综合保税区建设，促进外向型优势产业发展。
主语或事项与履行记录
-/
def check_c3cbbfd622d8_45 : Rule :=
  ⟨"雄安新区", .subject, "应当在中国（河北）自由贸易试验区（雄安片区）推进制度集成创新，开展首创性、差别化改革探索，积极推进雄安综合保税区建设，促进外向型优势产业发展"⟩
theorem rule_c3cbbfd622d8_45 (e : Evidence) :
    review check_c3cbbfd622d8_45 e = .supports ↔ e.scope check_c3cbbfd622d8_45.lead = .yes ∧
      e.subject check_c3cbbfd622d8_45.lead = .yes ∧ frameMatches check_c3cbbfd622d8_45 e = .yes ∧ e.excepted = .no ∧
      found check_c3cbbfd622d8_45 e true = true ∧ found check_c3cbbfd622d8_45 e false = false :=
  support_iff check_c3cbbfd622d8_45 e
example : tests check_c3cbbfd622d8_45 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第五十五条（节选）　雄安新区应当引入优质公共服务资源，高标准配套建设公共服务设施，推进共建共享，构建多层次、全覆盖、人性化的基本公共服务网络，提升雄安新区公共服务水平。
主语或事项与履行记录
-/
def check_c3cbbfd622d8_55 : Rule :=
  ⟨"雄安新区", .subject, "应当引入优质公共服务资源，高标准配套建设公共服务设施，推进共建共享，构建多层次、全覆盖、人性化的基本公共服务网络，提升雄安新区公共服务水平"⟩
theorem rule_c3cbbfd622d8_55 (e : Evidence) :
    review check_c3cbbfd622d8_55 e = .supports ↔ e.scope check_c3cbbfd622d8_55.lead = .yes ∧
      e.subject check_c3cbbfd622d8_55.lead = .yes ∧ frameMatches check_c3cbbfd622d8_55 e = .yes ∧ e.excepted = .no ∧
      found check_c3cbbfd622d8_55 e true = true ∧ found check_c3cbbfd622d8_55 e false = false :=
  support_iff check_c3cbbfd622d8_55 e
example : tests check_c3cbbfd622d8_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第六十条（节选）　雄安新区应当创新公共文化服务模式，建设多层次公共文化服务设施，实现农村、城市社区公共文化服务资源整合和互联互通，提高基本公共文化服务标准化、均等化水平。
主语或事项与履行记录
-/
def check_c3cbbfd622d8_60 : Rule :=
  ⟨"雄安新区", .subject, "应当创新公共文化服务模式，建设多层次公共文化服务设施，实现农村、城市社区公共文化服务资源整合和互联互通，提高基本公共文化服务标准化、均等化水平"⟩
theorem rule_c3cbbfd622d8_60 (e : Evidence) :
    review check_c3cbbfd622d8_60 e = .supports ↔ e.scope check_c3cbbfd622d8_60.lead = .yes ∧
      e.subject check_c3cbbfd622d8_60.lead = .yes ∧ frameMatches check_c3cbbfd622d8_60 e = .yes ∧ e.excepted = .no ∧
      found check_c3cbbfd622d8_60 e true = true ∧ found check_c3cbbfd622d8_60 e false = false :=
  support_iff check_c3cbbfd622d8_60 e
example : tests check_c3cbbfd622d8_60 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《河北雄安新区条例》
https://flk.npc.gov.cn/detail?id=ff8081817b96962b017b9f331c891155
原文节选
第七十六条（节选）　雄安新区应当健全与法治雄安建设相适应的司法体制机制，深化司法责任制综合配套改革，营造公正高效权威的司法环境。
主语或事项与履行记录
-/
def check_c3cbbfd622d8_76 : Rule :=
  ⟨"雄安新区", .subject, "应当健全与法治雄安建设相适应的司法体制机制，深化司法责任制综合配套改革，营造公正高效权威的司法环境"⟩
theorem rule_c3cbbfd622d8_76 (e : Evidence) :
    review check_c3cbbfd622d8_76 e = .supports ↔ e.scope check_c3cbbfd622d8_76.lead = .yes ∧
      e.subject check_c3cbbfd622d8_76.lead = .yes ∧ frameMatches check_c3cbbfd622d8_76 e = .yes ∧ e.excepted = .no ∧
      found check_c3cbbfd622d8_76 e true = true ∧ found check_c3cbbfd622d8_76 e false = false :=
  support_iff check_c3cbbfd622d8_76 e
example : tests check_c3cbbfd622d8_76 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
