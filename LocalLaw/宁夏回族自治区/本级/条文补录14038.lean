import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《宁夏回族自治区供热条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a2a1095cc1b0c
原文节选
第六十一条（节选）　县级以上人民政府及其供热主管部门和其他有关部门，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_99fc5d1f9424_61 : Rule :=
  ⟨"县级以上人民政府及其供热主管部门和其他有关部门，有下列行为之一的，", none, "依法给予处分"⟩
theorem rule_99fc5d1f9424_61 (e : Evidence) :
    (review check_99fc5d1f9424_61 e = .supervisorBranch ∨ review check_99fc5d1f9424_61 e = .otherBranch) ↔
      identified check_99fc5d1f9424_61 e :=
  identified_iff check_99fc5d1f9424_61 e
example : tests check_99fc5d1f9424_61 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宁夏回族自治区全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40175ffa740462877
原文节选
第三十条（节选）　违反本条例规定，有下列行为之一的，由有关机关责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_3627bc34ca93_30 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由有关机关责令限期改正，", none, "依法给予处分"⟩
theorem rule_3627bc34ca93_30 (e : Evidence) :
    (review check_3627bc34ca93_30 e = .supervisorBranch ∨ review check_3627bc34ca93_30 e = .otherBranch) ↔
      identified check_3627bc34ca93_30 e :=
  identified_iff check_3627bc34ca93_30 e
example : tests check_3627bc34ca93_30 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宁夏回族自治区国土空间规划条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01940711dd8226be
原文节选
第六十七条（节选）　乡镇人民政府或者县级以上人民政府自然资源主管部门有下列情形之一的，由本级人民政府、上级人民政府自然资源主管部门或者监察机关依据职权责令改正，通报批评；对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_2621b1950e60_67 : Rule :=
  ⟨"乡镇人民政府或者县级以上人民政府自然资源主管部门有下列情形之一的，由本级人民政府、上级人民政府自然资源主管部门或者监察机关依据职权责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_2621b1950e60_67 (e : Evidence) :
    (review check_2621b1950e60_67 e = .supervisorBranch ∨ review check_2621b1950e60_67 e = .otherBranch) ↔
      identified check_2621b1950e60_67 e :=
  identified_iff check_2621b1950e60_67 e
example : tests check_2621b1950e60_67 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宁夏回族自治区土地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0184a8fdcbef3bfd
原文节选
第六十三条（节选）　各级人民政府和自然资源、农业农村等有关部门及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_ff1f1d0a0ad6_63 : Rule :=
  ⟨"各级人民政府和自然资源、农业农村等有关部门及其工作人员有下列行为之一的，", none, "依法给予处分"⟩
theorem rule_ff1f1d0a0ad6_63 (e : Evidence) :
    (review check_ff1f1d0a0ad6_63 e = .supervisorBranch ∨ review check_ff1f1d0a0ad6_63 e = .otherBranch) ↔
      identified check_ff1f1d0a0ad6_63 e :=
  identified_iff check_ff1f1d0a0ad6_63 e
example : tests check_ff1f1d0a0ad6_63 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宁夏回族自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284bbe170a91
原文节选
第四十三条（节选）　违反本办法规定，有下列行为之一的，由有关主管部门责令改正，并依法对直接负责的主管人员和其他直接责任人员给予处分：
处分对象与直接责任核对
-/
def check_fba39083c630_43 : Rule :=
  ⟨"违反本办法规定，有下列行为之一的，由有关主管部门责令改正，并依法", none, "给予处分"⟩
theorem rule_fba39083c630_43 (e : Evidence) :
    (review check_fba39083c630_43 e = .supervisorBranch ∨ review check_fba39083c630_43 e = .otherBranch) ↔
      identified check_fba39083c630_43 e :=
  identified_iff check_fba39083c630_43 e
example : tests check_fba39083c630_43 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宁夏回族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c7469127608d5
原文节选
第三十七条（节选）　县级以上人民政府民政部门和其他有关部门及其工作人员有下列情形之一的，依法责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_2ee503995010_37 : Rule :=
  ⟨"县级以上人民政府民政部门和其他有关部门及其工作人员有下列情形之一的，依法责令改正，", none, "依法给予处分"⟩
theorem rule_2ee503995010_37 (e : Evidence) :
    (review check_2ee503995010_37 e = .supervisorBranch ∨ review check_2ee503995010_37 e = .otherBranch) ↔
      identified check_2ee503995010_37 e :=
  identified_iff check_2ee503995010_37 e
example : tests check_2ee503995010_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宁夏回族自治区抗旱防汛条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf43400f27
原文节选
第三十八条（节选）　违反本条例规定，有下列行为之一的，由所在单位或者上级主管部门、监察机关责令改正；对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_d4cfe08f06ad_38 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，由所在单位或者上级主管部门、监察机关责令改正；", none, "依法给予处分"⟩
theorem rule_d4cfe08f06ad_38 (e : Evidence) :
    (review check_d4cfe08f06ad_38 e = .supervisorBranch ∨ review check_d4cfe08f06ad_38 e = .otherBranch) ↔
      identified check_d4cfe08f06ad_38 e :=
  identified_iff check_d4cfe08f06ad_38 e
example : tests check_d4cfe08f06ad_38 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宁夏回族自治区教育督导条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cde67d0de9
原文节选
第二十三条（节选）　被督导单位及其工作人员有本条例第十九条规定情形之一的，对直接负责的主管人员和其他直接责任人员，由其主管部门依法给予行政处分；
处分对象及实施权限核对
-/
def check_333fa1257d65_23 : Rule :=
  ⟨"被督导单位及其工作人员有本条例第十九条规定情形之一的，", some "由其主管部门", "依法给予行政处分"⟩
theorem rule_333fa1257d65_23 (e : Evidence) :
    (review check_333fa1257d65_23 e = .supervisorBranch ∨ review check_333fa1257d65_23 e = .otherBranch) ↔
      identified check_333fa1257d65_23 e :=
  identified_iff check_333fa1257d65_23 e
example : tests check_333fa1257d65_23 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending] := by rfl

/- 《宁夏回族自治区数据条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b30c926346373
原文节选
第五十六条（节选）　公共管理和公共服务机构违反本条例规定，有下列行为之一的，由数据主管部门责令改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_a517d136b85e_56 : Rule :=
  ⟨"公共管理和公共服务机构违反本条例规定，有下列行为之一的，由数据主管部门责令改正；拒不改正的，", none, "依法给予处分"⟩
theorem rule_a517d136b85e_56 (e : Evidence) :
    (review check_a517d136b85e_56 e = .supervisorBranch ∨ review check_a517d136b85e_56 e = .otherBranch) ↔
      identified check_a517d136b85e_56 e :=
  identified_iff check_a517d136b85e_56 e
example : tests check_a517d136b85e_56 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宁夏回族自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036be46c939c4
原文节选
第五十一条（节选）　生态环境主管部门和其他负有水环境监督管理职责的部门及其工作人员，在水污染防治工作中有下列行为之一的，由其所在单位或者上级机关对直接负责的主管人员和其他直接责任人员依法给予处分：
处分对象与直接责任核对
-/
def check_5481e0afd7a1_51 : Rule :=
  ⟨"生态环境主管部门和其他负有水环境监督管理职责的部门及其工作人员，在水污染防治工作中有下列行为之一的，由其所在单位或者上级机关", none, "依法给予处分"⟩
theorem rule_5481e0afd7a1_51 (e : Evidence) :
    (review check_5481e0afd7a1_51 e = .supervisorBranch ∨ review check_5481e0afd7a1_51 e = .otherBranch) ↔
      identified check_5481e0afd7a1_51 e :=
  identified_iff check_5481e0afd7a1_51 e
example : tests check_5481e0afd7a1_51 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宁夏回族自治区水资源管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d7259da70c4
原文节选
第三十七条（节选）　县级以上人民政府水行政主管部门和其他有关主管部门及其工作人员，有下列情形之一的，对直接负责的主管人员和其他直接责任人员予以处分；
处分对象与直接责任核对
-/
def check_6c459d7cdb52_37 : Rule :=
  ⟨"县级以上人民政府水行政主管部门和其他有关主管部门及其工作人员，有下列情形之一的，", none, "予以处分"⟩
theorem rule_6c459d7cdb52_37 (e : Evidence) :
    (review check_6c459d7cdb52_37 e = .supervisorBranch ∨ review check_6c459d7cdb52_37 e = .otherBranch) ↔
      identified check_6c459d7cdb52_37 e :=
  identified_iff check_6c459d7cdb52_37 e
example : tests check_6c459d7cdb52_37 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宁夏回族自治区生态保护红线管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d725a1170c9
原文节选
第三十条（节选）　县级以上人民政府及其有关部门的工作人员在生态保护红线工作中有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_b3316b2921b1_30 : Rule :=
  ⟨"县级以上人民政府及其有关部门的工作人员在生态保护红线工作中有下列情形之一的，", none, "依法给予处分"⟩
theorem rule_b3316b2921b1_30 (e : Evidence) :
    (review check_b3316b2921b1_30 e = .supervisorBranch ∨ review check_b3316b2921b1_30 e = .otherBranch) ↔
      identified check_b3316b2921b1_30 e :=
  identified_iff check_b3316b2921b1_30 e
example : tests check_b3316b2921b1_30 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《宁夏回族自治区防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284442b003b3
原文节选
第四十六条（节选）　地震灾区的县级以上人民政府迟报、谎报、瞒报地震震情、灾情等信息的，由上级人民政府责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_32d46db29ecb_46 : Rule :=
  ⟨"地震灾区的县级以上人民政府迟报、谎报、瞒报地震震情、灾情等信息的，由上级人民政府责令改正；", none, "依法给予处分"⟩
theorem rule_32d46db29ecb_46 (e : Evidence) :
    (review check_32d46db29ecb_46 e = .supervisorBranch ∨ review check_32d46db29ecb_46 e = .otherBranch) ↔
      identified check_32d46db29ecb_46 e :=
  identified_iff check_32d46db29ecb_46 e
example : tests check_32d46db29ecb_46 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
