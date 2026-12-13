import Std

/- 《徐州市城市市容和环境卫生管理条例》
徐州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127cacbf30b37
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市城市市容和环境卫生管理条例»

/- 原文
第三十一条　使用音响设备不得违反噪音管理规定；生产、施工作业产生的噪音，不得超过国家规定的标准；在居民区内施工产生噪音妨碍居民生活的，二十二时至次日六时之间不得施工，因抢修、抢险进行的施工除外。
-/

/- 居民区夜间施工。以小时和分钟判定跨午夜的限制时段，并纳入扰民及抢修抢险例外。 -/
def nightConstructionBan (minuteOfDay : Nat)
    (residential disturbing emergencyRepair emergencyResponse : Bool) : Bool :=
  (minuteOfDay < 1440) && ((1320 ≤ minuteOfDay) || (minuteOfDay < 360)) &&
    residential && disturbing && !emergencyRepair && !emergencyResponse

theorem overnight_construction_ban :
    nightConstructionBan 1320 true true false false = true ∧
    nightConstructionBan 359 true true false false = true ∧
    nightConstructionBan 360 true true false false = false ∧
    nightConstructionBan 1320 true true true false = false ∧
    nightConstructionBan 1320 true true false true = false := by
  decide

example : nightConstructionBan 0 true true false false = true := by decide
example : nightConstructionBan 1320 true false false false = false := by decide

/- 原文
第四十一条　当事人对行政处罚决定不服的，可以依法申请行政复议或者提起行政诉讼，逾期不申请行政复议，也不提起行政诉讼，又不履行行政处罚决定的，由作出行政处罚决定的机关申请人民法院强制执行。
-/

/- 行政处罚决定的强制执行申请。以法定期限已经届满且未申请复议、未起诉、未履行作为作出处罚决定机关向法院申请强制执行的条件。 -/
def applyForCourtEnforcement (deadlinePassed reconsiderationFiled
    lawsuitFiled performed : Bool) : Bool :=
  deadlinePassed && !reconsiderationFiled && !lawsuitFiled && !performed

theorem enforcement_requires_all_conditions (deadlinePassed reconsiderationFiled
    lawsuitFiled performed : Bool) :
    applyForCourtEnforcement deadlinePassed reconsiderationFiled lawsuitFiled performed = true ↔
      deadlinePassed = true ∧ reconsiderationFiled = false ∧ lawsuitFiled = false ∧
        performed = false := by
  cases deadlinePassed <;> cases reconsiderationFiled <;> cases lawsuitFiled <;>
    cases performed <;> decide

example : applyForCourtEnforcement true false false false = true := by decide
example : applyForCourtEnforcement true false true false = false := by decide

end LocalLaw.«江苏省».«徐州市».«徐州市城市市容和环境卫生管理条例»


/- 《徐州市城市市容和环境卫生管理条例》
徐州市人民代表大会常务委员会 · 国家库快照版本 4028abcc61277793016127cacbf30b37
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cacbf30b37
-/

namespace LocalLaw.«江苏省».«徐州市».«徐州市城市市容和环境卫生管理条例».Extra13

/- 原文
第十三条　市区主要道路两侧和重要路段、景区内单位和经营者设置夜景灯光，损坏的应当修复。
-/

/- 全文。市区规定路段或景区内单位及经营者的夜景灯光损坏应修复。 -/
def nightLightingRepair13 (unitOrBusiness mainRoad importantSection scenicSite damagedNightLighting : Bool) : Bool := unitOrBusiness && (mainRoad || importantSection || scenicSite) && damagedNightLighting
def nightLightingRequired13 (unitOrBusiness mainRoad importantSection scenicSite : Bool) : Bool :=
  unitOrBusiness && (mainRoad || importantSection || scenicSite)

example : nightLightingRequired13 true true false false = true := rfl
example : nightLightingRequired13 true false false false = false := rfl

theorem nightLightingRepair13Positive : nightLightingRepair13 true false false true true = true := rfl
example : nightLightingRepair13 true false false true true = true := rfl
example : nightLightingRepair13 false false false true true = false := rfl

/- 原文
第十八条　沿街单位、店面的名牌字号，用字应当规范，橱窗内应当陈列整齐、美观，配有灯饰。
-/

/- 全文。沿街单位店面用字规范、橱窗陈列整齐美观并配灯饰。 -/
def streetDisplayStandards18 (streetFacingPremises properCharacters displayOrderly lighting : Bool) : Bool := streetFacingPremises && properCharacters && displayOrderly && lighting
theorem streetDisplayStandards18Positive : streetDisplayStandards18 true true true true = true := rfl
example : streetDisplayStandards18 true true true true = true := rfl
example : streetDisplayStandards18 true true false true = false := rfl

end LocalLaw.«江苏省».«徐州市».«徐州市城市市容和环境卫生管理条例».Extra13
