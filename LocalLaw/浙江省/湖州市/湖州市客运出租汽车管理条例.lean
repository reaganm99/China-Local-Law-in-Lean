import Std

/-
《湖州市客运出租汽车管理条例》第34条第一款中的答复期限（2023年6月29日市人大常委会通过，2023年7月28日省人大常委会批准）
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
建模范围　交通运输等部门对客运出租汽车举报投诉应在 3 个工作日内答复，情况复杂的在 15 个工作日内答复。
公告及全文对照 https://www.thepaper.cn/newsDetail_forward_24110460
工作日计数和是否属于复杂情形由外部认定。15 个工作日按总期限计算，不另加 3 日。
本例限于部门答复，不涉及经营者自身的投诉受理义务。
-/

namespace LocalLaw.«湖州市».«投诉答复»

/- 原文 · 第三十四条（全条）
第三十四条　交通运输等部门应当完善举报投诉受理制度，公开受理方式，及时核实情况，并在三个工作日内答复；情况复杂的，应当在十五个工作日内答复。
举报投诉当事人应当配合调查；无正当理由不配合调查的，交通运输等部门可以按照相关证据依法处理。
-/
def timely (complex : Bool) (workDays : Nat) : Prop :=
  workDays ≤ if complex then 15 else 3

theorem complexityMatters (d : Nat) :
    (timely true d ∧ ¬ timely false d) ↔ 4 ≤ d ∧ d ≤ 15 := by
  simp only [timely, Bool.false_eq_true, ↓reduceIte]
  omega

example : timely false 3 := by unfold timely; simp
example : timely true 15 := by unfold timely; simp
example : ¬ timely true 16 := by unfold timely; simp

end LocalLaw.«湖州市».«投诉答复»


/- 《湖州市客运出租汽车管理条例》
湖州市人民代表大会常务委员会 · 索引公布日 2023-08-02，施行日 2023-10-01
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a026acd11619f
-/

namespace LocalLaw.«浙江省».«湖州市».«湖州市客运出租汽车管理条例».Extra7

/- 原文
第七条　对在抢险救灾等维护社会公共利益活动中表现突出的，或者有救死扶伤、见义勇为等先进事迹的客运出租汽车经营者和驾驶员，按照有关规定给予褒扬激励。
-/

/- 客运出租汽车褒扬激励。按有关规定向在维护社会公共利益活动中表现突出或有先进事迹的客运出租汽车经营者和驾驶员给予褒扬激励。 -/
inductive TaxiRole where
  | operator | driver | other
  deriving DecidableEq

def commendationApplies (role : TaxiRole) (outstandingPublicInterest advancedDeed : Bool) : Bool :=
  decide (role ≠ .other) && (outstandingPublicInterest || advancedDeed)

theorem commendationConditions (role : TaxiRole) (outstandingPublicInterest advancedDeed : Bool) :
    commendationApplies role outstandingPublicInterest advancedDeed = true ↔
      role ≠ .other ∧ (outstandingPublicInterest = true ∨ advancedDeed = true) := by
  cases role <;> cases outstandingPublicInterest <;> cases advancedDeed <;> decide

example : commendationApplies .operator true false = true := rfl
example : commendationApplies .driver false true = true := rfl
example : commendationApplies .other true true = false := rfl

end LocalLaw.«浙江省».«湖州市».«湖州市客运出租汽车管理条例».Extra7
