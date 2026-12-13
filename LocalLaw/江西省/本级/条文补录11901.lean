import LocalLaw.LinkedActs

/- 只核对同一事项中“并”连接的两段行为是否都有记录。外部依原文核实主体、前提、例外和共同限定。
每段含多个要求时须全部核实才标为已记录。未查明保留未知。可以选择的路径不采用或仅有部分记录时，
不据此认定违反义务。步骤先后、其他路径、法律后果和整条履行另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.LinkedActs
open LocalLaw.Conditional (Fact)

/- 《江西省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff80818191d62db00191d9d75d0f0a8b
原文节选
第三十二条（节选）　通过家庭承包取得的土地承包经营权，承包方可以自主决定依法采取出租（转包）、代耕、入股、合作经营等其他方式流转土地经营权，并向发包方备案。
选项中的两项关联记录
-/
def check_e091b4510f99_32 : Rule :=
  ⟨"通过家庭承包取得的土地承包经营权，承包方可以自主决定依法采取出租（转包）、代耕、入股、合作经营等其他方式流转土地经营权，并向发包方备案。", .option, "自主决定依法采取出租（转包）、代耕、入股、合作经营等其他方式流转土地经营权", "向发包方备案"⟩
theorem rule_e091b4510f99_32 (e : Evidence)
    (hs : e.scope check_e091b4510f99_32.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_e091b4510f99_32 e = .optionTaken ↔
      e.recorded check_e091b4510f99_32.first = .yes ∧ e.recorded check_e091b4510f99_32.second = .yes :=
  complete_iff check_e091b4510f99_32 e hs hm
example : tests check_e091b4510f99_32 =
    [.optionTaken, .partialOption, .partialOption, .notTaken, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《江西省立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01960f19f7e73062
原文节选
第二十一条（节选）　起草法规草案一般应当对法规草案制定的目的、依据、适用范围、主管部门、权利义务、法律责任、施行日期等作出规定，并符合立法技术规范的要求。
义务中的两项关联记录
-/
def check_797d3d25c0f4_21 : Rule :=
  ⟨"起草法规草案一般应当对法规草案制定的目的、依据、适用范围、主管部门、权利义务、法律责任、施行日期等作出规定，并符合立法技术规范的要求。", .duty, "对法规草案制定的目的、依据、适用范围、主管部门、权利义务、法律责任、施行日期等作出规定", "符合立法技术规范的要求"⟩
theorem rule_797d3d25c0f4_21 (e : Evidence)
    (hs : e.scope check_797d3d25c0f4_21.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_797d3d25c0f4_21 e = .both ↔
      e.recorded check_797d3d25c0f4_21.first = .yes ∧ e.recorded check_797d3d25c0f4_21.second = .yes :=
  complete_iff check_797d3d25c0f4_21 e hs hm
example : tests check_797d3d25c0f4_21 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

/- 《江西省长江船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819dfcb2df019e163398d67bf2
原文节选
第二十条（节选）　船舶洗舱站应当建立健全污染防治管理制度，加强洗舱作业和洗舱水转运、处置过程管理，如实记录洗舱作业、洗舱水处置以及设施运行情况，并将记录至少保存五年。
义务中的两项关联记录
-/
def check_9105903affcf_20 : Rule :=
  ⟨"船舶洗舱站应当建立健全污染防治管理制度，加强洗舱作业和洗舱水转运、处置过程管理，如实记录洗舱作业、洗舱水处置以及设施运行情况，并将记录至少保存五年。", .duty, "建立健全污染防治管理制度，加强洗舱作业和洗舱水转运、处置过程管理，如实记录洗舱作业、洗舱水处置以及设施运行情况", "将记录至少保存五年"⟩
theorem rule_9105903affcf_20 (e : Evidence)
    (hs : e.scope check_9105903affcf_20.passage = .yes) (hm : e.sameMatter = .yes) :
    result check_9105903affcf_20 e = .both ↔
      e.recorded check_9105903affcf_20.first = .yes ∧ e.recorded check_9105903affcf_20.second = .yes :=
  complete_iff check_9105903affcf_20 e hs hm
example : tests check_9105903affcf_20 =
    [.both, .secondMissing, .firstMissing, .neither, .pending, .pending, .pending, .pending, .pending,
     .outside, .unrelated, .pending, .pending] := by rfl

end LocalLaw.Supplement
