import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《石家庄市再生资源回收利用管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781e9abac0f29
原文节选
第二十五条（节选）　县级以上人民政府鼓励单位和个人投资建设技术含量高、工艺先进的再生资源综合利用项目，符合有关规定的，可以享受高新技术企业优惠政策。
可选办理方式
-/
def check_ec3a1caf3f7f_25 : Rule := ⟨"县级以上人民政府鼓励单位和个人投资建设技术含量高、工艺先进的再生资源综合利用项目，符合有关规定的，", none, none, .method, "享受", "高新技术企业优惠政策"⟩
theorem rule_ec3a1caf3f7f_25 (e : Evidence) (c : Claim) :
    review check_ec3a1caf3f7f_25 e c = .supported ↔ supported check_ec3a1caf3f7f_25 e c :=
  supported_iff check_ec3a1caf3f7f_25 e c
example : tests check_ec3a1caf3f7f_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石家庄市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196186f439c671a
原文节选
第九条（节选）　出租汽车经营者和从业人员可以建立出租汽车行业协会，
可选组织及规划
-/
def check_4f130a964b2d_9 : Rule := ⟨"出租汽车经营者和从业人员", none, none, .organization, "建立", "出租汽车行业协会"⟩
theorem rule_4f130a964b2d_9 (e : Evidence) (c : Claim) :
    review check_4f130a964b2d_9 e c = .supported ↔ supported check_4f130a964b2d_9 e c :=
  supported_iff check_4f130a964b2d_9 e c
example : tests check_4f130a964b2d_9 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第十七条（节选）　专业性较强的法规案，提案人、起草责任单位可以委托第三方起草，
可选委托、授权及邀请
-/
def check_9c707c404940_17 : Rule := ⟨"专业性较强的法规案，提案人、起草责任单位", none, none, .entrust, "委托", "第三方起草"⟩
theorem rule_9c707c404940_17 (e : Evidence) (c : Claim) :
    review check_9c707c404940_17 e c = .supported ↔ supported check_9c707c404940_17 e c :=
  supported_iff check_9c707c404940_17 e c
example : tests check_9c707c404940_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第三十三条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_9c707c404940_33 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_9c707c404940_33 (e : Evidence) (c : Claim) :
    review check_9c707c404940_33 e c = .supported ↔ supported check_9c707c404940_33 e c :=
  supported_iff check_9c707c404940_33 e c
example : tests check_9c707c404940_33 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第五十一条（节选）　列入常务委员会会议议程的法规案，搁置审议满两年的，主任会议可以决定终止审议，
可选决策程序
-/
def check_9c707c404940_51 : Rule := ⟨"列入常务委员会会议议程的法规案，搁置审议满两年的，主任会议", none, none, .decision, "决定", "终止审议"⟩
theorem rule_9c707c404940_51 (e : Evidence) (c : Claim) :
    review check_9c707c404940_51 e c = .supported ↔ supported check_9c707c404940_51 e c :=
  supported_iff check_9c707c404940_51 e c
example : tests check_9c707c404940_51 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石家庄市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adb037435fc5
原文节选
第五十四条（节选）　对多件地方性法规中个别条款进行修改，一并提出法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_9c707c404940_54 : Rule := ⟨"对多件地方性法规中个别条款进行修改，一并提出法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_9c707c404940_54 (e : Evidence) (c : Claim) :
    review check_9c707c404940_54 e c = .supported ↔ supported check_9c707c404940_54 e c :=
  supported_iff check_9c707c404940_54 e c
example : tests check_9c707c404940_54 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石家庄市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f8801790715351e5cb8
原文节选
第九条（节选）　对在本市城市市容和环境卫生工作中成绩显著的单位和个人，市、县级人民政府可以给予奖励。
可选办理方式
-/
def check_8483990dde02_9 : Rule := ⟨"对在本市城市市容和环境卫生工作中成绩显著的单位和个人，市、县级人民政府", none, none, .method, "给予", "奖励"⟩
theorem rule_8483990dde02_9 (e : Evidence) (c : Claim) :
    review check_8483990dde02_9 e c = .supported ↔ supported check_8483990dde02_9 e c :=
  supported_iff check_8483990dde02_9 e c
example : tests check_8483990dde02_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石家庄市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca51452b2528c
原文节选
第三十四条（节选）　城市更新单元中的城市更新项目，在符合控制性详细规划的前提下，项目内居住地块之间可以进行指标平衡。
可选办理方式
-/
def check_f15c3b689913_34 : Rule := ⟨"城市更新单元中的城市更新项目，在符合控制性详细规划的前提下，项目内居住地块之间", none, none, .method, "进行", "指标平衡"⟩
theorem rule_f15c3b689913_34 (e : Evidence) (c : Claim) :
    review check_f15c3b689913_34 e c = .supported ↔ supported check_f15c3b689913_34 e c :=
  supported_iff check_f15c3b689913_34 e c
example : tests check_f15c3b689913_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石家庄市城市管理综合执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016bc12d47802ea2
原文节选
第二十一条（节选）　对城市管理领域的重大案件或者专项行动，县级以上人民政府可以组织联合执法。
可选组织及规划
-/
def check_9a37abb5fb9a_21 : Rule := ⟨"对城市管理领域的重大案件或者专项行动，县级以上人民政府", none, none, .organization, "组织", "联合执法"⟩
theorem rule_9a37abb5fb9a_21 (e : Evidence) (c : Claim) :
    review check_9a37abb5fb9a_21 e c = .supported ↔ supported check_9a37abb5fb9a_21 e c :=
  supported_iff check_9a37abb5fb9a_21 e c
example : tests check_9a37abb5fb9a_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石家庄市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880179070902c15c66
原文节选
第十一条（节选）　对在生活垃圾分类管理工作中做出突出贡献和优异成绩的单位或者个人，县级以上人民政府可以按照国家和省有关规定，给予奖励。
可选办理方式
-/
def check_675c1008128c_11 : Rule := ⟨"对在生活垃圾分类管理工作中做出突出贡献和优异成绩的单位或者个人，县级以上人民政府", none, some "按照国家和省有关规定", .method, "给予", "奖励"⟩
theorem rule_675c1008128c_11 (e : Evidence) (c : Claim) :
    review check_675c1008128c_11 e c = .supported ↔ supported check_675c1008128c_11 e c :=
  supported_iff check_675c1008128c_11 e c
example : tests check_675c1008128c_11 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第十七条（节选）　在符合国土空间规划和用途管制要求且不影响轨道交通功能和规模的前提下，对轨道交通基础设施用地可以按照国家有关规定实施综合开发。
可选办理方式
-/
def check_a4c2352d23d0_17 : Rule := ⟨"在符合国土空间规划和用途管制要求且不影响轨道交通功能和规模的前提下，对轨道交通基础设施用地", none, some "按照国家有关规定", .method, "实施", "综合开发"⟩
theorem rule_a4c2352d23d0_17 (e : Evidence) (c : Claim) :
    review check_a4c2352d23d0_17 e c = .supported ↔ supported check_a4c2352d23d0_17 e c :=
  supported_iff check_a4c2352d23d0_17 e c
example : tests check_a4c2352d23d0_17 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《石家庄市轨道交通管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b02394cdb1185
原文节选
第四十七条（节选）　因突发事件或者设施设备故障等原因危及运营安全的，轨道交通经营单位可以暂停部分区段或者全线网运营服务，
可选决策程序
-/
def check_a4c2352d23d0_47 : Rule := ⟨"因突发事件或者设施设备故障等原因危及运营安全的，轨道交通经营单位", none, none, .decision, "暂停", "部分区段或者全线网运营服务"⟩
theorem rule_a4c2352d23d0_47 (e : Evidence) (c : Claim) :
    review check_a4c2352d23d0_47 e c = .supported ↔ supported check_a4c2352d23d0_47 e c :=
  supported_iff check_a4c2352d23d0_47 e c
example : tests check_a4c2352d23d0_47 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
