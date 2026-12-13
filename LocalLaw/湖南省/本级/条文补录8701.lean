import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第三十条（节选）　违反本条例第七条规定，未按程序审批、拒不执行或者擅自变更风景名胜区总体规划、详细规划或者专项规划的，由南岳区人民政府或者上级人民政府责令停止违法行为，限期改正；对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_2190882a59d1_30 : Rule :=
  ⟨"违反本条例第七条规定，未按程序审批、拒不执行或者擅自变更风景名胜区总体规划、详细规划或者专项规划的，由南岳区人民政府或者上级人民政府责令停止违法行为，限期改正；", none, "依法给予行政处分"⟩
theorem rule_2190882a59d1_30 (e : Evidence) :
    (review check_2190882a59d1_30 e = .supervisorBranch ∨ review check_2190882a59d1_30 e = .otherBranch) ↔
      identified check_2190882a59d1_30 e :=
  identified_iff check_2190882a59d1_30 e
example : tests check_2190882a59d1_30 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖南省大中型水库移民条例》
https://flk.npc.gov.cn/detail?id=ff8081817b9fa4e9017baaea56020eeb
原文节选
第五十条（节选）　违反本条例规定，库区或者移民安置区人民政府侵占、截留、滞留、挪用移民资金的，由其上级人民政府责令改正；对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_154248f7cd84_50 : Rule :=
  ⟨"违反本条例规定，库区或者移民安置区人民政府侵占、截留、滞留、挪用移民资金的，由其上级人民政府责令改正；", none, "依法给予行政处分"⟩
theorem rule_154248f7cd84_50 (e : Evidence) :
    (review check_154248f7cd84_50 e = .supervisorBranch ∨ review check_154248f7cd84_50 e = .otherBranch) ↔
      identified check_154248f7cd84_50 e :=
  identified_iff check_154248f7cd84_50 e
example : tests check_154248f7cd84_50 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文节选
第三十五条（节选）　县级以上人民政府和其他有关国家机关在各自职责范围内，对下列行为进行查处，并对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_9df1f1e7481e_35 : Rule :=
  ⟨"县级以上人民政府和其他有关国家机关在各自职责范围内，对下列行为进行查处，并", none, "依法给予处分"⟩
theorem rule_9df1f1e7481e_35 (e : Evidence) :
    (review check_9df1f1e7481e_35 e = .supervisorBranch ∨ review check_9df1f1e7481e_35 e = .otherBranch) ↔
      identified check_9df1f1e7481e_35 e :=
  identified_iff check_9df1f1e7481e_35 e
example : tests check_9df1f1e7481e_35 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖南省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018acf8d8f584584
原文节选
第二十三条（节选）　各级人民政府、有关部门及其工作人员未依照本办法规定履行职责的，由有权机关责令改正，通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_44f9854dd5e5_23 : Rule :=
  ⟨"各级人民政府、有关部门及其工作人员未依照本办法规定履行职责的，由有权机关责令改正，通报批评，", none, "依法给予处分"⟩
theorem rule_44f9854dd5e5_23 (e : Evidence) :
    (review check_44f9854dd5e5_23 e = .supervisorBranch ∨ review check_44f9854dd5e5_23 e = .otherBranch) ↔
      identified check_44f9854dd5e5_23 e :=
  identified_iff check_44f9854dd5e5_23 e
example : tests check_44f9854dd5e5_23 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第五十九条（节选）　各级人民政府或者县级以上人民政府有关部门违反消防法律、法规规定，未履行下列消防工作职责的，分别由上级人民政府、本级人民政府或者监察机关予以通报，责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分：
处分对象与直接责任核对
-/
def check_043552042f00_59 : Rule :=
  ⟨"各级人民政府或者县级以上人民政府有关部门违反消防法律、法规规定，未履行下列消防工作职责的，分别由上级人民政府、本级人民政府或者监察机关予以通报，责令限期改正；情节严重的，", none, "依法给予行政处分"⟩
theorem rule_043552042f00_59 (e : Evidence) :
    (review check_043552042f00_59 e = .supervisorBranch ∨ review check_043552042f00_59 e = .otherBranch) ↔
      identified check_043552042f00_59 e :=
  identified_iff check_043552042f00_59 e
example : tests check_043552042f00_59 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第六十六条（节选）　违反本办法第三十九条规定，消防控制室未实行二十四小时值班的，对其直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_043552042f00_66 : Rule :=
  ⟨"违反本办法第三十九条规定，消防控制室未实行二十四小时值班的，", none, "依法给予处分"⟩
theorem rule_043552042f00_66 (e : Evidence) :
    (review check_043552042f00_66 e = .supervisorBranch ∨ review check_043552042f00_66 e = .otherBranch) ↔
      identified check_043552042f00_66 e :=
  identified_iff check_043552042f00_66 e
example : tests check_043552042f00_66 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第三十七条（节选）　承担保护老年人合法权益职责的政府相关部门不履行相应职责的，由本级人民政府责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_7771e2965c12_37 : Rule :=
  ⟨"承担保护老年人合法权益职责的政府相关部门不履行相应职责的，由本级人民政府责令改正，", none, "依法给予处分"⟩
theorem rule_7771e2965c12_37 (e : Evidence) :
    (review check_7771e2965c12_37 e = .supervisorBranch ∨ review check_7771e2965c12_37 e = .otherBranch) ↔
      identified check_7771e2965c12_37 e :=
  identified_iff check_7771e2965c12_37 e
example : tests check_7771e2965c12_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第二十五条（节选）　行政部门不履行预防未成年人犯罪法和本办法规定的职责，情节严重的，对直接负责的主管人员和其他直接责任人员依法给予行政处分。
处分对象与直接责任核对
-/
def check_edab4d55ca21_25 : Rule :=
  ⟨"行政部门不履行预防未成年人犯罪法和本办法规定的职责，情节严重的，", none, "依法给予行政处分"⟩
theorem rule_edab4d55ca21_25 (e : Evidence) :
    (review check_edab4d55ca21_25 e = .supervisorBranch ∨ review check_edab4d55ca21_25 e = .otherBranch) ↔
      identified check_edab4d55ca21_25 e :=
  identified_iff check_edab4d55ca21_25 e
example : tests check_edab4d55ca21_25 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第二十八条（节选）　幼儿园、中小学等学校违反本条例第十九条、第二十条规定，不履行家庭教育指导服务职责的，由县级人民政府教育部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_1a7c0d9fe3ff_28 : Rule :=
  ⟨"幼儿园、中小学等学校违反本条例第十九条、第二十条规定，不履行家庭教育指导服务职责的，由县级人民政府教育部门责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_1a7c0d9fe3ff_28 (e : Evidence) :
    (review check_1a7c0d9fe3ff_28 e = .supervisorBranch ∨ review check_1a7c0d9fe3ff_28 e = .otherBranch) ↔
      identified check_1a7c0d9fe3ff_28 e :=
  identified_iff check_1a7c0d9fe3ff_28 e
example : tests check_1a7c0d9fe3ff_28 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第三十六条（节选）　违反崀山风景名胜区规划批准建设项目的，批准文件无效，由批准机关依法赔偿建设单位的损失，对直接负责的主管人员和其他直接责任人员，依法给予行政处分。
处分对象与直接责任核对
-/
def check_a7a7aa1d3ac1_36 : Rule :=
  ⟨"违反崀山风景名胜区规划批准建设项目的，批准文件无效，由批准机关依法赔偿建设单位的损失，", none, "依法给予行政处分"⟩
theorem rule_a7a7aa1d3ac1_36 (e : Evidence) :
    (review check_a7a7aa1d3ac1_36 e = .supervisorBranch ∨ review check_a7a7aa1d3ac1_36 e = .otherBranch) ↔
      identified check_a7a7aa1d3ac1_36 e :=
  identified_iff check_a7a7aa1d3ac1_36 e
example : tests check_a7a7aa1d3ac1_36 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第三十九条（节选）　机关、团体、企业事业单位拒不接收按规定退回的不合格新兵的，由当地人民政府责令接收；情节严重的，对直接负责的主管人员和其他直接责任人员给予行政处分。
处分对象与直接责任核对
-/
def check_aee67845f267_39 : Rule :=
  ⟨"机关、团体、企业事业单位拒不接收按规定退回的不合格新兵的，由当地人民政府责令接收；情节严重的，", none, "给予行政处分"⟩
theorem rule_aee67845f267_39 (e : Evidence) :
    (review check_aee67845f267_39 e = .supervisorBranch ∨ review check_aee67845f267_39 e = .otherBranch) ↔
      identified check_aee67845f267_39 e :=
  identified_iff check_aee67845f267_39 e
example : tests check_aee67845f267_39 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《湖南省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e7f514ee4
原文节选
第三十六条（节选）　违反本条例第二十六条第二款、第二十七条规定的，由其所在单位或者上级主管机关、监察机关责令限期改正，退还所收费用或者财产；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_416b856e0530_36 : Rule :=
  ⟨"违反本条例第二十六条第二款、第二十七条规定的，由其所在单位或者上级主管机关、监察机关责令限期改正，退还所收费用或者财产；情节严重的，", none, "依法给予处分"⟩
theorem rule_416b856e0530_36 (e : Evidence) :
    (review check_416b856e0530_36 e = .supervisorBranch ∨ review check_416b856e0530_36 e = .otherBranch) ↔
      identified check_416b856e0530_36 e :=
  identified_iff check_416b856e0530_36 e
example : tests check_416b856e0530_36 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
