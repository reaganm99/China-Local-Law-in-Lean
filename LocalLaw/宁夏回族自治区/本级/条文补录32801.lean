import Std

/- 按地方文本的完整单句分别翻译。补选使用经核实的选区标识。志愿者注册按当事人的申请和相应批准核对。
   服务项目只核对列举项，未列项目仍可属于公益服务。经费只判别来源，不据此判断管理、支出和其他合法性。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区乡镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b0182a092458479e0
原文节选
第四十条（节选）　乡、镇的人民代表大会代表出缺时，由原选区补选。
乡镇代表出缺的补选选区
-/
def byElection_2cc02d9c2927_40 (townOrTownship vacant : Bool) (original : Nat) : Option Nat :=
  if townOrTownship && vacant then some original else none
theorem rule_2cc02d9c2927_40 (old candidate : Nat) :
    byElection_2cc02d9c2927_40 true true old = some candidate ↔ old = candidate := by simp [byElection_2cc02d9c2927_40]
example : byElection_2cc02d9c2927_40 true true 8 = some 8 := by decide
example : byElection_2cc02d9c2927_40 true true 8 ≠ some 9 := by decide
example : byElection_2cc02d9c2927_40 true false 8 = none := by decide

end LocalLaw.Supplement
