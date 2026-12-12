import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《宜春市四方井水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019556d0c3c7394f
原文节选
第十九条（节选）　市人民政府应当编制四方井水库饮用水水源突发事件应急预案，
同一记录办理事项核对
-/
def check_8c1344660cc4_19 : Rule :=
  ⟨"市人民政府应当", false, .actPrepare, "四方井水库饮用水水源突发事件应急预案"⟩
theorem rule_8c1344660cc4_19 (e : Evidence) :
    review check_8c1344660cc4_19 e = .matched ↔ backed check_8c1344660cc4_19 e :=
  matched_iff check_8c1344660cc4_19 e
example : tests check_8c1344660cc4_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《宜春市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ced671aa37586
原文节选
第六条（节选）　城市市容和环境卫生主管部门应当建立投诉举报的处理和反馈制度。
同一记录办理事项核对
-/
def check_55eb2ab81a46_6 : Rule :=
  ⟨"城市市容和环境卫生主管部门应当", false, .actBuild, "投诉举报的处理和反馈制度"⟩
theorem rule_55eb2ab81a46_6 (e : Evidence) :
    review check_55eb2ab81a46_6 e = .matched ↔ backed check_55eb2ab81a46_6 e :=
  matched_iff check_55eb2ab81a46_6 e
example : tests check_55eb2ab81a46_6 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
