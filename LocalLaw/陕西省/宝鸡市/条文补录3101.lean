import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《宝鸡市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f79d1c00e0713
原文节选
第三十四条（节选）　经登记的养犬协会、动物保护组织等社会团体可以开展犬只收容、领养等非营利性活动，
可选组织及规划
-/
def check_15b3136bd09d_34 : Rule := ⟨"经登记的养犬协会、动物保护组织等社会团体", none, none, .organization, "开展", "犬只收容、领养等非营利性活动"⟩
theorem rule_15b3136bd09d_34 (e : Evidence) (c : Claim) :
    review check_15b3136bd09d_34 e c = .supported ↔ supported check_15b3136bd09d_34 e c :=
  supported_iff check_15b3136bd09d_34 e c
example : tests check_15b3136bd09d_34 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第九条（节选）　市人民代表大会及其常务委员会可以根据改革发展的需要，决定就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用市地方性法规的部分规定。
可选决策程序
-/
def check_b74a5cc24ea3_9 : Rule := ⟨"市人民代表大会及其常务委员会", none, some "根据改革发展的需要", .decision, "决定", "就特定事项授权在规定期限和范围内暂时调整或者暂时停止适用市地方性法规的部分规定"⟩
theorem rule_b74a5cc24ea3_9 (e : Evidence) (c : Claim) :
    review check_b74a5cc24ea3_9 e c = .supported ↔ supported check_b74a5cc24ea3_9 e c :=
  supported_iff check_b74a5cc24ea3_9 e c
example : tests check_b74a5cc24ea3_9 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第十八条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_b74a5cc24ea3_18 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_b74a5cc24ea3_18 (e : Evidence) (c : Claim) :
    review check_b74a5cc24ea3_18 e c = .supported ↔ supported check_b74a5cc24ea3_18 e c :=
  supported_iff check_b74a5cc24ea3_18 e c
example : tests check_b74a5cc24ea3_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第二十条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_b74a5cc24ea3_20 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_b74a5cc24ea3_20 (e : Evidence) (c : Claim) :
    review check_b74a5cc24ea3_20 e c = .supported ↔ supported check_b74a5cc24ea3_20 e c :=
  supported_iff check_b74a5cc24ea3_20 e c
example : tests check_b74a5cc24ea3_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第二十五条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_b74a5cc24ea3_25 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_b74a5cc24ea3_25 (e : Evidence) (c : Claim) :
    review check_b74a5cc24ea3_25 e c = .supported ↔ supported check_b74a5cc24ea3_25 e c :=
  supported_iff check_b74a5cc24ea3_25 e c
example : tests check_b74a5cc24ea3_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第三十九条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_b74a5cc24ea3_39 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_b74a5cc24ea3_39 (e : Evidence) (c : Claim) :
    review check_b74a5cc24ea3_39 e c = .supported ↔ supported check_b74a5cc24ea3_39 e c :=
  supported_iff check_b74a5cc24ea3_39 e c
example : tests check_b74a5cc24ea3_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宝鸡市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019348ad079c586c
原文节选
第四十一条（节选）　列入省人民代表大会常务委员会会议议程报请批准的地方性法规，在批准决定草案交付表决前，市人民代表大会及其常务委员会可以依法要求撤回。
可选申请及提议
-/
def check_b74a5cc24ea3_41 : Rule := ⟨"列入省人民代表大会常务委员会会议议程报请批准的地方性法规，在批准决定草案交付表决前，市人民代表大会及其常务委员会", none, some "依法", .request, "要求", "撤回"⟩
theorem rule_b74a5cc24ea3_41 (e : Evidence) (c : Claim) :
    review check_b74a5cc24ea3_41 e c = .supported ↔ supported check_b74a5cc24ea3_41 e c :=
  supported_iff check_b74a5cc24ea3_41 e c
example : tests check_b74a5cc24ea3_41 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第二十四条（节选）　城市公共交通企业在保障公众基本出行的前提下，可以结合公众出行需求，提供多元化定制公共交通服务。
可选办理方式
-/
def check_9eb9a0c108b6_24 : Rule := ⟨"城市公共交通企业在保障公众基本出行的前提下，", none, some "结合公众出行需求", .method, "提供", "多元化定制公共交通服务"⟩
theorem rule_9eb9a0c108b6_24 (e : Evidence) (c : Claim) :
    review check_9eb9a0c108b6_24 e c = .supported ↔ supported check_9eb9a0c108b6_24 e c :=
  supported_iff check_9eb9a0c108b6_24 e c
example : tests check_9eb9a0c108b6_24 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第二十五条（节选）　加快建设城市智慧交通管理系统，支持使用智能网联汽车开展城市公共交通服务，以公交化方式开展道路测试、示范应用、商业化应用的智能网联汽车，可以使用公交停靠站点等设施，
可选办理方式
-/
def check_9eb9a0c108b6_25 : Rule := ⟨"加快建设城市智慧交通管理系统，支持使用智能网联汽车开展城市公共交通服务，以公交化方式开展道路测试、示范应用、商业化应用的智能网联汽车，", none, none, .method, "使用", "公交停靠站点等设施"⟩
theorem rule_9eb9a0c108b6_25 (e : Evidence) (c : Claim) :
    review check_9eb9a0c108b6_25 e c = .supported ↔ supported check_9eb9a0c108b6_25 e c :=
  supported_iff check_9eb9a0c108b6_25 e c
example : tests check_9eb9a0c108b6_25 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《宝鸡市城市公共交通条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f0199ec0d4bee0f20
原文节选
第三十八条（节选）　因突发事件或者设施设备故障等原因危及运营安全的，城市公共交通企业可以暂停部分区段或者全线网运营服务，
可选决策程序
-/
def check_9eb9a0c108b6_38 : Rule := ⟨"因突发事件或者设施设备故障等原因危及运营安全的，城市公共交通企业", none, none, .decision, "暂停", "部分区段或者全线网运营服务"⟩
theorem rule_9eb9a0c108b6_38 (e : Evidence) (c : Claim) :
    review check_9eb9a0c108b6_38 e c = .supported ↔ supported check_9eb9a0c108b6_38 e c :=
  supported_iff check_9eb9a0c108b6_38 e c
example : tests check_9eb9a0c108b6_38 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
