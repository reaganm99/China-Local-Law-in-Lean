import Std

/- 仅核对引文中的空间条件。以原条所指的人员、事物或活动及相关时点为前提，区域由原条、有效划界和具体属地共同指定。
   area 是该时点的区划标识。within 按地点、区域和时点给出经核实的归属。界线不明、归属未核或资料缺失传 none。
   多区重合时只核对摘录的一个区域。不能以资料缺失推定在区域外，也不从地理条件推定法条全部适用。 -/
namespace LocalLaw.Supplement

/- 《延安革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612839d8697946
原文节选
第二十四条（节选）　建设控制地带内
特定区域内外与界线核定
-/
def areaMatch_da67c7d32c61_24 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "建设控制地带" day = some zone ∧ within point zone day = some true)
theorem rule_da67c7d32c61_24 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_da67c7d32c61_24 point zone day area within = true ↔ area "建设控制地带" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_da67c7d32c61_24]
example : areaMatch_da67c7d32c61_24 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_da67c7d32c61_24 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_da67c7d32c61_24 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_da67c7d32c61_24 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《陕西省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7e1f62716
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_e69b71c6de7d_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_e69b71c6de7d_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_e69b71c6de7d_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_e69b71c6de7d_2]
example : areaMatch_e69b71c6de7d_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_e69b71c6de7d_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_e69b71c6de7d_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_e69b71c6de7d_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《陕西省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e8f1352841
原文节选
第三条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_dc5012fa6e24_3 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_dc5012fa6e24_3 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_dc5012fa6e24_3 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_dc5012fa6e24_3]
example : areaMatch_dc5012fa6e24_3 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_dc5012fa6e24_3 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_dc5012fa6e24_3 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_dc5012fa6e24_3 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第八十一条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_83bf6fcfef56_81 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_83bf6fcfef56_81 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_83bf6fcfef56_81 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_83bf6fcfef56_81]
example : areaMatch_83bf6fcfef56_81 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_83bf6fcfef56_81 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_83bf6fcfef56_81 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_83bf6fcfef56_81 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《陕西省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e54bafd227c98
原文节选
第八十二条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_83bf6fcfef56_82 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_83bf6fcfef56_82 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_83bf6fcfef56_82 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_83bf6fcfef56_82]
example : areaMatch_83bf6fcfef56_82 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_83bf6fcfef56_82 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_83bf6fcfef56_82 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_83bf6fcfef56_82 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《陕西省实施《中华人民共和国动物防疫法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818345fb9201835a2a619747bc
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_ea4629deffd2_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_ea4629deffd2_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_ea4629deffd2_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_ea4629deffd2_2]
example : areaMatch_ea4629deffd2_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_ea4629deffd2_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_ea4629deffd2_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_ea4629deffd2_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《陕西省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dbb53e1a88
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_ab29e1352fde_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_ab29e1352fde_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_ab29e1352fde_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_ab29e1352fde_2]
example : areaMatch_ab29e1352fde_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_ab29e1352fde_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_ab29e1352fde_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_ab29e1352fde_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《陕西省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e7eae22720
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_8aee92e0b832_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_8aee92e0b832_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_8aee92e0b832_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_8aee92e0b832_2]
example : areaMatch_8aee92e0b832_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_8aee92e0b832_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_8aee92e0b832_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_8aee92e0b832_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《陕西省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283e3d767dba
原文节选
第二条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_a67d45cffd37_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_a67d45cffd37_2 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_a67d45cffd37_2 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_a67d45cffd37_2]
example : areaMatch_a67d45cffd37_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_a67d45cffd37_2 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_a67d45cffd37_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_a67d45cffd37_2 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《陕西省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad4019019fc6b1817c6f70
原文节选
第十五条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_bdb3d05b3392_15 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_bdb3d05b3392_15 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_bdb3d05b3392_15 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_bdb3d05b3392_15]
example : areaMatch_bdb3d05b3392_15 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_bdb3d05b3392_15 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_bdb3d05b3392_15 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_bdb3d05b3392_15 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《陕西省律师条例》
https://flk.npc.gov.cn/detail?id=ff80818186024faf01860b04b2583a2b
原文节选
第二十七条（节选）　自由贸易试验区内
特定区域内外与界线核定
-/
def areaMatch_90dd1051502b_27 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "自由贸易试验区" day = some zone ∧ within point zone day = some true)
theorem rule_90dd1051502b_27 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_90dd1051502b_27 point zone day area within = true ↔ area "自由贸易试验区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_90dd1051502b_27]
example : areaMatch_90dd1051502b_27 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_90dd1051502b_27 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_90dd1051502b_27 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_90dd1051502b_27 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《陕西省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017434b9cef97fe3
原文节选
第四十四条（节选）　市区内
特定区域内外与界线核定
-/
def areaMatch_115f71d614de_44 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "市区" day = some zone ∧ within point zone day = some true)
theorem rule_115f71d614de_44 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_115f71d614de_44 point zone day area within = true ↔ area "市区" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_115f71d614de_44]
example : areaMatch_115f71d614de_44 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_115f71d614de_44 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_115f71d614de_44 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_115f71d614de_44 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《陕西省水工程管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa82060165b1e9563112e5
原文节选
第十八条（节选）　水工程保护范围内
特定区域内外与界线核定
-/
def areaMatch_7b5cea3799a4_18 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "水工程保护范围" day = some zone ∧ within point zone day = some true)
theorem rule_7b5cea3799a4_18 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_7b5cea3799a4_18 point zone day area within = true ↔ area "水工程保护范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_7b5cea3799a4_18]
example : areaMatch_7b5cea3799a4_18 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_7b5cea3799a4_18 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_7b5cea3799a4_18 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_7b5cea3799a4_18 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《陕西省汉江丹江流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad3f6e019fc6ef6a0f622b
原文节选
第十五条（节选）　河道管理范围内
特定区域内外与界线核定
-/
def areaMatch_57107dad1d56_15 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "河道管理范围" day = some zone ∧ within point zone day = some true)
theorem rule_57107dad1d56_15 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_57107dad1d56_15 point zone day area within = true ↔ area "河道管理范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_57107dad1d56_15]
example : areaMatch_57107dad1d56_15 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_57107dad1d56_15 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_57107dad1d56_15 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_57107dad1d56_15 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《陕西省河道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905cfbd164515d
原文节选
第十八条（节选）　河道管理范围内
特定区域内外与界线核定
-/
def areaMatch_5ad3c0fecc48_18 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "河道管理范围" day = some zone ∧ within point zone day = some true)
theorem rule_5ad3c0fecc48_18 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_5ad3c0fecc48_18 point zone day area within = true ↔ area "河道管理范围" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_5ad3c0fecc48_18]
example : areaMatch_5ad3c0fecc48_18 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_5ad3c0fecc48_18 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_5ad3c0fecc48_18 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_5ad3c0fecc48_18 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《陕西省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab8019ffa8d093e1acc
原文节选
第五十条（节选）　本省行政区域内
行政区域与归属范围
-/
def areaMatch_8f2b8b2069c3_50 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本省行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_8f2b8b2069c3_50 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_8f2b8b2069c3_50 point zone day area within = true ↔ area "本省行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_8f2b8b2069c3_50]
example : areaMatch_8f2b8b2069c3_50 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_8f2b8b2069c3_50 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_8f2b8b2069c3_50 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_8f2b8b2069c3_50 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

/- 《陕西省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173c34a0cc82922
原文节选
第四条（节选）　本行政区域内
行政区域与归属范围
-/
def areaMatch_6fa6cdae210a_4 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) : Bool :=
  decide (area "本行政区域" day = some zone ∧ within point zone day = some true)
theorem rule_6fa6cdae210a_4 (point zone day : Nat) (area : String → Nat → Option Nat)
    (within : Nat → Nat → Nat → Option Bool) :
    areaMatch_6fa6cdae210a_4 point zone day area within = true ↔ area "本行政区域" day = some zone ∧ within point zone day = some true := by
  simp [areaMatch_6fa6cdae210a_4]
example : areaMatch_6fa6cdae210a_4 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some true) = true := by decide
example : areaMatch_6fa6cdae210a_4 4 8 1 (fun _ _ => some 7) (fun _ _ _ => some true) = false := by decide
example : areaMatch_6fa6cdae210a_4 4 7 1 (fun _ _ => some 7) (fun _ _ _ => some false) = false := by decide
example : areaMatch_6fa6cdae210a_4 4 7 1 (fun _ _ => some 7) (fun _ _ _ => none) = false := by decide

end LocalLaw.Supplement
