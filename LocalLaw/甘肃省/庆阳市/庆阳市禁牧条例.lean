import Std

/- 《庆阳市禁牧条例》
庆阳市人民代表大会常务委员会 · 索引公布日 2021-09-02，施行日 2021-10-01
https://flk.npc.gov.cn/detail?id=ff8081817bf35707017c16f5c0453c21
-/

namespace LocalLaw.«甘肃省».«庆阳市».«庆阳市禁牧条例»

/- 原文
第三条　本条例所称禁牧，是指在划定的禁牧区域，实施禁止放养羊、牛、驴、骡、马等草食动物的管护措施。
-/

/- 禁牧的定义。禁牧指在划定区域禁止放养草食动物的管护措施。 -/
def isGrazingBan (designatedArea prohibitsFreeGrazingOfHerbivores : Bool) : Bool :=
  designatedArea && prohibitsFreeGrazingOfHerbivores

theorem designation_required_for_grazing_ban (prohibition : Bool) :
    isGrazingBan false prohibition = false := rfl

example : isGrazingBan true true = true := rfl
example : isGrazingBan true false = false := rfl

/- 原文
第五条　下列区域实行禁牧：
（一）幼林地；
（二）自然保护区；
（三）风景名胜区；
（四）严重退化、沙化、盐碱化、荒漠化的草原和生态脆弱区、重要水源涵养区的草原；
（五）划定的饮用水水源一级保护区；
（六）划定的沙化土地封禁保护区域；
（七）河道堤防和护堤地；
（八）划定封禁的山区、丘陵区、风沙区以及容易发生水土流失的其他区域；
（九）法律、法规规定禁牧的其他区域。
-/

/- 禁牧区域范围。列明幼林地、自然保护区、风景名胜区、特定草原、划定的水源或沙化保护区、河道堤防、划定的封禁区及其他法定禁牧地。 -/
inductive GrazingArea where
  | youngForest | natureReserve | scenicArea | specifiedGrassland
  | designatedWaterSource | designatedDesertifiedLand | riverEmbankment
  | designatedErosionArea | otherStatutoryBan | otherArea

def grazingProhibitedIn (area : GrazingArea) : Bool :=
  match area with | .otherArea => false | _ => true

theorem river_embankment_closed_to_grazing :
    grazingProhibitedIn .riverEmbankment = true := rfl

example : grazingProhibitedIn .natureReserve = true := rfl
example : grazingProhibitedIn .otherArea = false := rfl

/- 原文
第十二条　违反本条例规定，在第五条第一项至六项禁牧区域内放养羊、牛、驴、骡、马等草食动物的，依照有关法律、法规的规定处罚。
违反本条例规定，在第五条第七项禁牧区域内放养羊、牛、驴、骡、马等草食动物的，由市、县（区）水务主管部门给予警告，责令停止违法行为，并处每次每只羊五十元罚款，每次每头牛、驴、骡、马等草食动物一百元罚款，每次累计罚款不得超过一万元。
-/

/- 第七项禁牧区域的单次罚款。第七项禁牧区域由水务主管部门给予警告、责令停止并处罚款，每次每只羊五十元，其他所列草食动物每头一百元，单次最高一万元。 -/
def embankmentFine (sheep otherHerbivores : Nat) : Nat :=
  min (50 * sheep + 100 * otherHerbivores) 10000

theorem embankment_fine_capped (sheep otherHerbivores : Nat) :
    embankmentFine sheep otherHerbivores ≤ 10000 := Nat.min_le_right _ _

example : embankmentFine 2 3 = 400 := by decide
example : embankmentFine 0 101 = 10000 := by decide

end LocalLaw.«甘肃省».«庆阳市».«庆阳市禁牧条例»
