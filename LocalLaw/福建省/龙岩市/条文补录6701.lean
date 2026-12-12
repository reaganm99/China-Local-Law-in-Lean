import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《龙岩市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196675a0431083c
原文节选
第三十五条（节选）　有关专门委员会审议法规案或者常务委员会有关工作机构审查法规案时，应当开展调查研究和论证工作，
同一记录办理事项核对
-/
def check_b974e8d83f89_35 : Rule :=
  ⟨"有关专门委员会审议法规案或者常务委员会有关工作机构审查法规案时，应当", false, .actCarryOut, "调查研究和论证工作"⟩
theorem rule_b974e8d83f89_35 (e : Evidence) :
    review check_b974e8d83f89_35 e = .matched ↔ backed check_b974e8d83f89_35 e :=
  matched_iff check_b974e8d83f89_35 e
example : tests check_b974e8d83f89_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《龙岩市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a19b7cbb410bcc
原文节选
第三十六条（节选）　畜禽养殖场、养殖小区、养殖户应当设置污染物处理设施，
同一记录办理事项核对
-/
def check_3599a8bb4526_36 : Rule :=
  ⟨"畜禽养殖场、养殖小区、养殖户应当", false, .actSetUp, "污染物处理设施"⟩
theorem rule_3599a8bb4526_36 (e : Evidence) :
    review check_3599a8bb4526_36 e = .matched ↔ backed check_3599a8bb4526_36 e :=
  matched_iff check_3599a8bb4526_36 e
example : tests check_3599a8bb4526_36 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《龙岩市实施林长制条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a060e64960ccb
原文节选
第二十四条（节选）　被约谈对象应当落实约谈提出的整改要求和整改措施。
同一记录办理事项核对
-/
def check_76674ea6bbe2_24 : Rule :=
  ⟨"被约谈对象应当", false, .actImplement, "约谈提出的整改要求和整改措施"⟩
theorem rule_76674ea6bbe2_24 (e : Evidence) :
    review check_76674ea6bbe2_24 e = .matched ↔ backed check_76674ea6bbe2_24 e :=
  matched_iff check_76674ea6bbe2_24 e
example : tests check_76674ea6bbe2_24 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .matched] := by rfl

/- 《龙岩市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a19b7af4e40aff
原文节选
第二十七条（节选）　生态环境主管部门及其派出机构可以组织相关主管部门对综合性的扬尘污染防治实施联合执法检查，
同一记录可选事项核对
-/
def check_87d2ab12bcb9_27 : Rule :=
  ⟨"生态环境主管部门及其派出机构可以", true, .actOrganize, "相关主管部门对综合性的扬尘污染防治实施联合执法检查"⟩
theorem rule_87d2ab12bcb9_27 (e : Evidence) :
    review check_87d2ab12bcb9_27 e = .matched ↔ backed check_87d2ab12bcb9_27 e :=
  matched_iff check_87d2ab12bcb9_27 e
example : tests check_87d2ab12bcb9_27 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《龙岩市海绵城市条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b425562295fc9
原文节选
第四条（节选）　海绵城市建设应当遵循生态为本、自然循环，
同一记录办理事项核对
-/
def check_3b8c7ecd69cf_4 : Rule :=
  ⟨"海绵城市建设应当", false, .actFollow, "生态为本、自然循环"⟩
theorem rule_3b8c7ecd69cf_4 (e : Evidence) :
    review check_3b8c7ecd69cf_4 e = .matched ↔ backed check_3b8c7ecd69cf_4 e :=
  matched_iff check_3b8c7ecd69cf_4 e
example : tests check_3b8c7ecd69cf_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《龙岩市长汀历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401757278f3954077
原文节选
第三十条（节选）　县人民政府应当建立历史城区保护补偿制度，
同一记录办理事项核对
-/
def check_2a2e8e301f15_30 : Rule :=
  ⟨"县人民政府应当", false, .actBuild, "历史城区保护补偿制度"⟩
theorem rule_2a2e8e301f15_30 (e : Evidence) :
    review check_2a2e8e301f15_30 e = .matched ↔ backed check_2a2e8e301f15_30 e :=
  matched_iff check_2a2e8e301f15_30 e
example : tests check_2a2e8e301f15_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《龙岩市长汀水土流失区生态文明建设促进条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174250103387176
原文节选
第十一条（节选）　水土流失区的生态保护应当遵循谁开发谁保护、谁造成水土流失谁治理、谁影响水土保持功能谁补偿、谁承包治理谁受益的规定。
同一记录办理事项核对
-/
def check_02ca895d971c_11 : Rule :=
  ⟨"水土流失区的生态保护应当", false, .actFollow, "谁开发谁保护、谁造成水土流失谁治理、谁影响水土保持功能谁补偿、谁承包治理谁受益的规定"⟩
theorem rule_02ca895d971c_11 (e : Evidence) :
    review check_02ca895d971c_11 e = .matched ↔ backed check_02ca895d971c_11 e :=
  matched_iff check_02ca895d971c_11 e
example : tests check_02ca895d971c_11 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
