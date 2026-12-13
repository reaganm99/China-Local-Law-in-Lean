import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《湖北省义务教育条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730f053efd27db
原文节选
第六十四条（节选）　社会组织或者个人依法举办的民办学校实施义务教育的，依照民办教育促进法有关规定执行；
明列依据与办理记录核对
-/
def check_ff0a24b463c4_64 : Rule :=
  ⟨"社会组织或者个人依法举办的民办学校实施义务教育的，", .record, .rule, "依照民办教育促进法有关规定", "执行"⟩
theorem rule_ff0a24b463c4_64 (e : Evidence) :
    review check_ff0a24b463c4_64 e = .matched ↔ confirmed check_ff0a24b463c4_64 e :=
  matched_iff check_ff0a24b463c4_64 e
example : tests check_ff0a24b463c4_64 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c10171245662d83392
原文节选
第十条（节选）　省人民政府自然资源、住房和城乡建设主管部门按照职责分工，制定村庄规划编制导则、农村住房设计导则和村庄整治导则，
明列依据与办理记录核对
-/
def check_e980e999d395_10 : Rule :=
  ⟨"省人民政府自然资源、住房和城乡建设主管部门", .record, .division, "按照职责分工", "制定村庄规划编制导则、农村住房设计导则和村庄整治导则"⟩
theorem rule_e980e999d395_10 (e : Evidence) :
    review check_e980e999d395_10 e = .matched ↔ confirmed check_e980e999d395_10 e :=
  matched_iff check_e980e999d395_10 e
example : tests check_e980e999d395_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《湖北省人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768cfa583d0e06
原文节选
第二十二条（节选）　设立外商投资人力资源服务机构或者从事对外劳务合作的，依照有关法律、法规和国家规定执行。
明列依据与办理记录核对
-/
def check_e89c8cff8cf9_22 : Rule :=
  ⟨"设立外商投资人力资源服务机构或者从事对外劳务合作的，", .record, .rule, "依照有关法律、法规和国家规定", "执行"⟩
theorem rule_e89c8cff8cf9_22 (e : Evidence) :
    review check_e89c8cff8cf9_22 e = .matched ↔ confirmed check_e89c8cff8cf9_22 e :=
  matched_iff check_e89c8cff8cf9_22 e
example : tests check_e89c8cff8cf9_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第八条（节选）　设区的市、自治州制定地方性法规的范围按照立法法的规定执行。
明列依据与办理记录核对
-/
def check_52bf21deac90_8 : Rule :=
  ⟨"设区的市、自治州制定地方性法规的范围", .record, .rule, "按照立法法的规定", "执行"⟩
theorem rule_52bf21deac90_8 (e : Evidence) :
    review check_52bf21deac90_8 e = .matched ↔ confirmed check_52bf21deac90_8 e :=
  matched_iff check_52bf21deac90_8 e
example : tests check_52bf21deac90_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e66cbf0376660
原文节选
第三十二条（节选）　地方性法规案的提出、审议、表决、公布和备案，按照《湖北省人民代表大会及其常务委员会立法条例》的有关规定执行。
明列依据与办理记录核对
-/
def check_84590a6880d3_32 : Rule :=
  ⟨"地方性法规案的提出、审议、表决、公布和备案，", .record, .rule, "按照《湖北省人民代表大会及其常务委员会立法条例》的有关规定", "执行"⟩
theorem rule_84590a6880d3_32 (e : Evidence) :
    review check_84590a6880d3_32 e = .matched ↔ confirmed check_84590a6880d3_32 e :=
  matched_iff check_84590a6880d3_32 e
example : tests check_84590a6880d3_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第二十条（节选）　对在革命老区投资兴办的企业，按照规定给予省级开发区的土地供给、规费减免等优惠政策。
明列依据与办理记录核对
-/
def check_c07c8100ec8d_20 : Rule :=
  ⟨"对在革命老区投资兴办的企业，", .record, .rule, "按照规定", "给予省级开发区的土地供给、规费减免等优惠政策"⟩
theorem rule_c07c8100ec8d_20 (e : Evidence) :
    review check_c07c8100ec8d_20 e = .matched ↔ confirmed check_c07c8100ec8d_20 e :=
  matched_iff check_c07c8100ec8d_20 e
example : tests check_c07c8100ec8d_20 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第二十一条（节选）　依照国家规定，扩大扶贫贴息贷款规模，
明列依据与办理记录核对
-/
def check_c07c8100ec8d_21 : Rule :=
  ⟨"", .record, .rule, "依照国家规定", "扩大扶贫贴息贷款规模"⟩
theorem rule_c07c8100ec8d_21 (e : Evidence) :
    review check_c07c8100ec8d_21 e = .matched ↔ confirmed check_c07c8100ec8d_21 e :=
  matched_iff check_c07c8100ec8d_21 e
example : tests check_c07c8100ec8d_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省促进革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128114cde51bf
原文节选
第二十四条（节选）　加强矿产资源开发利用管理，对重要矿种按照规定收取矿产资源补偿费。
明列依据与办理记录核对
-/
def check_c07c8100ec8d_24 : Rule :=
  ⟨"加强矿产资源开发利用管理，对重要矿种", .record, .rule, "按照规定", "收取矿产资源补偿费"⟩
theorem rule_c07c8100ec8d_24 (e : Evidence) :
    review check_c07c8100ec8d_24 e = .matched ↔ confirmed check_c07c8100ec8d_24 e :=
  matched_iff check_c07c8100ec8d_24 e
example : tests check_c07c8100ec8d_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cbe179a7ef3
原文节选
第十条（节选）　县级以上人民政府对在全民健身事业中做出突出贡献的组织和个人，按照有关规定给予表彰和奖励。
明列依据与办理记录核对
-/
def check_6b7b02789fb2_10 : Rule :=
  ⟨"县级以上人民政府对在全民健身事业中做出突出贡献的组织和个人，", .record, .rule, "按照有关规定", "给予表彰和奖励"⟩
theorem rule_6b7b02789fb2_10 (e : Evidence) :
    review check_6b7b02789fb2_10 e = .matched ↔ confirmed check_6b7b02789fb2_10 e :=
  matched_iff check_6b7b02789fb2_10 e
example : tests check_6b7b02789fb2_10 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167c03002922a08
原文节选
第三十九条（节选）　省人民政府根据国家基本公共文化服务指导标准，制定公布本省基本公共文化服务实施标准，
明列依据与办理记录核对
-/
def check_944564c8d6fe_39 : Rule :=
  ⟨"省人民政府", .record, .standard, "根据国家基本公共文化服务指导标准", "制定公布本省基本公共文化服务实施标准"⟩
theorem rule_944564c8d6fe_39 (e : Evidence) :
    review check_944564c8d6fe_39 e = .matched ↔ confirmed check_944564c8d6fe_39 e :=
  matched_iff check_944564c8d6fe_39 e
example : tests check_944564c8d6fe_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c78ae6259ed
原文节选
第五十五条（节选）　普通高等学校、职业院校、技工学校养老服务相关专业毕业生进入本省养老服务机构对口从事养老服务工作的，按照规定给予一次性入职补贴。
明列依据与办理记录核对
-/
def check_1fe3565e0c3c_55 : Rule :=
  ⟨"普通高等学校、职业院校、技工学校养老服务相关专业毕业生进入本省养老服务机构对口从事养老服务工作的，", .record, .rule, "按照规定", "给予一次性入职补贴"⟩
theorem rule_1fe3565e0c3c_55 (e : Evidence) :
    review check_1fe3565e0c3c_55 e = .matched ↔ confirmed check_1fe3565e0c3c_55 e :=
  matched_iff check_1fe3565e0c3c_55 e
example : tests check_1fe3565e0c3c_55 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101929ee820855f74
原文节选
第十六条（节选）　对做出显著成绩的内部审计机构和内部审计人员，审计机关或者所在单位按照有关规定予以奖励。
明列依据与办理记录核对
-/
def check_2db6416b9e89_16 : Rule :=
  ⟨"对做出显著成绩的内部审计机构和内部审计人员，审计机关或者所在单位", .record, .rule, "按照有关规定", "予以奖励"⟩
theorem rule_2db6416b9e89_16 (e : Evidence) :
    review check_2db6416b9e89_16 e = .matched ↔ confirmed check_2db6416b9e89_16 e :=
  matched_iff check_2db6416b9e89_16 e
example : tests check_2db6416b9e89_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省农村五保供养条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb28079900b09
原文节选
第十三条（节选）　供养对象退出供养或者死亡的，其个人财产按照约定和有关法律、法规的规定处理。
明列依据与办理记录核对
-/
def check_d1ef06c1e5ea_13 : Rule :=
  ⟨"供养对象退出供养或者死亡的，其个人财产", .record, .rule, "按照约定和有关法律、法规的规定", "处理"⟩
theorem rule_d1ef06c1e5ea_13 (e : Evidence) :
    review check_d1ef06c1e5ea_13 e = .matched ↔ confirmed check_d1ef06c1e5ea_13 e :=
  matched_iff check_d1ef06c1e5ea_13 e
example : tests check_d1ef06c1e5ea_13 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省分洪区安全建设与管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9df286f4abe
原文节选
第三十六条（节选）　罚没收入管理按《湖北省罚没收入管理办法》的规定执行。
明列依据与办理记录核对
-/
def check_65e679f0a48d_36 : Rule :=
  ⟨"罚没收入管理", .record, .rule, "按《湖北省罚没收入管理办法》的规定", "执行"⟩
theorem rule_65e679f0a48d_36 (e : Evidence) :
    review check_65e679f0a48d_36 e = .matched ↔ confirmed check_65e679f0a48d_36 e :=
  matched_iff check_65e679f0a48d_36 e
example : tests check_65e679f0a48d_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第三十四条（节选）　选民根据选举委员会的规定，凭身份证或者选民证领取选票。
明列依据与办理记录核对
-/
def check_1baae04b3e56_34 : Rule :=
  ⟨"选民", .record, .rule, "根据选举委员会的规定", "凭身份证或者选民证领取选票"⟩
theorem rule_1baae04b3e56_34 (e : Evidence) :
    review check_1baae04b3e56_34 e = .matched ↔ confirmed check_1baae04b3e56_34 e :=
  matched_iff check_1baae04b3e56_34 e
example : tests check_1baae04b3e56_34 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第九条（节选）　宗教团体的成立、变更和注销，应当按照国家社会团体管理的有关规定，向县级以上宗教事务部门提出申请，
明列依据与办理记录核对
-/
def check_eb60720ae008_9 : Rule :=
  ⟨"宗教团体的成立、变更和注销，", .duty, .rule, "按照国家社会团体管理的有关规定", "向县级以上宗教事务部门提出申请"⟩
theorem rule_eb60720ae008_9 (e : Evidence) :
    review check_eb60720ae008_9 e = .matched ↔ confirmed check_eb60720ae008_9 e :=
  matched_iff check_eb60720ae008_9 e
example : tests check_eb60720ae008_9 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c511bbdab41ee
原文节选
第四十三条（节选）　代表依法执行代表职务，按照有关规定给予往返的旅费和必要的物质上的便利或者补贴。
明列依据与办理记录核对
-/
def check_8ce4bcdbcd26_43 : Rule :=
  ⟨"代表依法执行代表职务，", .record, .rule, "按照有关规定", "给予往返的旅费和必要的物质上的便利或者补贴"⟩
theorem rule_8ce4bcdbcd26_43 (e : Evidence) :
    review check_8ce4bcdbcd26_43 e = .matched ↔ confirmed check_8ce4bcdbcd26_43 e :=
  matched_iff check_8ce4bcdbcd26_43 e
example : tests check_8ce4bcdbcd26_43 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128692a9927cc
原文节选
第三十九条（节选）　质询案由常务委员会指定的工作机构负责接收，提交主任会议按照监督法有关规定决定交由受质询机关答复，
明列依据与办理记录核对
-/
def check_7398f4c8ec8c_39 : Rule :=
  ⟨"质询案由常务委员会指定的工作机构负责接收，提交主任会议", .record, .rule, "按照监督法有关规定", "决定交由受质询机关答复"⟩
theorem rule_7398f4c8ec8c_39 (e : Evidence) :
    review check_7398f4c8ec8c_39 e = .matched ↔ confirmed check_7398f4c8ec8c_39 e :=
  matched_iff check_7398f4c8ec8c_39 e
example : tests check_7398f4c8ec8c_39 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb251bc6c0924
原文节选
第七条（节选）　根据征兵及用人单位要求，对本居住地区内居民参军、招工、招干就业有推荐权；
明列依据与办理记录核对
-/
def check_8fce6ce59e44_7 : Rule :=
  ⟨"", .record, .requirement, "根据征兵及用人单位要求", "对本居住地区内居民参军、招工、招干就业有推荐权"⟩
theorem rule_8fce6ce59e44_7 (e : Evidence) :
    review check_8fce6ce59e44_7 e = .matched ↔ confirmed check_8fce6ce59e44_7 e :=
  matched_iff check_8fce6ce59e44_7 e
example : tests check_8fce6ce59e44_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第九条（节选）　教师资格的认定，依照《教师法》有关规定执行。
明列依据与办理记录核对
-/
def check_db3efb96d407_9 : Rule :=
  ⟨"教师资格的认定，", .record, .rule, "依照《教师法》有关规定", "执行"⟩
theorem rule_db3efb96d407_9 (e : Evidence) :
    review check_db3efb96d407_9 e = .matched ↔ confirmed check_db3efb96d407_9 e :=
  matched_iff check_db3efb96d407_9 e
example : tests check_db3efb96d407_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864db7a23c6
原文节选
第三十二条（节选）　对侵犯教师合法权益的行为，分别依照《教师法》第三十五条、第三十六条和第三十八条的规定处理。
明列依据与办理记录核对
-/
def check_db3efb96d407_32 : Rule :=
  ⟨"对侵犯教师合法权益的行为，分别", .record, .rule, "依照《教师法》第三十五条、第三十六条和第三十八条的规定", "处理"⟩
theorem rule_db3efb96d407_32 (e : Evidence) :
    review check_db3efb96d407_32 e = .matched ↔ confirmed check_db3efb96d407_32 e :=
  matched_iff check_db3efb96d407_32 e
example : tests check_db3efb96d407_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第十八条（节选）　女职工孕产期及哺乳期保健按照国家和省关于女职工劳动保护等有关规定执行。
明列依据与办理记录核对
-/
def check_55aa4e3a1c75_18 : Rule :=
  ⟨"女职工孕产期及哺乳期保健", .record, .rule, "按照国家和省关于女职工劳动保护等有关规定", "执行"⟩
theorem rule_55aa4e3a1c75_18 (e : Evidence) :
    review check_55aa4e3a1c75_18 e = .matched ↔ confirmed check_55aa4e3a1c75_18 e :=
  matched_iff check_55aa4e3a1c75_18 e
example : tests check_55aa4e3a1c75_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省实施《中华人民共和国民族区域自治法》的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128591dbe187e
原文节选
第二十二条（节选）　在民族自治地方工作的大中专毕业生，根据有关规定享受工资浮动和山区津贴的待遇。
明列依据与办理记录核对
-/
def check_b8a9cbb76102_22 : Rule :=
  ⟨"在民族自治地方工作的大中专毕业生，", .record, .rule, "根据有关规定", "享受工资浮动和山区津贴的待遇"⟩
theorem rule_b8a9cbb76102_22 (e : Evidence) :
    review check_b8a9cbb76102_22 e = .matched ↔ confirmed check_b8a9cbb76102_22 e :=
  matched_iff check_b8a9cbb76102_22 e
example : tests check_b8a9cbb76102_22 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185528c1c0d643f
原文节选
第十九条（节选）　有偿服务收费办法和标准按国家和省的规定执行。
明列依据与办理记录核对
-/
def check_cb57d4479c58_19 : Rule :=
  ⟨"有偿服务收费办法和标准", .record, .rule, "按国家和省的规定", "执行"⟩
theorem rule_cb57d4479c58_19 (e : Evidence) :
    review check_cb57d4479c58_19 e = .matched ↔ confirmed check_cb57d4479c58_19 e :=
  matched_iff check_cb57d4479c58_19 e
example : tests check_cb57d4479c58_19 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省实施《中华人民共和国烟草专卖法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818bd266a3018bd5d8ae811226
原文节选
第五条（节选）　依照《中华人民共和国民族区域自治法》和《中华人民共和国烟草专卖法》的有关规定，对民族自治地方的烟叶种植和烟草制品生产予以扶持，
明列依据与办理记录核对
-/
def check_2ebef7767791_5 : Rule :=
  ⟨"", .record, .rule, "依照《中华人民共和国民族区域自治法》和《中华人民共和国烟草专卖法》的有关规定", "对民族自治地方的烟叶种植和烟草制品生产予以扶持"⟩
theorem rule_2ebef7767791_5 (e : Evidence) :
    review check_2ebef7767791_5 e = .matched ↔ confirmed check_2ebef7767791_5 e :=
  matched_iff check_2ebef7767791_5 e
example : tests check_2ebef7767791_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f68041e97
原文节选
第三十三条（节选）　所有罚没收入按《湖北省罚没收入管理办法》的规定执行。
明列依据与办理记录核对
-/
def check_1b9e4bea41df_33 : Rule :=
  ⟨"所有罚没收入", .record, .rule, "按《湖北省罚没收入管理办法》的规定", "执行"⟩
theorem rule_1b9e4bea41df_33 (e : Evidence) :
    review check_1b9e4bea41df_33 e = .matched ↔ confirmed check_1b9e4bea41df_33 e :=
  matched_iff check_1b9e4bea41df_33 e
example : tests check_1b9e4bea41df_33 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9ed59664b4e
原文节选
第八条（节选）　对在家庭教育工作中做出显著成绩和突出贡献的单位、组织、家庭和个人，按照有关规定给予表彰和奖励。
明列依据与办理记录核对
-/
def check_ab603a8d45d2_8 : Rule :=
  ⟨"对在家庭教育工作中做出显著成绩和突出贡献的单位、组织、家庭和个人，", .record, .rule, "按照有关规定", "给予表彰和奖励"⟩
theorem rule_ab603a8d45d2_8 (e : Evidence) :
    review check_ab603a8d45d2_8 e = .matched ↔ confirmed check_ab603a8d45d2_8 e :=
  matched_iff check_ab603a8d45d2_8 e
example : tests check_ab603a8d45d2_8 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第十四条（节选）　同一散居少数民族应选代表名额和代表产生办法，按照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的有关规定确定。
明列依据与办理记录核对
-/
def check_862d13e5b518_14 : Rule :=
  ⟨"同一散居少数民族应选代表名额和代表产生办法，", .record, .rule, "按照《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》的有关规定", "确定"⟩
theorem rule_862d13e5b518_14 (e : Evidence) :
    review check_862d13e5b518_14 e = .matched ↔ confirmed check_862d13e5b518_14 e :=
  matched_iff check_862d13e5b518_14 e
example : tests check_862d13e5b518_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第十五条（节选）　辖有民族乡（镇）的县、辖有民族村的乡（镇）、辖有民族街的街道办事处应当根据实际情况配备散居少数民族干部。
实际情况和需要核对
-/
def check_862d13e5b518_15 : Rule :=
  ⟨"辖有民族乡（镇）的县、辖有民族村的乡（镇）、辖有民族街的街道办事处", .duty, .circumstance, "根据实际情况", "配备散居少数民族干部"⟩
theorem rule_862d13e5b518_15 (e : Evidence) :
    review check_862d13e5b518_15 e = .matched ↔ confirmed check_862d13e5b518_15 e :=
  matched_iff check_862d13e5b518_15 e
example : tests check_862d13e5b518_15 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86dacc690cae
原文节选
第二十三条（节选）　对散居少数民族用于生产建设、资源开发和民族用品生产的贷款，金融部门应当根据法律、法规和国家其他有关规定，在贷款的额度、期限、利率、投向等方面给予优惠。
明列依据与办理记录核对
-/
def check_862d13e5b518_23 : Rule :=
  ⟨"对散居少数民族用于生产建设、资源开发和民族用品生产的贷款，金融部门", .duty, .rule, "根据法律、法规和国家其他有关规定", "在贷款的额度、期限、利率、投向等方面给予优惠"⟩
theorem rule_862d13e5b518_23 (e : Evidence) :
    review check_862d13e5b518_23 e = .matched ↔ confirmed check_862d13e5b518_23 e :=
  matched_iff check_862d13e5b518_23 e
example : tests check_862d13e5b518_23 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省林地管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019487af93d85acd
原文节选
第五条（节选）　县级以上人民政府依照《森林法》的规定核发的不动产权证书，
明列依据与办理记录核对
-/
def check_c5379a1fe1a7_5 : Rule :=
  ⟨"县级以上人民政府", .record, .rule, "依照《森林法》的规定", "核发的不动产权证书"⟩
theorem rule_c5379a1fe1a7_5 (e : Evidence) :
    review check_c5379a1fe1a7_5 e = .matched ↔ confirmed check_c5379a1fe1a7_5 e :=
  matched_iff check_c5379a1fe1a7_5 e
example : tests check_c5379a1fe1a7_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff808181844230ec0185528a3aeb4f72
原文节选
第二十条（节选）　气象主管机构所属气象台（站）应当按照职责和公共服务需要向社会统一发布灾害性天气警报和气象灾害预警信号，
实际情况和需要核对
-/
def check_8d472559ef07_20 : Rule :=
  ⟨"气象主管机构所属气象台（站）", .duty, .need, "按照职责和公共服务需要", "向社会统一发布灾害性天气警报和气象灾害预警信号"⟩
theorem rule_8d472559ef07_20 (e : Evidence) :
    review check_8d472559ef07_20 e = .matched ↔ confirmed check_8d472559ef07_20 e :=
  matched_iff check_8d472559ef07_20 e
example : tests check_8d472559ef07_20 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省流动人口服务和管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288e1b584475
原文节选
第六十条（节选）　香港特别行政区居民、澳门特别行政区居民、台湾地区居民和外国人、无国籍人在本省的居住管理，按照国家有关法律法规的规定办理。
明列依据与办理记录核对
-/
def check_176346ce7c47_60 : Rule :=
  ⟨"香港特别行政区居民、澳门特别行政区居民、台湾地区居民和外国人、无国籍人在本省的居住管理，", .record, .rule, "按照国家有关法律法规的规定", "办理"⟩
theorem rule_176346ce7c47_60 (e : Evidence) :
    review check_176346ce7c47_60 e = .matched ↔ confirmed check_176346ce7c47_60 e :=
  matched_iff check_176346ce7c47_60 e
example : tests check_176346ce7c47_60 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省湖泊保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d218a045a2
原文节选
第三十二条（节选）　省人民政府生态环境主管部门根据湖泊水污染防治、产业结构优化和产业布局调整的需要，拟定湖泊重点水污染物排放限值适用的具体地域范围和期限，
实际情况和需要核对
-/
def check_a6386d3bf255_32 : Rule :=
  ⟨"省人民政府生态环境主管部门", .record, .need, "根据湖泊水污染防治、产业结构优化和产业布局调整的需要", "拟定湖泊重点水污染物排放限值适用的具体地域范围和期限"⟩
theorem rule_a6386d3bf255_32 (e : Evidence) :
    review check_a6386d3bf255_32 e = .matched ↔ confirmed check_a6386d3bf255_32 e :=
  matched_iff check_a6386d3bf255_32 e
example : tests check_a6386d3bf255_32 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省石家河遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd759019b0c7ea896715d
原文节选
第二十一条（节选）　对已有的污染遗址及其环境的设施，依照生态环境有关法律法规的规定处理。
明列依据与办理记录核对
-/
def check_a11a0060db5d_21 : Rule :=
  ⟨"对已有的污染遗址及其环境的设施，", .record, .rule, "依照生态环境有关法律法规的规定", "处理"⟩
theorem rule_a11a0060db5d_21 (e : Evidence) :
    review check_a11a0060db5d_21 e = .matched ↔ confirmed check_a11a0060db5d_21 e :=
  matched_iff check_a11a0060db5d_21 e
example : tests check_a11a0060db5d_21 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省社会信用信息管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282a38f46d1d
原文节选
第四条（节选）　社会信用信息管理应当按照社会信用体系建设和改革发展的需要，遵循合法、安全、及时、准确的原则，
实际情况和需要核对
-/
def check_6b9207781be9_4 : Rule :=
  ⟨"社会信用信息管理", .duty, .need, "按照社会信用体系建设和改革发展的需要", "遵循合法、安全、及时、准确的原则"⟩
theorem rule_6b9207781be9_4 (e : Evidence) :
    review check_6b9207781be9_4 e = .matched ↔ confirmed check_6b9207781be9_4 e :=
  matched_iff check_6b9207781be9_4 e
example : tests check_6b9207781be9_4 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ea75e2cdd
原文节选
第三条（节选）　科协根据科学发展的要求，动员和组织科技工作者开展学术交流、科技普及、科技咨询、人才举荐，
明列依据与办理记录核对
-/
def check_bdaaecb9f166_3 : Rule :=
  ⟨"科协", .record, .requirement, "根据科学发展的要求", "动员和组织科技工作者开展学术交流、科技普及、科技咨询、人才举荐"⟩
theorem rule_bdaaecb9f166_3 (e : Evidence) :
    review check_bdaaecb9f166_3 e = .matched ↔ confirmed check_bdaaecb9f166_3 e :=
  matched_iff check_bdaaecb9f166_3 e
example : tests check_bdaaecb9f166_3 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ee5e0a0e511b2
原文节选
第四十五条（节选）　财政性科学技术资金除按照国家有关规定执行，
明列依据与办理记录核对
-/
def check_b5e8166d7f08_45 : Rule :=
  ⟨"财政性科学技术资金除", .record, .rule, "按照国家有关规定", "执行"⟩
theorem rule_b5e8166d7f08_45 (e : Evidence) :
    review check_b5e8166d7f08_45 e = .matched ↔ confirmed check_b5e8166d7f08_45 e :=
  matched_iff check_b5e8166d7f08_45 e
example : tests check_b5e8166d7f08_45 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文节选
第二条（节选）　对在统计工作中取得显著成绩的单位和统计人员，按照国家统计法律法规的有关规定给予表彰和奖励。
明列依据与办理记录核对
-/
def check_a92d71086f35_2 : Rule :=
  ⟨"对在统计工作中取得显著成绩的单位和统计人员，", .record, .rule, "按照国家统计法律法规的有关规定", "给予表彰和奖励"⟩
theorem rule_a92d71086f35_2 (e : Evidence) :
    review check_a92d71086f35_2 e = .matched ↔ confirmed check_a92d71086f35_2 e :=
  matched_iff check_a92d71086f35_2 e
example : tests check_a92d71086f35_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01855285155d63cc
原文节选
第七条（节选）　企业事业组织根据统计任务的需要，设立统计机构或配备统计人员。
实际情况和需要核对
-/
def check_a92d71086f35_7 : Rule :=
  ⟨"企业事业组织", .record, .need, "根据统计任务的需要", "设立统计机构或配备统计人员"⟩
theorem rule_a92d71086f35_7 (e : Evidence) :
    review check_a92d71086f35_7 e = .matched ↔ confirmed check_a92d71086f35_7 e :=
  matched_iff check_a92d71086f35_7 e
example : tests check_a92d71086f35_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第二十九条（节选）　各部门及其所属单位对无法进行会计确认入账的国有资产，可以根据需要组织有关方面专家参照资产评估方法进行估价，
明列依据与可选行为核对
-/
def check_c95021a4b8fc_29 : Rule :=
  ⟨"各部门及其所属单位对无法进行会计确认入账的国有资产，", .option, .need, "根据需要", "组织有关方面专家参照资产评估方法进行估价"⟩
theorem rule_c95021a4b8fc_29 (e : Evidence) :
    review check_c95021a4b8fc_29 e = .matched ↔ confirmed check_c95021a4b8fc_29 e :=
  matched_iff check_c95021a4b8fc_29 e
example : tests check_c95021a4b8fc_29 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《湖北省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040dc29d57ea7
原文节选
第五条（节选）　国务院交通运输主管部门设立的海事管理机构和县级以上人民政府交通运输主管部门（以下统称船舶污染防治主管部门），按照职责分工对船舶污染防治实施监督管理。
明列依据与办理记录核对
-/
def check_5dcb054b2bcb_5 : Rule :=
  ⟨"国务院交通运输主管部门设立的海事管理机构和县级以上人民政府交通运输主管部门（以下统称船舶污染防治主管部门），", .record, .division, "按照职责分工", "对船舶污染防治实施监督管理"⟩
theorem rule_5dcb054b2bcb_5 (e : Evidence) :
    review check_5dcb054b2bcb_5 e = .matched ↔ confirmed check_5dcb054b2bcb_5 e :=
  matched_iff check_5dcb054b2bcb_5 e
example : tests check_5dcb054b2bcb_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第三条（节选）　食品生产经营者应当按照法律、法规和食品安全标准从事生产经营活动，
明列依据与办理记录核对
-/
def check_73230c315ebb_3 : Rule :=
  ⟨"食品生产经营者", .duty, .standard, "按照法律、法规和食品安全标准", "从事生产经营活动"⟩
theorem rule_73230c315ebb_3 (e : Evidence) :
    review check_73230c315ebb_3 e = .matched ↔ confirmed check_73230c315ebb_3 e :=
  matched_iff check_73230c315ebb_3 e
example : tests check_73230c315ebb_3 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第二条（节选）　省人民政府根据神农架国家公园保护需要，划定毗邻保护区并向社会公布，
实际情况和需要核对
-/
def check_c51764d30e3d_2 : Rule :=
  ⟨"省人民政府", .record, .need, "根据神农架国家公园保护需要", "划定毗邻保护区并向社会公布"⟩
theorem rule_c51764d30e3d_2 (e : Evidence) :
    review check_c51764d30e3d_2 e = .matched ↔ confirmed check_c51764d30e3d_2 e :=
  matched_iff check_c51764d30e3d_2 e
example : tests check_c51764d30e3d_2 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第九条（节选）　省人民政府发展改革、财政、自然资源、生态环境、住房和城乡建设、水行政、农业农村、文化和旅游等部门按照各自职责做好相关工作，
明列依据与办理记录核对
-/
def check_c51764d30e3d_9 : Rule :=
  ⟨"省人民政府发展改革、财政、自然资源、生态环境、住房和城乡建设、水行政、农业农村、文化和旅游等部门", .record, .division, "按照各自职责", "做好相关工作"⟩
theorem rule_c51764d30e3d_9 (e : Evidence) :
    review check_c51764d30e3d_9 e = .matched ↔ confirmed check_c51764d30e3d_9 e :=
  matched_iff check_c51764d30e3d_9 e
example : tests check_c51764d30e3d_9 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

end LocalLaw.Supplement
