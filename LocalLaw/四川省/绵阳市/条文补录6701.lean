import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《绵阳市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04268aaea535b
原文节选
第十九条（节选）　对供水人口在一百人以上的分散式饮用水水源保护区域，县（市、区）人民政府应当设立保护标志，
同一记录办理事项核对
-/
def check_6b618fdf92f3_19 : Rule :=
  ⟨"对供水人口在一百人以上的分散式饮用水水源保护区域，县（市、区）人民政府应当", false, .actCreate, "保护标志"⟩
theorem rule_6b618fdf92f3_19 (e : Evidence) :
    review check_6b618fdf92f3_19 e = .matched ↔ backed check_6b618fdf92f3_19 e :=
  matched_iff check_6b618fdf92f3_19 e
example : tests check_6b618fdf92f3_19 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《绵阳市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818793dad60187bc7c61cb0c79
原文节选
第十三条（节选）　业主委员会可以设置候补委员，
同一记录可选事项核对
-/
def check_f64256987074_13 : Rule :=
  ⟨"业主委员会可以", true, .actSetUp, "候补委员"⟩
theorem rule_f64256987074_13 (e : Evidence) :
    review check_f64256987074_13 e = .matched ↔ backed check_f64256987074_13 e :=
  matched_iff check_f64256987074_13 e
example : tests check_f64256987074_13 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

end LocalLaw.Supplement
