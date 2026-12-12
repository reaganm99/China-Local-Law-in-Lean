import Std

/- 《浙江省军人军属权益保障条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-09-24
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef26af4064b
-/

namespace LocalLaw.«浙江省».«本级».«浙江省军人军属权益保障条例»

/- 原文
第八条　义务兵和士官在服现役期间，入伍前依法取得的农村土地承包经营权，应当保留。
义务兵和初级士官在服现役期间，入伍前是村集体经济组织成员的，其成员资格应当保留。
-/

/- 村集体经济组织成员资格保留。抽取在服现役、入伍前已有成员资格并且为义务兵或初级士官的条件。 -/
def retainsMembership (priorMember active conscript juniorOfficer : Bool) : Bool :=
  priorMember && active && (conscript || juniorOfficer)

theorem prior_membership_required (active conscript juniorOfficer : Bool) :
    retainsMembership false active conscript juniorOfficer = false := by
  rfl

example : retainsMembership true true false true = true := by decide
example : retainsMembership true true false false = false := by decide

/- 原文
第十六条　对计划分配的军队转业干部，按照有关规定安排相应的工作和职务。
对自主择业的军队转业干部，应当加强职业指导和培训，并给予政策扶持和优待。自主择业的军队转业干部的月退役金，低于安置地当年国家机关相应职务等级退休干部月退休生活费数额的，安置地政府可以根据当地实际情况发给差额补贴。
军队转业干部配偶、子女的随调随迁、就业安置、转学入学等，由安置地人民政府按照国家和省有关规定予以安排。
-/

/- 自主择业转业干部差额补贴。抽取自主择业及月退役金低于安置地同年相应职务等级月退休生活费的门槛。地方政府依实际情况决定是否发给。 -/
def qualifiesForConsideration (selfEmployment : Bool) (monthlyBenefit benchmark : Nat) :
    Prop :=
  selfEmployment = true ∧ monthlyBenefit < benchmark

theorem equal_amount_excludes_threshold (selfEmployment : Bool) (amount : Nat) :
    ¬ qualifiesForConsideration selfEmployment amount amount := by
  intro qualified
  exact (Nat.lt_irrefl amount) qualified.2

example : qualifiesForConsideration true 90 100 := by
  unfold qualifiesForConsideration
  decide
example : ¬ qualifiesForConsideration false 90 100 := by
  unfold qualifiesForConsideration
  decide

end LocalLaw.«浙江省».«本级».«浙江省军人军属权益保障条例»
