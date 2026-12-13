import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《宁波国家高新技术产业开发区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e82530169c23dc8d86bc8
原文节选
第六条（节选）　高新区管理委员会所属职能机构，具体负责高新区各项社会行政管理事务。
分工和事项分别核对
-/
def check_97021d2cfcef_6 : Rule :=
  ⟨"高新区管理委员会所属职能机构", "具体", .responsible, none, "高新区各项社会行政管理事务"⟩
theorem rule_97021d2cfcef_6 (e : Evidence) :
    review check_97021d2cfcef_6 e = .matched ↔ confirmed check_97021d2cfcef_6 e :=
  matched_iff check_97021d2cfcef_6 e
example : tests check_97021d2cfcef_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《宁波市余姚江水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905e181b32358a
原文节选
第八条（节选）　生态环境主管部门依法组织实施国家、省规定的水污染防治排放标准。
分工和事项分别核对
-/
def check_9ffaadf3ac04_8 : Rule :=
  ⟨"生态环境主管部门", "依法", .organize, none, "实施国家、省规定的水污染防治排放标准"⟩
theorem rule_9ffaadf3ac04_8 (e : Evidence) :
    review check_9ffaadf3ac04_8 e = .matched ↔ confirmed check_9ffaadf3ac04_8 e :=
  matched_iff check_9ffaadf3ac04_8 e
example : tests check_9ffaadf3ac04_8 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《宁波市农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f017312aa614c2a86
原文节选
第四条（节选）　市和区县（市）农业机械管理部门负责本行政区域内农业机械化促进和农业机械管理工作，
分工和明示地域核对
-/
def check_4c123555cc00_4 : Rule :=
  ⟨"市和区县（市）农业机械管理部门", "", .responsible, (some "本行政区域内"), "农业机械化促进和农业机械管理工作"⟩
theorem rule_4c123555cc00_4 (e : Evidence) :
    review check_4c123555cc00_4 e = .matched ↔ confirmed check_4c123555cc00_4 e :=
  matched_iff check_4c123555cc00_4 e
example : tests check_4c123555cc00_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《宁波市出租房安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8a6b9dc45ff
原文节选
第六条（节选）　村（居）民委员会依法组织村（居）民开展出租房安全管理相关自治活动，
分工和事项分别核对
-/
def check_51ede8742c23_6 : Rule :=
  ⟨"村（居）民委员会", "依法", .organize, none, "村（居）民开展出租房安全管理相关自治活动"⟩
theorem rule_51ede8742c23_6 (e : Evidence) :
    review check_51ede8742c23_6 e = .matched ↔ confirmed check_51ede8742c23_6 e :=
  matched_iff check_51ede8742c23_6 e
example : tests check_51ede8742c23_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《宁波市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d1f3271aa597c
原文节选
第十三条（节选）　市容环境卫生主管部门组织实施市容环境卫生责任区管理制度，
分工和事项分别核对
-/
def check_df9634484fae_13 : Rule :=
  ⟨"市容环境卫生主管部门", "", .organize, none, "实施市容环境卫生责任区管理制度"⟩
theorem rule_df9634484fae_13 (e : Evidence) :
    review check_df9634484fae_13 e = .matched ↔ confirmed check_df9634484fae_13 e :=
  matched_iff check_df9634484fae_13 e
example : tests check_df9634484fae_13 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第六条（节选）　市人民政府档案行政管理部门主管全市的档案工作，
分工和明示地域核对
-/
def check_3cae32e0732e_6 : Rule :=
  ⟨"市人民政府档案行政管理部门", "", .inCharge, (some "全市的"), "档案工作"⟩
theorem rule_3cae32e0732e_6 (e : Evidence) :
    review check_3cae32e0732e_6 e = .matched ↔ confirmed check_3cae32e0732e_6 e :=
  matched_iff check_3cae32e0732e_6 e
example : tests check_3cae32e0732e_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《宁波市档案工作条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebae6a8596fff
原文节选
第九条（节选）　各级开发区管理委员会的档案工作机构主管本级开发区内的档案工作，
分工和事项分别核对
-/
def check_3cae32e0732e_9 : Rule :=
  ⟨"各级开发区管理委员会的档案工作机构", "", .inCharge, none, "本级开发区内的档案工作"⟩
theorem rule_3cae32e0732e_9 (e : Evidence) :
    review check_3cae32e0732e_9 e = .matched ↔ confirmed check_3cae32e0732e_9 e :=
  matched_iff check_3cae32e0732e_9 e
example : tests check_3cae32e0732e_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《宁波市水资源管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c120c2a80
原文节选
第五条（节选）　市水行政主管部门负责全市水资源的统一管理工作，
分工和明示地域核对
-/
def check_684860845023_5 : Rule :=
  ⟨"市水行政主管部门", "", .responsible, (some "全市"), "水资源的统一管理工作"⟩
theorem rule_684860845023_5 (e : Evidence) :
    review check_684860845023_5 e = .matched ↔ confirmed check_684860845023_5 e :=
  matched_iff check_684860845023_5 e
example : tests check_684860845023_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第十二条（节选）　司法机关和政府法制机构负责对司法人员和行政执法人员的法制宣传教育，
分工和事项分别核对
-/
def check_ad434c1bc0a2_12 : Rule :=
  ⟨"司法机关和政府法制机构", "", .responsible, none, "对司法人员和行政执法人员的法制宣传教育"⟩
theorem rule_ad434c1bc0a2_12 (e : Evidence) :
    review check_ad434c1bc0a2_12 e = .matched ↔ confirmed check_ad434c1bc0a2_12 e :=
  matched_iff check_ad434c1bc0a2_12 e
example : tests check_ad434c1bc0a2_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《宁波市法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280cabf34d26
原文节选
第十七条（节选）　文化广电新闻出版行政管理部门负责本系统的法制宣传教育工作，
分工和事项分别核对
-/
def check_ad434c1bc0a2_17 : Rule :=
  ⟨"文化广电新闻出版行政管理部门", "", .responsible, none, "本系统的法制宣传教育工作"⟩
theorem rule_ad434c1bc0a2_17 (e : Evidence) :
    review check_ad434c1bc0a2_17 e = .matched ↔ confirmed check_ad434c1bc0a2_17 e :=
  matched_iff check_ad434c1bc0a2_17 e
example : tests check_ad434c1bc0a2_17 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《宁波市法治乡村建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fc96f456499a
原文节选
第六条（节选）　村民委员会组织村民参与法治乡村建设，
分工和事项分别核对
-/
def check_baaeaea0ec70_6 : Rule :=
  ⟨"村民委员会", "", .organize, none, "村民参与法治乡村建设"⟩
theorem rule_baaeaea0ec70_6 (e : Evidence) :
    review check_baaeaea0ec70_6 e = .matched ↔ confirmed check_baaeaea0ec70_6 e :=
  matched_iff check_baaeaea0ec70_6 e
example : tests check_baaeaea0ec70_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《宁波市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e5a326ec56f4
原文节选
第六条（节选）　市社会信用主管部门所属的市信用工作机构负责信用信息公共服务平台的建设、维护和运行，
分工和事项分别核对
-/
def check_ad1ef6f1b9bd_6 : Rule :=
  ⟨"市社会信用主管部门所属的市信用工作机构", "", .responsible, none, "信用信息公共服务平台的建设、维护和运行"⟩
theorem rule_ad1ef6f1b9bd_6 (e : Evidence) :
    review check_ad1ef6f1b9bd_6 e = .matched ↔ confirmed check_ad1ef6f1b9bd_6 e :=
  matched_iff check_ad1ef6f1b9bd_6 e
example : tests check_ad1ef6f1b9bd_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《宁波市科学技术普及条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01685acbc6f50f56
原文节选
第五条（节选）　科学技术主管部门负责组织编制和实施本行政区域内科普工作规划，
分工和事项分别核对
-/
def check_60c958db5407_5 : Rule :=
  ⟨"科学技术主管部门", "", .responsible, none, "组织编制和实施本行政区域内科普工作规划"⟩
theorem rule_60c958db5407_5 (e : Evidence) :
    review check_60c958db5407_5 e = .matched ↔ confirmed check_60c958db5407_5 e :=
  matched_iff check_60c958db5407_5 e
example : tests check_60c958db5407_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《宁波市职业教育校企合作促进条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430175bf15db7379ad
原文节选
第六条（节选）　市和区县（市）教育行政主管部门负责本行政区域内职业教育校企合作的统筹协调、规划指导、综合管理和服务保障等日常性工作，
分工和明示地域核对
-/
def check_e16403980e23_6 : Rule :=
  ⟨"市和区县（市）教育行政主管部门", "", .responsible, (some "本行政区域内"), "职业教育校企合作的统筹协调、规划指导、综合管理和服务保障等日常性工作"⟩
theorem rule_e16403980e23_6 (e : Evidence) :
    review check_e16403980e23_6 e = .matched ↔ confirmed check_e16403980e23_6 e :=
  matched_iff check_e16403980e23_6 e
example : tests check_e16403980e23_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《宁波杭州湾新区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280b674d4c4c
原文节选
第四条（节选）　新区管委会所属的行政管理职能机构具体负责新区的经济和社会行政管理事务。
分工和事项分别核对
-/
def check_434b2668630b_4 : Rule :=
  ⟨"新区管委会所属的行政管理职能机构", "具体", .responsible, none, "新区的经济和社会行政管理事务"⟩
theorem rule_434b2668630b_4 (e : Evidence) :
    review check_434b2668630b_4 e = .matched ↔ confirmed check_434b2668630b_4 e :=
  matched_iff check_434b2668630b_4 e
example : tests check_434b2668630b_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
