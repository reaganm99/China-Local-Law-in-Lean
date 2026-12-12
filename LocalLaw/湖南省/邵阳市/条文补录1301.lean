import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《邵阳市城市公园广场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7af1577920
原文节选
第十二条（节选）　不得擅自新建、改建、扩建城市公园、广场配套服务设施和场地。
擅自行为限制
-/
def check_fce4dcc2ca80_12 : Rule := ⟨.unilateral, "", "擅自", "新建、改建、扩建城市公园、广场配套服务设施和场地"⟩
theorem rule_fce4dcc2ca80_12 (e : Evidence) :
    review check_fce4dcc2ca80_12 e = .conflict ↔ conflictFacts check_fce4dcc2ca80_12 e :=
  conflict_iff check_fce4dcc2ca80_12 e
example : tests check_fce4dcc2ca80_12 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邵阳市城市绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685ac60cbd0f32
原文节选
第八条（节选）　绿线不得随意调整。
直接禁止行为
-/
def check_20e99a3c1324_8 : Rule := ⟨.direct, "绿线", "", "随意调整"⟩
theorem rule_20e99a3c1324_8 (e : Evidence) :
    review check_20e99a3c1324_8 e = .conflict ↔ conflictFacts check_20e99a3c1324_8 e :=
  conflict_iff check_20e99a3c1324_8 e
example : tests check_20e99a3c1324_8 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邵阳市大气颗粒物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1ed7c4652792f
原文节选
第十七条（节选）　禁止在城市规划区内新建、扩建水泥、造纸、焦化、火力发电等重污染项目；
直接禁止行为
-/
def check_a75f9036b285_17 : Rule := ⟨.direct, "", "", "在城市规划区内新建、扩建水泥、造纸、焦化、火力发电等重污染项目"⟩
theorem rule_a75f9036b285_17 (e : Evidence) :
    review check_a75f9036b285_17 e = .conflict ↔ conflictFacts check_a75f9036b285_17 e :=
  conflict_iff check_a75f9036b285_17 e
example : tests check_a75f9036b285_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邵阳市小广告发布管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018aac9a45243732
原文节选
第七条（节选）　禁止向宾馆和酒店房间、交通工具等散发、塞插或者张贴卡片、传单等小广告。
直接禁止行为
-/
def check_e0c8da5680cb_7 : Rule := ⟨.direct, "", "", "向宾馆和酒店房间、交通工具等散发、塞插或者张贴卡片、传单等小广告"⟩
theorem rule_e0c8da5680cb_7 (e : Evidence) :
    review check_e0c8da5680cb_7 e = .conflict ↔ conflictFacts check_e0c8da5680cb_7 e :=
  conflict_iff check_e0c8da5680cb_7 e
example : tests check_e0c8da5680cb_7 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第十一条（节选）　禁止在资江干流及其支流河道管理范围向外延伸五十米区域内建设垃圾收集、堆放、转运设施；
直接禁止行为
-/
def check_35b2af2797c6_11 : Rule := ⟨.direct, "", "", "在资江干流及其支流河道管理范围向外延伸五十米区域内建设垃圾收集、堆放、转运设施"⟩
theorem rule_35b2af2797c6_11 (e : Evidence) :
    review check_35b2af2797c6_11 e = .conflict ↔ conflictFacts check_35b2af2797c6_11 e :=
  conflict_iff check_35b2af2797c6_11 e
example : tests check_35b2af2797c6_11 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第十五条（节选）　在资江干流及其支流水域上不得经营餐饮业。
直接禁止行为
-/
def check_35b2af2797c6_15 : Rule := ⟨.direct, "在资江干流及其支流水域上", "", "经营餐饮业"⟩
theorem rule_35b2af2797c6_15 (e : Evidence) :
    review check_35b2af2797c6_15 e = .conflict ↔ conflictFacts check_35b2af2797c6_15 e :=
  conflict_iff check_35b2af2797c6_15 e
example : tests check_35b2af2797c6_15 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邵阳市资江保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e3395ec810812
原文节选
第二十六条（节选）　禁止在水土流失严重、生态脆弱的区域开展可能造成水土流失的生产建设活动。
直接禁止行为
-/
def check_35b2af2797c6_26 : Rule := ⟨.direct, "", "", "在水土流失严重、生态脆弱的区域开展可能造成水土流失的生产建设活动"⟩
theorem rule_35b2af2797c6_26 (e : Evidence) :
    review check_35b2af2797c6_26 e = .conflict ↔ conflictFacts check_35b2af2797c6_26 e :=
  conflict_iff check_35b2af2797c6_26 e
example : tests check_35b2af2797c6_26 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
