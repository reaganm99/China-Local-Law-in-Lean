import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《南昌市城市管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280935c84b1e
原文节选
第六条（节选）　在城市管理工作中做出显著成绩的单位和个人，由市、区人民政府及其有关部门予以表彰、奖励。
办理事项与权限核对
-/
def check_9618c25b6bd6_6 : Rule :=
  ⟨"在城市管理工作中做出显著成绩的单位和个人，", "市、区人民政府及其有关部门", none, "予以表彰、奖励", false⟩
theorem rule_9618c25b6bd6_6 (e : Evidence) :
    review check_9618c25b6bd6_6 e = seen check_9618c25b6bd6_6 ↔
    e.scope check_9618c25b6bd6_6.context = .yes ∧ e.linked = .yes ∧
    e.actor check_9618c25b6bd6_6.principal = .yes ∧ e.competent check_9618c25b6bd6_6.principal check_9618c25b6bd6_6.act = .yes ∧
    partnerStatus check_9618c25b6bd6_6 e = .yes ∧ e.recorded check_9618c25b6bd6_6.act = .yes :=
  seen_iff check_9618c25b6bd6_6 e
example : tests check_9618c25b6bd6_6 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《南昌市工会劳动法律监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128156477561f
原文节选
第三十一条（节选）　监督意见书和监督建议书文本由市总工会统一印制。
办理事项与权限核对
-/
def check_e02a24ca1f51_31 : Rule :=
  ⟨"监督意见书和监督建议书文本", "市总工会", none, "统一印制", false⟩
theorem rule_e02a24ca1f51_31 (e : Evidence) :
    review check_e02a24ca1f51_31 e = seen check_e02a24ca1f51_31 ↔
    e.scope check_e02a24ca1f51_31.context = .yes ∧ e.linked = .yes ∧
    e.actor check_e02a24ca1f51_31.principal = .yes ∧ e.competent check_e02a24ca1f51_31.principal check_e02a24ca1f51_31.act = .yes ∧
    partnerStatus check_e02a24ca1f51_31 e = .yes ∧ e.recorded check_e02a24ca1f51_31.act = .yes :=
  seen_iff check_e02a24ca1f51_31 e
example : tests check_e02a24ca1f51_31 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《南昌市机动车和非道路移动机械排放污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff808181927f09310194a21fe7254981
原文节选
第八条（节选）　具体期限由市人民政府生态环境主管部门根据非道路移动机械的燃料类型、使用期限、排放阶段等因素确定并向社会公布。
办理事项与权限核对
-/
def check_f786fecdf63c_8 : Rule :=
  ⟨"具体期限", "市人民政府生态环境主管部门", none, "根据非道路移动机械的燃料类型、使用期限、排放阶段等因素确定并向社会公布", false⟩
theorem rule_f786fecdf63c_8 (e : Evidence) :
    review check_f786fecdf63c_8 e = seen check_f786fecdf63c_8 ↔
    e.scope check_f786fecdf63c_8.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f786fecdf63c_8.principal = .yes ∧ e.competent check_f786fecdf63c_8.principal check_f786fecdf63c_8.act = .yes ∧
    partnerStatus check_f786fecdf63c_8 e = .yes ∧ e.recorded check_f786fecdf63c_8.act = .yes :=
  seen_iff check_f786fecdf63c_8 e
example : tests check_f786fecdf63c_8 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
