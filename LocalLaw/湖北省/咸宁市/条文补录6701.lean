import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《咸宁市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941be43fd97081
原文节选
第六十七条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_e2c60e2ae236_67 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_e2c60e2ae236_67 (e : Evidence) :
    review check_e2c60e2ae236_67 e = .matched ↔ backed check_e2c60e2ae236_67 e :=
  matched_iff check_e2c60e2ae236_67 e
example : tests check_e2c60e2ae236_67 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《咸宁市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04745dd4931ea
原文节选
第三十二条（节选）　市、县（市、区）环境卫生等主管部门应当组织对农村生活垃圾进行清扫、收集、运输、处置，
同一记录办理事项核对
-/
def check_1e8ce9ade0f5_32 : Rule :=
  ⟨"市、县（市、区）环境卫生等主管部门应当", false, .actOrganize, "对农村生活垃圾进行清扫、收集、运输、处置"⟩
theorem rule_1e8ce9ade0f5_32 (e : Evidence) :
    review check_1e8ce9ade0f5_32 e = .matched ↔ backed check_1e8ce9ade0f5_32 e :=
  matched_iff check_1e8ce9ade0f5_32 e
example : tests check_1e8ce9ade0f5_32 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第四条（节选）　古民居保护应当遵循保护为主、抢救优先、合理利用、政府主导、社会参与的原则。
同一记录办理事项核对
-/
def check_d2cb3a6c9dc7_4 : Rule :=
  ⟨"古民居保护应当", false, .actFollow, "保护为主、抢救优先、合理利用、政府主导、社会参与的原则"⟩
theorem rule_d2cb3a6c9dc7_4 (e : Evidence) :
    review check_d2cb3a6c9dc7_4 e = .matched ↔ backed check_d2cb3a6c9dc7_4 e :=
  matched_iff check_d2cb3a6c9dc7_4 e
example : tests check_d2cb3a6c9dc7_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第十二条（节选）　县（市、区）人民政府文物行政主管部门应当开展古民居的调查，
同一记录办理事项核对
-/
def check_d2cb3a6c9dc7_12 : Rule :=
  ⟨"县（市、区）人民政府文物行政主管部门应当", false, .actCarryOut, "古民居的调查"⟩
theorem rule_d2cb3a6c9dc7_12 (e : Evidence) :
    review check_d2cb3a6c9dc7_12 e = .matched ↔ backed check_d2cb3a6c9dc7_12 e :=
  matched_iff check_d2cb3a6c9dc7_12 e
example : tests check_d2cb3a6c9dc7_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第十九条（节选）　县（市、区）人民政府文物行政主管部门对预先保护对象应当组织调查，
同一记录办理事项核对
-/
def check_d2cb3a6c9dc7_19 : Rule :=
  ⟨"县（市、区）人民政府文物行政主管部门对预先保护对象应当", false, .actOrganize, "调查"⟩
theorem rule_d2cb3a6c9dc7_19 (e : Evidence) :
    review check_d2cb3a6c9dc7_19 e = .matched ↔ backed check_d2cb3a6c9dc7_19 e :=
  matched_iff check_d2cb3a6c9dc7_19 e
example : tests check_d2cb3a6c9dc7_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《咸宁市古民居保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128178d69581e
原文节选
第二十三条（节选）　古民居应当实施原址保护，
同一记录办理事项核对
-/
def check_d2cb3a6c9dc7_23 : Rule :=
  ⟨"古民居应当", false, .actApply, "原址保护"⟩
theorem rule_d2cb3a6c9dc7_23 (e : Evidence) :
    review check_d2cb3a6c9dc7_23 e = .matched ↔ backed check_d2cb3a6c9dc7_23 e :=
  matched_iff check_d2cb3a6c9dc7_23 e
example : tests check_d2cb3a6c9dc7_23 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《咸宁市城区山体保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d4016874c3116915ed
原文节选
第二十四条（节选）　山体保护单位应当配备巡查人员，
同一记录办理事项核对
-/
def check_a8a6ce332521_24 : Rule :=
  ⟨"山体保护单位应当", false, .actEquip, "巡查人员"⟩
theorem rule_a8a6ce332521_24 (e : Evidence) :
    review check_a8a6ce332521_24 e = .matched ↔ backed check_a8a6ce332521_24 e :=
  matched_iff check_a8a6ce332521_24 e
example : tests check_a8a6ce332521_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第三条（节选）　文明行为促进工作应当遵循党委领导、政府实施、社会协同、公众参与的原则，
同一记录办理事项核对
-/
def check_fadb820f5d6d_3 : Rule :=
  ⟨"文明行为促进工作应当", false, .actFollow, "党委领导、政府实施、社会协同、公众参与的原则"⟩
theorem rule_fadb820f5d6d_3 (e : Evidence) :
    review check_fadb820f5d6d_3 e = .matched ↔ backed check_fadb820f5d6d_3 e :=
  matched_iff check_fadb820f5d6d_3 e
example : tests check_fadb820f5d6d_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《咸宁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181809e22720180a7f9f8d449e5
原文节选
第二十条（节选）　禁止吸烟场所的管理者、经营者应当开展吸烟危害健康的宣传，
同一记录办理事项核对
-/
def check_fadb820f5d6d_20 : Rule :=
  ⟨"禁止吸烟场所的管理者、经营者应当", false, .actCarryOut, "吸烟危害健康的宣传"⟩
theorem rule_fadb820f5d6d_20 (e : Evidence) :
    review check_fadb820f5d6d_20 e = .matched ↔ backed check_fadb820f5d6d_20 e :=
  matched_iff check_fadb820f5d6d_20 e
example : tests check_fadb820f5d6d_20 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《咸宁市西凉湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cae41deb62444
原文节选
第三条（节选）　西凉湖保护应当遵循生态优先、绿色发展、科学规划、系统治理、公众参与的原则，
同一记录办理事项核对
-/
def check_d9d13e4a2565_3 : Rule :=
  ⟨"西凉湖保护应当", false, .actFollow, "生态优先、绿色发展、科学规划、系统治理、公众参与的原则"⟩
theorem rule_d9d13e4a2565_3 (e : Evidence) :
    review check_d9d13e4a2565_3 e = .matched ↔ backed check_d9d13e4a2565_3 e :=
  matched_iff check_d9d13e4a2565_3 e
example : tests check_d9d13e4a2565_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
