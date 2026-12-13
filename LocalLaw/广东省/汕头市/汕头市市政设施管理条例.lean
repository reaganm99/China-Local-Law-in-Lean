import Std

/- 《汕头市市政设施管理条例》
汕头市人民代表大会常务委员会 · 索引公布日 2006-10-18
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8fc4b284e
-/

namespace LocalLaw.«广东省».«汕头市».«汕头市市政设施管理条例»

/- 原文
第四十九条　本条例下述用语的含义为：
（一）"市政设施"，包括城市道路、城市排水设施和城市道路照明设施及其他设施；
（二）"城市道路"，是指城市供车辆、行人通行的具备一定技术条件的道路、桥梁及其附属设施，包括机动车道、非机动车道、人行步道、地下通道、隔离带、绿化带、路肩、路坡、广场、公共停车站场、桥梁（含立交桥、人行天桥、高架桥）、涵洞（箱涵）、隧道等；
（三）"城市排水设施"，是指接纳、输送城市雨水和污水的市政管网、沟渠、出水口、下水道检查井、雨水井、沟井盖、泵站、启闭器等；
（四）"城市道路照明设施"，是指用于城市道路（含里巷、住宅小区、桥梁、隧道、广场、公共停车站场）、不售票的公园和公共绿地等处的路灯配电室、变压器、配电箱、灯杆、灯具、地上地下管线、工作井以及照明附属设备等；
（五）"中心镇"，是指根据省规定标准和程序核准为中心镇的建制镇；
（六）"以上"、"以下"，均包括本数。
-/

/- 市政设施、中心镇和数量界限的定义。城市道路、城市排水设施和城市道路照明设施纳入市政设施。中心镇须为按省规定标准和程序核准的建制镇。以上、以下均含本数。 -/
inductive Article49Facility where
  | urbanRoad | urbanDrainage | urbanRoadLighting
  | other (qualifies : Bool)

def article49MunicipalFacility : Article49Facility → Bool
  | .urbanRoad | .urbanDrainage | .urbanRoadLighting => true
  | .other qualifies => qualifies

def article49CentralTown (establishedTown provinciallyApproved : Bool) : Bool :=
  establishedTown && provinciallyApproved

def article49AtLeast (value bound : Nat) : Prop := bound ≤ value

def article49AtMost (value bound : Nat) : Prop := value ≤ bound

theorem article49BothBoundsIncludeEndpoint (bound : Nat) :
    article49AtLeast bound bound ∧ article49AtMost bound bound :=
  ⟨Nat.le_refl bound, Nat.le_refl bound⟩

example : article49MunicipalFacility .urbanDrainage = true := rfl
example : article49CentralTown true false = false := rfl
example : ¬ article49AtLeast 4 5 := by
  unfold article49AtLeast
  decide

end LocalLaw.«广东省».«汕头市».«汕头市市政设施管理条例»
