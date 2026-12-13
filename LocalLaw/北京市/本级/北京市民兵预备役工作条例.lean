import Std

/-
《北京市民兵预备役工作条例》 · 1994年9月9日通过，1994年12月1日起施行
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd
-/

namespace LocalLaw.«北京市».«民兵预备役工作»

/- 原文
第十五条
民兵、预备役人员参加军事训练期间原有的待遇不变。是农村村民的，比照当地同等劳动力的收入水平由所在乡、镇人民政府给予误工补贴；是企业、事业单位职工的，由所在单位照发工资和奖金；是城市个体工商者和待业人员的，由所在街道办事处给予适当补助。

民兵、预备役人员参加军事训练期间的伙食补助和往返交通费，比照国家和本市有关规定办理。
-/

-- 仅建模参加军事训练的企业、事业单位职工由所在单位照发工资和奖金的要求。
@[reducible]
def employeePayMeetsArticle (wagesPaidAsUsual bonusesPaidAsUsual : Bool) : Prop :=
  wagesPaidAsUsual = true ∧ bonusesPaidAsUsual = true

theorem employeePayRequiresWagesAndBonuses (wages bonuses : Bool) :
    employeePayMeetsArticle wages bonuses ↔ wages = true ∧ bonuses = true := Iff.rfl

example : employeePayMeetsArticle true true := by decide
example : ¬ employeePayMeetsArticle true false := by decide
example : ¬ employeePayMeetsArticle false true := by decide

end LocalLaw.«北京市».«民兵预备役工作»


/- 《北京市民兵预备役工作条例》
北京市人民代表大会常务委员会 · 国家库快照版本 4028abcc612777930161280f56854fbd
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f56854fbd
-/

namespace LocalLaw.«北京市».«本级».«北京市民兵预备役工作条例».Extra6

/- 原文
第六条　依照法律服兵役和参加民兵组织是中华人民共和国公民的光荣义务。凡18岁至35岁符合服兵役条件的本市男性公民，除正在服现役的以外，应当参加民兵组织、服预备役。
根据需要，吸收女性公民参加基干民兵组织。
-/

/- 预备役义务的年龄、现役例外及女性招收。本市符合条件的男性公民十八至三十五周岁且未服现役，依原条参加；女性公民按需要吸收参加基干民兵组织 -/
def reserveServiceRequiredByArchivedRule
    (beijingMaleCitizen serviceEligible servesNow : Bool) (age : Nat) : Bool :=
  beijingMaleCitizen && serviceEligible && !servesNow && decide (18 ≤ age ∧ age ≤ 35)

def women'sBasicMilitiaRecruitmentAllowed (femaleCitizen needEstablished : Bool) : Bool :=
  femaleCitizen && needEstablished

theorem reserveServiceAgeBoundaries :
    reserveServiceRequiredByArchivedRule true true false 18 = true ∧
    reserveServiceRequiredByArchivedRule true true false 35 = true ∧
    reserveServiceRequiredByArchivedRule true true false 36 = false := by decide

example : women'sBasicMilitiaRecruitmentAllowed true true = true := by decide
example : reserveServiceRequiredByArchivedRule true true true 18 = false := by decide

/- 原文
第十二条　民兵、预备役部队军事训练所需场地、武器装备应当得到保障。军事训练器材、教材，应当严格管理，不得挪作他用。
-/

/- 训练器材教材的管理责任。相关训练器材和教材应严格管理且禁止挪作他用 -/
def trainingResourcesDiversionBan (designatedTrainingMaterials designatedInstructionalMaterials divertedToOtherPurpose : Bool) : Bool :=
  (designatedTrainingMaterials || designatedInstructionalMaterials) && divertedToOtherPurpose

theorem trainingResourcesDiversionBanBoundary :
    trainingResourcesDiversionBan true true true = true ∧ trainingResourcesDiversionBan true true false = false := by decide

example : trainingResourcesDiversionBan true true true = true := by decide
example : trainingResourcesDiversionBan true true false = false := by decide

end LocalLaw.«北京市».«本级».«北京市民兵预备役工作条例».Extra6
