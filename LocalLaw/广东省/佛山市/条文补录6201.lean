import LocalLaw.ActionQualifiers

/- 只检查节选动作与明示限定。前文中的适用场景、时段及其余要求须另核。
及时、立即、定期等用语不折算为固定天数。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionQualifiers

/- 《佛山市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d4101921d004a9d6965
原文节选
第五十四条（节选）　使用较大数额住宅专项维修资金的维护工程应当公开招标，
履行方式限定核对
-/
def check_d79d5dd38fd4_54 : Rule :=
  ⟨"使用较大数额住宅专项维修资金的维护工程应当", "招标", .publicly, none⟩
theorem rule_d79d5dd38fd4_54 (e : Evidence) :
    review check_d79d5dd38fd4_54 e = .met ↔ fulfilled check_d79d5dd38fd4_54 e :=
  met_iff check_d79d5dd38fd4_54 e
example : tests check_d79d5dd38fd4_54 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《佛山市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171c4e75c631db4
原文节选
第二十三条（节选）　临时禁入区域的禁入期限届满后，市、区、镇人民政府（街道办事处）应当及时解禁，
履行时间限定核对
-/
def check_f5c7de060190_23 : Rule :=
  ⟨"临时禁入区域的禁入期限届满后，市、区、镇人民政府（街道办事处）应当", "解禁", .timely, none⟩
theorem rule_f5c7de060190_23 (e : Evidence) :
    review check_f5c7de060190_23 e = .met ↔ fulfilled check_f5c7de060190_23 e :=
  met_iff check_f5c7de060190_23 e
example : tests check_f5c7de060190_23 =
    [.met, .wrongPrimary, .pending, .met, .met, .wrongPrimary, .pending,
     .outside, .pending, .missing, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
