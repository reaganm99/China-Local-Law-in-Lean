import Std

/- 数额或期限只按档案所列口径核算，不表示现行费率或个人可得待遇。
   年份和月数按原文口径由外部核实。起止日期已核实的事项才进入比较。
   金额优先用整数等比例放大，未规定舍入时不另行舍入。 -/
namespace LocalLaw.Supplement

/- 《山西省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128077bfb4950
原文节选
第二十一条（节选）　民办学校的学生，在升学、就业、助学贷款、乘坐交通工具、参加先进评选等方面，享有与同级同类公办学校学生同等的权利。
学生待遇的比较对象和相同事项
-/
-- 学生须符合引文中的学校与就读条件，比较同一事项的权利标准。
def schoolParity_047247a013ef_21 (eligiblePrivate publicPeer namedMatter : Bool)
    (level peerLevel category peerCategory right peerRight : Nat) : Bool :=
  eligiblePrivate && publicPeer && namedMatter && level == peerLevel &&
    category == peerCategory && right == peerRight
theorem rule_047247a013ef_21 (x y a b : Nat) :
    schoolParity_047247a013ef_21 true true true x x y y a b = true ↔ a = b := by simp [schoolParity_047247a013ef_21]
example : schoolParity_047247a013ef_21 true true true 2 2 6 6 1 1 = true := by decide
example : schoolParity_047247a013ef_21 true true true 2 3 6 6 1 1 = false := by decide
example : schoolParity_047247a013ef_21 true true true 2 2 6 6 1 2 = false := by decide

end LocalLaw.Supplement
