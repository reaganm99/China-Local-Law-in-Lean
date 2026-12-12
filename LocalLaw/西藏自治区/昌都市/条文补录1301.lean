import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第十二条（节选）　扩建、改建的建设工程未经批准不得降低原有的绿化标准。
须事先取得批准
-/
def check_31bf17b1427c_12 : Rule := ⟨.prior .approval, "扩建、改建的建设工程未经批准", "未经批准", "降低原有的绿化标准"⟩
theorem rule_31bf17b1427c_12 (e : Evidence) :
    review check_31bf17b1427c_12 e = .conflict ↔ conflictFacts check_31bf17b1427c_12 e :=
  conflict_iff check_31bf17b1427c_12 e
example : tests check_31bf17b1427c_12 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昌都市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f101751fd7ce533787
原文节选
第十九条（节选）　任何组织和个人都不得擅自改变城市绿地和绿化规划用地性质；
擅自行为限制
-/
def check_31bf17b1427c_19 : Rule := ⟨.unilateral, "任何组织和个人都", "擅自", "改变城市绿地和绿化规划用地性质"⟩
theorem rule_31bf17b1427c_19 (e : Evidence) :
    review check_31bf17b1427c_19 e = .conflict ↔ conflictFacts check_31bf17b1427c_19 e :=
  conflict_iff check_31bf17b1427c_19 e
example : tests check_31bf17b1427c_19 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第十九条（节选）　禁止在城市道路、公共场所上空及住宅、楼宇之间设置架空管线。
直接禁止行为
-/
def check_aca150766727_19 : Rule := ⟨.direct, "", "", "在城市道路、公共场所上空及住宅、楼宇之间设置架空管线"⟩
theorem rule_aca150766727_19 (e : Evidence) :
    review check_aca150766727_19 e = .conflict ↔ conflictFacts check_aca150766727_19 e :=
  conflict_iff check_aca150766727_19 e
example : tests check_aca150766727_19 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昌都市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790750478b5f0b
原文节选
第二十条（节选）　未经市政工程行政主管部门和公安交通管理部门批准不得挖掘城市道路。
须事先取得批准
-/
def check_aca150766727_20 : Rule := ⟨.prior .approval, "未经市政工程行政主管部门和公安交通管理部门批准", "未经市政工程行政主管部门和公安交通管理部门批准", "挖掘城市道路"⟩
theorem rule_aca150766727_20 (e : Evidence) :
    review check_aca150766727_20 e = .conflict ↔ conflictFacts check_aca150766727_20 e :=
  conflict_iff check_aca150766727_20 e
example : tests check_aca150766727_20 =
    [.conflict, .notTriggered, .conflict, .pending, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昌都市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7b80d6701d9
原文节选
第二十一条（节选）　依法整治疏浚河道和涉水工程产生的砂石不得在市场经营销售；
直接禁止行为
-/
def check_0bb8b763f17f_21 : Rule := ⟨.direct, "依法整治疏浚河道和涉水工程产生的砂石", "", "在市场经营销售"⟩
theorem rule_0bb8b763f17f_21 (e : Evidence) :
    review check_0bb8b763f17f_21 e = .conflict ↔ conflictFacts check_0bb8b763f17f_21 e :=
  conflict_iff check_0bb8b763f17f_21 e
example : tests check_0bb8b763f17f_21 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《昌都市红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a013fd61a90784
原文节选
第二十五条（节选）　禁止歪曲、贬损、丑化红色资源。
直接禁止行为
-/
def check_4524668c2df9_25 : Rule := ⟨.direct, "", "", "歪曲、贬损、丑化红色资源"⟩
theorem rule_4524668c2df9_25 (e : Evidence) :
    review check_4524668c2df9_25 e = .conflict ↔ conflictFacts check_4524668c2df9_25 e :=
  conflict_iff check_4524668c2df9_25 e
example : tests check_4524668c2df9_25 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
