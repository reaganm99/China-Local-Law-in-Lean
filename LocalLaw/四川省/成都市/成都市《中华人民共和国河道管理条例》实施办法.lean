import Std

/- 《成都市《中华人民共和国河道管理条例》实施办法》
成都市人民代表大会常务委员会 · 索引公布日 2021-09-30，施行日 2021-11-01
https://flk.npc.gov.cn/detail?id=ff8081817dc68bb1017dda95f8511e2f
-/

namespace LocalLaw.«四川省».«成都市».«成都市《中华人民共和国河道管理条例》实施办法»

/- 原文
第一条　为了加强河道管理，保障防洪安全与抗旱需要，改善河道生态环境，弘扬水文化，发挥江河湖泊的综合效益，根据《中华人民共和国水法》《中华人民共和国防洪法》《中华人民共和国长江保护法》《中华人民共和国河道管理条例》等法律法规，结合成都市实际，制定本实施办法。
-/

/- 立法目的。依条文列举目的 -/
/- 目的编号：0 河道管理、1 防洪安全与抗旱、2 改善河道生态、3 弘扬水文化、4 发挥江河湖泊综合效益。 -/
def statutoryPurpose (objective : Nat) : Bool := objective == 0 || objective == 1 || objective == 2 || objective == 3 || objective == 4

theorem statutoryPurposeRule : ∀ objective : Fin 5, statutoryPurpose objective.val = true := by decide

example : statutoryPurpose 0 = true := by decide
example : statutoryPurpose 5 = false := by decide

/- 原文
第八条　本市行政区域内的河道实行按水系统一管理和分级管理相结合的原则。除岷江、沱江干流和都江堰河系的蒲阳河（含清白江）、柏条河（含毗河）、走马河（含清水河）、江安河、沙沟河、黑石河等省管河道外，湔江、北河、西河、南河、斜江河、䢺江河、蒲江河、临溪河、锦江和中心城区的沙河、干河、磨底河、沙河排洪河、西郊河、饮马河、浣花溪、金牛支渠、二道河、石牛堰等为市管河道；其余河道为区（市）县管河道。
-/

/- 管理级别。省管河道优先归省，列明的其他市管河道归市，其余由区（市）县管理 -/
/- 2 省管，1 市管，0 区（市）县管。 -/
def riverAuthority (provincial listedMunicipal : Bool) : Nat := if provincial then 2 else if listedMunicipal then 1 else 0

theorem riverAuthorityRule (listedMunicipal : Bool) : riverAuthority true listedMunicipal = 2 := by rfl

example : riverAuthority false true = 1 := by decide
example : riverAuthority false false = 0 := by decide

/- 原文
第九条　市和区（市）县人民政府应当按照相关法律法规确定的标准，依法划定河道两侧管理范围和保护范围，应当与国土空间规划相关管控要求、城市规划蓝线相协调；并履行分级管理职责，设置相应的保护标识。划定的河道管理范围和保护范围，应当由本级人民政府统一备案，划定结果向社会公布。
有堤防的河段，其管理范围为两岸堤防之间的水域、沙洲、滩地（包括可耕地）、行洪区、两岸堤防和护堤地。具体管理范围按照下列规定划定:
（一）岷江干流（含金马河）、沱江干流为堤防外坡脚以外三十米以内，堤防外无坡脚的为堤顶以外三十米以内。
（二）湔江、北河、西河、南河、斜江河、䢺江河、蒲江河、临溪河、锦江（锦江、青羊、金牛、武侯、成华等五城区段除外）为堤防外坡脚以外二十米以内，堤防外无坡脚的为堤顶以外二十米以内。
（三）五城区段河道管理范围：锦江为堤防外坡脚十六米以内；沙河、干河为堤防外坡脚十二米以内；沙河排洪河为堤防外坡脚以外十米以内；西郊河、饮马河、磨底河、浣花溪、金牛支渠、二道河、石牛堰为堤防外坡脚以外五米以内。堤防外无坡脚的按上述距离由堤顶向外划定管理范围。
（四）其余河道为堤防外坡脚以外十米以内，无堤防外坡脚为堤顶以外十米以内。
无堤防的河段，其管理范围根据历史最高洪水位或者设计洪水位确定。
-/

/- 有堤河段外侧管理宽度。按原文河段分组确定有堤河段外侧管理宽度，按外坡脚或缺少外坡脚时的堤顶起算 -/
inductive LeveeReach where
  | mainStem | listedOutside | urbanJin | urbanShaOrGan | urbanFloodChannel | urbanSmall | other
def leveeWidth (reach : LeveeReach) : Nat :=
  match reach with
  | .mainStem => 30
  | .listedOutside => 20
  | .urbanJin => 16
  | .urbanShaOrGan => 12
  | .urbanSmall => 5
  | .urbanFloodChannel | .other => 10

theorem leveeWidthRule : leveeWidth .mainStem = 30 := by rfl

example : leveeWidth .urbanShaOrGan = 12 := by decide
example : leveeWidth .urbanSmall ≠ 10 := by decide

/- 原文
第十条　河道保护范围应当按照下列规定确定：
（一）岷江干流（含金马河）、沱江干流为河道管理范围以外一百米以内；
（二）湔江、北河、西河、南河、斜江河、䢺江河、蒲江河、临溪河、锦江（五城区段除外）为河道管理范围以外五十米以内；
（三）其余河道为河道管理范围以外不小于二十米。
-/

/- 保护宽度。以管理范围外侧宽度计，干流一百米以内，列明普通河段五十米以内，其余至少二十米 -/
inductive ProtectionReach where
  | mainStem | listed | other
def protectionWidth (reach : ProtectionReach) (width : Nat) : Bool :=
  match reach with
  | .mainStem => width ≤ 100
  | .listed => width ≤ 50
  | .other => 20 ≤ width

theorem protectionWidthRule : protectionWidth .other 20 = true := by decide

example : protectionWidth .listed 50 = true := by decide
example : protectionWidth .mainStem 101 = false := by decide

/- 原文
第十五条　作为区（市）县边界的河道，或者跨区（市）县的河道，未经有关各方达成协议或者共同的上一级水行政主管部门批准，禁止单方面修建排水、阻水、引水、蓄水工程以及河道整治工程。
-/

/- 单方面工程禁止。边界或跨区河道的列明工程，在无各方协议及共同上一级主管部门批准时不得单方修建 -/
def unilateralWorkProhibited (crossDistrict coveredWork unilateral agreement approval : Bool) : Bool := crossDistrict && coveredWork && unilateral && !agreement && !approval

theorem unilateralWorkProhibitedRule   : unilateralWorkProhibited true true true false false = true := by simp [unilateralWorkProhibited, *]

example : unilateralWorkProhibited true true true false false = true := by decide
example : unilateralWorkProhibited true true true false true = false := by decide

/- 原文
第二十五条　凡对堤防、护岸和其他水工程设施造成损坏、河道淤积的，由责任者负责修复、清淤或者承担相应费用。
-/

/- 损害责任。对所列水工程设施造成损坏或者造成淤积的责任者，承担修复、清淤或者相应费用 -/
def remedyRequired (damage silting : Bool) : Bool := damage || silting

theorem remedyRequiredRule (silting : Bool)  : remedyRequired true silting = true := by simp [remedyRequired, *]

example : remedyRequired false true = true := by decide
example : remedyRequired false false = false := by decide

end LocalLaw.«四川省».«成都市».«成都市《中华人民共和国河道管理条例》实施办法»
