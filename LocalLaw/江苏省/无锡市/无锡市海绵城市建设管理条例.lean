import Std

/- 《无锡市海绵城市建设管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2023-12-12，施行日 2024-02-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市海绵城市建设管理条例»

/- 原文
第十九条　实行施工图审查或者审批的建设项目，施工图审查机构或者专家评审委员会应当审查海绵城市设计专篇落实海绵城市建设管控指标的情况；其他建设项目，建设单位应当在施工图设计文件中落实海绵城市建设管控指标。
-/

/- 建设项目施工图环节的海绵城市建设管控指标。对实行施工图审查或审批的项目，由施工图审查机构或专家评审委员会审查设计专篇；其他项目由建设单位在施工图设计文件中落实指标。 -/
inductive IndicatorDuty where
  | reviewSpecialDesign
  | implementInConstructionDrawings
  deriving DecidableEq

def indicatorDuty (drawingReview drawingApproval : Bool) : IndicatorDuty :=
  if drawingReview || drawingApproval then .reviewSpecialDesign
  else .implementInConstructionDrawings

theorem approval_alone_requires_special_design_review :
    indicatorDuty false true = .reviewSpecialDesign := by decide

example : indicatorDuty true false = .reviewSpecialDesign := by decide
example : indicatorDuty false false = .implementInConstructionDrawings := by decide

/- 原文
第四十一条　违反本条例第二十四条第三款规定，未经验收或者验收不合格的海绵城市设施交付使用的，由住房城乡建设或者其他有关部门责令改正，处工程合同价款百分之二以上百分之四以下的罚款；造成损失的，依法承担赔偿责任。
-/

/- 未经验收或验收不合格即交付使用时的罚款幅度。海绵城市设施已交付使用且未经或未通过验收时，罚款为工程合同价款的百分之二至百分之四，含上下限。以同一最小货币单位交叉相乘，不作金额取整。 -/
def fineAllowed (delivered accepted : Bool) (contractPrice fine : Nat) : Bool :=
  delivered && !accepted &&
    decide (2 * contractPrice ≤ 100 * fine) &&
    decide (100 * fine ≤ 4 * contractPrice)

theorem accepted_facility_excludes_article_fine (delivered : Bool) (price fine : Nat) :
    fineAllowed delivered true price fine = false := by
  cases delivered <;> simp [fineAllowed]

example : fineAllowed true false 10000 200 = true := by decide
example : fineAllowed true false 10000 400 = true := by decide
example : fineAllowed true false 10000 401 = false := by decide
example : fineAllowed false false 10000 300 = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市海绵城市建设管理条例»


/- 《无锡市海绵城市建设管理条例》
无锡市人民代表大会常务委员会 · 索引公布日 2023-12-12，施行日 2024-02-01
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
-/

namespace LocalLaw.«江苏省».«无锡市».«无锡市海绵城市建设管理条例».Extra31

/- 原文
第三十一条　禁止向海绵城市设施排放、倾倒易堵塞物以及易燃易爆、有毒有害、易腐蚀性物质等危害海绵城市设施的行为。
-/

/- 设施排放倾倒禁令。禁止向海绵城市设施排放、倾倒危害设施的所列及类似物质。 -/
def spongeCityDumpingBanned (spongeCityFacility dischargeOrDump harmfulSubstance : Bool) : Bool :=
  spongeCityFacility && dischargeOrDump && harmfulSubstance
theorem spongeCityDumpingBanIff (spongeCityFacility dischargeOrDump harmfulSubstance : Bool) :
    spongeCityDumpingBanned spongeCityFacility dischargeOrDump harmfulSubstance = true ↔
    spongeCityFacility = true ∧ dischargeOrDump = true ∧ harmfulSubstance = true := by
  simp [spongeCityDumpingBanned, Bool.and_eq_true, and_assoc]
example : spongeCityDumpingBanned true true true = true := by decide
example : spongeCityDumpingBanned true true false = false := by decide

end LocalLaw.«江苏省».«无锡市».«无锡市海绵城市建设管理条例».Extra31
