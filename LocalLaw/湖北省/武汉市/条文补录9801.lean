import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《武汉市历史文化风貌街区和优秀历史建筑保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128087ce44a75
原文节选
第二十七条（节选）　对承担保护改造工作的企业由政府给予鼓励政策。
办理事项与权限核对
-/
def check_a8199ea501d2_27 : Rule :=
  ⟨"对承担保护改造工作的企业", "政府", none, "给予鼓励政策", false⟩
theorem rule_a8199ea501d2_27 (e : Evidence) :
    review check_a8199ea501d2_27 e = seen check_a8199ea501d2_27 ↔
    e.scope check_a8199ea501d2_27.context = .yes ∧ e.linked = .yes ∧
    e.actor check_a8199ea501d2_27.principal = .yes ∧ e.competent check_a8199ea501d2_27.principal check_a8199ea501d2_27.act = .yes ∧
    partnerStatus check_a8199ea501d2_27 e = .yes ∧ e.recorded check_a8199ea501d2_27.act = .yes :=
  seen_iff check_a8199ea501d2_27 e
example : tests check_a8199ea501d2_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《武汉市实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181821b1afc0182236f8de42379
原文节选
第二十三条（节选）　具体标准由市人民政府另行制定。
办理事项与权限核对
-/
def check_d0d85bf6baa2_23 : Rule :=
  ⟨"具体标准", "市人民政府", none, "另行制定", false⟩
theorem rule_d0d85bf6baa2_23 (e : Evidence) :
    review check_d0d85bf6baa2_23 e = seen check_d0d85bf6baa2_23 ↔
    e.scope check_d0d85bf6baa2_23.context = .yes ∧ e.linked = .yes ∧
    e.actor check_d0d85bf6baa2_23.principal = .yes ∧ e.competent check_d0d85bf6baa2_23.principal check_d0d85bf6baa2_23.act = .yes ∧
    partnerStatus check_d0d85bf6baa2_23 e = .yes ∧ e.recorded check_d0d85bf6baa2_23.act = .yes :=
  seen_iff check_d0d85bf6baa2_23 e
example : tests check_d0d85bf6baa2_23 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《武汉市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280a4be34baa
原文节选
第四十条（节选）　对优秀志愿服务组织、志愿者以及志愿服务项目由市、区人民政府和精神文明建设指导机构给予表彰、奖励。
办理事项与权限核对
-/
def check_365b5dc7a592_40 : Rule :=
  ⟨"对优秀志愿服务组织、志愿者以及志愿服务项目", "市、区人民政府和精神文明建设指导机构", none, "给予表彰、奖励", false⟩
theorem rule_365b5dc7a592_40 (e : Evidence) :
    review check_365b5dc7a592_40 e = seen check_365b5dc7a592_40 ↔
    e.scope check_365b5dc7a592_40.context = .yes ∧ e.linked = .yes ∧
    e.actor check_365b5dc7a592_40.principal = .yes ∧ e.competent check_365b5dc7a592_40.principal check_365b5dc7a592_40.act = .yes ∧
    partnerStatus check_365b5dc7a592_40 e = .yes ∧ e.recorded check_365b5dc7a592_40.act = .yes :=
  seen_iff check_365b5dc7a592_40 e
example : tests check_365b5dc7a592_40 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第八条（节选）　在植树造林、森林管理和保护等方面成绩显著的单位或者个人，由各级人民政府给予奖励。
办理事项与权限核对
-/
def check_5119c85ef7da_8 : Rule :=
  ⟨"在植树造林、森林管理和保护等方面成绩显著的单位或者个人，", "各级人民政府", none, "给予奖励", false⟩
theorem rule_5119c85ef7da_8 (e : Evidence) :
    review check_5119c85ef7da_8 e = seen check_5119c85ef7da_8 ↔
    e.scope check_5119c85ef7da_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5119c85ef7da_8.principal = .yes ∧ e.competent check_5119c85ef7da_8.principal check_5119c85ef7da_8.act = .yes ∧
    partnerStatus check_5119c85ef7da_8 e = .yes ∧ e.recorded check_5119c85ef7da_8.act = .yes :=
  seen_iff check_5119c85ef7da_8 e
example : tests check_5119c85ef7da_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《武汉市森林资源管理办法》
https://flk.npc.gov.cn/detail?id=ff808181981cf0ec019830001feb531c
原文节选
第三十二条（节选）　铁路、公路的护路林以及长江、汉江干堤及其重要支堤的护堤护岸林木的更新采伐，由有关主管部门依法办理相关手续。
办理事项与权限核对
-/
def check_5119c85ef7da_32 : Rule :=
  ⟨"铁路、公路的护路林以及长江、汉江干堤及其重要支堤的护堤护岸林木的更新采伐，", "有关主管部门", none, "依法办理相关手续", false⟩
theorem rule_5119c85ef7da_32 (e : Evidence) :
    review check_5119c85ef7da_32 e = seen check_5119c85ef7da_32 ↔
    e.scope check_5119c85ef7da_32.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5119c85ef7da_32.principal = .yes ∧ e.competent check_5119c85ef7da_32.principal check_5119c85ef7da_32.act = .yes ∧
    partnerStatus check_5119c85ef7da_32 e = .yes ∧ e.recorded check_5119c85ef7da_32.act = .yes :=
  seen_iff check_5119c85ef7da_32 e
example : tests check_5119c85ef7da_32 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《武汉市水土保持条例》
https://flk.npc.gov.cn/detail?id=ff808181821b26290182237298e623c8
原文节选
第十八条（节选）　因自然因素造成水土流失的，由所在区人民政府按照市人民政府批准的水土保持规划制定年度水土流失治理计划，组织有关部门和单位进行治理。
办理事项与权限核对
-/
def check_e86d94a9dbed_18 : Rule :=
  ⟨"因自然因素造成水土流失的，", "所在区人民政府", none, "按照市人民政府批准的水土保持规划制定年度水土流失治理计划，组织有关部门和单位进行治理", false⟩
theorem rule_e86d94a9dbed_18 (e : Evidence) :
    review check_e86d94a9dbed_18 e = seen check_e86d94a9dbed_18 ↔
    e.scope check_e86d94a9dbed_18.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e86d94a9dbed_18.principal = .yes ∧ e.competent check_e86d94a9dbed_18.principal check_e86d94a9dbed_18.act = .yes ∧
    partnerStatus check_e86d94a9dbed_18 e = .yes ∧ e.recorded check_e86d94a9dbed_18.act = .yes :=
  seen_iff check_e86d94a9dbed_18 e
example : tests check_e86d94a9dbed_18 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《武汉市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ab8f8b3204d61
原文节选
第六十四条（节选）　占用业主共有的道路或者其他场地用于停放汽车的车位，属于全体业主共有，其设置、分配、管理、收费等事项由业主共同决定。
办理事项与权限核对
-/
def check_e20e554c4e88_64 : Rule :=
  ⟨"占用业主共有的道路或者其他场地用于停放汽车的车位，属于全体业主共有，其设置、分配、管理、收费等事项", "业主", none, "共同决定", false⟩
theorem rule_e20e554c4e88_64 (e : Evidence) :
    review check_e20e554c4e88_64 e = seen check_e20e554c4e88_64 ↔
    e.scope check_e20e554c4e88_64.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e20e554c4e88_64.principal = .yes ∧ e.competent check_e20e554c4e88_64.principal check_e20e554c4e88_64.act = .yes ∧
    partnerStatus check_e20e554c4e88_64 e = .yes ∧ e.recorded check_e20e554c4e88_64.act = .yes :=
  seen_iff check_e20e554c4e88_64 e
example : tests check_e20e554c4e88_64 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《武汉市精神卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286fed922e0c
原文节选
第十四条（节选）　单位和个人在精神卫生工作中作出显著成绩的，由市、区人民政府予以表彰。
办理事项与权限核对
-/
def check_61745e5b11f8_14 : Rule :=
  ⟨"单位和个人在精神卫生工作中作出显著成绩的，", "市、区人民政府", none, "予以表彰", false⟩
theorem rule_61745e5b11f8_14 (e : Evidence) :
    review check_61745e5b11f8_14 e = seen check_61745e5b11f8_14 ↔
    e.scope check_61745e5b11f8_14.context = .yes ∧ e.linked = .yes ∧
    e.actor check_61745e5b11f8_14.principal = .yes ∧ e.competent check_61745e5b11f8_14.principal check_61745e5b11f8_14.act = .yes ∧
    partnerStatus check_61745e5b11f8_14 e = .yes ∧ e.recorded check_61745e5b11f8_14.act = .yes :=
  seen_iff check_61745e5b11f8_14 e
example : tests check_61745e5b11f8_14 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
