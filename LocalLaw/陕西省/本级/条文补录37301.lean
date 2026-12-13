import Std

/- 各项只处理明示分支和已查明事实。仅按所列单位比较，未对零头或例外作推断。 -/
namespace LocalLaw.Supplement

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第二条（节选）　本条例所称延安革命遗址，是特指国务院公布的全国重点文物保护单位，包括凤凰山麓革命旧址、杨家岭革命旧址、枣园革命旧址、王家坪革命旧址、陕甘宁边区政府旧址、陕甘宁边区参议会会场旧址、中国共产党六届六中全会旧址、岭山寺塔（延安宝塔）。
延安革命遗址的列明单位
-/
-- 另核是否属国务院公布的全国重点文物保护单位。未列明项不作扩大推断。
def historicSite_da67c7d32c61_2 (nationallyListed : Bool) (item : String) : Bool :=
  nationallyListed && (["凤凰山麓革命旧址", "杨家岭革命旧址", "枣园革命旧址", "王家坪革命旧址", "陕甘宁边区政府旧址", "陕甘宁边区参议会会场旧址", "中国共产党六届六中全会旧址", "岭山寺塔（延安宝塔）"] : List String).contains item
theorem rule_da67c7d32c61_2 : historicSite_da67c7d32c61_2 true "凤凰山麓革命旧址" = true ∧ historicSite_da67c7d32c61_2 false "凤凰山麓革命旧址" = false := by decide
example : historicSite_da67c7d32c61_2 true "凤凰山麓革命旧址" = true := by decide
example : historicSite_da67c7d32c61_2 true "岭山寺塔（延安宝塔）" = true := by decide
example : historicSite_da67c7d32c61_2 false "凤凰山麓革命旧址" = false := by decide
example : historicSite_da67c7d32c61_2 true "未列项目" = false := by decide

end LocalLaw.Supplement
