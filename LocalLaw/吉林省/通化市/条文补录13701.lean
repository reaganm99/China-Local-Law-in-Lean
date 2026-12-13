import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《通化市人参产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c8b2f6d94391
原文节选
第三十八条（节选）　各级行政主管部门、单位及其工作人员在人参产业管理服务工作中玩忽职守、滥用职权、徇私舞弊的，依法追究相应责任。
追责前提及认定核对
-/
def check_85df2b7f3237_38 : Rule :=
  ⟨"各级行政主管部门、单位及其工作人员在人参产业管理服务工作中玩忽职守、滥用职权、徇私舞弊的", "依法追究相应责任", .liability⟩
theorem rule_85df2b7f3237_38 (e : Evidence) :
    inspectCase check_85df2b7f3237_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_85df2b7f3237_38.situation = .yes ∧ e.responseScope check_85df2b7f3237_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_85df2b7f3237_38.branch e = .yes ∧
    e.record check_85df2b7f3237_38.branch check_85df2b7f3237_38.response = .yes :=
  documented_iff check_85df2b7f3237_38 e
example : tests check_85df2b7f3237_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《通化市人才发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10170853db55110ef
原文节选
第四十五条（节选）　有关部门及其工作人员违反本条例规定不履行或者不正确履行职责的，对主要负责人和其他直接责任人员依法追究责任。
追责前提及认定核对
-/
def check_34d62b761880_45 : Rule :=
  ⟨"有关部门及其工作人员违反本条例规定不履行或者不正确履行职责的", "对主要负责人和其他直接责任人员依法追究责任", .liability⟩
theorem rule_34d62b761880_45 (e : Evidence) :
    inspectCase check_34d62b761880_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_34d62b761880_45.situation = .yes ∧ e.responseScope check_34d62b761880_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_34d62b761880_45.branch e = .yes ∧
    e.record check_34d62b761880_45.branch check_34d62b761880_45.response = .yes :=
  documented_iff check_34d62b761880_45 e
example : tests check_34d62b761880_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《通化市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0477d61b6cfd
原文节选
第三十七条（节选）　犬只造成他人人身、财产损害的，依法承担相应的法律责任。
追责前提及认定核对
-/
def check_d1a1f976935f_37 : Rule :=
  ⟨"犬只造成他人人身、财产损害的", "依法承担相应的法律责任", .liability⟩
theorem rule_d1a1f976935f_37 (e : Evidence) :
    inspectCase check_d1a1f976935f_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d1a1f976935f_37.situation = .yes ∧ e.responseScope check_d1a1f976935f_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d1a1f976935f_37.branch e = .yes ∧
    e.record check_d1a1f976935f_37.branch check_d1a1f976935f_37.response = .yes :=
  documented_iff check_d1a1f976935f_37 e
example : tests check_d1a1f976935f_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第四十条（节选）　违反本条例第十七条第二项规定，由市、县、区湿地保护部门或者相关部门，按照《吉林省湿地保护条例》的有关规定处罚。
处罚条件及认定核对
-/
def check_b376b9c9558a_40 : Rule :=
  ⟨"违反本条例第十七条第二项规定", "由市、县、区湿地保护部门或者相关部门，按照《吉林省湿地保护条例》的有关规定处罚", .impose⟩
theorem rule_b376b9c9558a_40 (e : Evidence) :
    inspectCase check_b376b9c9558a_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b376b9c9558a_40.situation = .yes ∧ e.responseScope check_b376b9c9558a_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b376b9c9558a_40.branch e = .yes ∧
    e.record check_b376b9c9558a_40.branch check_b376b9c9558a_40.response = .yes :=
  documented_iff check_b376b9c9558a_40 e
example : tests check_b376b9c9558a_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《通化市哈泥河饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019410d221e14968
原文节选
第四十三条（节选）　违反本条例第十七条第七项规定，依照《中华人民共和国森林法》、《中华人民共和国草原法》的有关规定处罚。
处理依据转引核对
-/
def check_b376b9c9558a_43 : Rule :=
  ⟨"违反本条例第十七条第七项规定", "依照《中华人民共和国森林法》、《中华人民共和国草原法》的有关规定处罚", .refer⟩
theorem rule_b376b9c9558a_43 (e : Evidence) :
    inspectCase check_b376b9c9558a_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_b376b9c9558a_43.situation = .yes ∧ e.responseScope check_b376b9c9558a_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_b376b9c9558a_43.branch e = .yes ∧
    e.record check_b376b9c9558a_43.branch check_b376b9c9558a_43.response = .yes :=
  documented_iff check_b376b9c9558a_43 e
example : tests check_b376b9c9558a_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《通化市城市供热条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b14018824a1d0327734
原文节选
第四十二条（节选）　建设单位违反本条例第八条第三款规定，未对新建、改建、扩建建筑配套供热设施进行验收或者验收不合格交付使用的，依据《建设工程质量管理条例》规定处罚。
处理依据转引核对
-/
def check_46eb281add11_42 : Rule :=
  ⟨"建设单位违反本条例第八条第三款规定，未对新建、改建、扩建建筑配套供热设施进行验收或者验收不合格交付使用的", "依据《建设工程质量管理条例》规定处罚", .refer⟩
theorem rule_46eb281add11_42 (e : Evidence) :
    inspectCase check_46eb281add11_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_46eb281add11_42.situation = .yes ∧ e.responseScope check_46eb281add11_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_46eb281add11_42.branch e = .yes ∧
    e.record check_46eb281add11_42.branch check_46eb281add11_42.response = .yes :=
  documented_iff check_46eb281add11_42 e
example : tests check_46eb281add11_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《通化市文明祭祀条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a04778e805e83
原文节选
第十一条（节选）　祭祀管理职能部门工作人员在祭祀管理工作中玩忽职守、滥用职权、徇私舞弊尚不构成犯罪的，由其所在单位或者相关部门给予处分。
处分对象及认定核对
-/
def check_be7af8d17656_11 : Rule :=
  ⟨"祭祀管理职能部门工作人员在祭祀管理工作中玩忽职守、滥用职权、徇私舞弊尚不构成犯罪的", "由其所在单位或者相关部门给予处分", .discipline⟩
theorem rule_be7af8d17656_11 (e : Evidence) :
    inspectCase check_be7af8d17656_11 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_be7af8d17656_11.situation = .yes ∧ e.responseScope check_be7af8d17656_11.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_be7af8d17656_11.branch e = .yes ∧
    e.record check_be7af8d17656_11.branch check_be7af8d17656_11.response = .yes :=
  documented_iff check_be7af8d17656_11 e
example : tests check_be7af8d17656_11 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement
