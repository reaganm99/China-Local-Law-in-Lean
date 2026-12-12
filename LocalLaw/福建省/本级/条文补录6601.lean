import LocalLaw.OfficeOptions

/- 只查明示的两个候选机构是否有一方兼具本案权限与相应办理事实。
各自管辖范围、简称、授权、例外与未列情形须另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.OfficeOptions

/- 《官井洋大黄鱼繁殖保护区管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046c70a8a6b18
原文节选
第十一条（节选）　违反本规定第八条规定的，由县级以上环境保护行政主管部门或者海洋行政主管部门依法予以处罚。
机关承办候选逐项核对
-/
def check_2b5ab6ebacc1_11 : Rule :=
  ⟨"违反本规定第八条规定的，", "县级以上环境保护行政主管部门", "海洋行政主管部门", "依法予以处罚"⟩
theorem rule_2b5ab6ebacc1_11 (e : Evidence) :
    review check_2b5ab6ebacc1_11 e = .found ↔ (e check_2b5ab6ebacc1_11).applicable = .yes ∧
      (documented check_2b5ab6ebacc1_11 e check_2b5ab6ebacc1_11.first ∨ documented check_2b5ab6ebacc1_11 e check_2b5ab6ebacc1_11.second) :=
  found_iff check_2b5ab6ebacc1_11 e
example : tests check_2b5ab6ebacc1_11 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第十八条（节选）　在继续教育工作中作出显著成绩的单位和个人，由各级人民政府或人事行政部门给予表彰和奖励。
机关承办候选逐项核对
-/
def check_60835743f05b_18 : Rule :=
  ⟨"在继续教育工作中作出显著成绩的单位和个人，", "各级人民政府", "人事行政部门", "给予表彰和奖励"⟩
theorem rule_60835743f05b_18 (e : Evidence) :
    review check_60835743f05b_18 e = .found ↔ (e check_60835743f05b_18).applicable = .yes ∧
      (documented check_60835743f05b_18 e check_60835743f05b_18.first ∨ documented check_60835743f05b_18 e check_60835743f05b_18.second) :=
  found_iff check_60835743f05b_18 e
example : tests check_60835743f05b_18 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《福建省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ef713b6d219a5
原文节选
第五十一条（节选）　常务委员会组成人员、专门委员会成员的代表职务被罢免的，其常务委员会组成人员、专门委员会成员的职务相应撤销，由主席团或者常务委员会予以公告。
机关承办候选逐项核对
-/
def check_5c39907991c8_51 : Rule :=
  ⟨"常务委员会组成人员、专门委员会成员的代表职务被罢免的，其常务委员会组成人员、专门委员会成员的职务相应撤销，", "主席团", "常务委员会", "予以公告"⟩
theorem rule_5c39907991c8_51 (e : Evidence) :
    review check_5c39907991c8_51 e = .found ↔ (e check_5c39907991c8_51).applicable = .yes ∧
      (documented check_5c39907991c8_51 e check_5c39907991c8_51.first ∨ documented check_5c39907991c8_51 e check_5c39907991c8_51.second) :=
  found_iff check_5c39907991c8_51 e
example : tests check_5c39907991c8_51 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《福建省城市园林绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc11a644349b
原文节选
第二十四条（节选）　对直接责任人员由其所在单位或上级行政主管机关给予行政处分。
机关承办候选逐项核对
-/
def check_437065f75dd8_24 : Rule :=
  ⟨"对直接责任人员", "其所在单位", "上级行政主管机关", "给予行政处分"⟩
theorem rule_437065f75dd8_24 (e : Evidence) :
    review check_437065f75dd8_24 e = .found ↔ (e check_437065f75dd8_24).applicable = .yes ∧
      (documented check_437065f75dd8_24 e check_437065f75dd8_24.first ∨ documented check_437065f75dd8_24 e check_437065f75dd8_24.second) :=
  found_iff check_437065f75dd8_24 e
example : tests check_437065f75dd8_24 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第六十五条（节选）　建设单位或者个人违反本办法第四十二条规定的，由县级以上地方人民政府城乡规划主管部门或者城市管理执法部门责令改正，
机关承办候选逐项核对
-/
def check_8bb9819fece5_65 : Rule :=
  ⟨"建设单位或者个人违反本办法第四十二条规定的，", "县级以上地方人民政府城乡规划主管部门", "城市管理执法部门", "责令改正"⟩
theorem rule_8bb9819fece5_65 (e : Evidence) :
    review check_8bb9819fece5_65 e = .found ↔ (e check_8bb9819fece5_65).applicable = .yes ∧
      (documented check_8bb9819fece5_65 e check_8bb9819fece5_65.first ∨ documented check_8bb9819fece5_65 e check_8bb9819fece5_65.second) :=
  found_iff check_8bb9819fece5_65 e
example : tests check_8bb9819fece5_65 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《福建省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127faddab3bbc
原文节选
第六十六条（节选）　建设单位违反本办法第四十五条第三款规定，未取得建设工程规划条件核实意见，组织竣工验收的，由县级以上地方人民政府城乡规划主管部门或者城市管理执法部门责令改正，
机关承办候选逐项核对
-/
def check_8bb9819fece5_66 : Rule :=
  ⟨"建设单位违反本办法第四十五条第三款规定，未取得建设工程规划条件核实意见，组织竣工验收的，", "县级以上地方人民政府城乡规划主管部门", "城市管理执法部门", "责令改正"⟩
theorem rule_8bb9819fece5_66 (e : Evidence) :
    review check_8bb9819fece5_66 e = .found ↔ (e check_8bb9819fece5_66).applicable = .yes ∧
      (documented check_8bb9819fece5_66 e check_8bb9819fece5_66.first ∨ documented check_8bb9819fece5_66 e check_8bb9819fece5_66.second) :=
  found_iff check_8bb9819fece5_66 e
example : tests check_8bb9819fece5_66 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《福建省招标投标条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa17ab00aa3
原文节选
第六十八条（节选）　对单位直接负责的主管人员和其他直接责任人员由上级主管部门或者监察机关依法给予行政处分。
机关承办候选逐项核对
-/
def check_e6718b0a6d5c_68 : Rule :=
  ⟨"对单位直接负责的主管人员和其他直接责任人员", "上级主管部门", "监察机关", "依法给予行政处分"⟩
theorem rule_e6718b0a6d5c_68 (e : Evidence) :
    review check_e6718b0a6d5c_68 e = .found ↔ (e check_e6718b0a6d5c_68).applicable = .yes ∧
      (documented check_e6718b0a6d5c_68 e check_e6718b0a6d5c_68.first ∨ documented check_e6718b0a6d5c_68 e check_e6718b0a6d5c_68.second) :=
  found_iff check_e6718b0a6d5c_68 e
example : tests check_e6718b0a6d5c_68 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《福建省无线电管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c501016434ecd6375df4
原文节选
第十一条（节选）　无线电台的停用、撤销或报废，必须向原核发无线电台执照的管理机构办理停用或注销手续，并由省无线电管理机构或其派出机构监督有关设备的处理。
机关承办候选逐项核对
-/
def check_e46d7b36361b_11 : Rule :=
  ⟨"无线电台的停用、撤销或报废，必须向原核发无线电台执照的管理机构办理停用或注销手续，并", "省无线电管理机构", "其派出机构", "监督有关设备的处理"⟩
theorem rule_e46d7b36361b_11 (e : Evidence) :
    review check_e46d7b36361b_11 e = .found ↔ (e check_e46d7b36361b_11).applicable = .yes ∧
      (documented check_e46d7b36361b_11 e check_e46d7b36361b_11.first ∨ documented check_e46d7b36361b_11 e check_e46d7b36361b_11.second) :=
  found_iff check_e46d7b36361b_11 e
example : tests check_e46d7b36361b_11 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

/- 《福建省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0460b4bbf1f5d
原文节选
第二十九条（节选）　违反本条例第二十一条第三款规定，擅自将政府财政投资建设的科普场馆、设施改变用途的，由有关主管部门或者监察机关责令限期改正；
机关承办候选逐项核对
-/
def check_d253e906b541_29 : Rule :=
  ⟨"违反本条例第二十一条第三款规定，擅自将政府财政投资建设的科普场馆、设施改变用途的，", "有关主管部门", "监察机关", "责令限期改正"⟩
theorem rule_d253e906b541_29 (e : Evidence) :
    review check_d253e906b541_29 e = .found ↔ (e check_d253e906b541_29).applicable = .yes ∧
      (documented check_d253e906b541_29 e check_d253e906b541_29.first ∨ documented check_d253e906b541_29 e check_d253e906b541_29.second) :=
  found_iff check_d253e906b541_29 e
example : tests check_d253e906b541_29 =
    [.found, .found, .found, .neither, .neither, .neither,
     .pending, .pending, .found, .neither, .outside, .pending] := by rfl

end LocalLaw.Supplement
