import Std

/- 《新疆维吾尔自治区塔里木河流域水资源管理条例》
新疆维吾尔自治区人民代表大会常务委员会 · 索引公布日 2025-10-15，施行日 2025-10-15
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a7b39dead2b76
-/

namespace LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区塔里木河流域水资源管理条例»

/- 原文
第十二条　塔委会以会议的方式行使决策职权。塔委会每年至少召开两次会议。塔委会作出的决议、决定，应当由塔委会组成人员过半数通过。会议的决议、决定应当及时通知流域内各州（地）、兵团各师。
-/

/- 塔委会年度会议次数及决议表决。每年至少召开两次会议，决议须经全体组成人员过半数通过。 -/
def meetingAndVoteCompliant (meetings members yesVotes : Nat) : Prop :=
  2 ≤ meetings ∧ yesVotes ≤ members ∧ members < 2 * yesVotes

theorem halfVoteInsufficient (meetings members yesVotes : Nat)
    (half : members = 2 * yesVotes) :
    ¬ meetingAndVoteCompliant meetings members yesVotes := by
  intro compliant
  exact (Nat.lt_irrefl members) (half ▸ compliant.2.2)

example : meetingAndVoteCompliant 2 8 5 := by
  unfold meetingAndVoteCompliant
  decide
example : ¬ meetingAndVoteCompliant 2 8 4 :=
  halfVoteInsufficient 2 8 4 rfl

/- 原文
第四十二条　违反本条例规定，流域内重要水库（水电站）管理单位、用水单位和个人拒不服从水量统一调度的，由县级以上水行政主管部门或者有关流域管理机构责令限期改正，并可处二万元以上十万元以下罚款。
-/

/- 拒不服从水量统一调度的限期改正和可选罚款。已认定属于本条适用主体且拒不服从统一调度时，应责令限期改正。选择罚款时，金额须在二万元至十万元之间，含端点。 -/
def refusalDispositionCompliant (correctionOrdered : Bool)
    (fineYuan : Option Nat) : Prop :=
  correctionOrdered = true ∧
    match fineYuan with
    | none => True
    | some amount => 20000 ≤ amount ∧ amount ≤ 100000

theorem correctionOrderRequired (fine : Option Nat) :
    ¬ refusalDispositionCompliant false fine :=
  fun compliant => Bool.noConfusion compliant.1

example : refusalDispositionCompliant true (some 100000) := by
  unfold refusalDispositionCompliant
  decide
example : refusalDispositionCompliant true none := ⟨rfl, trivial⟩
example : ¬ refusalDispositionCompliant true (some 19999) := by
  unfold refusalDispositionCompliant
  decide

end LocalLaw.«新疆维吾尔自治区».«本级».«新疆维吾尔自治区塔里木河流域水资源管理条例»
