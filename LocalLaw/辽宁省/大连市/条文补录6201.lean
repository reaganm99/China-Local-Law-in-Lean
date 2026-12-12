import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《大连市华侨权益保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f65c379016f744beb4a2119
原文节选
第十二条（节选）　华侨因境外直系亲属病危、死亡或者处理境外财产等特殊情况急需出境，需要在本市办理相关手续的，出入境管理有关部门应当优先办理。
履行方式限定核对
-/
def check_54ae7fbd9045_12 : Rule :=
  ⟨"华侨因境外直系亲属病危、死亡或者处理境外财产等特殊情况急需出境，需要在本市办理相关手续的，出入境管理有关部门应当", "办理", .priority, none⟩
theorem rule_54ae7fbd9045_12 (e : Evidence) :
    review check_54ae7fbd9045_12 e = .met ↔ fulfilled check_54ae7fbd9045_12 e :=
  met_iff check_54ae7fbd9045_12 e
example : tests check_54ae7fbd9045_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市客运出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0189445eee6f1247
原文节选
第三十条（节选）　客运出租汽车经营者及驾驶员应当优先为老、弱、病、残和孕妇以及急需抢救的人员提供服务，
履行方式限定核对
-/
def check_968474dd1085_30 : Rule :=
  ⟨"客运出租汽车经营者及驾驶员应当", "为老、弱、病、残和孕妇以及急需抢救的人员提供服务", .priority, none⟩
theorem rule_968474dd1085_30 (e : Evidence) :
    review check_968474dd1085_30 e = .met ↔ fulfilled check_968474dd1085_30 e :=
  met_iff check_968474dd1085_30 e
example : tests check_968474dd1085_30 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市循环经济促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128016d2f42e7
原文节选
第三十五条（节选）　政府采购应当优先采购节能、节水、节材和有利于保护环境的产品及再生产品。
履行方式限定核对
-/
def check_97356cbeecd9_35 : Rule :=
  ⟨"政府采购应当", "采购节能、节水、节材和有利于保护环境的产品及再生产品", .priority, none⟩
theorem rule_97356cbeecd9_35 (e : Evidence) :
    review check_97356cbeecd9_35 e = .met ↔ fulfilled check_97356cbeecd9_35 e :=
  met_iff check_97356cbeecd9_35 e
example : tests check_97356cbeecd9_35 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01932ad524987d46
原文节选
第八条（节选）　气象主管机构所属气象台站应当无偿为单位和个人提供保险理赔所需的气象灾害证明材料。
履行方式限定核对
-/
def check_d349e684a890_8 : Rule :=
  ⟨"气象主管机构所属气象台站应当", "为单位和个人提供保险理赔所需的气象灾害证明材料", .free, none⟩
theorem rule_d349e684a890_8 (e : Evidence) :
    review check_d349e684a890_8 e = .met ↔ fulfilled check_d349e684a890_8 e :=
  met_iff check_d349e684a890_8 e
example : tests check_d349e684a890_8 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《大连市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175974dd34d6784
原文节选
第二十四条（节选）　政府采购应当优先采购可循环利用的产品。
履行方式限定核对
-/
def check_4f9a76a581cd_24 : Rule :=
  ⟨"政府采购应当", "采购可循环利用的产品", .priority, none⟩
theorem rule_4f9a76a581cd_24 (e : Evidence) :
    review check_4f9a76a581cd_24 e = .met ↔ fulfilled check_4f9a76a581cd_24 e :=
  met_iff check_4f9a76a581cd_24 e
example : tests check_4f9a76a581cd_24 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
