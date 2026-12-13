import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《贵州省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecac16aaf1c02
原文节选
第三十九条（节选）　妇女对夫妻共同财产享有与其配偶平等的占有、使用、收益、处分的权利，不受双方收入状况等情形影响。
婚内共同财产的平等权利
-/
-- 核对同一项共同财产权能的权利标准，双方收入不进入比较。
def maritalEquality_8c87335f528a_39 (joint : Bool) (power : String) (woman spouse : Nat) : Bool :=
  joint && (["占有", "使用", "收益", "处分"] : List String).contains power && woman == spouse
theorem rule_8c87335f528a_39 : maritalEquality_8c87335f528a_39 true "收益" 5 5 = true ∧ maritalEquality_8c87335f528a_39 true "处分" 3 4 = false := by decide
example : maritalEquality_8c87335f528a_39 true "收益" 5 5 = true := by decide
example : maritalEquality_8c87335f528a_39 true "占有" 3 3 = true := by decide
example : maritalEquality_8c87335f528a_39 true "处分" 3 4 = false := by decide
example : maritalEquality_8c87335f528a_39 false "使用" 3 3 = false := by decide

end LocalLaw.Supplement
