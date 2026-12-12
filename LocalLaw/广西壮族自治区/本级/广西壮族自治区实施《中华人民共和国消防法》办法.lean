import Std

/- 《广西壮族自治区实施《中华人民共和国消防法》办法》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2023-05-26，施行日 2023-07-01
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188f52ff905048e
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国消防法》办法»

/- 原文
第二十八条　公众聚集场所在投入使用、营业前，建设单位或者使用单位应当依法向场所所在地的县级以上人民政府消防救援机构申请消防安全检查。申请人可以自主选择告知承诺或者非告知承诺方式办理。
取得消防安全许可的公众聚集场所需要变更名称、消防安全责任人或者遗失补办消防安全许可证件的，应当及时向原发证机构提出变更、遗失补办申请。发证机构收到申请后，应当当场予以办理。
-/

/- 许可后的变更与补办申请。将已取得消防安全许可作为前提，检验场所名称变更、责任人变更或证件遗失。 -/
def needsOriginalIssuerApplication (hasPermit nameChanged responsiblePersonChanged
    permitLost : Bool) : Bool :=
  hasPermit && (nameChanged || responsiblePersonChanged || permitLost)
theorem replacementApplicationAfterPermitLoss (hasPermit nameChanged responsiblePersonChanged : Bool) :
    needsOriginalIssuerApplication hasPermit nameChanged responsiblePersonChanged true = hasPermit := by
  cases hasPermit <;> cases nameChanged <;> cases responsiblePersonChanged <;> rfl
example : needsOriginalIssuerApplication true false true false = true := rfl
example : needsOriginalIssuerApplication true false false false = false := rfl
example : needsOriginalIssuerApplication false false false true = false := rfl

/- 原文
第六十六条　物业服务人违反本办法第三十三条第二款规定的，由县级以上人民政府消防救援机构责令限期改正；逾期不改正的，处一千元以上五千元以下罚款；情节严重的，处五千元以上二万元以下罚款。
-/

/- 逾期不改正的物业服务人罚款幅度。在违反第三十三条第二款的前提下，按逾期改正状态和情节严重程度选择罚款区间，金额以元计。 -/
def propertyFineRange (overdueUncorrected serious : Bool) : Option (Nat × Nat) :=
  if overdueUncorrected then
    if serious then some (5000, 20000) else some (1000, 5000)
  else none
theorem seriousOverduePropertyFineRange :
    propertyFineRange true true = some (5000, 20000) := rfl
example : propertyFineRange true false = some (1000, 5000) := rfl
example : propertyFineRange false false = none := rfl

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区实施《中华人民共和国消防法》办法»
