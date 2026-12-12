import Std

/- 《宁夏回族自治区企业民主管理条例》
宁夏回族自治区人民代表大会常务委员会 · 索引公布日 2010-12-03，施行日 2011-02-01
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb48ab0b9e
-/

namespace LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区企业民主管理条例»

/- 原文
第八条　职工有选举和被选举为职工代表大会代表（以下简称职工代表）的权利。
职工代表由职工民主选举产生，可以竞选和连选连任。
选举职工代表可以分选区进行，应当有本选区全体职工三分之二以上参加。候选人应获得参会人员过半数同意方能当选。
职工代表与企业依法解除或终止劳动关系的，其代表资格自行终止。职工代表出现缺额时，原选区应按规定补选。
-/

/- 职工代表分选区选举。出席职工达到选区全体职工三分之二，且赞成票超过参会人数半数。 -/
def districtElection (workers present yesVotes : Nat) : Prop :=
  2 * workers ≤ 3 * present ∧ present < 2 * yesVotes

theorem districtElectionThresholds {workers present yesVotes : Nat}
    (elected : districtElection workers present yesVotes) :
    2 * workers ≤ 3 * present ∧ present < 2 * yesVotes :=
  elected

example : districtElection 12 8 5 := by unfold districtElection; decide
example : ¬ districtElection 12 8 4 := by unfold districtElection; decide
example : ¬ districtElection 12 7 7 := by unfold districtElection; decide

/- 原文
第十四条　职工（代表）大会实行少数服从多数的原则。
职工（代表）大会通过选举和表决的事项应当采取无记名投票方式，并经全体职工（代表）的过半数同意始得通过。
职工（代表）大会依法决定的事项，对企业及企业全体职工具有约束力，非经职工（代表）大会同意不得变更或撤销。
职工（代表）大会通过的决议、决定和提案需要修改时，应当提请职工（代表）大会重新审议、表决。
-/

/- 职工（代表）大会选举和表决。使用无记名投票，并取得全体职工（代表）过半数同意。 -/
def assemblyVotePasses (secret : Bool) (total yesVotes : Nat) : Prop :=
  secret = true ∧ total < 2 * yesVotes

theorem exactHalfFails {secret : Bool} {total yesVotes : Nat}
    (half : total = 2 * yesVotes) : ¬ assemblyVotePasses secret total yesVotes := by
  intro passed
  exact (Nat.lt_irrefl _) (half ▸ passed.2)

example : assemblyVotePasses true 12 7 := by unfold assemblyVotePasses; decide
example : ¬ assemblyVotePasses true 12 6 := by unfold assemblyVotePasses; decide
example : ¬ assemblyVotePasses false 12 12 := by unfold assemblyVotePasses; decide

end LocalLaw.«宁夏回族自治区».«本级».«宁夏回族自治区企业民主管理条例»
