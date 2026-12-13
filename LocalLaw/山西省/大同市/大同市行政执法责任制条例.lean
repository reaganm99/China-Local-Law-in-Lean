import Std

/- 《大同市行政执法责任制条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
-/

namespace LocalLaw.«山西省».«大同市».«大同市行政执法责任制条例»

/- 原文
第二十九条　对违反本条例规定的责任人追究责任的方式分为：
（一）责令作出书面检查；
（二）取消当年评优评先资格；
（三）通报批评；
（四）暂扣或吊扣行政执法证件；
（五）调离执法岗位；
（六）给予行政处分；
（七）法律、法规规定的其他方式。
前款所列追究责任方式除法律、法规另有规定外，可以单独适用或者合并适用。
-/

/- 第二款。没有法律、法规另行规定时，所列追责方式可以合并适用 -/
def canCombineUnderGeneralRule (otherRule : Bool) (listedMeasures : Nat) : Bool :=
  !otherRule && decide (2 ≤ listedMeasures)

theorem otherRuleBlocksGeneralCombination (n : Nat) :
    canCombineUnderGeneralRule true n = false := rfl

example : canCombineUnderGeneralRule false 2 = true := by decide
example : canCombineUnderGeneralRule false 1 = false := by decide
example : canCombineUnderGeneralRule true 2 = false := by decide

/- 原文
第三十二条　有下列情形之一，致使执法出现过错的，可以不予追究执法人员的责任：
（一）因适用的法律、法规、规章规定不明确而出现认识理解偏差的；
（二）定案后出现新的证据，使原认定事实和案件性质发生变化的，但故意隐瞒或者因过失遗漏证据的除外；
（三）因相对人、当事人过错或者不可抗力致使执法过程中事实认定出现偏差的；
（四）其他法律、法规、规章规定可以不予追究执法人员责任的行为。
-/

/- 第二项。定案后新证据改变事实和案件性质时可不追责，故意隐瞒或过失遗漏证据除外 -/
def newEvidenceGround (afterDecision factsChanged natureChanged concealed omitted : Bool) : Bool :=
  !omitted && (!concealed && (afterDecision && (factsChanged && natureChanged)))

theorem negligentOmissionBarsNewEvidenceGround (afterDecision factsChanged natureChanged concealed : Bool) :
    newEvidenceGround afterDecision factsChanged natureChanged concealed true = false := rfl

example : newEvidenceGround true true true false false = true := by decide
example : newEvidenceGround true true false false false = false := by decide
example : newEvidenceGround true true true true false = false := by decide

end LocalLaw.«山西省».«大同市».«大同市行政执法责任制条例»


/- 《大同市行政执法责任制条例》
大同市人民代表大会常务委员会 · 索引公布日 2019-08-09，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=ff808081736ba74201744c519d61069f
-/

namespace LocalLaw.«山西省».«大同市».«大同市行政执法责任制条例».Extra6

/- 原文
第六条　依法行使行政职权的行政执法机关，具有行政执法主体资格。
-/

/- 全文。依法行使行政职权的行政执法机关具有执法主体资格。 -/
def administrativeStanding6 (enforcementAuthority exercisesAdministrativePower lawfully : Bool) : Bool := enforcementAuthority && exercisesAdministrativePower && lawfully
theorem administrativeStanding6Positive : administrativeStanding6 true true true = true := rfl
example : administrativeStanding6 true true true = true := rfl
example : administrativeStanding6 true true false = false := rfl

end LocalLaw.«山西省».«大同市».«大同市行政执法责任制条例».Extra6
