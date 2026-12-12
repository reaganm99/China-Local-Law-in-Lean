import Std

/- 《通辽市农用地膜污染防治条例》
通辽市人民代表大会常务委员会 · 索引公布日 2026-08-06，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0570269897ae9
-/

namespace LocalLaw.«内蒙古自治区».«通辽市».«通辽市农用地膜污染防治条例»

/- 原文
第七条　禁止生产、销售、使用厚度小于0.01毫米且耐候期小于180天，或者其他指标、参数不符合国家标准的农用地膜。
-/

/- 厚度、耐候期与其他国家标准指标。厚度按微米计，0.01毫米等于10微米；厚度和耐候期均低于界限，或其他指标不合国家标准时，禁止生产、销售和使用。其他指标的合规情况由外部给定。 -/
def filmBanned (thicknessMicrons weatherDays : Nat) (otherStandardsMet : Bool) : Bool :=
  (decide (thicknessMicrons < 10) && decide (weatherDays < 180)) || !otherStandardsMet

theorem bothThresholdsTriggerBan (t d : Nat) (ht : t < 10) (hd : d < 180) :
    filmBanned t d true = true := by
  simp [filmBanned, ht, hd]

example : filmBanned 9 179 true = true := by decide
example : filmBanned 10 179 true = false := by decide
example : filmBanned 10 180 false = true := by decide

/- 原文
第八条　农用地膜生产者、销售者应当依法回收废旧农用地膜。
农用地膜使用者应当保护和保养耕地，在当年秋季或者第二年春播前回收废旧农用地膜，并及时交售至回收网点或者回收企业，不得随意弃置、掩埋、焚烧或者利用机械设备翻埋于土壤中。
回收企业应当将回收的废旧农用地膜全部资源化利用。
-/

/- 使用者回收时点与交售要求。使用者在当年秋季或者次年春播前回收，并及时交售至回收网点或回收企业。按个案给定时点和交售事实。 -/
def userCollectionCompliant (thatAutumn beforeNextSowing timely toOutlet toRecycler : Bool) : Bool :=
  (thatAutumn || beforeNextSowing) && timely && (toOutlet || toRecycler)

theorem lateCollectionFails (toRecycler : Bool) :
    userCollectionCompliant false false true true toRecycler = false := by
  rfl

example : userCollectionCompliant false true true false true = true := by decide
example : userCollectionCompliant true false true false false = false := by decide

/- 原文
第九条　农用地膜生产者、销售者，农业生产企业、农民专业合作社等使用者，回收网点和回收企业应当建立相应台账，台账至少保存三年。
回收网点和回收企业不得伪造台账、虚报数量或者套取财政补贴资金。
-/

/- 台账建立和保存期限。生产者、销售者、条文列举的使用者、回收网点和回收企业应建立相应台账并保存至少三年。以已保存满的年数输入期限。 -/
def ledgerBreach (coveredActor createdLedger : Bool) (fullYearsRetained : Nat) : Bool :=
  coveredActor && !(createdLedger && decide (3 ≤ fullYearsRetained))

theorem threeYearsSatisfiesRecordDuty :
    ledgerBreach true true 3 = false := by decide

example : ledgerBreach true true 2 = true := by decide
example : ledgerBreach true false 3 = true := by decide
example : ledgerBreach true true 3 = false := by decide

/- 原文
第十三条　违反本条例第七条规定，在农业生产过程中使用不符合标准农用地膜的，由市、旗县级人民政府农牧主管部门责令限期改正；逾期未改正的，不得享受农用地膜相关优惠政策。
-/

/- 不符合标准的地膜与相关优惠政策。农业生产过程使用违反第七条的地膜并经责令限期改正，逾期未改正的，不得享受相关优惠政策。以个案事实给定限期及改正状态。 -/
def excludedFromFilmPreferences (usedInAgriculture violatesArt7 ordered overdueUncorrected : Bool) : Bool :=
  usedInAgriculture && violatesArt7 && ordered && overdueUncorrected

theorem timelyCorrectionAvoidsPolicyExclusion (used violates : Bool) :
    excludedFromFilmPreferences used violates true false = false := by
  simp [excludedFromFilmPreferences]

example : excludedFromFilmPreferences true true true true = true := by decide
example : excludedFromFilmPreferences false true true true = false := by decide

end LocalLaw.«内蒙古自治区».«通辽市».«通辽市农用地膜污染防治条例»
