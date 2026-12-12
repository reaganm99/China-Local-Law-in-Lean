import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《怀化市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0b207feb34ec3
原文节选
第二十七条（节选）　在道路上运输煤炭、垃圾、砂石、水泥、灰浆等散装、流体物料的车辆，应当采取密闭、覆盖、清洗、包扎等措施，
同一记录办理事项核对
-/
def check_4aadcdb051c4_27 : Rule :=
  ⟨"在道路上运输煤炭、垃圾、砂石、水泥、灰浆等散装、流体物料的车辆，应当", false, .actTake, "密闭、覆盖、清洗、包扎等措施"⟩
theorem rule_4aadcdb051c4_27 (e : Evidence) :
    review check_4aadcdb051c4_27 e = .matched ↔ backed check_4aadcdb051c4_27 e :=
  matched_iff check_4aadcdb051c4_27 e
example : tests check_4aadcdb051c4_27 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
