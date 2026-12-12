import LocalLaw.ExpressBasis

/- 仅就原文明确出现的“依法”核对适用背景、主体、所引依据和行为。
“由”仅识别办理主体。权利和许可未行使时，不推定违反义务。
取得依据的具体内容、适用性、事实、程序和例外均由外部核实。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExpressBasis

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第十四条（节选）　县道、乡道建设用地纳入用地计划，由县级以上地方人民政府依法统筹安排。
依法办理主体核对
-/
def check_d1053381eeca_14 : Rule := ⟨"县道、乡道建设用地纳入用地计划，", "县级以上地方人民政府", .assigned, "统筹安排"⟩
theorem rule_d1053381eeca_14 (e : Evidence) :
    review check_d1053381eeca_14 e = .confirmed ↔ verified check_d1053381eeca_14 e :=
  verified_iff check_d1053381eeca_14 e
example : tests check_d1053381eeca_14 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江苏省农村土地承包经营权保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16f242e5782
原文节选
第十八条（节选）　承包方可以依法采取出租（转包）、入股或者其他方式向他人流转土地经营权，并向发包方备案。
依法许可事项核对
-/
def check_39d80c234802_18 : Rule := ⟨"", "承包方", .permission, "采取出租（转包）、入股或者其他方式向他人流转土地经营权，并向发包方备案"⟩
theorem rule_39d80c234802_18 (e : Evidence) :
    review check_39d80c234802_18 e = .confirmed ↔ verified check_39d80c234802_18 e :=
  verified_iff check_39d80c234802_18 e
example : tests check_39d80c234802_18 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江苏省地方金融条例》
https://flk.npc.gov.cn/detail?id=ff8081817ca25a70017ca5f7c1a90acd
原文节选
第三十七条（节选）　非金融组织引发或者可能引发重大金融风险、投资者群体性事件的，由县级以上地方人民政府组织协调有关部门依法开展风险处置相关工作，督促非金融组织按照要求整改规范、消除风险隐患、落实投资者保护机制，协调非金融组织的实际控制人、控股股东、主要股东和相关金融机构、地方金融组织参与化解处置风险。
依法办理主体核对
-/
def check_76758f2bcbd7_37 : Rule := ⟨"非金融组织引发或者可能引发重大金融风险、投资者群体性事件的，", "县级以上地方人民政府组织协调有关部门", .assigned, "开展风险处置相关工作，督促非金融组织按照要求整改规范、消除风险隐患、落实投资者保护机制，协调非金融组织的实际控制人、控股股东、主要股东和相关金融机构、地方金融组织参与化解处置风险"⟩
theorem rule_76758f2bcbd7_37 (e : Evidence) :
    review check_76758f2bcbd7_37 e = .confirmed ↔ verified check_76758f2bcbd7_37 e :=
  verified_iff check_76758f2bcbd7_37 e
example : tests check_76758f2bcbd7_37 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江苏省城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eba6f154f668d
原文节选
第二十六条（节选）　市辖区、风景名胜区以及各类工业、服务业园区，由所在地城市、县城乡规划主管部门依法统一实施规划管理。
依法办理主体核对
-/
def check_29cc7912d1b1_26 : Rule := ⟨"市辖区、风景名胜区以及各类工业、服务业园区，", "所在地城市、县城乡规划主管部门", .assigned, "统一实施规划管理"⟩
theorem rule_29cc7912d1b1_26 (e : Evidence) :
    review check_29cc7912d1b1_26 e = .confirmed ↔ verified check_29cc7912d1b1_26 e :=
  verified_iff check_29cc7912d1b1_26 e
example : tests check_29cc7912d1b1_26 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江苏省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198f36ecf976597
原文节选
第二十八条（节选）　父母或者其他监护人应当依法保障适龄女性未成年人按时接受并完成义务教育。
依法履行事项核对
-/
def check_d09616cdb5f5_28 : Rule := ⟨"", "父母或者其他监护人", .duty, "保障适龄女性未成年人按时接受并完成义务教育"⟩
theorem rule_d09616cdb5f5_28 (e : Evidence) :
    review check_d09616cdb5f5_28 e = .confirmed ↔ verified check_d09616cdb5f5_28 e :=
  verified_iff check_d09616cdb5f5_28 e
example : tests check_d09616cdb5f5_28 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江苏省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebaeb73d570bc
原文节选
第三十五条（节选）　学生父母或者其他监护人应当依法履行监护职责，配合学校实施素质教育。
依法履行事项核对
-/
def check_d8eb20f487d2_35 : Rule := ⟨"", "学生父母或者其他监护人", .duty, "履行监护职责，配合学校实施素质教育"⟩
theorem rule_d8eb20f487d2_35 (e : Evidence) :
    review check_d8eb20f487d2_35 e = .confirmed ↔ verified check_d8eb20f487d2_35 e :=
  verified_iff check_d8eb20f487d2_35 e
example : tests check_d8eb20f487d2_35 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第十九条（节选）　涉及金融业务的广告，金融服务提供者应当依法取得相应的金融业务许可证或者审批文件。
依法履行事项核对
-/
def check_48cf6f57df5d_19 : Rule := ⟨"涉及金融业务的广告，", "金融服务提供者", .duty, "取得相应的金融业务许可证或者审批文件"⟩
theorem rule_48cf6f57df5d_19 (e : Evidence) :
    review check_48cf6f57df5d_19 e = .confirmed ↔ verified check_48cf6f57df5d_19 e :=
  verified_iff check_48cf6f57df5d_19 e
example : tests check_48cf6f57df5d_19 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江苏省推进长三角区域社会保障卡居民服务一卡通规定》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01843128b1600d76
原文节选
第十九条（节选）　相关部门、企业事业单位、人民团体、社会组织应当依法为长三角一卡通应用管理提供信息系统对接和业务数据支持。
依法履行事项核对
-/
def check_a0f37e75dc86_19 : Rule := ⟨"", "相关部门、企业事业单位、人民团体、社会组织", .duty, "为长三角一卡通应用管理提供信息系统对接和业务数据支持"⟩
theorem rule_a0f37e75dc86_19 (e : Evidence) :
    review check_a0f37e75dc86_19 e = .confirmed ↔ verified check_a0f37e75dc86_19 e :=
  verified_iff check_a0f37e75dc86_19 e
example : tests check_a0f37e75dc86_19 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第三十一条（节选）　审计机关应当依法对收费公路车辆通行费的收取、使用和管理情况定期进行审计监督，对违反法律、法规和国家其他有关规定的行为进行查处。
依法履行事项核对
-/
def check_1fe930c4113d_31 : Rule := ⟨"", "审计机关", .duty, "对收费公路车辆通行费的收取、使用和管理情况定期进行审计监督，对违反法律、法规和国家其他有关规定的行为进行查处"⟩
theorem rule_1fe930c4113d_31 (e : Evidence) :
    review check_1fe930c4113d_31 e = .confirmed ↔ verified check_1fe930c4113d_31 e :=
  verified_iff check_1fe930c4113d_31 e
example : tests check_1fe930c4113d_31 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江苏省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a520b7f9e1c09
原文节选
第二十五条（节选）　博物馆、图书馆、纪念馆、陈列馆和其他文物收藏单位应当依法设立，具备与文物收藏相适应的条件。
依法履行事项核对
-/
def check_42e7901bd425_25 : Rule := ⟨"", "博物馆、图书馆、纪念馆、陈列馆和其他文物收藏单位", .duty, "设立，具备与文物收藏相适应的条件"⟩
theorem rule_42e7901bd425_25 (e : Evidence) :
    review check_42e7901bd425_25 e = .confirmed ↔ verified check_42e7901bd425_25 e :=
  verified_iff check_42e7901bd425_25 e
example : tests check_42e7901bd425_25 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江苏省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b81693c48bb
原文节选
第三十五条（节选）　财政部门和审计机关应当依法加强对残疾人就业保障金使用情况的监督检查。
依法履行事项核对
-/
def check_fa87354493a0_35 : Rule := ⟨"", "财政部门和审计机关", .duty, "加强对残疾人就业保障金使用情况的监督检查"⟩
theorem rule_fa87354493a0_35 (e : Evidence) :
    review check_fa87354493a0_35 e = .confirmed ↔ verified check_fa87354493a0_35 e :=
  verified_iff check_fa87354493a0_35 e
example : tests check_fa87354493a0_35 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第十七条（节选）　在参加水上搜寻救助行动中牺牲并符合烈士条件的人员，由省人民政府依法评定为烈士。
依法办理主体核对
-/
def check_87c1b1e47fd8_17 : Rule := ⟨"在参加水上搜寻救助行动中牺牲并符合烈士条件的人员，", "省人民政府", .assigned, "评定为烈士"⟩
theorem rule_87c1b1e47fd8_17 (e : Evidence) :
    review check_87c1b1e47fd8_17 e = .confirmed ↔ verified check_87c1b1e47fd8_17 e :=
  verified_iff check_87c1b1e47fd8_17 e
example : tests check_87c1b1e47fd8_17 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第十一条（节选）　沿线地方各级人民政府应当依法做好航道和港口公用基础设施建设用地征收补偿工作。
依法履行事项核对
-/
def check_cea0c0e1bcaa_11 : Rule := ⟨"", "沿线地方各级人民政府", .duty, "做好航道和港口公用基础设施建设用地征收补偿工作"⟩
theorem rule_cea0c0e1bcaa_11 (e : Evidence) :
    review check_cea0c0e1bcaa_11 e = .confirmed ↔ verified check_cea0c0e1bcaa_11 e :=
  verified_iff check_cea0c0e1bcaa_11 e
example : tests check_cea0c0e1bcaa_11 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江苏省渔业港口和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee403f840242
原文节选
第三十条（节选）　渔业船舶检验机构应当依法对渔业船舶以及船用产品实施检验。
依法履行事项核对
-/
def check_8b440ac3f355_30 : Rule := ⟨"", "渔业船舶检验机构", .duty, "对渔业船舶以及船用产品实施检验"⟩
theorem rule_8b440ac3f355_30 (e : Evidence) :
    review check_8b440ac3f355_30 e = .confirmed ↔ verified check_8b440ac3f355_30 e :=
  verified_iff check_8b440ac3f355_30 e
example : tests check_8b440ac3f355_30 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江苏省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bc67bb04853
原文节选
第五十三条（节选）　林业等主管部门可以依法委托符合法定条件的湿地有关自然保护地管理机构，在其管理范围内对破坏湿地的行为实施行政处罚。
依法许可事项核对
-/
def check_76bd6ac33b75_53 : Rule := ⟨"", "林业等主管部门", .permission, "委托符合法定条件的湿地有关自然保护地管理机构，在其管理范围内对破坏湿地的行为实施行政处罚"⟩
theorem rule_76bd6ac33b75_53 (e : Evidence) :
    review check_76bd6ac33b75_53 e = .confirmed ↔ verified check_76bd6ac33b75_53 e :=
  verified_iff check_76bd6ac33b75_53 e
example : tests check_76bd6ac33b75_53 =
    [.confirmed, .deviation, .pending, .optionUnused, .optionUnused, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江苏省电力条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c67cee753a2
原文节选
第五十六条（节选）　供电企业应当依法承担住宅小区内相关供配电设施维修、养护、更新责任。
依法履行事项核对
-/
def check_f19cabe5c762_56 : Rule := ⟨"", "供电企业", .duty, "承担住宅小区内相关供配电设施维修、养护、更新责任"⟩
theorem rule_f19cabe5c762_56 (e : Evidence) :
    review check_f19cabe5c762_56 e = .confirmed ↔ verified check_f19cabe5c762_56 e :=
  verified_iff check_f19cabe5c762_56 e
example : tests check_f19cabe5c762_56 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江苏省预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff8081819150458d01919d55d8b23c1d
原文节选
第四十条（节选）　设区的市、县（市、区）人民政府应当依法成立专门教育指导委员会，负责开展专门学校入校和离校评估，研究确定专门学校教学、管理等相关工作。
依法履行事项核对
-/
def check_e484e80ff537_40 : Rule := ⟨"", "设区的市、县（市、区）人民政府", .duty, "成立专门教育指导委员会，负责开展专门学校入校和离校评估，研究确定专门学校教学、管理等相关工作"⟩
theorem rule_e484e80ff537_40 (e : Evidence) :
    review check_e484e80ff537_40 e = .confirmed ↔ verified check_e484e80ff537_40 e :=
  verified_iff check_e484e80ff537_40 e
example : tests check_e484e80ff537_40 =
    [.confirmed, .deviation, .pending, .notPerformed, .notPerformed, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

/- 《江苏省食品小作坊和食品摊贩管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7dcc354893
原文节选
第四十七条（节选）　食品小作坊和食品摊贩违反城市市容和环境卫生管理法律、法规的，由城市管理行政执法部门依法处理。
依法办理主体核对
-/
def check_2a254412145f_47 : Rule := ⟨"食品小作坊和食品摊贩违反城市市容和环境卫生管理法律、法规的，", "城市管理行政执法部门", .assigned, "处理"⟩
theorem rule_2a254412145f_47 (e : Evidence) :
    review check_2a254412145f_47 e = .confirmed ↔ verified check_2a254412145f_47 e :=
  verified_iff check_2a254412145f_47 e
example : tests check_2a254412145f_47 =
    [.confirmed, .deviation, .pending, .assignmentOnly, .assignmentOnly, .pending, .basisMismatch, .pending,
     .wrongActor, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
