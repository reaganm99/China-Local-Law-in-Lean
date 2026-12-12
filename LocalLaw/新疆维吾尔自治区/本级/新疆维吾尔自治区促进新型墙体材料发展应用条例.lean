import Std

/- 《新疆维吾尔自治区促进新型墙体材料发展应用条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-10-15
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39ef2f2ba2
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区促进新型墙体材料发展应用条例»

/- 原文
第十一条　企业申请新型墙体材料认定的，应当向自治区住房和城乡建设主管部门提出书面申请。
自治区住房和城乡建设主管部门自收到书面申请之日起十五个工作日内进行认定，对符合条件的，发给新型墙体材料认定证书；对不符合条件的，应当书面通知申请人并说明理由。
经认定的新型墙体材料，由自治区住房和城乡建设行政主管部门向社会公布。
认定新型墙体材料不得收取费用。
-/

/- 第二款认定期限和办理结果。收到书面申请后十五个工作日内进行认定，符合条件发证，不符合条件书面通知并说明理由。 -/
def art11RecognitionResultValid (workingDays : Nat) (eligible issued writtenReasons : Bool) : Prop :=
  workingDays ≤ 15 ∧ (if eligible then issued = true else writtenReasons = true)

theorem timelyEligibleRecognitionIssuesCertificate (days : Nat) (issued writtenReasons : Bool)
    (h : art11RecognitionResultValid days true issued writtenReasons) : issued = true :=
  h.2

example : art11RecognitionResultValid 15 true true false := by unfold art11RecognitionResultValid; decide
example : ¬ art11RecognitionResultValid 16 true true false := by unfold art11RecognitionResultValid; decide
example : ¬ art11RecognitionResultValid 15 false false false := by unfold art11RecognitionResultValid; decide

/- 原文
第十七条　违反本条例第十四条规定的，由住房和城乡建设行政主管部门处以三万元以上五万元以下罚款。
-/

/- 违反第十四条的罚款幅度。违反第十四条规定的罚款幅度为三万元至五万元。 -/
def art17FineInRange (yuan : Nat) : Prop :=
  30000 ≤ yuan ∧ yuan ≤ 50000

theorem wallMaterialFineIncludesEndpoints : art17FineInRange 30000 ∧ art17FineInRange 50000 := by
  unfold art17FineInRange
  decide

example : art17FineInRange 42000 := by unfold art17FineInRange; decide
example : ¬ art17FineInRange 29999 := by unfold art17FineInRange; decide
example : ¬ art17FineInRange 50001 := by unfold art17FineInRange; decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区促进新型墙体材料发展应用条例»
