import LocalLaw.Documentary

/- 依次记录义务词前文、动作类别、另列修饰语、原文动作与内容。适用条件、主体、时点及例外依全文另核。
说明、记载、提供、签署和公开按原文动作核对，不相互替代。修饰语必须另行取证。
对明确分列的记载内容逐项核实，未拆分的内容整体核实。举例或开放清单不据此封闭。
仅核对所引分句。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Documentary

/- 《广州市人民代表大会代表议案条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612854be921431
原文节选
第七条（节选）　案据应当说明议案的合理性、可行性的依据；
说明与告知内容核对
-/
def check_9fcdfb0695fa_7 : Rule := ⟨"案据", .explain, none, "说明", "议案的合理性、可行性的依据", []⟩
theorem rule_9fcdfb0695fa_7 (e : Evidence) :
    review check_9fcdfb0695fa_7 e = .unmet ↔ deficient check_9fcdfb0695fa_7 e :=
  gap_iff check_9fcdfb0695fa_7 e
example : tests check_9fcdfb0695fa_7 =
    [.met, .pending, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广州市公共休闲场地安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce70e73a52ee0
原文节选
第二条（节选）　公共休闲场地实行名录管理，名录应当包括公共休闲场地的名称、类别、位置、面积、四至范围、管理单位等信息。
明确事项核对
-/
def check_30aecd2efb42_2 : Rule := ⟨"公共休闲场地实行名录管理，名录", .specify, none, "包括", "公共休闲场地的名称、类别、位置、面积、四至范围、管理单位等信息", []⟩
theorem rule_30aecd2efb42_2 (e : Evidence) :
    review check_30aecd2efb42_2 e = .unmet ↔ deficient check_30aecd2efb42_2 e :=
  gap_iff check_30aecd2efb42_2 e
example : tests check_30aecd2efb42_2 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广州市公共汽车电车客运管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b967598f7b0f
原文节选
第四十三条（节选）　公共汽车电车站牌上应当标明站名、线路名称、首末班车时间、沿途停靠站的站名、开往方向、营运收费标准、服务和投诉电话等内容，
明示记载内容核对
-/
def check_ac70a1a9a5c4_43 : Rule := ⟨"公共汽车电车站牌上", .record, none, "标明", "站名、线路名称、首末班车时间、沿途停靠站的站名、开往方向、营运收费标准、服务和投诉电话等内容", []⟩
theorem rule_ac70a1a9a5c4_43 (e : Evidence) :
    review check_ac70a1a9a5c4_43 e = .unmet ↔ deficient check_ac70a1a9a5c4_43 e :=
  gap_iff check_ac70a1a9a5c4_43 e
example : tests check_ac70a1a9a5c4_43 =
    [.pending, .met, .pending, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193b95831094d96
原文节选
第五十三条（节选）　对有失职、渎职行为的，事故调查报告应当提出追究法律责任的处理建议。
文书及材料核对
-/
def check_bf01e52da037_53 : Rule := ⟨"对有失职、渎职行为的，事故调查报告", .submit, none, "提出", "追究法律责任的处理建议", []⟩
theorem rule_bf01e52da037_53 (e : Evidence) :
    review check_bf01e52da037_53 e = .unmet ↔ deficient check_bf01e52da037_53 e :=
  gap_iff check_bf01e52da037_53 e
example : tests check_bf01e52da037_53 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广州市排水条例》
https://flk.npc.gov.cn/detail?id=ff8081817cea682c017cfea0c81f435f
原文节选
第十四条（节选）　国土空间详细规划应当包含排水规划中的空间布局和用地需求的内容。
明确事项核对
-/
def check_a15888d3b283_14 : Rule := ⟨"国土空间详细规划", .specify, none, "包含", "排水规划中的空间布局和用地需求的内容", []⟩
theorem rule_a15888d3b283_14 (e : Evidence) :
    review check_a15888d3b283_14 e = .unmet ↔ deficient check_a15888d3b283_14 e :=
  gap_iff check_a15888d3b283_14 e
example : tests check_a15888d3b283_14 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第九条（节选）　申请设立森林公园，应当提供森林风景资源、环境质量及旅游开发条件等内容的可行性研究报告和有关资料。
文书及材料核对
-/
def check_0b64f3448075_9 : Rule := ⟨"申请设立森林公园，", .submit, none, "提供", "森林风景资源、环境质量及旅游开发条件等内容的可行性研究报告和有关资料", []⟩
theorem rule_0b64f3448075_9 (e : Evidence) :
    review check_0b64f3448075_9 e = .unmet ↔ deficient check_0b64f3448075_9 e :=
  gap_iff check_0b64f3448075_9 e
example : tests check_0b64f3448075_9 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广州市森林公园管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b975745b7b9e
原文节选
第十七条（节选）　因国家建设需要占用、征用森林公园内林地的，用地单位应当提出申请，
文书及材料核对
-/
def check_0b64f3448075_17 : Rule := ⟨"因国家建设需要占用、征用森林公园内林地的，用地单位", .submit, none, "提出", "申请", []⟩
theorem rule_0b64f3448075_17 (e : Evidence) :
    review check_0b64f3448075_17 e = .unmet ↔ deficient check_0b64f3448075_17 e :=
  gap_iff check_0b64f3448075_17 e
example : tests check_0b64f3448075_17 =
    [.pending, .pending, .pending, .met, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

/- 《广州市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee3ce70182f2de71140ff1
原文节选
第二十八条（节选）　绿道建设应当包括绿廊、慢行道、驿站和指示标牌等设施，
明确事项核对
-/
def check_68e198947cb1_28 : Rule := ⟨"绿道建设", .specify, none, "包括", "绿廊、慢行道、驿站和指示标牌等设施", []⟩
theorem rule_68e198947cb1_28 (e : Evidence) :
    review check_68e198947cb1_28 e = .unmet ↔ deficient check_68e198947cb1_28 e :=
  gap_iff check_68e198947cb1_28 e
example : tests check_68e198947cb1_28 =
    [.pending, .pending, .met, .pending, .pending, .pending, .pending, .unmet, .unmet, .met, .met, .pending, .outside, .pending, .unmet] := by rfl

end LocalLaw.Supplement
