import Std

/- 《浙江省社会救助条例》
浙江省人民代表大会常务委员会 · 索引公布日 2020-09-24，施行日 2020-09-24
https://flk.npc.gov.cn/detail?id=ff80808175265dd401752ef812290682
-/

namespace LocalLaw.«浙江省».«本级».«浙江省社会救助条例»

/- 原文
第九条　对共同生活的家庭成员人均月收入低于当地最低生活保障标准，且符合当地最低生活保障家庭财产状况规定的家庭，给予最低生活保障。
-/

/- 最低生活保障资格。共同生活家庭成员人均月收入必须严格低于当地标准，且家庭财产状况须符合当地规定 -/
def basicAidEligible (income threshold : Nat) (propertyCompliant : Bool) : Prop :=
  income < threshold ∧ propertyCompliant = true

theorem ineligible_at_income_threshold (threshold : Nat) :
    ¬ basicAidEligible threshold threshold true := by
  intro h
  exact (Nat.lt_irrefl threshold) h.1

example : basicAidEligible 399 400 true := by unfold basicAidEligible; decide
example : ¬ basicAidEligible 399 400 false := by unfold basicAidEligible; decide
example : ¬ basicAidEligible 400 400 true := by unfold basicAidEligible; decide

/- 原文
第三十九条　对临时救助对象，根据其困难程度和不同情形，分别给予以下救助：
（一）给予每人当地最低生活保障标准六倍以下的一次性基本生活救助；特别困难的，可以适当增加，但最高不超过当地最低生活保障标准的十二倍；
（二）因火灾等情形，救助对象住房损毁，无处居住的，根据需要给予临时安置，并参照自然灾害救助标准给予住房修建补助；
（三）县级以上人民政府规定的其他临时救助措施。
临时救助的具体事项和标准，由县级以上人民政府确定、公布。
-/

/- 第一项一次性基本生活救助的每人上限。一般上限为当地最低生活保障标准的六倍，特别困难时可增加至十二倍 -/
def withinTemporaryAidCap (amount localStandard : Nat) (especiallyDifficult : Bool) : Prop :=
  amount ≤ (if especiallyDifficult then 12 else 6) * localStandard

theorem ordinary_temporary_aid_cap (amount localStandard : Nat)
    (h : withinTemporaryAidCap amount localStandard false) :
    amount ≤ 6 * localStandard := by
  simpa [withinTemporaryAidCap] using h

example : withinTemporaryAidCap 1200 100 true := by unfold withinTemporaryAidCap; decide
example : ¬ withinTemporaryAidCap 1201 100 true := by unfold withinTemporaryAidCap; decide
example : ¬ withinTemporaryAidCap 601 100 false := by unfold withinTemporaryAidCap; decide

end LocalLaw.«浙江省».«本级».«浙江省社会救助条例»
