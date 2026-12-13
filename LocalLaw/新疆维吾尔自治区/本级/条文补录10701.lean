import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《新疆维吾尔自治区乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909685265ec7
原文节选
第五十五条（节选）　县级以上人民政府编制国土空间规划，应当保障乡村产业、公共服务设施用地。
主语或事项与履行记录
-/
def check_bf45ff4b7389_55 : Rule :=
  ⟨"县级以上人民政府编制国土空间规划，", .subject, "应当保障乡村产业、公共服务设施用地"⟩
theorem rule_bf45ff4b7389_55 (e : Evidence) :
    review check_bf45ff4b7389_55 e = .supports ↔ e.scope check_bf45ff4b7389_55.lead = .yes ∧
      e.subject check_bf45ff4b7389_55.lead = .yes ∧ frameMatches check_bf45ff4b7389_55 e = .yes ∧ e.excepted = .no ∧
      found check_bf45ff4b7389_55 e true = true ∧ found check_bf45ff4b7389_55 e false = false :=
  support_iff check_bf45ff4b7389_55 e
example : tests check_bf45ff4b7389_55 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第四条（节选）　各民族应当平等相待，相互了解、相互尊重、相互包容、相互欣赏、相互学习、相互帮助，像石榴籽一样紧紧抱在一起。
主语或事项与履行记录
-/
def check_4959a571f2ad_4 : Rule :=
  ⟨"各民族", .subject, "应当平等相待，相互了解、相互尊重、相互包容、相互欣赏、相互学习、相互帮助，像石榴籽一样紧紧抱在一起"⟩
theorem rule_4959a571f2ad_4 (e : Evidence) :
    review check_4959a571f2ad_4 e = .supports ↔ e.scope check_4959a571f2ad_4.lead = .yes ∧
      e.subject check_4959a571f2ad_4.lead = .yes ∧ frameMatches check_4959a571f2ad_4 e = .yes ∧ e.excepted = .no ∧
      found check_4959a571f2ad_4 e true = true ∧ found check_4959a571f2ad_4 e false = false :=
  support_iff check_4959a571f2ad_4 e
example : tests check_4959a571f2ad_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区民族团结进步模范区创建条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178345fe2774b42
原文节选
第三十六条（节选）　家庭成员相互间应当以良好的品行树立优良家风，培育中华民族共同体意识。
主语或事项与履行记录
-/
def check_4959a571f2ad_36 : Rule :=
  ⟨"家庭成员相互间", .subject, "应当以良好的品行树立优良家风，培育中华民族共同体意识"⟩
theorem rule_4959a571f2ad_36 (e : Evidence) :
    review check_4959a571f2ad_36 e = .supports ↔ e.scope check_4959a571f2ad_36.lead = .yes ∧
      e.subject check_4959a571f2ad_36.lead = .yes ∧ frameMatches check_4959a571f2ad_36 e = .yes ∧ e.excepted = .no ∧
      found check_4959a571f2ad_36 e true = true ∧ found check_4959a571f2ad_36 e false = false :=
  support_iff check_4959a571f2ad_36 e
example : tests check_4959a571f2ad_36 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《新疆维吾尔自治区科技创新条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c8dd130ce3a7f
原文节选
第五十七条（节选）　县级以上人民政府科学技术主管部门和企业事业单位等，应当优化项目申报、材料报送、经费报销等方面的管理流程，减轻科学技术人员事务性负担。
主语或事项与履行记录
-/
def check_a983a44f3999_57 : Rule :=
  ⟨"县级以上人民政府科学技术主管部门和企业事业单位等，", .subject, "应当优化项目申报、材料报送、经费报销等方面的管理流程，减轻科学技术人员事务性负担"⟩
theorem rule_a983a44f3999_57 (e : Evidence) :
    review check_a983a44f3999_57 e = .supports ↔ e.scope check_a983a44f3999_57.lead = .yes ∧
      e.subject check_a983a44f3999_57.lead = .yes ∧ frameMatches check_a983a44f3999_57 e = .yes ∧ e.excepted = .no ∧
      found check_a983a44f3999_57 e true = true ∧ found check_a983a44f3999_57 e false = false :=
  support_iff check_a983a44f3999_57 e
example : tests check_a983a44f3999_57 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《霍尔果斯经济开发区条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e4f7d7965dc
原文节选
第四条（节选）　开发区应当利用对外开放的区位优势，拓展对外联结通道，发挥口岸和交通枢纽的作用，吸引国内外资金、技术、人才，促进产业集聚发展，构建现代产业体系，建设成为投资贸易便利、监管高效便捷、法治环境规范的丝绸之路经济带的示范区。
主语或事项与履行记录
-/
def check_8dbf4e1cf7ea_4 : Rule :=
  ⟨"开发区", .subject, "应当利用对外开放的区位优势，拓展对外联结通道，发挥口岸和交通枢纽的作用，吸引国内外资金、技术、人才，促进产业集聚发展，构建现代产业体系，建设成为投资贸易便利、监管高效便捷、法治环境规范的丝绸之路经济带的示范区"⟩
theorem rule_8dbf4e1cf7ea_4 (e : Evidence) :
    review check_8dbf4e1cf7ea_4 e = .supports ↔ e.scope check_8dbf4e1cf7ea_4.lead = .yes ∧
      e.subject check_8dbf4e1cf7ea_4.lead = .yes ∧ frameMatches check_8dbf4e1cf7ea_4 e = .yes ∧ e.excepted = .no ∧
      found check_8dbf4e1cf7ea_4 e true = true ∧ found check_8dbf4e1cf7ea_4 e false = false :=
  support_iff check_8dbf4e1cf7ea_4 e
example : tests check_8dbf4e1cf7ea_4 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
