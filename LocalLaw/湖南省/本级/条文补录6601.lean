import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《湖南省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26411414c8a
原文节选
第九条（节选）　省人民代表大会常务委员会提请预备会议通过的事项，先由代表团全体会议或者小组会议讨论。
会议承办候选逐项核对
-/
def check_af71b7de1f3a_9 : Rule :=
  ⟨"省人民代表大会常务委员会提请预备会议通过的事项，先", "代表团全体会议", "小组会议", "讨论"⟩
theorem rule_af71b7de1f3a_9 (e : Evidence) :
    review check_af71b7de1f3a_9 e = .found ↔ (e check_af71b7de1f3a_9).applicable = .yes ∧
      (documented check_af71b7de1f3a_9 e check_af71b7de1f3a_9.first ∨ documented check_af71b7de1f3a_9 e check_af71b7de1f3a_9.second) :=
  found_iff check_af71b7de1f3a_9 e
example : tests check_af71b7de1f3a_9 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖南省南岳衡山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05c04d1172318
原文节选
第三十三条（节选）　违反本条例规定进行审批的，其批准文件无效，由上一级人民政府或者其有关行政主管部门责令限期改正；
机关承办候选逐项核对
-/
def check_2190882a59d1_33 : Rule :=
  ⟨"违反本条例规定进行审批的，其批准文件无效，", "上一级人民政府", "其有关行政主管部门", "责令限期改正"⟩
theorem rule_2190882a59d1_33 (e : Evidence) :
    review check_2190882a59d1_33 e = .found ↔ (e check_2190882a59d1_33).applicable = .yes ∧
      (documented check_2190882a59d1_33 e check_2190882a59d1_33.first ∨ documented check_2190882a59d1_33 e check_2190882a59d1_33.second) :=
  found_iff check_2190882a59d1_33 e
example : tests check_2190882a59d1_33 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖南省城镇蔬菜基地管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c2e69f6a2778
原文节选
第十八条（节选）　对在规划、建设、保护、管理蔬菜基地和在蔬菜科学技术研究、推广、应用等方面作出显著成绩的，由人民政府或者有关部门给予表彰、奖励。
机关承办候选逐项核对
-/
def check_5265bac1856e_18 : Rule :=
  ⟨"对在规划、建设、保护、管理蔬菜基地和在蔬菜科学技术研究、推广、应用等方面作出显著成绩的，", "人民政府", "有关部门", "给予表彰、奖励"⟩
theorem rule_5265bac1856e_18 (e : Evidence) :
    review check_5265bac1856e_18 e = .found ↔ (e check_5265bac1856e_18).applicable = .yes ∧
      (documented check_5265bac1856e_18 e check_5265bac1856e_18.first ∨ documented check_5265bac1856e_18 e check_5265bac1856e_18.second) :=
  found_iff check_5265bac1856e_18 e
example : tests check_5265bac1856e_18 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第二十四条（节选）　违反本办法规定，城市公共场所的设施、招牌、广告及商品的包装说明不使用规范汉字的，由县级以上人民政府语言文字工作部门或者有关部门责令改正；
机关承办候选逐项核对
-/
def check_113011d98c25_24 : Rule :=
  ⟨"违反本办法规定，城市公共场所的设施、招牌、广告及商品的包装说明不使用规范汉字的，", "县级以上人民政府语言文字工作部门", "有关部门", "责令改正"⟩
theorem rule_113011d98c25_24 (e : Evidence) :
    review check_113011d98c25_24 e = .found ↔ (e check_113011d98c25_24).applicable = .yes ∧
      (documented check_113011d98c25_24 e check_113011d98c25_24.first ∨ documented check_113011d98c25_24 e check_113011d98c25_24.second) :=
  found_iff check_113011d98c25_24 e
example : tests check_113011d98c25_24 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第二十一条（节选）　安排不具备教师资格的人员从事教学工作的，或者安排教师担任与其教师资格不相适应的教学工作的，或者擅自抽调中小学教师从事非教育教学工作的，由县级以上人民政府或者其教育行政部门责令改正；
机关承办候选逐项核对
-/
def check_971b2ff5f8e6_21 : Rule :=
  ⟨"安排不具备教师资格的人员从事教学工作的，或者安排教师担任与其教师资格不相适应的教学工作的，或者擅自抽调中小学教师从事非教育教学工作的，", "县级以上人民政府", "其教育行政部门", "责令改正"⟩
theorem rule_971b2ff5f8e6_21 (e : Evidence) :
    review check_971b2ff5f8e6_21 e = .found ↔ (e check_971b2ff5f8e6_21).applicable = .yes ∧
      (documented check_971b2ff5f8e6_21 e check_971b2ff5f8e6_21.first ∨ documented check_971b2ff5f8e6_21 e check_971b2ff5f8e6_21.second) :=
  found_iff check_971b2ff5f8e6_21 e
example : tests check_971b2ff5f8e6_21 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601961dbba8df62ba
原文节选
第五条（节选）　在母婴保健工作中做出显著成绩的单位和个人，由人民政府或者卫生健康行政部门给予表彰和奖励。
机关承办候选逐项核对
-/
def check_d836c11ece02_5 : Rule :=
  ⟨"在母婴保健工作中做出显著成绩的单位和个人，", "人民政府", "卫生健康行政部门", "给予表彰和奖励"⟩
theorem rule_d836c11ece02_5 (e : Evidence) :
    review check_d836c11ece02_5 e = .found ↔ (e check_d836c11ece02_5).applicable = .yes ∧
      (documented check_d836c11ece02_5 e check_d836c11ece02_5.first ∨ documented check_d836c11ece02_5 e check_d836c11ece02_5.second) :=
  found_iff check_d836c11ece02_5 e
example : tests check_d836c11ece02_5 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第二十六条（节选）　学校因教育管理不力导致在校未成年人违法犯罪情况严重的，由人民政府或者教育行政部门给予通报批评，
机关承办候选逐项核对
-/
def check_edab4d55ca21_26 : Rule :=
  ⟨"学校因教育管理不力导致在校未成年人违法犯罪情况严重的，", "人民政府", "教育行政部门", "给予通报批评"⟩
theorem rule_edab4d55ca21_26 (e : Evidence) :
    review check_edab4d55ca21_26 e = .found ↔ (e check_edab4d55ca21_26).applicable = .yes ∧
      (documented check_edab4d55ca21_26 e check_edab4d55ca21_26.first ∨ documented check_edab4d55ca21_26 e check_edab4d55ca21_26.second) :=
  found_iff check_edab4d55ca21_26 e
example : tests check_edab4d55ca21_26 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖南省崀山风景名胜区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017693742bcd23df
原文节选
第七条（节选）　在崀山风景名胜区保护、管理工作中做出显著成绩的单位和个人，由相关人民政府或者行政主管部门给予表彰、奖励。
机关承办候选逐项核对
-/
def check_a7a7aa1d3ac1_7 : Rule :=
  ⟨"在崀山风景名胜区保护、管理工作中做出显著成绩的单位和个人，", "相关人民政府", "行政主管部门", "给予表彰、奖励"⟩
theorem rule_a7a7aa1d3ac1_7 (e : Evidence) :
    review check_a7a7aa1d3ac1_7 e = .found ↔ (e check_a7a7aa1d3ac1_7).applicable = .yes ∧
      (documented check_a7a7aa1d3ac1_7 e check_a7a7aa1d3ac1_7.first ∨ documented check_a7a7aa1d3ac1_7 e check_a7a7aa1d3ac1_7.second) :=
  found_iff check_a7a7aa1d3ac1_7 e
example : tests check_a7a7aa1d3ac1_7 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖南省散装水泥条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26410044c6e
原文节选
第五条（节选）　在散装水泥推广应用工作中做出显著成绩的，由县级以上人民政府或者散装水泥管理机构给予表彰、奖励。
机关承办候选逐项核对
-/
def check_b23c350477b5_5 : Rule :=
  ⟨"在散装水泥推广应用工作中做出显著成绩的，", "县级以上人民政府", "散装水泥管理机构", "给予表彰、奖励"⟩
theorem rule_b23c350477b5_5 (e : Evidence) :
    review check_b23c350477b5_5 e = .found ↔ (e check_b23c350477b5_5).applicable = .yes ∧
      (documented check_b23c350477b5_5 e check_b23c350477b5_5.first ∨ documented check_b23c350477b5_5 e check_b23c350477b5_5.second) :=
  found_iff check_b23c350477b5_5 e
example : tests check_b23c350477b5_5 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖南省文物保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128055b2446f9
原文节选
第七条（节选）　在文物保护工作中作出显著成绩的单位或者个人，由人民政府或者有关行政部门给予奖励。
机关承办候选逐项核对
-/
def check_62f449e0197c_7 : Rule :=
  ⟨"在文物保护工作中作出显著成绩的单位或者个人，", "人民政府", "有关行政部门", "给予奖励"⟩
theorem rule_62f449e0197c_7 (e : Evidence) :
    review check_62f449e0197c_7 e = .found ↔ (e check_62f449e0197c_7).applicable = .yes ∧
      (documented check_62f449e0197c_7 e check_62f449e0197c_7.first ∨ documented check_62f449e0197c_7 e check_62f449e0197c_7.second) :=
  found_iff check_62f449e0197c_7 e
example : tests check_62f449e0197c_7 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖南省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6c2f71e606f
原文节选
第三十二条（节选）　发展和改革、财政、市场监督行政管理部门违反行政事业性收费管理规定的，由同级人民政府或者上级主管部门按照本条例的规定查处。
机关承办候选逐项核对
-/
def check_0e36a742b807_32 : Rule :=
  ⟨"发展和改革、财政、市场监督行政管理部门违反行政事业性收费管理规定的，", "同级人民政府", "上级主管部门", "按照本条例的规定查处"⟩
theorem rule_0e36a742b807_32 (e : Evidence) :
    review check_0e36a742b807_32 e = .found ↔ (e check_0e36a742b807_32).applicable = .yes ∧
      (documented check_0e36a742b807_32 e check_0e36a742b807_32.first ∨ documented check_0e36a742b807_32 e check_0e36a742b807_32.second) :=
  found_iff check_0e36a742b807_32 e
example : tests check_0e36a742b807_32 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第三十条（节选）　县级以上人民政府应当建立行政执法争议处理制度，其所属工作部门之间行政执法中的争议，应当协商解决，协商不成的由同级人民政府或者共同的上一级人民政府依法处理。
机关承办候选逐项核对
-/
def check_012111d661a3_30 : Rule :=
  ⟨"县级以上人民政府应当建立行政执法争议处理制度，其所属工作部门之间行政执法中的争议，应当协商解决，协商不成的", "同级人民政府", "共同的上一级人民政府", "依法处理"⟩
theorem rule_012111d661a3_30 (e : Evidence) :
    review check_012111d661a3_30 e = .found ↔ (e check_012111d661a3_30).applicable = .yes ∧
      (documented check_012111d661a3_30 e check_012111d661a3_30.first ∨ documented check_012111d661a3_30 e check_012111d661a3_30.second) :=
  found_iff check_012111d661a3_30 e
example : tests check_012111d661a3_30 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖南省行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285235e311e9
原文节选
第三十一条（节选）　违反本条例第七条规定的，由本级人民政府或者上级人民政府主管部门责令改正，
机关承办候选逐项核对
-/
def check_012111d661a3_31 : Rule :=
  ⟨"违反本条例第七条规定的，", "本级人民政府", "上级人民政府主管部门", "责令改正"⟩
theorem rule_012111d661a3_31 (e : Evidence) :
    review check_012111d661a3_31 e = .found ↔ (e check_012111d661a3_31).applicable = .yes ∧
      (documented check_012111d661a3_31 e check_012111d661a3_31.first ∨ documented check_012111d661a3_31 e check_012111d661a3_31.second) :=
  found_iff check_012111d661a3_31 e
example : tests check_012111d661a3_31 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《湖南省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05c1033336969
原文节选
第三十一条（节选）　违反本条例第十五条规定，在铁路线路安全保护区内实施危及铁路安全行为的，由铁路监督管理机构或者县级以上人民政府有关部门依照有关法律法规的规定处罚。
机关承办候选逐项核对
-/
def check_ae299a7a036a_31 : Rule :=
  ⟨"违反本条例第十五条规定，在铁路线路安全保护区内实施危及铁路安全行为的，", "铁路监督管理机构", "县级以上人民政府有关部门", "依照有关法律法规的规定处罚"⟩
theorem rule_ae299a7a036a_31 (e : Evidence) :
    review check_ae299a7a036a_31 e = .found ↔ (e check_ae299a7a036a_31).applicable = .yes ∧
      (documented check_ae299a7a036a_31 e check_ae299a7a036a_31.first ∨ documented check_ae299a7a036a_31 e check_ae299a7a036a_31.second) :=
  found_iff check_ae299a7a036a_31 e
example : tests check_ae299a7a036a_31 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
