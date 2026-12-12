import Std

/- 《宁波市历史文化名城名镇名村保护条例》
宁波市人民代表大会常务委员会 · 索引公布日 2023-12-15，施行日 2024-03-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8ab2eb365df
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市历史文化名城名镇名村保护条例»

/- 原文
第三十四条　申报市历史文化名村，由所在地区（县、市）人民政府提出申请，经市住房和城乡建设主管部门会同市文物主管部门组织有关部门、专家进行论证，征求社会公众意见后提出审查意见，报市人民政府批准公布。
对符合本条例第三十三条规定的条件而没有申报市历史文化名村的村庄，市住房和城乡建设主管部门可以会同市文物主管部门直接向该村庄所在地区（县、市）人民政府提出申报建议；仍不申报的，可以直接向市人民政府提出确定该村庄为市历史文化名村的建议。
-/

/- 第二款市历史文化名村建议程序。市级两主管部门提出申报建议后仍未申报，可以向市人民政府提出确定建议，村庄须符合第三十三条条件 -/
def maySuggestDesignation (eligible jointSuggestion stillUnfiled : Bool) : Bool :=
  eligible && jointSuggestion && stillUnfiled

theorem designationSuggestion (eligible jointSuggestion stillUnfiled : Bool) :
    maySuggestDesignation eligible jointSuggestion stillUnfiled = true ↔
      eligible = true ∧ jointSuggestion = true ∧ stillUnfiled = true := by
  cases eligible <;> cases jointSuggestion <;> cases stillUnfiled <;> decide

example : maySuggestDesignation true true true = true := by decide
example : maySuggestDesignation true true false = false := by decide

/- 原文
第五十四条　农村宅基地上历史建筑的所有权人，依法自愿有偿退出宅基地或者同意依法另外安排宅基地建房的，农村集体经济组织可以依法与其订立协议，在保障其居住条件的前提下，将农村宅基地上的历史建筑收归农村集体经济组织所有。
农村集体经济组织及其成员可以依法采取投资入股、租赁经营等方式对历史建筑进行盘活利用，但是应当符合历史建筑的保护要求，不得损害其历史文化价值。
-/

/- 第一款农村宅基地上历史建筑收归集体所有。依法自愿有偿退出与同意依法另行安排宅基地为择一条件，并须依法订立协议且保障居住条件 -/
def mayTakeCollectiveOwnership (paidVoluntaryExit agreesLawfulReassignment
    lawfulAgreement housingProtected : Bool) : Bool :=
  (paidVoluntaryExit || agreesLawfulReassignment) && lawfulAgreement && housingProtected

theorem collectiveOwnershipConditions (exit reassignment agreement housing : Bool) :
    mayTakeCollectiveOwnership exit reassignment agreement housing = true ↔
      (exit = true ∨ reassignment = true) ∧ agreement = true ∧ housing = true := by
  cases exit <;> cases reassignment <;> cases agreement <;> cases housing <;> decide

example : mayTakeCollectiveOwnership false true true true = true := by decide
example : mayTakeCollectiveOwnership true false true false = false := by decide

end LocalLaw.«浙江省».«宁波市».«宁波市历史文化名城名镇名村保护条例»
