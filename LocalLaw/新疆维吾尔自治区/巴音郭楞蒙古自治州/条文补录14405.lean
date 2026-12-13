import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《巴音郭楞蒙古自治州城镇居民住宅区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192f671597057b8
原文节选
第八条（节选）　禁止任何单位和个人在居民住宅区建筑房屋内或者在地下公共区域私自安装充电装置为电动车或者其电池充电。
直接禁止行为
-/
def check_e8c41892c174_8 : Rule := ⟨.direct, "", "", "任何单位和个人在居民住宅区建筑房屋内或者在地下公共区域私自安装充电装置为电动车或者其电池充电"⟩
theorem rule_e8c41892c174_8 (e : Evidence) :
    review check_e8c41892c174_8 e = .conflict ↔ conflictFacts check_e8c41892c174_8 e :=
  conflict_iff check_e8c41892c174_8 e
example : tests check_e8c41892c174_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
