import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《辽宁省公路条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b2e5424dc2d47
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_fd7c93069473_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_fd7c93069473_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_fd7c93069473_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_fd7c93069473_2]
example : areaMatch_fd7c93069473_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_fd7c93069473_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_fd7c93069473_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_fd7c93069473_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《辽宁省动物防疫条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f0b0003072
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_5f807ff1a5ba_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_5f807ff1a5ba_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_5f807ff1a5ba_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_5f807ff1a5ba_2]
example : areaMatch_5f807ff1a5ba_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_5f807ff1a5ba_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_5f807ff1a5ba_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_5f807ff1a5ba_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《辽宁省大伙房水库输水工程保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fafed03be3
原文节选
第十七条（节选）　水工程保护范围内
特定区域内外与界线核定
-/
def areaMatch_f03923fd2e64_17 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "水工程保护范围" day = some zone ∧ within point zone day = some true)
theorem rule_f03923fd2e64_17 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_f03923fd2e64_17 point zone day area within = true ↔ area "水工程保护范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_f03923fd2e64_17]
example : areaMatch_f03923fd2e64_17 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_f03923fd2e64_17 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_f03923fd2e64_17 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_f03923fd2e64_17 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《辽宁省娱乐饮食服务场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5beeb018a1b15043b64e3
原文节选
第三条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_444a3ba97230_3 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_444a3ba97230_3 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_444a3ba97230_3 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_444a3ba97230_3]
example : areaMatch_444a3ba97230_3 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_444a3ba97230_3 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_444a3ba97230_3 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_444a3ba97230_3 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《辽宁省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe2d133f4b
原文节选
第八条（节选）　城市规划区内
特定区域内外与界线核定
-/
def areaMatch_13dc0411ae5a_8 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "城市规划区" day = some zone ∧ within point zone day = some true)
theorem rule_13dc0411ae5a_8 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_13dc0411ae5a_8 point zone day area within = true ↔ area "城市规划区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_13dc0411ae5a_8]
example : areaMatch_13dc0411ae5a_8 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_13dc0411ae5a_8 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_13dc0411ae5a_8 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_13dc0411ae5a_8 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第三条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_74cae7631d21_3 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_74cae7631d21_3 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_74cae7631d21_3 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_74cae7631d21_3]
example : areaMatch_74cae7631d21_3 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_74cae7631d21_3 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_74cae7631d21_3 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_74cae7631d21_3 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《辽宁省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b149d62017b29a2f3411ca8
原文节选
第二十三条（节选）　水利工程保护范围内
特定区域内外与界线核定
-/
def areaMatch_9e757a629462_23 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "水利工程保护范围" day = some zone ∧ within point zone day = some true)
theorem rule_9e757a629462_23 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_9e757a629462_23 point zone day area within = true ↔ area "水利工程保护范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_9e757a629462_23]
example : areaMatch_9e757a629462_23 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_9e757a629462_23 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_9e757a629462_23 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_9e757a629462_23 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
