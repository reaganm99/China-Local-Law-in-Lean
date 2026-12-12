import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第十九条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_f406f8e72cc4_19 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_f406f8e72cc4_19 (e : Evidence) (c : Claim) :
    review check_f406f8e72cc4_19 e c = .supported ↔ supported check_f406f8e72cc4_19 e c :=
  supported_iff check_f406f8e72cc4_19 e c
example : tests check_f406f8e72cc4_19 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第二十一条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_f406f8e72cc4_21 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_f406f8e72cc4_21 (e : Evidence) (c : Claim) :
    review check_f406f8e72cc4_21 e c = .supported ↔ supported check_f406f8e72cc4_21 e c :=
  supported_iff check_f406f8e72cc4_21 e c
example : tests check_f406f8e72cc4_21 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第三十二条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议进行审议，
可选议事与提交程序
-/
def check_f406f8e72cc4_32 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议进行审议"⟩
theorem rule_f406f8e72cc4_32 (e : Evidence) (c : Claim) :
    review check_f406f8e72cc4_32 e c = .supported ↔ supported check_f406f8e72cc4_32 e c :=
  supported_iff check_f406f8e72cc4_32 e c
example : tests check_f406f8e72cc4_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第四十二条（节选）　列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议可以决定终止审议，
可选决策程序
-/
def check_f406f8e72cc4_42 : Rule := ⟨"列入常务委员会会议审议的地方性法规案，因各方面对制定该地方性法规的必要性、可行性等重大问题存在较大意见分歧搁置审议满两年，或者因暂不付表决经过两年没有再次列入常务委员会会议议程审议的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_f406f8e72cc4_42 (e : Evidence) (c : Claim) :
    review check_f406f8e72cc4_42 e c = .supported ↔ supported check_f406f8e72cc4_42 e c :=
  supported_iff check_f406f8e72cc4_42 e c
example : tests check_f406f8e72cc4_42 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第四十三条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_f406f8e72cc4_43 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_f406f8e72cc4_43 (e : Evidence) (c : Claim) :
    review check_f406f8e72cc4_43 e c = .supported ↔ supported check_f406f8e72cc4_43 e c :=
  supported_iff check_f406f8e72cc4_43 e c
example : tests check_f406f8e72cc4_43 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《舟山市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e118f7b573d
原文节选
第六十条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用市的地方性法规的部分规定，
可选决策程序
-/
def check_f406f8e72cc4_60 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用市的地方性法规的部分规定"⟩
theorem rule_f406f8e72cc4_60 (e : Evidence) (c : Claim) :
    review check_f406f8e72cc4_60 e c = .supported ↔ supported check_f406f8e72cc4_60 e c :=
  supported_iff check_f406f8e72cc4_60 e c
example : tests check_f406f8e72cc4_60 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《舟山市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b751ee2364a
原文节选
第十九条（节选）　市、县（区）人民政府按照国家对相关土地进行临时利用的规定，可以组织有关部门对储备土地进行简易绿化，
可选组织及规划
-/
def check_c4dc3e24eb88_19 : Rule := ⟨"市、县（区）人民政府按照国家对相关土地进行临时利用的规定，", none, none, .organization, "组织", "有关部门对储备土地进行简易绿化"⟩
theorem rule_c4dc3e24eb88_19 (e : Evidence) (c : Claim) :
    review check_c4dc3e24eb88_19 e c = .supported ↔ supported check_c4dc3e24eb88_19 e c :=
  supported_iff check_c4dc3e24eb88_19 e c
example : tests check_c4dc3e24eb88_19 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《舟山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01905e10d84b572d
原文节选
第三十三条（节选）　业主大会可以决定聘请专业机构对业主大会和业主委员会工作经费、业主自主管理的建筑物及其附属设施的维修资金、物业共有部分和共用设施设备经营收益等收支情况进行审计，
可选决策程序
-/
def check_74c4a0b62f43_33 : Rule := ⟨"业主大会", none, none, .decision, "决定", "聘请专业机构对业主大会和业主委员会工作经费、业主自主管理的建筑物及其附属设施的维修资金、物业共有部分和共用设施设备经营收益等收支情况进行审计"⟩
theorem rule_74c4a0b62f43_33 (e : Evidence) (c : Claim) :
    review check_74c4a0b62f43_33 e c = .supported ↔ supported check_74c4a0b62f43_33 e c :=
  supported_iff check_74c4a0b62f43_33 e c
example : tests check_74c4a0b62f43_33 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《舟山市瓶装燃气运输与配送管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401905e0cb4e35bfc
原文节选
第八条（节选）　瓶装燃气经营者可以委托符合条件的第三方从事瓶装燃气运输活动，
可选委托、授权及邀请
-/
def check_d280b65c46e7_8 : Rule := ⟨"瓶装燃气经营者", none, none, .entrust, "委托", "符合条件的第三方从事瓶装燃气运输活动"⟩
theorem rule_d280b65c46e7_8 (e : Evidence) (c : Claim) :
    review check_d280b65c46e7_8 e c = .supported ↔ supported check_d280b65c46e7_8 e c :=
  supported_iff check_d280b65c46e7_8 e c
example : tests check_d280b65c46e7_8 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《舟山市网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b140187e577d9f15599
原文节选
第三十六条（节选）　对获得相关证书的专职网格员,网格化工作机构可以给予适当奖励。
可选办理方式
-/
def check_17ccaf099dbb_36 : Rule := ⟨"对获得相关证书的专职网格员,网格化工作机构", none, none, .method, "给予", "适当奖励"⟩
theorem rule_17ccaf099dbb_36 (e : Evidence) (c : Claim) :
    review check_17ccaf099dbb_36 e c = .supported ↔ supported check_17ccaf099dbb_36 e c :=
  supported_iff check_17ccaf099dbb_36 e c
example : tests check_17ccaf099dbb_36 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
