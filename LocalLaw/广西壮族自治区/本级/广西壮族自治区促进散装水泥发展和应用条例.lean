import Std

/- 《广西壮族自治区促进散装水泥发展和应用条例》
广西壮族自治区人民代表大会常务委员会 · 索引公布日 2021-05-26，施行日 2021-05-26
https://flk.npc.gov.cn/detail?id=ff80818179faa362017a1777a4d00f7f
-/

namespace LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区促进散装水泥发展和应用条例»

/- 原文
第二十九条　违反本条例第十五条规定，预拌混凝土生产企业、预拌砂浆生产企业、水泥制品（构件）生产企业生产不使用或者不全部使用散装水泥的，由县级以上人民政府散装水泥主管部门责令改正，并处每吨袋装水泥二百元以上三百元以下的罚款。
-/

/- 三类生产企业未全部使用散装水泥时的按吨罚款区间。袋装水泥用量大于零时，罚款总额应在用量乘以每吨二百元至三百元的闭区间内。模型使用整数吨和整数元。 -/
def baggedCementFineInRange (baggedTons fineYuan : Nat) : Prop :=
  0 < baggedTons ∧ 200 * baggedTons ≤ fineYuan ∧ fineYuan ≤ 300 * baggedTons

theorem threeTonsFineUpperBound : baggedCementFineInRange 3 900 := by
  unfold baggedCementFineInRange
  decide

example : baggedCementFineInRange 3 600 := by
  unfold baggedCementFineInRange
  decide

example : ¬ baggedCementFineInRange 3 901 := by
  unfold baggedCementFineInRange
  decide

/- 原文
第三十条　违反本条例第二十五条规定，水泥生产企业、预拌混凝土和预拌砂浆生产企业、水泥制品（构件）生产企业，以及依照本条例规定应当使用散装水泥、预拌混凝土和预拌砂浆的建设单位，不按照规定报送生产、销售、采购散装水泥、预拌混凝土、预拌砂浆的票据和相关资料的，由县级以上人民政府散装水泥主管部门责令限期改正；逾期不改正的，处一万元以上五万元以下罚款。
-/

/- 对所列主体未按规定报送票据及相关资料的罚款。未按规定报送且在责令改正期限届满时仍未改正的，罚款为一万元至五万元。 -/
def reportingFineApplies (failedToReport correctedByDeadline : Bool) (fineYuan : Nat) : Prop :=
  failedToReport = true ∧ correctedByDeadline = false ∧
    10000 ≤ fineYuan ∧ fineYuan ≤ 50000

theorem timelyCorrectionPrecludesFine (failedToReport : Bool) (fineYuan : Nat) :
    ¬ reportingFineApplies failedToReport true fineYuan := by
  intro applicable
  exact Bool.noConfusion applicable.2.1

example : reportingFineApplies true false 50000 := by
  unfold reportingFineApplies
  decide

example : ¬ reportingFineApplies true false 9999 := by
  unfold reportingFineApplies
  decide

end LocalLaw.«广西壮族自治区».«本级».«广西壮族自治区促进散装水泥发展和应用条例»
