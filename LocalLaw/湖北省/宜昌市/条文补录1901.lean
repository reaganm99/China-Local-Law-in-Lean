import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《宜昌市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01857a6e01dc228e
原文节选
第二十八条（节选）　倡导和支持民间犬只救助机构和爱心人士依法救助流浪犬只、认领无主犬只。
政策表述与事项
-/
def check_6274aa828133_28 : Rule := ⟨"", [.advocate, .support], .none, "民间犬只救助机构和爱心人士依法救助流浪犬只、认领无主犬只"⟩
theorem rule_6274aa828133_28 (e : Evidence) (cs : List Claim) :
    review check_6274aa828133_28 e cs = .matchesText ↔ applies check_6274aa828133_28 e cs :=
  matches_iff check_6274aa828133_28 e cs
example : tests check_6274aa828133_28 =
    [.notStated, .matchesText, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜昌市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca9af52a54
原文节选
第七条（节选）　各级人民政府鼓励研发应用防治扬尘污染的新技术、新材料，推广建设项目装配化施工等新工艺。
政策表述与事项
-/
def check_31de57e66cc9_7 : Rule := ⟨"各级人民政府", [.encourage], .none, "研发应用防治扬尘污染的新技术、新材料，推广建设项目装配化施工等新工艺"⟩
theorem rule_31de57e66cc9_7 (e : Evidence) (cs : List Claim) :
    review check_31de57e66cc9_7 e cs = .matchesText ↔ applies check_31de57e66cc9_7 e cs :=
  matches_iff check_31de57e66cc9_7 e cs
example : tests check_31de57e66cc9_7 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a032ca603c2a4b
原文节选
第六条（节选）　鼓励国家机关、企业事业单位、行业协会和其他社会组织根据自身特点制定文明行为规范，并将其纳入任职培训、岗位培训内容。
政策表述与事项
-/
def check_ac409b269bea_6 : Rule := ⟨"", [.encourage], .none, "国家机关、企业事业单位、行业协会和其他社会组织根据自身特点制定文明行为规范，并将其纳入任职培训、岗位培训内容"⟩
theorem rule_ac409b269bea_6 (e : Evidence) (cs : List Claim) :
    review check_ac409b269bea_6 e cs = .matchesText ↔ applies check_ac409b269bea_6 e cs :=
  matches_iff check_ac409b269bea_6 e cs
example : tests check_ac409b269bea_6 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文节选
第四条（节选）　鼓励单位和个人在公安机关交通管理部门组织下，开展电动自行车道路交通安全志愿活动。
政策表述与事项
-/
def check_86e94c4effaf_4 : Rule := ⟨"", [.encourage], .none, "单位和个人在公安机关交通管理部门组织下，开展电动自行车道路交通安全志愿活动"⟩
theorem rule_86e94c4effaf_4 (e : Evidence) (cs : List Claim) :
    review check_86e94c4effaf_4 e cs = .matchesText ↔ applies check_86e94c4effaf_4 e cs :=
  matches_iff check_86e94c4effaf_4 e cs
example : tests check_86e94c4effaf_4 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜昌市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb67fb0818016812f239660173
原文节选
第二十条（节选）　倡导电动自行车所有人为已经登记的电动自行车安装防盗电子芯片，投保第三者责任保险、驾乘人员意外伤害保险和车辆盗抢险等险种。
政策表述与事项
-/
def check_86e94c4effaf_20 : Rule := ⟨"", [.advocate], .none, "电动自行车所有人为已经登记的电动自行车安装防盗电子芯片，投保第三者责任保险、驾乘人员意外伤害保险和车辆盗抢险等险种"⟩
theorem rule_86e94c4effaf_20 (e : Evidence) (cs : List Claim) :
    review check_86e94c4effaf_20 e cs = .matchesText ↔ applies check_86e94c4effaf_20 e cs :=
  matches_iff check_86e94c4effaf_20 e cs
example : tests check_86e94c4effaf_20 =
    [.notStated, .notStated, .notStated, .matchesText, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文节选
第八条（节选）　鼓励和支持社会团体、科研院所、高等院校、企业事业单位和个人，通过研究、教学、收藏、展示、传承、捐赠、志愿服务等方式，参与非物质文化遗产保护工作。
政策表述与事项
-/
def check_66c0ca4d7260_8 : Rule := ⟨"", [.encourage, .support], .none, "社会团体、科研院所、高等院校、企业事业单位和个人，通过研究、教学、收藏、展示、传承、捐赠、志愿服务等方式，参与非物质文化遗产保护工作"⟩
theorem rule_66c0ca4d7260_8 (e : Evidence) (cs : List Claim) :
    review check_66c0ca4d7260_8 e cs = .matchesText ↔ applies check_66c0ca4d7260_8 e cs :=
  matches_iff check_66c0ca4d7260_8 e cs
example : tests check_66c0ca4d7260_8 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《宜昌市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb690500d6016909c0687c00c8
原文节选
第二十三条（节选）　鼓励和支持公民、法人和其他组织利用非物质文化遗产资源，开发具有地方特色、民族特色和市场潜力的文化产品和文化服务。
政策表述与事项
-/
def check_66c0ca4d7260_23 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织利用非物质文化遗产资源，开发具有地方特色、民族特色和市场潜力的文化产品和文化服务"⟩
theorem rule_66c0ca4d7260_23 (e : Evidence) (cs : List Claim) :
    review check_66c0ca4d7260_23 e cs = .matchesText ↔ applies check_66c0ca4d7260_23 e cs :=
  matches_iff check_66c0ca4d7260_23 e cs
example : tests check_66c0ca4d7260_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
