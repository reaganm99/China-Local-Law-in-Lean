import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《廊坊市农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f701857635f62c5d00
原文节选
第四十四条（节选）　农村公路建设和养护资金实行专项核算、专款专用，任何单位和个人不得截留、挤占或者挪用。
直接禁止行为
-/
def check_3fee6be7c462_44 : Rule := ⟨.direct, "农村公路建设和养护资金实行专项核算、专款专用，任何单位和个人", "", "截留、挤占或者挪用"⟩
theorem rule_3fee6be7c462_44 (e : Evidence) :
    review check_3fee6be7c462_44 e = .conflict ↔ conflictFacts check_3fee6be7c462_44 e :=
  conflict_iff check_3fee6be7c462_44 e
example : tests check_3fee6be7c462_44 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《廊坊市加强大气污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8080817282cc93017291df63e609b2
原文节选
第十三条（节选）　禁止在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目。
直接禁止行为
-/
def check_e3cf3aa6b199_13 : Rule := ⟨.direct, "", "", "在居民住宅楼、未配套设立专用烟道的商住综合楼以及商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_e3cf3aa6b199_13 (e : Evidence) :
    review check_e3cf3aa6b199_13 e = .conflict ↔ conflictFacts check_e3cf3aa6b199_13 e :=
  conflict_iff check_e3cf3aa6b199_13 e
example : tests check_e3cf3aa6b199_13 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《廊坊市市容和环境卫生条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a730225108a6
原文节选
第十五条（节选）　临街建(构)筑物的阳台外、窗外、屋顶、平台、外走廊等，不得堆放、吊挂影响市容或者危及安全的物品；
直接禁止行为
-/
def check_7b42560fa6aa_15 : Rule := ⟨.direct, "临街建(构)筑物的阳台外、窗外、屋顶、平台、外走廊等，", "", "堆放、吊挂影响市容或者危及安全的物品"⟩
theorem rule_7b42560fa6aa_15 (e : Evidence) :
    review check_7b42560fa6aa_15 e = .conflict ↔ conflictFacts check_7b42560fa6aa_15 e :=
  conflict_iff check_7b42560fa6aa_15 e
example : tests check_7b42560fa6aa_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《廊坊市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187b730f40850e2
原文节选
第九条（节选）　禁止组织未成年人参与抢险救灾等可能发生人身危险的志愿服务活动。
直接禁止行为
-/
def check_17ad3fe628fc_9 : Rule := ⟨.direct, "", "", "组织未成年人参与抢险救灾等可能发生人身危险的志愿服务活动"⟩
theorem rule_17ad3fe628fc_9 (e : Evidence) :
    review check_17ad3fe628fc_9 e = .conflict ↔ conflictFacts check_17ad3fe628fc_9 e :=
  conflict_iff check_17ad3fe628fc_9 e
example : tests check_17ad3fe628fc_9 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
