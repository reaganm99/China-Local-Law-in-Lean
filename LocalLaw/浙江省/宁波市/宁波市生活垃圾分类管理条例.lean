import Std

/- 《宁波市生活垃圾分类管理条例》
宁波市人民代表大会 · 索引公布日 2019-06-13，施行日 2019-10-01
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016c238d565e351f
-/

namespace LocalLaw.«浙江省».«宁波市».«宁波市生活垃圾分类管理条例»

/- 原文
第五十一条　违反本条例第十六条规定，应当受到行政罚款处罚的，违法行为人可以向市容环境卫生主管部门自愿申请参加与生活垃圾分类工作相关的社会服务，市容环境卫生主管部门可以根据违法行为和社会服务岗位设置的实际情况，安排其参加相应的社会服务；违法行为人参加并完成相应的社会服务，市容环境卫生主管部门可以依法从轻、减轻或者不予处罚。
-/

/- 违反第十六条后的社会服务及处罚裁量。在应受行政罚款时可自愿申请相关社会服务，主管部门裁量安排，参加并完成相应服务后可依法从轻、减轻或者不予处罚 -/
def mayApplyForWasteService (violatedArticle16 subjectToFine : Bool) : Bool :=
  violatedArticle16 && subjectToFine

def mayArrangeWasteService (violatedArticle16 subjectToFine appliedVoluntarily
    circumstancesSupportArrangement : Bool) : Bool :=
  mayApplyForWasteService violatedArticle16 subjectToFine &&
    appliedVoluntarily && circumstancesSupportArrangement

def mayConsiderWastePenaltyRelief (violatedArticle16 subjectToFine participated
    completedCorrespondingService : Bool) : Bool :=
  mayApplyForWasteService violatedArticle16 subjectToFine &&
    participated && completedCorrespondingService

theorem applicationDoesNotSatisfyCompletionCondition
    (circumstancesSupportArrangement participated : Bool)
    (_arrangementPossible : mayArrangeWasteService true true true
      circumstancesSupportArrangement = true) :
    mayConsiderWastePenaltyRelief true true participated false = false := by
  cases participated <;> rfl

example : mayConsiderWastePenaltyRelief true true true true = true := rfl
example : mayConsiderWastePenaltyRelief false true true true = false := rfl
example : mayArrangeWasteService true true false true = false := rfl

/- 原文
第五十六条　违反本条例规定受到行政处罚的，依照《浙江省公共信用信息管理条例》规定属于不良信息的，应当记入有关个人、单位信用档案。
-/

/- 行政处罚信息记入信用档案的条件。违反本条例受到行政处罚且依省公共信用信息管理条例属于不良信息的，应记入有关个人或单位信用档案 -/
def mustRecordWastePenaltyCredit (violatedRegulation receivedAdministrativePenalty
    adverseUnderProvincialRegulation : Bool) : Bool :=
  violatedRegulation && receivedAdministrativePenalty && adverseUnderProvincialRegulation

theorem penaltyWithoutAdverseClassificationDoesNotRequireEntry :
    mustRecordWastePenaltyCredit true true false = false := rfl

example : mustRecordWastePenaltyCredit true true true = true := rfl
example : mustRecordWastePenaltyCredit true false true = false := rfl
example : mustRecordWastePenaltyCredit false true true = false := rfl

end LocalLaw.«浙江省».«宁波市».«宁波市生活垃圾分类管理条例»
