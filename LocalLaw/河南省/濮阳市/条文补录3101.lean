import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《濮阳市不可降解塑料制品管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e366a737168
原文节选
第九条（节选）　旅游、住宿等行业可以通过设置自助购买机、提供续充型洗洁剂等方式为消费者提供相关服务。
可选办理方式
-/
def check_d798d109d404_9 : Rule := ⟨"旅游、住宿等行业", none, none, .method, "通过", "设置自助购买机、提供续充型洗洁剂等方式为消费者提供相关服务"⟩
theorem rule_d798d109d404_9 (e : Evidence) (c : Claim) :
    review check_d798d109d404_9 e c = .supported ↔ supported check_d798d109d404_9 e c :=
  supported_iff check_d798d109d404_9 e c
example : tests check_d798d109d404_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《濮阳市农村生活垃圾治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08e35e2da65b2
原文节选
第二十一条（节选）　农村生活垃圾的清扫、收集、运输和处置活动，可以通过公开招标等市场竞争的方式确定专业企业具体实施。
可选办理方式
-/
def check_409e03e541f8_21 : Rule := ⟨"农村生活垃圾的清扫、收集、运输和处置活动，", none, none, .method, "通过", "公开招标等市场竞争的方式确定专业企业具体实施"⟩
theorem rule_409e03e541f8_21 (e : Evidence) (c : Claim) :
    review check_409e03e541f8_21 e c = .supported ↔ supported check_409e03e541f8_21 e c :=
  supported_iff check_409e03e541f8_21 e c
example : tests check_409e03e541f8_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第二十八条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_8197d3d17f94_28 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_8197d3d17f94_28 (e : Evidence) (c : Claim) :
    review check_8197d3d17f94_28 e c = .supported ↔ supported check_8197d3d17f94_28 e c :=
  supported_iff check_8197d3d17f94_28 e c
example : tests check_8197d3d17f94_28 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第三十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_8197d3d17f94_30 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_8197d3d17f94_30 (e : Evidence) (c : Claim) :
    review check_8197d3d17f94_30 e c = .supported ↔ supported check_8197d3d17f94_30 e c :=
  supported_iff check_8197d3d17f94_30 e c
example : tests check_8197d3d17f94_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第四十一条（节选）　常务委员会审议地方性法规案时，对地方性法规草案中的主要问题，经主任会议决定可以召开联组会议或者全体会议进行讨论。
可选议事与提交程序
-/
def check_8197d3d17f94_41 : Rule := ⟨"常务委员会审议地方性法规案时，对地方性法规草案中的主要问题，经主任会议决定", some "经主任会议决定", none, .convene, "召开", "联组会议或者全体会议进行讨论"⟩
theorem rule_8197d3d17f94_41 (e : Evidence) (c : Claim) :
    review check_8197d3d17f94_41 e c = .supported ↔ supported check_8197d3d17f94_41 e c :=
  supported_iff check_8197d3d17f94_41 e c
example : tests check_8197d3d17f94_41 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第五十一条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_8197d3d17f94_51 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_8197d3d17f94_51 (e : Evidence) (c : Claim) :
    review check_8197d3d17f94_51 e c = .supported ↔ supported check_8197d3d17f94_51 e c :=
  supported_iff check_8197d3d17f94_51 e c
example : tests check_8197d3d17f94_51 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《濮阳市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a7700527b0791
原文节选
第五十二条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_8197d3d17f94_52 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年的，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_8197d3d17f94_52 (e : Evidence) (c : Claim) :
    review check_8197d3d17f94_52 e c = .supported ↔ supported check_8197d3d17f94_52 e c :=
  supported_iff check_8197d3d17f94_52 e c
example : tests check_8197d3d17f94_52 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《濮阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08e33a7f4710d
原文节选
第二十条（节选）　重污染天气预警发布后，重点建设项目和重大民生工程按照规定经审查批准，可以实行扬尘污染差异化管控。
可选办理方式
-/
def check_3577e14b683f_20 : Rule := ⟨"重污染天气预警发布后，重点建设项目和重大民生工程按照规定经审查批准，", none, none, .method, "实行", "扬尘污染差异化管控"⟩
theorem rule_3577e14b683f_20 (e : Evidence) (c : Claim) :
    review check_3577e14b683f_20 e c = .supported ↔ supported check_3577e14b683f_20 e c :=
  supported_iff check_3577e14b683f_20 e c
example : tests check_3577e14b683f_20 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
