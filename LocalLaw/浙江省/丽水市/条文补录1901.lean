import LocalLaw.PolicyScope

/- 保留所引首部的政策用语组合、另列资格或方式与完整事项。仅检验原文对具体表述的支持范围。
组合查询须逐项明示，且范围与整个事项均须吻合。资格和方式若单列则分别取证。
目的、并列事项、选择关系、其他条件和例外须结合全文核实。不能把逗号后的部分一律解作独立要求。
本句没有明示某项表述，不排除其他条文另有规定。仅凭这些用语不能认定必须实施或自动获得补助。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyScope

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第十条（节选）　鼓励和支持企业、高等学校、科研机构围绕重点产业关键共性技术需求，采用共同开发和产学研战略联盟等方式开展联合科研攻关，提升协同创新能力和水平。
政策表述与事项
-/
def check_c473d4a755b9_10 : Rule := ⟨"", [.encourage, .support], .none, "企业、高等学校、科研机构围绕重点产业关键共性技术需求，采用共同开发和产学研战略联盟等方式开展联合科研攻关，提升协同创新能力和水平"⟩
theorem rule_c473d4a755b9_10 (e : Evidence) (cs : List Claim) :
    review check_c473d4a755b9_10 e cs = .matchesText ↔ applies check_c473d4a755b9_10 e cs :=
  matches_iff check_c473d4a755b9_10 e cs
example : tests check_c473d4a755b9_10 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丽水市促进人才科技融合发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba420dc018bd0e6576e333e
原文节选
第二十一条（节选）　鼓励社会各方共同打造标志性平台，构筑青年人才创业基地，招引青年创业项目。
政策表述与事项
-/
def check_c473d4a755b9_21 : Rule := ⟨"", [.encourage], .none, "社会各方共同打造标志性平台，构筑青年人才创业基地，招引青年创业项目"⟩
theorem rule_c473d4a755b9_21 (e : Evidence) (cs : List Claim) :
    review check_c473d4a755b9_21 e cs = .matchesText ↔ applies check_c473d4a755b9_21 e cs :=
  matches_iff check_c473d4a755b9_21 e cs
example : tests check_c473d4a755b9_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第十九条（节选）　支持物业服务企业发挥贴近住户的优势，增加居家养老服务的有效供给，满足居家老年人多样化养老服务需求。
政策表述与事项
-/
def check_30d928cca349_19 : Rule := ⟨"", [.support], .none, "物业服务企业发挥贴近住户的优势，增加居家养老服务的有效供给，满足居家老年人多样化养老服务需求"⟩
theorem rule_30d928cca349_19 (e : Evidence) (cs : List Claim) :
    review check_30d928cca349_19 e cs = .matchesText ↔ applies check_30d928cca349_19 e cs :=
  matches_iff check_30d928cca349_19 e cs
example : tests check_30d928cca349_19 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第二十一条（节选）　鼓励各类教育机构通过多种形式开展老年教育，在乡镇（街道）居家养老服务中心、社区（村）居家养老服务照料中心等开设老年教育教学点，方便老年人就近学习。
政策表述与事项
-/
def check_30d928cca349_21 : Rule := ⟨"", [.encourage], .none, "各类教育机构通过多种形式开展老年教育，在乡镇（街道）居家养老服务中心、社区（村）居家养老服务照料中心等开设老年教育教学点，方便老年人就近学习"⟩
theorem rule_30d928cca349_21 (e : Evidence) (cs : List Claim) :
    review check_30d928cca349_21 e cs = .matchesText ↔ applies check_30d928cca349_21 e cs :=
  matches_iff check_30d928cca349_21 e cs
example : tests check_30d928cca349_21 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第二十二条（节选）　支持养老服务机构设置家庭养老照护床位，建立家庭养老照护床位服务与机构养老床位服务之间有序互转的评估、运行和监督机制。
政策表述与事项
-/
def check_30d928cca349_22 : Rule := ⟨"", [.support], .none, "养老服务机构设置家庭养老照护床位，建立家庭养老照护床位服务与机构养老床位服务之间有序互转的评估、运行和监督机制"⟩
theorem rule_30d928cca349_22 (e : Evidence) (cs : List Claim) :
    review check_30d928cca349_22 e cs = .matchesText ↔ applies check_30d928cca349_22 e cs :=
  matches_iff check_30d928cca349_22 e cs
example : tests check_30d928cca349_22 =
    [.notStated, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第二十三条（节选）　鼓励、支持企业和社会组织精准对接居家养老服务需求，参与数字化养老服务建设，创新养老服务技术，为老年人居家出行、健康管理和应急处置提供便利。
政策表述与事项
-/
def check_30d928cca349_23 : Rule := ⟨"", [.encourage, .support], .none, "企业和社会组织精准对接居家养老服务需求，参与数字化养老服务建设，创新养老服务技术，为老年人居家出行、健康管理和应急处置提供便利"⟩
theorem rule_30d928cca349_23 (e : Evidence) (cs : List Claim) :
    review check_30d928cca349_23 e cs = .matchesText ↔ applies check_30d928cca349_23 e cs :=
  matches_iff check_30d928cca349_23 e cs
example : tests check_30d928cca349_23 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丽水市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018533baf47e7c73
原文节选
第三十二条（节选）　鼓励商业保险机构提供与长期护理保险相衔接的保险产品，满足老年人个性化照护服务需求。
政策表述与事项
-/
def check_30d928cca349_32 : Rule := ⟨"", [.encourage], .none, "商业保险机构提供与长期护理保险相衔接的保险产品，满足老年人个性化照护服务需求"⟩
theorem rule_30d928cca349_32 (e : Evidence) (cs : List Claim) :
    review check_30d928cca349_32 e cs = .matchesText ↔ applies check_30d928cca349_32 e cs :=
  matches_iff check_30d928cca349_32 e cs
example : tests check_30d928cca349_32 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丽水市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bdabead5a4c85
原文节选
第十九条（节选）　鼓励符合条件的中国共产党党员、人大代表、政协委员以及具有财会、管理、法律等专业知识的人员积极参选业主委员会委员，充分发挥退休老党员、老干部、老职工等的作用。
政策表述与资格
-/
def check_515ba591fc22_19 : Rule := ⟨"", [.encourage], .qualification "符合条件的", "中国共产党党员、人大代表、政协委员以及具有财会、管理、法律等专业知识的人员积极参选业主委员会委员，充分发挥退休老党员、老干部、老职工等的作用"⟩
theorem rule_515ba591fc22_19 (e : Evidence) (cs : List Claim) :
    review check_515ba591fc22_19 e cs = .matchesText ↔ applies check_515ba591fc22_19 e cs :=
  matches_iff check_515ba591fc22_19 e cs
example : tests check_515ba591fc22_19 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .outside, .matchesText, .pending, .pending, .outside, .outside] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第九条（节选）　鼓励高等院校、研究机构、企业、农民专业合作社、行业协会等单位和个人以科研、捐赠、公益活动等形式，参与青田稻鱼共生系统保护利用和稻鱼共生种养模式推广应用。
政策表述与事项
-/
def check_5fe519a4b377_9 : Rule := ⟨"", [.encourage], .none, "高等院校、研究机构、企业、农民专业合作社、行业协会等单位和个人以科研、捐赠、公益活动等形式，参与青田稻鱼共生系统保护利用和稻鱼共生种养模式推广应用"⟩
theorem rule_5fe519a4b377_9 (e : Evidence) (cs : List Claim) :
    review check_5fe519a4b377_9 e cs = .matchesText ↔ applies check_5fe519a4b377_9 e cs :=
  matches_iff check_5fe519a4b377_9 e cs
example : tests check_5fe519a4b377_9 =
    [.matchesText, .notStated, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第十九条（节选）　鼓励和支持高等院校、研究机构、生产经营主体等开展跨学科交叉协作，联合建立科技创新与成果转化机制，开展良种选育、耕作栽培、水产养殖、产品加工等创新技术的研发和推广。
政策表述与事项
-/
def check_5fe519a4b377_19 : Rule := ⟨"", [.encourage, .support], .none, "高等院校、研究机构、生产经营主体等开展跨学科交叉协作，联合建立科技创新与成果转化机制，开展良种选育、耕作栽培、水产养殖、产品加工等创新技术的研发和推广"⟩
theorem rule_5fe519a4b377_19 (e : Evidence) (cs : List Claim) :
    review check_5fe519a4b377_19 e cs = .matchesText ↔ applies check_5fe519a4b377_19 e cs :=
  matches_iff check_5fe519a4b377_19 e cs
example : tests check_5fe519a4b377_19 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第二十二条（节选）　鼓励和支持公民、法人和其他组织开发具有稻鱼文化特色的旅游产品，在经济、文化、科技等活动中使用和推广稻鱼文化旅游品牌。
政策表述与事项
-/
def check_5fe519a4b377_22 : Rule := ⟨"", [.encourage, .support], .none, "公民、法人和其他组织开发具有稻鱼文化特色的旅游产品，在经济、文化、科技等活动中使用和推广稻鱼文化旅游品牌"⟩
theorem rule_5fe519a4b377_22 (e : Evidence) (cs : List Claim) :
    review check_5fe519a4b377_22 e cs = .matchesText ↔ applies check_5fe519a4b377_22 e cs :=
  matches_iff check_5fe519a4b377_22 e cs
example : tests check_5fe519a4b377_22 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

/- 《丽水市青田稻鱼共生系统保护发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194924bed9e24fb
原文节选
第二十五条（节选）　鼓励和支持种植大户、龙头企业、农民专业合作社依法通过租赁、承包、股份合作等方式，发展适度规模经营。
政策表述与事项
-/
def check_5fe519a4b377_25 : Rule := ⟨"", [.encourage, .support], .none, "种植大户、龙头企业、农民专业合作社依法通过租赁、承包、股份合作等方式，发展适度规模经营"⟩
theorem rule_5fe519a4b377_25 (e : Evidence) (cs : List Claim) :
    review check_5fe519a4b377_25 e cs = .matchesText ↔ applies check_5fe519a4b377_25 e cs :=
  matches_iff check_5fe519a4b377_25 e cs
example : tests check_5fe519a4b377_25 =
    [.matchesText, .matchesText, .notStated, .notStated, .matchesText, .notStated, .notStated,
     .matchesText, .matchesText, .matchesText, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
