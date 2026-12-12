import LocalLaw.GovernmentLevels

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《海东市乡村旅游条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f07312d950458
原文节选
第十条（节选）　市、县（区）人民政府应当主动融入清清黄河旅游带建设，统筹利用黄河、湟水河等流域的自然景观和人文景观资源，依法开发水上游览、河景夜游、黄河竞渡、水幕影视、水岸露营、水岸休闲等乡村旅游特色项目。
层级履行核对
-/
def check_63da0db82e1a_10 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "主动融入清清黄河旅游带建设，统筹利用黄河、湟水河等流域的自然景观和人文景观资源，依法开发水上游览、河景夜游、黄河竞渡、水幕影视、水岸露营、水岸休闲等乡村旅游特色项目"⟩
theorem rule_63da0db82e1a_10 (e : Evidence) :
    review check_63da0db82e1a_10 e = .differentLevel ↔
    (e check_63da0db82e1a_10).area = .yes ∧ ∃ k, (e check_63da0db82e1a_10).category = some k ∧
      k ∉ check_63da0db82e1a_10.named := other_level_iff check_63da0db82e1a_10 e
example : tests check_63da0db82e1a_10 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《海东市基层社会治理促进条例》
https://flk.npc.gov.cn/detail?id=ff80818185c9665f0185cd726e881d36
原文节选
第十九条（节选）　市、县（区）人民政府应当注重保护与活化利用河湟文化，建设富有河湟文化特质、独特魅力的特色社区，培育社区文化产品和特色品牌。
层级履行核对
-/
def check_f0e6ee2ddbb1_19 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "注重保护与活化利用河湟文化，建设富有河湟文化特质、独特魅力的特色社区，培育社区文化产品和特色品牌"⟩
theorem rule_f0e6ee2ddbb1_19 (e : Evidence) :
    review check_f0e6ee2ddbb1_19 e = .differentLevel ↔
    (e check_f0e6ee2ddbb1_19).area = .yes ∧ ∃ k, (e check_f0e6ee2ddbb1_19).category = some k ∧
      k ∉ check_f0e6ee2ddbb1_19.named := other_level_iff check_f0e6ee2ddbb1_19 e
example : tests check_f0e6ee2ddbb1_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第二十一条（节选）　市、县（区）人民政府应当挖掘和保护河湟红色革命、民族团结进步和社会发展等方面的历史文化。
层级履行核对
-/
def check_1d37096abfea_21 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "挖掘和保护河湟红色革命、民族团结进步和社会发展等方面的历史文化"⟩
theorem rule_1d37096abfea_21 (e : Evidence) :
    review check_1d37096abfea_21 e = .differentLevel ↔
    (e check_1d37096abfea_21).area = .yes ∧ ∃ k, (e check_1d37096abfea_21).category = some k ∧
      k ∉ check_1d37096abfea_21.named := other_level_iff check_1d37096abfea_21 e
example : tests check_1d37096abfea_21 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第三十九条（节选）　市、县（区）人民政府应当通过融入一带一路倡议、兰西城市群建设等活动，支持河湟文化的对外交流、传播，提升河湟文化的域外影响力和知名度。
层级履行核对
-/
def check_1d37096abfea_39 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "通过融入一带一路倡议、兰西城市群建设等活动，支持河湟文化的对外交流、传播，提升河湟文化的域外影响力和知名度"⟩
theorem rule_1d37096abfea_39 (e : Evidence) :
    review check_1d37096abfea_39 e = .differentLevel ↔
    (e check_1d37096abfea_39).area = .yes ∧ ∃ k, (e check_1d37096abfea_39).category = some k ∧
      k ∉ check_1d37096abfea_39.named := other_level_iff check_1d37096abfea_39 e
example : tests check_1d37096abfea_39 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第四十三条（节选）　市、县（区）人民政府应当挖掘河湟文化发展潜能，将河湟文化资源利用与乡村振兴战略相结合，促进文化育民、文化富民。
层级履行核对
-/
def check_1d37096abfea_43 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "挖掘河湟文化发展潜能，将河湟文化资源利用与乡村振兴战略相结合，促进文化育民、文化富民"⟩
theorem rule_1d37096abfea_43 (e : Evidence) :
    review check_1d37096abfea_43 e = .differentLevel ↔
    (e check_1d37096abfea_43).area = .yes ∧ ∃ k, (e check_1d37096abfea_43).category = some k ∧
      k ∉ check_1d37096abfea_43.named := other_level_iff check_1d37096abfea_43 e
example : tests check_1d37096abfea_43 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第五十二条（节选）　市、县（区）人民政府应当探索河湟文化融入全民公共文化服务新模式，推进河湟文化公共服务数字化，将体现河湟文化特色、适宜普及推广的戏剧、曲艺、音乐、舞蹈、美术等文化产品纳入公共文化服务目录。
层级履行核对
-/
def check_1d37096abfea_52 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "探索河湟文化融入全民公共文化服务新模式，推进河湟文化公共服务数字化，将体现河湟文化特色、适宜普及推广的戏剧、曲艺、音乐、舞蹈、美术等文化产品纳入公共文化服务目录"⟩
theorem rule_1d37096abfea_52 (e : Evidence) :
    review check_1d37096abfea_52 e = .differentLevel ↔
    (e check_1d37096abfea_52).area = .yes ∧ ∃ k, (e check_1d37096abfea_52).category = some k ∧
      k ∉ check_1d37096abfea_52.named := other_level_iff check_1d37096abfea_52 e
example : tests check_1d37096abfea_52 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《海东市河湟文化保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817b5e8676017b625be65d084d
原文节选
第五十三条（节选）　市、县（区）人民政府应当挖掘民族民间特色体育项目，带动全民健身，促进体育与文化的融合发展。
层级履行核对
-/
def check_1d37096abfea_53 : Rule :=
  ⟨"市、县（区）人民政府", [.city, .county, .district], none, false, .duty, "挖掘民族民间特色体育项目，带动全民健身，促进体育与文化的融合发展"⟩
theorem rule_1d37096abfea_53 (e : Evidence) :
    review check_1d37096abfea_53 e = .differentLevel ↔
    (e check_1d37096abfea_53).area = .yes ∧ ∃ k, (e check_1d37096abfea_53).category = some k ∧
      k ∉ check_1d37096abfea_53.named := other_level_iff check_1d37096abfea_53 e
example : tests check_1d37096abfea_53 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第十九条（节选）　市、区人民政府应当综合运用现代科学技术加快智慧城市建设，统筹城市规划、建设和管理等方面的信息资源，为智慧城市建设提供支撑。
层级履行核对
-/
def check_bb8826a2bb84_19 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "综合运用现代科学技术加快智慧城市建设，统筹城市规划、建设和管理等方面的信息资源，为智慧城市建设提供支撑"⟩
theorem rule_bb8826a2bb84_19 (e : Evidence) :
    review check_bb8826a2bb84_19 e = .differentLevel ↔
    (e check_bb8826a2bb84_19).area = .yes ∧ ∃ k, (e check_bb8826a2bb84_19).category = some k ∧
      k ∉ check_bb8826a2bb84_19.named := other_level_iff check_bb8826a2bb84_19 e
example : tests check_bb8826a2bb84_19 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第二十三条（节选）　市、区人民政府应当重视民族团结进步工作，加强民族聚居社区公共服务建设，推进建立相互嵌入式的社会结构和社区环境，创造各民族共居、共学、共事、共乐的社会条件。
层级履行核对
-/
def check_bb8826a2bb84_23 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "重视民族团结进步工作，加强民族聚居社区公共服务建设，推进建立相互嵌入式的社会结构和社区环境，创造各民族共居、共学、共事、共乐的社会条件"⟩
theorem rule_bb8826a2bb84_23 (e : Evidence) :
    review check_bb8826a2bb84_23 e = .differentLevel ↔
    (e check_bb8826a2bb84_23).area = .yes ∧ ∃ k, (e check_bb8826a2bb84_23).category = some k ∧
      k ∉ check_bb8826a2bb84_23.named := other_level_iff check_bb8826a2bb84_23 e
example : tests check_bb8826a2bb84_23 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

/- 《海东市绿色宜居城市建设促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f31aa6dec1609
原文节选
第四十条（节选）　市、区人民政府应当向本级人民代表大会或者常务委员会报告绿色宜居城市建设情况，涉及绿色宜居城市建设的重大事项及时向本级人民代表大会常务委员会报告。
层级履行核对
-/
def check_bb8826a2bb84_40 : Rule :=
  ⟨"市、区人民政府", [.city, .district], none, false, .duty, "向本级人民代表大会或者常务委员会报告绿色宜居城市建设情况，涉及绿色宜居城市建设的重大事项及时向本级人民代表大会常务委员会报告"⟩
theorem rule_bb8826a2bb84_40 (e : Evidence) :
    review check_bb8826a2bb84_40 e = .differentLevel ↔
    (e check_bb8826a2bb84_40).area = .yes ∧ ∃ k, (e check_bb8826a2bb84_40).category = some k ∧
      k ∉ check_bb8826a2bb84_40.named := other_level_iff check_bb8826a2bb84_40 e
example : tests check_bb8826a2bb84_40 =
    [.differentLevel, .fulfilled, .differentLevel, .differentLevel, .differentLevel, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

end LocalLaw.Supplement
