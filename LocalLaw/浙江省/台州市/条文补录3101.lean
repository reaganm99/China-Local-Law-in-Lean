import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第十八条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_53d701852949_18 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_53d701852949_18 (e : Evidence) (c : Claim) :
    review check_53d701852949_18 e c = .supported ↔ supported check_53d701852949_18 e c :=
  supported_iff check_53d701852949_18 e c
example : tests check_53d701852949_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第二十条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_53d701852949_20 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_53d701852949_20 (e : Evidence) (c : Claim) :
    review check_53d701852949_20 e c = .supported ↔ supported check_53d701852949_20 e c :=
  supported_iff check_53d701852949_20 e c
example : tests check_53d701852949_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第三十一条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议进行审议，
可选议事与提交程序
-/
def check_53d701852949_31 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议进行审议"⟩
theorem rule_53d701852949_31 (e : Evidence) (c : Claim) :
    review check_53d701852949_31 e c = .supported ↔ supported check_53d701852949_31 e c :=
  supported_iff check_53d701852949_31 e c
example : tests check_53d701852949_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《台州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612810849a50e6
原文节选
第四十二条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_53d701852949_42 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_53d701852949_42 (e : Evidence) (c : Claim) :
    review check_53d701852949_42 e c = .supported ↔ supported check_53d701852949_42 e c :=
  supported_iff check_53d701852949_42 e c
example : tests check_53d701852949_42 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第二十六条（节选）　为完善市政基础设施、公共服务设施、公共安全设施的城市更新项目，涉及土地使用权出让的，可以采取公开带方案招标、拍卖、挂牌出让等方式办理供地手续。
可选办理方式
-/
def check_4464008d9449_26 : Rule := ⟨"为完善市政基础设施、公共服务设施、公共安全设施的城市更新项目，涉及土地使用权出让的，", none, none, .method, "采取", "公开带方案招标、拍卖、挂牌出让等方式办理供地手续"⟩
theorem rule_4464008d9449_26 (e : Evidence) (c : Claim) :
    review check_4464008d9449_26 e c = .supported ↔ supported check_4464008d9449_26 e c :=
  supported_iff check_4464008d9449_26 e c
example : tests check_4464008d9449_26 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《台州市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01931a7fc4bd4679
原文节选
第二十八条（节选）　在保障公共安全的前提下，尊重历史、因地制宜，城市更新中建筑退让、建筑间距、建筑密度、日照标准、绿地率、机动车停车位等无法达到现行标准和规范的，可以通过技术措施按照改造后不低于现状的标准进行审批，
可选办理方式
-/
def check_4464008d9449_28 : Rule := ⟨"在保障公共安全的前提下，尊重历史、因地制宜，城市更新中建筑退让、建筑间距、建筑密度、日照标准、绿地率、机动车停车位等无法达到现行标准和规范的，", none, none, .method, "通过", "技术措施按照改造后不低于现状的标准进行审批"⟩
theorem rule_4464008d9449_28 (e : Evidence) (c : Claim) :
    review check_4464008d9449_28 e c = .supported ↔ supported check_4464008d9449_28 e c :=
  supported_iff check_4464008d9449_28 e c
example : tests check_4464008d9449_28 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第二十五条（节选）　有条件的物业管理区域，业主大会可以决定聘请执行秘书，
可选决策程序
-/
def check_2a6797460486_25 : Rule := ⟨"有条件的物业管理区域，业主大会", none, none, .decision, "决定", "聘请执行秘书"⟩
theorem rule_2a6797460486_25 (e : Evidence) (c : Claim) :
    review check_2a6797460486_25 e c = .supported ↔ supported check_2a6797460486_25 e c :=
  supported_iff check_2a6797460486_25 e c
example : tests check_2a6797460486_25 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《台州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba131e019dce11a3f83c5c
原文节选
第二十七条（节选）　业主大会可以决定设立业主监督委员会，
可选决策程序
-/
def check_2a6797460486_27 : Rule := ⟨"业主大会", none, none, .decision, "决定", "设立业主监督委员会"⟩
theorem rule_2a6797460486_27 (e : Evidence) (c : Claim) :
    review check_2a6797460486_27 e c = .supported ↔ supported check_2a6797460486_27 e c :=
  supported_iff check_2a6797460486_27 e c
example : tests check_2a6797460486_27 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
