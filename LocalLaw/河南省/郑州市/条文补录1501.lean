import LocalLaw.Directions

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《郑州商代都城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cd4105938bf
原文节选
第二十一条（节选）　鼓励和支持高等院校、科研机构和专家学者等深入挖掘郑州商代都城遗址的文化内涵和时代价值。
鼓励与支持事项
-/
def check_842378fc4b13_21 : Rule := ⟨.both, "", none, "高等院校、科研机构和专家学者等深入挖掘郑州商代都城遗址的文化内涵和时代价值"⟩
theorem rule_842378fc4b13_21 (e : Evidence) (c : Claim) :
    review check_842378fc4b13_21 e c = .matchesText ↔ applies check_842378fc4b13_21 e c :=
  matches_iff check_842378fc4b13_21 e c
example : tests check_842378fc4b13_21 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市专利促进和保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81b0141c16b0
原文节选
第九条（节选）　鼓励个人进行发明创造、申请专利。
鼓励事项
-/
def check_9e9baa383560_9 : Rule := ⟨.encourage, "", none, "个人进行发明创造、申请专利"⟩
theorem rule_9e9baa383560_9 (e : Evidence) (c : Claim) :
    review check_9e9baa383560_9 e c = .matchesText ↔ applies check_9e9baa383560_9 e c :=
  matches_iff check_9e9baa383560_9 e c
example : tests check_9e9baa383560_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市中医药发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b9cce03da359c
原文节选
第二十六条（节选）　支持社会力量举办中医养生保健机构。
支持事项
-/
def check_43a6e3d02a74_26 : Rule := ⟨.support, "", none, "社会力量举办中医养生保健机构"⟩
theorem rule_43a6e3d02a74_26 (e : Evidence) (c : Claim) :
    review check_43a6e3d02a74_26 e c = .matchesText ↔ applies check_43a6e3d02a74_26 e c :=
  matches_iff check_43a6e3d02a74_26 e c
example : tests check_43a6e3d02a74_26 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市企业职工基本养老保险条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8b6b9007ec9
原文节选
第五条（节选）　鼓励符合条件的用人单位为职工建立企业年金。
鼓励事项
-/
def check_4f0a86bc985c_5 : Rule := ⟨.encourage, "", some "符合条件的", "用人单位为职工建立企业年金"⟩
theorem rule_4f0a86bc985c_5 (e : Evidence) (c : Claim) :
    review check_4f0a86bc985c_5 e c = .matchesText ↔ applies check_4f0a86bc985c_5 e c :=
  matches_iff check_4f0a86bc985c_5 e c
example : tests check_4f0a86bc985c_5 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .outside, .pending,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第十四条（节选）　鼓励社会资本参与会展项目运营、会展场馆及其配套设施建设。
鼓励事项
-/
def check_a8758115b564_14 : Rule := ⟨.encourage, "", none, "社会资本参与会展项目运营、会展场馆及其配套设施建设"⟩
theorem rule_a8758115b564_14 (e : Evidence) (c : Claim) :
    review check_a8758115b564_14 e c = .matchesText ↔ applies check_a8758115b564_14 e c :=
  matches_iff check_a8758115b564_14 e c
example : tests check_a8758115b564_14 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市会展业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01858131e49b0a11
原文节选
第十五条（节选）　鼓励组建具有区域和国际竞争力的大型会展企业。
鼓励事项
-/
def check_a8758115b564_15 : Rule := ⟨.encourage, "", none, "组建具有区域和国际竞争力的大型会展企业"⟩
theorem rule_a8758115b564_15 (e : Evidence) (c : Claim) :
    review check_a8758115b564_15 e c = .matchesText ↔ applies check_a8758115b564_15 e c :=
  matches_iff check_a8758115b564_15 e c
example : tests check_a8758115b564_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第十五条（节选）　鼓励租赁当事人投保租赁住房财产保险和人身意外保险。
鼓励事项
-/
def check_607d4feb01b4_15 : Rule := ⟨.encourage, "", none, "租赁当事人投保租赁住房财产保险和人身意外保险"⟩
theorem rule_607d4feb01b4_15 (e : Evidence) (c : Claim) :
    review check_607d4feb01b4_15 e c = .matchesText ↔ applies check_607d4feb01b4_15 e c :=
  matches_iff check_607d4feb01b4_15 e c
example : tests check_607d4feb01b4_15 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市住房租赁管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0809a43311243
原文节选
第三十一条（节选）　鼓励商业银行为租赁住房建设和运营提供期限匹配、利率适当、风险可控、商业可持续的信贷产品和服务。
鼓励事项
-/
def check_607d4feb01b4_31 : Rule := ⟨.encourage, "", none, "商业银行为租赁住房建设和运营提供期限匹配、利率适当、风险可控、商业可持续的信贷产品和服务"⟩
theorem rule_607d4feb01b4_31 (e : Evidence) (c : Claim) :
    review check_607d4feb01b4_31 e c = .matchesText ↔ applies check_607d4feb01b4_31 e c :=
  matches_iff check_607d4feb01b4_31 e c
example : tests check_607d4feb01b4_31 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市医疗卫生设施规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a81affd6116a5
原文节选
第十七条（节选）　鼓励和支持社会资本投资建设各类医疗设施。
鼓励与支持事项
-/
def check_2313719bf8cc_17 : Rule := ⟨.both, "", none, "社会资本投资建设各类医疗设施"⟩
theorem rule_2313719bf8cc_17 (e : Evidence) (c : Claim) :
    review check_2313719bf8cc_17 e c = .matchesText ↔ applies check_2313719bf8cc_17 e c :=
  matches_iff check_2313719bf8cc_17 e c
example : tests check_2313719bf8cc_17 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市古树名木及古树后备资源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d4c417e017d5065a76f0a87
原文节选
第七条（节选）　鼓励单位和个人以公益宣传、科普教育、志愿服务、认领养护等形式参与古树名木及古树后备资源保护活动。
鼓励事项
-/
def check_c7ab1e3d7b23_7 : Rule := ⟨.encourage, "", none, "单位和个人以公益宣传、科普教育、志愿服务、认领养护等形式参与古树名木及古树后备资源保护活动"⟩
theorem rule_c7ab1e3d7b23_7 (e : Evidence) (c : Claim) :
    review check_c7ab1e3d7b23_7 e c = .matchesText ↔ applies check_c7ab1e3d7b23_7 e c :=
  matches_iff check_c7ab1e3d7b23_7 e c
example : tests check_c7ab1e3d7b23_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市中小学校幼儿园规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174c34a4fcb014a
原文节选
第十三条（节选）　鼓励开发建设单位配套建设中小学校。
鼓励事项
-/
def check_8967444abba4_13 : Rule := ⟨.encourage, "", none, "开发建设单位配套建设中小学校"⟩
theorem rule_8967444abba4_13 (e : Evidence) (c : Claim) :
    review check_8967444abba4_13 e c = .matchesText ↔ applies check_8967444abba4_13 e c :=
  matches_iff check_8967444abba4_13 e c
example : tests check_8967444abba4_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第六条（节选）　鼓励社会资本、外资投资城市公共供水。
鼓励事项
-/
def check_9ce0e58db64b_6 : Rule := ⟨.encourage, "", none, "社会资本、外资投资城市公共供水"⟩
theorem rule_9ce0e58db64b_6 (e : Evidence) (c : Claim) :
    review check_9ce0e58db64b_6 e c = .matchesText ↔ applies check_9ce0e58db64b_6 e c :=
  matches_iff check_9ce0e58db64b_6 e c
example : tests check_9ce0e58db64b_6 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市供水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01745717badc13e8
原文节选
第十条（节选）　鼓励采取企业自筹、社会融资等多种方式筹集城市供水设施建设、更新改造资金。
鼓励事项
-/
def check_9ce0e58db64b_10 : Rule := ⟨.encourage, "", none, "采取企业自筹、社会融资等多种方式筹集城市供水设施建设、更新改造资金"⟩
theorem rule_9ce0e58db64b_10 (e : Evidence) (c : Claim) :
    review check_9ce0e58db64b_10 e c = .matchesText ↔ applies check_9ce0e58db64b_10 e c :=
  matches_iff check_9ce0e58db64b_10 e c
example : tests check_9ce0e58db64b_10 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601930955368c5fd9
原文节选
第七条（节选）　鼓励单位和个人以投资、捐资、认养等方式参与城市园林绿化建设和养护工作。
鼓励事项
-/
def check_69f5f8104f3f_7 : Rule := ⟨.encourage, "", none, "单位和个人以投资、捐资、认养等方式参与城市园林绿化建设和养护工作"⟩
theorem rule_69f5f8104f3f_7 (e : Evidence) (c : Claim) :
    review check_69f5f8104f3f_7 e c = .matchesText ↔ applies check_69f5f8104f3f_7 e c :=
  matches_iff check_69f5f8104f3f_7 e c
example : tests check_69f5f8104f3f_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080accc751ff6
原文节选
第四十五条（节选）　鼓励、支持沿街单位内部厕所对外开放使用。
鼓励与支持事项
-/
def check_6c397e3ba8c3_45 : Rule := ⟨.both, "", none, "沿街单位内部厕所对外开放使用"⟩
theorem rule_6c397e3ba8c3_45 (e : Evidence) (c : Claim) :
    review check_6c397e3ba8c3_45 e c = .matchesText ↔ applies check_6c397e3ba8c3_45 e c :=
  matches_iff check_6c397e3ba8c3_45 e c
example : tests check_6c397e3ba8c3_45 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市城市房地产开发经营管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d902f117e6
原文节选
第十三条（节选）　鼓励房地产开发企业参加房屋质量保险。
鼓励事项
-/
def check_5ff23682b654_13 : Rule := ⟨.encourage, "", none, "房地产开发企业参加房屋质量保险"⟩
theorem rule_5ff23682b654_13 (e : Evidence) (c : Claim) :
    review check_5ff23682b654_13 e c = .matchesText ↔ applies check_5ff23682b654_13 e c :=
  matches_iff check_5ff23682b654_13 e c
example : tests check_5ff23682b654_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市建设工程施工安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ac0446758d
原文节选
第八条（节选）　鼓励开展建设工程施工安全科技创新和先进技术的推广应用。
鼓励事项
-/
def check_679eae8673c3_8 : Rule := ⟨.encourage, "", none, "开展建设工程施工安全科技创新和先进技术的推广应用"⟩
theorem rule_679eae8673c3_8 (e : Evidence) (c : Claim) :
    review check_679eae8673c3_8 e c = .matchesText ↔ applies check_679eae8673c3_8 e c :=
  matches_iff check_679eae8673c3_8 e c
example : tests check_679eae8673c3_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb760185815157280ade
原文节选
第八条（节选）　鼓励单位和个人对危害房屋使用安全的行为进行举报、投诉。
鼓励事项
-/
def check_46296775661d_8 : Rule := ⟨.encourage, "", none, "单位和个人对危害房屋使用安全的行为进行举报、投诉"⟩
theorem rule_46296775661d_8 (e : Evidence) (c : Claim) :
    review check_46296775661d_8 e c = .matchesText ↔ applies check_46296775661d_8 e c :=
  matches_iff check_46296775661d_8 e c
example : tests check_46296775661d_8 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017ed8ea25fd1f7e
原文节选
第九条（节选）　鼓励、支持单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明行为促进工作。
鼓励与支持事项
-/
def check_e743afd45c70_9 : Rule := ⟨.both, "", none, "单位和个人以提供资金、技术、劳动力、智力成果、媒介资源等方式参与文明行为促进工作"⟩
theorem rule_e743afd45c70_9 (e : Evidence) (c : Claim) :
    review check_e743afd45c70_9 e c = .matchesText ↔ applies check_e743afd45c70_9 e c :=
  matches_iff check_e743afd45c70_9 e c
example : tests check_e743afd45c70_9 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市极端天气应对条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed88c70231e19
原文节选
第六条（节选）　鼓励和支持公益性社会组织、志愿者队伍有序参与极端天气应急演练、灾情收集、灾害救援、灾后重建等活动。
鼓励与支持事项
-/
def check_9eb365395497_6 : Rule := ⟨.both, "", none, "公益性社会组织、志愿者队伍有序参与极端天气应急演练、灾情收集、灾害救援、灾后重建等活动"⟩
theorem rule_9eb365395497_6 (e : Evidence) (c : Claim) :
    review check_9eb365395497_6 e c = .matchesText ↔ applies check_9eb365395497_6 e c :=
  matches_iff check_9eb365395497_6 e c
example : tests check_9eb365395497_6 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080ad7a1f1fff
原文节选
第九条（节选）　鼓励单位、个人以公益宣传、科普教育、志愿服务、捐赠等形式参与湿地保护活动。
鼓励事项
-/
def check_2f7b9219ebfa_9 : Rule := ⟨.encourage, "", none, "单位、个人以公益宣传、科普教育、志愿服务、捐赠等形式参与湿地保护活动"⟩
theorem rule_2f7b9219ebfa_9 (e : Evidence) (c : Claim) :
    review check_2f7b9219ebfa_9 e c = .matchesText ↔ applies check_2f7b9219ebfa_9 e c :=
  matches_iff check_2f7b9219ebfa_9 e c
example : tests check_2f7b9219ebfa_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bf35874017c179318343d1d
原文节选
第九条（节选）　鼓励单位和个人以志愿服务、公益宣传、科普教育等形式参与社区物业服务和管理活动。
鼓励事项
-/
def check_b41c2e8766ba_9 : Rule := ⟨.encourage, "", none, "单位和个人以志愿服务、公益宣传、科普教育等形式参与社区物业服务和管理活动"⟩
theorem rule_b41c2e8766ba_9 (e : Evidence) (c : Claim) :
    review check_b41c2e8766ba_9 e c = .matchesText ↔ applies check_b41c2e8766ba_9 e c :=
  matches_iff check_b41c2e8766ba_9 e c
example : tests check_b41c2e8766ba_9 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市生态林管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a080ad234f759b
原文节选
第十九条（节选）　鼓励社会各界投资建设、保护生态林。
鼓励事项
-/
def check_ffd240a1b87f_19 : Rule := ⟨.encourage, "", none, "社会各界投资建设、保护生态林"⟩
theorem rule_ffd240a1b87f_19 (e : Evidence) (c : Claim) :
    review check_ffd240a1b87f_19 e c = .matchesText ↔ applies check_ffd240a1b87f_19 e c :=
  matches_iff check_ffd240a1b87f_19 e c
example : tests check_ffd240a1b87f_19 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市社会急救医疗条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec0ed45f017a5
原文节选
第七条（节选）　鼓励医护人员从事社会急救医疗工作。
鼓励事项
-/
def check_1fed1a9eb02e_7 : Rule := ⟨.encourage, "", none, "医护人员从事社会急救医疗工作"⟩
theorem rule_1fed1a9eb02e_7 (e : Evidence) (c : Claim) :
    review check_1fed1a9eb02e_7 e c = .matchesText ↔ applies check_1fed1a9eb02e_7 e c :=
  matches_iff check_1fed1a9eb02e_7 e c
example : tests check_1fed1a9eb02e_7 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市科学技术投入条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c8f86209cf
原文节选
第二十一条（节选）　鼓励境内外组织和个人投资、捐赠、资助本市科技事业发展。
鼓励事项
-/
def check_f1bcee1d83e9_21 : Rule := ⟨.encourage, "", none, "境内外组织和个人投资、捐赠、资助本市科技事业发展"⟩
theorem rule_f1bcee1d83e9_21 (e : Evidence) (c : Claim) :
    review check_f1bcee1d83e9_21 e c = .matchesText ↔ applies check_f1bcee1d83e9_21 e c :=
  matches_iff check_f1bcee1d83e9_21 e c
example : tests check_f1bcee1d83e9_21 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市贾鲁河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a080adbd032002
原文节选
第四十六条（节选）　鼓励单位和个人从事贾鲁河文化遗产保护科学研究。
鼓励事项
-/
def check_630ed554cab9_46 : Rule := ⟨.encourage, "", none, "单位和个人从事贾鲁河文化遗产保护科学研究"⟩
theorem rule_630ed554cab9_46 (e : Evidence) (c : Claim) :
    review check_630ed554cab9_46 e c = .matchesText ↔ applies check_630ed554cab9_46 e c :=
  matches_iff check_630ed554cab9_46 e c
example : tests check_630ed554cab9_46 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市郑韩故城遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf92f10174c4416dd603d4
原文节选
第二十七条（节选）　鼓励支持公民、法人和其他组织参与郑韩故城遗址及相关文化遗产的保护和合理利用。
鼓励与支持事项
-/
def check_bfe2488d6c84_27 : Rule := ⟨.both, "", none, "公民、法人和其他组织参与郑韩故城遗址及相关文化遗产的保护和合理利用"⟩
theorem rule_bfe2488d6c84_27 (e : Evidence) (c : Claim) :
    review check_bfe2488d6c84_27 e c = .matchesText ↔ applies check_bfe2488d6c84_27 e c :=
  matches_iff check_bfe2488d6c84_27 e c
example : tests check_bfe2488d6c84_27 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第七条（节选）　鼓励和支持居（村）民委员会将网格化服务管理相关内容纳入居民公约、村规民约。
鼓励与支持事项
-/
def check_a143e5bd4fff_7 : Rule := ⟨.both, "", none, "居（村）民委员会将网格化服务管理相关内容纳入居民公约、村规民约"⟩
theorem rule_a143e5bd4fff_7 (e : Evidence) (c : Claim) :
    review check_a143e5bd4fff_7 e c = .matchesText ↔ applies check_a143e5bd4fff_7 e c :=
  matches_iff check_a143e5bd4fff_7 e c
example : tests check_a143e5bd4fff_7 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《郑州市高效能社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dbd3ee0d60737
原文节选
第九条（节选）　支持新经济组织、新社会组织、新就业群体以多种形式参与网格化服务管理工作。
支持事项
-/
def check_a143e5bd4fff_9 : Rule := ⟨.support, "", none, "新经济组织、新社会组织、新就业群体以多种形式参与网格化服务管理工作"⟩
theorem rule_a143e5bd4fff_9 (e : Evidence) (c : Claim) :
    review check_a143e5bd4fff_9 e c = .matchesText ↔ applies check_a143e5bd4fff_9 e c :=
  matches_iff check_a143e5bd4fff_9 e c
example : tests check_a143e5bd4fff_9 .supported =
    [.notStated, .matchesText, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement
