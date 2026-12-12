import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第二十五条（节选）　地方性法规案在审议中有重大问题需要研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据市人大代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_ad2f08168a05_25 : Rule := ⟨"地方性法规案在审议中有重大问题需要研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据市人大代表的意见进一步审议"⟩
theorem rule_ad2f08168a05_25 (e : Evidence) (c : Claim) :
    review check_ad2f08168a05_25 e c = .supported ↔ supported check_ad2f08168a05_25 e c :=
  supported_iff check_ad2f08168a05_25 e c
example : tests check_ad2f08168a05_25 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昆明市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019655f57d60486f
原文节选
第三十条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_ad2f08168a05_30 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_ad2f08168a05_30 (e : Evidence) (c : Claim) :
    review check_ad2f08168a05_30 e c = .supported ↔ supported check_ad2f08168a05_30 e c :=
  supported_iff check_ad2f08168a05_30 e c
example : tests check_ad2f08168a05_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第二十三条（节选）　市人民代表大会会议期间，根据代表的要求，大会秘书处可以安排有关机关负责人到会向代表说明情况，
可选组织及规划
-/
def check_2a43a59234a9_23 : Rule := ⟨"市人民代表大会会议期间，根据代表的要求，大会秘书处", none, none, .organization, "安排", "有关机关负责人到会向代表说明情况"⟩
theorem rule_2a43a59234a9_23 (e : Evidence) (c : Claim) :
    review check_2a43a59234a9_23 e c = .supported ↔ supported check_2a43a59234a9_23 e c :=
  supported_iff check_2a43a59234a9_23 e c
example : tests check_2a43a59234a9_23 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昆明市人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b018904ddae14469c
原文节选
第三十六条（节选）　市人民代表大会专门委员会、议案审查委员会审议或者审查议案、地方性法规案和有关报告，市人民代表大会有关的专门委员会审议议案、常务委员会有关的工作委员会研究议案时，可以邀请提案人列席会议。
可选委托、授权及邀请
-/
def check_2a43a59234a9_36 : Rule := ⟨"市人民代表大会专门委员会、议案审查委员会审议或者审查议案、地方性法规案和有关报告，市人民代表大会有关的专门委员会审议议案、常务委员会有关的工作委员会研究议案时，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_2a43a59234a9_36 (e : Evidence) (c : Claim) :
    review check_2a43a59234a9_36 e c = .supported ↔ supported check_2a43a59234a9_36 e c :=
  supported_iff check_2a43a59234a9_36 e c
example : tests check_2a43a59234a9_36 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昆明市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282d25cb705a
原文节选
第十五条（节选）　城乡规划主管部门和镇人民政府可以组织编制城镇重要地段和地块的修建性详细规划，
可选组织及规划
-/
def check_56aa018d56cd_15 : Rule := ⟨"城乡规划主管部门和镇人民政府", none, none, .organization, "组织编制", "城镇重要地段和地块的修建性详细规划"⟩
theorem rule_56aa018d56cd_15 (e : Evidence) (c : Claim) :
    review check_56aa018d56cd_15 e c = .supported ↔ supported check_56aa018d56cd_15 e c :=
  supported_iff check_56aa018d56cd_15 e c
example : tests check_56aa018d56cd_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昆明市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d99878a017dc15587cf668b
原文节选
第三十七条（节选）　经验收合格的二次供水设施设备，可以委托城市公共供水单位统一运行、维护和管理。
可选委托、授权及邀请
-/
def check_bc9b53592022_37 : Rule := ⟨"经验收合格的二次供水设施设备，", none, none, .entrust, "委托", "城市公共供水单位统一运行、维护和管理"⟩
theorem rule_bc9b53592022_37 (e : Evidence) (c : Claim) :
    review check_bc9b53592022_37 e c = .supported ↔ supported check_bc9b53592022_37 e c :=
  supported_iff check_bc9b53592022_37 e c
example : tests check_bc9b53592022_37 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昆明市城市节约用水管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e41f1c2322
原文节选
第十四条（节选）　水资源紧缺时，在确保城市居民基本生活用水的前提下，经市人民政府批准，可以采取限制用水措施。
可选办理方式
-/
def check_07a174633bef_14 : Rule := ⟨"水资源紧缺时，在确保城市居民基本生活用水的前提下，经市人民政府批准，", some "经市人民政府批准", none, .method, "采取", "限制用水措施"⟩
theorem rule_07a174633bef_14 (e : Evidence) (c : Claim) :
    review check_07a174633bef_14 e c = .supported ↔ supported check_07a174633bef_14 e c :=
  supported_iff check_07a174633bef_14 e c
example : tests check_07a174633bef_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昆明市城镇绿化条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13d22b5222a1c
原文节选
第七条（节选）　认捐、认养的单位和个人，可以享有绿地、树木一定期限的冠名权。
可选办理方式
-/
def check_9068056a7dfd_7 : Rule := ⟨"认捐、认养的单位和个人，", none, none, .method, "享有", "绿地、树木一定期限的冠名权"⟩
theorem rule_9068056a7dfd_7 (e : Evidence) (c : Claim) :
    review check_9068056a7dfd_7 e c = .supported ↔ supported check_9068056a7dfd_7 e c :=
  supported_iff check_9068056a7dfd_7 e c
example : tests check_9068056a7dfd_7 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昆明市工资支付条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016b9196f4872763
原文节选
第三十九条（节选）　对劳动者已被认定为工伤等特殊情况下的工资待遇争议，在劳动争议仲裁中，劳动者可以申请先行给付。
可选申请及提议
-/
def check_3aa9a383fe68_39 : Rule := ⟨"对劳动者已被认定为工伤等特殊情况下的工资待遇争议，在劳动争议仲裁中，劳动者", none, none, .request, "申请", "先行给付"⟩
theorem rule_3aa9a383fe68_39 (e : Evidence) (c : Claim) :
    review check_3aa9a383fe68_39 e c = .supported ↔ supported check_3aa9a383fe68_39 e c :=
  supported_iff check_3aa9a383fe68_39 e c
example : tests check_3aa9a383fe68_39 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昆明市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f20e4a31d9
原文节选
第三十五条（节选）　志愿者组织、志愿者、志愿服务对象在志愿服务活动中发生争议的，可以自行协商解决或者由志愿者协会主持调解，
可选办理方式
-/
def check_1c29325dfb70_35 : Rule := ⟨"志愿者组织、志愿者、志愿服务对象在志愿服务活动中发生争议的，", none, some "自行", .method, "协商", "解决或者由志愿者协会主持调解"⟩
theorem rule_1c29325dfb70_35 (e : Evidence) (c : Claim) :
    review check_1c29325dfb70_35 e c = .supported ↔ supported check_1c29325dfb70_35 e c :=
  supported_iff check_1c29325dfb70_35 e c
example : tests check_1c29325dfb70_35 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昆明市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101643ad764fc6047
原文节选
第二十二条（节选）　对参加献血的公民，献血后所在单位或者所在村（居）民委员会可以给予适当误餐、交通补贴和休息。
可选办理方式
-/
def check_3ec540925055_22 : Rule := ⟨"对参加献血的公民，献血后所在单位或者所在村（居）民委员会", none, none, .method, "给予", "适当误餐、交通补贴和休息"⟩
theorem rule_3ec540925055_22 (e : Evidence) (c : Claim) :
    review check_3ec540925055_22 e c = .supported ↔ supported check_3ec540925055_22 e c :=
  supported_iff check_3ec540925055_22 e c
example : tests check_3ec540925055_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昆明市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1394bfb19184c
原文节选
第五十七条（节选）　适用一般程序处理不涉及人员伤亡的交通事故，交通警察可以采用快速勘查现场方式对现场进行勘查。
可选办理方式
-/
def check_fbea430a187b_57 : Rule := ⟨"适用一般程序处理不涉及人员伤亡的交通事故，交通警察", none, none, .method, "采用", "快速勘查现场方式对现场进行勘查"⟩
theorem rule_fbea430a187b_57 (e : Evidence) (c : Claim) :
    review check_fbea430a187b_57 e c = .supported ↔ supported check_fbea430a187b_57 e c :=
  supported_iff check_fbea430a187b_57 e c
example : tests check_fbea430a187b_57 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昆明市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01634e3ad533439a
原文节选
第八条（节选）　市、县（市、区）文化行政主管部门根据非物质文化遗产保护工作的实际需要，经机构编制管理机关批准，可以设立非物质文化遗产保护工作机构，
可选组织及规划
-/
def check_7574ffbe1e09_8 : Rule := ⟨"市、县（市、区）文化行政主管部门根据非物质文化遗产保护工作的实际需要，经机构编制管理机关批准，", some "经机构编制管理机关批准", none, .organization, "设立", "非物质文化遗产保护工作机构"⟩
theorem rule_7574ffbe1e09_8 (e : Evidence) (c : Claim) :
    review check_7574ffbe1e09_8 e c = .supported ↔ supported check_7574ffbe1e09_8 e c :=
  supported_iff check_7574ffbe1e09_8 e c
example : tests check_7574ffbe1e09_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昆明经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f604d72da
原文节选
第十六条（节选）　市人民政府各有关职能部门在促进投资工作中，对符合经开区产业导向和发展规划的投资项目，可以优先安排进区实施。
可选组织及规划
-/
def check_757eb7f43d28_16 : Rule := ⟨"市人民政府各有关职能部门在促进投资工作中，对符合经开区产业导向和发展规划的投资项目，", none, some "优先", .organization, "安排", "进区实施"⟩
theorem rule_757eb7f43d28_16 (e : Evidence) (c : Claim) :
    review check_757eb7f43d28_16 e c = .supported ↔ supported check_757eb7f43d28_16 e c :=
  supported_iff check_757eb7f43d28_16 e c
example : tests check_757eb7f43d28_16 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
