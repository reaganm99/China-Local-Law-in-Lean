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


/- 《南京市档案条例》
南京市人民代表大会常务委员会 · 索引公布日 2005-12-18
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e98cef28f4
-/

namespace LocalLaw.«江苏省».«南京市».«南京市档案条例».Extra3

/- 原文
第三条　本条例所称档案，是指法人、其他组织和个人从事政治、军事、经济、科学、技术、文化、宗教等活动直接形成的，对国家和社会有保存价值的各种文字、图表、声像、电子文件等不同形式的历史记录。
-/

/- 全文。档案为所列主体活动直接形成且对国家和社会有保存价值的历史记录。 -/
def qualifiesAsArchive3 (coveredCreator directlyFormed historicalRecord preservationValue : Bool) : Bool := coveredCreator && directlyFormed && historicalRecord && preservationValue
theorem qualifiesAsArchive3Positive : qualifiesAsArchive3 true true true true = true := rfl
example : qualifiesAsArchive3 true true true true = true := rfl
example : qualifiesAsArchive3 true false true true = false := rfl

/- 原文
第七条　法人和其他组织的档案机构或者档案工作人员，负责本单位文件、资料的归档工作，统一保管本单位的档案，确保档案的准确、完整和安全，依法向有关档案馆移交档案，并对所属机构的档案工作进行指导。
-/

/- 全文。单位档案机构或工作人员负责归档、统一保管、保障准确完整安全、依法移交和指导所属机构。 -/
def archiveDutiesPerformed7 (responsibleArchiveBody files centrallyKeeps accurate complete safe transfersLawfully guidesBranches : Bool) : Bool := responsibleArchiveBody && files && centrallyKeeps && accurate && complete && safe && transfersLawfully && guidesBranches
theorem archiveDutiesPerformed7Positive : archiveDutiesPerformed7 true true true true true true true true = true := rfl
example : archiveDutiesPerformed7 true true true true true true true true = true := rfl
example : archiveDutiesPerformed7 true true true true false true true true = false := rfl

end LocalLaw.«江苏省».«南京市».«南京市档案条例».Extra3
