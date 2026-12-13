import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《杭州市实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7a2b93829
原文节选
第十二条（节选）　居民选举委员会的人选，由居民会议协商确定。
办理事项与权限核对
-/
def check_ce621314ae84_12 : Rule :=
  ⟨"居民选举委员会的人选，", "居民会议", none, "协商确定", false⟩
theorem rule_ce621314ae84_12 (e : Evidence) :
    review check_ce621314ae84_12 e = seen check_ce621314ae84_12 ↔
    e.scope check_ce621314ae84_12.context = .yes ∧ e.linked = .yes ∧
    e.actor check_ce621314ae84_12.principal = .yes ∧ e.competent check_ce621314ae84_12.principal check_ce621314ae84_12.act = .yes ∧
    partnerStatus check_ce621314ae84_12 e = .yes ∧ e.recorded check_ce621314ae84_12.act = .yes :=
  seen_iff check_ce621314ae84_12 e
example : tests check_ce621314ae84_12 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《杭州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdc391302b09
原文节选
第五十二条（节选）　物业服务收费实行政府指导价的，具体范围和收费标准由市发展和改革主管部门会同市房产主管部门根据省有关规定确定，并根据物业服务成本变化情况等因素进行调整。
会同办理事项与权限核对
-/
def check_2b7f3803d975_52 : Rule :=
  ⟨"物业服务收费实行政府指导价的，具体范围和收费标准", "市发展和改革主管部门", some "市房产主管部门", "根据省有关规定确定，并根据物业服务成本变化情况等因素进行调整", false⟩
theorem rule_2b7f3803d975_52 (e : Evidence) :
    review check_2b7f3803d975_52 e = seen check_2b7f3803d975_52 ↔
    e.scope check_2b7f3803d975_52.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2b7f3803d975_52.principal = .yes ∧ e.competent check_2b7f3803d975_52.principal check_2b7f3803d975_52.act = .yes ∧
    partnerStatus check_2b7f3803d975_52 e = .yes ∧ e.recorded check_2b7f3803d975_52.act = .yes :=
  seen_iff check_2b7f3803d975_52 e
example : tests check_2b7f3803d975_52 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .partnerMissing, .pending, .notRecorded, .pending] := by rfl

/- 《杭州市立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd44e23e4d
原文节选
第五十四条（节选）　法规施行一年后的第二个月，由法规主要实施单位向常务委员会书面报告实施情况。
办理事项与权限核对
-/
def check_5a09125f22fb_54 : Rule :=
  ⟨"法规施行一年后的第二个月，", "法规主要实施单位", none, "向常务委员会书面报告实施情况", false⟩
theorem rule_5a09125f22fb_54 (e : Evidence) :
    review check_5a09125f22fb_54 e = seen check_5a09125f22fb_54 ↔
    e.scope check_5a09125f22fb_54.context = .yes ∧ e.linked = .yes ∧
    e.actor check_5a09125f22fb_54.principal = .yes ∧ e.competent check_5a09125f22fb_54.principal check_5a09125f22fb_54.act = .yes ∧
    partnerStatus check_5a09125f22fb_54 e = .yes ∧ e.recorded check_5a09125f22fb_54.act = .yes :=
  seen_iff check_5a09125f22fb_54 e
example : tests check_5a09125f22fb_54 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第五条（节选）　风景区外围保护地带由所在地的区人民政府负责管理。
办理事项与权限核对
-/
def check_c7039608f55f_5 : Rule :=
  ⟨"风景区外围保护地带", "所在地的区人民政府", none, "负责管理", false⟩
theorem rule_c7039608f55f_5 (e : Evidence) :
    review check_c7039608f55f_5 e = seen check_c7039608f55f_5 ↔
    e.scope check_c7039608f55f_5.context = .yes ∧ e.linked = .yes ∧
    e.actor check_c7039608f55f_5.principal = .yes ∧ e.competent check_c7039608f55f_5.principal check_c7039608f55f_5.act = .yes ∧
    partnerStatus check_c7039608f55f_5 e = .yes ∧ e.recorded check_c7039608f55f_5.act = .yes :=
  seen_iff check_c7039608f55f_5 e
example : tests check_c7039608f55f_5 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
