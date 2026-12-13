import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第四条（节选）　辅警按照职责分为勤务辅警和文职辅警。
地方办理机关、事项与适用对象
-/
-- 核对按职责分列的法定类别。第一项取「辅警」这类主体或条件，第二项取「勤务辅警」这类对应事项。
def listedPair_27ae4f0e088d_4 (scope item : String) : Bool :=
  (["辅警"] : List String).contains scope && (["勤务辅警", "文职辅警"] : List String).contains item
theorem rule_27ae4f0e088d_4 (s i : String) :
    listedPair_27ae4f0e088d_4 s i = true ↔ s ∈ (["辅警"] : List String) ∧ i ∈ (["勤务辅警", "文职辅警"] : List String) := by
  simp only [listedPair_27ae4f0e088d_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_27ae4f0e088d_4 "辅警" "勤务辅警" = true := by decide
example : listedPair_27ae4f0e088d_4 "辅警" "文职辅警" = true := by decide
example : listedPair_27ae4f0e088d_4 "辅警" "未列事项" = false := by decide
example : listedPair_27ae4f0e088d_4 "未列对象" "文职辅警" = false := by decide

/- 《浙江省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752a26b6fc02ce
原文节选
第三条（节选）　农村集体资产是农业合作化和农民群众劳动积累的成果，承担稳定与完善统分结合的双层经营体制、发展农村集体经济、增加农民收入、促进共同富裕等功能。
地方办理机关、事项与适用对象
-/
-- 仅列原条明示的部分经济社会功能。第一项取「农村集体资产」这类主体或条件，第二项取「发展农村集体经济」这类对应事项。
def listedPair_5d5bd3105c82_3 (scope item : String) : Bool :=
  (["农村集体资产"] : List String).contains scope && (["发展农村集体经济", "增加农民收入", "促进共同富裕"] : List String).contains item
theorem rule_5d5bd3105c82_3 (s i : String) :
    listedPair_5d5bd3105c82_3 s i = true ↔ s ∈ (["农村集体资产"] : List String) ∧ i ∈ (["发展农村集体经济", "增加农民收入", "促进共同富裕"] : List String) := by
  simp only [listedPair_5d5bd3105c82_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_5d5bd3105c82_3 "农村集体资产" "发展农村集体经济" = true := by decide
example : listedPair_5d5bd3105c82_3 "农村集体资产" "促进共同富裕" = true := by decide
example : listedPair_5d5bd3105c82_3 "农村集体资产" "未列事项" = false := by decide
example : listedPair_5d5bd3105c82_3 "未列对象" "促进共同富裕" = false := by decide

/- 《浙江省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301752efd16ec014a
原文节选
第十四条（节选）　劳动保障监察采取日常巡视检查、书面审查、专项检查、举报投诉调查等形式。
地方办理机关、事项与适用对象
-/
-- 核对明列的监察方式。第一项取「劳动保障监察」这类主体或条件，第二项取「日常巡视检查」这类对应事项。
def listedPair_6dd90267e2bc_14 (scope item : String) : Bool :=
  (["劳动保障监察"] : List String).contains scope && (["日常巡视检查", "书面审查", "专项检查", "举报投诉调查"] : List String).contains item
theorem rule_6dd90267e2bc_14 (s i : String) :
    listedPair_6dd90267e2bc_14 s i = true ↔ s ∈ (["劳动保障监察"] : List String) ∧ i ∈ (["日常巡视检查", "书面审查", "专项检查", "举报投诉调查"] : List String) := by
  simp only [listedPair_6dd90267e2bc_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6dd90267e2bc_14 "劳动保障监察" "日常巡视检查" = true := by decide
example : listedPair_6dd90267e2bc_14 "劳动保障监察" "举报投诉调查" = true := by decide
example : listedPair_6dd90267e2bc_14 "劳动保障监察" "未列事项" = false := by decide
example : listedPair_6dd90267e2bc_14 "未列对象" "举报投诉调查" = false := by decide

/- 《浙江省发展规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcda7c9e928fd
原文节选
第十二条（节选）　区域规划主要以发展规划确定的重点地区、跨行政区域且经济社会活动联系紧密的连片区域以及承担重大战略任务的特定区域为对象编制。
地方办理机关、事项与适用对象
-/
-- 核对主要编制对象，保留连片区域的完整限定。第一项取「区域规划」这类主体或条件，第二项取「发展规划确定的重点地区」这类对应事项。
def listedPair_df5b44209454_12 (scope item : String) : Bool :=
  (["区域规划"] : List String).contains scope && (["发展规划确定的重点地区", "跨行政区域且经济社会活动联系紧密的连片区域", "承担重大战略任务的特定区域"] : List String).contains item
theorem rule_df5b44209454_12 (s i : String) :
    listedPair_df5b44209454_12 s i = true ↔ s ∈ (["区域规划"] : List String) ∧ i ∈ (["发展规划确定的重点地区", "跨行政区域且经济社会活动联系紧密的连片区域", "承担重大战略任务的特定区域"] : List String) := by
  simp only [listedPair_df5b44209454_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_df5b44209454_12 "区域规划" "发展规划确定的重点地区" = true := by decide
example : listedPair_df5b44209454_12 "区域规划" "承担重大战略任务的特定区域" = true := by decide
example : listedPair_df5b44209454_12 "区域规划" "未列事项" = false := by decide
example : listedPair_df5b44209454_12 "未列对象" "承担重大战略任务的特定区域" = false := by decide

/- 《浙江省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c2a031b6e
原文节选
第二十九条（节选）　土地监察人员应恪守职责，秉公办事，清正廉洁，严格执法。
地方办理机关、事项与适用对象
-/
-- 仅核对应履行的各项职业要求。第一项取「土地监察人员」这类主体或条件，第二项取「恪守职责」这类对应事项。
def listedPair_148161758c79_29 (scope item : String) : Bool :=
  (["土地监察人员"] : List String).contains scope && (["恪守职责", "秉公办事", "清正廉洁", "严格执法"] : List String).contains item
theorem rule_148161758c79_29 (s i : String) :
    listedPair_148161758c79_29 s i = true ↔ s ∈ (["土地监察人员"] : List String) ∧ i ∈ (["恪守职责", "秉公办事", "清正廉洁", "严格执法"] : List String) := by
  simp only [listedPair_148161758c79_29, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_148161758c79_29 "土地监察人员" "恪守职责" = true := by decide
example : listedPair_148161758c79_29 "土地监察人员" "严格执法" = true := by decide
example : listedPair_148161758c79_29 "土地监察人员" "未列事项" = false := by decide
example : listedPair_148161758c79_29 "未列对象" "严格执法" = false := by decide

/- 《浙江省失业保险条例》
https://flk.npc.gov.cn/detail?id=ff808181822581440182680ce0eb55e1
原文节选
第七条（节选）　失业保险基金由设区的市本级、县（市）分别统筹，并逐步实现省级统筹。
地方办理机关、事项与适用对象
-/
-- 分开核对分别统筹的层次，不把省级统筹目标当作已实现。第一项取「失业保险基金」这类主体或条件，第二项取「设区的市本级」这类对应事项。
def listedPair_42b2993ab379_7 (scope item : String) : Bool :=
  (["失业保险基金"] : List String).contains scope && (["设区的市本级", "县（市）"] : List String).contains item
theorem rule_42b2993ab379_7 (s i : String) :
    listedPair_42b2993ab379_7 s i = true ↔ s ∈ (["失业保险基金"] : List String) ∧ i ∈ (["设区的市本级", "县（市）"] : List String) := by
  simp only [listedPair_42b2993ab379_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_42b2993ab379_7 "失业保险基金" "设区的市本级" = true := by decide
example : listedPair_42b2993ab379_7 "失业保险基金" "县（市）" = true := by decide
example : listedPair_42b2993ab379_7 "失业保险基金" "未列事项" = false := by decide
example : listedPair_42b2993ab379_7 "未列对象" "县（市）" = false := by decide

/- 《浙江省妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a060f8e4584485
原文节选
第三十七条（节选）　妇女在农村集体经济组织成员身份确认、土地承包经营、集体经济组织收益分配、土地征收补偿安置或者征用补偿以及宅基地使用等方面，享有与男子平等的权利。
地方办理机关、事项与适用对象
-/
-- 限农村集体经济组织中与男子享有平等权利的事项。第一项取「妇女」这类主体或条件，第二项取「成员身份确认」这类对应事项。
def listedPair_a5c2b52a8d2a_37 (scope item : String) : Bool :=
  (["妇女"] : List String).contains scope && (["成员身份确认", "土地承包经营", "集体经济组织收益分配", "土地征收补偿安置", "征用补偿", "宅基地使用"] : List String).contains item
theorem rule_a5c2b52a8d2a_37 (s i : String) :
    listedPair_a5c2b52a8d2a_37 s i = true ↔ s ∈ (["妇女"] : List String) ∧ i ∈ (["成员身份确认", "土地承包经营", "集体经济组织收益分配", "土地征收补偿安置", "征用补偿", "宅基地使用"] : List String) := by
  simp only [listedPair_a5c2b52a8d2a_37, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a5c2b52a8d2a_37 "妇女" "成员身份确认" = true := by decide
example : listedPair_a5c2b52a8d2a_37 "妇女" "宅基地使用" = true := by decide
example : listedPair_a5c2b52a8d2a_37 "妇女" "未列事项" = false := by decide
example : listedPair_a5c2b52a8d2a_37 "未列对象" "宅基地使用" = false := by decide

/- 《浙江省社会养老服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817c92df1f017ca1c2c5d97b60
原文节选
第三十一条（节选）　养老机构内设医疗机构的医师、护士、康复技师等卫生专业技术人员，在执业资格、注册考核、专业技术职务评聘等方面，执行与医疗机构同类专业技术人员相同的政策。
地方办理机关、事项与适用对象
-/
-- 养老机构内设医疗机构的明列人员在同类岗位适用的同等政策。第一项取「医师」这类主体或条件，第二项取「执业资格」这类对应事项。
def listedPair_cc537830a43c_31 (scope item : String) : Bool :=
  (["医师", "护士", "康复技师"] : List String).contains scope && (["执业资格", "注册考核", "专业技术职务评聘"] : List String).contains item
theorem rule_cc537830a43c_31 (s i : String) :
    listedPair_cc537830a43c_31 s i = true ↔ s ∈ (["医师", "护士", "康复技师"] : List String) ∧ i ∈ (["执业资格", "注册考核", "专业技术职务评聘"] : List String) := by
  simp only [listedPair_cc537830a43c_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cc537830a43c_31 "医师" "执业资格" = true := by decide
example : listedPair_cc537830a43c_31 "康复技师" "专业技术职务评聘" = true := by decide
example : listedPair_cc537830a43c_31 "医师" "未列事项" = false := by decide
example : listedPair_cc537830a43c_31 "未列对象" "专业技术职务评聘" = false := by decide

/- 《浙江省职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c144f1b60
原文节选
第二十二条（节选）　基本养老保险基金免征税、费。
地方办理机关、事项与适用对象
-/
-- 明列的免征项目。第一项取「基本养老保险基金」这类主体或条件，第二项取「税」这类对应事项。
def listedPair_e81b1a594a42_22 (scope item : String) : Bool :=
  (["基本养老保险基金"] : List String).contains scope && (["税", "费"] : List String).contains item
theorem rule_e81b1a594a42_22 (s i : String) :
    listedPair_e81b1a594a42_22 s i = true ↔ s ∈ (["基本养老保险基金"] : List String) ∧ i ∈ (["税", "费"] : List String) := by
  simp only [listedPair_e81b1a594a42_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e81b1a594a42_22 "基本养老保险基金" "税" = true := by decide
example : listedPair_e81b1a594a42_22 "基本养老保险基金" "费" = true := by decide
example : listedPair_e81b1a594a42_22 "基本养老保险基金" "未列事项" = false := by decide
example : listedPair_e81b1a594a42_22 "未列对象" "费" = false := by decide

end LocalLaw.Supplement
