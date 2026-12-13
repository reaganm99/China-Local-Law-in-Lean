import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《淄博市消防条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c5010163c906140b5591
原文节选
第三十条（节选）　双方另有约定的，从其约定。
另有约定援引核对
-/
def check_7e20130375a1_30 : Rule :=
  ⟨"", "双方另有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_7e20130375a1_30 (e : Evidence) :
    review check_7e20130375a1_30 e = branch check_7e20130375a1_30 ↔ matched check_7e20130375a1_30 e :=
  branch_iff check_7e20130375a1_30 e
example : tests check_7e20130375a1_30 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第四十八条（节选）　决定解聘的，业主委员会应当提前六十日书面通知物业服务人，但是合同对通知期限另有约定的除外。
另有约定例外核对
-/
def check_a19fcb1ab656_48 : Rule :=
  ⟨"决定解聘的，业主委员会应当提前六十日书面通知物业服务人，但是", "合同对通知期限另有约定", "的除外", .agreement, [], false⟩
theorem rule_a19fcb1ab656_48 (e : Evidence) :
    review check_a19fcb1ab656_48 e = branch check_a19fcb1ab656_48 ↔ matched check_a19fcb1ab656_48 e :=
  branch_iff check_a19fcb1ab656_48 e
example : tests check_a19fcb1ab656_48 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered, .notTriggered] := by rfl

/- 《淄博市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b356356360837
原文节选
第七十九条（节选）　违反本条例规定的行为，法律、法规已作出处罚规定的，适用其规定。
另有规定援引核对
-/
def check_a19fcb1ab656_79 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已作出处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_a19fcb1ab656_79 (e : Evidence) :
    review check_a19fcb1ab656_79 e = branch check_a19fcb1ab656_79 ↔ matched check_a19fcb1ab656_79 e :=
  branch_iff check_a19fcb1ab656_79 e
example : tests check_a19fcb1ab656_79 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《淄博市禁止燃放烟花爆竹规定》
https://flk.npc.gov.cn/detail?id=ff80808177e757ac0177eca981740766
原文节选
第二十条（节选）　违反本规定的行为，法律、法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_61b347cb2aa0_20 : Rule :=
  ⟨"违反本规定的行为，", "法律、法规已有处罚规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_61b347cb2aa0_20 (e : Evidence) :
    review check_61b347cb2aa0_20 e = branch check_61b347cb2aa0_20 ↔ matched check_61b347cb2aa0_20 e :=
  branch_iff check_61b347cb2aa0_20 e
example : tests check_61b347cb2aa0_20 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
