import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第十二条（节选）　自贸试验区各片区应当建立相对集中的行政处罚权制度和综合审批服务体系，
建立或设立事项
-/
def check_ad3144615eaa_12 : Rule := ⟨.establish, "自贸试验区各片区", "相对集中的行政处罚权制度和综合审批服务体系"⟩
theorem rule_ad3144615eaa_12 (e : Evidence) :
    review check_ad3144615eaa_12 e = .missing ↔ gap check_ad3144615eaa_12 e :=
  gap_iff check_ad3144615eaa_12 e
example : tests check_ad3144615eaa_12 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《中国（四川）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b7945be712410
原文节选
第三十四条（节选）　自贸试验区应当建立产业专利导航、快速协同保护等制度，
建立或设立事项
-/
def check_ad3144615eaa_34 : Rule := ⟨.establish, "自贸试验区", "产业专利导航、快速协同保护等制度"⟩
theorem rule_ad3144615eaa_34 (e : Evidence) :
    review check_ad3144615eaa_34 e = .missing ↔ gap check_ad3144615eaa_34 e :=
  gap_iff check_ad3144615eaa_34 e
example : tests check_ad3144615eaa_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第十三条（节选）　天府新区管委会应当完善规划管理和决策机制，
健全或完善事项
-/
def check_58ca21d3338a_13 : Rule := ⟨.improve, "天府新区管委会", "规划管理和决策机制"⟩
theorem rule_58ca21d3338a_13 (e : Evidence) :
    review check_58ca21d3338a_13 e = .missing ↔ gap check_58ca21d3338a_13 e :=
  gap_iff check_58ca21d3338a_13 e
example : tests check_58ca21d3338a_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第十四条（节选）　天府新区应当建立健全公园城市规划建设管理标准体系，
建立与健全事项
-/
def check_58ca21d3338a_14 : Rule := ⟨.both, "天府新区", "公园城市规划建设管理标准体系"⟩
theorem rule_58ca21d3338a_14 (e : Evidence) :
    review check_58ca21d3338a_14 e = .missing ↔ gap check_58ca21d3338a_14 e :=
  gap_iff check_58ca21d3338a_14 e
example : tests check_58ca21d3338a_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第十五条（节选）　省人民政府、成都市人民政府、眉山市人民政府应当建立健全天府新区重大项目用地保障机制。
建立与健全事项
-/
def check_58ca21d3338a_15 : Rule := ⟨.both, "省人民政府、成都市人民政府、眉山市人民政府", "天府新区重大项目用地保障机制"⟩
theorem rule_58ca21d3338a_15 (e : Evidence) :
    review check_58ca21d3338a_15 e = .missing ↔ gap check_58ca21d3338a_15 e :=
  gap_iff check_58ca21d3338a_15 e
example : tests check_58ca21d3338a_15 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第二十三条（节选）　天府新区应当建立健全协同创新机制，
建立与健全事项
-/
def check_58ca21d3338a_23 : Rule := ⟨.both, "天府新区", "协同创新机制"⟩
theorem rule_58ca21d3338a_23 (e : Evidence) :
    review check_58ca21d3338a_23 e = .missing ↔ gap check_58ca21d3338a_23 e :=
  gap_iff check_58ca21d3338a_23 e
example : tests check_58ca21d3338a_23 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第二十六条（节选）　天府新区应当完善产业准入、退出机制，
健全或完善事项
-/
def check_58ca21d3338a_26 : Rule := ⟨.improve, "天府新区", "产业准入、退出机制"⟩
theorem rule_58ca21d3338a_26 (e : Evidence) :
    review check_58ca21d3338a_26 e = .missing ↔ gap check_58ca21d3338a_26 e :=
  gap_iff check_58ca21d3338a_26 e
example : tests check_58ca21d3338a_26 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《四川天府新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7ce205747b
原文节选
第三十九条（节选）　天府新区应当建立耕地数量保护监管网格体系和耕地质量监管评价体系，
建立或设立事项
-/
def check_58ca21d3338a_39 : Rule := ⟨.establish, "天府新区", "耕地数量保护监管网格体系和耕地质量监管评价体系"⟩
theorem rule_58ca21d3338a_39 (e : Evidence) :
    review check_58ca21d3338a_39 e = .missing ↔ gap check_58ca21d3338a_39 e :=
  gap_iff check_58ca21d3338a_39 e
example : tests check_58ca21d3338a_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第三十四条（节选）　县级以上地方各级人民政府市场监管部门以及负责知识产权服务促进工作的部门应当健全知识产权促进与保护体系，
健全或完善事项
-/
def check_34ba5e16deec_34 : Rule := ⟨.improve, "县级以上地方各级人民政府市场监管部门以及负责知识产权服务促进工作的部门", "知识产权促进与保护体系"⟩
theorem rule_34ba5e16deec_34 (e : Evidence) :
    review check_34ba5e16deec_34 e = .missing ↔ gap check_34ba5e16deec_34 e :=
  gap_iff check_34ba5e16deec_34 e
example : tests check_34ba5e16deec_34 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国中小企业促进法》实施办法》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c84c831859ed
原文节选
第五十六条（节选）　县级以上地方各级人民政府主管中小企业促进工作的部门应当建立政企沟通联系机制，
建立或设立事项
-/
def check_34ba5e16deec_56 : Rule := ⟨.establish, "县级以上地方各级人民政府主管中小企业促进工作的部门", "政企沟通联系机制"⟩
theorem rule_34ba5e16deec_56 (e : Evidence) :
    review check_34ba5e16deec_56 e = .missing ↔ gap check_34ba5e16deec_56 e :=
  gap_iff check_34ba5e16deec_56 e
example : tests check_34ba5e16deec_56 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016436069cac5eb8
原文节选
第四十七条（节选）　县级以上的地方各级人民代表大会常务委员会应当建立健全代表联络机构，
建立与健全事项
-/
def check_2b47bed82cb9_47 : Rule := ⟨.both, "县级以上的地方各级人民代表大会常务委员会", "代表联络机构"⟩
theorem rule_2b47bed82cb9_47 (e : Evidence) :
    review check_2b47bed82cb9_47 e = .missing ↔ gap check_2b47bed82cb9_47 e :=
  gap_iff check_2b47bed82cb9_47 e
example : tests check_2b47bed82cb9_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国城市居民委员会组织法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8080817321d5560173503614671cd6
原文节选
第十三条（节选）　居民委员会必须建立健全财务管理制度，
建立与健全事项
-/
def check_28a1b24ab163_13 : Rule := ⟨.both, "居民委员会", "财务管理制度"⟩
theorem rule_28a1b24ab163_13 (e : Evidence) :
    review check_28a1b24ab163_13 e = .missing ↔ gap check_28a1b24ab163_13 e :=
  gap_iff check_28a1b24ab163_13 e
example : tests check_28a1b24ab163_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国工会法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a2183aabf161b
原文节选
第十九条（节选）　各级工会应当建立劳动法律监督组织，
建立或设立事项
-/
def check_77dc3832dd4d_19 : Rule := ⟨.establish, "各级工会", "劳动法律监督组织"⟩
theorem rule_77dc3832dd4d_19 (e : Evidence) :
    review check_77dc3832dd4d_19 e = .missing ↔ gap check_77dc3832dd4d_19 e :=
  gap_iff check_77dc3832dd4d_19 e
example : tests check_77dc3832dd4d_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国归侨侨眷权益保护法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128849a9d3cb1
原文节选
第十七条（节选）　各级人民政府及其有关部门应当将处于贫困状态的归侨、侨眷脱贫致富纳入当地扶贫规划，
纳入或列入事项
-/
def check_140b3322df49_17 : Rule := ⟨.includeIn "当地扶贫规划", "各级人民政府及其有关部门", "处于贫困状态的归侨、侨眷脱贫致富"⟩
theorem rule_140b3322df49_17 (e : Evidence) :
    review check_140b3322df49_17 e = .missing ↔ gap check_140b3322df49_17 e :=
  gap_iff check_140b3322df49_17 e
example : tests check_140b3322df49_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国残疾人保障法》实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288246533b58
原文节选
第十二条（节选）　县级以上地方人民政府应当将符合条件的城乡贫困残疾人纳入医疗救助范围，
纳入或列入事项
-/
def check_37f5db8a9828_12 : Rule := ⟨.includeIn "医疗救助范围", "县级以上地方人民政府", "符合条件的城乡贫困残疾人"⟩
theorem rule_37f5db8a9828_12 (e : Evidence) :
    review check_37f5db8a9828_12 e = .missing ↔ gap check_37f5db8a9828_12 e :=
  gap_iff check_37f5db8a9828_12 e
example : tests check_37f5db8a9828_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国水法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a3689484f
原文节选
第三十六条（节选）　县级以上水行政主管部门应当建立水政监督检查制度，
建立或设立事项
-/
def check_86573cdf3649_36 : Rule := ⟨.establish, "县级以上水行政主管部门", "水政监督检查制度"⟩
theorem rule_86573cdf3649_36 (e : Evidence) :
    review check_86573cdf3649_36 e = .missing ↔ gap check_86573cdf3649_36 e :=
  gap_iff check_86573cdf3649_36 e
example : tests check_86573cdf3649_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国节约能源法》实施办法》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166c94f03d30e1c
原文节选
第十二条（节选）　按规定需进行节能审查的固定资产投资项目，建设单位应当编制固定资产投资项目节能报告，
编制文件
-/
def check_085d916a94dc_12 : Rule := ⟨.compile, "按规定需进行节能审查的固定资产投资项目，建设单位", "固定资产投资项目节能报告"⟩
theorem rule_085d916a94dc_12 (e : Evidence) :
    review check_085d916a94dc_12 e = .missing ↔ gap check_085d916a94dc_12 e :=
  gap_iff check_085d916a94dc_12 e
example : tests check_085d916a94dc_12 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第十条（节选）　县级人民政府应当制定草原轮牧方案，
制定文件
-/
def check_ab01a316147c_10 : Rule := ⟨.formulate, "县级人民政府", "草原轮牧方案"⟩
theorem rule_ab01a316147c_10 (e : Evidence) :
    review check_ab01a316147c_10 e = .missing ↔ gap check_ab01a316147c_10 e :=
  gap_iff check_ab01a316147c_10 e
example : tests check_ab01a316147c_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国草原法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7ae7ec4866
原文节选
第二十二条（节选）　省和甘孜、阿坝、凉山州及纯牧业县的人民政府林业草原主管部门应当设立草原监督管理机构；
建立或设立事项
-/
def check_ab01a316147c_22 : Rule := ⟨.establish, "省和甘孜、阿坝、凉山州及纯牧业县的人民政府林业草原主管部门", "草原监督管理机构"⟩
theorem rule_ab01a316147c_22 (e : Evidence) :
    review check_ab01a316147c_22 e = .missing ↔ gap check_ab01a316147c_22 e :=
  gap_iff check_ab01a316147c_22 e
example : tests check_ab01a316147c_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国防沙治沙法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7b23413ea7
原文节选
第三条（节选）　沙化土地所在地区的县级以上地方人民政府应当将防沙治沙纳入本级国民经济和社会发展计划，
纳入或列入事项
-/
def check_5b0557a60770_3 : Rule := ⟨.includeIn "本级国民经济和社会发展计划", "沙化土地所在地区的县级以上地方人民政府", "防沙治沙"⟩
theorem rule_5b0557a60770_3 (e : Evidence) :
    review check_5b0557a60770_3 e = .missing ↔ gap check_5b0557a60770_3 e :=
  gap_iff check_5b0557a60770_3 e
example : tests check_5b0557a60770_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省《中华人民共和国防洪法》实施办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7a59b53e93
原文节选
第十九条（节选）　在建水工程的建设单位应当制订度汛方案。
制定文件
-/
def check_45377f78dd0a_19 : Rule := ⟨.formulate, "在建水工程的建设单位", "度汛方案"⟩
theorem rule_45377f78dd0a_19 (e : Evidence) :
    review check_45377f78dd0a_19 e = .missing ↔ gap check_45377f78dd0a_19 e :=
  gap_iff check_45377f78dd0a_19 e
example : tests check_45377f78dd0a_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省三星堆遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017bde266b4c2af4
原文节选
第二十二条（节选）　三星堆遗址的保护管理应当建立工作协调机制和专家咨询等制度。
建立或设立事项
-/
def check_510d09dfe268_22 : Rule := ⟨.establish, "三星堆遗址的保护管理", "工作协调机制和专家咨询等制度"⟩
theorem rule_510d09dfe268_22 (e : Evidence) :
    review check_510d09dfe268_22 e = .missing ↔ gap check_510d09dfe268_22 e :=
  gap_iff check_510d09dfe268_22 e
example : tests check_510d09dfe268_22 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省世界遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190398c98a071f6
原文节选
第三十八条（节选）　世界遗产所在地县（市、区）人民政府应当将世界遗产防灾减灾工作纳入县级防灾减灾规划，
纳入或列入事项
-/
def check_bd567fc22f64_38 : Rule := ⟨.includeIn "县级防灾减灾规划", "世界遗产所在地县（市、区）人民政府", "世界遗产防灾减灾工作"⟩
theorem rule_bd567fc22f64_38 (e : Evidence) :
    review check_bd567fc22f64_38 e = .missing ↔ gap check_bd567fc22f64_38 e :=
  gap_iff check_bd567fc22f64_38 e
example : tests check_bd567fc22f64_38 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e581772017e8ef0a3f51d49
原文节选
第五十四条（节选）　地方各级人民政府应当健全乡村便民服务体系，
健全或完善事项
-/
def check_4f55605d201f_54 : Rule := ⟨.improve, "地方各级人民政府", "乡村便民服务体系"⟩
theorem rule_4f55605d201f_54 (e : Evidence) :
    review check_4f55605d201f_54 e = .missing ↔ gap check_4f55605d201f_54 e :=
  gap_iff check_4f55605d201f_54 e
example : tests check_4f55605d201f_54 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《四川省交通运输综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7533746815cf
原文节选
第八条（节选）　省人民政府交通运输主管部门应当建立全省统一的交通运输综合行政执法管理系统，
建立或设立事项
-/
def check_97e1d47f77c0_8 : Rule := ⟨.establish, "省人民政府交通运输主管部门", "全省统一的交通运输综合行政执法管理系统"⟩
theorem rule_97e1d47f77c0_8 (e : Evidence) :
    review check_97e1d47f77c0_8 e = .missing ↔ gap check_97e1d47f77c0_8 e :=
  gap_iff check_97e1d47f77c0_8 e
example : tests check_97e1d47f77c0_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859b14f6133e6c
原文节选
第二十五条（节选）　承办单位研究办理代表建议、批评和意见过程中，应当建立办理前、办理中、办理后与代表的联络机制，
建立或设立事项
-/
def check_fd90b509d8b8_25 : Rule := ⟨.establish, "承办单位研究办理代表建议、批评和意见过程中，", "办理前、办理中、办理后与代表的联络机制"⟩
theorem rule_fd90b509d8b8_25 (e : Evidence) :
    review check_fd90b509d8b8_25 e = .missing ↔ gap check_fd90b509d8b8_25 e :=
  gap_iff check_fd90b509d8b8_25 e
example : tests check_fd90b509d8b8_25 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第八条（节选）　企业应当建立健全技术研究与开发机构，
建立与健全事项
-/
def check_6672fb9fa0a5_8 : Rule := ⟨.both, "企业", "技术研究与开发机构"⟩
theorem rule_6672fb9fa0a5_8 (e : Evidence) :
    review check_6672fb9fa0a5_8 e = .missing ↔ gap check_6672fb9fa0a5_8 e :=
  gap_iff check_6672fb9fa0a5_8 e
example : tests check_6672fb9fa0a5_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省企业技术创新条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612823f8fe6624
原文节选
第十六条（节选）　市级人民政府应当建立相应的专项资金。
建立或设立事项
-/
def check_6672fb9fa0a5_16 : Rule := ⟨.establish, "市级人民政府", "相应的专项资金"⟩
theorem rule_6672fb9fa0a5_16 (e : Evidence) :
    review check_6672fb9fa0a5_16 e = .missing ↔ gap check_6672fb9fa0a5_16 e :=
  gap_iff check_6672fb9fa0a5_16 e
example : tests check_6672fb9fa0a5_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd77c8394e85
原文节选
第十条（节选）　县级以上地方人民政府应当建立优化营商环境工作考核和激励机制，
建立或设立事项
-/
def check_09cb5b8524e2_10 : Rule := ⟨.establish, "县级以上地方人民政府", "优化营商环境工作考核和激励机制"⟩
theorem rule_09cb5b8524e2_10 (e : Evidence) :
    review check_09cb5b8524e2_10 e = .missing ↔ gap check_09cb5b8524e2_10 e :=
  gap_iff check_09cb5b8524e2_10 e
example : tests check_09cb5b8524e2_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省体育条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9c62a9f2992
原文节选
第五十八条（节选）　县级以上地方人民政府应当建立健全体育执法机制，
建立与健全事项
-/
def check_f25451725166_58 : Rule := ⟨.both, "县级以上地方人民政府", "体育执法机制"⟩
theorem rule_f25451725166_58 (e : Evidence) :
    review check_f25451725166_58 e = .missing ↔ gap check_f25451725166_58 e :=
  gap_iff check_f25451725166_58 e
example : tests check_f25451725166_58 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第二十四条（节选）　供销合作社应当健全农业生产资料经营服务、农村日用消费品和农副产品购销、再生资源回收利用网络，
健全或完善事项
-/
def check_cb02cc99a150_24 : Rule := ⟨.improve, "供销合作社", "农业生产资料经营服务、农村日用消费品和农副产品购销、再生资源回收利用网络"⟩
theorem rule_cb02cc99a150_24 (e : Evidence) :
    review check_cb02cc99a150_24 e = .missing ↔ gap check_cb02cc99a150_24 e :=
  gap_iff check_cb02cc99a150_24 e
example : tests check_cb02cc99a150_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第二十九条（节选）　社有企业应当完善现代企业制度，
健全或完善事项
-/
def check_cb02cc99a150_29 : Rule := ⟨.improve, "社有企业", "现代企业制度"⟩
theorem rule_cb02cc99a150_29 (e : Evidence) :
    review check_cb02cc99a150_29 e = .missing ↔ gap check_cb02cc99a150_29 e :=
  gap_iff check_cb02cc99a150_29 e
example : tests check_cb02cc99a150_29 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第三十一条（节选）　供销合作社应当建立健全管理规范、运行高效、监督有力的社有资产管理制度，
建立与健全事项
-/
def check_cb02cc99a150_31 : Rule := ⟨.both, "供销合作社", "管理规范、运行高效、监督有力的社有资产管理制度"⟩
theorem rule_cb02cc99a150_31 (e : Evidence) :
    review check_cb02cc99a150_31 e = .missing ↔ gap check_cb02cc99a150_31 e :=
  gap_iff check_cb02cc99a150_31 e
example : tests check_cb02cc99a150_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第三十四条（节选）　供销合作社联合社应当建立社有资本经营预算制度，
建立或设立事项
-/
def check_cb02cc99a150_34 : Rule := ⟨.establish, "供销合作社联合社", "社有资本经营预算制度"⟩
theorem rule_cb02cc99a150_34 (e : Evidence) :
    review check_cb02cc99a150_34 e = .missing ↔ gap check_cb02cc99a150_34 e :=
  gap_iff check_cb02cc99a150_34 e
example : tests check_cb02cc99a150_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省供销合作社条例》
https://flk.npc.gov.cn/detail?id=ff8081818793d8520187bc738f434f7c
原文节选
第三十五条（节选）　供销合作社联合社应当建立财务管理、资产管理和内部审计等制度，
建立或设立事项
-/
def check_cb02cc99a150_35 : Rule := ⟨.establish, "供销合作社联合社", "财务管理、资产管理和内部审计等制度"⟩
theorem rule_cb02cc99a150_35 (e : Evidence) :
    review check_cb02cc99a150_35 e = .missing ↔ gap check_cb02cc99a150_35 e :=
  gap_iff check_cb02cc99a150_35 e
example : tests check_cb02cc99a150_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第五十一条（节选）　县级以上地方人民政府设立风险投资引导基金的，应当制定相应管理办法，
制定文件
-/
def check_f0cd6d75015f_51 : Rule := ⟨.formulate, "县级以上地方人民政府设立风险投资引导基金的，", "相应管理办法"⟩
theorem rule_f0cd6d75015f_51 (e : Evidence) :
    review check_f0cd6d75015f_51 e = .missing ↔ gap check_f0cd6d75015f_51 e :=
  gap_iff check_f0cd6d75015f_51 e
example : tests check_f0cd6d75015f_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70166c909ee250db6
原文节选
第五十八条（节选）　省人力资源和社会保障、科学技术、教育以及其他有关主管部门应当建立符合科技成果转化工作特点的评价机制，
建立或设立事项
-/
def check_f0cd6d75015f_58 : Rule := ⟨.establish, "省人力资源和社会保障、科学技术、教育以及其他有关主管部门", "符合科技成果转化工作特点的评价机制"⟩
theorem rule_f0cd6d75015f_58 (e : Evidence) :
    review check_f0cd6d75015f_58 e = .missing ↔ gap check_f0cd6d75015f_58 e :=
  gap_iff check_f0cd6d75015f_58 e
example : tests check_f0cd6d75015f_58 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f292a60b02ab9
原文节选
第三十六条（节选）　公共图书馆应当建立健全安全管理制度，
建立与健全事项
-/
def check_34b61cae5968_36 : Rule := ⟨.both, "公共图书馆", "安全管理制度"⟩
theorem rule_34b61cae5968_36 (e : Evidence) :
    review check_34b61cae5968_36 e = .missing ↔ gap check_34b61cae5968_36 e :=
  gap_iff check_34b61cae5968_36 e
example : tests check_34b61cae5968_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第四条（节选）　县级以上地方人民政府负责本行政区域内公共文化服务工作，应当将公共文化服务纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_82476df2b9e5_4 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "县级以上地方人民政府负责本行政区域内公共文化服务工作，", "公共文化服务"⟩
theorem rule_82476df2b9e5_4 (e : Evidence) :
    review check_82476df2b9e5_4 e = .missing ↔ gap check_82476df2b9e5_4 e :=
  gap_iff check_82476df2b9e5_4 e
example : tests check_82476df2b9e5_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d7535f0681a8a
原文节选
第十三条（节选）　县级以上地方人民政府应当将公共文化设施建设纳入本级国土空间规划，
纳入或列入事项
-/
def check_82476df2b9e5_13 : Rule := ⟨.includeIn "本级国土空间规划", "县级以上地方人民政府", "公共文化设施建设"⟩
theorem rule_82476df2b9e5_13 (e : Evidence) :
    review check_82476df2b9e5_13 e = .missing ↔ gap check_82476df2b9e5_13 e :=
  gap_iff check_82476df2b9e5_13 e
example : tests check_82476df2b9e5_13 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a152e54b732d1f
原文节选
第十八条（节选）　县级以上地方人民政府有关部门（单位）应当健全老年人能力综合评估制度，
健全或完善事项
-/
def check_45cf83735c66_18 : Rule := ⟨.improve, "县级以上地方人民政府有关部门（单位）", "老年人能力综合评估制度"⟩
theorem rule_45cf83735c66_18 (e : Evidence) :
    review check_45cf83735c66_18 e = .missing ↔ gap check_45cf83735c66_18 e :=
  gap_iff check_45cf83735c66_18 e
example : tests check_45cf83735c66_18 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《四川省内部审计条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24e44aaf72c2
原文节选
第十六条（节选）　单位应当建立健全对内部审计机构和人员在年度绩效等方面的差异化考核机制。
建立与健全事项
-/
def check_d6cd9254226c_16 : Rule := ⟨.both, "单位", "对内部审计机构和人员在年度绩效等方面的差异化考核机制"⟩
theorem rule_d6cd9254226c_16 (e : Evidence) :
    review check_d6cd9254226c_16 e = .missing ↔ gap check_d6cd9254226c_16 e :=
  gap_iff check_d6cd9254226c_16 e
example : tests check_d6cd9254226c_16 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第二十六条（节选）　农村公路建设单位以及勘察、设计、施工、监理等单位应当建立健全安全生产责任制度和工程质量责任追究制度。
建立与健全事项
-/
def check_a98e25c936a4_26 : Rule := ⟨.both, "农村公路建设单位以及勘察、设计、施工、监理等单位", "安全生产责任制度和工程质量责任追究制度"⟩
theorem rule_a98e25c936a4_26 (e : Evidence) :
    review check_a98e25c936a4_26 e = .missing ↔ gap check_a98e25c936a4_26 e :=
  gap_iff check_a98e25c936a4_26 e
example : tests check_a98e25c936a4_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第二十七条（节选）　县级以上地方人民政府交通运输主管部门应当建立健全农村公路质量安全监督管理机制，
建立与健全事项
-/
def check_a98e25c936a4_27 : Rule := ⟨.both, "县级以上地方人民政府交通运输主管部门", "农村公路质量安全监督管理机制"⟩
theorem rule_a98e25c936a4_27 (e : Evidence) :
    review check_a98e25c936a4_27 e = .missing ↔ gap check_a98e25c936a4_27 e :=
  gap_iff check_a98e25c936a4_27 e
example : tests check_a98e25c936a4_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第五十五条（节选）　县（市、区）人民政府应当建立健全公安、交通运输、应急管理等部门和乡（镇）人民政府参与的农村公路运营安全协同监管机制，
建立与健全事项
-/
def check_a98e25c936a4_55 : Rule := ⟨.both, "县（市、区）人民政府", "公安、交通运输、应急管理等部门和乡（镇）人民政府参与的农村公路运营安全协同监管机制"⟩
theorem rule_a98e25c936a4_55 (e : Evidence) :
    review check_a98e25c936a4_55 e = .missing ↔ gap check_a98e25c936a4_55 e :=
  gap_iff check_a98e25c936a4_55 e
example : tests check_a98e25c936a4_55 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第五十七条（节选）　县（市、区）人民政府应当建立以财政投入为主、多渠道筹措为辅的资金筹措机制，
建立或设立事项
-/
def check_a98e25c936a4_57 : Rule := ⟨.establish, "县（市、区）人民政府", "以财政投入为主、多渠道筹措为辅的资金筹措机制"⟩
theorem rule_a98e25c936a4_57 (e : Evidence) :
    review check_a98e25c936a4_57 e = .missing ↔ gap check_a98e25c936a4_57 e :=
  gap_iff check_a98e25c936a4_57 e
example : tests check_a98e25c936a4_57 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c01d7cef2f01
原文节选
第五十八条（节选）　省、市（州）人民政府应当建立农村公路财政资金投入保障机制，
建立或设立事项
-/
def check_a98e25c936a4_58 : Rule := ⟨.establish, "省、市（州）人民政府", "农村公路财政资金投入保障机制"⟩
theorem rule_a98e25c936a4_58 (e : Evidence) :
    review check_a98e25c936a4_58 e = .missing ↔ gap check_a98e25c936a4_58 e :=
  gap_iff check_a98e25c936a4_58 e
example : tests check_a98e25c936a4_58 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省医疗机构管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b124d623df3
原文节选
第六十四条（节选）　县级以上地方人民政府卫生健康、医疗保障主管部门应当建立医疗机构、人员等信用记录制度，
建立或设立事项
-/
def check_c250768a7f1e_64 : Rule := ⟨.establish, "县级以上地方人民政府卫生健康、医疗保障主管部门", "医疗机构、人员等信用记录制度"⟩
theorem rule_c250768a7f1e_64 (e : Evidence) :
    review check_c250768a7f1e_64 e = .missing ↔ gap check_c250768a7f1e_64 e :=
  gap_iff check_c250768a7f1e_64 e
example : tests check_c250768a7f1e_64 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd07034da2576
原文节选
第十四条（节选）　省绿化委员会应当制定古树名木认定规范，
制定文件
-/
def check_b4d576b45b1a_14 : Rule := ⟨.formulate, "省绿化委员会", "古树名木认定规范"⟩
theorem rule_b4d576b45b1a_14 (e : Evidence) :
    review check_b4d576b45b1a_14 e = .missing ↔ gap check_b4d576b45b1a_14 e :=
  gap_iff check_b4d576b45b1a_14 e
example : tests check_b4d576b45b1a_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191def9ec281c86
原文节选
第五十七条（节选）　县级以上地方各级人民代表大会常务委员会应当建立健全备案审查衔接联动机制，
建立与健全事项
-/
def check_7247cfc6f78e_57 : Rule := ⟨.both, "县级以上地方各级人民代表大会常务委员会", "备案审查衔接联动机制"⟩
theorem rule_7247cfc6f78e_57 (e : Evidence) :
    review check_7247cfc6f78e_57 e = .missing ↔ gap check_7247cfc6f78e_57 e :=
  gap_iff check_7247cfc6f78e_57 e
example : tests check_7247cfc6f78e_57 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省嘉陵江流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d455bf13c42
原文节选
第五十四条（节选）　风景名胜区管理机构应当建立水质监测预警制度，
建立或设立事项
-/
def check_2776517efd7d_54 : Rule := ⟨.establish, "风景名胜区管理机构", "水质监测预警制度"⟩
theorem rule_2776517efd7d_54 (e : Evidence) :
    review check_2776517efd7d_54 e = .missing ↔ gap check_2776517efd7d_54 e :=
  gap_iff check_2776517efd7d_54 e
example : tests check_2776517efd7d_54 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第九条（节选）　省、市（州）人民政府应当将固体废物污染防治工作纳入国民经济和社会发展规划及生态环境保护规划，
纳入或列入事项
-/
def check_4c3f3d7c25e8_9 : Rule := ⟨.includeIn "国民经济和社会发展规划及生态环境保护规划", "省、市（州）人民政府", "固体废物污染防治工作"⟩
theorem rule_4c3f3d7c25e8_9 (e : Evidence) :
    review check_4c3f3d7c25e8_9 e = .missing ↔ gap check_4c3f3d7c25e8_9 e :=
  gap_iff check_4c3f3d7c25e8_9 e
example : tests check_4c3f3d7c25e8_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第三十一条（节选）　工程施工单位应当编制建筑垃圾处理方案，
编制文件
-/
def check_4c3f3d7c25e8_31 : Rule := ⟨.compile, "工程施工单位", "建筑垃圾处理方案"⟩
theorem rule_4c3f3d7c25e8_31 (e : Evidence) :
    review check_4c3f3d7c25e8_31 e = .missing ↔ gap check_4c3f3d7c25e8_31 e :=
  gap_iff check_4c3f3d7c25e8_31 e
example : tests check_4c3f3d7c25e8_31 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《四川省固体废物污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d76b8a173e8
原文节选
第三十四条（节选）　从事畜禽规模养殖的单位和其他生产经营者应当建立死亡畜禽处置、畜禽粪污资源化利用台账。
建立或设立事项
-/
def check_4c3f3d7c25e8_34 : Rule := ⟨.establish, "从事畜禽规模养殖的单位和其他生产经营者", "死亡畜禽处置、畜禽粪污资源化利用台账"⟩
theorem rule_4c3f3d7c25e8_34 (e : Evidence) :
    review check_4c3f3d7c25e8_34 e = .missing ↔ gap check_4c3f3d7c25e8_34 e :=
  gap_iff check_4c3f3d7c25e8_34 e
example : tests check_4c3f3d7c25e8_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128226040644c
原文节选
第四十七条（节选）　市、县级人民政府应当建立有利于预防和解决征收与补偿纠纷的工作机制，
建立或设立事项
-/
def check_22082081f069_47 : Rule := ⟨.establish, "市、县级人民政府", "有利于预防和解决征收与补偿纠纷的工作机制"⟩
theorem rule_22082081f069_47 (e : Evidence) :
    review check_22082081f069_47 e = .missing ↔ gap check_22082081f069_47 e :=
  gap_iff check_22082081f069_47 e
example : tests check_22082081f069_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第二十条（节选）　工业园区等产业集聚区应当建立大气、地表水、土壤和地下水污染协同预防预警机制。
建立或设立事项
-/
def check_bc2c28dcaf05_20 : Rule := ⟨.establish, "工业园区等产业集聚区", "大气、地表水、土壤和地下水污染协同预防预警机制"⟩
theorem rule_bc2c28dcaf05_20 (e : Evidence) :
    review check_bc2c28dcaf05_20 e = .missing ↔ gap check_bc2c28dcaf05_20 e :=
  gap_iff check_bc2c28dcaf05_20 e
example : tests check_bc2c28dcaf05_20 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d768bf53e4c
原文节选
第四十四条（节选）　对需要实施修复的农用地地块，土壤污染责任人应当编制修复方案，
编制文件
-/
def check_bc2c28dcaf05_44 : Rule := ⟨.compile, "对需要实施修复的农用地地块，土壤污染责任人", "修复方案"⟩
theorem rule_bc2c28dcaf05_44 (e : Evidence) :
    review check_bc2c28dcaf05_44 e = .missing ↔ gap check_bc2c28dcaf05_44 e :=
  gap_iff check_bc2c28dcaf05_44 e
example : tests check_bc2c28dcaf05_44 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《四川省城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128253d586799
原文节选
第三条（节选）　城市和县人民政府所在地镇应当制定城市规划，
制定文件
-/
def check_8797dac80494_3 : Rule := ⟨.formulate, "城市和县人民政府所在地镇", "城市规划"⟩
theorem rule_8797dac80494_3 (e : Evidence) :
    review check_8797dac80494_3 e = .missing ↔ gap check_8797dac80494_3 e :=
  gap_iff check_8797dac80494_3 e
example : tests check_8797dac80494_3 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省城市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a24cba6e971aa
原文节选
第九条（节选）　城市供水行业协会应当完善行业自律制度，
健全或完善事项
-/
def check_c9d1e62c7bd2_9 : Rule := ⟨.improve, "城市供水行业协会", "行业自律制度"⟩
theorem rule_c9d1e62c7bd2_9 (e : Evidence) :
    review check_c9d1e62c7bd2_9 e = .missing ↔ gap check_c9d1e62c7bd2_9 e :=
  gap_iff check_c9d1e62c7bd2_9 e
example : tests check_c9d1e62c7bd2_9 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《四川省城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb64fa831301656ad254860772
原文节选
第三十二条（节选）　城市园林绿地管理单位，应当建立、健全管理制度，
建立与健全事项
-/
def check_69c6da57150c_32 : Rule := ⟨.both, "城市园林绿地管理单位，", "管理制度"⟩
theorem rule_69c6da57150c_32 (e : Evidence) :
    review check_69c6da57150c_32 e = .missing ↔ gap check_69c6da57150c_32 e :=
  gap_iff check_69c6da57150c_32 e
example : tests check_69c6da57150c_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f4e9a7350c
原文节选
第十八条（节选）　执法部门应当建立健全日常巡查制度，
建立与健全事项
-/
def check_4e3d0b87b23a_18 : Rule := ⟨.both, "执法部门", "日常巡查制度"⟩
theorem rule_4e3d0b87b23a_18 (e : Evidence) :
    review check_4e3d0b87b23a_18 e = .missing ↔ gap check_4e3d0b87b23a_18 e :=
  gap_iff check_4e3d0b87b23a_18 e
example : tests check_4e3d0b87b23a_18 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79c6ba3e7d
原文节选
第二十六条（节选）　实行城镇污水处理设施规范化、信息化管理制度，城镇排水主管部门应当将建成后的污水处理设施项目信息纳入统一的污水处理设施运行信息化监督管理平台。
纳入或列入事项
-/
def check_54a1352e089c_26 : Rule := ⟨.includeIn "统一的污水处理设施运行信息化监督管理平台", "实行城镇污水处理设施规范化、信息化管理制度，城镇排水主管部门", "建成后的污水处理设施项目信息"⟩
theorem rule_54a1352e089c_26 (e : Evidence) :
    review check_54a1352e089c_26 e = .missing ↔ gap check_54a1352e089c_26 e :=
  gap_iff check_54a1352e089c_26 e
example : tests check_54a1352e089c_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省基层法律服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817a6bd42f017a74b828390657
原文节选
第三十一条（节选）　基层法律服务所应当建立健全执业管理、利益冲突审查、收费与财务管理、投诉查处、教育培训、年度考核、档案管理等制度，
建立与健全事项
-/
def check_fa60f12b1b44_31 : Rule := ⟨.both, "基层法律服务所", "执业管理、利益冲突审查、收费与财务管理、投诉查处、教育培训、年度考核、档案管理等制度"⟩
theorem rule_fa60f12b1b44_31 (e : Evidence) :
    review check_fa60f12b1b44_31 e = .missing ↔ gap check_fa60f12b1b44_31 e :=
  gap_iff check_fa60f12b1b44_31 e
example : tests check_fa60f12b1b44_31 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03ce0d8e96260
原文节选
第二十六条（节选）　中小学校、幼儿园应当将家庭教育指导纳入教师和教育管理人员培训计划和培训项目，
纳入或列入事项
-/
def check_d190300b76ac_26 : Rule := ⟨.includeIn "教师和教育管理人员培训计划和培训项目", "中小学校、幼儿园", "家庭教育指导"⟩
theorem rule_d190300b76ac_26 (e : Evidence) :
    review check_d190300b76ac_26 e = .missing ↔ gap check_d190300b76ac_26 e :=
  gap_iff check_d190300b76ac_26 e
example : tests check_d190300b76ac_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省川剧保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191def67a441d29
原文节选
第十二条（节选）　省和相关市（州）、县（市、区）人民政府应当健全川剧传承体系，
健全或完善事项
-/
def check_4f733ee067d6_12 : Rule := ⟨.improve, "省和相关市（州）、县（市、区）人民政府", "川剧传承体系"⟩
theorem rule_4f733ee067d6_12 (e : Evidence) :
    review check_4f733ee067d6_12 e = .missing ↔ gap check_4f733ee067d6_12 e :=
  gap_iff check_4f733ee067d6_12 e
example : tests check_4f733ee067d6_12 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《四川省工伤保险条例》
https://flk.npc.gov.cn/detail?id=ff80808174915f36017494cbd7bf0187
原文节选
第九条（节选）　经办机构应当建立、健全内部财务、审计制度，
建立与健全事项
-/
def check_0b3ea3538ae3_9 : Rule := ⟨.both, "经办机构", "内部财务、审计制度"⟩
theorem rule_0b3ea3538ae3_9 (e : Evidence) :
    review check_0b3ea3538ae3_9 e = .missing ↔ gap check_0b3ea3538ae3_9 e :=
  gap_iff check_0b3ea3538ae3_9 e
example : tests check_0b3ea3538ae3_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b2b55b3792d1c
原文节选
第二十条（节选）　建设工程勘察、设计单位应当建立健全质量保证体系，
建立与健全事项
-/
def check_0173abf23bc5_20 : Rule := ⟨.both, "建设工程勘察、设计单位", "质量保证体系"⟩
theorem rule_0173abf23bc5_20 (e : Evidence) :
    review check_0173abf23bc5_20 e = .missing ↔ gap check_0173abf23bc5_20 e :=
  gap_iff check_0173abf23bc5_20 e
example : tests check_0173abf23bc5_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省散装水泥管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282557fa67b5
原文节选
第二十二条（节选）　散装水泥、预拌混凝土、预拌砂浆和混凝土预制构件生产企业应当建立健全质量控制体系，
建立与健全事项
-/
def check_94f90ffcbcdb_22 : Rule := ⟨.both, "散装水泥、预拌混凝土、预拌砂浆和混凝土预制构件生产企业", "质量控制体系"⟩
theorem rule_94f90ffcbcdb_22 (e : Evidence) :
    review check_94f90ffcbcdb_22 e = .missing ↔ gap check_94f90ffcbcdb_22 e :=
  gap_iff check_94f90ffcbcdb_22 e
example : tests check_94f90ffcbcdb_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a21a02fb90e61
原文节选
第七十条（节选）　国家5A、4A级旅游景区和省级以上旅游度假区、生态旅游示范区等所在县级以上地方人民政府应当建立统一管理机制，
建立或设立事项
-/
def check_c49cfdfca5ba_70 : Rule := ⟨.establish, "国家5A、4A级旅游景区和省级以上旅游度假区、生态旅游示范区等所在县级以上地方人民政府", "统一管理机制"⟩
theorem rule_c49cfdfca5ba_70 (e : Evidence) :
    review check_c49cfdfca5ba_70 e = .missing ↔ gap check_c49cfdfca5ba_70 e :=
  gap_iff check_c49cfdfca5ba_70 e
example : tests check_c49cfdfca5ba_70 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df01d67c1d14
原文节选
第六十八条（节选）　网信、公安、文化和旅游、新闻出版、电影、广播电视等有关部门应当建立公开、便捷的投诉和举报渠道，
建立或设立事项
-/
def check_fc14fff78fca_68 : Rule := ⟨.establish, "网信、公安、文化和旅游、新闻出版、电影、广播电视等有关部门", "公开、便捷的投诉和举报渠道"⟩
theorem rule_fc14fff78fca_68 (e : Evidence) :
    review check_fc14fff78fca_68 e = .missing ↔ gap check_fc14fff78fca_68 e :=
  gap_iff check_fc14fff78fca_68 e
example : tests check_fc14fff78fca_68 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859af5196e3cd0
原文节选
第九条（节选）　县级以上机关事务管理部门与本级有关部门，应当建立健全协同配合、信息共享机制，
建立与健全事项
-/
def check_95d83ec817d1_9 : Rule := ⟨.both, "县级以上机关事务管理部门与本级有关部门，", "协同配合、信息共享机制"⟩
theorem rule_95d83ec817d1_9 (e : Evidence) :
    review check_95d83ec817d1_9 e = .missing ↔ gap check_95d83ec817d1_9 e :=
  gap_iff check_95d83ec817d1_9 e
example : tests check_95d83ec817d1_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第三十四条（节选）　机关、群团组织、国有企业事业单位应当将档案信息化建设纳入本单位信息化建设规划，
纳入或列入事项
-/
def check_0228fd29d47e_34 : Rule := ⟨.includeIn "本单位信息化建设规划", "机关、群团组织、国有企业事业单位", "档案信息化建设"⟩
theorem rule_0228fd29d47e_34 (e : Evidence) :
    review check_0228fd29d47e_34 e = .missing ↔ gap check_0228fd29d47e_34 e :=
  gap_iff check_0228fd29d47e_34 e
example : tests check_0228fd29d47e_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db9204a2d6908
原文节选
第四十六条（节选）　县级以上地方各级档案主管部门与其他相关主管部门应当建立执法协作机制，
建立或设立事项
-/
def check_0228fd29d47e_46 : Rule := ⟨.establish, "县级以上地方各级档案主管部门与其他相关主管部门", "执法协作机制"⟩
theorem rule_0228fd29d47e_46 (e : Evidence) :
    review check_0228fd29d47e_46 e = .missing ↔ gap check_0228fd29d47e_46 e :=
  gap_iff check_0228fd29d47e_46 e
example : tests check_0228fd29d47e_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第十条（节选）　县级以上地方人民政府应当将森林防火基础设施建设等工作纳入国民经济和社会发展规划及政府年度工作计划，
纳入或列入事项
-/
def check_b96fa3783d71_10 : Rule := ⟨.includeIn "国民经济和社会发展规划及政府年度工作计划", "县级以上地方人民政府", "森林防火基础设施建设等工作"⟩
theorem rule_b96fa3783d71_10 (e : Evidence) :
    review check_b96fa3783d71_10 e = .missing ↔ gap check_b96fa3783d71_10 e :=
  gap_iff check_b96fa3783d71_10 e
example : tests check_b96fa3783d71_10 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第二十六条（节选）　森林、林木、林地的经营单位和个人，风景名胜区、自然保护区管理机构以及在森林防火区从事生产经营活动的单位和个人应当建立森林防火责任制度，
建立或设立事项
-/
def check_b96fa3783d71_26 : Rule := ⟨.establish, "森林、林木、林地的经营单位和个人，风景名胜区、自然保护区管理机构以及在森林防火区从事生产经营活动的单位和个人", "森林防火责任制度"⟩
theorem rule_b96fa3783d71_26 (e : Evidence) :
    review check_b96fa3783d71_26 e = .missing ↔ gap check_b96fa3783d71_26 e :=
  gap_iff check_b96fa3783d71_26 e
example : tests check_b96fa3783d71_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省森林防火条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282539616794
原文节选
第三十三条（节选）　县级以上地方人民政府林业行政主管部门和气象主管机构，应当建立森林火险预警监测及信息发布系统，
建立或设立事项
-/
def check_b96fa3783d71_33 : Rule := ⟨.establish, "县级以上地方人民政府林业行政主管部门和气象主管机构，", "森林火险预警监测及信息发布系统"⟩
theorem rule_b96fa3783d71_33 (e : Evidence) :
    review check_b96fa3783d71_33 e = .missing ↔ gap check_b96fa3783d71_33 e :=
  gap_iff check_b96fa3783d71_33 e
example : tests check_b96fa3783d71_33 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第五条（节选）　民族团结进步事业应当建立和完善党委统一领导、政府依法管理、统战部门牵头协调、民族工作部门履职尽责、各部门通力合作、全社会共同参与的工作机制。
建立与健全事项
-/
def check_3442ad3a94db_5 : Rule := ⟨.both, "民族团结进步事业", "党委统一领导、政府依法管理、统战部门牵头协调、民族工作部门履职尽责、各部门通力合作、全社会共同参与的工作机制"⟩
theorem rule_3442ad3a94db_5 (e : Evidence) :
    review check_3442ad3a94db_5 e = .missing ↔ gap check_3442ad3a94db_5 e :=
  gap_iff check_3442ad3a94db_5 e
example : tests check_3442ad3a94db_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第二十六条（节选）　省人民政府有关部门（单位）应当建立完善相关制度，
建立与健全事项
-/
def check_3442ad3a94db_26 : Rule := ⟨.both, "省人民政府有关部门（单位）", "相关制度"⟩
theorem rule_3442ad3a94db_26 (e : Evidence) :
    review check_3442ad3a94db_26 e = .missing ↔ gap check_3442ad3a94db_26 e :=
  gap_iff check_3442ad3a94db_26 e
example : tests check_3442ad3a94db_26 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第五十七条（节选）　各级各部门（单位）应当健全民族团结进步教育常态化机制，
健全或完善事项
-/
def check_3442ad3a94db_57 : Rule := ⟨.improve, "各级各部门（单位）", "民族团结进步教育常态化机制"⟩
theorem rule_3442ad3a94db_57 (e : Evidence) :
    review check_3442ad3a94db_57 e = .missing ↔ gap check_3442ad3a94db_57 e :=
  gap_iff check_3442ad3a94db_57 e
example : tests check_3442ad3a94db_57 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《四川省民族团结进步条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b18f0cb5b03
原文节选
第六十九条（节选）　地方各级人民政府及其有关部门（单位）应当建立健全涉民族因素重大突发事件预警、应急处置机制，
建立与健全事项
-/
def check_3442ad3a94db_69 : Rule := ⟨.both, "地方各级人民政府及其有关部门（单位）", "涉民族因素重大突发事件预警、应急处置机制"⟩
theorem rule_3442ad3a94db_69 (e : Evidence) :
    review check_3442ad3a94db_69 e = .missing ↔ gap check_3442ad3a94db_69 e :=
  gap_iff check_3442ad3a94db_69 e
example : tests check_3442ad3a94db_69 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省民用机场净空及电磁环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612817b339584b
原文节选
第十七条（节选）　民用航空无线电台（站）所在地县级以上人民政府城市规划、无线电管理部门应当将民用航空无线电台（站）电磁环境保护区域纳入城市规划，
纳入或列入事项
-/
def check_1547c0c6a78f_17 : Rule := ⟨.includeIn "城市规划", "民用航空无线电台（站）所在地县级以上人民政府城市规划、无线电管理部门", "民用航空无线电台（站）电磁环境保护区域"⟩
theorem rule_1547c0c6a78f_17 (e : Evidence) :
    review check_1547c0c6a78f_17 e = .missing ↔ gap check_1547c0c6a78f_17 e :=
  gap_iff check_1547c0c6a78f_17 e
example : tests check_1547c0c6a78f_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第六条（节选）　气象灾害防御工作涉及省内两个以上行政区域的，有关地方人民政府、有关部门应当建立联防联控机制，
建立或设立事项
-/
def check_4be96bf117c6_6 : Rule := ⟨.establish, "气象灾害防御工作涉及省内两个以上行政区域的，有关地方人民政府、有关部门", "联防联控机制"⟩
theorem rule_4be96bf117c6_6 (e : Evidence) :
    review check_4be96bf117c6_6 e = .missing ↔ gap check_4be96bf117c6_6 e :=
  gap_iff check_4be96bf117c6_6 e
example : tests check_4be96bf117c6_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第九条（节选）　学校应当将气象灾害防御知识纳入有关课程和课外教育内容，
纳入或列入事项
-/
def check_4be96bf117c6_9 : Rule := ⟨.includeIn "有关课程和课外教育内容", "学校", "气象灾害防御知识"⟩
theorem rule_4be96bf117c6_9 (e : Evidence) :
    review check_4be96bf117c6_9 e = .missing ↔ gap check_4be96bf117c6_9 e :=
  gap_iff check_4be96bf117c6_9 e
example : tests check_4be96bf117c6_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省气象灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db92879256974
原文节选
第三十二条（节选）　县级以上地方各级气象主管机构及其所属的气象台站应当完善灾害性天气的预报系统，
健全或完善事项
-/
def check_4be96bf117c6_32 : Rule := ⟨.improve, "县级以上地方各级气象主管机构及其所属的气象台站", "灾害性天气的预报系统"⟩
theorem rule_4be96bf117c6_32 (e : Evidence) :
    review check_4be96bf117c6_32 e = .missing ↔ gap check_4be96bf117c6_32 e :=
  gap_iff check_4be96bf117c6_32 e
example : tests check_4be96bf117c6_32 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第四条（节选）　县级以上人民政府负责本行政区域内的水上交通安全管理工作，应当将水上交通安全工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_034771c40f9d_4 : Rule := ⟨.includeIn "国民经济和社会发展规划", "县级以上人民政府负责本行政区域内的水上交通安全管理工作，", "水上交通安全工作"⟩
theorem rule_034771c40f9d_4 (e : Evidence) :
    review check_034771c40f9d_4 e = .missing ↔ gap check_034771c40f9d_4 e :=
  gap_iff check_034771c40f9d_4 e
example : tests check_034771c40f9d_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288428de3c5d
原文节选
第二十条（节选）　航务海事管理机构、渔政管理机构应当建立健全船员管理档案，
建立与健全事项
-/
def check_034771c40f9d_20 : Rule := ⟨.both, "航务海事管理机构、渔政管理机构", "船员管理档案"⟩
theorem rule_034771c40f9d_20 (e : Evidence) :
    review check_034771c40f9d_20 e = .missing ↔ gap check_034771c40f9d_20 e :=
  gap_iff check_034771c40f9d_20 e
example : tests check_034771c40f9d_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7a1407484d
原文节选
第十七条（节选）　水利工程建设应当建立政府主导、行业监管、项目法人实施、社会各方参与的建设体系，
建立或设立事项
-/
def check_1ef748246169_17 : Rule := ⟨.establish, "水利工程建设", "政府主导、行业监管、项目法人实施、社会各方参与的建设体系"⟩
theorem rule_1ef748246169_17 (e : Evidence) :
    review check_1ef748246169_17 e = .missing ↔ gap check_1ef748246169_17 e :=
  gap_iff check_1ef748246169_17 e
example : tests check_1ef748246169_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省水资源条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d2d20223b81
原文节选
第三十五条（节选）　跨流域（区域）调水工程应当建立健全外调水与当地水的联合调度机制，
建立与健全事项
-/
def check_f870708159c4_35 : Rule := ⟨.both, "跨流域（区域）调水工程", "外调水与当地水的联合调度机制"⟩
theorem rule_f870708159c4_35 (e : Evidence) :
    review check_f870708159c4_35 e = .missing ↔ gap check_f870708159c4_35 e :=
  gap_iff check_f870708159c4_35 e
example : tests check_f870708159c4_35 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第二十八条（节选）　县级以上河长制办公室应当建立河湖管理保护相关数据资源共建共享机制，
建立或设立事项
-/
def check_f73a5d331b4b_28 : Rule := ⟨.establish, "县级以上河长制办公室", "河湖管理保护相关数据资源共建共享机制"⟩
theorem rule_f73a5d331b4b_28 (e : Evidence) :
    review check_f73a5d331b4b_28 e = .missing ↔ gap check_f73a5d331b4b_28 e :=
  gap_iff check_f73a5d331b4b_28 e
example : tests check_f73a5d331b4b_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省河湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d79f8dd3e85
原文节选
第三十六条（节选）　地方各级人民政府应当建立健全社会评价机制，
建立与健全事项
-/
def check_f73a5d331b4b_36 : Rule := ⟨.both, "地方各级人民政府", "社会评价机制"⟩
theorem rule_f73a5d331b4b_36 (e : Evidence) :
    review check_f73a5d331b4b_36 e = .missing ↔ gap check_f73a5d331b4b_36 e :=
  gap_iff check_f73a5d331b4b_36 e
example : tests check_f73a5d331b4b_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第七条（节选）　泸沽湖管理机构和县、镇人民政府应当建立统一的综合服务监管平台。
建立或设立事项
-/
def check_1c156a77d699_7 : Rule := ⟨.establish, "泸沽湖管理机构和县、镇人民政府", "统一的综合服务监管平台"⟩
theorem rule_1c156a77d699_7 (e : Evidence) :
    review check_1c156a77d699_7 e = .missing ↔ gap check_1c156a77d699_7 e :=
  gap_iff check_1c156a77d699_7 e
example : tests check_1c156a77d699_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省泸沽湖保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d4579614675
原文节选
第四十六条（节选）　省、自治州、县人民政府应当将泸沽湖保护工作纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_1c156a77d699_46 : Rule := ⟨.includeIn "国民经济和社会发展规划", "省、自治州、县人民政府", "泸沽湖保护工作"⟩
theorem rule_1c156a77d699_46 (e : Evidence) :
    review check_1c156a77d699_46 e = .missing ↔ gap check_1c156a77d699_46 e :=
  gap_iff check_1c156a77d699_46 e
example : tests check_1c156a77d699_46 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191df0cbfff1da7
原文节选
第二十七条（节选）　住房城乡建设主管部门、消防救援部门应当建立消防设计审查验收和投入使用、营业前消防安全检查协同机制，
建立或设立事项
-/
def check_f0d06874fe7c_27 : Rule := ⟨.establish, "住房城乡建设主管部门、消防救援部门", "消防设计审查验收和投入使用、营业前消防安全检查协同机制"⟩
theorem rule_f0d06874fe7c_27 (e : Evidence) :
    review check_f0d06874fe7c_27 e = .missing ↔ gap check_f0d06874fe7c_27 e :=
  gap_iff check_f0d06874fe7c_27 e
example : tests check_f0d06874fe7c_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181989c86500198a78866ea785a
原文节选
第四十七条（节选）　燃气经营企业、燃气充装企业应当建立健全燃气设施监测和检查等制度，
建立与健全事项
-/
def check_ce5c5d4d2554_47 : Rule := ⟨.both, "燃气经营企业、燃气充装企业", "燃气设施监测和检查等制度"⟩
theorem rule_ce5c5d4d2554_47 (e : Evidence) :
    review check_ce5c5d4d2554_47 e = .missing ↔ gap check_ce5c5d4d2554_47 e :=
  gap_iff check_ce5c5d4d2554_47 e
example : tests check_ce5c5d4d2554_47 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第三十六条（节选）　机关、团体、企业事业单位应当建立病媒生物预防控制制度，
建立或设立事项
-/
def check_8e0aa98900ac_36 : Rule := ⟨.establish, "机关、团体、企业事业单位", "病媒生物预防控制制度"⟩
theorem rule_8e0aa98900ac_36 (e : Evidence) :
    review check_8e0aa98900ac_36 e = .missing ↔ gap check_8e0aa98900ac_36 e :=
  gap_iff check_8e0aa98900ac_36 e
example : tests check_8e0aa98900ac_36 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第四十一条（节选）　县级以上地方人民政府应当建立疾病和健康危险因素评估制度，
建立或设立事项
-/
def check_8e0aa98900ac_41 : Rule := ⟨.establish, "县级以上地方人民政府", "疾病和健康危险因素评估制度"⟩
theorem rule_8e0aa98900ac_41 (e : Evidence) :
    review check_8e0aa98900ac_41 e = .missing ↔ gap check_8e0aa98900ac_41 e :=
  gap_iff check_8e0aa98900ac_41 e
example : tests check_8e0aa98900ac_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a7838b9d003f
原文节选
第五十二条（节选）　县级以上地方人民政府应当建立健全健康影响评估制度，
建立与健全事项
-/
def check_8e0aa98900ac_52 : Rule := ⟨.both, "县级以上地方人民政府", "健康影响评估制度"⟩
theorem rule_8e0aa98900ac_52 (e : Evidence) :
    review check_8e0aa98900ac_52 e = .missing ↔ gap check_8e0aa98900ac_52 e :=
  gap_iff check_8e0aa98900ac_52 e
example : tests check_8e0aa98900ac_52 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第十条（节选）　县（市、区）人民政府住房城乡建设主管部门应当建立物业服务区域档案。
建立或设立事项
-/
def check_c3961b007c34_10 : Rule := ⟨.establish, "县（市、区）人民政府住房城乡建设主管部门", "物业服务区域档案"⟩
theorem rule_c3961b007c34_10 (e : Evidence) :
    review check_c3961b007c34_10 e = .missing ↔ gap check_c3961b007c34_10 e :=
  gap_iff check_c3961b007c34_10 e
example : tests check_c3961b007c34_10 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第七十二条（节选）　实施自行管理的，管理人应当将业主支付的物业费纳入业主共有资金账户进行管理，
纳入或列入事项
-/
def check_c3961b007c34_72 : Rule := ⟨.includeIn "业主共有资金账户进行管理", "实施自行管理的，管理人", "业主支付的物业费"⟩
theorem rule_c3961b007c34_72 (e : Evidence) :
    review check_c3961b007c34_72 e = .missing ↔ gap check_c3961b007c34_72 e :=
  gap_iff check_c3961b007c34_72 e
example : tests check_c3961b007c34_72 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d5567ce017d752c64da1a18
原文节选
第七十三条（节选）　县（市、区）人民政府应当建立应急物业服务保障机制。
建立或设立事项
-/
def check_c3961b007c34_73 : Rule := ⟨.establish, "县（市、区）人民政府", "应急物业服务保障机制"⟩
theorem rule_c3961b007c34_73 (e : Evidence) :
    review check_c3961b007c34_73 e = .missing ↔ gap check_c3961b007c34_73 e :=
  gap_iff check_c3961b007c34_73 e
example : tests check_c3961b007c34_73 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省现代农业园区条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c845fe90597c
原文节选
第二十一条（节选）　现代农业园区应当建立农产品质量安全的检验检测体系和可追溯体系。
建立或设立事项
-/
def check_2bb447e90871_21 : Rule := ⟨.establish, "现代农业园区", "农产品质量安全的检验检测体系和可追溯体系"⟩
theorem rule_2bb447e90871_21 (e : Evidence) :
    review check_2bb447e90871_21 e = .missing ↔ gap check_2bb447e90871_21 e :=
  gap_iff check_2bb447e90871_21 e
example : tests check_2bb447e90871_21 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第三十九条（节选）　电力设施产权人应当制定本单位电力设施突发事件应急预案，
制定文件
-/
def check_3d0f2a230e2c_39 : Rule := ⟨.formulate, "电力设施产权人", "本单位电力设施突发事件应急预案"⟩
theorem rule_3d0f2a230e2c_39 (e : Evidence) :
    review check_3d0f2a230e2c_39 e = .missing ↔ gap check_3d0f2a230e2c_39 e :=
  gap_iff check_3d0f2a230e2c_39 e
example : tests check_3d0f2a230e2c_39 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省电力设施保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822e6a064e8
原文节选
第四十六条（节选）　电力管理部门等相关部门应当建立举报制度，
建立或设立事项
-/
def check_3d0f2a230e2c_46 : Rule := ⟨.establish, "电力管理部门等相关部门", "举报制度"⟩
theorem rule_3d0f2a230e2c_46 (e : Evidence) :
    review check_3d0f2a230e2c_46 e = .missing ↔ gap check_3d0f2a230e2c_46 e :=
  gap_iff check_3d0f2a230e2c_46 e
example : tests check_3d0f2a230e2c_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省知识产权促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a0190397c23184f2d
原文节选
第三十三条（节选）　负责知识产权管理的部门应当完善知识产权投诉、举报处理机制，
健全或完善事项
-/
def check_679f42f8e08b_33 : Rule := ⟨.improve, "负责知识产权管理的部门", "知识产权投诉、举报处理机制"⟩
theorem rule_679f42f8e08b_33 (e : Evidence) :
    review check_679f42f8e08b_33 e = .missing ↔ gap check_679f42f8e08b_33 e :=
  gap_iff check_679f42f8e08b_33 e
example : tests check_679f42f8e08b_33 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《四川省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a266c55e6113c
原文节选
第十九条（节选）　教育、人力资源社会保障、公务员管理等部门以及学校、有关职业培训机构，应当将诚信教育和信用知识纳入教学、培训的内容。
纳入或列入事项
-/
def check_cce8bf4aba01_19 : Rule := ⟨.includeIn "教学、培训的内容", "教育、人力资源社会保障、公务员管理等部门以及学校、有关职业培训机构，", "诚信教育和信用知识"⟩
theorem rule_cce8bf4aba01_19 (e : Evidence) :
    review check_cce8bf4aba01_19 e = .missing ↔ gap check_cce8bf4aba01_19 e :=
  gap_iff check_cce8bf4aba01_19 e
example : tests check_cce8bf4aba01_19 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第九条（节选）　科技、教育、文化、广电、新闻出版等行政主管部门应当制定科普作品出版计划，
制定文件
-/
def check_25cf2ed37aa3_9 : Rule := ⟨.formulate, "科技、教育、文化、广电、新闻出版等行政主管部门", "科普作品出版计划"⟩
theorem rule_25cf2ed37aa3_9 (e : Evidence) :
    review check_25cf2ed37aa3_9 e = .missing ↔ gap check_25cf2ed37aa3_9 e :=
  gap_iff check_25cf2ed37aa3_9 e
example : tests check_25cf2ed37aa3_9 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873395b3130
原文节选
第三十三条（节选）　地方各级人民政府应当将科普场馆、科普设施建设纳入城乡建设规划、土地利用总体规划和基本建设计划；
纳入或列入事项
-/
def check_25cf2ed37aa3_33 : Rule := ⟨.includeIn "城乡建设规划、土地利用总体规划和基本建设计划", "地方各级人民政府", "科普场馆、科普设施建设"⟩
theorem rule_25cf2ed37aa3_33 (e : Evidence) :
    review check_25cf2ed37aa3_33 e = .missing ↔ gap check_25cf2ed37aa3_33 e :=
  gap_iff check_25cf2ed37aa3_33 e
example : tests check_25cf2ed37aa3_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019039837eba4f9d
原文节选
第二十四条（节选）　民政部门、卫生健康主管部门应当建立精神障碍康复转介机制，
建立或设立事项
-/
def check_04f118b6afa8_24 : Rule := ⟨.establish, "民政部门、卫生健康主管部门", "精神障碍康复转介机制"⟩
theorem rule_04f118b6afa8_24 (e : Evidence) :
    review check_04f118b6afa8_24 e = .missing ↔ gap check_04f118b6afa8_24 e :=
  gap_iff check_04f118b6afa8_24 e
example : tests check_04f118b6afa8_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省纠纷多元化解条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fd0bf27a52624
原文节选
第六条（节选）　承担纠纷化解职能的单位和组织，应当建立纠纷化解工作领导责任制，
建立或设立事项
-/
def check_626c251a338b_6 : Rule := ⟨.establish, "承担纠纷化解职能的单位和组织，", "纠纷化解工作领导责任制"⟩
theorem rule_626c251a338b_6 (e : Evidence) :
    review check_626c251a338b_6 e = .missing ↔ gap check_626c251a338b_6 e :=
  gap_iff check_626c251a338b_6 e
example : tests check_626c251a338b_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff80818181a9352f0181c839c6e84541
原文节选
第十八条（节选）　县级以上地方红十字会应当建立人道救助机制，
建立或设立事项
-/
def check_1228c84fcc44_18 : Rule := ⟨.establish, "县级以上地方红十字会", "人道救助机制"⟩
theorem rule_1228c84fcc44_18 (e : Evidence) :
    review check_1228c84fcc44_18 e = .missing ↔ gap check_1228c84fcc44_18 e :=
  gap_iff check_1228c84fcc44_18 e
example : tests check_1228c84fcc44_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第四条（节选）　县级以上承担红色资源保护传承指导工作的机构，应当建立工作协调机制，
建立或设立事项
-/
def check_0896c3aaf8a9_4 : Rule := ⟨.establish, "县级以上承担红色资源保护传承指导工作的机构，", "工作协调机制"⟩
theorem rule_0896c3aaf8a9_4 (e : Evidence) :
    review check_0896c3aaf8a9_4 e = .missing ↔ gap check_0896c3aaf8a9_4 e :=
  gap_iff check_0896c3aaf8a9_4 e
example : tests check_0896c3aaf8a9_4 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省红色资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a8a208c8a20f0
原文节选
第三十六条（节选）　各级各类干部培训机构应当将红色文化纳入教育内容，
纳入或列入事项
-/
def check_0896c3aaf8a9_36 : Rule := ⟨.includeIn "教育内容", "各级各类干部培训机构", "红色文化"⟩
theorem rule_0896c3aaf8a9_36 (e : Evidence) :
    review check_0896c3aaf8a9_36 e = .missing ↔ gap check_0896c3aaf8a9_36 e :=
  gap_iff check_0896c3aaf8a9_36 e
example : tests check_0896c3aaf8a9_36 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第九条（节选）　成都市、资阳市以及水源所在地县（市、区）人民政府应当建立健全老鹰水库生态环境、资源、水文、气象、航运、自然灾害等监测网络体系和统一的信息共享平台，
建立与健全事项
-/
def check_e9444439b58a_9 : Rule := ⟨.both, "成都市、资阳市以及水源所在地县（市、区）人民政府", "老鹰水库生态环境、资源、水文、气象、航运、自然灾害等监测网络体系和统一的信息共享平台"⟩
theorem rule_e9444439b58a_9 (e : Evidence) :
    review check_e9444439b58a_9 e = .missing ↔ gap check_e9444439b58a_9 e :=
  gap_iff check_e9444439b58a_9 e
example : tests check_e9444439b58a_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第十九条（节选）　水源所在地的县（市、区）人民政府应当建立生活垃圾分类投放、收集和运输系统，
建立或设立事项
-/
def check_e9444439b58a_19 : Rule := ⟨.establish, "水源所在地的县（市、区）人民政府", "生活垃圾分类投放、收集和运输系统"⟩
theorem rule_e9444439b58a_19 (e : Evidence) :
    review check_e9444439b58a_19 e = .missing ↔ gap check_e9444439b58a_19 e :=
  gap_iff check_e9444439b58a_19 e
example : tests check_e9444439b58a_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第三十五条（节选）　饮用水供水单位应当建立来水水质监测体系，
建立或设立事项
-/
def check_e9444439b58a_35 : Rule := ⟨.establish, "饮用水供水单位", "来水水质监测体系"⟩
theorem rule_e9444439b58a_35 (e : Evidence) :
    review check_e9444439b58a_35 e = .missing ↔ gap check_e9444439b58a_35 e :=
  gap_iff check_e9444439b58a_35 e
example : tests check_e9444439b58a_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省老鹰水库饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7621b273c6
原文节选
第三十八条（节选）　成都市、资阳市以及水源所在地的县（市、区）人民政府应当建立老鹰水库饮用水水源保护网格化联动监督管理体系，
建立或设立事项
-/
def check_e9444439b58a_38 : Rule := ⟨.establish, "成都市、资阳市以及水源所在地的县（市、区）人民政府", "老鹰水库饮用水水源保护网格化联动监督管理体系"⟩
theorem rule_e9444439b58a_38 (e : Evidence) :
    review check_e9444439b58a_38 e = .missing ↔ gap check_e9444439b58a_38 e :=
  gap_iff check_e9444439b58a_38 e
example : tests check_e9444439b58a_38 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省职业教育条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f28d543f026b8
原文节选
第五十二条（节选）　职业学校、职业培训机构应当制定校企合作规划，
制定文件
-/
def check_3198c03cb11b_52 : Rule := ⟨.formulate, "职业学校、职业培训机构", "校企合作规划"⟩
theorem rule_3198c03cb11b_52 (e : Evidence) :
    review check_3198c03cb11b_52 e = .missing ↔ gap check_3198c03cb11b_52 e :=
  gap_iff check_3198c03cb11b_52 e
example : tests check_3198c03cb11b_52 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省质量促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd7bac984ed2
原文节选
第二十二条（节选）　县级以上地方人民政府质量促进议事协调机构、经济和信息化、住房城乡建设、农业农村、商务、文化和旅游、卫生健康、市场监督管理等部门应当建立健全品牌培育、创建、推广、激励等机制，
建立与健全事项
-/
def check_c52b15759124_22 : Rule := ⟨.both, "县级以上地方人民政府质量促进议事协调机构、经济和信息化、住房城乡建设、农业农村、商务、文化和旅游、卫生健康、市场监督管理等部门", "品牌培育、创建、推广、激励等机制"⟩
theorem rule_c52b15759124_22 (e : Evidence) :
    review check_c52b15759124_22 e = .missing ↔ gap check_c52b15759124_22 e :=
  gap_iff check_c52b15759124_22 e
example : tests check_c52b15759124_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省辐射污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d76cf4c4820
原文节选
第三十四条（节选）　地方各级人民政府及其有关部门组织编制国土空间规划和相关规划，应当将电力、通信、广播电视等可能产生电磁环境影响的设施、设备纳入规划布局内容，
纳入或列入事项
-/
def check_a693e8884dc3_34 : Rule := ⟨.includeIn "规划布局内容", "地方各级人民政府及其有关部门组织编制国土空间规划和相关规划，", "电力、通信、广播电视等可能产生电磁环境影响的设施、设备"⟩
theorem rule_a693e8884dc3_34 (e : Evidence) :
    review check_a693e8884dc3_34 e = .missing ↔ gap check_a693e8884dc3_34 e :=
  gap_iff check_a693e8884dc3_34 e
example : tests check_a693e8884dc3_34 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省通用航空条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c8b47b731a6
原文节选
第四十条（节选）　县级以上地方各级人民政府及其发展改革、财政、地方金融监管等有关部门（单位）应当建立健全投融资机制，
建立与健全事项
-/
def check_1cce285f864f_40 : Rule := ⟨.both, "县级以上地方各级人民政府及其发展改革、财政、地方金融监管等有关部门（单位）", "投融资机制"⟩
theorem rule_1cce285f864f_40 (e : Evidence) :
    review check_1cce285f864f_40 e = .missing ↔ gap check_1cce285f864f_40 e :=
  gap_iff check_1cce285f864f_40 e
example : tests check_1cce285f864f_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第三十一条（节选）　客货运输经营者应当建立卫星定位系统使用和管理制度，
建立或设立事项
-/
def check_64d4165d6897_31 : Rule := ⟨.establish, "客货运输经营者", "卫星定位系统使用和管理制度"⟩
theorem rule_64d4165d6897_31 (e : Evidence) :
    review check_64d4165d6897_31 e = .missing ↔ gap check_64d4165d6897_31 e :=
  gap_iff check_64d4165d6897_31 e
example : tests check_64d4165d6897_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第五十一条（节选）　公安机关与交通运输、旅游等部门应当建立营运车辆违法行为及驾驶员交通安全事故信息共享机制，
建立或设立事项
-/
def check_64d4165d6897_51 : Rule := ⟨.establish, "公安机关与交通运输、旅游等部门", "营运车辆违法行为及驾驶员交通安全事故信息共享机制"⟩
theorem rule_64d4165d6897_51 (e : Evidence) :
    review check_64d4165d6897_51 e = .missing ↔ gap check_64d4165d6897_51 e :=
  gap_iff check_64d4165d6897_51 e
example : tests check_64d4165d6897_51 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省道路运输条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820dfe7628a
原文节选
第五十六条（节选）　道路运输管理机构应当建立道路运输经营者的质量信誉和安全考核评价制度，
建立或设立事项
-/
def check_64d4165d6897_56 : Rule := ⟨.establish, "道路运输管理机构", "道路运输经营者的质量信誉和安全考核评价制度"⟩
theorem rule_64d4165d6897_56 (e : Evidence) :
    review check_64d4165d6897_56 e = .missing ↔ gap check_64d4165d6897_56 e :=
  gap_iff check_64d4165d6897_56 e
example : tests check_64d4165d6897_56 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省都江堰水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc5c30591ff8
原文节选
第二十九条（节选）　省人民政府水行政主管部门应当制定岷江上游及灌区边沿溪河径流的年度水量分配方案和调度计划，
制定文件
-/
def check_5cd03b01ac95_29 : Rule := ⟨.formulate, "省人民政府水行政主管部门", "岷江上游及灌区边沿溪河径流的年度水量分配方案和调度计划"⟩
theorem rule_5cd03b01ac95_29 (e : Evidence) :
    review check_5cd03b01ac95_29 e = .missing ↔ gap check_5cd03b01ac95_29 e :=
  gap_iff check_5cd03b01ac95_29 e
example : tests check_5cd03b01ac95_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第八条（节选）　酒类行业协会应当建立健全行业诚信自律管理机制，
建立与健全事项
-/
def check_c970b2b2d406_8 : Rule := ⟨.both, "酒类行业协会", "行业诚信自律管理机制"⟩
theorem rule_c970b2b2d406_8 (e : Evidence) :
    review check_c970b2b2d406_8 e = .missing ↔ gap check_c970b2b2d406_8 e :=
  gap_iff check_c970b2b2d406_8 e
example : tests check_c970b2b2d406_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第十一条（节选）　酒类生产者应当建立酒类食品安全检验制度，
建立或设立事项
-/
def check_c970b2b2d406_11 : Rule := ⟨.establish, "酒类生产者", "酒类食品安全检验制度"⟩
theorem rule_c970b2b2d406_11 (e : Evidence) :
    review check_c970b2b2d406_11 e = .missing ↔ gap check_c970b2b2d406_11 e :=
  gap_iff check_c970b2b2d406_11 e
example : tests check_c970b2b2d406_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省酒类管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822fae564ff
原文节选
第二十九条（节选）　食品安全监督管理部门应当建立酒类食品安全监督检查制度，
建立或设立事项
-/
def check_c970b2b2d406_29 : Rule := ⟨.establish, "食品安全监督管理部门", "酒类食品安全监督检查制度"⟩
theorem rule_c970b2b2d406_29 (e : Evidence) :
    review check_c970b2b2d406_29 e = .missing ↔ gap check_c970b2b2d406_29 e :=
  gap_iff check_c970b2b2d406_29 e
example : tests check_c970b2b2d406_29 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818181a938250181c840ae5658fb
原文节选
第三十条（节选）　县级以上地方人民政府及有关部门、铁路监督管理机构、铁路运输企业应当建立铁路沿线自然灾害风险防范协调机制，
建立或设立事项
-/
def check_48c372b2187b_30 : Rule := ⟨.establish, "县级以上地方人民政府及有关部门、铁路监督管理机构、铁路运输企业", "铁路沿线自然灾害风险防范协调机制"⟩
theorem rule_48c372b2187b_30 (e : Evidence) :
    review check_48c372b2187b_30 e = .missing ↔ gap check_48c372b2187b_30 e :=
  gap_iff check_48c372b2187b_30 e
example : tests check_48c372b2187b_30 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省长江水源涵养保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880061339e7
原文节选
第八条（节选）　盆周山区、川西南和沱江、涪江、嘉陵江流域的丘陵、山地，应当建立水源涵养林体系。
建立或设立事项
-/
def check_7a3dcbde77b3_8 : Rule := ⟨.establish, "盆周山区、川西南和沱江、涪江、嘉陵江流域的丘陵、山地，", "水源涵养林体系"⟩
theorem rule_7a3dcbde77b3_8 (e : Evidence) :
    review check_7a3dcbde77b3_8 e = .missing ↔ gap check_7a3dcbde77b3_8 e :=
  gap_iff check_7a3dcbde77b3_8 e
example : tests check_7a3dcbde77b3_8 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省长江防护林体系管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612822c8e364c6
原文节选
第七条（节选）　长江防护林体系建设应当制定总体规划。
制定文件
-/
def check_e5ac3e7d973e_7 : Rule := ⟨.formulate, "长江防护林体系建设", "总体规划"⟩
theorem rule_e5ac3e7d973e_7 (e : Evidence) :
    review check_e5ac3e7d973e_7 e = .missing ↔ gap check_e5ac3e7d973e_7 e :=
  gap_iff check_e5ac3e7d973e_7 e
example : tests check_e5ac3e7d973e_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省阆中古城保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b792dfea023e3
原文节选
第三十四条（节选）　在阆中古城核心保护区内组织进行影视摄制、举办大型群众性活动等，其组织者应当制订保护方案，
制定文件
-/
def check_0ee331bcb530_34 : Rule := ⟨.formulate, "在阆中古城核心保护区内组织进行影视摄制、举办大型群众性活动等，其组织者", "保护方案"⟩
theorem rule_0ee331bcb530_34 (e : Evidence) :
    review check_0ee331bcb530_34 e = .missing ↔ gap check_0ee331bcb530_34 e :=
  gap_iff check_0ee331bcb530_34 e
example : tests check_0ee331bcb530_34 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612885f0ed3da3
原文节选
第四十一条（节选）　涉及核工程、高速铁路、地铁、供电、供气、储油等重要工程设施，应当建立地震紧急安全自动处置系统。
建立或设立事项
-/
def check_e6dde9287e30_41 : Rule := ⟨.establish, "涉及核工程、高速铁路、地铁、供电、供气、储油等重要工程设施，", "地震紧急安全自动处置系统"⟩
theorem rule_e6dde9287e30_41 (e : Evidence) :
    review check_e6dde9287e30_41 e = .missing ↔ gap check_e6dde9287e30_41 e :=
  gap_iff check_e6dde9287e30_41 e
example : tests check_e6dde9287e30_41 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省饮用水水源保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a03d7604393e40
原文节选
第四条（节选）　县级以上地方人民政府负责本行政区域内的饮用水水源的保护和管理工作，应当将饮用水水源保护纳入当地国民经济和社会发展规划、国土空间规划和水资源综合规划，
纳入或列入事项
-/
def check_9a7ad601dfb4_4 : Rule := ⟨.includeIn "当地国民经济和社会发展规划、国土空间规划和水资源综合规划", "县级以上地方人民政府负责本行政区域内的饮用水水源的保护和管理工作，", "饮用水水源保护"⟩
theorem rule_9a7ad601dfb4_4 (e : Evidence) :
    review check_9a7ad601dfb4_4 e = .missing ↔ gap check_9a7ad601dfb4_4 e :=
  gap_iff check_9a7ad601dfb4_4 e
example : tests check_9a7ad601dfb4_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《四川省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a04370141bf
原文节选
第十六条（节选）　高速公路管理机构、公安机关交通管理部门和高速公路经营者应当建立相关系统、设施和数据的共建共享共用机制。
建立或设立事项
-/
def check_e5669cdbddaf_16 : Rule := ⟨.establish, "高速公路管理机构、公安机关交通管理部门和高速公路经营者", "相关系统、设施和数据的共建共享共用机制"⟩
theorem rule_e5669cdbddaf_16 (e : Evidence) :
    review check_e5669cdbddaf_16 e = .missing ↔ gap check_e5669cdbddaf_16 e :=
  gap_iff check_e5669cdbddaf_16 e
example : tests check_e5669cdbddaf_16 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第十三条（节选）　三江新区管委会应当完善规划管理和决策机制，
健全或完善事项
-/
def check_0f9fd624a703_13 : Rule := ⟨.improve, "三江新区管委会", "规划管理和决策机制"⟩
theorem rule_0f9fd624a703_13 (e : Evidence) :
    review check_0f9fd624a703_13 e = .missing ↔ gap check_0f9fd624a703_13 e :=
  gap_iff check_0f9fd624a703_13 e
example : tests check_0f9fd624a703_13 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第二十一条（节选）　三江新区应当健全区域协同创新机制，
健全或完善事项
-/
def check_0f9fd624a703_21 : Rule := ⟨.improve, "三江新区", "区域协同创新机制"⟩
theorem rule_0f9fd624a703_21 (e : Evidence) :
    review check_0f9fd624a703_21 e = .missing ↔ gap check_0f9fd624a703_21 e :=
  gap_iff check_0f9fd624a703_21 e
example : tests check_0f9fd624a703_21 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第四十条（节选）　三江新区应当建立健全公平竞争审查机制，
建立与健全事项
-/
def check_0f9fd624a703_40 : Rule := ⟨.both, "三江新区", "公平竞争审查机制"⟩
theorem rule_0f9fd624a703_40 (e : Evidence) :
    review check_0f9fd624a703_40 e = .missing ↔ gap check_0f9fd624a703_40 e :=
  gap_iff check_0f9fd624a703_40 e
example : tests check_0f9fd624a703_40 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第四十一条（节选）　三江新区应当完善公共文化体育服务体系，
健全或完善事项
-/
def check_0f9fd624a703_41 : Rule := ⟨.improve, "三江新区", "公共文化体育服务体系"⟩
theorem rule_0f9fd624a703_41 (e : Evidence) :
    review check_0f9fd624a703_41 e = .missing ↔ gap check_0f9fd624a703_41 e :=
  gap_iff check_0f9fd624a703_41 e
example : tests check_0f9fd624a703_41 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《宜宾三江新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a03d7d3c6f488c
原文节选
第四十二条（节选）　三江新区应当健全调解、仲裁、诉讼等矛盾纠纷多元化解机制，
健全或完善事项
-/
def check_0f9fd624a703_42 : Rule := ⟨.improve, "三江新区", "调解、仲裁、诉讼等矛盾纠纷多元化解机制"⟩
theorem rule_0f9fd624a703_42 (e : Evidence) :
    review check_0f9fd624a703_42 e = .missing ↔ gap check_0f9fd624a703_42 e :=
  gap_iff check_0f9fd624a703_42 e
example : tests check_0f9fd624a703_42 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《成都东部新区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a03d7d231d748b
原文节选
第十一条（节选）　东部新区管委会应当健全综合行政执法体制机制，
健全或完善事项
-/
def check_422eb1c415b2_11 : Rule := ⟨.improve, "东部新区管委会", "综合行政执法体制机制"⟩
theorem rule_422eb1c415b2_11 (e : Evidence) :
    review check_422eb1c415b2_11 e = .missing ↔ gap check_422eb1c415b2_11 e :=
  gap_iff check_422eb1c415b2_11 e
example : tests check_422eb1c415b2_11 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
