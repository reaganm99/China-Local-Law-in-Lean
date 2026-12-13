import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《陕西省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c328040221284
原文节选
第六十条（节选）　违反本条例规定，市、县（区）人民政府相关部门未按照保护规划的要求或者未按照法定程序履行本条例第三十三条、第四十三条、第四十四条规定的审批职责的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_d3e0ed22b841_60 : Rule :=
  ⟨"违反本条例规定，市、县（区）人民政府相关部门未按照保护规划的要求或者未按照法定程序履行本条例第三十三条、第四十三条、第四十四条规定的审批职责的，由本级人民政府或者上级人民政府有关部门责令改正，通报批评；", none, "依法给予处分"⟩
theorem rule_d3e0ed22b841_60 (e : Evidence) :
    (review check_d3e0ed22b841_60 e = .supervisorBranch ∨ review check_d3e0ed22b841_60 e = .otherBranch) ↔
      identified check_d3e0ed22b841_60 e :=
  identified_iff check_d3e0ed22b841_60 e
example : tests check_d3e0ed22b841_60 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《陕西省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c4f9cfc8f2e20
原文节选
第四十六条（节选）　学校违反本办法第九条第二款、第十三条第一款、第二十一条第一款、第二十四条、第三十七条、第三十八条规定的，由县（市、区）教育行政部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_d267e6151080_46 : Rule :=
  ⟨"学校违反本办法第九条第二款、第十三条第一款、第二十一条第一款、第二十四条、第三十七条、第三十八条规定的，由县（市、区）教育行政部门责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_d267e6151080_46 (e : Evidence) :
    (review check_d267e6151080_46 e = .supervisorBranch ∨ review check_d267e6151080_46 e = .otherBranch) ↔
      identified check_d267e6151080_46 e :=
  identified_iff check_d267e6151080_46 e
example : tests check_d267e6151080_46 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《陕西省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283f625b7edd
原文节选
第二十一条（节选）　国家机关和具有管理公共事务职能的事业单位、学校、幼儿园及其他教育机构、公共服务单位等违反本办法规定用语用字的，由县级以上人民政府有关行政部门对直接责任人员进行批评教育，并责令限期改正；拒不改正的，予以通报批评，并依法对直接负责的主管人员和其他直接责任人员给予行政处分。
处分对象与直接责任核对
-/
def check_c41f018e438d_21 : Rule :=
  ⟨"国家机关和具有管理公共事务职能的事业单位、学校、幼儿园及其他教育机构、公共服务单位等违反本办法规定用语用字的，由县级以上人民政府有关行政部门对直接责任人员进行批评教育，并责令限期改正；拒不改正的，予以通报批评，并依法", none, "给予行政处分"⟩
theorem rule_c41f018e438d_21 (e : Evidence) :
    (review check_c41f018e438d_21 e = .supervisorBranch ∨ review check_c41f018e438d_21 e = .otherBranch) ↔
      identified check_c41f018e438d_21 e :=
  identified_iff check_c41f018e438d_21 e
example : tests check_c41f018e438d_21 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《陕西省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b0c6afd3ab6
原文节选
第六十三条（节选）　县级以上人民政府及自然资源、农业农村等有关行政主管部门和乡（镇）人民政府、街道办事处及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分；
处分对象与直接责任核对
-/
def check_1882bff3fd14_63 : Rule :=
  ⟨"县级以上人民政府及自然资源、农业农村等有关行政主管部门和乡（镇）人民政府、街道办事处及其工作人员有下列行为之一的，由有权机关", none, "依法给予处分"⟩
theorem rule_1882bff3fd14_63 (e : Evidence) :
    (review check_1882bff3fd14_63 e = .supervisorBranch ∨ review check_1882bff3fd14_63 e = .otherBranch) ↔
      identified check_1882bff3fd14_63 e :=
  identified_iff check_1882bff3fd14_63 e
example : tests check_1882bff3fd14_63 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《陕西省实施《中华人民共和国民营经济促进法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019e7284b7476438
原文节选
第五十九条（节选）　国家公职人员不依法履行法定职责的，由有权机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_5824505e4a11_59 : Rule :=
  ⟨"国家公职人员不依法履行法定职责的，由有权机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_5824505e4a11_59 (e : Evidence) :
    (review check_5824505e4a11_59 e = .supervisorBranch ∨ review check_5824505e4a11_59 e = .otherBranch) ↔
      identified check_5824505e4a11_59 e :=
  identified_iff check_5824505e4a11_59 e
example : tests check_5824505e4a11_59 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第三十九条（节选）　学校违反本办法规定，不履行预防未成年人犯罪工作职责的，由教育等部门责令改正，通报批评；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_77f92a76a749_39 : Rule :=
  ⟨"学校违反本办法规定，不履行预防未成年人犯罪工作职责的，由教育等部门责令改正，通报批评；情节严重的，", none, "依法给予处分"⟩
theorem rule_77f92a76a749_39 (e : Evidence) :
    (review check_77f92a76a749_39 e = .supervisorBranch ∨ review check_77f92a76a749_39 e = .otherBranch) ↔
      identified check_77f92a76a749_39 e :=
  identified_iff check_77f92a76a749_39 e
example : tests check_77f92a76a749_39 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《陕西省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b266ce84b08b1
原文节选
第四十条（节选）　国家机关及其工作人员在预防未成年人犯罪工作中不依法履行职责，由其所在单位或者上级主管部门责令改正；玩忽职守、滥用职权、徇私舞弊的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_77f92a76a749_40 : Rule :=
  ⟨"国家机关及其工作人员在预防未成年人犯罪工作中不依法履行职责，由其所在单位或者上级主管部门责令改正；玩忽职守、滥用职权、徇私舞弊的，", none, "依法给予处分"⟩
theorem rule_77f92a76a749_40 (e : Evidence) :
    (review check_77f92a76a749_40 e = .supervisorBranch ∨ review check_77f92a76a749_40 e = .otherBranch) ↔
      identified check_77f92a76a749_40 e :=
  identified_iff check_77f92a76a749_40 e
example : tests check_77f92a76a749_40 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《陕西省节约能源条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190ed1e3b1126d2
原文节选
第五十条（节选）　负责审批政府投资项目的机关违反本条例规定，对不符合强制性节能标准的项目予以批准建设的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_4c1341e9c87e_50 : Rule :=
  ⟨"负责审批政府投资项目的机关违反本条例规定，对不符合强制性节能标准的项目予以批准建设的，", none, "依法给予处分"⟩
theorem rule_4c1341e9c87e_50 (e : Evidence) :
    (review check_4c1341e9c87e_50 e = .supervisorBranch ∨ review check_4c1341e9c87e_50 e = .otherBranch) ↔
      identified check_4c1341e9c87e_50 e :=
  identified_iff check_4c1341e9c87e_50 e
example : tests check_4c1341e9c87e_50 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《陕西省高新技术产业发展条例》
https://flk.npc.gov.cn/detail?id=ff8081817fbb5c82017fd50637634907
原文节选
第四十七条（节选）　违反本条例规定有下列情形之一的，对直接负责的主管人员和其他直接责任人员依法给予行政处分；
处分对象与直接责任核对
-/
def check_28b65dc24aef_47 : Rule :=
  ⟨"违反本条例规定有下列情形之一的，", none, "依法给予行政处分"⟩
theorem rule_28b65dc24aef_47 (e : Evidence) :
    (review check_28b65dc24aef_47 e = .supervisorBranch ∨ review check_28b65dc24aef_47 e = .otherBranch) ↔
      identified check_28b65dc24aef_47 e :=
  identified_iff check_28b65dc24aef_47 e
example : tests check_28b65dc24aef_47 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
