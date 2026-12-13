import Std

/- 数额或期限只按档案所列口径核算，不表示现行费率或个人可得待遇。
   年份和月数按原文口径由外部核实。起止日期已核实的事项才进入比较。
   金额优先用整数等比例放大，未规定舍入时不另行舍入。 -/
namespace LocalLaw.Supplement

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第三十九条（节选）　停产停业期限的确定：(1)采用产权调换方式补偿的，从签订征收补偿协议并交付被征收房屋之日起，到安置房屋交付的次月止；
补偿期间、支出承担与调换方式
-/
-- 仅核产权调换。起点按两事都已完成之日核对，终点按连续月份编号的次月核对。
def businessInterval_22082081f069_39 (swap : Bool) (signed delivered resettlementMonth firstDay lastMonth : Nat) : Bool :=
  swap && firstDay == max signed delivered && lastMonth == resettlementMonth + 1
theorem rule_22082081f069_39 (a b m : Nat) :
    businessInterval_22082081f069_39 true a b m (max a b) (m+1) = true := by simp [businessInterval_22082081f069_39]
example : businessInterval_22082081f069_39 true 4 6 18 6 19 = true := by decide
example : businessInterval_22082081f069_39 true 4 6 18 4 19 = false := by decide
example : businessInterval_22082081f069_39 true 4 6 18 6 18 = false := by decide

end LocalLaw.Supplement
