import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《丹东市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818192289516019269dd99a44c16
原文节选
第三十八条（节选）　常务委员会会议审议地方性法规案，应当安排充足的时间，
同一记录办理事项核对
-/
def check_ceb1fe453721_38 : Rule :=
  ⟨"常务委员会会议审议地方性法规案，应当", false, .actArrange, "充足的时间"⟩
theorem rule_ceb1fe453721_38 (e : Evidence) :
    review check_ceb1fe453721_38 e = .matched ↔ backed check_ceb1fe453721_38 e :=
  matched_iff check_ceb1fe453721_38 e
example : tests check_ceb1fe453721_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《丹东市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819e20aae5019e39049da04399
原文节选
第二十八条（节选）　列入会议议程的议案，提案人和有关市人民代表大会专门委员会、有关市人民代表大会常务委员会工作机构应当提供有关资料。
同一记录办理事项核对
-/
def check_62d3c5eccecc_28 : Rule :=
  ⟨"列入会议议程的议案，提案人和有关市人民代表大会专门委员会、有关市人民代表大会常务委员会工作机构应当", false, .actSupply, "有关资料"⟩
theorem rule_62d3c5eccecc_28 (e : Evidence) :
    review check_62d3c5eccecc_28 e = .matched ↔ backed check_62d3c5eccecc_28 e :=
  matched_iff check_62d3c5eccecc_28 e
example : tests check_62d3c5eccecc_28 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第十六条（节选）　城市、镇总体规划的组织编制机关应当组织有关部门和专家对经批准实施的规划每五年进行一次评估，
同一记录办理事项核对
-/
def check_afed4ad3c930_16 : Rule :=
  ⟨"城市、镇总体规划的组织编制机关应当", false, .actOrganize, "有关部门和专家对经批准实施的规划每五年进行一次评估"⟩
theorem rule_afed4ad3c930_16 (e : Evidence) :
    review check_afed4ad3c930_16 e = .matched ↔ backed check_afed4ad3c930_16 e :=
  matched_iff check_afed4ad3c930_16 e
example : tests check_afed4ad3c930_16 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《丹东市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff80818182257d32018261f775a92e79
原文节选
第三十八条（节选）　滨水建筑应当设立建筑高度控制区，
同一记录办理事项核对
-/
def check_afed4ad3c930_38 : Rule :=
  ⟨"滨水建筑应当", false, .actCreate, "建筑高度控制区"⟩
theorem rule_afed4ad3c930_38 (e : Evidence) :
    review check_afed4ad3c930_38 e = .matched ↔ backed check_afed4ad3c930_38 e :=
  matched_iff check_afed4ad3c930_38 e
example : tests check_afed4ad3c930_38 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《丹东市城市供热条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd016882e5b7e1181e
原文节选
第三十九条（节选）　供热行政主管部门、热源单位和供热单位应当制定供热突发事件应急预案，
同一记录办理事项核对
-/
def check_428261599381_39 : Rule :=
  ⟨"供热行政主管部门、热源单位和供热单位应当", false, .actMake, "供热突发事件应急预案"⟩
theorem rule_428261599381_39 (e : Evidence) :
    review check_428261599381_39 e = .matched ↔ backed check_428261599381_39 e :=
  matched_iff check_428261599381_39 e
example : tests check_428261599381_39 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
