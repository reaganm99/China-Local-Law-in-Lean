import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《广西壮族自治区实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ef5a3dc103372
原文节选
第三十七条（节选）　本办法所称公路用地包括：公路两侧边沟以外不少于1米的用地；公路两侧无边沟的，为公路缘石外不少于5米的用地，有征地界线的，从其界线；
道路两侧用地一般宽度
-/
-- 道路两侧用地一般宽度。以厘米输入，自边沟外或无边沟时缘石外测算，本分支不处理有征地界线的情形。
def roadLand_88f858509487_37 (ditch specifiedBoundary : Bool) (widthCm : Nat) : Bool :=
  !specifiedBoundary && decide ((if ditch then 100 else 500) ≤ widthCm)
theorem rule_88f858509487_37 : roadLand_88f858509487_37 true false 100 = true ∧ roadLand_88f858509487_37 false false 499 = false := by decide
example : roadLand_88f858509487_37 true false 100 = true := by decide
example : roadLand_88f858509487_37 false false 500 = true := by decide
example : roadLand_88f858509487_37 false false 499 = false := by decide
example : roadLand_88f858509487_37 true false 99 = false := by decide
example : roadLand_88f858509487_37 false true 500 = false := by decide

end LocalLaw.Supplement
