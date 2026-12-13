import LocalLaw.BanRecords

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《杭州市公共场所控制吸烟条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae1301670727af52145f
原文节选
第七条（节选）　鼓励限制吸烟场所的经营者或者管理者在期限届满前自行禁止吸烟。
单项禁止记录核对
-/
def check_7fbaf7880c02_7 : Rule :=
  ⟨"鼓励限制吸烟场所的经营者或者管理者在期限届满前自行", ["禁止吸烟"]⟩
theorem rule_7fbaf7880c02_7 (e : Evidence) :
    (review check_7fbaf7880c02_7 e = .noneOccurred ↔
      check_7fbaf7880c02_7.prohibitions ≠ [] ∧ e.scope check_7fbaf7880c02_7.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_7fbaf7880c02_7.prohibitions, e.occurred s = .no) ∧
    (review check_7fbaf7880c02_7 e = .prohibitedSeen ↔
      check_7fbaf7880c02_7.prohibitions ≠ [] ∧ e.scope check_7fbaf7880c02_7.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_7fbaf7880c02_7.prohibitions, e.occurred s = .yes) :=
  outcomes check_7fbaf7880c02_7 e
example : tests check_7fbaf7880c02_7 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《杭州市环境噪声管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a1f7df1fa13014
原文节选
第十八条（节选）　进入城市市区通航水域的船舶，禁止使用高音广播喇叭。
单项禁止记录核对
-/
def check_3c3f403e91cb_18 : Rule :=
  ⟨"进入城市市区通航水域的船舶，", ["禁止使用高音广播喇叭"]⟩
theorem rule_3c3f403e91cb_18 (e : Evidence) :
    (review check_3c3f403e91cb_18 e = .noneOccurred ↔
      check_3c3f403e91cb_18.prohibitions ≠ [] ∧ e.scope check_3c3f403e91cb_18.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_3c3f403e91cb_18.prohibitions, e.occurred s = .no) ∧
    (review check_3c3f403e91cb_18 e = .prohibitedSeen ↔
      check_3c3f403e91cb_18.prohibitions ≠ [] ∧ e.scope check_3c3f403e91cb_18.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_3c3f403e91cb_18.prohibitions, e.occurred s = .yes) :=
  outcomes check_3c3f403e91cb_18 e
example : tests check_3c3f403e91cb_18 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

/- 《杭州西湖风景名胜区管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f745c137c3
原文节选
第二十三条（节选）　风景区内的河、湖、泉、池、溪、涧、潭等水体的水流、水源，除按风景区的规划要求进行整修、利用外，均应保持原状，不得截流、改向或作其他改变。
单项禁止记录核对
-/
def check_c7039608f55f_23 : Rule :=
  ⟨"风景区内的河、湖、泉、池、溪、涧、潭等水体的水流、水源，除按风景区的规划要求进行整修、利用外，均应保持原状，", ["不得截流、改向或作其他改变"]⟩
theorem rule_c7039608f55f_23 (e : Evidence) :
    (review check_c7039608f55f_23 e = .noneOccurred ↔
      check_c7039608f55f_23.prohibitions ≠ [] ∧ e.scope check_c7039608f55f_23.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_c7039608f55f_23.prohibitions, e.occurred s = .no) ∧
    (review check_c7039608f55f_23 e = .prohibitedSeen ↔
      check_c7039608f55f_23.prohibitions ≠ [] ∧ e.scope check_c7039608f55f_23.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_c7039608f55f_23.prohibitions, e.occurred s = .yes) :=
  outcomes check_c7039608f55f_23 e
example : tests check_c7039608f55f_23 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .noneOccurred, .pending, .noneOccurred, .noItems] := by rfl

end LocalLaw.Supplement
