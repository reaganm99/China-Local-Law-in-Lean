import Std

/- 《厦门市海洋生态环境保护规定》
厦门市人民代表大会常务委员会 · 索引公布日 2026-10-09，施行日 2026-11-01
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18540f8a02eb1
-/

namespace LocalLaw.«福建省».«厦门市».«厦门市海洋生态环境保护规定»

/- 原文
第十三条　禁止违法占用、损害自然岸线，包括鳌冠自然岸线、环岛路滨海沙滩岸线、鼓浪屿岛屿岸线、东屿湾岸线、同安湾西侧滨海岸线。
分类保护淤泥质海滩、砂质海滩等自然地形地貌与景观。
-/

/- 自然岸线的违法占用和违法损害行为。对自然岸线分别认定本条明示禁止的违法占用与违法损害情形。 -/
def naturalShorelineConductProhibited (naturalShoreline unlawfulOccupation unlawfulDamage : Bool) : Bool :=
  naturalShoreline && (unlawfulOccupation || unlawfulDamage)

theorem unlawfulNaturalShorelineDamageProhibited (unlawfulOccupation : Bool) :
    naturalShorelineConductProhibited true unlawfulOccupation true = true := by
  simp [naturalShorelineConductProhibited]

example : naturalShorelineConductProhibited true false true = true := by decide
example : naturalShorelineConductProhibited true true false = true := by decide
example : naturalShorelineConductProhibited false true false = false := by decide

end LocalLaw.«福建省».«厦门市».«厦门市海洋生态环境保护规定»
