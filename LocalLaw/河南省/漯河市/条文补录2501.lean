import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第十七条（节选）　中小学校调整后的富余资产和闲置校区应当优先设立幼儿园。
行动优先性核对
-/
def check_582952536ed1_17 : Rule := ⟨"中小学校调整后的富余资产和闲置校区", .priority, "优先", "设立幼儿园"⟩
theorem rule_582952536ed1_17 (e : Evidence) :
    review check_582952536ed1_17 e = .met ↔ fulfilled check_582952536ed1_17 e :=
  met_iff check_582952536ed1_17 e
example : tests check_582952536ed1_17 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漯河市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff808181798d7c3f01799dae2aff0d7a
原文节选
第三条（节选）　城乡规划实行统一管理，各类城镇新区、产业集聚区、开发区、专业园区和规划区内的风景名胜区等应当统一纳入城乡规划。
办理程度核对
-/
def check_a828623c4362_3 : Rule := ⟨"城乡规划实行统一管理，各类城镇新区、产业集聚区、开发区、专业园区和规划区内的风景名胜区等", .quality, "统一", "纳入城乡规划"⟩
theorem rule_a828623c4362_3 (e : Evidence) :
    review check_a828623c4362_3 e = .met ↔ fulfilled check_a828623c4362_3 e :=
  met_iff check_a828623c4362_3 e
example : tests check_a828623c4362_3 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漯河市散煤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e23fe8b6f66
原文节选
第九条（节选）　市、县（区）人民政府应当积极推进本行政区域内集中供热，
办理程度核对
-/
def check_d1ab598c05ba_9 : Rule := ⟨"市、县（区）人民政府", .quality, "积极", "推进本行政区域内集中供热"⟩
theorem rule_d1ab598c05ba_9 (e : Evidence) :
    review check_d1ab598c05ba_9 e = .met ↔ fulfilled check_d1ab598c05ba_9 e :=
  met_iff check_d1ab598c05ba_9 e
example : tests check_d1ab598c05ba_9 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第七条（节选）　公民、法人和其他组织应当积极参与文明行为促进工作。
办理程度核对
-/
def check_85561b286fe0_7 : Rule := ⟨"公民、法人和其他组织", .quality, "积极", "参与文明行为促进工作"⟩
theorem rule_85561b286fe0_7 (e : Evidence) :
    review check_85561b286fe0_7 e = .met ↔ fulfilled check_85561b286fe0_7 e :=
  met_iff check_85561b286fe0_7 e
example : tests check_85561b286fe0_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漯河市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e29346e4cb9
原文节选
第三十三条（节选）　报刊、广播、电视、新媒体、政府门户网站等公共媒体应当积极宣传文明行为促进工作，
办理程度核对
-/
def check_85561b286fe0_33 : Rule := ⟨"报刊、广播、电视、新媒体、政府门户网站等公共媒体", .quality, "积极", "宣传文明行为促进工作"⟩
theorem rule_85561b286fe0_33 (e : Evidence) :
    review check_85561b286fe0_33 e = .met ↔ fulfilled check_85561b286fe0_33 e :=
  met_iff check_85561b286fe0_33 e
example : tests check_85561b286fe0_33 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漯河市机动车和非道路移动机械排气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e24bad663b9
原文节选
第八条（节选）　市、县人民政府应当优先发展公共交通，
行动优先性核对
-/
def check_d63706766b0d_8 : Rule := ⟨"市、县人民政府", .priority, "优先", "发展公共交通"⟩
theorem rule_d63706766b0d_8 (e : Evidence) :
    review check_d63706766b0d_8 e = .met ↔ fulfilled check_d63706766b0d_8 e :=
  met_iff check_d63706766b0d_8 e
example : tests check_d63706766b0d_8 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第十四条（节选）　风景区的水体、湿地、野生动植物资源、地形地貌、古树名木、文物古迹、历史遗址等自然、人文景观均属于风景名胜资源，应当依法予以保护。
行动合法性核对
-/
def check_0db1a9cfba58_14 : Rule := ⟨"风景区的水体、湿地、野生动植物资源、地形地貌、古树名木、文物古迹、历史遗址等自然、人文景观均属于风景名胜资源，", .lawful, "依法", "予以保护"⟩
theorem rule_0db1a9cfba58_14 (e : Evidence) :
    review check_0db1a9cfba58_14 e = .met ↔ fulfilled check_0db1a9cfba58_14 e :=
  met_iff check_0db1a9cfba58_14 e
example : tests check_0db1a9cfba58_14 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漯河市沙澧河风景名胜区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e27eb4163dc
原文节选
第二十六条（节选）　风景区内用于游览观光的船舶应当依法办理审批手续，
行动合法性核对
-/
def check_0db1a9cfba58_26 : Rule := ⟨"风景区内用于游览观光的船舶", .lawful, "依法", "办理审批手续"⟩
theorem rule_0db1a9cfba58_26 (e : Evidence) :
    review check_0db1a9cfba58_26 e = .met ↔ fulfilled check_0db1a9cfba58_26 e :=
  met_iff check_0db1a9cfba58_26 e
example : tests check_0db1a9cfba58_26 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漯河市河湖保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e26688d4c7f
原文节选
第二十三条（节选）　市、县、区人民政府应当依法推进河道内村庄迁建。
行动合法性核对
-/
def check_dca7a61bd553_23 : Rule := ⟨"市、县、区人民政府", .lawful, "依法", "推进河道内村庄迁建"⟩
theorem rule_dca7a61bd553_23 (e : Evidence) :
    review check_dca7a61bd553_23 e = .met ↔ fulfilled check_dca7a61bd553_23 e :=
  met_iff check_dca7a61bd553_23 e
example : tests check_dca7a61bd553_23 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第二十九条（节选）　实施自行管理的小区，应当主动接受街道办事处、乡镇人民政府的监督指导。
办理程度核对
-/
def check_4a578a5cf8b0_29 : Rule := ⟨"实施自行管理的小区，", .quality, "主动", "接受街道办事处、乡镇人民政府的监督指导"⟩
theorem rule_4a578a5cf8b0_29 (e : Evidence) :
    review check_4a578a5cf8b0_29 e = .met ↔ fulfilled check_4a578a5cf8b0_29 e :=
  met_iff check_4a578a5cf8b0_29 e
example : tests check_4a578a5cf8b0_29 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《漯河市贾湖遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a6b4f44194ebd
原文节选
第七条（节选）　市、舞阳县人民政府研究决定贾湖遗址保护相关重大事项，应当充分征求专家的意见。
办理程度核对
-/
def check_76d96d07e4de_7 : Rule := ⟨"市、舞阳县人民政府研究决定贾湖遗址保护相关重大事项，", .quality, "充分", "征求专家的意见"⟩
theorem rule_76d96d07e4de_7 (e : Evidence) :
    review check_76d96d07e4de_7 e = .met ↔ fulfilled check_76d96d07e4de_7 e :=
  met_iff check_76d96d07e4de_7 e
example : tests check_76d96d07e4de_7 =
    [.pending, .pending, .pending, .met, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
