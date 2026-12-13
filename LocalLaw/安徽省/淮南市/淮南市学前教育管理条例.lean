import Std

/- 《淮南市学前教育管理条例》
淮南市人民代表大会常务委员会 · 施行日 2012-02-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e4177c231d
-/

namespace LocalLaw.«安徽省».«淮南市».«淮南市学前教育管理条例»

/- 原文
第三十六条　违反本条例第十六条规定，瞒报、延报食物中毒、传染病流行等突发性事件的，由教育行政部门和有关行政部门依据有关法律、法规进行行政处罚，并对直接负责的主管人员和其他责任人员，依法给予行政处分。
-/

/- 第十六条报告义务违反的行政后果。以第十六条是否适用为输入，抽象建模瞒报或延报情形下的行政处罚与责任人员行政处分。 -/
inductive ReportingConduct where
  | compliant | concealed | delayed

inductive AdministrativeConsequence where
  | statutoryPenaltyByEducationAndRelevantAuthorities
  | statutoryDisciplineForDirectlyResponsiblePersonnel

def reportingConsequences (coveredByArticle16 : Bool) (conduct : ReportingConduct) :
    List AdministrativeConsequence :=
  match coveredByArticle16, conduct with
  | true, .concealed | true, .delayed =>
      [.statutoryPenaltyByEducationAndRelevantAuthorities,
       .statutoryDisciplineForDirectlyResponsiblePersonnel]
  | _, _ => []

theorem bothReportingBreachesTriggerConsequences :
    (reportingConsequences true .concealed).length = 2 ∧
    (reportingConsequences true .delayed).length = 2 := by
  constructor <;> rfl

example : reportingConsequences true .delayed =
    [.statutoryPenaltyByEducationAndRelevantAuthorities,
     .statutoryDisciplineForDirectlyResponsiblePersonnel] := rfl
example : reportingConsequences true .compliant = [] := rfl

end LocalLaw.«安徽省».«淮南市».«淮南市学前教育管理条例»
