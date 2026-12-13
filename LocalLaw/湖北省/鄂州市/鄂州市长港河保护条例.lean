import Std

/- 《鄂州市长港河保护条例》
鄂州市人民代表大会常务委员会 · 索引公布日 2026-08-15，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08df582a45fed
-/

namespace LocalLaw.«湖北省».«鄂州市».«鄂州市长港河保护条例»

/- 原文
第十条　长港河河道自梁子湖出口磨刀矶节制闸始，至洲尾入长江口止。
长港河管理范围包括河道两岸河口线之间的水域、沙洲、岸坡、滩地等区域，以及河口线外延三十米之内的区域。
直立式护岸，河口线为护岸临水边界线；斜坡式护岸，河口线为斜坡与河岸的交界线；护岸斜坡较长的，河口线根据历史最高洪水位或者设计洪水位确定。
-/

/- 长港河管理范围。管理范围包括两岸河口线之间的区域和河口线外延三十米之内的区域。 -/
def article10ManagedArea (betweenBanks : Bool) (outwardMetres : Nat) : Bool :=
  betweenBanks || decide (outwardMetres ≤ 30)

theorem article10_outerBoundary :
    article10ManagedArea false 30 = true ∧ article10ManagedArea false 31 = false := by
  decide

example : article10ManagedArea false 20 = true := by decide
example : article10ManagedArea false 50 = false := by decide

end LocalLaw.«湖北省».«鄂州市».«鄂州市长港河保护条例»
