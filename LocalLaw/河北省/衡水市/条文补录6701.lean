import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《衡水市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda62f7b160c3
原文节选
第八条（节选）　市容和环境卫生行政主管部门应当建立信息化管理、协作配合、执法巡查、投诉举报受理等制度，
同一记录办理事项核对
-/
def check_9967c2792ecc_8 : Rule :=
  ⟨"市容和环境卫生行政主管部门应当", false, .actBuild, "信息化管理、协作配合、执法巡查、投诉举报受理等制度"⟩
theorem rule_9967c2792ecc_8 (e : Evidence) :
    review check_9967c2792ecc_8 e = .matched ↔ backed check_9967c2792ecc_8 e :=
  matched_iff check_9967c2792ecc_8 e
example : tests check_9967c2792ecc_8 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《衡水市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019761da998e105c
原文节选
第三条（节选）　海绵城市建设管理应当遵循生态优先、自然循环，
同一记录办理事项核对
-/
def check_a9f786702985_3 : Rule :=
  ⟨"海绵城市建设管理应当", false, .actFollow, "生态优先、自然循环"⟩
theorem rule_a9f786702985_3 (e : Evidence) :
    review check_a9f786702985_3 e = .matched ↔ backed check_a9f786702985_3 e :=
  matched_iff check_a9f786702985_3 e
example : tests check_a9f786702985_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《衡水市生态环境教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172d9ff9efc100f
原文节选
第十二条（节选）　人力资源和社会保障主管部门在组织职业技能培训时应当设置生态环境教育内容。
同一记录办理事项核对
-/
def check_64c2593cbcf4_12 : Rule :=
  ⟨"人力资源和社会保障主管部门在组织职业技能培训时应当", false, .actSetUp, "生态环境教育内容"⟩
theorem rule_64c2593cbcf4_12 (e : Evidence) :
    review check_64c2593cbcf4_12 e = .matched ↔ backed check_64c2593cbcf4_12 e :=
  matched_iff check_64c2593cbcf4_12 e
example : tests check_64c2593cbcf4_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
