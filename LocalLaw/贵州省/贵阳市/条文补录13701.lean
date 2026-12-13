import LocalLaw.ConsequenceChecks

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《贵阳市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a17c2a96db3410
原文节选
第三十六条（节选）　各级人民政府、有关部门、有关单位的工作人员在住房租赁管理工作中有玩忽职守、滥用职权或者徇私舞弊行为，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_ced654bb83db_36 : Rule :=
  ⟨"各级人民政府、有关部门、有关单位的工作人员在住房租赁管理工作中有玩忽职守、滥用职权或者徇私舞弊行为，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_ced654bb83db_36 (e : Evidence) :
    inspectCase check_ced654bb83db_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ced654bb83db_36.situation = .yes ∧ e.responseScope check_ced654bb83db_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ced654bb83db_36.branch e = .yes ∧
    e.record check_ced654bb83db_36.branch check_ced654bb83db_36.response = .yes :=
  documented_iff check_ced654bb83db_36 e
example : tests check_ced654bb83db_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市保护中学小学教育用地规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d122e0797a
原文节选
第十一条（节选）　违反本规定占用或者改变中学、小学教育用地的，依据有关法律、法规予以处罚。
处理依据转引核对
-/
def check_787828abf0e3_11 : Rule :=
  ⟨"违反本规定占用或者改变中学、小学教育用地的", "依据有关法律、法规予以处罚", .refer⟩
theorem rule_787828abf0e3_11 (e : Evidence) :
    inspectCase check_787828abf0e3_11 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_787828abf0e3_11.situation = .yes ∧ e.responseScope check_787828abf0e3_11.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_787828abf0e3_11.branch e = .yes ∧
    e.record check_787828abf0e3_11.branch check_787828abf0e3_11.response = .yes :=
  documented_iff check_787828abf0e3_11 e
example : tests check_787828abf0e3_11 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵阳市停车场条例》
https://flk.npc.gov.cn/detail?id=ff80818187c2962001880894b12d5774
原文节选
第二十九条（节选）　县级以上人民政府停车场主管部门或者其他有关部门及其工作人员在停车场管理工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_c803c10c221d_29 : Rule :=
  ⟨"县级以上人民政府停车场主管部门或者其他有关部门及其工作人员在停车场管理工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_c803c10c221d_29 (e : Evidence) :
    inspectCase check_c803c10c221d_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c803c10c221d_29.situation = .yes ∧ e.responseScope check_c803c10c221d_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c803c10c221d_29.branch e = .yes ∧
    e.record check_c803c10c221d_29.branch check_c803c10c221d_29.response = .yes :=
  documented_iff check_c803c10c221d_29 e
example : tests check_c803c10c221d_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市公园和绿化广场管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655d9d561d85
原文节选
第二十七条（节选）　违反本办法第八条、第十条第三款、第十一条第一款、第十二条第一款、第十四条、第十七条第二款规定的，对直接负责的主管人员和直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_6ed1ba1ef240_27 : Rule :=
  ⟨"违反本办法第八条、第十条第三款、第十一条第一款、第十二条第一款、第十四条、第十七条第二款规定的", "对直接负责的主管人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_6ed1ba1ef240_27 (e : Evidence) :
    inspectCase check_6ed1ba1ef240_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6ed1ba1ef240_27.situation = .yes ∧ e.responseScope check_6ed1ba1ef240_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6ed1ba1ef240_27.branch e = .yes ∧
    e.record check_6ed1ba1ef240_27.branch check_6ed1ba1ef240_27.response = .yes :=
  documented_iff check_6ed1ba1ef240_27 e
example : tests check_6ed1ba1ef240_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市农村公路养护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b871f65c75c0d
原文节选
第三十条（节选）　各级人民政府、有关部门、有关单位的工作人员在农村公路养护管理工作中有玩忽职守、滥用职权或者徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_a64842f22181_30 : Rule :=
  ⟨"各级人民政府、有关部门、有关单位的工作人员在农村公路养护管理工作中有玩忽职守、滥用职权或者徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_a64842f22181_30 (e : Evidence) :
    inspectCase check_a64842f22181_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_a64842f22181_30.situation = .yes ∧ e.responseScope check_a64842f22181_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_a64842f22181_30.branch e = .yes ∧
    e.record check_a64842f22181_30.branch check_a64842f22181_30.response = .yes :=
  documented_iff check_a64842f22181_30 e
example : tests check_a64842f22181_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市农村村民住宅建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190805f008965ef
原文节选
第三十条（节选）　各级人民政府、有关部门、有关单位的工作人员在农村村民住宅建设管理工作中有玩忽职守、滥用职权或者徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_bb6772669a0f_30 : Rule :=
  ⟨"各级人民政府、有关部门、有关单位的工作人员在农村村民住宅建设管理工作中有玩忽职守、滥用职权或者徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_bb6772669a0f_30 (e : Evidence) :
    inspectCase check_bb6772669a0f_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_bb6772669a0f_30.situation = .yes ∧ e.responseScope check_bb6772669a0f_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_bb6772669a0f_30.branch e = .yes ∧
    e.record check_bb6772669a0f_30.branch check_bb6772669a0f_30.response = .yes :=
  documented_iff check_bb6772669a0f_30 e
example : tests check_bb6772669a0f_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d277db766c
原文节选
第三十八条（节选）　违反本条例其他规定的，依照有关法律法规的规定予以处罚。
处理依据转引核对
-/
def check_5978dd261ea6_38 : Rule :=
  ⟨"违反本条例其他规定的", "依照有关法律法规的规定予以处罚", .refer⟩
theorem rule_5978dd261ea6_38 (e : Evidence) :
    inspectCase check_5978dd261ea6_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_5978dd261ea6_38.situation = .yes ∧ e.responseScope check_5978dd261ea6_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_5978dd261ea6_38.branch e = .yes ∧
    e.record check_5978dd261ea6_38.branch check_5978dd261ea6_38.response = .yes :=
  documented_iff check_5978dd261ea6_38 e
example : tests check_5978dd261ea6_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵阳市地下空间开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b1ec8017eee6c98f937d4
原文节选
第三十五条（节选）　县级以上人民政府及有关主管部门工作人员在地下空间开发利用监督管理工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他责任人员依法给予处分。
处分对象及认定核对
-/
def check_6af9e89ced0c_35 : Rule :=
  ⟨"县级以上人民政府及有关主管部门工作人员在地下空间开发利用监督管理工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他责任人员依法给予处分", .discipline⟩
theorem rule_6af9e89ced0c_35 (e : Evidence) :
    inspectCase check_6af9e89ced0c_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_6af9e89ced0c_35.situation = .yes ∧ e.responseScope check_6af9e89ced0c_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_6af9e89ced0c_35.branch e = .yes ∧
    e.record check_6af9e89ced0c_35.branch check_6af9e89ced0c_35.response = .yes :=
  documented_iff check_6af9e89ced0c_35 e
example : tests check_6af9e89ced0c_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282040f761d2
原文节选
第四十四条（节选）　对违反本条例规定的其他行为，依据《中华人民共和国城乡规划法》、《贵州省城乡规划条例》的相关规定予以处罚。
处理依据转引核对
-/
def check_134f0ac6503e_44 : Rule :=
  ⟨"对违反本条例规定的其他行为", "依据《中华人民共和国城乡规划法》、《贵州省城乡规划条例》的相关规定予以处罚", .refer⟩
theorem rule_134f0ac6503e_44 (e : Evidence) :
    inspectCase check_134f0ac6503e_44 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_134f0ac6503e_44.situation = .yes ∧ e.responseScope check_134f0ac6503e_44.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_134f0ac6503e_44.branch e = .yes ∧
    e.record check_134f0ac6503e_44.branch check_134f0ac6503e_44.response = .yes :=
  documented_iff check_134f0ac6503e_44 e
example : tests check_134f0ac6503e_44 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵阳市城市公共客运管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d193027132
原文节选
第二十七条（节选）　违反本条例第六条第二款、第九条、第十条、第十三条第二款、第二十条、第二十一条第一款、第二十二条、第二十三条、第二十四条规定之一，尚不构成犯罪的，对直接负责的主管人员和直接责任人员依法给予处分；造成经济损失的，依法赔偿。
处分对象及认定核对
-/
def check_77ce5fab741e_27 : Rule :=
  ⟨"违反本条例第六条第二款、第九条、第十条、第十三条第二款、第二十条、第二十一条第一款、第二十二条、第二十三条、第二十四条规定之一，尚不构成犯罪的", "对直接负责的主管人员和直接责任人员依法给予处分", .discipline⟩
theorem rule_77ce5fab741e_27 (e : Evidence) :
    inspectCase check_77ce5fab741e_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_77ce5fab741e_27.situation = .yes ∧ e.responseScope check_77ce5fab741e_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_77ce5fab741e_27.branch e = .yes ∧
    e.record check_77ce5fab741e_27.branch check_77ce5fab741e_27.response = .yes :=
  documented_iff check_77ce5fab741e_27 e
example : tests check_77ce5fab741e_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655b69f31d64
原文节选
第二十八条（节选）　节约用水管理工作人员玩忽职守、滥用职权、索贿受贿、徇私舞弊，尚未构成犯罪的，由其所在单位或者有关机关依法给予处分。
处分对象及认定核对
-/
def check_09ed195d39de_28 : Rule :=
  ⟨"节约用水管理工作人员玩忽职守、滥用职权、索贿受贿、徇私舞弊，尚未构成犯罪的", "由其所在单位或者有关机关依法给予处分", .discipline⟩
theorem rule_09ed195d39de_28 (e : Evidence) :
    inspectCase check_09ed195d39de_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_09ed195d39de_28.situation = .yes ∧ e.responseScope check_09ed195d39de_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_09ed195d39de_28.branch e = .yes ∧
    e.record check_09ed195d39de_28.branch check_09ed195d39de_28.response = .yes :=
  documented_iff check_09ed195d39de_28 e
example : tests check_09ed195d39de_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市城市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a17c294f2d7dba
原文节选
第五十一条（节选）　城市轨道交通运营单位违反本条例第三十二条第一款规定，不执行政府定价的，由价格主管部门依法给予处罚。
处罚条件及认定核对
-/
def check_eb030e4753ed_51 : Rule :=
  ⟨"城市轨道交通运营单位违反本条例第三十二条第一款规定，不执行政府定价的", "由价格主管部门依法给予处罚", .impose⟩
theorem rule_eb030e4753ed_51 (e : Evidence) :
    inspectCase check_eb030e4753ed_51 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_eb030e4753ed_51.situation = .yes ∧ e.responseScope check_eb030e4753ed_51.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_eb030e4753ed_51.branch e = .yes ∧
    e.record check_eb030e4753ed_51.branch check_eb030e4753ed_51.response = .yes :=
  documented_iff check_eb030e4753ed_51 e
example : tests check_eb030e4753ed_51 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市城镇养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d019077e192171a01
原文节选
第四十七条（节选）　各级人民政府、有关部门、有关单位的工作人员在养犬管理工作中有玩忽职守、滥用职权或者徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_36189ff49cb2_47 : Rule :=
  ⟨"各级人民政府、有关部门、有关单位的工作人员在养犬管理工作中有玩忽职守、滥用职权或者徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_36189ff49cb2_47 (e : Evidence) :
    inspectCase check_36189ff49cb2_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_36189ff49cb2_47.situation = .yes ∧ e.responseScope check_36189ff49cb2_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_36189ff49cb2_47.branch e = .yes ∧
    e.record check_36189ff49cb2_47.branch check_36189ff49cb2_47.response = .yes :=
  documented_iff check_36189ff49cb2_47 e
example : tests check_36189ff49cb2_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a065602dfa6626
原文节选
第四十九条（节选）　各级人民政府、有关主管部门、有关单位、有关工作人员违反本条例规定，在生活垃圾分类管理工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_2e9920133357_49 : Rule :=
  ⟨"各级人民政府、有关主管部门、有关单位、有关工作人员违反本条例规定，在生活垃圾分类管理工作中玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_2e9920133357_49 (e : Evidence) :
    inspectCase check_2e9920133357_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2e9920133357_49.situation = .yes ∧ e.responseScope check_2e9920133357_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2e9920133357_49.branch e = .yes ∧
    e.record check_2e9920133357_49.branch check_2e9920133357_49.response = .yes :=
  documented_iff check_2e9920133357_49 e
example : tests check_2e9920133357_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市大气污染防治办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0655ed8bd6615
原文节选
第三十九条（节选）　违反本办法第二十六条规定，施工单位未建立相应的扬尘污染防治责任制度和作业记录台帐，或者未明确专人具体负责施工或者作业现场扬尘污染防治管理工作，并且未按照规定公示相关信息的，由综合行政执法部门责令改正，处以1万元以上10万元以下罚款。
责令事项及前提核对
-/
def check_660c78b131a2_39 : Rule :=
  ⟨"违反本办法第二十六条规定，施工单位未建立相应的扬尘污染防治责任制度和作业记录台帐，或者未明确专人具体负责施工或者作业现场扬尘污染防治管理工作，并且未按照规定公示相关信息的", "由综合行政执法部门责令改正，处以1万元以上10万元以下罚款", .rectify⟩
theorem rule_660c78b131a2_39 (e : Evidence) :
    inspectCase check_660c78b131a2_39 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_660c78b131a2_39.situation = .yes ∧ e.responseScope check_660c78b131a2_39.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_660c78b131a2_39.branch e = .yes ∧
    e.record check_660c78b131a2_39.branch check_660c78b131a2_39.response = .yes :=
  documented_iff check_660c78b131a2_39 e
example : tests check_660c78b131a2_39 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵阳市实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d158ef798b
原文节选
第十六条（节选）　违反本办法的，依据《中华人民共和国国家通用语言文字法》以及有关法律法规的规定予以处罚。
处理依据转引核对
-/
def check_85adbc4b9672_16 : Rule :=
  ⟨"违反本办法的", "依据《中华人民共和国国家通用语言文字法》以及有关法律法规的规定予以处罚", .refer⟩
theorem rule_85adbc4b9672_16 (e : Evidence) :
    inspectCase check_85adbc4b9672_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_85adbc4b9672_16.situation = .yes ∧ e.responseScope check_85adbc4b9672_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_85adbc4b9672_16.branch e = .yes ∧
    e.record check_85adbc4b9672_16.branch check_85adbc4b9672_16.response = .yes :=
  documented_iff check_85adbc4b9672_16 e
example : tests check_85adbc4b9672_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文节选
第二十八条（节选）　建设工程安全生产监督管理部门工作人员不履行监督管理职责，玩忽职守、滥用职权、徇私舞弊，尚未构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_922c6e07c633_28 : Rule :=
  ⟨"建设工程安全生产监督管理部门工作人员不履行监督管理职责，玩忽职守、滥用职权、徇私舞弊，尚未构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_922c6e07c633_28 (e : Evidence) :
    inspectCase check_922c6e07c633_28 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_922c6e07c633_28.situation = .yes ∧ e.responseScope check_922c6e07c633_28.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_922c6e07c633_28.branch e = .yes ∧
    e.record check_922c6e07c633_28.branch check_922c6e07c633_28.response = .yes :=
  documented_iff check_922c6e07c633_28 e
example : tests check_922c6e07c633_28 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市建设工程安全生产管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d24397713e
原文节选
第二十九条（节选）　违反本规定其他规定的，依据《中华人民共和国安全生产法》、《建设工程安全生产管理条例》等相关法律法规的有关规定予以处罚。
处理依据转引核对
-/
def check_922c6e07c633_29 : Rule :=
  ⟨"违反本规定其他规定的", "依据《中华人民共和国安全生产法》、《建设工程安全生产管理条例》等相关法律法规的有关规定予以处罚", .refer⟩
theorem rule_922c6e07c633_29 (e : Evidence) :
    inspectCase check_922c6e07c633_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_922c6e07c633_29.situation = .yes ∧ e.responseScope check_922c6e07c633_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_922c6e07c633_29.branch e = .yes ∧
    e.record check_922c6e07c633_29.branch check_922c6e07c633_29.response = .yes :=
  documented_iff check_922c6e07c633_29 e
example : tests check_922c6e07c633_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第二十七条（节选）　造成建设工程抗震质量不符合规定标准的，依法承担返工、修理以及赔偿责任；情节严重的，责令停业整顿，吊销资质证书。
赔偿和致损归属核对
-/
def check_d8e6ea65a6e3_27 : Rule :=
  ⟨"造成建设工程抗震质量不符合规定标准的", "依法承担返工、修理以及赔偿责任", .compensate⟩
theorem rule_d8e6ea65a6e3_27 (e : Evidence) :
    inspectCase check_d8e6ea65a6e3_27 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d8e6ea65a6e3_27.situation = .yes ∧ e.responseScope check_d8e6ea65a6e3_27.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d8e6ea65a6e3_27.branch e = .yes ∧
    e.record check_d8e6ea65a6e3_27.branch check_d8e6ea65a6e3_27.response = .yes :=
  documented_iff check_d8e6ea65a6e3_27 e
example : tests check_d8e6ea65a6e3_27 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《贵阳市建设工程抗震管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d377cf7178
原文节选
第二十九条（节选）　住房城乡建设等有关主管部门及其工作人员，在建设工程抗震管理工作中未依法履行职责或者玩忽职守、滥用职权、徇私舞弊、索贿受贿，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_d8e6ea65a6e3_29 : Rule :=
  ⟨"住房城乡建设等有关主管部门及其工作人员，在建设工程抗震管理工作中未依法履行职责或者玩忽职守、滥用职权、徇私舞弊、索贿受贿，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_d8e6ea65a6e3_29 (e : Evidence) :
    inspectCase check_d8e6ea65a6e3_29 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d8e6ea65a6e3_29.situation = .yes ∧ e.responseScope check_d8e6ea65a6e3_29.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d8e6ea65a6e3_29.branch e = .yes ∧
    e.record check_d8e6ea65a6e3_29.branch check_d8e6ea65a6e3_29.response = .yes :=
  documented_iff check_d8e6ea65a6e3_29 e
example : tests check_d8e6ea65a6e3_29 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市房屋专项维修资金管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cf14f69c10522
原文节选
第三十八条（节选）　住房城乡建设主管部门和其他有关部门及其工作人员不履行本条例规定职责或者玩忽职守、滥用职权、徇私舞弊尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_cc57744a5e67_38 : Rule :=
  ⟨"住房城乡建设主管部门和其他有关部门及其工作人员不履行本条例规定职责或者玩忽职守、滥用职权、徇私舞弊尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_cc57744a5e67_38 (e : Evidence) :
    inspectCase check_cc57744a5e67_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_cc57744a5e67_38.situation = .yes ∧ e.responseScope check_cc57744a5e67_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_cc57744a5e67_38.branch e = .yes ∧
    e.record check_cc57744a5e67_38.branch check_cc57744a5e67_38.response = .yes :=
  documented_iff check_cc57744a5e67_38 e
example : tests check_cc57744a5e67_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市捐献遗体和角膜办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d130b27642
原文节选
第十六条（节选）　从事捐献遗体和角膜登记、接受工作的人员违反本办法规定，尚不构成犯罪的，由有关机关依法给予处分。
处分对象及认定核对
-/
def check_9ac3a00d9317_16 : Rule :=
  ⟨"从事捐献遗体和角膜登记、接受工作的人员违反本办法规定，尚不构成犯罪的", "由有关机关依法给予处分", .discipline⟩
theorem rule_9ac3a00d9317_16 (e : Evidence) :
    inspectCase check_9ac3a00d9317_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9ac3a00d9317_16.situation = .yes ∧ e.responseScope check_9ac3a00d9317_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9ac3a00d9317_16.branch e = .yes ∧
    e.record check_9ac3a00d9317_16.branch check_9ac3a00d9317_16.response = .yes :=
  documented_iff check_9ac3a00d9317_16 e
example : tests check_9ac3a00d9317_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市推进文明城市建设规定》
https://flk.npc.gov.cn/detail?id=ff808181971b897301978238d1410406
原文节选
第二十二条（节选）　有关主管部门工作人员在文明城市建设工作中不履行本规定职责或者玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_25bb6aea62f4_22 : Rule :=
  ⟨"有关主管部门工作人员在文明城市建设工作中不履行本规定职责或者玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_25bb6aea62f4_22 (e : Evidence) :
    inspectCase check_25bb6aea62f4_22 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_25bb6aea62f4_22.situation = .yes ∧ e.responseScope check_25bb6aea62f4_22.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_25bb6aea62f4_22.branch e = .yes ∧
    e.record check_25bb6aea62f4_22.branch check_25bb6aea62f4_22.response = .yes :=
  documented_iff check_25bb6aea62f4_22 e
example : tests check_25bb6aea62f4_22 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市档案管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d13fdd797c
原文节选
第十七条（节选）　违反本规定的，由市、县级档案管理部门按照《中华人民共和国档案法》、《贵州省档案条例》等法律法规的规定予以处罚。
处罚条件及认定核对
-/
def check_aeb66d2ed47f_17 : Rule :=
  ⟨"违反本规定的", "由市、县级档案管理部门按照《中华人民共和国档案法》、《贵州省档案条例》等法律法规的规定予以处罚", .impose⟩
theorem rule_aeb66d2ed47f_17 (e : Evidence) :
    inspectCase check_aeb66d2ed47f_17 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_aeb66d2ed47f_17.situation = .yes ∧ e.responseScope check_aeb66d2ed47f_17.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_aeb66d2ed47f_17.branch e = .yes ∧
    e.record check_aeb66d2ed47f_17.branch check_aeb66d2ed47f_17.response = .yes :=
  documented_iff check_aeb66d2ed47f_17 e
example : tests check_aeb66d2ed47f_17 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市殡葬管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d3db6479ed
原文节选
第三十八条（节选）　国家工作人员在殡葬管理工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，由有关机关对直接负责的主管人员和其他直接责任人依法给予处分。
处分对象及认定核对
-/
def check_db227fe0cec8_38 : Rule :=
  ⟨"国家工作人员在殡葬管理工作中滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "由有关机关对直接负责的主管人员和其他直接责任人依法给予处分", .discipline⟩
theorem rule_db227fe0cec8_38 (e : Evidence) :
    inspectCase check_db227fe0cec8_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_db227fe0cec8_38.situation = .yes ∧ e.responseScope check_db227fe0cec8_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_db227fe0cec8_38.branch e = .yes ∧
    e.record check_db227fe0cec8_38.branch check_db227fe0cec8_38.response = .yes :=
  documented_iff check_db227fe0cec8_38 e
example : tests check_db227fe0cec8_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第四十二条（节选）　违反本条例其他规定的，依照有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_83ead596ad44_42 : Rule :=
  ⟨"违反本条例其他规定的", "依照有关法律、法规的规定予以处罚", .refer⟩
theorem rule_83ead596ad44_42 (e : Evidence) :
    inspectCase check_83ead596ad44_42 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_83ead596ad44_42.situation = .yes ∧ e.responseScope check_83ead596ad44_42.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_83ead596ad44_42.branch e = .yes ∧
    e.record check_83ead596ad44_42.branch check_83ead596ad44_42.response = .yes :=
  documented_iff check_83ead596ad44_42 e
example : tests check_83ead596ad44_42 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵阳市湿地公园保护管理规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0bf4c8f0de3
原文节选
第三十三条（节选）　违反本规定的其他行为，由有关主管部门按照相关法律、法规的规定处罚。
处罚条件及认定核对
-/
def check_c73f9a51d1e1_33 : Rule :=
  ⟨"违反本规定的其他行为", "由有关主管部门按照相关法律、法规的规定处罚", .impose⟩
theorem rule_c73f9a51d1e1_33 (e : Evidence) :
    inspectCase check_c73f9a51d1e1_33 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c73f9a51d1e1_33.situation = .yes ∧ e.responseScope check_c73f9a51d1e1_33.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c73f9a51d1e1_33.branch e = .yes ∧
    e.record check_c73f9a51d1e1_33.branch check_c73f9a51d1e1_33.response = .yes :=
  documented_iff check_c73f9a51d1e1_33 e
example : tests check_c73f9a51d1e1_33 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d2b63a79c2
原文节选
第四十七条（节选）　违反本条例规定的其他违法行为，依照有关法律法规的规定予以处罚。
处理依据转引核对
-/
def check_2daf069caf0e_47 : Rule :=
  ⟨"违反本条例规定的其他违法行为", "依照有关法律法规的规定予以处罚", .refer⟩
theorem rule_2daf069caf0e_47 (e : Evidence) :
    inspectCase check_2daf069caf0e_47 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_2daf069caf0e_47.situation = .yes ∧ e.responseScope check_2daf069caf0e_47.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_2daf069caf0e_47.branch e = .yes ∧
    e.record check_2daf069caf0e_47.branch check_2daf069caf0e_47.response = .yes :=
  documented_iff check_2daf069caf0e_47 e
example : tests check_2daf069caf0e_47 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵阳市环城林带建设保护办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655c2e181d7f
原文节选
第十八条（节选）　违反本办法，依照《中华人民共和国森林法》、《贵州省森林条例》及有关法律法规的规定予以处罚。
处理依据转引核对
-/
def check_3fda07564dcd_18 : Rule :=
  ⟨"违反本办法", "依照《中华人民共和国森林法》、《贵州省森林条例》及有关法律法规的规定予以处罚", .refer⟩
theorem rule_3fda07564dcd_18 (e : Evidence) :
    inspectCase check_3fda07564dcd_18 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_3fda07564dcd_18.situation = .yes ∧ e.responseScope check_3fda07564dcd_18.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_3fda07564dcd_18.branch e = .yes ∧
    e.record check_3fda07564dcd_18.branch check_3fda07564dcd_18.response = .yes :=
  documented_iff check_3fda07564dcd_18 e
example : tests check_3fda07564dcd_18 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵阳市生态公益林补偿办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d1d6367659
原文节选
第十五条（节选）　违反本办法第十三条第二款规定，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分，追回侵占、挪用、截留的资金。
处分对象及认定核对
-/
def check_171765caf3f5_15 : Rule :=
  ⟨"违反本办法第十三条第二款规定，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分，追回侵占、挪用、截留的资金", .discipline⟩
theorem rule_171765caf3f5_15 (e : Evidence) :
    inspectCase check_171765caf3f5_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_171765caf3f5_15.situation = .yes ∧ e.responseScope check_171765caf3f5_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_171765caf3f5_15.branch e = .yes ∧
    e.record check_171765caf3f5_15.branch check_171765caf3f5_15.response = .yes :=
  documented_iff check_171765caf3f5_15 e
example : tests check_171765caf3f5_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市生态公益林补偿办法》
https://flk.npc.gov.cn/detail?id=ff8081818364d9030183c9d1d6367659
原文节选
第十六条（节选）　林业主管部门和有关主管部门的工作人员玩忽职守、滥用职权、徇私舞弊尚不构成犯罪的，依法给予处分。
处分对象及认定核对
-/
def check_171765caf3f5_16 : Rule :=
  ⟨"林业主管部门和有关主管部门的工作人员玩忽职守、滥用职权、徇私舞弊尚不构成犯罪的", "依法给予处分", .discipline⟩
theorem rule_171765caf3f5_16 (e : Evidence) :
    inspectCase check_171765caf3f5_16 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_171765caf3f5_16.situation = .yes ∧ e.responseScope check_171765caf3f5_16.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_171765caf3f5_16.branch e = .yes ∧
    e.record check_171765caf3f5_16.branch check_171765caf3f5_16.response = .yes :=
  documented_iff check_171765caf3f5_16 e
example : tests check_171765caf3f5_16 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第四十五条（节选）　违反本条例规定，不依法履行职责的，依照有关规定追究主管人员和其他直接责任人员的责任。
处理依据转引核对
-/
def check_9eca3a134421_45 : Rule :=
  ⟨"违反本条例规定，不依法履行职责的", "依照有关规定追究主管人员和其他直接责任人员的责任", .refer⟩
theorem rule_9eca3a134421_45 (e : Evidence) :
    inspectCase check_9eca3a134421_45 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_9eca3a134421_45.situation = .yes ∧ e.responseScope check_9eca3a134421_45.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_9eca3a134421_45.branch e = .yes ∧
    e.record check_9eca3a134421_45.branch check_9eca3a134421_45.response = .yes :=
  documented_iff check_9eca3a134421_45 e
example : tests check_9eca3a134421_45 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

/- 《贵阳市禁止选择性终止妊娠规定》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec07d1c207f93
原文节选
第十五条（节选）　违反本规定第十一条第一款规定的，由县级以上人民政府卫生和计划生育行政主管部门对直接负责的主管人员以及直接责任人员给予行政处分；情节严重的，吊销执业证书。
处分对象及认定核对
-/
def check_4eca6855f486_15 : Rule :=
  ⟨"违反本规定第十一条第一款规定的", "由县级以上人民政府卫生和计划生育行政主管部门对直接负责的主管人员以及直接责任人员给予行政处分", .discipline⟩
theorem rule_4eca6855f486_15 (e : Evidence) :
    inspectCase check_4eca6855f486_15 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_4eca6855f486_15.situation = .yes ∧ e.responseScope check_4eca6855f486_15.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_4eca6855f486_15.branch e = .yes ∧
    e.record check_4eca6855f486_15.branch check_4eca6855f486_15.response = .yes :=
  documented_iff check_4eca6855f486_15 e
example : tests check_4eca6855f486_15 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d2f8c17163
原文节选
第三十条（节选）　违反本条例第二十四条规定，截留或者挪用科普经费、科普基金、单位或者个人捐赠用于科普事业的财物的，由有关机关责令限期返还；对负有责任的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_c61c8de13d92_30 : Rule :=
  ⟨"违反本条例第二十四条规定，截留或者挪用科普经费、科普基金、单位或者个人捐赠用于科普事业的财物的", "由有关机关责令限期返还", .rectify⟩
theorem rule_c61c8de13d92_30 (e : Evidence) :
    inspectCase check_c61c8de13d92_30 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_c61c8de13d92_30.situation = .yes ∧ e.responseScope check_c61c8de13d92_30.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_c61c8de13d92_30.branch e = .yes ∧
    e.record check_c61c8de13d92_30.branch check_c61c8de13d92_30.response = .yes :=
  documented_iff check_c61c8de13d92_30 e
example : tests check_c61c8de13d92_30 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第三十六条（节选）　违反本条例规定的违法行为，法律、法规有行政处罚规定的，依法处罚。
处罚条件及认定核对
-/
def check_43158a6b936e_36 : Rule :=
  ⟨"违反本条例规定的违法行为，法律、法规有行政处罚规定的", "依法处罚", .impose⟩
theorem rule_43158a6b936e_36 (e : Evidence) :
    inspectCase check_43158a6b936e_36 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43158a6b936e_36.situation = .yes ∧ e.responseScope check_43158a6b936e_36.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43158a6b936e_36.branch e = .yes ∧
    e.record check_43158a6b936e_36.branch check_43158a6b936e_36.response = .yes :=
  documented_iff check_43158a6b936e_36 e
example : tests check_43158a6b936e_36 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a17c2777e37da8
原文节选
第三十七条（节选）　各级人民政府、林业和园林绿化等有关主管部门、事业单位和国有企业的工作人员违反本条例规定，不履行本条例规定职责或者滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_43158a6b936e_37 : Rule :=
  ⟨"各级人民政府、林业和园林绿化等有关主管部门、事业单位和国有企业的工作人员违反本条例规定，不履行本条例规定职责或者滥用职权、玩忽职守、徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_43158a6b936e_37 (e : Evidence) :
    inspectCase check_43158a6b936e_37 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_43158a6b936e_37.situation = .yes ∧ e.responseScope check_43158a6b936e_37.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_43158a6b936e_37.branch e = .yes ∧
    e.record check_43158a6b936e_37.branch check_43158a6b936e_37.response = .yes :=
  documented_iff check_43158a6b936e_37 e
example : tests check_43158a6b936e_37 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市街道办事处工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183b6c3981f0ce1
原文节选
第四十九条（节选）　县级以上人民政府及其职能部门、街道办事处和相关工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的，由有关机关责令改正、通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分。
责令事项及前提核对
-/
def check_84d00649208b_49 : Rule :=
  ⟨"县级以上人民政府及其职能部门、街道办事处和相关工作人员违反本条例规定，玩忽职守、滥用职权、徇私舞弊，尚不构成犯罪的", "由有关机关责令改正、通报批评，对直接负责的主管人员和其他直接责任人员依法给予处分", .rectify⟩
theorem rule_84d00649208b_49 (e : Evidence) :
    inspectCase check_84d00649208b_49 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_84d00649208b_49.situation = .yes ∧ e.responseScope check_84d00649208b_49.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_84d00649208b_49.branch e = .yes ∧
    e.record check_84d00649208b_49.branch check_84d00649208b_49.response = .yes :=
  documented_iff check_84d00649208b_49 e
example : tests check_84d00649208b_49 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .documented] := by rfl

/- 《贵阳市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017eee64fd7a7f4f
原文节选
第六十一条（节选）　有关机关、社团组织及其工作人员，在道路交通安全管理工作中玩忽职守、滥用职权、徇私舞弊或者不履行本条例规定职责尚不构成犯罪的，对直接负责的主管人员和其他责任人员依法给予处分。
处分对象及认定核对
-/
def check_ff29260a9f8b_61 : Rule :=
  ⟨"有关机关、社团组织及其工作人员，在道路交通安全管理工作中玩忽职守、滥用职权、徇私舞弊或者不履行本条例规定职责尚不构成犯罪的", "对直接负责的主管人员和其他责任人员依法给予处分", .discipline⟩
theorem rule_ff29260a9f8b_61 (e : Evidence) :
    inspectCase check_ff29260a9f8b_61 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff29260a9f8b_61.situation = .yes ∧ e.responseScope check_ff29260a9f8b_61.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff29260a9f8b_61.branch e = .yes ∧
    e.record check_ff29260a9f8b_61.branch check_ff29260a9f8b_61.response = .yes :=
  documented_iff check_ff29260a9f8b_61 e
example : tests check_ff29260a9f8b_61 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市阿哈水库水资源环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efcb2a10c51a9
原文节选
第三十一条（节选）　各级人民政府、有关部门或者单位的工作人员在管理工作中有玩忽职守、滥用职权或者徇私舞弊，尚不构成犯罪的，对直接负责的主管人员和其他直接责任人员依法给予处分。
处分对象及认定核对
-/
def check_97601d8be6a2_31 : Rule :=
  ⟨"各级人民政府、有关部门或者单位的工作人员在管理工作中有玩忽职守、滥用职权或者徇私舞弊，尚不构成犯罪的", "对直接负责的主管人员和其他直接责任人员依法给予处分", .discipline⟩
theorem rule_97601d8be6a2_31 (e : Evidence) :
    inspectCase check_97601d8be6a2_31 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_97601d8be6a2_31.situation = .yes ∧ e.responseScope check_97601d8be6a2_31.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_97601d8be6a2_31.branch e = .yes ∧
    e.record check_97601d8be6a2_31.branch check_97601d8be6a2_31.response = .yes :=
  documented_iff check_97601d8be6a2_31 e
example : tests check_97601d8be6a2_31 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《贵阳市青岩古镇保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0655f9aaa1da0
原文节选
第四十三条（节选）　违反本条例规定造成经济损失的，依法承担赔偿责任。
赔偿和致损归属核对
-/
def check_d95d3177fdf7_43 : Rule :=
  ⟨"违反本条例规定造成经济损失的", "依法承担赔偿责任", .compensate⟩
theorem rule_d95d3177fdf7_43 (e : Evidence) :
    inspectCase check_d95d3177fdf7_43 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_d95d3177fdf7_43.situation = .yes ∧ e.responseScope check_d95d3177fdf7_43.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_d95d3177fdf7_43.branch e = .yes ∧
    e.record check_d95d3177fdf7_43.branch check_d95d3177fdf7_43.response = .yes :=
  documented_iff check_d95d3177fdf7_43 e
example : tests check_d95d3177fdf7_43 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .pending, .documented] := by rfl

/- 《贵阳市非公有制经济组织工会规定》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d4af8f719a
原文节选
第十四条（节选）　违反本规定，依照《中华人民共和国工会法》及有关法律、法规的规定予以处罚。
处理依据转引核对
-/
def check_ff41234132fb_14 : Rule :=
  ⟨"违反本规定", "依照《中华人民共和国工会法》及有关法律、法规的规定予以处罚", .refer⟩
theorem rule_ff41234132fb_14 (e : Evidence) :
    inspectCase check_ff41234132fb_14 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_ff41234132fb_14.situation = .yes ∧ e.responseScope check_ff41234132fb_14.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_ff41234132fb_14.branch e = .yes ∧
    e.record check_ff41234132fb_14.branch check_ff41234132fb_14.response = .yes :=
  documented_iff check_ff41234132fb_14 e
example : tests check_ff41234132fb_14 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement
