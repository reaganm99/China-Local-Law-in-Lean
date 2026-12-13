import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《泰安市停车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb0186352f581d269e
原文节选
第二条（节选）　公共交通、道路客货运输车辆等停车设施的规划、建设、使用与管理等活动，法律、法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_7604100afbcc_2 : Rule :=
  ⟨"公共交通、道路客货运输车辆等停车设施的规划、建设、使用与管理等活动，", "法律、法规另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_7604100afbcc_2 (e : Evidence) :
    review check_7604100afbcc_2 e = branch check_7604100afbcc_2 ↔ matched check_7604100afbcc_2 e :=
  branch_iff check_7604100afbcc_2 e
example : tests check_7604100afbcc_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《泰安市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182b5a31a0182c4509b8113b3
原文节选
第二条（节选）　动物园、科研机构、专业表演团体等饲养的特定用途犬只以及军用、警用犬只的管理，法律、法规另有规定的，适用其规定。
另有规定援引核对
-/
def check_c99f1a381330_2 : Rule :=
  ⟨"动物园、科研机构、专业表演团体等饲养的特定用途犬只以及军用、警用犬只的管理，", "法律、法规另有规定", "的，适用其规定", .law, [.regulation], true⟩
theorem rule_c99f1a381330_2 (e : Evidence) :
    review check_c99f1a381330_2 e = branch check_c99f1a381330_2 ↔ matched check_c99f1a381330_2 e :=
  branch_iff check_c99f1a381330_2 e
example : tests check_c99f1a381330_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
