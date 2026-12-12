import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《中国（云南）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=ff808181987f0dd7019897e238250bc3
原文节选
第三十五条（节选）　鼓励在自贸试验区依法设立各类金融机构及分支机构，建立跨境产品研发、跨境结算、灾备、数据等后台运营基地，强化国际金融服务功能。
单项政策用词核对
-/
def check_91637a509686_35 : Rule :=
  ⟨"", "在自贸试验区依法设立各类金融机构及分支机构，建立跨境产品研发、跨境结算、灾备、数据等后台运营基地，强化国际金融服务功能", .encourage, none⟩
theorem rule_91637a509686_35 (e : Evidence) (t : Term) :
    review check_91637a509686_35 e t = .stated ↔
    e.applies check_91637a509686_35 = .yes ∧ e.matchesTopic check_91637a509686_35 = .yes ∧
    (t = check_91637a509686_35.main ∨ check_91637a509686_35.paired = some t) :=
  stated_iff check_91637a509686_35 e t
example : tests check_91637a509686_35 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省促进民族自治地方科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192940c673a35bf
原文节选
第二十一条（节选）　鼓励国有大中型企业、科研院所、大专院校等单位和个人以多种形式到县乡企业从事技术开发、技术承包、技术咨询、信息服务，并享受有关优惠政策。
单项政策用词核对
-/
def check_7a5747c9611a_21 : Rule :=
  ⟨"", "国有大中型企业、科研院所、大专院校等单位和个人以多种形式到县乡企业从事技术开发、技术承包、技术咨询、信息服务，并享受有关优惠政策", .encourage, none⟩
theorem rule_7a5747c9611a_21 (e : Evidence) (t : Term) :
    review check_7a5747c9611a_21 e t = .stated ↔
    e.applies check_7a5747c9611a_21 = .yes ∧ e.matchesTopic check_7a5747c9611a_21 = .yes ∧
    (t = check_7a5747c9611a_21.main ∨ check_7a5747c9611a_21.paired = some t) :=
  stated_iff check_7a5747c9611a_21 e t
example : tests check_7a5747c9611a_21 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省农作物种子条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d670d3639645e
原文节选
第三十八条（节选）　鼓励种子企业依法引进国内外先进育制种技术、优势种质资源和种业高端人才，加强与国内外种子企业的技术交流合作。
单项政策用词核对
-/
def check_013ccef456ad_38 : Rule :=
  ⟨"", "种子企业依法引进国内外先进育制种技术、优势种质资源和种业高端人才，加强与国内外种子企业的技术交流合作", .encourage, none⟩
theorem rule_013ccef456ad_38 (e : Evidence) (t : Term) :
    review check_013ccef456ad_38 e t = .stated ↔
    e.applies check_013ccef456ad_38 = .yes ∧ e.matchesTopic check_013ccef456ad_38 = .yes ∧
    (t = check_013ccef456ad_38.main ∨ check_013ccef456ad_38.paired = some t) :=
  stated_iff check_013ccef456ad_38 e t
example : tests check_013ccef456ad_38 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d43017682e09ecf0ed9
原文节选
第十六条（节选）　鼓励居民委员会、村民委员会将家庭美德和反家庭暴力相关内容纳入居民公约、村规民约，引导居民、村民建设文明家庭。
单项政策用词核对
-/
def check_169c35ea7c19_16 : Rule :=
  ⟨"", "居民委员会、村民委员会将家庭美德和反家庭暴力相关内容纳入居民公约、村规民约，引导居民、村民建设文明家庭", .encourage, none⟩
theorem rule_169c35ea7c19_16 (e : Evidence) (t : Term) :
    review check_169c35ea7c19_16 e t = .stated ↔
    e.applies check_169c35ea7c19_16 = .yes ∧ e.matchesTopic check_169c35ea7c19_16 = .yes ∧
    (t = check_169c35ea7c19_16.main ∨ check_169c35ea7c19_16.paired = some t) :=
  stated_iff check_169c35ea7c19_16 e t
example : tests check_169c35ea7c19_16 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省国家通用语言文字条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d6b82915b0
原文节选
第十四条（节选）　提倡城乡居民学习和使用普通话。
单项政策用词核对
-/
def check_9425964b76fa_14 : Rule :=
  ⟨"", "城乡居民学习和使用普通话", .promote, none⟩
theorem rule_9425964b76fa_14 (e : Evidence) (t : Term) :
    review check_9425964b76fa_14 e t = .stated ↔
    e.applies check_9425964b76fa_14 = .yes ∧ e.matchesTopic check_9425964b76fa_14 = .yes ∧
    (t = check_9425964b76fa_14.main ∨ check_9425964b76fa_14.paired = some t) :=
  stated_iff check_9425964b76fa_14 e t
example : tests check_9425964b76fa_14 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13806c4530999
原文节选
第七条（节选）　鼓励和支持高等院校、科研院所、企业等开展大气环境保护科学技术、大气污染成因和防治对策等研究，推广应用先进的大气污染防治技术，开展相关科学技术交流和合作。
两项政策用词核对
-/
def check_7174976d2d29_7 : Rule :=
  ⟨"", "高等院校、科研院所、企业等开展大气环境保护科学技术、大气污染成因和防治对策等研究，推广应用先进的大气污染防治技术，开展相关科学技术交流和合作", .encourage, (some .support)⟩
theorem rule_7174976d2d29_7 (e : Evidence) (t : Term) :
    review check_7174976d2d29_7 e t = .stated ↔
    e.applies check_7174976d2d29_7 = .yes ∧ e.matchesTopic check_7174976d2d29_7 = .yes ∧
    (t = check_7174976d2d29_7.main ∨ check_7174976d2d29_7.paired = some t) :=
  stated_iff check_7174976d2d29_7 e t
example : tests check_7174976d2d29_7 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省慈善事业促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a01d2d7a3636a9
原文节选
第九条（节选）　鼓励和支持慈善组织根据需要成立区域性慈善行业组织。
两项政策用词核对
-/
def check_df51939f6279_9 : Rule :=
  ⟨"", "慈善组织根据需要成立区域性慈善行业组织", .encourage, (some .support)⟩
theorem rule_df51939f6279_9 (e : Evidence) (t : Term) :
    review check_df51939f6279_9 e t = .stated ↔
    e.applies check_df51939f6279_9 = .yes ∧ e.matchesTopic check_df51939f6279_9 = .yes ∧
    (t = check_df51939f6279_9.main ∨ check_df51939f6279_9.paired = some t) :=
  stated_iff check_df51939f6279_9 e t
example : tests check_df51939f6279_9 =
    [.stated, .stated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省殡葬管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288efaca4547
原文节选
第十六条（节选）　提倡骨灰、遗体采取深埋不留坟头、树葬等不占土地或者少占土地的方式安葬。
单项政策用词核对
-/
def check_4491ad461c80_16 : Rule :=
  ⟨"", "骨灰、遗体采取深埋不留坟头、树葬等不占土地或者少占土地的方式安葬", .promote, none⟩
theorem rule_4491ad461c80_16 (e : Evidence) (t : Term) :
    review check_4491ad461c80_16 e t = .stated ↔
    e.applies check_4491ad461c80_16 = .yes ∧ e.matchesTopic check_4491ad461c80_16 = .yes ∧
    (t = check_4491ad461c80_16.main ∨ check_4491ad461c80_16.paired = some t) :=
  stated_iff check_4491ad461c80_16 e t
example : tests check_4491ad461c80_16 =
    [.notStated, .notStated, .notStated, .stated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省野生植物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fb5eaa36f2e53
原文节选
第十八条（节选）　鼓励开展野生植物人工培植的科学研究及成果应用，壮大人工培植种群，减少对野生植物资源的利用依赖。
单项政策用词核对
-/
def check_e51433ff7a1e_18 : Rule :=
  ⟨"", "开展野生植物人工培植的科学研究及成果应用，壮大人工培植种群，减少对野生植物资源的利用依赖", .encourage, none⟩
theorem rule_e51433ff7a1e_18 (e : Evidence) (t : Term) :
    review check_e51433ff7a1e_18 e t = .stated ↔
    e.applies check_e51433ff7a1e_18 = .yes ∧ e.matchesTopic check_e51433ff7a1e_18 = .yes ∧
    (t = check_e51433ff7a1e_18.main ∨ check_e51433ff7a1e_18.paired = some t) :=
  stated_iff check_e51433ff7a1e_18 e t
example : tests check_e51433ff7a1e_18 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《云南省阳宗海保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a1380c6af42733
原文节选
第五十条（节选）　鼓励社会力量以资金、技术、知识产权等形式，参与植树造林、湿地建设等改善流域生态环境的工作。
单项政策用词核对
-/
def check_a6c1c93fcfac_50 : Rule :=
  ⟨"", "社会力量以资金、技术、知识产权等形式，参与植树造林、湿地建设等改善流域生态环境的工作", .encourage, none⟩
theorem rule_a6c1c93fcfac_50 (e : Evidence) (t : Term) :
    review check_a6c1c93fcfac_50 e t = .stated ↔
    e.applies check_a6c1c93fcfac_50 = .yes ∧ e.matchesTopic check_a6c1c93fcfac_50 = .yes ∧
    (t = check_a6c1c93fcfac_50.main ∨ check_a6c1c93fcfac_50.paired = some t) :=
  stated_iff check_a6c1c93fcfac_50 e t
example : tests check_a6c1c93fcfac_50 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
