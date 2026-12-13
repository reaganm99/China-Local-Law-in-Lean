import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第四十九条（节选）　违反本条例规定，城市、县级人民政府因保护不力或者决策失误，导致已批准公布的历史文化名城、街区、名镇、名村被列入濒危名单或者撤销称号的，由省人民政府予以通报批评；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_40b7dda35bc5_49 : Rule :=
  ⟨"违反本条例规定，城市、县级人民政府因保护不力或者决策失误，导致已批准公布的历史文化名城、街区、名镇、名村被列入濒危名单或者撤销称号的，由省人民政府予以通报批评；", none, "依法给予处分"⟩
theorem rule_40b7dda35bc5_49 (e : Evidence) :
    (review check_40b7dda35bc5_49 e = .supervisorBranch ∨ review check_40b7dda35bc5_49 e = .otherBranch) ↔
      identified check_40b7dda35bc5_49 e :=
  identified_iff check_40b7dda35bc5_49 e
example : tests check_40b7dda35bc5_49 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《浙江省政府非税收入管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176892dce4817b7
原文节选
第三十七条（节选）　执收单位有下列违反政府非税收入管理规定行为之一的，由县级以上人民政府及其财政部门、价格部门或者法律、法规规定的其他部门按照各自职责责令改正，限期补收应当收取的政府非税收入，或者退还违法执收的政府非税收入，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_bfbeabfd8dc9_37 : Rule :=
  ⟨"执收单位有下列违反政府非税收入管理规定行为之一的，由县级以上人民政府及其财政部门、价格部门或者法律、法规规定的其他部门按照各自职责责令改正，限期补收应当收取的政府非税收入，或者退还违法执收的政府非税收入，由有权机关", none, "依法给予处分"⟩
theorem rule_bfbeabfd8dc9_37 (e : Evidence) :
    (review check_bfbeabfd8dc9_37 e = .supervisorBranch ∨ review check_bfbeabfd8dc9_37 e = .otherBranch) ↔
      identified check_bfbeabfd8dc9_37 e :=
  identified_iff check_bfbeabfd8dc9_37 e
example : tests check_bfbeabfd8dc9_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《浙江省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f199dcfb430a
原文节选
第六十五条（节选）　学校、幼儿园未按本条例规定履行未成年人保护职责，造成未成年人权益受到侵害的，由有权机关责令改正；拒不改正或者情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_ccccba7c81f0_65 : Rule :=
  ⟨"学校、幼儿园未按本条例规定履行未成年人保护职责，造成未成年人权益受到侵害的，由有权机关责令改正；拒不改正或者情节严重的，", none, "依法给予处分"⟩
theorem rule_ccccba7c81f0_65 (e : Evidence) :
    (review check_ccccba7c81f0_65 e = .supervisorBranch ∨ review check_ccccba7c81f0_65 e = .otherBranch) ↔
      identified check_ccccba7c81f0_65 e :=
  identified_iff check_ccccba7c81f0_65 e
example : tests check_ccccba7c81f0_65 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《浙江省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178d989bba61e70
原文节选
第四十三条（节选）　违反本条例第十六条规定，截留、挪用、私分、拖欠临时用地补偿费的，由有权机关责令改正，退还有关款项；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_2076f8be197a_43 : Rule :=
  ⟨"违反本条例第十六条规定，截留、挪用、私分、拖欠临时用地补偿费的，由有权机关责令改正，退还有关款项；", none, "依法给予处分"⟩
theorem rule_2076f8be197a_43 (e : Evidence) :
    (review check_2076f8be197a_43 e = .supervisorBranch ∨ review check_2076f8be197a_43 e = .otherBranch) ↔
      identified check_2076f8be197a_43 e :=
  identified_iff check_2076f8be197a_43 e
example : tests check_2076f8be197a_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
