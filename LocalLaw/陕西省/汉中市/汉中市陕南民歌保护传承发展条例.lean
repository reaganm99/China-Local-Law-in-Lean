import Std

/- 《汉中市陕南民歌保护传承发展条例》
汉中市人民代表大会常务委员会 · 索引公布日 2024-12-05，施行日 2025-03-01
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ac161064c89
-/

namespace LocalLaw.«陕西省».«汉中市».«汉中市陕南民歌保护传承发展条例»

/- 原文
第四条　陕南民歌保护传承发展坚持党的领导、政府主导、社会参与、区域协作、依法保障的原则。
-/

/- 陕南民歌保护传承发展原则。同时纳入党的领导、政府主导、社会参与、区域协作和依法保障 -/
def folkSongPrinciples (party government participation regional lawful : Bool) : Bool :=
  party && government && participation && regional && lawful
theorem folkSongPrinciplesRejectsMissingLawful (party government participation regional : Bool) :
    folkSongPrinciples party government participation regional false = false := by
  simp [folkSongPrinciples]
example : folkSongPrinciples true true true true true = true := by decide
example : folkSongPrinciples true true true true false = false := by decide

/- 原文
第十八条　公民、法人和其他组织通过捐赠、捐助设施设备、资助项目、赞助活动、提供产品和服务等方式参与陕南民歌保护传承发展的，依法享受税收优惠。
-/

/- 参与方式与税收优惠。符合适用税收法律条件的捐赠、捐助、资助、赞助及产品或服务支持适用税收优惠 -/
inductive FolkSongSupport where
  | donation | equipment | projectFunding | eventSponsorship | productsOrServices | other
def folkSongTaxBenefit (support : FolkSongSupport) (taxConditionsMet : Bool) : Option Bool :=
  match support with
  | .donation | .equipment | .projectFunding | .eventSponsorship | .productsOrServices =>
    some taxConditionsMet
  | .other => none
theorem sponsorshipRequiresTaxConditions :
    folkSongTaxBenefit .eventSponsorship false = some false := rfl
example : folkSongTaxBenefit .productsOrServices true = some true := rfl
example : folkSongTaxBenefit .donation false = some false := rfl

end LocalLaw.«陕西省».«汉中市».«汉中市陕南民歌保护传承发展条例»
