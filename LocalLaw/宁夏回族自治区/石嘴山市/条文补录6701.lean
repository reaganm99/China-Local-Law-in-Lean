import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《石嘴山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a037f98abf3059
原文节选
第二十六条（节选）　所有人或者管理者应当建立日常巡查制度，
同一记录办理事项核对
-/
def check_049b5ff1637b_26 : Rule :=
  ⟨"所有人或者管理者应当", false, .actBuild, "日常巡查制度"⟩
theorem rule_049b5ff1637b_26 (e : Evidence) :
    review check_049b5ff1637b_26 e = .matched ↔ backed check_049b5ff1637b_26 e :=
  matched_iff check_049b5ff1637b_26 e
example : tests check_049b5ff1637b_26 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石嘴山市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a036de4f85256b
原文节选
第七条（节选）　县（区）人民政府民政、城市管理等部门应当完善文明祭祀活动的安全卫生等服务和保障，
同一记录办理事项核对
-/
def check_c60ebdb02dd1_7 : Rule :=
  ⟨"县（区）人民政府民政、城市管理等部门应当", false, .actImprove, "文明祭祀活动的安全卫生等服务和保障"⟩
theorem rule_c60ebdb02dd1_7 (e : Evidence) :
    review check_c60ebdb02dd1_7 e = .matched ↔ backed check_c60ebdb02dd1_7 e :=
  matched_iff check_c60ebdb02dd1_7 e
example : tests check_c60ebdb02dd1_7 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石嘴山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817c635ffe017c6e90508f4827
原文节选
第五十条（节选）　物业买受人应当遵守国家有关专项维修资金制度，
同一记录办理事项核对
-/
def check_e18d872fbe8c_50 : Rule :=
  ⟨"物业买受人应当", false, .actObserve, "国家有关专项维修资金制度"⟩
theorem rule_e18d872fbe8c_50 (e : Evidence) :
    review check_e18d872fbe8c_50 e = .matched ↔ backed check_e18d872fbe8c_50 e :=
  matched_iff check_e18d872fbe8c_50 e
example : tests check_e18d872fbe8c_50 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《石嘴山市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a037f8f138268e
原文节选
第三条（节选）　饮用水水源保护应当遵循科学规划、统筹兼顾，
同一记录办理事项核对
-/
def check_ee218804171f_3 : Rule :=
  ⟨"饮用水水源保护应当", false, .actFollow, "科学规划、统筹兼顾"⟩
theorem rule_ee218804171f_3 (e : Evidence) :
    review check_ee218804171f_3 e = .matched ↔ backed check_ee218804171f_3 e :=
  matched_iff check_ee218804171f_3 e
example : tests check_ee218804171f_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
