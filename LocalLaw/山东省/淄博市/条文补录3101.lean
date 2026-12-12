import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第二十四条（节选）　职工代表大会闭会期间，根据职工代表大会授权，企业工会可以召集职工代表大会团（组）长以及各专门委员会（小组）负责人召开联席会议，
可选议事与提交程序
-/
def check_450c1c9ee4cc_24 : Rule := ⟨"职工代表大会闭会期间，根据职工代表大会授权，企业工会", none, none, .convene, "召集", "职工代表大会团（组）长以及各专门委员会（小组）负责人召开联席会议"⟩
theorem rule_450c1c9ee4cc_24 (e : Evidence) (c : Claim) :
    review check_450c1c9ee4cc_24 e c = .supported ↔ supported check_450c1c9ee4cc_24 e c :=
  supported_iff check_450c1c9ee4cc_24 e c
example : tests check_450c1c9ee4cc_24 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淄博市企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eb90c72b37
原文节选
第二十八条（节选）　在小型、微型企业比较集中的区域、行业，可以联合建立区域或者行业职工代表大会。
可选组织及规划
-/
def check_450c1c9ee4cc_28 : Rule := ⟨"在小型、微型企业比较集中的区域、行业，", none, some "联合", .organization, "建立", "区域或者行业职工代表大会"⟩
theorem rule_450c1c9ee4cc_28 (e : Evidence) (c : Claim) :
    review check_450c1c9ee4cc_28 e c = .supported ↔ supported check_450c1c9ee4cc_28 e c :=
  supported_iff check_450c1c9ee4cc_28 e c
example : tests check_450c1c9ee4cc_28 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淄博市农业综合开发项目管护办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d18195111f
原文节选
第十条（节选）　有条件的地方，在受益农户自愿的前提下，可以成立农民用水户协会，
可选组织及规划
-/
def check_214e34e24580_10 : Rule := ⟨"有条件的地方，在受益农户自愿的前提下，", none, none, .organization, "成立", "农民用水户协会"⟩
theorem rule_214e34e24580_10 (e : Evidence) (c : Claim) :
    review check_214e34e24580_10 e c = .supported ↔ supported check_214e34e24580_10 e c :=
  supported_iff check_214e34e24580_10 e c
example : tests check_214e34e24580_10 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淄博市国土绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec067fb377b40
原文节选
第三十六条（节选）　当事人认为行政机关的具体行政行为侵犯其合法权益的,可以依法申请行政复议或者提起行政诉讼。
可选申请及提议
-/
def check_4eb250060ce2_36 : Rule := ⟨"当事人认为行政机关的具体行政行为侵犯其合法权益的,", none, some "依法", .request, "申请", "行政复议或者提起行政诉讼"⟩
theorem rule_4eb250060ce2_36 (e : Evidence) (c : Claim) :
    review check_4eb250060ce2_36 e c = .supported ↔ supported check_4eb250060ce2_36 e c :=
  supported_iff check_4eb250060ce2_36 e c
example : tests check_4eb250060ce2_36 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淄博市地方史志工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3b6f112e8
原文节选
第二十条（节选）　地方史志作品可以参加社会科学成果评奖。
可选议事与提交程序
-/
def check_8b1025dee55c_20 : Rule := ⟨"地方史志作品", none, none, .convene, "参加", "社会科学成果评奖"⟩
theorem rule_8b1025dee55c_20 (e : Evidence) (c : Claim) :
    review check_8b1025dee55c_20 e c = .supported ↔ supported check_8b1025dee55c_20 e c :=
  supported_iff check_8b1025dee55c_20 e c
example : tests check_8b1025dee55c_20 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第九条（节选）　国家机关、社会团体、企业事业单位、居民委员会、村民委员会以及其他组织，根据需要成立的志愿服务组织，可以申请加入志愿者联合会、志愿者协会，
可选申请及提议
-/
def check_f9c9473f78d8_9 : Rule := ⟨"国家机关、社会团体、企业事业单位、居民委员会、村民委员会以及其他组织，根据需要成立的志愿服务组织，", none, none, .request, "申请", "加入志愿者联合会、志愿者协会"⟩
theorem rule_f9c9473f78d8_9 (e : Evidence) (c : Claim) :
    review check_f9c9473f78d8_9 e c = .supported ↔ supported check_f9c9473f78d8_9 e c :=
  supported_iff check_f9c9473f78d8_9 e c
example : tests check_f9c9473f78d8_9 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淄博市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e759f32685
原文节选
第二十九条（节选）　志愿服务组织、志愿者、志愿服务对象在志愿服务活动中发生纠纷的，可以协商解决，
可选办理方式
-/
def check_f9c9473f78d8_29 : Rule := ⟨"志愿服务组织、志愿者、志愿服务对象在志愿服务活动中发生纠纷的，", none, none, .method, "协商", "解决"⟩
theorem rule_f9c9473f78d8_29 (e : Evidence) (c : Claim) :
    review check_f9c9473f78d8_29 e c = .supported ↔ supported check_f9c9473f78d8_29 e c :=
  supported_iff check_f9c9473f78d8_29 e c
example : tests check_f9c9473f78d8_29 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《淄博市生猪屠宰管理办法》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec08525eb009c
原文节选
第九条（节选）　定点屠宰厂（场）可以提供代宰服务，
可选办理方式
-/
def check_6c90f1998add_9 : Rule := ⟨"定点屠宰厂（场）", none, none, .method, "提供", "代宰服务"⟩
theorem rule_6c90f1998add_9 (e : Evidence) (c : Claim) :
    review check_6c90f1998add_9 e c = .supported ↔ supported check_6c90f1998add_9 e c :=
  supported_iff check_6c90f1998add_9 e c
example : tests check_6c90f1998add_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
