import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《平顶山市城乡规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bb12e2008451f
原文节选
第三十条（节选）　违法建设行为发生在区人民政府、管委会辖区内的，市人民政府接到报告后三个工作日内，应当书面责成违法行为发生地的区人民政府、管委会，
履行方式限定核对
-/
def check_fc9e81568cf3_30 : Rule :=
  ⟨"违法建设行为发生在区人民政府、管委会辖区内的，市人民政府接到报告后三个工作日内，应当", "责成违法行为发生地的区人民政府、管委会", .written, none⟩
theorem rule_fc9e81568cf3_30 (e : Evidence) :
    review check_fc9e81568cf3_30 e = .met ↔ fulfilled check_fc9e81568cf3_30 e :=
  met_iff check_fc9e81568cf3_30 e
example : tests check_fc9e81568cf3_30 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .met, .pending] := by rfl

/- 《平顶山市城区机动车停车服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a80699bf20b5f
原文节选
第十二条（节选）　住宅小区的车位、车库应当优先满足业主和物业使用人的需要，
履行方式限定核对
-/
def check_93cc26c20709_12 : Rule :=
  ⟨"住宅小区的车位、车库应当", "满足业主和物业使用人的需要", .priority, none⟩
theorem rule_93cc26c20709_12 (e : Evidence) :
    review check_93cc26c20709_12 e = .met ↔ fulfilled check_93cc26c20709_12 e :=
  met_iff check_93cc26c20709_12 e
example : tests check_93cc26c20709_12 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
