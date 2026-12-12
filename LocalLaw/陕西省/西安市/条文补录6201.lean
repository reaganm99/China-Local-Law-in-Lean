import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《西安市公园条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017863ff720e129c
原文节选
第四十八条（节选）　事件消除后，避险人员应当及时撤出，
履行时间限定核对
-/
def check_429505fb179b_48 : Rule :=
  ⟨"事件消除后，避险人员应当", "撤出", .timely, none⟩
theorem rule_429505fb179b_48 (e : Evidence) :
    review check_429505fb179b_48 e = .met ↔ fulfilled check_429505fb179b_48 e :=
  met_iff check_429505fb179b_48 e
example : tests check_429505fb179b_48 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市城市饮用水源污染防治管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d0191970646cb240b
原文节选
第二十七条（节选）　生态环境行政主管部门和有关的监督管理部门有权对管辖范围内的排污单位进行检查，被检查的单位必须如实反映情况，
履行方式限定核对
-/
def check_db0e6432d667_27 : Rule :=
  ⟨"生态环境行政主管部门和有关的监督管理部门有权对管辖范围内的排污单位进行检查，被检查的单位必须", "反映情况", .truthful, none⟩
theorem rule_db0e6432d667_27 (e : Evidence) :
    review check_db0e6432d667_27 e = .met ↔ fulfilled check_db0e6432d667_27 e :=
  met_iff check_db0e6432d667_27 e
example : tests check_db0e6432d667_27 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .met] := by rfl

/- 《西安市市政工程设施管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019448ca43f80760
原文节选
第十六条（节选）　市政工程设施建设工程竣工后，建设单位应当及时组织验收，
履行时间限定核对
-/
def check_138cc67b1861_16 : Rule :=
  ⟨"市政工程设施建设工程竣工后，建设单位应当", "组织验收", .timely, none⟩
theorem rule_138cc67b1861_16 (e : Evidence) :
    review check_138cc67b1861_16 e = .met ↔ fulfilled check_138cc67b1861_16 e :=
  met_iff check_138cc67b1861_16 e
example : tests check_138cc67b1861_16 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《西安市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01944f1f98ab1caa
原文节选
第三十二条（节选）　利用财政性资金建设的城市环境卫生设施、市政工程设施、园林绿化设施等项目应当优先采用建筑垃圾综合利用产品。
履行方式限定核对
-/
def check_d115a318d2bd_32 : Rule :=
  ⟨"利用财政性资金建设的城市环境卫生设施、市政工程设施、园林绿化设施等项目应当", "采用建筑垃圾综合利用产品", .priority, none⟩
theorem rule_d115a318d2bd_32 (e : Evidence) :
    review check_d115a318d2bd_32 e = .met ↔ fulfilled check_d115a318d2bd_32 e :=
  met_iff check_d115a318d2bd_32 e
example : tests check_d115a318d2bd_32 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
