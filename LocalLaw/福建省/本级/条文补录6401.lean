import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《福建省促进中小企业发展条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf59e3174d63
原文节选
第三十一条（节选）　支持中小企业管理提升，引导中小企业加强财务、安全、节能、环保、用工等管理。
单项政策用词核对
-/
def check_26a4d8af53d9_31 : Rule :=
  ⟨"", "中小企业管理提升，引导中小企业加强财务、安全、节能、环保、用工等管理", .support, none⟩
theorem rule_26a4d8af53d9_31 (e : Evidence) (t : Term) :
    review check_26a4d8af53d9_31 e t = .stated ↔
    e.applies check_26a4d8af53d9_31 = .yes ∧ e.matchesTopic check_26a4d8af53d9_31 = .yes ∧
    (t = check_26a4d8af53d9_31.main ∨ check_26a4d8af53d9_31.paired = some t) :=
  stated_iff check_26a4d8af53d9_31 e t
example : tests check_26a4d8af53d9_31 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省促进闽台职业教育合作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff842b40be
原文节选
第八条（节选）　鼓励在台湾地区具有优势且符合本省发展需求的专业领域开展闽台职业教育合作。
单项政策用词核对
-/
def check_52a10519b3e4_8 : Rule :=
  ⟨"", "在台湾地区具有优势且符合本省发展需求的专业领域开展闽台职业教育合作", .encourage, none⟩
theorem rule_52a10519b3e4_8 (e : Evidence) (t : Term) :
    review check_52a10519b3e4_8 e t = .stated ↔
    e.applies check_52a10519b3e4_8 = .yes ∧ e.matchesTopic check_52a10519b3e4_8 = .yes ∧
    (t = check_52a10519b3e4_8.main ∨ check_52a10519b3e4_8.paired = some t) :=
  stated_iff check_52a10519b3e4_8 e t
example : tests check_52a10519b3e4_8 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省促进首台（套）技术装备推广应用条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f08aa998963b6
原文节选
第十三条（节选）　支持首台（套）技术装备研制人才队伍建设，加强对掌握核心关键技术人才的引进和培养。
单项政策用词核对
-/
def check_adacbab48a8b_13 : Rule :=
  ⟨"", "首台（套）技术装备研制人才队伍建设，加强对掌握核心关键技术人才的引进和培养", .support, none⟩
theorem rule_adacbab48a8b_13 (e : Evidence) (t : Term) :
    review check_adacbab48a8b_13 e t = .stated ↔
    e.applies check_adacbab48a8b_13 = .yes ∧ e.matchesTopic check_adacbab48a8b_13 = .yes ∧
    (t = check_adacbab48a8b_13.main ∨ check_adacbab48a8b_13.paired = some t) :=
  stated_iff check_adacbab48a8b_13 e t
example : tests check_adacbab48a8b_13 =
    [.notStated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省公共文化服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019665b1a38a3dad
原文节选
第十七条（节选）　鼓励和支持公民、法人和其他组织兴建、捐建或者与政府部门合作建设公共文化设施。
两项政策用词核对
-/
def check_21e41f5ac9d3_17 : Rule :=
  ⟨"", "公民、法人和其他组织兴建、捐建或者与政府部门合作建设公共文化设施", .encourage, (some .support)⟩
theorem rule_21e41f5ac9d3_17 (e : Evidence) (t : Term) :
    review check_21e41f5ac9d3_17 e t = .stated ↔
    e.applies check_21e41f5ac9d3_17 = .yes ∧ e.matchesTopic check_21e41f5ac9d3_17 = .yes ∧
    (t = check_21e41f5ac9d3_17.main ∨ check_21e41f5ac9d3_17.paired = some t) :=
  stated_iff check_21e41f5ac9d3_17 e t
example : tests check_21e41f5ac9d3_17 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省固体废物污染环境防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046bce8916ad1
原文节选
第六十一条（节选）　鼓励社会资本参与固体废物循环利用项目建设，积极引导金融机构为符合条件的固体废物循环利用项目提供融资服务。
单项政策用词核对
-/
def check_6ab292aad60d_61 : Rule :=
  ⟨"", "社会资本参与固体废物循环利用项目建设，积极引导金融机构为符合条件的固体废物循环利用项目提供融资服务", .encourage, none⟩
theorem rule_6ab292aad60d_61 (e : Evidence) (t : Term) :
    review check_6ab292aad60d_61 e t = .stated ↔
    e.applies check_6ab292aad60d_61 = .yes ∧ e.matchesTopic check_6ab292aad60d_61 = .yes ∧
    (t = check_6ab292aad60d_61.main ∨ check_6ab292aad60d_61.paired = some t) :=
  stated_iff check_6ab292aad60d_61 e t
example : tests check_6ab292aad60d_61 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a2dcb381e2e1b
原文节选
第十七条（节选）　鼓励在本省的香港特别行政区居民、澳门特别行政区居民、台湾地区居民参加志愿服务活动，并同等享受本条例规定的待遇。
单项政策用词核对
-/
def check_6a930fcade2b_17 : Rule :=
  ⟨"", "在本省的香港特别行政区居民、澳门特别行政区居民、台湾地区居民参加志愿服务活动，并同等享受本条例规定的待遇", .encourage, none⟩
theorem rule_6a930fcade2b_17 (e : Evidence) (t : Term) :
    review check_6a930fcade2b_17 e t = .stated ↔
    e.applies check_6a930fcade2b_17 = .yes ∧ e.matchesTopic check_6a930fcade2b_17 = .yes ∧
    (t = check_6a930fcade2b_17.main ∨ check_6a930fcade2b_17.paired = some t) :=
  stated_iff check_6a930fcade2b_17 e t
example : tests check_6a930fcade2b_17 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省扫除文盲工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612802d16e446f
原文节选
第十条（节选）　鼓励社会力量和个人自愿资助扫除文盲教育，或建立扫除文盲教育基金。
单项政策用词核对
-/
def check_7db38cd1d778_10 : Rule :=
  ⟨"", "社会力量和个人自愿资助扫除文盲教育，或建立扫除文盲教育基金", .encourage, none⟩
theorem rule_7db38cd1d778_10 (e : Evidence) (t : Term) :
    review check_7db38cd1d778_10 e t = .stated ↔
    e.applies check_7db38cd1d778_10 = .yes ∧ e.matchesTopic check_7db38cd1d778_10 = .yes ∧
    (t = check_7db38cd1d778_10.main ∨ check_7db38cd1d778_10.paired = some t) :=
  stated_iff check_7db38cd1d778_10 e t
example : tests check_7db38cd1d778_10 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省文物保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d101718717117e6347
原文节选
第十条（节选）　鼓励和支持符合文物保护法律、法规规定的城市优秀近现代建筑依法申报文物保护单位。
两项政策用词核对
-/
def check_a0463a945a8f_10 : Rule :=
  ⟨"", "符合文物保护法律、法规规定的城市优秀近现代建筑依法申报文物保护单位", .encourage, (some .support)⟩
theorem rule_a0463a945a8f_10 (e : Evidence) (t : Term) :
    review check_a0463a945a8f_10 e t = .stated ↔
    e.applies check_a0463a945a8f_10 = .yes ∧ e.matchesTopic check_a0463a945a8f_10 = .yes ∧
    (t = check_a0463a945a8f_10.main ∨ check_a0463a945a8f_10.paired = some t) :=
  stated_iff check_a0463a945a8f_10 e t
example : tests check_a0463a945a8f_10 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第十九条（节选）　鼓励有条件的企业建立院士专家工作站、博士后科研工作站，吸引高层次人才到企业从事科学技术创新研究。
单项政策用词核对
-/
def check_4463078aba46_19 : Rule :=
  ⟨"", "有条件的企业建立院士专家工作站、博士后科研工作站，吸引高层次人才到企业从事科学技术创新研究", .encourage, none⟩
theorem rule_4463078aba46_19 (e : Evidence) (t : Term) :
    review check_4463078aba46_19 e t = .stated ↔
    e.applies check_4463078aba46_19 = .yes ∧ e.matchesTopic check_4463078aba46_19 = .yes ∧
    (t = check_4463078aba46_19.main ∨ check_4463078aba46_19.paired = some t) :=
  stated_iff check_4463078aba46_19 e t
example : tests check_4463078aba46_19 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807ba324997
原文节选
第四十二条（节选）　鼓励、支持台湾同胞投资高新技术园区，台湾同胞投资的高新技术园区同等享受政府投资的相应园区的优惠待遇。
两项政策用词核对
-/
def check_4463078aba46_42 : Rule :=
  ⟨"", "台湾同胞投资高新技术园区，台湾同胞投资的高新技术园区同等享受政府投资的相应园区的优惠待遇", .encourage, (some .support)⟩
theorem rule_4463078aba46_42 (e : Evidence) (t : Term) :
    review check_4463078aba46_42 e t = .stated ↔
    e.applies check_4463078aba46_42 = .yes ∧ e.matchesTopic check_4463078aba46_42 = .yes ∧
    (t = check_4463078aba46_42.main ∨ check_4463078aba46_42.paired = some t) :=
  stated_iff check_4463078aba46_42 e t
example : tests check_4463078aba46_42 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省遗体和器官捐献条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877643a3558
原文节选
第十三条（节选）　提倡捐献人随身携带捐献卡。
单项政策用词核对
-/
def check_4c08378a8bc7_13 : Rule :=
  ⟨"", "捐献人随身携带捐献卡", .promote, none⟩
theorem rule_4c08378a8bc7_13 (e : Evidence) (t : Term) :
    review check_4c08378a8bc7_13 e t = .stated ↔
    e.applies check_4c08378a8bc7_13 = .yes ∧ e.matchesTopic check_4c08378a8bc7_13 = .yes ∧
    (t = check_4c08378a8bc7_13.main ∨ check_4c08378a8bc7_13.paired = some t) :=
  stated_iff check_4c08378a8bc7_13 e t
example : tests check_4c08378a8bc7_13 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省防震减灾条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd00fbf54bfd
原文节选
第四十四条（节选）　鼓励开展闽台地震信息交流，组织、引导闽台赈灾人员、资金、物资、技术参与震后应急救援和灾后恢复重建等互助活动。
单项政策用词核对
-/
def check_184ed64d7549_44 : Rule :=
  ⟨"", "开展闽台地震信息交流，组织、引导闽台赈灾人员、资金、物资、技术参与震后应急救援和灾后恢复重建等互助活动", .encourage, none⟩
theorem rule_184ed64d7549_44 (e : Evidence) (t : Term) :
    review check_184ed64d7549_44 e t = .stated ↔
    e.applies check_184ed64d7549_44 = .yes ∧ e.matchesTopic check_184ed64d7549_44 = .yes ∧
    (t = check_184ed64d7549_44.main ∨ check_184ed64d7549_44.paired = some t) :=
  stated_iff check_184ed64d7549_44 e t
example : tests check_184ed64d7549_44 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《福建省高质量充分就业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b43b47cd742bb
原文节选
第四十五条（节选）　鼓励港澳台侨、留学回国人员来闽就业创业，共享发展机会，享受就业创业政策和服务。
单项政策用词核对
-/
def check_b5b6bf305be7_45 : Rule :=
  ⟨"", "港澳台侨、留学回国人员来闽就业创业，共享发展机会，享受就业创业政策和服务", .encourage, none⟩
theorem rule_b5b6bf305be7_45 (e : Evidence) (t : Term) :
    review check_b5b6bf305be7_45 e t = .stated ↔
    e.applies check_b5b6bf305be7_45 = .yes ∧ e.matchesTopic check_b5b6bf305be7_45 = .yes ∧
    (t = check_b5b6bf305be7_45.main ∨ check_b5b6bf305be7_45.paired = some t) :=
  stated_iff check_b5b6bf305be7_45 e t
example : tests check_b5b6bf305be7_45 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
