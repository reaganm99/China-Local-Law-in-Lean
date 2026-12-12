import LocalLaw.Measures

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第二十九条（节选）　宗教团体、宗教活动场所应当将铸牢中华民族共同体意识、维护祖国统一、加强民族团结、反对分裂、保护生态环境列入学习培训计划，
纳入或列入事项
-/
def check_6de1e1ec983d_29 : Rule := ⟨.includeIn "学习培训计划", "宗教团体、宗教活动场所", "铸牢中华民族共同体意识、维护祖国统一、加强民族团结、反对分裂、保护生态环境"⟩
theorem rule_6de1e1ec983d_29 (e : Evidence) :
    review check_6de1e1ec983d_29 e = .missing ↔ gap check_6de1e1ec983d_29 e :=
  gap_iff check_6de1e1ec983d_29 e
example : tests check_6de1e1ec983d_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a32bc7610f6
原文节选
第三十五条（节选）　自治区人民政府及有关县级以上人民政府应当制定边境地区发展总体规划和边境地区乡（镇）、村（居）建设规划，
制定文件
-/
def check_6de1e1ec983d_35 : Rule := ⟨.formulate, "自治区人民政府及有关县级以上人民政府", "边境地区发展总体规划和边境地区乡（镇）、村（居）建设规划"⟩
theorem rule_6de1e1ec983d_35 (e : Evidence) :
    review check_6de1e1ec983d_35 e = .missing ↔ gap check_6de1e1ec983d_35 e :=
  gap_iff check_6de1e1ec983d_35 e
example : tests check_6de1e1ec983d_35 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c6ba01900a75302d68dd
原文节选
第三十一条（节选）　人力资源服务机构举办现场招聘会，应当制定组织实施办法、应急预案和安全保卫工作方案，
制定文件
-/
def check_be873c80843f_31 : Rule := ⟨.formulate, "人力资源服务机构举办现场招聘会，", "组织实施办法、应急预案和安全保卫工作方案"⟩
theorem rule_be873c80843f_31 (e : Evidence) :
    review check_be873c80843f_31 e = .missing ↔ gap check_be873c80843f_31 e :=
  gap_iff check_be873c80843f_31 e
example : tests check_be873c80843f_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区冰川保护条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a501914981a0e210a9
原文节选
第二十二条（节选）　冰川所在地人民政府应当完善生态管护岗位选聘机制，
健全或完善事项
-/
def check_3f3efb4dc3c9_22 : Rule := ⟨.improve, "冰川所在地人民政府", "生态管护岗位选聘机制"⟩
theorem rule_3f3efb4dc3c9_22 (e : Evidence) :
    review check_3f3efb4dc3c9_22 e = .missing ↔ gap check_3f3efb4dc3c9_22 e :=
  gap_iff check_3f3efb4dc3c9_22 e
example : tests check_3f3efb4dc3c9_22 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《西藏自治区固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f16a0239d15e1
原文节选
第八条（节选）　自治区、设区的市（地区）人民政府（行署）应当编制固体废物污染环境防治规划，
编制文件
-/
def check_8ec04bb8721f_8 : Rule := ⟨.compile, "自治区、设区的市（地区）人民政府（行署）", "固体废物污染环境防治规划"⟩
theorem rule_8ec04bb8721f_8 (e : Evidence) :
    review check_8ec04bb8721f_8 e = .missing ↔ gap check_8ec04bb8721f_8 e :=
  gap_iff check_8ec04bb8721f_8 e
example : tests check_8ec04bb8721f_8 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第十一条（节选）　建设国家生态文明高地，应当建立健全以生态系统良性循环和环境风险有效防控为重点的生态安全体系，
建立与健全事项
-/
def check_a6481f2fc140_11 : Rule := ⟨.both, "建设国家生态文明高地，", "以生态系统良性循环和环境风险有效防控为重点的生态安全体系"⟩
theorem rule_a6481f2fc140_11 (e : Evidence) :
    review check_a6481f2fc140_11 e = .missing ↔ gap check_a6481f2fc140_11 e :=
  gap_iff check_a6481f2fc140_11 e
example : tests check_a6481f2fc140_11 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第三十二条（节选）　建设国家生态文明高地，应当建立健全以生态价值观念为准则的生态文化体系，
建立与健全事项
-/
def check_a6481f2fc140_32 : Rule := ⟨.both, "建设国家生态文明高地，", "以生态价值观念为准则的生态文化体系"⟩
theorem rule_a6481f2fc140_32 (e : Evidence) :
    review check_a6481f2fc140_32 e = .missing ↔ gap check_a6481f2fc140_32 e :=
  gap_iff check_a6481f2fc140_32 e
example : tests check_a6481f2fc140_32 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第五十三条（节选）　建设国家生态文明高地，应当建立健全以保护和改善环境质量为核心的目标责任体系，
建立与健全事项
-/
def check_a6481f2fc140_53 : Rule := ⟨.both, "建设国家生态文明高地，", "以保护和改善环境质量为核心的目标责任体系"⟩
theorem rule_a6481f2fc140_53 (e : Evidence) :
    review check_a6481f2fc140_53 e = .missing ↔ gap check_a6481f2fc140_53 e :=
  gap_iff check_a6481f2fc140_53 e
example : tests check_a6481f2fc140_53 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区国家生态文明高地建设条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776b33f52e133e
原文节选
第六十二条（节选）　人民法院应当完善生态环境审判机制，
健全或完善事项
-/
def check_a6481f2fc140_62 : Rule := ⟨.improve, "人民法院", "生态环境审判机制"⟩
theorem rule_a6481f2fc140_62 (e : Evidence) :
    review check_a6481f2fc140_62 e = .missing ↔ gap check_a6481f2fc140_62 e :=
  gap_iff check_a6481f2fc140_62 e
example : tests check_a6481f2fc140_62 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《西藏自治区城乡社区治理促进条例》
https://flk.npc.gov.cn/detail?id=ff808181923a4d0c01926f3f00d033c4
原文节选
第三十三条（节选）　各级人民政府及卫生健康、民政、教育、司法行政等部门应当建立健全社会心理服务体系和危机干预机制，
建立与健全事项
-/
def check_c4abc0ad9c84_33 : Rule := ⟨.both, "各级人民政府及卫生健康、民政、教育、司法行政等部门", "社会心理服务体系和危机干预机制"⟩
theorem rule_c4abc0ad9c84_33 (e : Evidence) :
    review check_c4abc0ad9c84_33 e = .missing ↔ gap check_c4abc0ad9c84_33 e :=
  gap_iff check_c4abc0ad9c84_33 e
example : tests check_c4abc0ad9c84_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第五条（节选）　自治区人民政府应当制定考核办法，
制定文件
-/
def check_1c5e40ec8ca9_5 : Rule := ⟨.formulate, "自治区人民政府", "考核办法"⟩
theorem rule_1c5e40ec8ca9_5 (e : Evidence) :
    review check_1c5e40ec8ca9_5 e = .missing ↔ gap check_1c5e40ec8ca9_5 e :=
  gap_iff check_1c5e40ec8ca9_5 e
example : tests check_1c5e40ec8ca9_5 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139bb762923b3
原文节选
第十八条（节选）　设区的市级以上人民政府以及可能发生重污染天气的县级人民政府，应当制定重污染天气应对预案，
制定文件
-/
def check_1c5e40ec8ca9_18 : Rule := ⟨.formulate, "设区的市级以上人民政府以及可能发生重污染天气的县级人民政府，", "重污染天气应对预案"⟩
theorem rule_1c5e40ec8ca9_18 (e : Evidence) :
    review check_1c5e40ec8ca9_18 e = .missing ↔ gap check_1c5e40ec8ca9_18 e :=
  gap_iff check_1c5e40ec8ca9_18 e
example : tests check_1c5e40ec8ca9_18 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第十二条（节选）　自治区教育、人力资源社会保障等有关部门应当将安全生产知识纳入学校教育教学计划，
纳入或列入事项
-/
def check_c565314c7ae0_12 : Rule := ⟨.includeIn "学校教育教学计划", "自治区教育、人力资源社会保障等有关部门", "安全生产知识"⟩
theorem rule_c565314c7ae0_12 (e : Evidence) :
    review check_c565314c7ae0_12 e = .missing ↔ gap check_c565314c7ae0_12 e :=
  gap_iff check_c565314c7ae0_12 e
example : tests check_c565314c7ae0_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a5019149bd4d3a121b
原文节选
第二十九条（节选）　井下开采的矿山应当建立健全出入矿井人员的登记核查制度，
建立与健全事项
-/
def check_c565314c7ae0_29 : Rule := ⟨.both, "井下开采的矿山", "出入矿井人员的登记核查制度"⟩
theorem rule_c565314c7ae0_29 (e : Evidence) :
    review check_c565314c7ae0_29 e = .missing ↔ gap check_c565314c7ae0_29 e :=
  gap_iff check_c565314c7ae0_29 e
example : tests check_c565314c7ae0_29 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca34fe4355989
原文节选
第二十七条（节选）　宗教活动场所应当建立健全安全管理制度，
建立与健全事项
-/
def check_72b689561d53_27 : Rule := ⟨.both, "宗教活动场所", "安全管理制度"⟩
theorem rule_72b689561d53_27 (e : Evidence) :
    review check_72b689561d53_27 e = .missing ↔ gap check_72b689561d53_27 e :=
  gap_iff check_72b689561d53_27 e
example : tests check_72b689561d53_27 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fbcb103cbb
原文节选
第四十四条（节选）　县级以上人民政府应当建立义务教育学校校舍维修改造长效机制，
建立或设立事项
-/
def check_b7c3d480147a_44 : Rule := ⟨.establish, "县级以上人民政府", "义务教育学校校舍维修改造长效机制"⟩
theorem rule_b7c3d480147a_44 (e : Evidence) :
    review check_b7c3d480147a_44 e = .missing ↔ gap check_b7c3d480147a_44 e :=
  gap_iff check_b7c3d480147a_44 e
example : tests check_b7c3d480147a_44 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167aba35b6220d4
原文节选
第十九条（节选）　利用财政资金设立的研究开发机构、高等院校应当建立符合科技成果转化工作特点的职称评定、岗位管理和考核评价制度，
建立或设立事项
-/
def check_62a7c8aac3fc_19 : Rule := ⟨.establish, "利用财政资金设立的研究开发机构、高等院校", "符合科技成果转化工作特点的职称评定、岗位管理和考核评价制度"⟩
theorem rule_62a7c8aac3fc_19 (e : Evidence) :
    review check_62a7c8aac3fc_19 e = .missing ↔ gap check_62a7c8aac3fc_19 e :=
  gap_iff check_62a7c8aac3fc_19 e
example : tests check_62a7c8aac3fc_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e555cf075b8
原文节选
第十三条（节选）　农牧民专业合作社应当建立社务公开制度，
建立或设立事项
-/
def check_d65b11640eb8_13 : Rule := ⟨.establish, "农牧民专业合作社", "社务公开制度"⟩
theorem rule_d65b11640eb8_13 (e : Evidence) :
    review check_d65b11640eb8_13 e = .missing ↔ gap check_d65b11640eb8_13 e :=
  gap_iff check_d65b11640eb8_13 e
example : tests check_d65b11640eb8_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国各级人民代表大会常务委员会监督法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019ca333184e53af
原文节选
第七条（节选）　人大常委会开展监督工作应当制定年度监督工作计划，
制定文件
-/
def check_f88e84215aea_7 : Rule := ⟨.formulate, "人大常委会开展监督工作", "年度监督工作计划"⟩
theorem rule_f88e84215aea_7 (e : Evidence) :
    review check_f88e84215aea_7 e = .missing ↔ gap check_f88e84215aea_7 e :=
  gap_iff check_f88e84215aea_7 e
example : tests check_f88e84215aea_7 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb6a55027
原文节选
第六条（节选）　各级人民政府领导本行政区域内的国防教育工作，并应当将国防教育纳入国民经济和社会发展规划。
纳入或列入事项
-/
def check_0d8d622ac03a_6 : Rule := ⟨.includeIn "国民经济和社会发展规划", "各级人民政府领导本行政区域内的国防教育工作，并", "国防教育"⟩
theorem rule_0d8d622ac03a_6 (e : Evidence) :
    review check_0d8d622ac03a_6 e = .missing ↔ gap check_0d8d622ac03a_6 e :=
  gap_iff check_0d8d622ac03a_6 e
example : tests check_0d8d622ac03a_6 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280fb6a55027
原文节选
第十二条（节选）　教育部门应当把国防教育列入教育工作计划，
纳入或列入事项
-/
def check_0d8d622ac03a_12 : Rule := ⟨.includeIn "教育工作计划", "教育部门", "国防教育"⟩
theorem rule_0d8d622ac03a_12 (e : Evidence) :
    review check_0d8d622ac03a_12 e = .missing ↔ gap check_0d8d622ac03a_12 e :=
  gap_iff check_0d8d622ac03a_12 e
example : tests check_0d8d622ac03a_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c80c03893104b
原文节选
第三十一条（节选）　各级工会组织应当建立离退休职工关心关爱机制，
建立或设立事项
-/
def check_6b3e1c481ee2_31 : Rule := ⟨.establish, "各级工会组织", "离退休职工关心关爱机制"⟩
theorem rule_6b3e1c481ee2_31 (e : Evidence) :
    review check_6b3e1c481ee2_31 e = .missing ↔ gap check_6b3e1c481ee2_31 e :=
  gap_iff check_6b3e1c481ee2_31 e
example : tests check_6b3e1c481ee2_31 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第二十二条（节选）　学校、幼儿园应当建立健全卫生保健制度，
建立与健全事项
-/
def check_4bf38e4a815f_22 : Rule := ⟨.both, "学校、幼儿园", "卫生保健制度"⟩
theorem rule_4bf38e4a815f_22 (e : Evidence) :
    review check_4bf38e4a815f_22 e = .missing ↔ gap check_4bf38e4a815f_22 e :=
  gap_iff check_4bf38e4a815f_22 e
example : tests check_4bf38e4a815f_22 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第二十四条（节选）　学校应当建立留守学生、困境学生档案，
建立或设立事项
-/
def check_4bf38e4a815f_24 : Rule := ⟨.establish, "学校", "留守学生、困境学生档案"⟩
theorem rule_4bf38e4a815f_24 (e : Evidence) :
    review check_4bf38e4a815f_24 e = .missing ↔ gap check_4bf38e4a815f_24 e :=
  gap_iff check_4bf38e4a815f_24 e
example : tests check_4bf38e4a815f_24 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc999e5865d59
原文节选
第六十条（节选）　公安机关、人民检察院、人民法院和司法行政部门应当健全工作联动机制，
健全或完善事项
-/
def check_4bf38e4a815f_60 : Rule := ⟨.improve, "公安机关、人民检察院、人民法院和司法行政部门", "工作联动机制"⟩
theorem rule_4bf38e4a815f_60 (e : Evidence) :
    review check_4bf38e4a815f_60 e = .missing ↔ gap check_4bf38e4a815f_60 e :=
  gap_iff check_4bf38e4a815f_60 e
example : tests check_4bf38e4a815f_60 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019752e65b9a44d8
原文节选
第五十五条（节选）　县级以上人民政府有关部门应当将配套建设无障碍设施的内容列入建设项目审查范围；
纳入或列入事项
-/
def check_1dfd55235607_55 : Rule := ⟨.includeIn "建设项目审查范围", "县级以上人民政府有关部门", "配套建设无障碍设施的内容"⟩
theorem rule_1dfd55235607_55 (e : Evidence) :
    review check_1dfd55235607_55 e = .missing ↔ gap check_1dfd55235607_55 e :=
  gap_iff check_1dfd55235607_55 e
example : tests check_1dfd55235607_55 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a139c0599c2408
原文节选
第二十七条（节选）　新建、改建、扩建建设项目应当制定节水措施方案，
制定文件
-/
def check_2a384ddce6c1_27 : Rule := ⟨.formulate, "新建、改建、扩建建设项目", "节水措施方案"⟩
theorem rule_2a384ddce6c1_27 (e : Evidence) :
    review check_2a384ddce6c1_27 e = .missing ↔ gap check_2a384ddce6c1_27 e :=
  gap_iff check_2a384ddce6c1_27 e
example : tests check_2a384ddce6c1_27 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第四条（节选）　各级人民政府领导科普工作，应当将科普工作纳入国民经济和社会发展计划，
纳入或列入事项
-/
def check_e2d48b415f45_4 : Rule := ⟨.includeIn "国民经济和社会发展计划", "各级人民政府领导科普工作，", "科普工作"⟩
theorem rule_e2d48b415f45_4 (e : Evidence) :
    review check_e2d48b415f45_4 e = .missing ↔ gap check_e2d48b415f45_4 e :=
  gap_iff check_e2d48b415f45_4 e
example : tests check_e2d48b415f45_4 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第九条（节选）　自治区人民政府、拉萨市和有条件的地区行政公署、县级人民政府应当将科普场馆（站）、设施建设纳入城乡建设规划和基本建设计划；
纳入或列入事项
-/
def check_e2d48b415f45_9 : Rule := ⟨.includeIn "城乡建设规划和基本建设计划", "自治区人民政府、拉萨市和有条件的地区行政公署、县级人民政府", "科普场馆（站）、设施建设"⟩
theorem rule_e2d48b415f45_9 (e : Evidence) :
    review check_e2d48b415f45_9 e = .missing ↔ gap check_e2d48b415f45_9 e :=
  gap_iff check_e2d48b415f45_9 e
example : tests check_e2d48b415f45_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国科学技术普及法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab7dc29b1838
原文节选
第十四条（节选）　各级各类学校及其他教育机构应当把科普列入教育内容；
纳入或列入事项
-/
def check_e2d48b415f45_14 : Rule := ⟨.includeIn "教育内容", "各级各类学校及其他教育机构", "科普"⟩
theorem rule_e2d48b415f45_14 (e : Evidence) :
    review check_e2d48b415f45_14 e = .missing ↔ gap check_e2d48b415f45_14 e :=
  gap_iff check_e2d48b415f45_14 e
example : tests check_e2d48b415f45_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第十一条（节选）　红十字会应当建立红十字应急救援体系和人道救助机制，
建立或设立事项
-/
def check_6a78d5be8e88_11 : Rule := ⟨.establish, "红十字会", "红十字应急救援体系和人道救助机制"⟩
theorem rule_6a78d5be8e88_11 (e : Evidence) :
    review check_6a78d5be8e88_11 e = .missing ↔ gap check_6a78d5be8e88_11 e :=
  gap_iff check_6a78d5be8e88_11 e
example : tests check_6a78d5be8e88_11 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第十二条（节选）　红十字会应当建立健全红十字应急救护培训体系，
建立与健全事项
-/
def check_6a78d5be8e88_12 : Rule := ⟨.both, "红十字会", "红十字应急救护培训体系"⟩
theorem rule_6a78d5be8e88_12 (e : Evidence) :
    review check_6a78d5be8e88_12 e = .missing ↔ gap check_6a78d5be8e88_12 e :=
  gap_iff check_6a78d5be8e88_12 e
example : tests check_6a78d5be8e88_12 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0fdacba24d56
原文节选
第二十三条（节选）　红十字会应当建立财务管理、内部控制、审计公开和监督检查制度，
建立或设立事项
-/
def check_6a78d5be8e88_23 : Rule := ⟨.establish, "红十字会", "财务管理、内部控制、审计公开和监督检查制度"⟩
theorem rule_6a78d5be8e88_23 (e : Evidence) :
    review check_6a78d5be8e88_23 e = .missing ↔ gap check_6a78d5be8e88_23 e :=
  gap_iff check_6a78d5be8e88_23 e
example : tests check_6a78d5be8e88_23 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第十九条（节选）　地方统计调查项目应当制定具体的统计调查制度，
制定文件
-/
def check_e43192586c54_19 : Rule := ⟨.formulate, "地方统计调查项目", "具体的统计调查制度"⟩
theorem rule_e43192586c54_19 (e : Evidence) :
    review check_e43192586c54_19 e = .missing ↔ gap check_e43192586c54_19 e :=
  gap_iff check_e43192586c54_19 e
example : tests check_e43192586c54_19 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国统计法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612866cb152591
原文节选
第二十八条（节选）　县级以上人民政府统计机构、有关部门以及乡（镇）人民政府、街道办事处应当建立统计资料管理制度，
建立或设立事项
-/
def check_e43192586c54_28 : Rule := ⟨.establish, "县级以上人民政府统计机构、有关部门以及乡（镇）人民政府、街道办事处", "统计资料管理制度"⟩
theorem rule_e43192586c54_28 (e : Evidence) :
    review check_e43192586c54_28 e = .missing ↔ gap check_e43192586c54_28 e :=
  gap_iff check_e43192586c54_28 e
example : tests check_e43192586c54_28 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eac2e875e24bf
原文节选
第二十六条（节选）　市(地)、县防汛指挥机构，应当建立险情报告制度，
建立或设立事项
-/
def check_ccf0a55f88fc_26 : Rule := ⟨.establish, "市(地)、县防汛指挥机构，", "险情报告制度"⟩
theorem rule_ccf0a55f88fc_26 (e : Evidence) :
    review check_ccf0a55f88fc_26 e = .missing ↔ gap check_ccf0a55f88fc_26 e :=
  gap_iff check_ccf0a55f88fc_26 e
example : tests check_ccf0a55f88fc_26 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第四十一条（节选）　县级以上人民政府负责项目审批的部门及有关部门，应当将抗震设防要求纳入建设工程可行性研究报告和施工图设计文件的审查内容。
纳入或列入事项
-/
def check_c8a4fd7ea7a5_41 : Rule := ⟨.includeIn "建设工程可行性研究报告和施工图设计文件的审查内容", "县级以上人民政府负责项目审批的部门及有关部门，", "抗震设防要求"⟩
theorem rule_c8a4fd7ea7a5_41 (e : Evidence) :
    review check_c8a4fd7ea7a5_41 e = .missing ↔ gap check_c8a4fd7ea7a5_41 e :=
  gap_iff check_c8a4fd7ea7a5_41 e
example : tests check_c8a4fd7ea7a5_41 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国防震减灾法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285ee5a91e18
原文节选
第五十四条（节选）　县级以上人民政府应当建立和完善地震应急指挥技术系统，
建立与健全事项
-/
def check_c8a4fd7ea7a5_54 : Rule := ⟨.both, "县级以上人民政府", "地震应急指挥技术系统"⟩
theorem rule_c8a4fd7ea7a5_54 (e : Evidence) :
    review check_c8a4fd7ea7a5_54 e = .missing ↔ gap check_c8a4fd7ea7a5_54 e :=
  gap_iff check_c8a4fd7ea7a5_54 e
example : tests check_c8a4fd7ea7a5_54 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第五条（节选）　发展改革、科学技术、公安、财政、自然资源、生态环境、住房城乡建设、水行政、农业农村、文化和旅游、应急管理、林业草原、气象、地震等有关部门，应当建立健全生态保护协作和信息共享机制，
建立与健全事项
-/
def check_ded72bf6e466_5 : Rule := ⟨.both, "发展改革、科学技术、公安、财政、自然资源、生态环境、住房城乡建设、水行政、农业农村、文化和旅游、应急管理、林业草原、气象、地震等有关部门，", "生态保护协作和信息共享机制"⟩
theorem rule_ded72bf6e466_5 (e : Evidence) :
    review check_ded72bf6e466_5 e = .missing ↔ gap check_ded72bf6e466_5 e :=
  gap_iff check_ded72bf6e466_5 e
example : tests check_ded72bf6e466_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区实施《中华人民共和国青藏高原生态保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601960e4d2f607547
原文节选
第三十三条（节选）　县级以上人民政府应当建立健全自然灾害调查评价和监测预警机制，
建立与健全事项
-/
def check_ded72bf6e466_33 : Rule := ⟨.both, "县级以上人民政府", "自然灾害调查评价和监测预警机制"⟩
theorem rule_ded72bf6e466_33 (e : Evidence) :
    review check_ded72bf6e466_33 e = .missing ↔ gap check_ded72bf6e466_33 e :=
  gap_iff check_ded72bf6e466_33 e
example : tests check_ded72bf6e466_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第十三条（节选）　自治区、地（市）、县（区）、乡镇（街道）、村（社区）应当设立社会治安综合治理中心，
建立或设立事项
-/
def check_80f33d97f99c_13 : Rule := ⟨.establish, "自治区、地（市）、县（区）、乡镇（街道）、村（社区）", "社会治安综合治理中心"⟩
theorem rule_80f33d97f99c_13 (e : Evidence) :
    review check_80f33d97f99c_13 e = .missing ↔ gap check_80f33d97f99c_13 e :=
  gap_iff check_80f33d97f99c_13 e
example : tests check_80f33d97f99c_13 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第二十条（节选）　国家机关、人民团体、企业事业单位以及其他社会组织应当建立和完善平安建设工作制度，
建立与健全事项
-/
def check_80f33d97f99c_20 : Rule := ⟨.both, "国家机关、人民团体、企业事业单位以及其他社会组织", "平安建设工作制度"⟩
theorem rule_80f33d97f99c_20 (e : Evidence) :
    review check_80f33d97f99c_20 e = .missing ↔ gap check_80f33d97f99c_20 e :=
  gap_iff check_80f33d97f99c_20 e
example : tests check_80f33d97f99c_20 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第二十五条（节选）　司法行政、卫生健康、教育等主管部门以及基层组织应当建立健全经常性社会心理服务疏导和预警干预机制，
建立与健全事项
-/
def check_80f33d97f99c_25 : Rule := ⟨.both, "司法行政、卫生健康、教育等主管部门以及基层组织", "经常性社会心理服务疏导和预警干预机制"⟩
theorem rule_80f33d97f99c_25 (e : Evidence) :
    review check_80f33d97f99c_25 e = .missing ↔ gap check_80f33d97f99c_25 e :=
  gap_iff check_80f33d97f99c_25 e
example : tests check_80f33d97f99c_25 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818181669aeb01816a389f7d0f3f
原文节选
第六十三条（节选）　村（居）民委员会和双联户应当建立健全治安保卫工作制度，
建立与健全事项
-/
def check_80f33d97f99c_63 : Rule := ⟨.both, "村（居）民委员会和双联户", "治安保卫工作制度"⟩
theorem rule_80f33d97f99c_63 (e : Evidence) :
    review check_80f33d97f99c_63 e = .missing ↔ gap check_80f33d97f99c_63 e :=
  gap_iff check_80f33d97f99c_63 e
example : tests check_80f33d97f99c_63 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019afbeb461e56dd
原文节选
第三十七条（节选）　从事建筑活动的勘察、设计、施工等单位应当建立健全工程质量保证体系，
建立与健全事项
-/
def check_06ac4c5cfcec_37 : Rule := ⟨.both, "从事建筑活动的勘察、设计、施工等单位", "工程质量保证体系"⟩
theorem rule_06ac4c5cfcec_37 (e : Evidence) :
    review check_06ac4c5cfcec_37 e = .missing ↔ gap check_06ac4c5cfcec_37 e :=
  gap_iff check_06ac4c5cfcec_37 e
example : tests check_06ac4c5cfcec_37 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第七条（节选）　建设单位、勘察单位、设计单位、施工单位、工程监理单位以及其他与建设工程安全生产有关的单位，应当建立健全建设工程安全生产管理制度，
建立与健全事项
-/
def check_0fc350cb0dbe_7 : Rule := ⟨.both, "建设单位、勘察单位、设计单位、施工单位、工程监理单位以及其他与建设工程安全生产有关的单位，", "建设工程安全生产管理制度"⟩
theorem rule_0fc350cb0dbe_7 (e : Evidence) :
    review check_0fc350cb0dbe_7 e = .missing ↔ gap check_0fc350cb0dbe_7 e :=
  gap_iff check_0fc350cb0dbe_7 e
example : tests check_0fc350cb0dbe_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第二十四条（节选）　安装、拆卸施工起重机械和整体提升脚手架、模板等自升式架设设施，应当编制拆装方案，
编制文件
-/
def check_0fc350cb0dbe_24 : Rule := ⟨.compile, "安装、拆卸施工起重机械和整体提升脚手架、模板等自升式架设设施，", "拆装方案"⟩
theorem rule_0fc350cb0dbe_24 (e : Evidence) :
    review check_0fc350cb0dbe_24 e = .missing ↔ gap check_0fc350cb0dbe_24 e :=
  gap_iff check_0fc350cb0dbe_24 e
example : tests check_0fc350cb0dbe_24 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《西藏自治区建设工程安全生产管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fcefa83dee
原文节选
第四十七条（节选）　住房和城乡建设主管部门应当建立建设工程安全生产违法行为记录和查询系统，
建立或设立事项
-/
def check_0fc350cb0dbe_47 : Rule := ⟨.establish, "住房和城乡建设主管部门", "建设工程安全生产违法行为记录和查询系统"⟩
theorem rule_0fc350cb0dbe_47 (e : Evidence) :
    review check_0fc350cb0dbe_47 e = .missing ↔ gap check_0fc350cb0dbe_47 e :=
  gap_iff check_0fc350cb0dbe_47 e
example : tests check_0fc350cb0dbe_47 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第十五条（节选）　志愿者组织应当建立志愿者注册制度、志愿者志愿服务时间累计和绩效评价制度，
建立或设立事项
-/
def check_4981980315b6_15 : Rule := ⟨.establish, "志愿者组织", "志愿者注册制度、志愿者志愿服务时间累计和绩效评价制度"⟩
theorem rule_4981980315b6_15 (e : Evidence) :
    review check_4981980315b6_15 e = .missing ↔ gap check_4981980315b6_15 e :=
  gap_iff check_4981980315b6_15 e
example : tests check_4981980315b6_15 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faf20e3bd5
原文节选
第十七条（节选）　为大型社会活动提供志愿服务的志愿者组织，应当制定志愿服务应急预案，
制定文件
-/
def check_4981980315b6_17 : Rule := ⟨.formulate, "为大型社会活动提供志愿服务的志愿者组织，", "志愿服务应急预案"⟩
theorem rule_4981980315b6_17 (e : Evidence) :
    review check_4981980315b6_17 e = .missing ↔ gap check_4981980315b6_17 e :=
  gap_iff check_4981980315b6_17 e
example : tests check_4981980315b6_17 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区拉萨南北山绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fda34076d47f5
原文节选
第五条（节选）　自治区、两市、县（区）人民政府应当将南北山绿化工作纳入本级国民经济和社会发展规划，
纳入或列入事项
-/
def check_c480ad08e44b_5 : Rule := ⟨.includeIn "本级国民经济和社会发展规划", "自治区、两市、县（区）人民政府", "南北山绿化工作"⟩
theorem rule_c480ad08e44b_5 (e : Evidence) :
    review check_c480ad08e44b_5 e = .missing ↔ gap check_c480ad08e44b_5 e :=
  gap_iff check_c480ad08e44b_5 e
example : tests check_c480ad08e44b_5 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第六条（节选）　宗教事务部门和文物行政部门应当建立协商沟通机制，
建立或设立事项
-/
def check_51bd77633b37_6 : Rule := ⟨.establish, "宗教事务部门和文物行政部门", "协商沟通机制"⟩
theorem rule_51bd77633b37_6 (e : Evidence) :
    review check_51bd77633b37_6 e = .missing ↔ gap check_51bd77633b37_6 e :=
  gap_iff check_51bd77633b37_6 e
example : tests check_51bd77633b37_6 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区文物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cba7019f16932ba812fa
原文节选
第四十九条（节选）　不可移动文物管理机构（管理人）、文物收藏单位和其他收藏文物的单位应当建立健全文物安全制度，
建立与健全事项
-/
def check_51bd77633b37_49 : Rule := ⟨.both, "不可移动文物管理机构（管理人）、文物收藏单位和其他收藏文物的单位", "文物安全制度"⟩
theorem rule_51bd77633b37_49 (e : Evidence) :
    review check_51bd77633b37_49 e = .missing ↔ gap check_51bd77633b37_49 e :=
  gap_iff check_51bd77633b37_49 e
example : tests check_51bd77633b37_49 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区气候资源条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eab74cb1017dd
原文节选
第三十五条（节选）　论证机构进行气候可行性论证时应当编制气候可行性论证报告，
编制文件
-/
def check_94a51d5fa0e1_35 : Rule := ⟨.compile, "论证机构进行气候可行性论证时", "气候可行性论证报告"⟩
theorem rule_94a51d5fa0e1_35 (e : Evidence) :
    review check_94a51d5fa0e1_35 e = .missing ↔ gap check_94a51d5fa0e1_35 e :=
  gap_iff check_94a51d5fa0e1_35 e
example : tests check_94a51d5fa0e1_35 =
    [.met, .missing, .missing, .met, .pending, .outside, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第八条（节选）　县级以上人民政府及其负有水污染防治监督管理职责的部门，应当建立完善水污染防治信息共享和信息公开制度。
建立与健全事项
-/
def check_1b3607fc53e0_8 : Rule := ⟨.both, "县级以上人民政府及其负有水污染防治监督管理职责的部门，", "水污染防治信息共享和信息公开制度"⟩
theorem rule_1b3607fc53e0_8 (e : Evidence) :
    review check_1b3607fc53e0_8 e = .missing ↔ gap check_1b3607fc53e0_8 e :=
  gap_iff check_1b3607fc53e0_8 e
example : tests check_1b3607fc53e0_8 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a139c366f43f45
原文节选
第十四条（节选）　未达到水生态环境保护规划确定的水环境质量改善目标要求的有关地（市）行署（人民政府）、县（区、市）人民政府，应当制定水环境质量限期达标规划，
制定文件
-/
def check_1b3607fc53e0_14 : Rule := ⟨.formulate, "未达到水生态环境保护规划确定的水环境质量改善目标要求的有关地（市）行署（人民政府）、县（区、市）人民政府，", "水环境质量限期达标规划"⟩
theorem rule_1b3607fc53e0_14 (e : Evidence) :
    review check_1b3607fc53e0_14 e = .missing ↔ gap check_1b3607fc53e0_14 e :=
  gap_iff check_1b3607fc53e0_14 e
example : tests check_1b3607fc53e0_14 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区法治宣传教育条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdb024e017cdeba5c511626
原文节选
第九条（节选）　县级以上人民政府应当将法治宣传教育列入政府购买服务指导性目录，
纳入或列入事项
-/
def check_ea614c42eb4b_9 : Rule := ⟨.includeIn "政府购买服务指导性目录", "县级以上人民政府", "法治宣传教育"⟩
theorem rule_ea614c42eb4b_9 (e : Evidence) :
    review check_ea614c42eb4b_9 e = .missing ↔ gap check_ea614c42eb4b_9 e :=
  gap_iff check_ea614c42eb4b_9 e
example : tests check_ea614c42eb4b_9 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第十七条（节选）　教育、人力资源社会保障等有关部门应当将消防知识纳入各级各类学校和职业培训机构的教育与培训内容。
纳入或列入事项
-/
def check_a62c00e7ea04_17 : Rule := ⟨.includeIn "各级各类学校和职业培训机构的教育与培训内容", "教育、人力资源社会保障等有关部门", "消防知识"⟩
theorem rule_a62c00e7ea04_17 (e : Evidence) :
    review check_a62c00e7ea04_17 e = .missing ↔ gap check_a62c00e7ea04_17 e :=
  gap_iff check_a62c00e7ea04_17 e
example : tests check_a62c00e7ea04_17 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第六十一条（节选）　住房城乡建设主管部门、消防救援机构应当建立信息共享机制，
建立或设立事项
-/
def check_a62c00e7ea04_61 : Rule := ⟨.establish, "住房城乡建设主管部门、消防救援机构", "信息共享机制"⟩
theorem rule_a62c00e7ea04_61 (e : Evidence) :
    review check_a62c00e7ea04_61 e = .missing ↔ gap check_a62c00e7ea04_61 e :=
  gap_iff check_a62c00e7ea04_61 e
example : tests check_a62c00e7ea04_61 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区消防条例》
https://flk.npc.gov.cn/detail?id=ff80818181668bed01816a7dc3a6162d
原文节选
第六十二条（节选）　公安机关、住房城乡建设主管部门、消防救援机构等应当建立火灾事故调查协作机制，
建立或设立事项
-/
def check_a62c00e7ea04_62 : Rule := ⟨.establish, "公安机关、住房城乡建设主管部门、消防救援机构等", "火灾事故调查协作机制"⟩
theorem rule_a62c00e7ea04_62 (e : Evidence) :
    review check_a62c00e7ea04_62 e = .missing ↔ gap check_a62c00e7ea04_62 e :=
  gap_iff check_a62c00e7ea04_62 e
example : tests check_a62c00e7ea04_62 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第十四条（节选）　道路运输经营者是道路运输安全的责任主体，应当建立健全安全生产管理制度和安全生产责任制，
建立与健全事项
-/
def check_0ee86020247a_14 : Rule := ⟨.both, "道路运输经营者是道路运输安全的责任主体，", "安全生产管理制度和安全生产责任制"⟩
theorem rule_0ee86020247a_14 (e : Evidence) :
    review check_0ee86020247a_14 e = .missing ↔ gap check_0ee86020247a_14 e :=
  gap_iff check_0ee86020247a_14 e
example : tests check_0ee86020247a_14 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101939a7da3697a29
原文节选
第四十六条（节选）　机动车维修经营者应当建立采购、使用配件登记台账，
建立或设立事项
-/
def check_0ee86020247a_46 : Rule := ⟨.establish, "机动车维修经营者", "采购、使用配件登记台账"⟩
theorem rule_0ee86020247a_46 (e : Evidence) :
    review check_0ee86020247a_46 e = .missing ↔ gap check_0ee86020247a_46 e :=
  gap_iff check_0ee86020247a_46 e
example : tests check_0ee86020247a_46 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

/- 《西藏自治区邮政条例》
https://flk.npc.gov.cn/detail?id=ff8081817cdd483f017cddf0630e0c0c
原文节选
第三十三条（节选）　自治区人民政府应当建立健全邮政普遍服务、特殊服务的补偿机制，
建立与健全事项
-/
def check_0d2d1d5d9e34_33 : Rule := ⟨.both, "自治区人民政府", "邮政普遍服务、特殊服务的补偿机制"⟩
theorem rule_0d2d1d5d9e34_33 (e : Evidence) :
    review check_0d2d1d5d9e34_33 e = .missing ↔ gap check_0d2d1d5d9e34_33 e :=
  gap_iff check_0d2d1d5d9e34_33 e
example : tests check_0d2d1d5d9e34_33 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
