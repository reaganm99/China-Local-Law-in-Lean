import Std

/- 《广西壮族自治区公安机关警务辅助人员条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2022-05-13，施行日 2022-08-01
https://flk.npc.gov.cn/detail?id=ff8081818124a72101813c25aaca32fa
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区公安机关警务辅助人员条例»

/- 原文
第十八条　县级以上人民政府公安机关招聘警务辅助人员时，同等条件下优先招聘烈士、因公牺牲人民警察的配偶和子女、退役军人、见义勇为人员、警察类或者政法类院校毕业生。
-/

/- 同等条件下的招聘优先。候选人属于所列五类身份之一，且与其他候选人条件相同，触发招聘优先。 -/
def recruitmentPriority (equalTerms martyrFamily fallenOfficerFamily veteran goodSamaritan relevantGraduate : Bool) : Bool :=
  equalTerms && (martyrFamily || fallenOfficerFamily || veteran || goodSamaritan || relevantGraduate)

theorem priority_for_veteran_on_equal_terms (a b c d : Bool) :
    recruitmentPriority true a b true c d = true := by
  cases a <;> cases b <;> rfl

example : recruitmentPriority true false false true false false = true := by decide
example : recruitmentPriority false true true true true true = false := by decide

/- 原文
第二十条　县级以上人民政府公安机关应当与拟聘用警务辅助人员依法订立书面劳动合同。
劳动合同除应当包括劳动合同期限、工作内容、工作时间、休息休假、劳动报酬、社会保险、劳动条件、劳动保护等法律法规规定应当纳入劳动合同的事项以外，还可以约定试用期、福利待遇、解除劳动合同、违约责任等事项。
-/

/- 书面劳动合同及条款。拟聘用人员须订立书面劳动合同并具备应纳入的条款，试用期等约定属于可选条款。 -/
def employmentContractCompliant (written term work hours leave pay insurance conditions protection otherRequired _optionalTerms : Bool) : Bool :=
  written && term && work && hours && leave && pay && insurance && conditions && protection && otherRequired

theorem optional_terms_do_not_change_compliance (written term work hours leave pay insurance conditions protection otherRequired : Bool) :
    employmentContractCompliant written term work hours leave pay insurance conditions protection otherRequired true =
    employmentContractCompliant written term work hours leave pay insurance conditions protection otherRequired false := rfl

example : employmentContractCompliant true true true true true true true true true true false = true := by decide
example : employmentContractCompliant true true true true true true false true true true true = false := by decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区公安机关警务辅助人员条例»
