import Std

/- 《荆门市城市管理条例》
荆门市人民代表大会常务委员会 · 索引公布日 2026-08-12，施行日 2026-08-15
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0476854dc761d
-/

namespace LocalLaw.«湖北省».«荆门市».«荆门市城市管理条例»

/- 原文
第二十二条　禁止下列影响街面秩序的行为：
（一）在城市道路和步行街、商业集中区等重点街区组织商业游行、散发宣传品、兜售物品；
（二）在城市道路两侧临街门店前搭建不符合城市容貌标准的移动式遮阳篷、遮雨篷等设施；
（三）在城市主要街道和重点区域设置废旧物品回收站点。
对影响街面秩序的城市乞讨人员，城市管理、公安、民政等有关部门应当按照各自职责做好管理、救助工作。
-/

/- 第一款第二项临街门店前设施。禁止在城市道路两侧临街门店前搭建不符合城市容貌标准的移动式遮阳篷、遮雨篷等设施。 -/
def canopyProhibited (atStreetShop coveredFacility meetsStandard : Bool) : Prop :=
  atStreetShop = true ∧ coveredFacility = true ∧ meetsStandard = false

theorem compliantCanopyNotProhibited (s f : Bool) : ¬ canopyProhibited s f true := by
  intro h
  cases h.2.2

example : canopyProhibited true true false := by unfold canopyProhibited; decide
example : ¬ canopyProhibited false true false := by unfold canopyProhibited; decide

/- 原文
第三十一条　在噪声敏感建筑物集中区域，禁止夜间进行产生噪声的建筑施工作业，但是抢修、抢险施工作业，因生产工艺要求或者其他特殊需要必须连续施工作业的除外。
因特殊需要必须连续施工作业的，应当依法取得住房和城乡建设主管部门出具的连续施工作业证明，并在施工现场显著位置公示或者以其他方式公告附近居民。
-/

/- 第一款夜间建筑施工禁止及例外。噪声敏感建筑物集中区域内禁止夜间进行产生噪声的建筑施工，抢修、抢险或因工艺要求或其他特殊需要必须连续施工的除外。 -/
def nightConstructionProhibited
    (sensitiveArea night noisy emergencyRepair emergencyResponse continuousRequired : Bool) : Prop :=
  sensitiveArea = true ∧ night = true ∧ noisy = true ∧
    emergencyRepair = false ∧ emergencyResponse = false ∧ continuousRequired = false

theorem nightConstructionProhibited_iff (r e c : Bool) :
    nightConstructionProhibited true true true r e c ↔
      r = false ∧ e = false ∧ c = false := by
  simp [nightConstructionProhibited]

example : nightConstructionProhibited true true true false false false := by
  unfold nightConstructionProhibited
  decide
example : ¬ nightConstructionProhibited true true true false true false := by
  unfold nightConstructionProhibited
  decide

/- 原文
第四十五条　自然资源主管部门应当对未取得建设工程规划许可证、乡村建设规划许可证或者未按照建设工程规划许可证、乡村建设规划许可证规定建设的行为进行核实认定。对认定为违法建设行为的，应当区分是否可以采取改正措施消除对规划实施影响的情形。
-/

/- 规划许可证相关违法建设的核实认定。主管部门对缺少应具备的规划许可证或未按许可证规定建设的行为进行核实认定。 -/
def mustVerifyConstruction (requiredPermitHeld compliesWithPermit : Bool) : Prop :=
  requiredPermitHeld = false ∨ compliesWithPermit = false

theorem permitDeviationRequiresVerification (held : Bool) :
    mustVerifyConstruction held false := Or.inr rfl

example : mustVerifyConstruction false true := by unfold mustVerifyConstruction; decide
example : ¬ mustVerifyConstruction true true := by unfold mustVerifyConstruction; decide

end LocalLaw.«湖北省».«荆门市».«荆门市城市管理条例»
