import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第三十条（节选）　车辆自身的燃油、润滑油、液压油等液体物质和运输的建筑垃圾及其他散体、流体物质，不得泄（遗、撒）漏污染城市道路。
直接禁止行为
-/
def check_95c5dd905a4d_30 : Rule := ⟨.direct, "车辆自身的燃油、润滑油、液压油等液体物质和运输的建筑垃圾及其他散体、流体物质，", "", "泄（遗、撒）漏污染城市道路"⟩
theorem rule_95c5dd905a4d_30 (e : Evidence) :
    review check_95c5dd905a4d_30 e = .conflict ↔ conflictFacts check_95c5dd905a4d_30 e :=
  conflict_iff check_95c5dd905a4d_30 e
example : tests check_95c5dd905a4d_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《河池市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d01863a725a3a3cec
原文节选
第十六条（节选）　禁止歪曲、篡改、贬损、亵渎与红色文化遗址相关的英雄烈士事迹、历史事件和精神文化。
直接禁止行为
-/
def check_53e49207fe77_16 : Rule := ⟨.direct, "", "", "歪曲、篡改、贬损、亵渎与红色文化遗址相关的英雄烈士事迹、历史事件和精神文化"⟩
theorem rule_53e49207fe77_16 (e : Evidence) :
    review check_53e49207fe77_16 e = .conflict ↔ conflictFacts check_53e49207fe77_16 e :=
  conflict_iff check_53e49207fe77_16 e
example : tests check_53e49207fe77_16 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
