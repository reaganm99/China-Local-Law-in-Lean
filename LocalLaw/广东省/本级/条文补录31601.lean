import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《广东省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f224ef41a03fe
原文节选
第二十二条（节选）　文物保护单位的保护范围内
特定区域内外与界线核定
-/
def areaMatch_796684305ebc_22 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "文物保护单位的保护范围" day = some zone ∧ within point zone day = some true)
theorem rule_796684305ebc_22 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_796684305ebc_22 point zone day area within = true ↔ area "文物保护单位的保护范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_796684305ebc_22]
example : areaMatch_796684305ebc_22 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_796684305ebc_22 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_796684305ebc_22 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_796684305ebc_22 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《广东省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301766aba19407eea
原文节选
第二十三条（节选）　水利工程保护范围内
特定区域内外与界线核定
-/
def areaMatch_986893156eb5_23 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "水利工程保护范围" day = some zone ∧ within point zone day = some true)
theorem rule_986893156eb5_23 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_986893156eb5_23 point zone day area within = true ↔ area "水利工程保护范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_986893156eb5_23]
example : areaMatch_986893156eb5_23 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_986893156eb5_23 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_986893156eb5_23 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_986893156eb5_23 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《广东省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a4905d1207c65
原文节选
第二十一条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_853061e5b1f4_21 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_853061e5b1f4_21 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_853061e5b1f4_21 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_853061e5b1f4_21]
example : areaMatch_853061e5b1f4_21 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_853061e5b1f4_21 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_853061e5b1f4_21 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_853061e5b1f4_21 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第十八条（节选）　开发区内
特定区域内外与界线核定
-/
def areaMatch_9c7d64412b9d_18 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "开发区" day = some zone ∧ within point zone day = some true)
theorem rule_9c7d64412b9d_18 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_9c7d64412b9d_18 point zone day area within = true ↔ area "开发区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_9c7d64412b9d_18]
example : areaMatch_9c7d64412b9d_18 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_9c7d64412b9d_18 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_9c7d64412b9d_18 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_9c7d64412b9d_18 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第十九条（节选）　开发区内
特定区域内外与界线核定
-/
def areaMatch_9c7d64412b9d_19 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "开发区" day = some zone ∧ within point zone day = some true)
theorem rule_9c7d64412b9d_19 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_9c7d64412b9d_19 point zone day area within = true ↔ area "开发区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_9c7d64412b9d_19]
example : areaMatch_9c7d64412b9d_19 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_9c7d64412b9d_19 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_9c7d64412b9d_19 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_9c7d64412b9d_19 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第二十六条（节选）　开发区内
特定区域内外与界线核定
-/
def areaMatch_9c7d64412b9d_26 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "开发区" day = some zone ∧ within point zone day = some true)
theorem rule_9c7d64412b9d_26 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_9c7d64412b9d_26 point zone day area within = true ↔ area "开发区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_9c7d64412b9d_26]
example : areaMatch_9c7d64412b9d_26 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_9c7d64412b9d_26 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_9c7d64412b9d_26 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_9c7d64412b9d_26 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《湛江经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de24841ce9
原文节选
第二十八条（节选）　开发区内
特定区域内外与界线核定
-/
def areaMatch_9c7d64412b9d_28 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "开发区" day = some zone ∧ within point zone day = some true)
theorem rule_9c7d64412b9d_28 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_9c7d64412b9d_28 point zone day area within = true ↔ area "开发区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_9c7d64412b9d_28]
example : areaMatch_9c7d64412b9d_28 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_9c7d64412b9d_28 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_9c7d64412b9d_28 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_9c7d64412b9d_28 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
