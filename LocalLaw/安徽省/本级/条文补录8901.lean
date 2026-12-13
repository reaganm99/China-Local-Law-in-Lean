import LocalLaw.CorrectionOrders

/- 仅核对“责令”这一环节。先按同一事项核准前置条款、权限、对象、例外和程序。
对限期、立即、及时、当场分开取证。未明列时不增加时限。
不判断是否已改正，也不据此推断罚款等后续处理。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CorrectionOrders

/- 《安徽省信息化促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cf473f0f2b
原文节选
第五十九条（节选）　违反本条例第十六条第一款规定，信息工程未经验收或者验收不合格投入使用的，由县级以上人民政府信息化主管部门责令限期改正，
责令限期改正事项核对
-/
def check_37bd207a107a_59 : Rule :=
  ⟨"违反本条例第十六条第一款规定，信息工程未经验收或者验收不合格投入使用的", "县级以上人民政府信息化主管部门", "改正", .deadline⟩
theorem rule_37bd207a107a_59 (e : Evidence) :
    review check_37bd207a107a_59 e = .matched ↔ confirmed check_37bd207a107a_59 e :=
  matched_iff check_37bd207a107a_59 e
example : tests check_37bd207a107a_59 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《安徽省内部审计条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c9c1470a96
原文节选
第二十八条（节选）　违反本条例规定，未建立内部审计制度、开展内部审计工作的，由审计机关责令改正；
责令改正事项核对
-/
def check_403083af73ea_28 : Rule :=
  ⟨"违反本条例规定，未建立内部审计制度、开展内部审计工作的", "审计机关", "改正", .unspecified⟩
theorem rule_403083af73ea_28 (e : Evidence) :
    review check_403083af73ea_28 e = .matched ↔ confirmed check_403083af73ea_28 e :=
  matched_iff check_403083af73ea_28 e
example : tests check_403083af73ea_28 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612844764903e0
原文节选
第三十二条（节选）　经营者违反本条例第十三条规定违背消费者意愿搭售商品或者附加其他不合理条件的，由监督检查部门责令改正，
责令改正事项核对
-/
def check_9dac0ab1fb2e_32 : Rule :=
  ⟨"经营者违反本条例第十三条规定违背消费者意愿搭售商品或者附加其他不合理条件的", "监督检查部门", "改正", .unspecified⟩
theorem rule_9dac0ab1fb2e_32 (e : Evidence) :
    review check_9dac0ab1fb2e_32 e = .matched ↔ confirmed check_9dac0ab1fb2e_32 e :=
  matched_iff check_9dac0ab1fb2e_32 e
example : tests check_9dac0ab1fb2e_32 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e0199f0d970d725b0
原文节选
第三十条（节选）　县级以上人民政府及水行政、生态环境、自然资源部门和其他负有地下水监督管理职责的部门违反本条例规定，在地下水管理工作中滥用职权、玩忽职守、徇私舞弊的，由上级机关责令改正，
责令改正事项核对
-/
def check_49950c55d872_30 : Rule :=
  ⟨"县级以上人民政府及水行政、生态环境、自然资源部门和其他负有地下水监督管理职责的部门违反本条例规定，在地下水管理工作中滥用职权、玩忽职守、徇私舞弊的", "上级机关", "改正", .unspecified⟩
theorem rule_49950c55d872_30 (e : Evidence) :
    review check_49950c55d872_30 e = .matched ↔ confirmed check_49950c55d872_30 e :=
  matched_iff check_49950c55d872_30 e
example : tests check_49950c55d872_30 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省地方志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e6f1072619
原文节选
第二十二条（节选）　违反本条例第十五条规定，未将文献资料及地方志文稿依法归档，造成损毁，或者将其据为己有，或者出让、出租、转借的，由其所在单位责令改正，
责令改正事项核对
-/
def check_bb83bd2a6dde_22 : Rule :=
  ⟨"违反本条例第十五条规定，未将文献资料及地方志文稿依法归档，造成损毁，或者将其据为己有，或者出让、出租、转借的", "其所在单位", "改正", .unspecified⟩
theorem rule_bb83bd2a6dde_22 (e : Evidence) :
    review check_bb83bd2a6dde_22 e = .matched ↔ confirmed check_bb83bd2a6dde_22 e :=
  matched_iff check_bb83bd2a6dde_22 e
example : tests check_bb83bd2a6dde_22 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省学前教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb30850b83
原文节选
第四十九条（节选）　违反本条例第十条第二款规定，擅自改变幼儿园使用性质和用途的，由设区的市、县级人民政府责令限期改正；
责令限期改正事项核对
-/
def check_4a2203e96636_49 : Rule :=
  ⟨"违反本条例第十条第二款规定，擅自改变幼儿园使用性质和用途的", "设区的市、县级人民政府", "改正", .deadline⟩
theorem rule_4a2203e96636_49 (e : Evidence) :
    review check_4a2203e96636_49 e = .matched ↔ confirmed check_4a2203e96636_49 e :=
  matched_iff check_4a2203e96636_49 e
example : tests check_4a2203e96636_49 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《安徽省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018560913b947dcc
原文节选
第四十六条（节选）　违反本条例规定，各级人民政府及有关部门未依法履行学校安全监督管理职责的，由上级人民政府或者有关机关责令限期改正；
责令限期改正事项核对
-/
def check_1e50f183f091_46 : Rule :=
  ⟨"违反本条例规定，各级人民政府及有关部门未依法履行学校安全监督管理职责的", "上级人民政府或者有关机关", "改正", .deadline⟩
theorem rule_1e50f183f091_46 (e : Evidence) :
    review check_1e50f183f091_46 e = .matched ↔ confirmed check_1e50f183f091_46 e :=
  matched_iff check_1e50f183f091_46 e
example : tests check_1e50f183f091_46 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《安徽省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec050cd807735
原文节选
第二十五条（节选）　违反本办法第九条第一项至三项规定的，由烟草专卖行政主管部门责令改正；
责令改正事项核对
-/
def check_88171c16cdfe_25 : Rule :=
  ⟨"违反本办法第九条第一项至三项规定的", "烟草专卖行政主管部门", "改正", .unspecified⟩
theorem rule_88171c16cdfe_25 (e : Evidence) :
    review check_88171c16cdfe_25 e = .matched ↔ confirmed check_88171c16cdfe_25 e :=
  matched_iff check_88171c16cdfe_25 e
example : tests check_88171c16cdfe_25 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省实施《中华人民共和国电力法》办法》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c77fff0b0f0f
原文节选
第五十八条（节选）　违反本办法第四十五条第一项、第二项规定，供电企业拒绝供电、中断供电的，由电力管理部门或者其他负有监督管理职责的部门责令改正，
责令改正事项核对
-/
def check_b06286f3bb1d_58 : Rule :=
  ⟨"违反本办法第四十五条第一项、第二项规定，供电企业拒绝供电、中断供电的", "电力管理部门或者其他负有监督管理职责的部门", "改正", .unspecified⟩
theorem rule_b06286f3bb1d_58 (e : Evidence) :
    review check_b06286f3bb1d_58 e = .matched ↔ confirmed check_b06286f3bb1d_58 e :=
  matched_iff check_b06286f3bb1d_58 e
example : tests check_b06286f3bb1d_58 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190818f829b218e
原文节选
第七十条（节选）　国家工作人员未依法履行职责，对侵害老年人权益的行为未及时制止或者未依法给予被侵害老年人必要帮助的，由其所在单位或者有关机关责令改正，
责令改正事项核对
-/
def check_c7d8836680aa_70 : Rule :=
  ⟨"国家工作人员未依法履行职责，对侵害老年人权益的行为未及时制止或者未依法给予被侵害老年人必要帮助的", "其所在单位或者有关机关", "改正", .unspecified⟩
theorem rule_c7d8836680aa_70 (e : Evidence) :
    review check_c7d8836680aa_70 e = .matched ↔ confirmed check_c7d8836680aa_70 e :=
  matched_iff check_c7d8836680aa_70 e
example : tests check_c7d8836680aa_70 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcadeb6a31728
原文节选
第二十九条（节选）　违反本条例规定，滥用职权、玩忽职守、徇私舞弊，妨碍工会劳动法律监督的，由有关部门责令改正，
责令改正事项核对
-/
def check_eb2a0b9854ef_29 : Rule :=
  ⟨"违反本条例规定，滥用职权、玩忽职守、徇私舞弊，妨碍工会劳动法律监督的", "有关部门", "改正", .unspecified⟩
theorem rule_eb2a0b9854ef_29 (e : Evidence) :
    review check_eb2a0b9854ef_29 e = .matched ↔ confirmed check_eb2a0b9854ef_29 e :=
  matched_iff check_eb2a0b9854ef_29 e
example : tests check_eb2a0b9854ef_29 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a17d83e5144
原文节选
第六十二条（节选）　国家机关及其工作人员在未成年人保护工作中不依法履行职责的，由上级主管部门或者所在单位责令改正；
责令改正事项核对
-/
def check_c64f875be52e_62 : Rule :=
  ⟨"国家机关及其工作人员在未成年人保护工作中不依法履行职责的", "上级主管部门或者所在单位", "改正", .unspecified⟩
theorem rule_c64f875be52e_62 (e : Evidence) :
    review check_c64f875be52e_62 e = .matched ↔ confirmed check_c64f875be52e_62 e :=
  matched_iff check_c64f875be52e_62 e
example : tests check_c64f875be52e_62 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ce58150e50
原文节选
第四十九条（节选）　违反本条例第二十五条第四款规定，截留、侵占、挪用残疾人就业保障金的，由其所在单位或者上级机关责令限期改正；
责令限期改正事项核对
-/
def check_37b92f9c4313_49 : Rule :=
  ⟨"违反本条例第二十五条第四款规定，截留、侵占、挪用残疾人就业保障金的", "其所在单位或者上级机关", "改正", .deadline⟩
theorem rule_37b92f9c4313_49 (e : Evidence) :
    review check_37b92f9c4313_49 e = .matched ↔ confirmed check_37b92f9c4313_49 e :=
  matched_iff check_37b92f9c4313_49 e
example : tests check_37b92f9c4313_49 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《安徽省民族工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1133910bc
原文节选
第三十四条（节选）　违反本条例第十一条第二款规定，国家机关、企业事业单位和其他组织以风俗习惯等理由拒绝录用、聘用少数民族公民的，由县级以上人民政府有关部门责令改正。
责令改正事项核对
-/
def check_0c2e78fc951c_34 : Rule :=
  ⟨"违反本条例第十一条第二款规定，国家机关、企业事业单位和其他组织以风俗习惯等理由拒绝录用、聘用少数民族公民的", "县级以上人民政府有关部门", "改正", .unspecified⟩
theorem rule_0c2e78fc951c_34 (e : Evidence) :
    review check_0c2e78fc951c_34 e = .matched ↔ confirmed check_0c2e78fc951c_34 e :=
  matched_iff check_0c2e78fc951c_34 e
example : tests check_0c2e78fc951c_34 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f51e50dca7018
原文节选
第三十七条（节选）　自然保护区管理机构违反本条例规定，拒绝林业主管部门或者生态环境部门监督检查，或者在被检查时弄虚作假的，由县级以上人民政府林业主管部门或者生态环境部门责令限期改正，
责令限期改正事项核对
-/
def check_49216ee8e179_37 : Rule :=
  ⟨"自然保护区管理机构违反本条例规定，拒绝林业主管部门或者生态环境部门监督检查，或者在被检查时弄虚作假的", "县级以上人民政府林业主管部门或者生态环境部门", "改正", .deadline⟩
theorem rule_49216ee8e179_37 (e : Evidence) :
    review check_49216ee8e179_37 e = .matched ↔ confirmed check_49216ee8e179_37 e :=
  matched_iff check_49216ee8e179_37 e
example : tests check_49216ee8e179_37 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .pending, .wrongTime, .matched, .wrongTime, .wrongTime, .wrongTime] := by rfl

/- 《安徽省见义勇为人员奖励和保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2768fd017d27e99c330386
原文节选
第三十八条（节选）　违反本条例第十四条规定，不按照规定及时核实确认见义勇为行为的，由上一级平安建设工作机构责令改正；
责令改正事项核对
-/
def check_24a5bc6495e9_38 : Rule :=
  ⟨"违反本条例第十四条规定，不按照规定及时核实确认见义勇为行为的", "上一级平安建设工作机构", "改正", .unspecified⟩
theorem rule_24a5bc6495e9_38 (e : Evidence) :
    review check_24a5bc6495e9_38 e = .matched ↔ confirmed check_24a5bc6495e9_38 e :=
  matched_iff check_24a5bc6495e9_38 e
example : tests check_24a5bc6495e9_38 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c4e48a05b8
原文节选
第四十八条（节选）　用人单位违反本条例规定，扣发、降低职工一方协商代表的工资、福利的，由县级以上人民政府劳动行政部门责令改正；
责令改正事项核对
-/
def check_cd8f31594cfb_48 : Rule :=
  ⟨"用人单位违反本条例规定，扣发、降低职工一方协商代表的工资、福利的", "县级以上人民政府劳动行政部门", "改正", .unspecified⟩
theorem rule_cd8f31594cfb_48 (e : Evidence) :
    review check_cd8f31594cfb_48 e = .matched ↔ confirmed check_cd8f31594cfb_48 e :=
  matched_iff check_cd8f31594cfb_48 e
example : tests check_cd8f31594cfb_48 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

/- 《安徽省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8080817208270701724fe9651426bb
原文节选
第九十一条（节选）　县级以上人民政府及其有关部门违反本条例规定，不依法履行食品安全政府信息公开义务的，由上一级行政机关责令改正；
责令改正事项核对
-/
def check_fc44524b33ec_91 : Rule :=
  ⟨"县级以上人民政府及其有关部门违反本条例规定，不依法履行食品安全政府信息公开义务的", "上一级行政机关", "改正", .unspecified⟩
theorem rule_fc44524b33ec_91 (e : Evidence) :
    review check_fc44524b33ec_91 e = .matched ↔ confirmed check_fc44524b33ec_91 e :=
  matched_iff check_fc44524b33ec_91 e
example : tests check_fc44524b33ec_91 =
    [.matched, .outside, .pending, .notTriggered, .pending, .wrongOffice, .pending,
     .wrongAction, .pending, .matched, .matched, .matched, .matched, .matched, .matched] := by rfl

end LocalLaw.Supplement
