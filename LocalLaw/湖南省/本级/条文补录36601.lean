import Std

/- 数额或期限只按档案所列口径核算，不表示现行费率或个人可得待遇。
   年份和月数按原文口径由外部核实。起止日期已核实的事项才进入比较。
   金额优先用整数等比例放大，未规定舍入时不另行舍入。 -/
namespace LocalLaw.Supplement

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第二十条（节选）　接受普通全日制学历教育的民办学校的受教育者在考试、升学、就业、表彰奖励、助学贷款、乘车优惠及其他社会优待等方面，享有与同级同类公办学校受教育者同等的权利。
学生待遇的比较对象和相同事项
-/
-- 学生须符合引文中的学校与就读条件，比较同一事项的权利标准。
def schoolParity_72f84cd5052d_20 (eligiblePrivate publicPeer namedMatter : Bool)
    (level peerLevel category peerCategory right peerRight : Nat) : Bool :=
  eligiblePrivate && publicPeer && namedMatter && level == peerLevel &&
    category == peerCategory && right == peerRight
theorem rule_72f84cd5052d_20 (x y a b : Nat) :
    schoolParity_72f84cd5052d_20 true true true x x y y a b = true ↔ a = b := by simp [schoolParity_72f84cd5052d_20]
example : schoolParity_72f84cd5052d_20 true true true 2 2 6 6 1 1 = true := by decide
example : schoolParity_72f84cd5052d_20 true true true 2 3 6 6 1 1 = false := by decide
example : schoolParity_72f84cd5052d_20 true true true 2 2 6 6 1 2 = false := by decide

end LocalLaw.Supplement
