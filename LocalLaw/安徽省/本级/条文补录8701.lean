import LocalLaw.DisciplinaryRoles

/- 仅核对处分对象。外部须确认前置行为、适用情节、限期改正等条件、
全部列举事项的关系和法定权限。分句写明处分机关时再单独核对该机关。
按人分开判定，不能单凭职务认定直接责任。此处不确定具体处分。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DisciplinaryRoles

/- 《九华山风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0117d746a74
原文节选
第三十二条（节选）　管委会违反风景区规划，违法批准建设项目的，由省人民政府建设行政主管部门责令停止建设、限期拆除、恢复原状；造成损失的，依法承担赔偿责任；对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_e398a73395eb_32 : Rule :=
  ⟨"管委会违反风景区规划，违法批准建设项目的，由省人民政府建设行政主管部门责令停止建设、限期拆除、恢复原状；造成损失的，依法承担赔偿责任；", none, "给予处分"⟩
theorem rule_e398a73395eb_32 (e : Evidence) :
    (review check_e398a73395eb_32 e = .supervisorBranch ∨ review check_e398a73395eb_32 e = .otherBranch) ↔
      identified check_e398a73395eb_32 e :=
  identified_iff check_e398a73395eb_32 e
example : tests check_e398a73395eb_32 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省企业负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612841222200a8
原文节选
第二十七条（节选）　违反本条例第十五条规定增加企业负担的，由县级以上地方人民政府企业负担监督管理部门责令停止违法行为，限期退还全部财物,并由所在单位或者监察机关对直接负责的主管人员和其他直接责任人员依法给予行政处分；
处分对象与直接责任核对
-/
def check_638c84fa5d80_27 : Rule :=
  ⟨"违反本条例第十五条规定增加企业负担的，由县级以上地方人民政府企业负担监督管理部门责令停止违法行为，限期退还全部财物,并由所在单位或者监察机关", none, "依法给予行政处分"⟩
theorem rule_638c84fa5d80_27 (e : Evidence) :
    (review check_638c84fa5d80_27 e = .supervisorBranch ∨ review check_638c84fa5d80_27 e = .otherBranch) ↔
      identified check_638c84fa5d80_27 e :=
  identified_iff check_638c84fa5d80_27 e
example : tests check_638c84fa5d80_27 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174438b12f501e8
原文节选
第三十九条（节选）　违反本条例规定，各级人民政府和县级以上人民政府有关部门未履行公共文化服务保障职责的，由有权机关责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_295adec6670b_39 : Rule :=
  ⟨"违反本条例规定，各级人民政府和县级以上人民政府有关部门未履行公共文化服务保障职责的，由有权机关责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_295adec6670b_39 (e : Evidence) :
    (review check_295adec6670b_39 e = .supervisorBranch ∨ review check_295adec6670b_39 e = .otherBranch) ↔
      identified check_295adec6670b_39 e :=
  identified_iff check_295adec6670b_39 e
example : tests check_295adec6670b_39 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省公证条例》
https://flk.npc.gov.cn/detail?id=2c90e5b964fa7f8c0165121c2f380032
原文节选
第四十一条（节选）　司法行政部门及其工作人员在执业审核、相关行政监督管理过程中，滥用职权、玩忽职守、徇私舞弊的，由有关行政机关或者监察机关责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_76c26e2caae5_41 : Rule :=
  ⟨"司法行政部门及其工作人员在执业审核、相关行政监督管理过程中，滥用职权、玩忽职守、徇私舞弊的，由有关行政机关或者监察机关责令改正，", none, "依法给予处分"⟩
theorem rule_76c26e2caae5_41 (e : Evidence) :
    (review check_76c26e2caae5_41 e = .supervisorBranch ∨ review check_76c26e2caae5_41 e = .otherBranch) ↔
      identified check_76c26e2caae5_41 e :=
  identified_iff check_76c26e2caae5_41 e
example : tests check_76c26e2caae5_41 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176075111622e2c
原文节选
第四十八条（节选）　农业农村主管部门和其他相关部门及其工作人员，滥用职权、玩忽职守、徇私舞弊，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_a962fe5dc407_48 : Rule :=
  ⟨"农业农村主管部门和其他相关部门及其工作人员，滥用职权、玩忽职守、徇私舞弊，由有权机关", none, "依法给予处分"⟩
theorem rule_a962fe5dc407_48 (e : Evidence) :
    (review check_a962fe5dc407_48 e = .supervisorBranch ∨ review check_a962fe5dc407_48 e = .otherBranch) ↔
      identified check_a962fe5dc407_48 e :=
  identified_iff check_a962fe5dc407_48 e
example : tests check_a962fe5dc407_48 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第五十一条（节选）　违反本条例第十五条规定，幼儿园年检不合格或者拒不接受年检的，由县级人民政府教育行政部门责令限期改正；逾期不改正的，责令停止招生，停止办园，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_4a2203e96636_51 : Rule :=
  ⟨"违反本条例第十五条规定，幼儿园年检不合格或者拒不接受年检的，由县级人民政府教育行政部门责令限期改正；逾期不改正的，责令停止招生，停止办园，", none, "依法给予处分"⟩
theorem rule_4a2203e96636_51 (e : Evidence) :
    (review check_4a2203e96636_51 e = .supervisorBranch ∨ review check_4a2203e96636_51 e = .otherBranch) ↔
      identified check_4a2203e96636_51 e :=
  identified_iff check_4a2203e96636_51 e
example : tests check_4a2203e96636_51 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第五十三条（节选）　违反本条例第十六条第四款规定，向幼儿园收取费用的，由有关机关责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_4a2203e96636_53 : Rule :=
  ⟨"违反本条例第十六条第四款规定，向幼儿园收取费用的，由有关机关责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_4a2203e96636_53 (e : Evidence) :
    (review check_4a2203e96636_53 e = .supervisorBranch ∨ review check_4a2203e96636_53 e = .otherBranch) ↔
      identified check_4a2203e96636_53 e :=
  identified_iff check_4a2203e96636_53 e
example : tests check_4a2203e96636_53 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第五十四条（节选）　违反本条例第十八条第一款规定，拒不接收具有接受普通教育能力的残疾幼儿的，由县级以上人民政府教育行政部门责令限期改正，并对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_4a2203e96636_54 : Rule :=
  ⟨"违反本条例第十八条第一款规定，拒不接收具有接受普通教育能力的残疾幼儿的，由县级以上人民政府教育行政部门责令限期改正，并", none, "依法给予处分"⟩
theorem rule_4a2203e96636_54 (e : Evidence) :
    (review check_4a2203e96636_54 e = .supervisorBranch ∨ review check_4a2203e96636_54 e = .otherBranch) ↔
      identified check_4a2203e96636_54 e :=
  identified_iff check_4a2203e96636_54 e
example : tests check_4a2203e96636_54 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第五十七条（节选）　各级人民政府未按照本条例规定履行学前教育保障监督职责的，由上级人民政府责令限期改正；情节严重或者逾期不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_4a2203e96636_57 : Rule :=
  ⟨"各级人民政府未按照本条例规定履行学前教育保障监督职责的，由上级人民政府责令限期改正；情节严重或者逾期不改正的，", none, "依法给予处分"⟩
theorem rule_4a2203e96636_57 (e : Evidence) :
    (review check_4a2203e96636_57 e = .supervisorBranch ∨ review check_4a2203e96636_57 e = .otherBranch) ↔
      identified check_4a2203e96636_57 e :=
  identified_iff check_4a2203e96636_57 e
example : tests check_4a2203e96636_57 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第三十一条（节选）　各级人民政府有关部门及其工作人员未依照本办法规定履行职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_071f394fdd6b_31 : Rule :=
  ⟨"各级人民政府有关部门及其工作人员未依照本办法规定履行职责的，", none, "依法给予处分"⟩
theorem rule_071f394fdd6b_31 (e : Evidence) :
    (review check_071f394fdd6b_31 e = .supervisorBranch ∨ review check_071f394fdd6b_31 e = .otherBranch) ↔
      identified check_071f394fdd6b_31 e :=
  identified_iff check_071f394fdd6b_31 e
example : tests check_071f394fdd6b_31 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166f0ccecb412ef
原文节选
第三十三条（节选）　违反本办法第二十三条规定，截留或者挪用用于农业技术推广资金的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_071f394fdd6b_33 : Rule :=
  ⟨"违反本办法第二十三条规定，截留或者挪用用于农业技术推广资金的，", none, "依法给予处分"⟩
theorem rule_071f394fdd6b_33 (e : Evidence) :
    (review check_071f394fdd6b_33 e = .supervisorBranch ∨ review check_071f394fdd6b_33 e = .otherBranch) ↔
      identified check_071f394fdd6b_33 e :=
  identified_iff check_071f394fdd6b_33 e
example : tests check_071f394fdd6b_33 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7d1ca08ab
原文节选
第十九条（节选）　语言文字工作部门和其他有关部门及其工作人员应当依法履行职责；滥用职权或者不履行法定职责的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_b5b9dd7015e2_19 : Rule :=
  ⟨"语言文字工作部门和其他有关部门及其工作人员应当依法履行职责；滥用职权或者不履行法定职责的，", none, "依法给予处分"⟩
theorem rule_b5b9dd7015e2_19 (e : Evidence) :
    (review check_b5b9dd7015e2_19 e = .supervisorBranch ∨ review check_b5b9dd7015e2_19 e = .otherBranch) ↔
      identified check_b5b9dd7015e2_19 e :=
  identified_iff check_b5b9dd7015e2_19 e
example : tests check_b5b9dd7015e2_19 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第六十五条（节选）　依法应当实行有偿使用而以划拨方式提供国有土地使用权的，其批准文件无效，由上级人民政府责令限期办理有偿使用手续；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_9f8569187095_65 : Rule :=
  ⟨"依法应当实行有偿使用而以划拨方式提供国有土地使用权的，其批准文件无效，由上级人民政府责令限期办理有偿使用手续；", none, "依法给予处分"⟩
theorem rule_9f8569187095_65 (e : Evidence) :
    (review check_9f8569187095_65 e = .supervisorBranch ∨ review check_9f8569187095_65 e = .otherBranch) ↔
      identified check_9f8569187095_65 e :=
  identified_iff check_9f8569187095_65 e
example : tests check_9f8569187095_65 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第六十六条（节选）　违反法律法规规定批准减、免土地有偿使用费、耕地开垦费和土地复垦费的，由上级人民政府或者其自然资源主管部门责令限期追缴，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_9f8569187095_66 : Rule :=
  ⟨"违反法律法规规定批准减、免土地有偿使用费、耕地开垦费和土地复垦费的，由上级人民政府或者其自然资源主管部门责令限期追缴，", none, "依法给予处分"⟩
theorem rule_9f8569187095_66 (e : Evidence) :
    (review check_9f8569187095_66 e = .supervisorBranch ∨ review check_9f8569187095_66 e = .otherBranch) ↔
      identified check_9f8569187095_66 e :=
  identified_iff check_9f8569187095_66 e
example : tests check_9f8569187095_66 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814c1b815a512c
原文节选
第六十七条（节选）　擅自改变国土空间规划确定的土地用途或者土地利用现状调查数据，减少永久基本农田、生态保护红线保护面积或者调整永久基本农田保护区、生态保护红线范围的，由上一级人民政府自然资源主管部门责令限期改正；拒不改正的，对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_9f8569187095_67 : Rule :=
  ⟨"擅自改变国土空间规划确定的土地用途或者土地利用现状调查数据，减少永久基本农田、生态保护红线保护面积或者调整永久基本农田保护区、生态保护红线范围的，由上一级人民政府自然资源主管部门责令限期改正；拒不改正的，", none, "依法给予处分"⟩
theorem rule_9f8569187095_67 (e : Evidence) :
    (review check_9f8569187095_67 e = .supervisorBranch ∨ review check_9f8569187095_67 e = .otherBranch) ↔
      identified check_9f8569187095_67 e :=
  identified_iff check_9f8569187095_67 e
example : tests check_9f8569187095_67 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省实施《中华人民共和国就业促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127caf9c00b59
原文节选
第五十七条（节选）　违反本办法第二十九条规定，公共就业服务机构从事经营性职业中介活动，向劳动者收取费用的，由上级主管机关责令其限期改正，将违法收取的费用退还劳动者，并对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_f70dffa541a2_57 : Rule :=
  ⟨"违反本办法第二十九条规定，公共就业服务机构从事经营性职业中介活动，向劳动者收取费用的，由上级主管机关责令其限期改正，将违法收取的费用退还劳动者，并", none, "依法给予处分"⟩
theorem rule_f70dffa541a2_57 (e : Evidence) :
    (review check_f70dffa541a2_57 e = .supervisorBranch ∨ review check_f70dffa541a2_57 e = .otherBranch) ↔
      identified check_f70dffa541a2_57 e :=
  identified_iff check_f70dffa541a2_57 e
example : tests check_f70dffa541a2_57 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401754a21f1e11a3a
原文节选
第四十二条（节选）　县级以上人民政府野生动物保护主管部门和其他有关部门的工作人员违反本办法规定，滥用职权、徇私舞弊、玩忽职守的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_ef072dd92fd9_42 : Rule :=
  ⟨"县级以上人民政府野生动物保护主管部门和其他有关部门的工作人员违反本办法规定，滥用职权、徇私舞弊、玩忽职守的，", none, "依法给予处分"⟩
theorem rule_ef072dd92fd9_42 (e : Evidence) :
    (review check_ef072dd92fd9_42 e = .supervisorBranch ∨ review check_ef072dd92fd9_42 e = .otherBranch) ↔
      identified check_ef072dd92fd9_42 e :=
  identified_iff check_ef072dd92fd9_42 e
example : tests check_ef072dd92fd9_42 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第四十六条（节选）　违反本条例规定，国家机关及其工作人员未依法履行保障残疾人合法权益职责的，由其所在单位或者上级机关责令改正；造成严重后果的，由其所在单位或者上级机关依法对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_37b92f9c4313_46 : Rule :=
  ⟨"违反本条例规定，国家机关及其工作人员未依法履行保障残疾人合法权益职责的，由其所在单位或者上级机关责令改正；造成严重后果的，由其所在单位或者上级机关依法", none, "给予处分"⟩
theorem rule_37b92f9c4313_46 (e : Evidence) :
    (review check_37b92f9c4313_46 e = .supervisorBranch ∨ review check_37b92f9c4313_46 e = .otherBranch) ↔
      identified check_37b92f9c4313_46 e :=
  identified_iff check_37b92f9c4313_46 e
example : tests check_37b92f9c4313_46 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966160b0f942fa
原文节选
第三十一条（节选）　法律援助机构无正当理由不支付法律援助补贴的，由司法行政部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_fedb2f4f837a_31 : Rule :=
  ⟨"法律援助机构无正当理由不支付法律援助补贴的，由司法行政部门责令改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_fedb2f4f837a_31 (e : Evidence) :
    (review check_fedb2f4f837a_31 e = .supervisorBranch ∨ review check_fedb2f4f837a_31 e = .otherBranch) ↔
      identified check_fedb2f4f837a_31 e :=
  identified_iff check_fedb2f4f837a_31 e
example : tests check_fedb2f4f837a_31 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d62222151e
原文节选
第二十八条（节选）　不履行本条例规定的法治宣传教育职责的，由县级以上人民政府通报批评，责令限期改正；情节严重的，由有权机关依法对直接负责的主管人员和其他直接责任人员给予处分。
处分对象与直接责任核对
-/
def check_2c3c4f340eb3_28 : Rule :=
  ⟨"不履行本条例规定的法治宣传教育职责的，由县级以上人民政府通报批评，责令限期改正；情节严重的，由有权机关依法", none, "给予处分"⟩
theorem rule_2c3c4f340eb3_28 (e : Evidence) :
    (review check_2c3c4f340eb3_28 e = .supervisorBranch ∨ review check_2c3c4f340eb3_28 e = .otherBranch) ↔
      identified check_2c3c4f340eb3_28 e :=
  identified_iff check_2c3c4f340eb3_28 e
example : tests check_2c3c4f340eb3_28 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831becf3f46010
原文节选
第七十一条（节选）　违反本条例规定，各级人民政府及有关部门未履行消防安全职责、严重影响消防工作的，由有权机关责令限期改正，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_797aea3f5e44_71 : Rule :=
  ⟨"违反本条例规定，各级人民政府及有关部门未履行消防安全职责、严重影响消防工作的，由有权机关责令限期改正，", none, "依法给予处分"⟩
theorem rule_797aea3f5e44_71 (e : Evidence) :
    (review check_797aea3f5e44_71 e = .supervisorBranch ∨ review check_797aea3f5e44_71 e = .otherBranch) ↔
      identified check_797aea3f5e44_71 e :=
  identified_iff check_797aea3f5e44_71 e
example : tests check_797aea3f5e44_71 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc2b0a3017dc60ac8b306b3
原文节选
第四十六条（节选）　各级人民政府和有关部门及其工作人员有下列行为之一的，由有权机关对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_10eb88f5813f_46 : Rule :=
  ⟨"各级人民政府和有关部门及其工作人员有下列行为之一的，由有权机关", none, "依法给予处分"⟩
theorem rule_10eb88f5813f_46 (e : Evidence) :
    (review check_10eb88f5813f_46 e = .supervisorBranch ∨ review check_10eb88f5813f_46 e = .otherBranch) ↔
      identified check_10eb88f5813f_46 e :=
  identified_iff check_10eb88f5813f_46 e
example : tests check_10eb88f5813f_46 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c837790918
原文节选
第四十四条（节选）　违反本条例第三十三条规定，擅自改变政府投资建设的科普场所用途的，由有关主管部门责令限期改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_253f3f6f4997_44 : Rule :=
  ⟨"违反本条例第三十三条规定，擅自改变政府投资建设的科普场所用途的，由有关主管部门责令限期改正；情节严重的，", none, "依法给予处分"⟩
theorem rule_253f3f6f4997_44 (e : Evidence) :
    (review check_253f3f6f4997_44 e = .supervisorBranch ∨ review check_253f3f6f4997_44 e = .otherBranch) ↔
      identified check_253f3f6f4997_44 e :=
  identified_iff check_253f3f6f4997_44 e
example : tests check_253f3f6f4997_44 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省粮食作物生长期保护规定》
https://flk.npc.gov.cn/detail?id=ff80818182fddda501831bda3db96d02
原文节选
第十条（节选）　各级人民政府及有关部门在粮食作物生长期保护工作中不履行或者不正确履行职责的，依法追究相关责任，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象与直接责任核对
-/
def check_93a8f2147b5d_10 : Rule :=
  ⟨"各级人民政府及有关部门在粮食作物生长期保护工作中不履行或者不正确履行职责的，依法追究相关责任，", none, "依法给予处分"⟩
theorem rule_93a8f2147b5d_10 (e : Evidence) :
    (review check_93a8f2147b5d_10 e = .supervisorBranch ∨ review check_93a8f2147b5d_10 e = .otherBranch) ↔
      identified check_93a8f2147b5d_10 e :=
  identified_iff check_93a8f2147b5d_10 e
example : tests check_93a8f2147b5d_10 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省老年教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f0180746ce30111be
原文节选
第二十五条（节选）　县级以上人民政府教育行政部门以及其他相关部门未履行法定职责的，由本级人民政府或者上级人民政府有关部门责令改正；对直接负责的主管人员和其他直接责任人员，依法给予处分。
处分对象与直接责任核对
-/
def check_43e4e6395104_25 : Rule :=
  ⟨"县级以上人民政府教育行政部门以及其他相关部门未履行法定职责的，由本级人民政府或者上级人民政府有关部门责令改正；", none, "依法给予处分"⟩
theorem rule_43e4e6395104_25 (e : Evidence) :
    (review check_43e4e6395104_25 e = .supervisorBranch ∨ review check_43e4e6395104_25 e = .otherBranch) ↔
      identified check_43e4e6395104_25 e :=
  identified_iff check_43e4e6395104_25 e
example : tests check_43e4e6395104_25 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第九十二条（节选）　违反本条例规定，县级以上人民政府食品安全监督管理部门和其他有关部门有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法予以处分；
处分对象与直接责任核对
-/
def check_fc44524b33ec_92 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府食品安全监督管理部门和其他有关部门有下列行为之一的，", none, "依法予以处分"⟩
theorem rule_fc44524b33ec_92 (e : Evidence) :
    (review check_fc44524b33ec_92 e = .supervisorBranch ∨ review check_fc44524b33ec_92 e = .otherBranch) ↔
      identified check_fc44524b33ec_92 e :=
  identified_iff check_fc44524b33ec_92 e
example : tests check_fc44524b33ec_92 =
    [.supervisorBranch, .otherBranch, .pending, .notResponsible, .notResponsible, .pending,
     .outside, .pending, .notTriggered, .pending, .supervisorBranch, .supervisorBranch] := by rfl

end LocalLaw.Supplement
