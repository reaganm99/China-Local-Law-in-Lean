import LocalLaw.PairedPrinciples

/- 分开核对同一项工作中的两个方面以及原文明示的关系。
多个并列原则中仅选一组。各方面如何落实、关系如何认定以及其余原则均需结合原文另核。
不从原则的文字直接推断具体措施或责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedPrinciples

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第七条（节选）　地方立法应当倡导和弘扬社会主义核心价值观，坚持法治和德治相结合，
协同原则与两端核对
-/
def check_52bf21deac90_7 : Rule :=
  ⟨"地方立法应当倡导和弘扬社会主义核心价值观，坚持", "法治", "德治", .combine⟩
theorem rule_52bf21deac90_7 (e : Evidence) :
    review check_52bf21deac90_7 e = .matched ↔ confirmed check_52bf21deac90_7 e :=
  matched_iff check_52bf21deac90_7 e
example : tests check_52bf21deac90_7 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第三条（节选）　各级人民政府分别代表国家对国家出资企业履行出资人职责，享有出资人权益，实行权利、义务和责任相统一，
协同原则与两端核对
-/
def check_1607f82761db_3 : Rule :=
  ⟨"各级人民政府分别代表国家对国家出资企业履行出资人职责，享有出资人权益，实行", "义务", "责任", .unify⟩
theorem rule_1607f82761db_3 (e : Evidence) :
    review check_1607f82761db_3 e = .matched ↔ confirmed check_1607f82761db_3 e :=
  matched_iff check_1607f82761db_3 e
example : tests check_1607f82761db_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .mismatch, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《湖北省公共资源招标投标监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826eb8017b86d649670868
原文节选
第三条（节选）　公共资源招标投标监督管理实行综合监督管理与部门监督管理相结合、行政监督与招标投标交易相分离的监督管理体制，
协同原则与两端核对
-/
def check_f89ec83c9176_3 : Rule :=
  ⟨"公共资源招标投标监督管理实行", "综合监督管理", "部门监督管理", .combine⟩
theorem rule_f89ec83c9176_3 (e : Evidence) :
    review check_f89ec83c9176_3 e = .matched ↔ confirmed check_f89ec83c9176_3 e :=
  matched_iff check_f89ec83c9176_3 e
example : tests check_f89ec83c9176_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第七条（节选）　坚持备案审查工作与代表工作相结合，
协同原则与两端核对
-/
def check_062169a98956_7 : Rule :=
  ⟨"坚持", "备案审查工作", "代表工作", .combine⟩
theorem rule_062169a98956_7 (e : Evidence) :
    review check_062169a98956_7 e = .matched ↔ confirmed check_062169a98956_7 e :=
  matched_iff check_062169a98956_7 e
example : tests check_062169a98956_7 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《湖北省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040cf54a14573
原文节选
第五条（节选）　市容环卫主管部门和有关部门在市容环境卫生管理工作中，应当坚持加强市容环境卫生公共设施建设与依法管理相结合，
协同原则与两端核对
-/
def check_9cd7a1ce2d4c_5 : Rule :=
  ⟨"市容环卫主管部门和有关部门在市容环境卫生管理工作中，应当坚持", "加强市容环境卫生公共设施建设", "依法管理", .combine⟩
theorem rule_9cd7a1ce2d4c_5 (e : Evidence) :
    review check_9cd7a1ce2d4c_5 e = .matched ↔ confirmed check_9cd7a1ce2d4c_5 e :=
  matched_iff check_9cd7a1ce2d4c_5 e
example : tests check_9cd7a1ce2d4c_5 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《湖北省城镇供水条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cf87607d84
原文节选
第三条（节选）　城镇供水应当坚持开发水源与节约用水、保障供水与确保水质相结合的原则，
协同原则与两端核对
-/
def check_8d89cff50cae_3 : Rule :=
  ⟨"城镇供水应当坚持", "保障供水", "确保水质", .combine⟩
theorem rule_8d89cff50cae_3 (e : Evidence) :
    review check_8d89cff50cae_3 e = .matched ↔ confirmed check_8d89cff50cae_3 e :=
  matched_iff check_8d89cff50cae_3 e
example : tests check_8d89cff50cae_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《湖北省法制宣传教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d33c01c6e
原文节选
第三条（节选）　法制宣传教育工作应当全面规划、统一组织、分类指导、讲求实效，坚持普法与法治实践相结合的原则。
协同原则与两端核对
-/
def check_aee6523730c0_3 : Rule :=
  ⟨"法制宣传教育工作应当全面规划、统一组织、分类指导、讲求实效，坚持", "普法", "法治实践", .combine⟩
theorem rule_aee6523730c0_3 (e : Evidence) :
    review check_aee6523730c0_3 e = .matched ↔ confirmed check_aee6523730c0_3 e :=
  matched_iff check_aee6523730c0_3 e
example : tests check_aee6523730c0_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第三条（节选）　防震减灾工作实行预防为主、防御与救助相结合的方针。
协同原则与两端核对
-/
def check_2a344d7569b3_3 : Rule :=
  ⟨"防震减灾工作实行", "防御", "救助", .combine⟩
theorem rule_2a344d7569b3_3 (e : Evidence) :
    review check_2a344d7569b3_3 e = .matched ↔ confirmed check_2a344d7569b3_3 e :=
  matched_iff check_2a344d7569b3_3 e
example : tests check_2a344d7569b3_3 =
    [.matched, .outside, .pending, .leftMissing, .rightMissing, .bothMissing,
     .pending, .pending, .pending, .mismatch, .matched, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch, .mismatch] := by rfl

end LocalLaw.Supplement
