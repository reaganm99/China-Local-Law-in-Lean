import LocalLaw.PolicyTerms

/- 仅判定所问政策方向是否在这一分句中明示。须另核地域、对象、范围和各项前提。
不由鼓励或支持推定可领取补助，不由未明示推定禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PolicyTerms

/- 《贵阳市产业工人队伍服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a060d399bd0189
原文节选
第十七条（节选）　鼓励有条件的企业设立职工创新补助资金，开展先进操作法总结、命名和推广，引导和组织产业工人广泛开展合理化建议、技术革新、技术协作、发明创造等活动。
单项政策用词核对
-/
def check_4877aba88b40_17 : Rule :=
  ⟨"", "有条件的企业设立职工创新补助资金，开展先进操作法总结、命名和推广，引导和组织产业工人广泛开展合理化建议、技术革新、技术协作、发明创造等活动", .encourage, none⟩
theorem rule_4877aba88b40_17 (e : Evidence) (t : Term) :
    review check_4877aba88b40_17 e t = .stated ↔
    e.applies check_4877aba88b40_17 = .yes ∧ e.matchesTopic check_4877aba88b40_17 = .yes ∧
    (t = check_4877aba88b40_17.main ∨ check_4877aba88b40_17.paired = some t) :=
  stated_iff check_4877aba88b40_17 e t
example : tests check_4877aba88b40_17 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市人民防空工程建设管理办法》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183c9d0f4d77970
原文节选
第十五条（节选）　鼓励单位和个人，包括港、澳、台同胞和外商投资建设平战结合的人防工程。
单项政策用词核对
-/
def check_c198bf5948d9_15 : Rule :=
  ⟨"", "单位和个人，包括港、澳、台同胞和外商投资建设平战结合的人防工程", .encourage, none⟩
theorem rule_c198bf5948d9_15 (e : Evidence) (t : Term) :
    review check_c198bf5948d9_15 e t = .stated ↔
    e.applies check_c198bf5948d9_15 = .yes ∧ e.matchesTopic check_c198bf5948d9_15 = .yes ∧
    (t = check_c198bf5948d9_15.main ∨ check_c198bf5948d9_15.paired = some t) :=
  stated_iff check_c198bf5948d9_15 e t
example : tests check_c198bf5948d9_15 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市民用建筑节能条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183c9d35b3a716f
原文节选
第十四条（节选）　鼓励其他民用建筑进行建筑能效测评，并且张贴能效测评标识。
单项政策用词核对
-/
def check_83ead596ad44_14 : Rule :=
  ⟨"", "其他民用建筑进行建筑能效测评，并且张贴能效测评标识", .encourage, none⟩
theorem rule_83ead596ad44_14 (e : Evidence) (t : Term) :
    review check_83ead596ad44_14 e t = .stated ↔
    e.applies check_83ead596ad44_14 = .yes ∧ e.matchesTopic check_83ead596ad44_14 = .yes ∧
    (t = check_83ead596ad44_14.main ∨ check_83ead596ad44_14.paired = some t) :=
  stated_iff check_83ead596ad44_14 e t
example : tests check_83ead596ad44_14 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

/- 《贵阳市社区工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281e508f5f9f
原文节选
第六条（节选）　鼓励社区居民参加社区公益活动。
单项政策用词核对
-/
def check_9eca3a134421_6 : Rule :=
  ⟨"", "社区居民参加社区公益活动", .encourage, none⟩
theorem rule_9eca3a134421_6 (e : Evidence) (t : Term) :
    review check_9eca3a134421_6 e t = .stated ↔
    e.applies check_9eca3a134421_6 = .yes ∧ e.matchesTopic check_9eca3a134421_6 = .yes ∧
    (t = check_9eca3a134421_6.main ∨ check_9eca3a134421_6.paired = some t) :=
  stated_iff check_9eca3a134421_6 e t
example : tests check_9eca3a134421_6 =
    [.stated, .notStated, .notStated, .notStated,
     .differentTopic, .differentTopic, .differentTopic, .differentTopic,
     .outside, .outside, .outside, .outside, .pending, .pending, .pending, .pending,
     .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
