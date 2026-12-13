import LocalLaw.MandateChecks

/- 核对同一事项的承办主体、权限和完整办理行为。会同单位必须和牵头方共同办理。
前文、上下文、时限和例外须由外部先核准。未发现办理记录不能据此推定违反义务。
提请、审议等环节不意味着提案已获通过。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.MandateChecks
open LocalLaw.Conditional (Fact)

/- 《合肥市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efd450eb73ff
原文节选
第十三条（节选）　业主委员会委员候补办法由业主大会决定或者在业主大会议事规则中规定。
办理事项与权限核对
-/
def check_acefd529c497_13 : Rule :=
  ⟨"业主委员会委员候补办法", "业主大会", none, "决定或者在业主大会议事规则中规定", false⟩
theorem rule_acefd529c497_13 (e : Evidence) :
    review check_acefd529c497_13 e = seen check_acefd529c497_13 ↔
    e.scope check_acefd529c497_13.context = .yes ∧ e.linked = .yes ∧
    e.actor check_acefd529c497_13.principal = .yes ∧ e.competent check_acefd529c497_13.principal check_acefd529c497_13.act = .yes ∧
    partnerStatus check_acefd529c497_13 e = .yes ∧ e.recorded check_acefd529c497_13.act = .yes :=
  seen_iff check_acefd529c497_13 e
example : tests check_acefd529c497_13 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《合肥市城市绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfa64f6410ed
原文节选
第二十七条（节选）　责任交叉或者责任不明确的绿地由绿化行政主管部门确定责任单位。
办理事项与权限核对
-/
def check_b01603cd0151_27 : Rule :=
  ⟨"责任交叉或者责任不明确的绿地", "绿化行政主管部门", none, "确定责任单位", false⟩
theorem rule_b01603cd0151_27 (e : Evidence) :
    review check_b01603cd0151_27 e = seen check_b01603cd0151_27 ↔
    e.scope check_b01603cd0151_27.context = .yes ∧ e.linked = .yes ∧
    e.actor check_b01603cd0151_27.principal = .yes ∧ e.competent check_b01603cd0151_27.principal check_b01603cd0151_27.act = .yes ∧
    partnerStatus check_b01603cd0151_27 e = .yes ∧ e.recorded check_b01603cd0151_27.act = .yes :=
  seen_iff check_b01603cd0151_27 e
example : tests check_b01603cd0151_27 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《合肥市拥军优属条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dad58619b6
原文节选
第二十九条（节选）　城镇退役士兵待安置期间，由当地人民政府按照不低于当地居民最低生活水平的原则发给生活补助费。
办理事项与权限核对
-/
def check_2947e2d52673_29 : Rule :=
  ⟨"城镇退役士兵待安置期间，", "当地人民政府", none, "按照不低于当地居民最低生活水平的原则发给生活补助费", false⟩
theorem rule_2947e2d52673_29 (e : Evidence) :
    review check_2947e2d52673_29 e = seen check_2947e2d52673_29 ↔
    e.scope check_2947e2d52673_29.context = .yes ∧ e.linked = .yes ∧
    e.actor check_2947e2d52673_29.principal = .yes ∧ e.competent check_2947e2d52673_29.principal check_2947e2d52673_29.act = .yes ∧
    partnerStatus check_2947e2d52673_29 e = .yes ∧ e.recorded check_2947e2d52673_29.act = .yes :=
  seen_iff check_2947e2d52673_29 e
example : tests check_2947e2d52673_29 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

/- 《合肥市环城公园管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e4e757dca
原文节选
第二十一条（节选）　环城公园内经营服务网点的设置由市园林部门按照批准的环城公园规划统一布局，并与周围景观相协调。
办理事项与权限核对
-/
def check_f0ff3d26269a_21 : Rule :=
  ⟨"环城公园内经营服务网点的设置", "市园林部门", none, "按照批准的环城公园规划统一布局，并与周围景观相协调", false⟩
theorem rule_f0ff3d26269a_21 (e : Evidence) :
    review check_f0ff3d26269a_21 e = seen check_f0ff3d26269a_21 ↔
    e.scope check_f0ff3d26269a_21.context = .yes ∧ e.linked = .yes ∧
    e.actor check_f0ff3d26269a_21.principal = .yes ∧ e.competent check_f0ff3d26269a_21.principal check_f0ff3d26269a_21.act = .yes ∧
    partnerStatus check_f0ff3d26269a_21 e = .yes ∧ e.recorded check_f0ff3d26269a_21.act = .yes :=
  seen_iff check_f0ff3d26269a_21 e
example : tests check_f0ff3d26269a_21 =
    [.recorded, .outside, .pending, .unrelated, .pending, .wrongActor, .pending, .wrongRemit, .pending,
     .recorded, .recorded, .notRecorded, .pending] := by rfl

end LocalLaw.Supplement
