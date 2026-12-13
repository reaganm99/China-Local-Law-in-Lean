import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《河南省实施《中华人民共和国水土保持法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817a332fe2017a37ebeb9806c5
原文节选
第三十一条（节选）　生产建设单位按照批准的水土保持方案，在生产建设经营活动中需要临时占用土地的，对地表土应当采取覆盖、隔离等保护措施，
同一记录办理事项核对
-/
def check_2b68b592b27e_31 : Rule :=
  ⟨"生产建设单位按照批准的水土保持方案，在生产建设经营活动中需要临时占用土地的，对地表土应当", false, .actTake, "覆盖、隔离等保护措施"⟩
theorem rule_2b68b592b27e_31 (e : Evidence) :
    review check_2b68b592b27e_31 e = .matched ↔ backed check_2b68b592b27e_31 e :=
  matched_iff check_2b68b592b27e_31 e
example : tests check_2b68b592b27e_31 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
