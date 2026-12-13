import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《汕头市基础教育投入保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e3fa7d2302
原文节选
第二十六条（节选）　违反本条例第二十一条第二款规定，不按预算和经费使用计划及时、足额拨付基础教育经费的，由市、区（县）人民政府责令限期核拨；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予行政处分。
处分对象与直接责任核对
-/
def check_807c81afc841_26 : Rule :=
  ⟨"违反本条例第二十一条第二款规定，不按预算和经费使用计划及时、足额拨付基础教育经费的，由市、区（县）人民政府责令限期核拨；情节严重的，", none, "依法给予行政处分"⟩
theorem rule_807c81afc841_26 (e : Evidence) :
    (review check_807c81afc841_26 e = .supervisorBranch ∨ review check_807c81afc841_26 e = .otherBranch) ↔
      identified check_807c81afc841_26 e :=
  identified_iff check_807c81afc841_26 e
example : tests check_807c81afc841_26 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《汕头市防御雷电灾害条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177f76b23590f72
原文节选
第二十六条（节选）　各级人民政府、气象主管机构和其他有关部门及其工作人员违反本条例规定，未依法履行职责的，由其上级机关或主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_07793d49dbc8_26 : Rule :=
  ⟨"各级人民政府、气象主管机构和其他有关部门及其工作人员违反本条例规定，未依法履行职责的，由其上级机关或主管部门责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_07793d49dbc8_26 (e : Evidence) :
    (review check_07793d49dbc8_26 e = .supervisorBranch ∨ review check_07793d49dbc8_26 e = .otherBranch) ↔
      identified check_07793d49dbc8_26 e :=
  identified_iff check_07793d49dbc8_26 e
example : tests check_07793d49dbc8_26 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
