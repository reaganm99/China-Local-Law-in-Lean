import LocalLaw.DistrictRemit

/- 仅核对节选中列出的主体、角色和事项。明列地域时另查地域。
管辖、层级、简称和适用前提由外部核实，不由分工推断其他机关的权限。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DistrictRemit

/- 《山东省人民代表大会常务委员会组成人员守则》
https://flk.npc.gov.cn/detail?id=ff808181907350630190c3bfc453311f
原文节选
第二十条（节选）　常务委员会有关工作机构承担常务委员会组成人员履行职责档案的具体工作。
分工和事项分别核对
-/
def check_5938445851bf_20 : Rule :=
  ⟨"常务委员会有关工作机构", "", .undertake, none, "常务委员会组成人员履行职责档案的具体工作"⟩
theorem rule_5938445851bf_20 (e : Evidence) :
    review check_5938445851bf_20 e = .matched ↔ confirmed check_5938445851bf_20 e :=
  matched_iff check_5938445851bf_20 e
example : tests check_5938445851bf_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第五条（节选）　县级以上体育行政部门主管本行政区域内的体育工作，
分工和明示地域核对
-/
def check_3c17d88d1e05_5 : Rule :=
  ⟨"县级以上体育行政部门", "", .inCharge, (some "本行政区域内的"), "体育工作"⟩
theorem rule_3c17d88d1e05_5 (e : Evidence) :
    review check_3c17d88d1e05_5 e = .matched ↔ confirmed check_3c17d88d1e05_5 e :=
  matched_iff check_3c17d88d1e05_5 e
example : tests check_3c17d88d1e05_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山东省体育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288556233d3b
原文节选
第九条（节选）　各级人民政府负责推行国家全民健身计划及本省实施方案，
分工和事项分别核对
-/
def check_3c17d88d1e05_9 : Rule :=
  ⟨"各级人民政府", "", .responsible, none, "推行国家全民健身计划及本省实施方案"⟩
theorem rule_3c17d88d1e05_9 (e : Evidence) :
    review check_3c17d88d1e05_9 e = .matched ↔ confirmed check_3c17d88d1e05_9 e :=
  matched_iff check_3c17d88d1e05_9 e
example : tests check_3c17d88d1e05_9 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山东省信息化促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebbdfe2e42d15
原文节选
第七条（节选）　省通信管理机构负责编制全省通信网建设规划，
分工和事项分别核对
-/
def check_e32593167a61_7 : Rule :=
  ⟨"省通信管理机构", "", .responsible, none, "编制全省通信网建设规划"⟩
theorem rule_e32593167a61_7 (e : Evidence) :
    review check_e32593167a61_7 e = .matched ↔ confirmed check_e32593167a61_7 e :=
  matched_iff check_e32593167a61_7 e
example : tests check_e32593167a61_7 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山东省农业技术推广条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c5b9810687
原文节选
第六条（节选）　省农业行政主管部门主管全省的农业技术推广工作。
分工和明示地域核对
-/
def check_207bebde888f_6 : Rule :=
  ⟨"省农业行政主管部门", "", .inCharge, (some "全省的"), "农业技术推广工作"⟩
theorem rule_207bebde888f_6 (e : Evidence) :
    review check_207bebde888f_6 e = .matched ↔ confirmed check_207bebde888f_6 e :=
  matched_iff check_207bebde888f_6 e
example : tests check_207bebde888f_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山东省反食品浪费规定》
https://flk.npc.gov.cn/detail?id=ff80818182b5a6d30182c348da06118b
原文节选
第五条（节选）　精神文明建设部门负责组织开展厉行节约、反对浪费的文明风尚行动和文明志愿服务活动，
分工和事项分别核对
-/
def check_8eb69f845e54_5 : Rule :=
  ⟨"精神文明建设部门", "", .responsible, none, "组织开展厉行节约、反对浪费的文明风尚行动和文明志愿服务活动"⟩
theorem rule_8eb69f845e54_5 (e : Evidence) :
    review check_8eb69f845e54_5 e = .matched ↔ confirmed check_8eb69f845e54_5 e :=
  matched_iff check_8eb69f845e54_5 e
example : tests check_8eb69f845e54_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山东省地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dc10fa1adc
原文节选
第五条（节选）　县级以上人民政府史志工作机构主管本行政区域内的地方史志工作，
分工和明示地域核对
-/
def check_c0ce3d3cc229_5 : Rule :=
  ⟨"县级以上人民政府史志工作机构", "", .inCharge, (some "本行政区域内的"), "地方史志工作"⟩
theorem rule_c0ce3d3cc229_5 (e : Evidence) :
    review check_c0ce3d3cc229_5 e = .matched ↔ confirmed check_c0ce3d3cc229_5 e :=
  matched_iff check_c0ce3d3cc229_5 e
example : tests check_c0ce3d3cc229_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山东省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb0189f739191227b7
原文节选
第十六条（节选）　省人民代表大会常务委员会工作机构负责编制地方立法规划和拟订年度立法计划，
分工和事项分别核对
-/
def check_0a3ad8d73c99_16 : Rule :=
  ⟨"省人民代表大会常务委员会工作机构", "", .responsible, none, "编制地方立法规划和拟订年度立法计划"⟩
theorem rule_0a3ad8d73c99_16 (e : Evidence) :
    review check_0a3ad8d73c99_16 e = .matched ↔ confirmed check_0a3ad8d73c99_16 e :=
  matched_iff check_0a3ad8d73c99_16 e
example : tests check_0a3ad8d73c99_16 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山东省多元化解纠纷促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d128b610cf
原文节选
第十二条（节选）　县级以上人民政府法制工作机构负责本级人民政府行政调解、行政裁决的综合协调和指导工作，
分工和事项分别核对
-/
def check_9c7edd3960be_12 : Rule :=
  ⟨"县级以上人民政府法制工作机构", "", .responsible, none, "本级人民政府行政调解、行政裁决的综合协调和指导工作"⟩
theorem rule_9c7edd3960be_12 (e : Evidence) :
    review check_9c7edd3960be_12 e = .matched ↔ confirmed check_9c7edd3960be_12 e :=
  matched_iff check_9c7edd3960be_12 e
example : tests check_9c7edd3960be_12 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山东省实施《中华人民共和国产品质量法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612886e6533e67
原文节选
第四条（节选）　省质量技术监督部门主管全省的产品质量监督工作。
分工和明示地域核对
-/
def check_cc2341f87d88_4 : Rule :=
  ⟨"省质量技术监督部门", "", .inCharge, (some "全省的"), "产品质量监督工作"⟩
theorem rule_cc2341f87d88_4 (e : Evidence) :
    review check_cc2341f87d88_4 e = .matched ↔ confirmed check_cc2341f87d88_4 e :=
  matched_iff check_cc2341f87d88_4 e
example : tests check_cc2341f87d88_4 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第五条（节选）　县级以上基层群众自治指导监督部门负责指导和监督城市基层群众自治工作。
分工和事项分别核对
-/
def check_4af06e34dada_5 : Rule :=
  ⟨"县级以上基层群众自治指导监督部门", "", .responsible, none, "指导和监督城市基层群众自治工作"⟩
theorem rule_4af06e34dada_5 (e : Evidence) :
    review check_4af06e34dada_5 e = .matched ↔ confirmed check_4af06e34dada_5 e :=
  matched_iff check_4af06e34dada_5 e
example : tests check_4af06e34dada_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第六条（节选）　居民委员会协助县（市、区）人民政府和街道办事处、乡镇人民政府开展工作。
分工和事项分别核对
-/
def check_4af06e34dada_6 : Rule :=
  ⟨"居民委员会", "", .assist, none, "县（市、区）人民政府和街道办事处、乡镇人民政府开展工作"⟩
theorem rule_4af06e34dada_6 (e : Evidence) :
    review check_4af06e34dada_6 e = .matched ↔ confirmed check_4af06e34dada_6 e :=
  matched_iff check_4af06e34dada_6 e
example : tests check_4af06e34dada_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .matched, .otherRole, .otherRole] := by rfl

/- 《山东省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019db937733e69ec
原文节选
第三十八条（节选）　各级人民政府组织实施居民委员会选举工作所需经费，
分工和事项分别核对
-/
def check_4af06e34dada_38 : Rule :=
  ⟨"各级人民政府", "", .organize, none, "实施居民委员会选举工作所需经费"⟩
theorem rule_4af06e34dada_38 (e : Evidence) :
    review check_4af06e34dada_38 e = .matched ↔ confirmed check_4af06e34dada_38 e :=
  matched_iff check_4af06e34dada_38 e
example : tests check_4af06e34dada_38 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .matched, .otherRole] := by rfl

/- 《山东省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db93ceb357e2c
原文节选
第五条（节选）　县级以上基层群众自治指导监督部门负责指导和监督农村基层群众自治工作。
分工和事项分别核对
-/
def check_6b19ac689f38_5 : Rule :=
  ⟨"县级以上基层群众自治指导监督部门", "", .responsible, none, "指导和监督农村基层群众自治工作"⟩
theorem rule_6b19ac689f38_5 (e : Evidence) :
    review check_6b19ac689f38_5 e = .matched ↔ confirmed check_6b19ac689f38_5 e :=
  matched_iff check_6b19ac689f38_5 e
example : tests check_6b19ac689f38_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山东省慈善条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801788b6620f73f82
原文节选
第六条（节选）　县级以上人民政府民政部门主管本行政区域内的慈善工作，
分工和明示地域核对
-/
def check_5f75e283cdf8_6 : Rule :=
  ⟨"县级以上人民政府民政部门", "", .inCharge, (some "本行政区域内的"), "慈善工作"⟩
theorem rule_5f75e283cdf8_6 (e : Evidence) :
    review check_5f75e283cdf8_6 e = .matched ↔ confirmed check_5f75e283cdf8_6 e :=
  matched_iff check_5f75e283cdf8_6 e
example : tests check_5f75e283cdf8_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山东省文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fdf98b133c3
原文节选
第五条（节选）　各级人民政府负责本行政区域内的文物保护工作，
分工和明示地域核对
-/
def check_bf4fbe9dcf81_5 : Rule :=
  ⟨"各级人民政府", "", .responsible, (some "本行政区域内的"), "文物保护工作"⟩
theorem rule_bf4fbe9dcf81_5 (e : Evidence) :
    review check_bf4fbe9dcf81_5 e = .matched ↔ confirmed check_bf4fbe9dcf81_5 e :=
  matched_iff check_bf4fbe9dcf81_5 e
example : tests check_bf4fbe9dcf81_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山东省民族工作条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d50645d3981
原文节选
第六条（节选）　县级以上民族事务部门负责本行政区域内的民族工作，
分工和明示地域核对
-/
def check_a9a5c0a9a0a5_6 : Rule :=
  ⟨"县级以上民族事务部门", "", .responsible, (some "本行政区域内的"), "民族工作"⟩
theorem rule_a9a5c0a9a0a5_6 (e : Evidence) :
    review check_a9a5c0a9a0a5_6 e = .matched ↔ confirmed check_a9a5c0a9a0a5_6 e :=
  matched_iff check_a9a5c0a9a0a5_6 e
example : tests check_a9a5c0a9a0a5_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山东省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0e3e63aa2fe9
原文节选
第六条（节选）　社区居民委员会负责指导、监督业主大会、业主委员会依法开展业主自治管理，
分工和事项分别核对
-/
def check_4a45af942e52_6 : Rule :=
  ⟨"社区居民委员会", "", .responsible, none, "指导、监督业主大会、业主委员会依法开展业主自治管理"⟩
theorem rule_4a45af942e52_6 (e : Evidence) :
    review check_4a45af942e52_6 e = .matched ↔ confirmed check_4a45af942e52_6 e :=
  matched_iff check_4a45af942e52_6 e
example : tests check_4a45af942e52_6 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .matched, .otherRole, .otherRole, .otherRole, .otherRole] := by rfl

/- 《山东省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01819387fb181db3
原文节选
第二十条（节选）　红十字会基层组织主要承担发展会员和志愿者、宣传红十字运动基本知识、开展人道救助、举办应急救护培训、普及群众性健康知识等职责。
分工和事项分别核对
-/
def check_4a2b9f1a077d_20 : Rule :=
  ⟨"红十字会基层组织", "主要", .undertake, none, "发展会员和志愿者、宣传红十字运动基本知识、开展人道救助、举办应急救护培训、普及群众性健康知识等职责"⟩
theorem rule_4a2b9f1a077d_20 (e : Evidence) :
    review check_4a2b9f1a077d_20 e = .matched ↔ confirmed check_4a2b9f1a077d_20 e :=
  matched_iff check_4a2b9f1a077d_20 e
example : tests check_4a2b9f1a077d_20 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .matched, .matched, .pending, .otherRole, .otherRole, .otherRole, .otherRole, .matched] := by rfl

/- 《山东省高新技术发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d982c1186a
原文节选
第五条（节选）　县级以上人民政府科学技术行政部门主管本行政区域内的高新技术发展工作，
分工和明示地域核对
-/
def check_320154dd1bad_5 : Rule :=
  ⟨"县级以上人民政府科学技术行政部门", "", .inCharge, (some "本行政区域内的"), "高新技术发展工作"⟩
theorem rule_320154dd1bad_5 (e : Evidence) :
    review check_320154dd1bad_5 e = .matched ↔ confirmed check_320154dd1bad_5 e :=
  matched_iff check_320154dd1bad_5 e
example : tests check_320154dd1bad_5 =
    [.matched, .outside, .pending, .otherOffice, .pending, .otherTask, .pending,
     .outsideArea, .pending, .pending, .otherRole, .matched, .otherRole, .otherRole, .otherRole] := by rfl

end LocalLaw.Supplement
