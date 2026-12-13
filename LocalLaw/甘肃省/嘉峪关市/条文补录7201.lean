import LocalLaw.LocalRegimes

/- 对照节选说明的制度动作。同一制度的建立、健全、完善和运行分别核实。
未出现明确规范词时只核对是否与表述相符。地域、主体和限定语须结合原文另行确认。
制度内容整体取证，不以名称代替落实情况，不作法律责任判断。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LocalRegimes

/- 《嘉峪关市制止餐饮浪费行为条例》
https://flk.npc.gov.cn/detail?id=ff80818180adc6080180b5e3da5d18d8
原文节选
第九条（节选）　机关事务管理部门会同有关部门建立机关食堂制止餐饮浪费工作成效评估和通报制度，
制度建设动作核对
-/
def check_67362e82c276_9 : Rule :=
  ⟨"机关事务管理部门会同有关部门", .stated, "", .establish, none, "机关食堂制止餐饮浪费工作成效评估和通报制度"⟩
theorem rule_67362e82c276_9 (e : Evidence) :
    review check_67362e82c276_9 e = .matched ↔ confirmed check_67362e82c276_9 e :=
  matched_iff check_67362e82c276_9 e
example : tests check_67362e82c276_9 =
    [.matched, .outside, .pending, .notMatched, .pending,
     .matched, .matched, .pending, .notMatched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
