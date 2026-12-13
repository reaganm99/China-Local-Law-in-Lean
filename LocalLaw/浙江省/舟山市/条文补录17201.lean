import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《舟山市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401683c0fef040943
原文节选
第八条（节选）　市、县城市管理行政主管部门应当会同城乡规划等有关部门，根据城乡规划、城市容貌标准以及有关安全技术标准编制户外广告设置专项规划，经同级人民政府批准后实施。
明确要求的主语或事项与履行记录
-/
def check_ac2e5769b9c7_8 : Rule :=
  ⟨"市、县城市管理行政主管部门", .subject, "应当会同城乡规划等有关部门，根据城乡规划、城市容貌标准以及有关安全技术标准编制户外广告设置专项规划，经同级人民政府批准后实施"⟩
theorem rule_ac2e5769b9c7_8 (e : Evidence) :
    review check_ac2e5769b9c7_8 e = .supports ↔ e.scope check_ac2e5769b9c7_8.lead = .yes ∧
      e.subject check_ac2e5769b9c7_8.lead = .yes ∧ frameMatches check_ac2e5769b9c7_8 e = .yes ∧ e.excepted = .no ∧
      found check_ac2e5769b9c7_8 e true = true ∧ found check_ac2e5769b9c7_8 e false = false :=
  support_iff check_ac2e5769b9c7_8 e
example : tests check_ac2e5769b9c7_8 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第十四条（节选）　普陀山岛内核心景区外确因居民生活需要设置小规模燃气站、加油站的,应当符合国家安全技术标准和相关国土空间规划。
明确要求的主语或事项与履行记录
-/
def check_c9b5e131215f_14 : Rule :=
  ⟨"普陀山岛内核心景区外确因居民生活需要设置小规模燃气站、加油站的,", .subject, "应当符合国家安全技术标准和相关国土空间规划"⟩
theorem rule_c9b5e131215f_14 (e : Evidence) :
    review check_c9b5e131215f_14 e = .supports ↔ e.scope check_c9b5e131215f_14.lead = .yes ∧
      e.subject check_c9b5e131215f_14.lead = .yes ∧ frameMatches check_c9b5e131215f_14 e = .yes ∧ e.excepted = .no ∧
      found check_c9b5e131215f_14 e true = true ∧ found check_c9b5e131215f_14 e false = false :=
  support_iff check_c9b5e131215f_14 e
example : tests check_c9b5e131215f_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《舟山市普陀山风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da14018419aae65810bd
原文节选
第十五条（节选）　经批准的建设项目,在施工过程中,应当采取保护措施,防止污染破坏人文资源、自然资源和市政设施;
明确要求的主语或事项与履行记录
-/
def check_c9b5e131215f_15 : Rule :=
  ⟨"经批准的建设项目,在施工过程中,", .subject, "应当采取保护措施,防止污染破坏人文资源、自然资源和市政设施"⟩
theorem rule_c9b5e131215f_15 (e : Evidence) :
    review check_c9b5e131215f_15 e = .supports ↔ e.scope check_c9b5e131215f_15.lead = .yes ∧
      e.subject check_c9b5e131215f_15.lead = .yes ∧ frameMatches check_c9b5e131215f_15 e = .yes ∧ e.excepted = .no ∧
      found check_c9b5e131215f_15 e true = true ∧ found check_c9b5e131215f_15 e false = false :=
  support_iff check_c9b5e131215f_15 e
example : tests check_c9b5e131215f_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
