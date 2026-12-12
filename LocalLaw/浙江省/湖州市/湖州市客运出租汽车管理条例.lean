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
