import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《河南省中小微企业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f03d2736a4fc7
原文节选
第三十七条（节选）　禁止强制或者变相强制中小微企业参加评比、考核、考试、表彰、培训等活动，禁止借前述活动向中小微企业收费或者变相收费，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_5c94361fb9ef_37 : Rule :=
  ⟨"禁止强制或者变相强制中小微企业参加评比、考核、考试、表彰、培训等活动，禁止借前述活动向中小微企业收费或者变相收费，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_5c94361fb9ef_37 (e : Evidence) :
    review check_5c94361fb9ef_37 e = branch check_5c94361fb9ef_37 ↔ matched check_5c94361fb9ef_37 e :=
  branch_iff check_5c94361fb9ef_37 e
example : tests check_5c94361fb9ef_37 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河南省产品质量监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284031007fb0
原文节选
第十二条（节选）　国家另有规定的除外。
另有规定例外核对
-/
def check_b58a1ca4ad30_12 : Rule :=
  ⟨"", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_b58a1ca4ad30_12 (e : Evidence) :
    review check_b58a1ca4ad30_12 e = branch check_b58a1ca4ad30_12 ↔ matched check_b58a1ca4ad30_12 e :=
  branch_iff check_b58a1ca4ad30_12 e
example : tests check_b58a1ca4ad30_12 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《河南省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed885cf6447ea
原文节选
第十六条（节选）　除法律法规另有规定外，供销合作社社员（代表）大会、理事会、监事会成员组成和产生办法、议事规则和职权等事项，由章程规定。
另有规定例外核对
-/
def check_c61d383ebe2d_16 : Rule :=
  ⟨"除", "法律法规另有规定", "外，供销合作社社员（代表）大会、理事会、监事会成员组成和产生办法、议事规则和职权等事项，由章程规定", .law, [.regulation], false⟩
theorem rule_c61d383ebe2d_16 (e : Evidence) :
    review check_c61d383ebe2d_16 e = branch check_c61d383ebe2d_16 ↔ matched check_c61d383ebe2d_16 e :=
  branch_iff check_c61d383ebe2d_16 e
example : tests check_c61d383ebe2d_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河南省城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975dd71cf06c9e
原文节选
第二十九条（节选）　当事人之间另有约定的，从其约定。
另有约定援引核对
-/
def check_05959a896a9e_29 : Rule :=
  ⟨"", "当事人之间另有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_05959a896a9e_29 (e : Evidence) :
    review check_05959a896a9e_29 e = branch check_05959a896a9e_29 ↔ matched check_05959a896a9e_29 e :=
  branch_iff check_05959a896a9e_29 e
example : tests check_05959a896a9e_29 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国农产品质量安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c677450740
原文节选
第三十八条（节选）　违反本办法规定，有关法律、法规已有规定的，按照其规定执行。
另有规定援引核对
-/
def check_b94ffa642ef2_38 : Rule :=
  ⟨"违反本办法规定，", "有关法律、法规已有规定", "的，按照其规定执行", .law, [.regulation], true⟩
theorem rule_b94ffa642ef2_38 (e : Evidence) :
    review check_b94ffa642ef2_38 e = branch check_b94ffa642ef2_38 ↔ matched check_b94ffa642ef2_38 e :=
  branch_iff check_b94ffa642ef2_38 e
example : tests check_b94ffa642ef2_38 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第十二条（节选）　学校和有关部门应当保障女性在入学、升学、专业录取、授予学位、派出留学、继续教育等方面享有与男性平等的权利，不得附加限制性条件，国家另有规定的除外。
另有规定例外核对
-/
def check_cdbfca7e26ee_12 : Rule :=
  ⟨"学校和有关部门应当保障女性在入学、升学、专业录取、授予学位、派出留学、继续教育等方面享有与男性平等的权利，不得附加限制性条件，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_cdbfca7e26ee_12 (e : Evidence) :
    review check_cdbfca7e26ee_12 e = branch check_cdbfca7e26ee_12 ↔ matched check_cdbfca7e26ee_12 e :=
  branch_iff check_cdbfca7e26ee_12 e
example : tests check_cdbfca7e26ee_12 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4e0edb840eb4
原文节选
第十四条（节选）　国家机关招考公务员和社会团体、企业事业单位、其他组织招聘录用人员时，不得以性别、婚育状况等为由拒绝录用妇女，不得提高或者变相提高对妇女的录用标准，法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_cdbfca7e26ee_14 : Rule :=
  ⟨"国家机关招考公务员和社会团体、企业事业单位、其他组织招聘录用人员时，不得以性别、婚育状况等为由拒绝录用妇女，不得提高或者变相提高对妇女的录用标准，", "法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_cdbfca7e26ee_14 (e : Evidence) :
    review check_cdbfca7e26ee_14 e = branch check_cdbfca7e26ee_14 ↔ matched check_cdbfca7e26ee_14 e :=
  branch_iff check_cdbfca7e26ee_14 e
example : tests check_cdbfca7e26ee_14 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国招标投标法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc981f1b61
原文节选
第四十六条（节选）　国家对中标人的确定另有规定的，从其规定。
另有规定援引核对
-/
def check_25a91bd07b24_46 : Rule :=
  ⟨"", "国家对中标人的确定另有规定", "的，从其规定", .state, [], true⟩
theorem rule_25a91bd07b24_46 (e : Evidence) :
    review check_25a91bd07b24_46 e = branch check_25a91bd07b24_46 ↔ matched check_25a91bd07b24_46 e :=
  branch_iff check_25a91bd07b24_46 e
example : tests check_25a91bd07b24_46 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《河南省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dd640a52ae
原文节选
第三十五条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_e22dfacb51db_35 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_e22dfacb51db_35 (e : Evidence) :
    review check_e22dfacb51db_35 e = branch check_e22dfacb51db_35 ↔ matched check_e22dfacb51db_35 e :=
  branch_iff check_e22dfacb51db_35 e
example : tests check_e22dfacb51db_35 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河南省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d360fc1293
原文节选
第二十六条（节选）　社会团体或者其他组织、个人在虚假广告中向消费者推荐食品，使消费者的合法权益受到损害的，与食品经营者承担连带责任，法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_c45a9b0f604d_26 : Rule :=
  ⟨"社会团体或者其他组织、个人在虚假广告中向消费者推荐食品，使消费者的合法权益受到损害的，与食品经营者承担连带责任，", "法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_c45a9b0f604d_26 (e : Evidence) :
    review check_c45a9b0f604d_26 e = branch check_c45a9b0f604d_26 ↔ matched check_c45a9b0f604d_26 e :=
  branch_iff check_c45a9b0f604d_26 e
example : tests check_c45a9b0f604d_26 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第五十条（节选）　法律法规另有规定的除外。
另有规定例外核对
-/
def check_2b4ffb3c0643_50 : Rule :=
  ⟨"", "法律法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_2b4ffb3c0643_50 (e : Evidence) :
    review check_2b4ffb3c0643_50 e = branch check_2b4ffb3c0643_50 ↔ matched check_2b4ffb3c0643_50 e :=
  branch_iff check_2b4ffb3c0643_50 e
example : tests check_2b4ffb3c0643_50 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河南省矛盾纠纷多元预防化解条例》
https://flk.npc.gov.cn/detail?id=ff8081817fd986250180506950253cae
原文节选
第五十二条（节选）　法律、行政法规对矛盾纠纷多元预防化解另有规定的，适用其规定。
另有规定援引核对
-/
def check_2b4ffb3c0643_52 : Rule :=
  ⟨"", "法律、行政法规对矛盾纠纷多元预防化解另有规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_2b4ffb3c0643_52 (e : Evidence) :
    review check_2b4ffb3c0643_52 e = branch check_2b4ffb3c0643_52 ↔ matched check_2b4ffb3c0643_52 e :=
  branch_iff check_2b4ffb3c0643_52 e
example : tests check_2b4ffb3c0643_52 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河南省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c89826c17b46
原文节选
第四十五条（节选）　市场信用信息提供单位采集自然人信息的，应当经本人同意并约定用途，法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_d26d6050f7b1_45 : Rule :=
  ⟨"市场信用信息提供单位采集自然人信息的，应当经本人同意并约定用途，", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_d26d6050f7b1_45 (e : Evidence) :
    review check_d26d6050f7b1_45 e = branch check_d26d6050f7b1_45 ↔ matched check_d26d6050f7b1_45 e :=
  branch_iff check_d26d6050f7b1_45 e
example : tests check_d26d6050f7b1_45 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河南省统计管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01975dddc9ae02da
原文节选
第三十五条（节选）　法律、行政法规对有关部门查处统计违法行为另有规定的，从其规定。
另有规定援引核对
-/
def check_13b32714f667_35 : Rule :=
  ⟨"", "法律、行政法规对有关部门查处统计违法行为另有规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_13b32714f667_35 (e : Evidence) :
    review check_13b32714f667_35 e = branch check_13b32714f667_35 ↔ matched check_13b32714f667_35 e :=
  branch_iff check_13b32714f667_35 e
example : tests check_13b32714f667_35 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河南省网络安全条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018594676d0f2a7d
原文节选
第二十九条（节选）　法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_01a0511e2fc0_29 : Rule :=
  ⟨"", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_01a0511e2fc0_29 (e : Evidence) :
    review check_01a0511e2fc0_29 e = branch check_01a0511e2fc0_29 ↔ matched check_01a0511e2fc0_29 e :=
  branch_iff check_01a0511e2fc0_29 e
example : tests check_01a0511e2fc0_29 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河南省豫剧保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed8825e5a1d10
原文节选
第十条（节选）　法律、法规对豫剧保护传承对象中属于文物、档案、历史建筑和数据等另有规定的，从其规定。
另有规定援引核对
-/
def check_53b46cfad359_10 : Rule :=
  ⟨"", "法律、法规对豫剧保护传承对象中属于文物、档案、历史建筑和数据等另有规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_53b46cfad359_10 (e : Evidence) :
    review check_53b46cfad359_10 e = branch check_53b46cfad359_10 ↔ matched check_53b46cfad359_10 e :=
  branch_iff check_53b46cfad359_10 e
example : tests check_53b46cfad359_10 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河南省非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec00542bb2
原文节选
第四十九条（节选）　对传统医药、传统工艺美术等的保护，其他法律、法规另有规定的，依照其规定。
另有规定援引核对
-/
def check_29e69fa4323d_49 : Rule :=
  ⟨"对传统医药、传统工艺美术等的保护，", "其他法律、法规另有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_29e69fa4323d_49 (e : Evidence) :
    review check_29e69fa4323d_49 e = branch check_29e69fa4323d_49 ↔ matched check_29e69fa4323d_49 e :=
  branch_iff check_29e69fa4323d_49 e
example : tests check_29e69fa4323d_49 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《河南省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187c5c8a103124d
原文节选
第三十条（节选）　进入高速公路的车辆应当交纳车辆通行费，国家另有规定的除外。
另有规定例外核对
-/
def check_36a9e4726305_30 : Rule :=
  ⟨"进入高速公路的车辆应当交纳车辆通行费，", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_36a9e4726305_30 (e : Evidence) :
    review check_36a9e4726305_30 e = branch check_36a9e4726305_30 ↔ matched check_36a9e4726305_30 e :=
  branch_iff check_36a9e4726305_30 e
example : tests check_36a9e4726305_30 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

end LocalLaw.Supplement
