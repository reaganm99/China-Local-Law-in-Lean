import LocalLaw.CitedRequirements

/- 只核对地方性法规所引依据与本次行为的一致性。依照、依据、按照或根据的具体语义
及适用背景须由外部先行核实。对同一事项引用两类依据时，两类分别取证。
依据版本不明时保留待核，冲突时交由复核。本模型不确定权限、行为的义务性质或实际待遇。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.CitedRequirements

/- 《兰州市供水条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e4a49b1e51b2
原文节选
第三十四条（节选）　用户应当按照法律法规规定及合同约定行使用水权利并履行相应义务，做好所使用或者管护的供水设施设备的日常管理维护工作。
两类引用要求核对
-/
def check_e6bc8387b3b0_34 : Rule :=
  ⟨"用户应当", "按照法律法规规定", .laws, (some .regulations), "及合同约定行使用水权利并履行相应义务，做好所使用或者管护的供水设施设备的日常管理维护工作"⟩
theorem rule_e6bc8387b3b0_34 (e : Evidence) :
    review check_e6bc8387b3b0_34 e = .conforms ↔ aligned check_e6bc8387b3b0_34 e :=
  aligned_iff check_e6bc8387b3b0_34 e
example : tests check_e6bc8387b3b0_34 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《兰州市保障重点工程建设若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ed16e62cd7
原文节选
第十五条（节选）　争议事项需要通过行政复议或诉讼程序处理的，按照相关法律、法规的规定执行。
两类引用要求核对
-/
def check_c5bd880177c3_15 : Rule :=
  ⟨"争议事项需要通过行政复议或诉讼程序处理的，", "按照相关法律、法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_c5bd880177c3_15 (e : Evidence) :
    review check_c5bd880177c3_15 e = .conforms ↔ aligned check_c5bd880177c3_15 e :=
  aligned_iff check_c5bd880177c3_15 e
example : tests check_c5bd880177c3_15 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《兰州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601945e87427846ef
原文节选
第六十七条（节选）　本市地方性法规的备案，按照法律法规的规定执行。
两类引用要求核对
-/
def check_e40e3e9871ba_67 : Rule :=
  ⟨"本市地方性法规的备案，", "按照法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_e40e3e9871ba_67 (e : Evidence) :
    review check_e40e3e9871ba_67 e = .conforms ↔ aligned check_e40e3e9871ba_67 e :=
  aligned_iff check_e40e3e9871ba_67 e
example : tests check_e40e3e9871ba_67 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第二十六条（节选）　因河道滩区自然行洪、蓄滞洪水等导致受淹造成损失的，按照国家有关规定予以补偿。
单类引用要求核对
-/
def check_f772148ff8c2_26 : Rule :=
  ⟨"因河道滩区自然行洪、蓄滞洪水等导致受淹造成损失的，", "按照国家有关规定", .national, none, "予以补偿"⟩
theorem rule_f772148ff8c2_26 (e : Evidence) :
    review check_f772148ff8c2_26 e = .conforms ↔ aligned check_f772148ff8c2_26 e :=
  aligned_iff check_f772148ff8c2_26 e
example : tests check_f772148ff8c2_26 =
    [.conforms, .discrepancy, .pending, .conforms, .conforms, .discrepancy, .pending, .pending,
     .conforms, .conforms, .outside, .differentAction, .needsReview, .pending] := by rfl

/- 《兰州市黄河风情线大景区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191c4d61a6800f7
原文节选
第二十三条（节选）　黄河兰州段河道水体、湿地、滩涂和河堤岸线等的保护依照有关法律法规的规定执行。
两类引用要求核对
-/
def check_02bf2fd9aeaf_23 : Rule :=
  ⟨"黄河兰州段河道水体、湿地、滩涂和河堤岸线等的保护", "依照有关法律法规的规定", .laws, (some .regulations), "执行"⟩
theorem rule_02bf2fd9aeaf_23 (e : Evidence) :
    review check_02bf2fd9aeaf_23 e = .conforms ↔ aligned check_02bf2fd9aeaf_23 e :=
  aligned_iff check_02bf2fd9aeaf_23 e
example : tests check_02bf2fd9aeaf_23 =
    [.conforms, .discrepancy, .pending, .discrepancy, .pending, .discrepancy, .pending, .pending,
     .pending, .pending, .outside, .differentAction, .needsReview, .pending] := by rfl

end LocalLaw.Supplement
