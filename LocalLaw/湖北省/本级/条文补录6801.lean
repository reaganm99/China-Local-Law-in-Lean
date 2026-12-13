import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第四条（节选）　县级人民政府负责实施义务教育的具体管理工作，
分工和事项分别核对
-/
def check_ff0a24b463c4_4 : Rule :=
  ⟨"县级人民政府", "", .responsible, none, "实施义务教育的具体管理工作"⟩
theorem rule_ff0a24b463c4_4 (e : Evidence) :
    review check_ff0a24b463c4_4 e = .matched ↔ confirmed check_ff0a24b463c4_4 e :=
  matched_iff check_ff0a24b463c4_4 e
example : tests check_ff0a24b463c4_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第三十八条（节选）　省人民政府教育行政部门统一组织中小学教师资格考试和资格认定，
分工和事项分别核对
-/
def check_ff0a24b463c4_38 : Rule :=
  ⟨"省人民政府教育行政部门", "统一", .organize, none, "中小学教师资格考试和资格认定"⟩
theorem rule_ff0a24b463c4_38 (e : Evidence) :
    review check_ff0a24b463c4_38 e = .matched ↔ confirmed check_ff0a24b463c4_38 e :=
  matched_iff check_ff0a24b463c4_38 e
example : tests check_ff0a24b463c4_38 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《湖北省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cb71b5f7e9c
原文节选
第十六条（节选）　常务委员会有关工作机构依法协助财政经济委员会开展有关具体监督工作。
分工和事项分别核对
-/
def check_d82efa15a255_16 : Rule :=
  ⟨"常务委员会有关工作机构", "依法", .assist, none, "财政经济委员会开展有关具体监督工作"⟩
theorem rule_d82efa15a255_16 (e : Evidence) :
    review check_d82efa15a255_16 e = .matched ↔ confirmed check_d82efa15a255_16 e :=
  matched_iff check_d82efa15a255_16 e
example : tests check_d82efa15a255_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第三十条（节选）　综合监督管理机构负责招标投标信用体系建设，
分工和事项分别核对
-/
def check_f89ec83c9176_30 : Rule :=
  ⟨"综合监督管理机构", "", .responsible, none, "招标投标信用体系建设"⟩
theorem rule_f89ec83c9176_30 (e : Evidence) :
    review check_f89ec83c9176_30 e = .matched ↔ confirmed check_f89ec83c9176_30 e :=
  matched_iff check_f89ec83c9176_30 e
example : tests check_f89ec83c9176_30 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖北省地质矿产勘查管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb4b7b88e1793
原文节选
第四条（节选）　省地质矿产管理部门负责对全省地质矿产勘查年度计划执行情况实施监督检查，
分工和事项分别核对
-/
def check_f9b96ddbc9d3_4 : Rule :=
  ⟨"省地质矿产管理部门", "", .responsible, none, "对全省地质矿产勘查年度计划执行情况实施监督检查"⟩
theorem rule_f9b96ddbc9d3_4 (e : Evidence) :
    review check_f9b96ddbc9d3_4 e = .matched ↔ confirmed check_f9b96ddbc9d3_4 e :=
  matched_iff check_f9b96ddbc9d3_4 e
example : tests check_f9b96ddbc9d3_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖北省实施《中华人民共和国归侨侨眷权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f2c6b77283d
原文节选
第四条（节选）　本省各级人民政府侨务部门负责管理本行政区域内的侨务工作，
分工和事项分别核对
-/
def check_51376753f2ce_4 : Rule :=
  ⟨"本省各级人民政府侨务部门", "", .responsible, none, "管理本行政区域内的侨务工作"⟩
theorem rule_51376753f2ce_4 (e : Evidence) :
    review check_51376753f2ce_4 e = .matched ↔ confirmed check_51376753f2ce_4 e :=
  matched_iff check_51376753f2ce_4 e
example : tests check_51376753f2ce_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖北省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb271854f0a56
原文节选
第五条（节选）　村民委员会依法协助乡级人民政府做好农村社会治理和公共服务等工作，
分工和事项分别核对
-/
def check_d83a689ed2cf_5 : Rule :=
  ⟨"村民委员会", "依法", .assist, none, "乡级人民政府做好农村社会治理和公共服务等工作"⟩
theorem rule_d83a689ed2cf_5 (e : Evidence) :
    review check_d83a689ed2cf_5 e = .matched ↔ confirmed check_d83a689ed2cf_5 e :=
  matched_iff check_d83a689ed2cf_5 e
example : tests check_d83a689ed2cf_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《湖北省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a8133290d
原文节选
第三条（节选）　省人民政府渔业行政主管部门主管全省渔业工作；
分工和明示地域核对
-/
def check_0cb718d21210_3 : Rule :=
  ⟨"省人民政府渔业行政主管部门", "", .inCharge, (some "全省"), "渔业工作"⟩
theorem rule_0cb718d21210_3 (e : Evidence) :
    review check_0cb718d21210_3 e = .matched ↔ confirmed check_0cb718d21210_3 e :=
  matched_iff check_0cb718d21210_3 e
example : tests check_0cb718d21210_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第三条（节选）　县级以上烟草专卖行政主管部门负责本辖区内烟草专卖工作，
分工和明示地域核对
-/
def check_2ebef7767791_3 : Rule :=
  ⟨"县级以上烟草专卖行政主管部门", "", .responsible, (some "本辖区内"), "烟草专卖工作"⟩
theorem rule_2ebef7767791_3 (e : Evidence) :
    review check_2ebef7767791_3 e = .matched ↔ confirmed check_2ebef7767791_3 e :=
  matched_iff check_2ebef7767791_3 e
example : tests check_2ebef7767791_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖北省就业促进条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f13063127e4
原文节选
第七条（节选）　县级以上人民政府人力资源和社会保障部门具体负责本行政区域内的促进就业工作，
分工和明示地域核对
-/
def check_436973e351c5_7 : Rule :=
  ⟨"县级以上人民政府人力资源和社会保障部门", "具体", .responsible, (some "本行政区域内的"), "促进就业工作"⟩
theorem rule_436973e351c5_7 (e : Evidence) :
    review check_436973e351c5_7 e = .matched ↔ confirmed check_436973e351c5_7 e :=
  matched_iff check_436973e351c5_7 e
example : tests check_436973e351c5_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第十四条（节选）　省人民政府组织编制全省开发区总体发展规划，
分工和事项分别核对
-/
def check_6bc1d3a5fdd7_14 : Rule :=
  ⟨"省人民政府", "", .organize, none, "编制全省开发区总体发展规划"⟩
theorem rule_6bc1d3a5fdd7_14 (e : Evidence) :
    review check_6bc1d3a5fdd7_14 e = .matched ↔ confirmed check_6bc1d3a5fdd7_14 e :=
  matched_iff check_6bc1d3a5fdd7_14 e
example : tests check_6bc1d3a5fdd7_14 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第五条（节选）　县级以上精神文明建设指导机构负责本行政区域内志愿服务的统筹规划、协调指导和督促检查等工作。
分工和明示地域核对
-/
def check_2ea001829bc1_5 : Rule :=
  ⟨"县级以上精神文明建设指导机构", "", .responsible, (some "本行政区域内"), "志愿服务的统筹规划、协调指导和督促检查等工作"⟩
theorem rule_2ea001829bc1_5 (e : Evidence) :
    review check_2ea001829bc1_5 e = .matched ↔ confirmed check_2ea001829bc1_5 e :=
  matched_iff check_2ea001829bc1_5 e
example : tests check_2ea001829bc1_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第五条（节选）　县级以上人民政府交通运输主管部门主管本行政区域内水路交通工作。
分工和明示地域核对
-/
def check_9e49b8e8a7f1_5 : Rule :=
  ⟨"县级以上人民政府交通运输主管部门", "", .inCharge, (some "本行政区域内"), "水路交通工作"⟩
theorem rule_9e49b8e8a7f1_5 (e : Evidence) :
    review check_9e49b8e8a7f1_5 e = .matched ↔ confirmed check_9e49b8e8a7f1_5 e :=
  matched_iff check_9e49b8e8a7f1_5 e
example : tests check_9e49b8e8a7f1_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖北省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d33c01c6e
原文节选
第四条（节选）　县级以上人民政府司法行政部门主管本行政区域内的法制宣传教育工作；
分工和明示地域核对
-/
def check_aee6523730c0_4 : Rule :=
  ⟨"县级以上人民政府司法行政部门", "", .inCharge, (some "本行政区域内的"), "法制宣传教育工作"⟩
theorem rule_aee6523730c0_4 (e : Evidence) :
    review check_aee6523730c0_4 e = .matched ↔ confirmed check_aee6523730c0_4 e :=
  matched_iff check_aee6523730c0_4 e
example : tests check_aee6523730c0_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第五条（节选）　法律援助机构具体负责受理、审查法律援助申请，
分工和事项分别核对
-/
def check_09bf010a5a0e_5 : Rule :=
  ⟨"法律援助机构", "具体", .responsible, none, "受理、审查法律援助申请"⟩
theorem rule_09bf010a5a0e_5 (e : Evidence) :
    review check_09bf010a5a0e_5 e = .matched ↔ confirmed check_09bf010a5a0e_5 e :=
  matched_iff check_09bf010a5a0e_5 e
example : tests check_09bf010a5a0e_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖北省测绘管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c9f181bdd
原文节选
第四条（节选）　省人民政府测绘行政主管部门，负责全省测绘工作的统一监督管理；
分工和明示地域核对
-/
def check_ee0d4604dfa3_4 : Rule :=
  ⟨"省人民政府测绘行政主管部门", "", .responsible, (some "全省"), "测绘工作的统一监督管理"⟩
theorem rule_ee0d4604dfa3_4 (e : Evidence) :
    review check_ee0d4604dfa3_4 e = .matched ↔ confirmed check_ee0d4604dfa3_4 e :=
  matched_iff check_ee0d4604dfa3_4 e
example : tests check_ee0d4604dfa3_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第四条（节选）　各级人民政府负责本行政区域的消防工作，
分工和明示地域核对
-/
def check_0292a1a33743_4 : Rule :=
  ⟨"各级人民政府", "", .responsible, (some "本行政区域的"), "消防工作"⟩
theorem rule_0292a1a33743_4 (e : Evidence) :
    review check_0292a1a33743_4 e = .matched ↔ confirmed check_0292a1a33743_4 e :=
  matched_iff check_0292a1a33743_4 e
example : tests check_0292a1a33743_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖北省物业服务和管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb2a4f2360dbd
原文节选
第五条（节选）　居（村）民委员会协助街道办事处、乡镇人民政府做好与物业服务有关的工作。
分工和事项分别核对
-/
def check_298c3d502484_5 : Rule :=
  ⟨"居（村）民委员会", "", .assist, none, "街道办事处、乡镇人民政府做好与物业服务有关的工作"⟩
theorem rule_298c3d502484_5 (e : Evidence) :
    review check_298c3d502484_5 e = .matched ↔ confirmed check_298c3d502484_5 e :=
  matched_iff check_298c3d502484_5 e
example : tests check_298c3d502484_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第三条（节选）　省人民政府地质矿产部门主管全省矿产资源开采的监督管理工作；
分工和明示地域核对
-/
def check_5816917c217b_3 : Rule :=
  ⟨"省人民政府地质矿产部门", "", .inCharge, (some "全省"), "矿产资源开采的监督管理工作"⟩
theorem rule_5816917c217b_3 (e : Evidence) :
    review check_5816917c217b_3 e = .matched ↔ confirmed check_5816917c217b_3 e :=
  matched_iff check_5816917c217b_3 e
example : tests check_5816917c217b_3 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖北省磷石膏污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d3c3337ddd
原文节选
第四条（节选）　各级人民政府负责本行政区域内磷石膏污染防治工作，
分工和明示地域核对
-/
def check_218f6b4eadcd_4 : Rule :=
  ⟨"各级人民政府", "", .responsible, (some "本行政区域内"), "磷石膏污染防治工作"⟩
theorem rule_218f6b4eadcd_4 (e : Evidence) :
    review check_218f6b4eadcd_4 e = .matched ↔ confirmed check_218f6b4eadcd_4 e :=
  matched_iff check_218f6b4eadcd_4 e
example : tests check_218f6b4eadcd_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第七条（节选）　各部门所属单位负责本单位行政事业性国有资产的具体管理，
分工和事项分别核对
-/
def check_c95021a4b8fc_7 : Rule :=
  ⟨"各部门所属单位", "", .responsible, none, "本单位行政事业性国有资产的具体管理"⟩
theorem rule_c95021a4b8fc_7 (e : Evidence) :
    review check_c95021a4b8fc_7 e = .matched ↔ confirmed check_c95021a4b8fc_7 e :=
  matched_iff check_c95021a4b8fc_7 e
example : tests check_c95021a4b8fc_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第十条（节选）　有关乡镇人民政府协助国家公园管理机构加强生态管护。
分工和事项分别核对
-/
def check_c51764d30e3d_10 : Rule :=
  ⟨"有关乡镇人民政府", "", .assist, none, "国家公园管理机构加强生态管护"⟩
theorem rule_c51764d30e3d_10 (e : Evidence) :
    review check_c51764d30e3d_10 e = .matched ↔ confirmed check_c51764d30e3d_10 e :=
  matched_iff check_c51764d30e3d_10 e
example : tests check_c51764d30e3d_10 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
