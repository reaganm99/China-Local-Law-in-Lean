import Std

/-
《北京市国家工作人员宪法宣誓组织办法》 · 2015年11月27日通过，2018年3月30日修正
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601659d16e44710b9
-/

namespace LocalLaw.«北京市».«宪法宣誓程序»

/- 原文
第八条　宣誓场所应当庄重、严肃，悬挂中华人民共和国国旗或者国徽。宣誓仪式应当奏唱中华人民共和国国歌。
宣誓仪式根据情况，可以采取单独宣誓或者集体宣誓的形式。单独宣誓时，宣誓人应当左手抚按《中华人民共和国宪法》，右手举拳，诵读誓词。集体宣誓时，由一人领誓，领誓人左手抚按《中华人民共和国宪法》，右手举拳，领诵誓词；其他宣誓人整齐排列，右手举拳，跟诵誓词。诵读誓词后，宣誓人报出自己姓名。
-/

-- 本模型判断第八条首段的场所和国歌要求。
@[reducible]
def venueAndAnthemCompliant (solemn flag emblem anthem : Bool) : Prop :=
  solemn = true ∧ (flag = true ∨ emblem = true) ∧ anthem = true

theorem flagOrEmblemStillRequiresAnthem (solemn flag emblem : Bool) :
    ¬ venueAndAnthemCompliant solemn flag emblem false := by
  simp [venueAndAnthemCompliant]

example : venueAndAnthemCompliant true true false true := by decide
example : venueAndAnthemCompliant true false true true := by decide
example : ¬ venueAndAnthemCompliant true false false true := by decide

/- 原文
第九条　由市人民代表大会会议主席团组织的宣誓仪式，一般在市人民代表大会全体会议上进行。
新一届市人大常委会组成人员和市人民代表大会专门委员会组成人员的集体宣誓可以分批进行，主任、副主任、秘书长的集体宣誓，由市人大常委会主任领誓，市人大常委会委员、市人民代表大会专门委员会组成人员的集体宣誓，由一人领誓；市长、副市长的集体宣誓，由市长领誓；市监察委员会主任、市高级人民法院院长分别单独宣誓。
-/

-- 限于市人大会议主席团组织的这两类职务的仪式。
@[reducible]
def individualOathsCompliant (commissionHeadIndividual courtHeadIndividual : Bool) : Prop :=
  commissionHeadIndividual = true ∧ courtHeadIndividual = true

theorem commissionAndCourtHeadsSwearIndividually (commissionHead courtHead : Bool)
    (jointOath : commissionHead = false ∨ courtHead = false) :
    ¬ individualOathsCompliant commissionHead courtHead := by
  intro compliant
  rcases jointOath with h | h
  · simp [h, individualOathsCompliant] at compliant
  · simp [h, individualOathsCompliant] at compliant

example : individualOathsCompliant true true := by decide
example : ¬ individualOathsCompliant true false := by decide
example : ¬ individualOathsCompliant false true := by decide

/- 原文
第十条　由市人大常委会主任会议组织的宣誓仪式，一般在市人大常委会全体会议上进行。
市人民检察院检察长经最高人民检察院检察长提请全国人大常委会批准后单独宣誓。
新一届市人大常委会代表资格审查委员会组成人员、副秘书长和各工作机构主任、副主任的集体宣誓，由一人领誓；其中，同时担任市人大常委会、市人民代表大会专门委员会组成人员，在市人民代表大会会议期间已经进行宪法宣誓的，可以不再进行。
新一届市人民政府秘书长和组成部门的局长、主任的集体宣誓，由秘书长领誓；市监察委员会副主任、委员，市各中级人民法院、北京知识产权法院院长和市人民检察院各分院检察长的集体宣誓，由一人领誓。
-/

-- 限于第三段所列新一届市人大常委会代表资格审查委员会组成人员、
-- 副秘书长和各工作机构主任、副主任。兼任身份须依第三段核实。
@[reducible]
def maySkipRepeatOath (qualifyingConcurrentRole alreadySwornDuringAssembly : Bool) : Prop :=
  qualifyingConcurrentRole = true ∧ alreadySwornDuringAssembly = true

theorem repeatOathExemptionRequiresPriorOath (alreadySworn : Bool) :
    maySkipRepeatOath true alreadySworn ↔ alreadySworn = true := by
  simp [maySkipRepeatOath]

example : maySkipRepeatOath true true := by decide
example : ¬ maySkipRepeatOath true false := by decide
example : ¬ maySkipRepeatOath false true := by decide

/- 原文
第十三条　宪法宣誓应当在国家工作人员依照法定程序产生后及时进行，一般不超过三十日。
-/

-- 参数为依法产生后至宣誓所经日数，仅判断通常的三十日上限。
@[reducible]
def withinOrdinaryOathPeriod (daysAfterLawfulSelection : Nat) : Prop :=
  daysAfterLawfulSelection ≤ 30

theorem thirtiethDayMeetsOrdinaryTimeLimit :
    withinOrdinaryOathPeriod 30 ∧ ¬ withinOrdinaryOathPeriod 31 := by decide

example : withinOrdinaryOathPeriod 1 := by decide
example : ¬ withinOrdinaryOathPeriod 45 := by decide

end LocalLaw.«北京市».«宪法宣誓程序»


/- 《北京市国家工作人员宪法宣誓组织办法》
北京市人民代表大会常务委员会 · 索引公布日 2018-03-30，施行日 2018-03-30
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601659d16e44710b9
-/

namespace LocalLaw.«北京市».«本级».«北京市国家工作人员宪法宣誓组织办法».Extra7

/- 原文
第七条　宣誓誓词如下：
我宣誓：忠于中华人民共和国宪法，维护宪法权威，履行法定职责，忠于祖国、忠于人民，恪尽职守、廉洁奉公，接受人民监督，为建设富强民主文明和谐美丽的社会主义现代化强国努力奋斗！
-/

/- 誓词所列的核心承诺。誓词包括忠于宪法、维护宪法权威、履行法定职责及接受人民监督等 -/
def constitutionalOathRequiredClauses (loyalToConstitution upholdsConstitutionalAuthority performsLegalDuties acceptsPublicSupervision : Bool) : Bool :=
  loyalToConstitution && upholdsConstitutionalAuthority && performsLegalDuties && acceptsPublicSupervision

theorem constitutionalOathRequiredClausesBoundary :
    constitutionalOathRequiredClauses true true true true = true ∧ constitutionalOathRequiredClauses true true true false = false := by decide

example : constitutionalOathRequiredClauses true true true true = true := by decide
example : constitutionalOathRequiredClauses true true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市国家工作人员宪法宣誓组织办法».Extra7
