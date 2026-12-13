import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《贵州省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019300ca198d4700
原文节选
第六十五条（节选）　县级以上人民政府及其有关部门有以下情形之一的，由上级人民政府及其有关部门责令限期改正；情节严重或者逾期不改正的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
处分对象与直接责任核对
-/
def check_a3325c4dc336_65 : Rule :=
  ⟨"县级以上人民政府及其有关部门有以下情形之一的，由上级人民政府及其有关部门责令限期改正；情节严重或者逾期不改正的，", none, "依法给予行政处分"⟩
theorem rule_a3325c4dc336_65 (e : Evidence) :
    (review check_a3325c4dc336_65 e = .supervisorBranch ∨ review check_a3325c4dc336_65 e = .otherBranch) ↔
      identified check_a3325c4dc336_65 e :=
  identified_iff check_a3325c4dc336_65 e
example : tests check_a3325c4dc336_65 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《贵州省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818186266fdc01862b11a61310bc
原文节选
第七十条（节选）　各级人民政府及其有关部门在乡村振兴促进工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_3d4c7a530326_70 : Rule :=
  ⟨"各级人民政府及其有关部门在乡村振兴促进工作中不履行或者不正确履行职责的，依照法律法规和国家有关规定追究责任，", none, "依法给予处分"⟩
theorem rule_3d4c7a530326_70 (e : Evidence) :
    (review check_3d4c7a530326_70 e = .supervisorBranch ∨ review check_3d4c7a530326_70 e = .otherBranch) ↔
      identified check_3d4c7a530326_70 e :=
  identified_iff check_3d4c7a530326_70 e
example : tests check_3d4c7a530326_70 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《贵州省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b329dd15761e
原文节选
第六十五条（节选）　国家机关未依照本条例规定履行职责的，上级机关，主管部门，任免机关、单位或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_b2202d0dd9e2_65 : Rule :=
  ⟨"国家机关未依照本条例规定履行职责的，上级机关，主管部门，任免机关、单位或者监察机关", none, "依法给予处分"⟩
theorem rule_b2202d0dd9e2_65 (e : Evidence) :
    (review check_b2202d0dd9e2_65 e = .supervisorBranch ∨ review check_b2202d0dd9e2_65 e = .otherBranch) ↔
      identified check_b2202d0dd9e2_65 e :=
  identified_iff check_b2202d0dd9e2_65 e
example : tests check_b2202d0dd9e2_65 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《贵州省农村供水条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ecabc3a2d3867
原文节选
第四十一条（节选）　各级人民政府及其有关部门的工作人员未依照本条例规定履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_3d1bfafba0a0_41 : Rule :=
  ⟨"各级人民政府及其有关部门的工作人员未依照本条例规定履行职责的，", none, "依法给予处分"⟩
theorem rule_3d1bfafba0a0_41 (e : Evidence) :
    (review check_3d1bfafba0a0_41 e = .supervisorBranch ∨ review check_3d1bfafba0a0_41 e = .otherBranch) ↔
      identified check_3d1bfafba0a0_41 e :=
  identified_iff check_3d1bfafba0a0_41 e
example : tests check_3d1bfafba0a0_41 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《贵州省动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b66b9aac09c8
原文节选
第四十二条（节选）　各级人民政府及其工作人员未依照本条例规定履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_77cfc6987009_42 : Rule :=
  ⟨"各级人民政府及其工作人员未依照本条例规定履行职责的，", none, "依法给予处分"⟩
theorem rule_77cfc6987009_42 (e : Evidence) :
    (review check_77cfc6987009_42 e = .supervisorBranch ∨ review check_77cfc6987009_42 e = .otherBranch) ↔
      identified check_77cfc6987009_42 e :=
  identified_iff check_77cfc6987009_42 e
example : tests check_77cfc6987009_42 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第八十三条（节选）　在扶贫对象精准识别工作中不作为、乱作为，未按照规定程序及时将符合条件的农村居民纳入扶贫对象或者故意将不符合条件的农村居民纳入扶贫对象的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_fbfe4831ebdb_83 : Rule :=
  ⟨"在扶贫对象精准识别工作中不作为、乱作为，未按照规定程序及时将符合条件的农村居民纳入扶贫对象或者故意将不符合条件的农村居民纳入扶贫对象的，", none, "依法给予处分"⟩
theorem rule_fbfe4831ebdb_83 (e : Evidence) :
    (review check_fbfe4831ebdb_83 e = .supervisorBranch ∨ review check_fbfe4831ebdb_83 e = .otherBranch) ↔
      identified check_fbfe4831ebdb_83 e :=
  identified_iff check_fbfe4831ebdb_83 e
example : tests check_fbfe4831ebdb_83 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《贵州省大扶贫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c3f44e04de
原文节选
第八十四条（节选）　违反本条例第四十八条第二款规定，不符合财政涉农资金整合条件进行资金整合或者整合资金未用于扶贫开发的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_fbfe4831ebdb_84 : Rule :=
  ⟨"违反本条例第四十八条第二款规定，不符合财政涉农资金整合条件进行资金整合或者整合资金未用于扶贫开发的，", none, "依法给予处分"⟩
theorem rule_fbfe4831ebdb_84 (e : Evidence) :
    (review check_fbfe4831ebdb_84 e = .supervisorBranch ∨ review check_fbfe4831ebdb_84 e = .otherBranch) ↔
      identified check_fbfe4831ebdb_84 e :=
  identified_iff check_fbfe4831ebdb_84 e
example : tests check_fbfe4831ebdb_84 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《贵州省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7be830895
原文节选
第四十一条（节选）　对违反国家财政制度、财务制度，挪用、克扣、截留用于民族自治地方经费的，责令限期归还，并依法对直接负责的主管人员和其他直接责任人员给予行政处分。
处分对象与直接责任核对
-/
def check_3c5c2a096c79_41 : Rule :=
  ⟨"对违反国家财政制度、财务制度，挪用、克扣、截留用于民族自治地方经费的，责令限期归还，并依法", none, "给予行政处分"⟩
theorem rule_3c5c2a096c79_41 (e : Evidence) :
    (review check_3c5c2a096c79_41 e = .supervisorBranch ∨ review check_3c5c2a096c79_41 e = .otherBranch) ↔
      identified check_3c5c2a096c79_41 e :=
  identified_iff check_3c5c2a096c79_41 e
example : tests check_3c5c2a096c79_41 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《贵州省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c10676a15fc1
原文节选
第五十一条（节选）　违反本条例第十九条至第二十九条规定的，由县级以上人民政府有关部门责令改正，依法予以处罚；拒不改正的，对单位予以公开曝光，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_0b7bbd2bd614_51 : Rule :=
  ⟨"违反本条例第十九条至第二十九条规定的，由县级以上人民政府有关部门责令改正，依法予以处罚；拒不改正的，对单位予以公开曝光，", none, "依法给予处分"⟩
theorem rule_0b7bbd2bd614_51 (e : Evidence) :
    (review check_0b7bbd2bd614_51 e = .supervisorBranch ∨ review check_0b7bbd2bd614_51 e = .otherBranch) ↔
      identified check_0b7bbd2bd614_51 e :=
  identified_iff check_0b7bbd2bd614_51 e
example : tests check_0b7bbd2bd614_51 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《贵州省森林条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a7d103cd0571
原文节选
第二十六条（节选）　违反森林法规，超过批准的年采伐限额发放林木采伐许可证或者超越职权发放林木采伐许可证、补办林木采伐许可证的以及未实施林木采伐检查监督或者实施不力导致滥伐林木的，对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_b2061f3dfb25_26 : Rule :=
  ⟨"违反森林法规，超过批准的年采伐限额发放林木采伐许可证或者超越职权发放林木采伐许可证、补办林木采伐许可证的以及未实施林木采伐检查监督或者实施不力导致滥伐林木的，", none, "给予处分"⟩
theorem rule_b2061f3dfb25_26 (e : Evidence) :
    (review check_b2061f3dfb25_26 e = .supervisorBranch ∨ review check_b2061f3dfb25_26 e = .otherBranch) ↔
      identified check_b2061f3dfb25_26 e :=
  identified_iff check_b2061f3dfb25_26 e
example : tests check_b2061f3dfb25_26 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《贵州省石油天然气管道建设和保护条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3a4d0182f849e498235c
原文节选
第三十五条（节选）　国家机关及其工作人员未按照本条例履行监督管理职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的，由上级机关、主管部门、任免机关、单位或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_6e85c9b5517a_35 : Rule :=
  ⟨"国家机关及其工作人员未按照本条例履行监督管理职责或者有其他滥用职权、玩忽职守、徇私舞弊行为的，由上级机关、主管部门、任免机关、单位或者监察机关责令改正，", none, "依法给予处分"⟩
theorem rule_6e85c9b5517a_35 (e : Evidence) :
    (review check_6e85c9b5517a_35 e = .supervisorBranch ∨ review check_6e85c9b5517a_35 e = .otherBranch) ↔
      identified check_6e85c9b5517a_35 e :=
  identified_iff check_6e85c9b5517a_35 e
example : tests check_6e85c9b5517a_35 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《贵州省红色资源保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193bf0bf58814aa
原文节选
第四十三条（节选）　违反本条例规定，不履行红色资源保护管理法定职责的，由有关主管部门责令改正；拒不改正或者造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_de3c6091d0b1_43 : Rule :=
  ⟨"违反本条例规定，不履行红色资源保护管理法定职责的，由有关主管部门责令改正；拒不改正或者造成严重后果的，", none, "依法给予处分"⟩
theorem rule_de3c6091d0b1_43 (e : Evidence) :
    (review check_de3c6091d0b1_43 e = .supervisorBranch ∨ review check_de3c6091d0b1_43 e = .otherBranch) ↔
      identified check_de3c6091d0b1_43 e :=
  identified_iff check_de3c6091d0b1_43 e
example : tests check_de3c6091d0b1_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第三十九条（节选）　违反本条例第十二条第二款规定，县级以上人民政府有关部门未按照与统计机构协商确定的期限向统计基本单位名录库提供更新维护所需要的行政记录资料及其变动情况的，由本级人民政府或者上级人民政府统计机构责令改正，予以通报；拒不改正的，由任免机关或者监察机关对其直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_5cb2b48239ab_39 : Rule :=
  ⟨"违反本条例第十二条第二款规定，县级以上人民政府有关部门未按照与统计机构协商确定的期限向统计基本单位名录库提供更新维护所需要的行政记录资料及其变动情况的，由本级人民政府或者上级人民政府统计机构责令改正，予以通报；拒不改正的，由任免机关或者监察机关", none, "依法给予处分"⟩
theorem rule_5cb2b48239ab_39 (e : Evidence) :
    (review check_5cb2b48239ab_39 e = .supervisorBranch ∨ review check_5cb2b48239ab_39 e = .otherBranch) ↔
      identified check_5cb2b48239ab_39 e :=
  identified_iff check_5cb2b48239ab_39 e
example : tests check_5cb2b48239ab_39 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《贵州省统计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282b707b6e6e
原文节选
第四十四条（节选）　县级以上人民政府统计机构、有关部门未及时查处统计违法案件，或者对违规干预统计工作不记录在案的，由任免机关或者监察机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_5cb2b48239ab_44 : Rule :=
  ⟨"县级以上人民政府统计机构、有关部门未及时查处统计违法案件，或者对违规干预统计工作不记录在案的，由任免机关或者监察机关", none, "依法给予处分"⟩
theorem rule_5cb2b48239ab_44 (e : Evidence) :
    (review check_5cb2b48239ab_44 e = .supervisorBranch ∨ review check_5cb2b48239ab_44 e = .otherBranch) ↔
      identified check_5cb2b48239ab_44 e :=
  identified_iff check_5cb2b48239ab_44 e
example : tests check_5cb2b48239ab_44 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第七十六条（节选）　赤水河流域县级以上人民政府有关部门及其工作人员未履行赤水河流域保护职责的，由本级人民政府或者上级主管部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_346715be7abf_76 : Rule :=
  ⟨"赤水河流域县级以上人民政府有关部门及其工作人员未履行赤水河流域保护职责的，由本级人民政府或者上级主管部门责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_346715be7abf_76 (e : Evidence) :
    (review check_346715be7abf_76 e = .supervisorBranch ∨ review check_346715be7abf_76 e = .otherBranch) ↔
      identified check_346715be7abf_76 e :=
  identified_iff check_346715be7abf_76 e
example : tests check_346715be7abf_76 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《贵州省赤水河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05aea64f81575
原文节选
第七十七条（节选）　赤水河流域县级以上人民政府及其有关部门违反本条例第二十二条第一款规定或者批准、引进法律、法规和本条例禁止的项目的，责令改正，予以通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_346715be7abf_77 : Rule :=
  ⟨"赤水河流域县级以上人民政府及其有关部门违反本条例第二十二条第一款规定或者批准、引进法律、法规和本条例禁止的项目的，责令改正，予以通报批评，", none, "依法给予处分"⟩
theorem rule_346715be7abf_77 (e : Evidence) :
    (review check_346715be7abf_77 e = .supervisorBranch ∨ review check_346715be7abf_77 e = .otherBranch) ↔
      identified check_346715be7abf_77 e :=
  identified_iff check_346715be7abf_77 e
example : tests check_346715be7abf_77 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
