import Std

/-
《北京市图书馆条例》 · 2002年7月18日通过
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280e91504ef1
-/

namespace LocalLaw.«北京市».«图书馆条例»

/- 原文 · 第十七条
第十七条
新建、改建、扩建公共图书馆应当适应图书馆应用现代科学技术进行管理和服务的需要，并符合下列基本要求：

（一）市公共图书馆的建筑面积应当达到20000平方米以上，阅览座位应当达到1200席以上；

（二）区公共图书馆的建筑面积应当达到5000平方米以上，阅览座位应当达到500席以上，县公共图书馆的建筑面积应当达到3000平方米以上，阅览座位应当达到300席以上；

（三）街道、乡镇公共图书馆（室）的建筑面积应当达到100平方米以上，阅览座位应当达到30席以上。

其他各类图书馆的布局、馆舍面积和阅览座位按照有关规定执行。
-/

inductive PublicLibraryLevel where
  | municipal | district | county | streetOrTownship

/-- 用于新建、改建、扩建公共图书馆。面积以平方米计。 -/
def constructionMinimums (level : PublicLibraryLevel) : Nat × Nat :=
  match level with
  | .municipal => (20000, 1200)
  | .district => (5000, 500)
  | .county => (3000, 300)
  | .streetOrTownship => (100, 30)

def meetsConstructionMinimums (level : PublicLibraryLevel) (area seats : Nat) : Prop :=
  let (minArea, minSeats) := constructionMinimums level
  minArea ≤ area ∧ minSeats ≤ seats

theorem districtConstructionMinimums (area seats : Nat) :
    meetsConstructionMinimums .district area seats ↔ 5000 ≤ area ∧ 500 ≤ seats := by
  rfl

example : meetsConstructionMinimums .district 5000 500 := by simp [meetsConstructionMinimums, constructionMinimums]
example : ¬ meetsConstructionMinimums .district 4999 500 := by simp [meetsConstructionMinimums, constructionMinimums]
example : ¬ meetsConstructionMinimums .district 5000 499 := by simp [meetsConstructionMinimums, constructionMinimums]
example : meetsConstructionMinimums .streetOrTownship 100 30 := by simp [meetsConstructionMinimums, constructionMinimums]

/- 原文 · 第二十一条
第二十一条
公共图书馆应当每天向读者开放，其中市公共图书馆每周的开放时间不少于70小时，区、县公共图书馆每周的开放时间不少于63小时。

少年儿童图书馆每周的开放时间不少于43小时。在国家法定节假日和学生寒暑假期间，每天开放时间不少于8小时。

其他各类图书馆的开放时间按照各自主管部门的规定执行。
-/

/-- 对每个自然日，开放时长和节假日或学生寒暑假的认定由事实给出。 -/
def childrensLibraryHours (weeklyHours : Nat) (holidayOrSchoolBreak : Nat → Prop)
    (dailyHours : Nat → Nat) : Prop :=
  43 ≤ weeklyHours ∧ ∀ day, holidayOrSchoolBreak day → 8 ≤ dailyHours day

def publicLibraryHours (level : PublicLibraryLevel) (weeklyHours : Nat)
    (openEveryDay : Prop) : Prop :=
  openEveryDay ∧
    match level with
    | .municipal => 70 ≤ weeklyHours
    | .district | .county => 63 ≤ weeklyHours
    | .streetOrTownship => True

theorem childrensLibraryShortHolidayFails (weeklyHours day : Nat)
    (holidayOrSchoolBreak : Nat → Prop) (dailyHours : Nat → Nat)
    (holiday : holidayOrSchoolBreak day) (shortHours : dailyHours day < 8) :
    ¬ childrensLibraryHours weeklyHours holidayOrSchoolBreak dailyHours :=
  fun compliant => Nat.not_le_of_lt shortHours (compliant.2 day holiday)

example : childrensLibraryHours 43 (fun _ => True) (fun _ => 8) := by
  simp [childrensLibraryHours]

example : ¬ childrensLibraryHours 43 (fun _ => True) (fun _ => 7) := by
  exact childrensLibraryShortHolidayFails 43 0 _ _ trivial (by decide)

example : publicLibraryHours .county 63 True := by simp [publicLibraryHours]
example : ¬ publicLibraryHours .municipal 69 True := by simp [publicLibraryHours]
example : ¬ publicLibraryHours .municipal 70 False := by simp [publicLibraryHours]

/- 原文 · 第二十二条
第二十二条
公共图书馆应当将本馆的服务对象、服务范围、开放时间等服务事项进行公示。因故变更开放时间或者闭馆的，至少应当提前3日进行公示。
-/

/-- 公示日和变更或闭馆日采用同一连续的日期编号。 -/
def publicNoticeCompliant (servicesPublished hoursChanged closed : Prop)
    (eventNoticeDay : Option Nat) (eventDay : Nat) : Prop :=
  servicesPublished ∧ ((hoursChanged ∨ closed) →
    ∃ noticeDay, eventNoticeDay = some noticeDay ∧ noticeDay + 3 ≤ eventDay)

theorem closureRequiresThreeDaysNotice (servicesPublished : Prop) (noticeDay eventDay : Nat) :
    publicNoticeCompliant servicesPublished False True (some noticeDay) eventDay ↔
      servicesPublished ∧ noticeDay + 3 ≤ eventDay := by
  simp [publicNoticeCompliant]

example : publicNoticeCompliant True False True (some 7) 10 := by simp [publicNoticeCompliant]
example : ¬ publicNoticeCompliant True True False (some 8) 10 := by simp [publicNoticeCompliant]
example : ¬ publicNoticeCompliant True False True none 10 := by simp [publicNoticeCompliant]
example : publicNoticeCompliant True False False none 10 := by simp [publicNoticeCompliant]

/- 原文 · 第三十条
第三十条 读者在图书馆应当履行下列义务：

（一）爱护馆藏文献信息资料和公共设施；

（二）按照规定日期归还所借馆藏文献信息资料，超过规定日期的，应当按照规定交纳滞还费；

（三）遵守图书馆有关维护公共秩序的规章制度。
-/

/-- 到期日和实际归还日采用同一连续的日期编号。 -/
def lateFeeDueOnReturn (dueDay returnDay : Nat) : Prop :=
  dueDay < returnDay

theorem noLateFeeForTimelyReturn (dueDay returnDay : Nat) :
    ¬ lateFeeDueOnReturn dueDay returnDay ↔ returnDay ≤ dueDay := by
  exact Nat.not_lt

example : lateFeeDueOnReturn 10 11 := by simp [lateFeeDueOnReturn]
example : ¬ lateFeeDueOnReturn 10 10 := by simp [lateFeeDueOnReturn]
example : ¬ lateFeeDueOnReturn 10 9 := by simp [lateFeeDueOnReturn]

/- 原文 · 第四十条
第四十条
首都图书馆是本市出版物版本的收藏单位。出版单位应当在公开出版物发行后2个月内，向首都图书馆送缴两套出版物。

首都图书馆应当在接到出版物之后进行公开展陈，展陈时间不得少于2个月。
-/

/-- 各日期以同一连续编号表示。送缴截止日为发行后两个月的截止日。 -/
def publicationDepositCompliant (issueDay depositDueDay depositDay copies : Nat) : Prop :=
  issueDay ≤ depositDay ∧ depositDay ≤ depositDueDay ∧ 2 ≤ copies

/-- 最早结束日为开始公开展陈后达到两个月的日期。 -/
def publicationDisplayCompliant (publicDisplay : Prop)
    (receiptDay startDay earliestEndDay endDay : Nat) : Prop :=
  publicDisplay ∧ receiptDay ≤ startDay ∧ earliestEndDay ≤ endDay

theorem exactDeadlinesSatisfyDepositAndDisplay
    (issueDay depositDueDay receiptDay startDay earliestEndDay : Nat)
    (issueBeforeDue : issueDay ≤ depositDueDay) (receivedBeforeStart : receiptDay ≤ startDay) :
    publicationDepositCompliant issueDay depositDueDay depositDueDay 2 ∧
      publicationDisplayCompliant True receiptDay startDay earliestEndDay earliestEndDay :=
  ⟨⟨issueBeforeDue, Nat.le_refl _, Nat.le_refl _⟩,
    ⟨trivial, receivedBeforeStart, Nat.le_refl _⟩⟩

example : publicationDepositCompliant 10 71 71 2 := by simp [publicationDepositCompliant]
example : ¬ publicationDepositCompliant 10 71 72 2 := by simp [publicationDepositCompliant]
example : ¬ publicationDepositCompliant 10 71 71 1 := by simp [publicationDepositCompliant]
example : publicationDisplayCompliant True 72 73 134 134 := by simp [publicationDisplayCompliant]
example : ¬ publicationDisplayCompliant True 72 73 134 133 := by simp [publicationDisplayCompliant]

end LocalLaw.«北京市».«图书馆条例»
