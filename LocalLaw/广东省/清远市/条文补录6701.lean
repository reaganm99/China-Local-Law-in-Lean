import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第十九条（节选）　同一物业管理区域，可以采取以楼（幢）等为单位的方式推举一名以上候选人。
同一记录可选事项核对
-/
def check_5f4a28452e50_19 : Rule :=
  ⟨"同一物业管理区域，可以", true, .actTake, "以楼（幢）等为单位的方式推举一名以上候选人"⟩
theorem rule_5f4a28452e50_19 (e : Evidence) :
    review check_5f4a28452e50_19 e = .matched ↔ backed check_5f4a28452e50_19 e :=
  matched_iff check_5f4a28452e50_19 e
example : tests check_5f4a28452e50_19 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《清远市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855662370c6b86
原文节选
第四十六条（节选）　业主或者物业使用人在物业管理活动中应当遵守法律法规、管理规约、公序良俗以及当地习惯。
同一记录办理事项核对
-/
def check_5f4a28452e50_46 : Rule :=
  ⟨"业主或者物业使用人在物业管理活动中应当", false, .actObserve, "法律法规、管理规约、公序良俗以及当地习惯"⟩
theorem rule_5f4a28452e50_46 (e : Evidence) :
    review check_5f4a28452e50_46 e = .matched ↔ backed check_5f4a28452e50_46 e :=
  matched_iff check_5f4a28452e50_46 e
example : tests check_5f4a28452e50_46 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《清远市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175f4153a451afa
原文节选
第十八条（节选）　广播、电视、报刊和新媒体等大众传播媒介应当开展文明行为宣传工作，
同一记录办理事项核对
-/
def check_d5f9d5512713_18 : Rule :=
  ⟨"广播、电视、报刊和新媒体等大众传播媒介应当", false, .actCarryOut, "文明行为宣传工作"⟩
theorem rule_d5f9d5512713_18 (e : Evidence) :
    review check_d5f9d5512713_18 e = .matched ↔ backed check_d5f9d5512713_18 e :=
  matched_iff check_d5f9d5512713_18 e
example : tests check_d5f9d5512713_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《清远市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740af5a89a5331
原文节选
第二十二条（节选）　依法利用宅基地建造住房及其附属设施的，可以申请宅基地使用权及房屋所有权登记。
同一记录可选事项核对
-/
def check_410b59294965_22 : Rule :=
  ⟨"依法利用宅基地建造住房及其附属设施的，可以", true, .actApplyFor, "宅基地使用权及房屋所有权登记"⟩
theorem rule_410b59294965_22 (e : Evidence) :
    review check_410b59294965_22 e = .matched ↔ backed check_410b59294965_22 e :=
  matched_iff check_410b59294965_22 e
example : tests check_410b59294965_22 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《清远市饮用水源水质保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be01b560d3210
原文节选
第十五条（节选）　分散式饮用水源应当划定饮用水源地保护范围。
同一记录办理事项核对
-/
def check_7cddae4f5473_15 : Rule :=
  ⟨"分散式饮用水源应当", false, .actDemarcate, "饮用水源地保护范围"⟩
theorem rule_7cddae4f5473_15 (e : Evidence) :
    review check_7cddae4f5473_15 e = .matched ↔ backed check_7cddae4f5473_15 e :=
  matched_iff check_7cddae4f5473_15 e
example : tests check_7cddae4f5473_15 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
