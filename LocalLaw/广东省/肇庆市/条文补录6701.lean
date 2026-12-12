import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《肇庆市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dd839b292543f
原文节选
第三条（节选）　历史文化名城保护应当遵循保护优先、科学规划、分类管理、合理利用、公众参与的原则，
同一记录办理事项核对
-/
def check_89a2459f3a48_3 : Rule :=
  ⟨"历史文化名城保护应当", false, .actFollow, "保护优先、科学规划、分类管理、合理利用、公众参与的原则"⟩
theorem rule_89a2459f3a48_3 (e : Evidence) :
    review check_89a2459f3a48_3 e = .matched ↔ backed check_89a2459f3a48_3 e :=
  matched_iff check_89a2459f3a48_3 e
example : tests check_89a2459f3a48_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《肇庆市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a20687a1d77a42
原文节选
第二十四条（节选）　出口应当设置车辆专用冲洗设施，
同一记录办理事项核对
-/
def check_7915c59f7f4d_24 : Rule :=
  ⟨"出口应当", false, .actSetUp, "车辆专用冲洗设施"⟩
theorem rule_7915c59f7f4d_24 (e : Evidence) :
    review check_7915c59f7f4d_24 e = .matched ↔ backed check_7915c59f7f4d_24 e :=
  matched_iff check_7915c59f7f4d_24 e
example : tests check_7915c59f7f4d_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《肇庆市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741e87234e6bc1
原文节选
第二十二条（节选）　学校、幼儿园等教育机构应当制定校园文明行为规范，
同一记录办理事项核对
-/
def check_72aa8655c830_22 : Rule :=
  ⟨"学校、幼儿园等教育机构应当", false, .actMake, "校园文明行为规范"⟩
theorem rule_72aa8655c830_22 (e : Evidence) :
    review check_72aa8655c830_22 e = .matched ↔ backed check_72aa8655c830_22 e :=
  matched_iff check_72aa8655c830_22 e
example : tests check_72aa8655c830_22 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《肇庆市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a75fcc6447af6
原文节选
第三十一条（节选）　市、县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处应当建立健全有效途径，
同一记录办理事项核对
-/
def check_05738ec084b0_31 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门、乡镇人民政府、街道办事处应当", false, .actBuildAndImprove, "有效途径"⟩
theorem rule_05738ec084b0_31 (e : Evidence) :
    review check_05738ec084b0_31 e = .matched ↔ backed check_05738ec084b0_31 e :=
  matched_iff check_05738ec084b0_31 e
example : tests check_05738ec084b0_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《肇庆市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed376773c7323
原文节选
第五条（节选）　村民委员会、居民委员会应当配合做好安全用气宣传、日常巡查等工作，
同一记录办理事项核对
-/
def check_bffdb70d1a41_5 : Rule :=
  ⟨"村民委员会、居民委员会应当", false, .actAssist, "做好安全用气宣传、日常巡查等工作"⟩
theorem rule_bffdb70d1a41_5 (e : Evidence) :
    review check_bffdb70d1a41_5 e = .matched ↔ backed check_bffdb70d1a41_5 e :=
  matched_iff check_bffdb70d1a41_5 e
example : tests check_bffdb70d1a41_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
