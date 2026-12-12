import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《三亚市历史文化名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff808181799df4000179b256fbbe23a4
原文节选
第十九条（节选）　崖州区人民政府应当编制历史建筑保护名录和历史建筑档案，
同一记录办理事项核对
-/
def check_f3a2a7d50f39_19 : Rule :=
  ⟨"崖州区人民政府应当", false, .actPrepare, "历史建筑保护名录和历史建筑档案"⟩
theorem rule_f3a2a7d50f39_19 (e : Evidence) :
    review check_f3a2a7d50f39_19 e = .matched ↔ backed check_f3a2a7d50f39_19 e :=
  matched_iff check_f3a2a7d50f39_19 e
example : tests check_f3a2a7d50f39_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《三亚市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e965f2a304ac3
原文节选
第三条（节选）　停车场的规划、建设、使用和管理应当遵循科学规划、分类施策，
同一记录办理事项核对
-/
def check_1c2267857186_3 : Rule :=
  ⟨"停车场的规划、建设、使用和管理应当", false, .actFollow, "科学规划、分类施策"⟩
theorem rule_1c2267857186_3 (e : Evidence) :
    review check_1c2267857186_3 e = .matched ↔ backed check_1c2267857186_3 e :=
  matched_iff check_1c2267857186_3 e
example : tests check_1c2267857186_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《三亚市爱国卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818b1e77eb018b239ef64d0e10
原文节选
第二十一条（节选）　本市禁止露天焚烧秸秆，市人民政府应当制定本行政区域内秸秆禁燃与综合利用方面的管理办法。
同一记录办理事项核对
-/
def check_d457c7ee24ad_21 : Rule :=
  ⟨"本市禁止露天焚烧秸秆，市人民政府应当", false, .actMake, "本行政区域内秸秆禁燃与综合利用方面的管理办法"⟩
theorem rule_d457c7ee24ad_21 (e : Evidence) :
    review check_d457c7ee24ad_21 e = .matched ↔ backed check_d457c7ee24ad_21 e :=
  matched_iff check_d457c7ee24ad_21 e
example : tests check_d457c7ee24ad_21 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
