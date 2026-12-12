import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《南充市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def79cfd1d3c
原文节选
第十四条（节选）　立体绿化不得侵害他人合法权益或者影响建（构）筑物安全和公共安全。
直接禁止行为
-/
def check_76e0923632b9_14 : Rule := ⟨.direct, "立体绿化", "", "侵害他人合法权益或者影响建（构）筑物安全和公共安全"⟩
theorem rule_76e0923632b9_14 (e : Evidence) :
    review check_76e0923632b9_14 e = .conflict ↔ conflictFacts check_76e0923632b9_14 e :=
  conflict_iff check_76e0923632b9_14 e
example : tests check_76e0923632b9_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南充市城市道路车辆通行管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee67ceff4a8a
原文节选
第二十条（节选）　禁止生产、销售不符合国家安全技术标准的电动车。
直接禁止行为
-/
def check_6e3f3fc1d996_20 : Rule := ⟨.direct, "", "", "生产、销售不符合国家安全技术标准的电动车"⟩
theorem rule_6e3f3fc1d996_20 (e : Evidence) :
    review check_6e3f3fc1d996_20 e = .conflict ↔ conflictFacts check_6e3f3fc1d996_20 e :=
  conflict_iff check_6e3f3fc1d996_20 e
example : tests check_6e3f3fc1d996_20 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《南充市城镇环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0473a7d3e7d2b
原文节选
第四十一条（节选）　禁止任何单位和个人占用、损毁城镇环境卫生设施。
直接禁止行为
-/
def check_421bb1e539e8_41 : Rule := ⟨.direct, "", "", "任何单位和个人占用、损毁城镇环境卫生设施"⟩
theorem rule_421bb1e539e8_41 (e : Evidence) :
    review check_421bb1e539e8_41 e = .conflict ↔ conflictFacts check_421bb1e539e8_41 e :=
  conflict_iff check_421bb1e539e8_41 e
example : tests check_421bb1e539e8_41 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
