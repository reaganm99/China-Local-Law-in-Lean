import LocalLaw.ActionBasis

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第五条（节选）　各级人民政府依据国民经济和社会发展规划，组织编制与国土空间规划相衔接的乡村振兴战略规划或者实施方案。
明列依据与办理记录核对
-/
def check_6de1e1ec983d_5 : Rule :=
  ⟨"各级人民政府", .record, .plan, "依据国民经济和社会发展规划", "组织编制与国土空间规划相衔接的乡村振兴战略规划或者实施方案"⟩
theorem rule_6de1e1ec983d_5 (e : Evidence) :
    review check_6de1e1ec983d_5 e = .matched ↔ confirmed check_6de1e1ec983d_5 e :=
  matched_iff check_6de1e1ec983d_5 e
example : tests check_6de1e1ec983d_5 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第四十一条（节选）　在人力资源服务机构中，根据中国共产党章程及有关规定，建立党的组织并开展活动，
明列依据与办理记录核对
-/
def check_be873c80843f_41 : Rule :=
  ⟨"在人力资源服务机构中，", .record, .rule, "根据中国共产党章程及有关规定", "建立党的组织并开展活动"⟩
theorem rule_be873c80843f_41 (e : Evidence) :
    review check_be873c80843f_41 e = .matched ↔ confirmed check_be873c80843f_41 e :=
  matched_iff check_be873c80843f_41 e
example : tests check_be873c80843f_41 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第三十条（节选）　辅警因工受伤、致残、死亡或者患职业病的，依照《工伤保险条例》等有关规定享受相关待遇；
明列依据与办理记录核对
-/
def check_07d966e92372_30 : Rule :=
  ⟨"辅警因工受伤、致残、死亡或者患职业病的，", .record, .rule, "依照《工伤保险条例》等有关规定", "享受相关待遇"⟩
theorem rule_07d966e92372_30 (e : Evidence) :
    review check_07d966e92372_30 e = .matched ↔ confirmed check_07d966e92372_30 e :=
  matched_iff check_07d966e92372_30 e
example : tests check_07d966e92372_30 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区公安机关警务辅助人员管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a75d412151e
原文节选
第三十一条（节选）　辅警在岗工作期间，按照有关规定享受带薪年休假以及婚丧假、产假等法定假期。
明列依据与办理记录核对
-/
def check_07d966e92372_31 : Rule :=
  ⟨"辅警在岗工作期间，", .record, .rule, "按照有关规定", "享受带薪年休假以及婚丧假、产假等法定假期"⟩
theorem rule_07d966e92372_31 (e : Evidence) :
    review check_07d966e92372_31 e = .matched ↔ confirmed check_07d966e92372_31 e :=
  matched_iff check_07d966e92372_31 e
example : tests check_07d966e92372_31 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612865e8a524be
原文节选
第十六条（节选）　公路建设需要在国有荒山、荒地、河滩、滩涂上挖砂、采石、取土的，依照有关法律、法规的规定办理，
明列依据与办理记录核对
-/
def check_e82a8b2dd0b1_16 : Rule :=
  ⟨"公路建设需要在国有荒山、荒地、河滩、滩涂上挖砂、采石、取土的，", .record, .rule, "依照有关法律、法规的规定", "办理"⟩
theorem rule_e82a8b2dd0b1_16 (e : Evidence) :
    review check_e82a8b2dd0b1_16 e = .matched ↔ confirmed check_e82a8b2dd0b1_16 e :=
  matched_iff check_e82a8b2dd0b1_16 e
example : tests check_e82a8b2dd0b1_16 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第七条（节选）　县级以上人民政府其他有关部门根据各自职责，依法负责宗教事务管理的相关工作。
明列依据与办理记录核对
-/
def check_72b689561d53_7 : Rule :=
  ⟨"县级以上人民政府其他有关部门", .record, .division, "根据各自职责", "依法负责宗教事务管理的相关工作"⟩
theorem rule_72b689561d53_7 (e : Evidence) :
    review check_72b689561d53_7 e = .matched ↔ confirmed check_72b689561d53_7 e :=
  matched_iff check_72b689561d53_7 e
example : tests check_72b689561d53_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第十一条（节选）　宗教团体的成立、变更和注销，按照国家社会团体管理的有关规定办理登记。
明列依据与办理记录核对
-/
def check_72b689561d53_11 : Rule :=
  ⟨"宗教团体的成立、变更和注销，", .record, .rule, "按照国家社会团体管理的有关规定", "办理登记"⟩
theorem rule_72b689561d53_11 (e : Evidence) :
    review check_72b689561d53_11 e = .matched ↔ confirmed check_72b689561d53_11 e :=
  matched_iff check_72b689561d53_11 e
example : tests check_72b689561d53_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第三十六条（节选）　自治区依照有关税收法律、行政法规规定，落实对科技成果转化的税收优惠。
明列依据与办理记录核对
-/
def check_62a7c8aac3fc_36 : Rule :=
  ⟨"自治区", .record, .rule, "依照有关税收法律、行政法规规定", "落实对科技成果转化的税收优惠"⟩
theorem rule_62a7c8aac3fc_36 (e : Evidence) :
    review check_62a7c8aac3fc_36 e = .matched ↔ confirmed check_62a7c8aac3fc_36 e :=
  matched_iff check_62a7c8aac3fc_36 e
example : tests check_62a7c8aac3fc_36 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f1d06c8273519
原文节选
第十四条（节选）　县级以上的各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团根据代表的要求，联系安排本级或者上级的人民代表大会代表持代表证就地进行视察。
明列依据与办理记录核对
-/
def check_0dd80e945d31_14 : Rule :=
  ⟨"县级以上的各级人民代表大会常务委员会或者乡、民族乡、镇的人民代表大会主席团", .record, .requirement, "根据代表的要求", "联系安排本级或者上级的人民代表大会代表持代表证就地进行视察"⟩
theorem rule_0dd80e945d31_14 (e : Evidence) :
    review check_0dd80e945d31_14 e = .matched ↔ confirmed check_0dd80e945d31_14 e :=
  matched_iff check_0dd80e945d31_14 e
example : tests check_0dd80e945d31_14 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第十七条（节选）　有其他少数民族和汉族散居的地方，依照《选举法》第二十条的规定办理。
明列依据与办理记录核对
-/
def check_758e72528b0c_17 : Rule :=
  ⟨"有其他少数民族和汉族散居的地方，", .record, .rule, "依照《选举法》第二十条的规定", "办理"⟩
theorem rule_758e72528b0c_17 (e : Evidence) :
    review check_758e72528b0c_17 e = .matched ↔ confirmed check_758e72528b0c_17 e :=
  matched_iff check_758e72528b0c_17 e
example : tests check_758e72528b0c_17 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第二十七条（节选）　驻自治区的人民解放军所属单位内的非军籍人员和随军家属，依照《中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法》有关规定进行选民登记。
明列依据与办理记录核对
-/
def check_758e72528b0c_27 : Rule :=
  ⟨"驻自治区的人民解放军所属单位内的非军籍人员和随军家属，", .record, .rule, "依照《中国人民解放军选举全国人民代表大会和县级以上地方各级人民代表大会代表的办法》有关规定", "进行选民登记"⟩
theorem rule_758e72528b0c_27 (e : Evidence) :
    review check_758e72528b0c_27 e = .matched ↔ confirmed check_758e72528b0c_27 e :=
  matched_iff check_758e72528b0c_27 e
example : tests check_758e72528b0c_27 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第四十条（节选）　在选民直接选举人民代表大会的代表时，选民根据选举委员会的规定，凭身份证或者选民证领取选票。
明列依据与办理记录核对
-/
def check_758e72528b0c_40 : Rule :=
  ⟨"在选民直接选举人民代表大会的代表时，选民", .record, .rule, "根据选举委员会的规定", "凭身份证或者选民证领取选票"⟩
theorem rule_758e72528b0c_40 (e : Evidence) :
    review check_758e72528b0c_40 e = .matched ↔ confirmed check_758e72528b0c_40 e :=
  matched_iff check_758e72528b0c_40 e
example : tests check_758e72528b0c_40 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区实施《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》细则》
https://flk.npc.gov.cn/detail?id=ff808081773f35b501774348714f06cf
原文节选
第五十二条（节选）　选举结果由选举委员会或者人民代表大会主席团根据《选举法》和本细则的规定，确定是否有效，
明列依据与办理记录核对
-/
def check_758e72528b0c_52 : Rule :=
  ⟨"选举结果由选举委员会或者人民代表大会主席团", .record, .rule, "根据《选举法》和本细则的规定", "确定是否有效"⟩
theorem rule_758e72528b0c_52 (e : Evidence) :
    review check_758e72528b0c_52 e = .matched ↔ confirmed check_758e72528b0c_52 e :=
  matched_iff check_758e72528b0c_52 e
example : tests check_758e72528b0c_52 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第三十八条（节选）　农牧民专业合作社从事种植、养殖以及农畜产品初加工的，按照规定执行农业生产用水、用电价格标准。
明列依据与办理记录核对
-/
def check_d65b11640eb8_38 : Rule :=
  ⟨"农牧民专业合作社从事种植、养殖以及农畜产品初加工的，", .record, .rule, "按照规定", "执行农业生产用水、用电价格标准"⟩
theorem rule_d65b11640eb8_38 (e : Evidence) :
    review check_d65b11640eb8_38 e = .matched ↔ confirmed check_d65b11640eb8_38 e :=
  matched_iff check_d65b11640eb8_38 e
example : tests check_d65b11640eb8_38 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区实施《中华人民共和国国家安全法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a6407ae7994
原文节选
第六条（节选）　有关部门按照职责分工，贯彻执行国家安全战略、方针政策和法律法规，
明列依据与办理记录核对
-/
def check_c64de994d8bc_6 : Rule :=
  ⟨"有关部门", .record, .division, "按照职责分工", "贯彻执行国家安全战略、方针政策和法律法规"⟩
theorem rule_c64de994d8bc_6 (e : Evidence) :
    review check_c64de994d8bc_6 e = .matched ↔ confirmed check_c64de994d8bc_6 e :=
  matched_iff check_c64de994d8bc_6 e
example : tests check_c64de994d8bc_6 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第十一条（节选）　本自治区教师职务制度按国家有关规定执行。
明列依据与办理记录核对
-/
def check_6ebbc5830e5a_11 : Rule :=
  ⟨"本自治区教师职务制度", .record, .rule, "按国家有关规定", "执行"⟩
theorem rule_6ebbc5830e5a_11 (e : Evidence) :
    review check_6ebbc5830e5a_11 e = .matched ↔ confirmed check_6ebbc5830e5a_11 e :=
  matched_iff check_6ebbc5830e5a_11 e
example : tests check_6ebbc5830e5a_11 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802e88e4488
原文节选
第十八条（节选）　从事特殊教育工作的教师按国家有关规定享受特教津贴。
明列依据与办理记录核对
-/
def check_6ebbc5830e5a_18 : Rule :=
  ⟨"从事特殊教育工作的教师", .record, .rule, "按国家有关规定", "享受特教津贴"⟩
theorem rule_6ebbc5830e5a_18 (e : Evidence) :
    review check_6ebbc5830e5a_18 e = .matched ↔ confirmed check_6ebbc5830e5a_18 e :=
  matched_iff check_6ebbc5830e5a_18 e
example : tests check_6ebbc5830e5a_18 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819f12c6b4019f167801f21318
原文节选
第四十四条（节选）　县级以上人民政府林业草原主管部门依照有关法律法规规定，对森林资源的保护、修复、利用、更新等进行监督检查，
明列依据与办理记录核对
-/
def check_e48b5233847f_44 : Rule :=
  ⟨"县级以上人民政府林业草原主管部门", .record, .rule, "依照有关法律法规规定", "对森林资源的保护、修复、利用、更新等进行监督检查"⟩
theorem rule_e48b5233847f_44 (e : Evidence) :
    review check_e48b5233847f_44 e = .matched ↔ confirmed check_e48b5233847f_44 e :=
  matched_iff check_e48b5233847f_44 e
example : tests check_e48b5233847f_44 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第四十一条（节选）　各级人民政府残疾人劳动就业服务机构、公共就业服务机构或指定机构，根据各自职责承担残疾人待业调查、就业登记、失业登记、能力评估、职业培训和就业介绍等工作。
明列依据与办理记录核对
-/
def check_1dfd55235607_41 : Rule :=
  ⟨"各级人民政府残疾人劳动就业服务机构、公共就业服务机构或指定机构，", .record, .division, "根据各自职责", "承担残疾人待业调查、就业登记、失业登记、能力评估、职业培训和就业介绍等工作"⟩
theorem rule_1dfd55235607_41 (e : Evidence) :
    review check_1dfd55235607_41 e = .matched ↔ confirmed check_1dfd55235607_41 e :=
  matched_iff check_1dfd55235607_41 e
example : tests check_1dfd55235607_41 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis] := by rfl

/- 《西藏自治区实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f2702e13e0bd7
原文节选
第十三条（节选）　经营者向消费者提供商品或者服务，应当依照《中华人民共和国消费者权益保护法》、《中华人民共和国产品质量法》、《中华人民共和国价格法》等法律、法规和本办法规定履行义务。
明列依据与办理记录核对
-/
def check_eb986fca3ed3_13 : Rule :=
  ⟨"经营者向消费者提供商品或者服务，", .duty, .rule, "依照《中华人民共和国消费者权益保护法》、《中华人民共和国产品质量法》、《中华人民共和国价格法》等法律、法规和本办法规定", "履行义务"⟩
theorem rule_eb986fca3ed3_13 (e : Evidence) :
    review check_eb986fca3ed3_13 e = .matched ↔ confirmed check_eb986fca3ed3_13 e :=
  matched_iff check_eb986fca3ed3_13 e
example : tests check_eb986fca3ed3_13 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a139c28ea41f0b
原文节选
第十二条（节选）　确需征收的，征收单位按不低于耕地征地标准进行补偿。
明列依据与办理记录核对
-/
def check_aa2f8c3a4e9c_12 : Rule :=
  ⟨"确需征收的，征收单位", .record, .standard, "按不低于耕地征地标准", "进行补偿"⟩
theorem rule_aa2f8c3a4e9c_12 (e : Evidence) :
    review check_aa2f8c3a4e9c_12 e = .matched ↔ confirmed check_aa2f8c3a4e9c_12 e :=
  matched_iff check_aa2f8c3a4e9c_12 e
example : tests check_aa2f8c3a4e9c_12 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区抗旱条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f35d960a1
原文节选
第三十一条（节选）　县级人民政府和乡镇人民政府应当根据抗旱工作的需要，在本行政区域内建立完善灌区管理单位和基层抗旱服务队、乡镇农牧综合服务中心、村（居）用水户协会等抗旱服务组织，
实际情况和需要核对
-/
def check_cc96109000b4_31 : Rule :=
  ⟨"县级人民政府和乡镇人民政府", .duty, .need, "根据抗旱工作的需要", "在本行政区域内建立完善灌区管理单位和基层抗旱服务队、乡镇农牧综合服务中心、村（居）用水户协会等抗旱服务组织"⟩
theorem rule_cc96109000b4_31 (e : Evidence) :
    review check_cc96109000b4_31 e = .matched ↔ confirmed check_cc96109000b4_31 e :=
  matched_iff check_cc96109000b4_31 e
example : tests check_cc96109000b4_31 =
    [.matched, .outside, .pending, .missing, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4c47255c0d
原文节选
第七十八条（节选）　自治区人民政府规章的制定、修改、废止，依照《中华人民共和国立法法》和国务院的有关规定执行。
明列依据与办理记录核对
-/
def check_53969ad9ee78_78 : Rule :=
  ⟨"自治区人民政府规章的制定、修改、废止，", .record, .rule, "依照《中华人民共和国立法法》和国务院的有关规定", "执行"⟩
theorem rule_53969ad9ee78_78 (e : Evidence) :
    review check_53969ad9ee78_78 e = .matched ↔ confirmed check_53969ad9ee78_78 e :=
  matched_iff check_53969ad9ee78_78 e
example : tests check_53969ad9ee78_78 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第三十九条（节选）　客运站经营者在不改变客运站基本服务功能的前提下，可以根据客流变化和市场需要，拓展旅游集散、邮政、物流等服务功能。
明列依据与可选行为核对
-/
def check_0ee86020247a_39 : Rule :=
  ⟨"客运站经营者在不改变客运站基本服务功能的前提下，", .option, .need, "根据客流变化和市场需要", "拓展旅游集散、邮政、物流等服务功能"⟩
theorem rule_0ee86020247a_39 (e : Evidence) :
    review check_0ee86020247a_39 e = .matched ↔ confirmed check_0ee86020247a_39 e :=
  matched_iff check_0ee86020247a_39 e
example : tests check_0ee86020247a_39 =
    [.matched, .outside, .pending, .unused, .pending, .pending, .deviation, .pending,
     .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .matched, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第二十四条（节选）　自治区内无线电管理依照《中华人民共和国无线电管理条例》和自治区人民政府有关规定执行。
明列依据与办理记录核对
-/
def check_c351da1cef2c_24 : Rule :=
  ⟨"自治区内无线电管理", .record, .rule, "依照《中华人民共和国无线电管理条例》和自治区人民政府有关规定", "执行"⟩
theorem rule_c351da1cef2c_24 (e : Evidence) :
    review check_c351da1cef2c_24 e = .matched ↔ confirmed check_c351da1cef2c_24 e :=
  matched_iff check_c351da1cef2c_24 e
example : tests check_c351da1cef2c_24 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

/- 《西藏自治区邮电通信管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d5dd51c94
原文节选
第四十七条（节选）　对营业区和投递区以外的邮电通信服务，按有关规定办理。
明列依据与办理记录核对
-/
def check_c351da1cef2c_47 : Rule :=
  ⟨"对营业区和投递区以外的邮电通信服务，", .record, .rule, "按有关规定", "办理"⟩
theorem rule_c351da1cef2c_47 (e : Evidence) :
    review check_c351da1cef2c_47 e = .matched ↔ confirmed check_c351da1cef2c_47 e :=
  matched_iff check_c351da1cef2c_47 e
example : tests check_c351da1cef2c_47 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement
