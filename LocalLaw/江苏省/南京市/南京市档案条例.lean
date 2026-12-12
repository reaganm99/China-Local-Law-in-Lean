import Std

/- 《南京市档案条例》
南京市人民代表大会常务委员会 · 索引公布日 2005-12-18
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
-/

namespace LocalLaw.«江苏省».«南京市».«南京市档案条例»

/- 原文
第十六条　具有一定影响的本市籍或者在本市工作过的下列人员，可以由地方国家档案馆建立人物档案：
（一）国际组织授予荣誉称号的；
（二）获得国家级荣誉称号的；
（三）在专业领域做出突出贡献的；
（四）其他社会各界著名人物。
-/

/- 地方国家档案馆建立人物档案。具有一定影响且为本市籍或者在本市工作过，并符合列举情形之一，可以建立人物档案 -/
def eligibleForPersonArchive (influential localOrigin workedLocally
    internationalHonor nationalHonor notableContribution otherwiseDistinguished : Bool) : Bool :=
  influential && (localOrigin || workedLocally) &&
    (internationalHonor || nationalHonor || notableContribution || otherwiseDistinguished)

theorem personArchiveRequiresLocalConnection (a b c d e : Bool) :
    eligibleForPersonArchive a false false b c d e = false := by
  simp [eligibleForPersonArchive]

example : eligibleForPersonArchive true false true false true false false = true := by decide
example : eligibleForPersonArchive true true false false false false false = false := by decide

/- 原文
第十七条　市人民政府及其部门获得省级以上，县（区）人民政府及其部门获得市级以上荣誉称号的证书、奖牌、奖杯、奖状、锦旗，市、县（区）人民政府对外交往中双方互赠的重要纪念品，有关部门应当拍照归档，将目录及时报送同级综合档案馆。
经档案行政管理部门认定具有永久保存价值的上述实物，应当在五年内移交同级综合档案馆。
-/

/- 列举实物向同级综合档案馆移交。属于本条列举实物且经档案行政管理部门认定具有永久保存价值的，应在五年内移交 -/
def fiveYearTransferRequired (listedObject permanentValueRecognized : Bool) : Bool :=
  listedObject && permanentValueRecognized

def satisfiesTransferDeadline (elapsedYears : Nat) : Bool :=
  decide (elapsedYears ≤ 5)

theorem transferDutyRequiresPermanentValueFinding (listedObject : Bool) :
    fiveYearTransferRequired listedObject false = false := by
  simp [fiveYearTransferRequired]

example : fiveYearTransferRequired true true && satisfiesTransferDeadline 5 = true := by decide
example : fiveYearTransferRequired true true && satisfiesTransferDeadline 6 = false := by decide

end LocalLaw.«江苏省».«南京市».«南京市档案条例»
