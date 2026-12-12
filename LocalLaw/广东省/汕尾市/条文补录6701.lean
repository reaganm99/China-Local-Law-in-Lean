import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《汕尾市乡村振兴示范带条例》
https://flk.npc.gov.cn/detail?id=ff8081818d1708e0018d5e60b0a00e28
原文节选
第二十五条（节选）　乡村振兴示范带治理应当建立健全现代乡村治理体制，
同一记录办理事项核对
-/
def check_39234059e347_25 : Rule :=
  ⟨"乡村振兴示范带治理应当", false, .actBuildAndImprove, "现代乡村治理体制"⟩
theorem rule_39234059e347_25 (e : Evidence) :
    review check_39234059e347_25 e = .matched ↔ backed check_39234059e347_25 e :=
  matched_iff check_39234059e347_25 e
example : tests check_39234059e347_25 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第三十四条（节选）　对因采矿或者取土而破坏的耕地、林地，或者已经停用的矿山，有关单位和个人应当制定生态恢复计划，
同一记录办理事项核对
-/
def check_6f3808e8ec6e_34 : Rule :=
  ⟨"对因采矿或者取土而破坏的耕地、林地，或者已经停用的矿山，有关单位和个人应当", false, .actMake, "生态恢复计划"⟩
theorem rule_6f3808e8ec6e_34 (e : Evidence) :
    review check_6f3808e8ec6e_34 e = .matched ↔ backed check_6f3808e8ec6e_34 e :=
  matched_iff check_6f3808e8ec6e_34 e
example : tests check_6f3808e8ec6e_34 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《汕尾市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a20b454d4a679a
原文节选
第三十五条（节选）　从事易产生扬尘污染的石材、木料加工等活动，应当设置封闭车间，
同一记录办理事项核对
-/
def check_6f3808e8ec6e_35 : Rule :=
  ⟨"从事易产生扬尘污染的石材、木料加工等活动，应当", false, .actSetUp, "封闭车间"⟩
theorem rule_6f3808e8ec6e_35 (e : Evidence) :
    review check_6f3808e8ec6e_35 e = .matched ↔ backed check_6f3808e8ec6e_35 e :=
  matched_iff check_6f3808e8ec6e_35 e
example : tests check_6f3808e8ec6e_35 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《汕尾市文化旅游发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ce6c8f5a2371b
原文节选
第三十七条（节选）　市、县级人民政府应当制定政策措施，
同一记录办理事项核对
-/
def check_fb670b6773b9_37 : Rule :=
  ⟨"市、县级人民政府应当", false, .actMake, "政策措施"⟩
theorem rule_fb670b6773b9_37 (e : Evidence) :
    review check_fb670b6773b9_37 e = .matched ↔ backed check_fb670b6773b9_37 e :=
  matched_iff check_fb670b6773b9_37 e
example : tests check_fb670b6773b9_37 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《汕尾市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a20b3fd31d628b
原文节选
第三十八条（节选）　饮用水水源保护区分一级保护区、二级保护区，在饮用水水源保护区外围可以划定一定的区域作为准保护区。
同一记录可选事项核对
-/
def check_bf13a5c89a4c_38 : Rule :=
  ⟨"饮用水水源保护区分一级保护区、二级保护区，在饮用水水源保护区外围可以", true, .actDemarcate, "一定的区域作为准保护区"⟩
theorem rule_bf13a5c89a4c_38 (e : Evidence) :
    review check_bf13a5c89a4c_38 e = .matched ↔ backed check_bf13a5c89a4c_38 e :=
  matched_iff check_bf13a5c89a4c_38 e
example : tests check_bf13a5c89a4c_38 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
