import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《青岛市中小学校规划建设和校舍场地管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127df3da91e19
原文节选
第三十三条（节选）　中小学校违反本办法第二十一条、第二十二条、第二十三条、第二十四条第一款、第二十八条规定的，由市、区（市）教育行政部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_ac34d7313b31_33 : Rule :=
  ⟨"中小学校违反本办法第二十一条、第二十二条、第二十三条、第二十四条第一款、第二十八条规定的，由市、区（市）教育行政部门责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_ac34d7313b31_33 (e : Evidence) :
    (review check_ac34d7313b31_33 e = .supervisorBranch ∨ review check_ac34d7313b31_33 e = .otherBranch) ↔
      identified check_ac34d7313b31_33 e :=
  identified_iff check_ac34d7313b31_33 e
example : tests check_ac34d7313b31_33 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《青岛市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfdcbf075ecd
原文节选
第七十四条（节选）　政府有关部门违反本条例第四十四条第三款、第六十七条第二款、第七十一条第一款规定的，由本级人民政府或者上级人民政府有关部门依据职权责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_01de1bcc0d36_74 : Rule :=
  ⟨"政府有关部门违反本条例第四十四条第三款、第六十七条第二款、第七十一条第一款规定的，由本级人民政府或者上级人民政府有关部门依据职权责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_01de1bcc0d36_74 (e : Evidence) :
    (review check_01de1bcc0d36_74 e = .supervisorBranch ∨ review check_01de1bcc0d36_74 e = .otherBranch) ↔
      identified check_01de1bcc0d36_74 e :=
  identified_iff check_01de1bcc0d36_74 e
example : tests check_01de1bcc0d36_74 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《青岛市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cafa18f8e2b6d
原文节选
第四十条（节选）　综合行政执法部门、有关行政管理部门违反本条例规定，拒不履行执法协作职责的，由本级人民政府或者有关机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_606dcbaa7d03_40 : Rule :=
  ⟨"综合行政执法部门、有关行政管理部门违反本条例规定，拒不履行执法协作职责的，由本级人民政府或者有关机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_606dcbaa7d03_40 (e : Evidence) :
    (review check_606dcbaa7d03_40 e = .supervisorBranch ∨ review check_606dcbaa7d03_40 e = .otherBranch) ↔
      identified check_606dcbaa7d03_40 e :=
  identified_iff check_606dcbaa7d03_40 e
example : tests check_606dcbaa7d03_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文节选
第二十四条（节选）　海洋主管部门或者其他对海岛保护负有监督管理职责的部门，发现违法行为或者接到对违法行为的举报后不依法予以查处，或者有其他未依法履行职责的行为的，由本级人民政府或者上一级人民政府有关主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_73d64131dfb5_24 : Rule :=
  ⟨"海洋主管部门或者其他对海岛保护负有监督管理职责的部门，发现违法行为或者接到对违法行为的举报后不依法予以查处，或者有其他未依法履行职责的行为的，由本级人民政府或者上一级人民政府有关主管部门责令改正，", none, "依法给予处分"⟩
theorem rule_73d64131dfb5_24 (e : Evidence) :
    (review check_73d64131dfb5_24 e = .supervisorBranch ∨ review check_73d64131dfb5_24 e = .otherBranch) ↔
      identified check_73d64131dfb5_24 e :=
  identified_iff check_73d64131dfb5_24 e
example : tests check_73d64131dfb5_24 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《青岛市无居民海岛管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb313a057d3a
原文节选
第三十条（节选）　无权批准开发利用无居民海岛而批准，超越批准权限批准开发利用无居民海岛，或者违反海岛保护规划批准开发利用无居民海岛的，批准文件无效；对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_73d64131dfb5_30 : Rule :=
  ⟨"无权批准开发利用无居民海岛而批准，超越批准权限批准开发利用无居民海岛，或者违反海岛保护规划批准开发利用无居民海岛的，批准文件无效；", none, "依法给予处分"⟩
theorem rule_73d64131dfb5_30 (e : Evidence) :
    (review check_73d64131dfb5_30 e = .supervisorBranch ∨ review check_73d64131dfb5_30 e = .otherBranch) ↔
      identified check_73d64131dfb5_30 e :=
  identified_iff check_73d64131dfb5_30 e
example : tests check_73d64131dfb5_30 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《青岛市突发事件应对条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282af61b6dea
原文节选
第四十五条（节选）　有关行政机关及其工作人员违反本条例规定，有下列情形之一的，由其上级行政机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_4cd48f082797_45 : Rule :=
  ⟨"有关行政机关及其工作人员违反本条例规定，有下列情形之一的，由其上级行政机关责令改正，", none, "依法给予处分"⟩
theorem rule_4cd48f082797_45 (e : Evidence) :
    (review check_4cd48f082797_45 e = .supervisorBranch ∨ review check_4cd48f082797_45 e = .otherBranch) ↔
      identified check_4cd48f082797_45 e :=
  identified_iff check_4cd48f082797_45 e
example : tests check_4cd48f082797_45 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
