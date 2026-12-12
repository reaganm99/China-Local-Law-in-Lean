import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第十九条（节选）　对符合相关规划和产业用地政策的项目，依法办理用地审批手续，可以采用产业用地弹性年期出让、租赁、租赁和出让结合、先租赁后出让等方式向市场主体公开供应土地并合理确定土地使用年限。
可选办理方式
-/
def check_ad6a04e1e67a_19 : Rule := ⟨"对符合相关规划和产业用地政策的项目，依法办理用地审批手续，", none, none, .method, "采用", "产业用地弹性年期出让、租赁、租赁和出让结合、先租赁后出让等方式向市场主体公开供应土地并合理确定土地使用年限"⟩
theorem rule_ad6a04e1e67a_19 (e : Evidence) (c : Claim) :
    review check_ad6a04e1e67a_19 e c = .supported ↔ supported check_ad6a04e1e67a_19 e c :=
  supported_iff check_ad6a04e1e67a_19 e c
example : tests check_ad6a04e1e67a_19 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《儋州市优化营商环境若干规定》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2ab844b212f4
原文节选
第三十一条（节选）　市场主体可以通过市12345政务服务便民热线和网络、来信、来访等线上线下渠道反映营商环境问题。
可选办理方式
-/
def check_ad6a04e1e67a_31 : Rule := ⟨"市场主体", none, none, .method, "通过", "市12345政务服务便民热线和网络、来信、来访等线上线下渠道反映营商环境问题"⟩
theorem rule_ad6a04e1e67a_31 (e : Evidence) (c : Claim) :
    review check_ad6a04e1e67a_31 e c = .supported ↔ supported check_ad6a04e1e67a_31 e c :=
  supported_iff check_ad6a04e1e67a_31 e c
example : tests check_ad6a04e1e67a_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第二十条（节选）　专门委员会和常委会工作机构进行立法调研，可以邀请有关的市人大代表参加。
可选委托、授权及邀请
-/
def check_739ad2d3b121_20 : Rule := ⟨"专门委员会和常委会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人大代表参加"⟩
theorem rule_739ad2d3b121_20 (e : Evidence) (c : Claim) :
    review check_739ad2d3b121_20 e c = .supported ↔ supported check_739ad2d3b121_20 e c :=
  supported_iff check_739ad2d3b121_20 e c
example : tests check_739ad2d3b121_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第二十五条（节选）　审议地方性法规案中对重大问题有分歧意见的，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_739ad2d3b121_25 : Rule := ⟨"审议地方性法规案中对重大问题有分歧意见的，主席团常务主席", none, none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_739ad2d3b121_25 (e : Evidence) (c : Claim) :
    review check_739ad2d3b121_25 e c = .supported ↔ supported check_739ad2d3b121_25 e c :=
  supported_iff check_739ad2d3b121_25 e c
example : tests check_739ad2d3b121_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第二十六条（节选）　审议地方性法规案中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人大常委会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_739ad2d3b121_26 : Rule := ⟨"审议地方性法规案中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "市人大常委会根据代表的意见进一步审议"⟩
theorem rule_739ad2d3b121_26 (e : Evidence) (c : Claim) :
    review check_739ad2d3b121_26 e c = .supported ↔ supported check_739ad2d3b121_26 e c :=
  supported_iff check_739ad2d3b121_26 e c
example : tests check_739ad2d3b121_26 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第三十八条（节选）　有关专门委员会、常委会有关工作机构审议或者审查地方性法规案时，可以邀请其他专门委员会或者常委会工作机构的成员、人大代表、专家列席会议，
可选委托、授权及邀请
-/
def check_739ad2d3b121_38 : Rule := ⟨"有关专门委员会、常委会有关工作机构审议或者审查地方性法规案时，", none, none, .entrust, "邀请", "其他专门委员会或者常委会工作机构的成员、人大代表、专家列席会议"⟩
theorem rule_739ad2d3b121_38 (e : Evidence) (c : Claim) :
    review check_739ad2d3b121_38 e c = .supported ↔ supported check_739ad2d3b121_38 e c :=
  supported_iff check_739ad2d3b121_38 e c
example : tests check_739ad2d3b121_38 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《儋州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818196802109019685adf1351fc7
原文节选
第四十七条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_739ad2d3b121_47 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_739ad2d3b121_47 (e : Evidence) (c : Claim) :
    review check_739ad2d3b121_47 e c = .supported ↔ supported check_739ad2d3b121_47 e c :=
  supported_iff check_739ad2d3b121_47 e c
example : tests check_739ad2d3b121_47 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
