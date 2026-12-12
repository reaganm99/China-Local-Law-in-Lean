import LocalLaw.Branches

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《云浮市全民阅读促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c4fcaeaf63241
原文节选
第二十三条（节选）　接受捐赠后，应当向所在地新闻出版主管部门报送书目清单。
分句条件义务
-/
def check_e2026add92f2_23 : Branch := ⟨.d, "接受捐赠后", "", "向所在地新闻出版主管部门报送书目清单", ""⟩
theorem rule_e2026add92f2_23 (e) :
    evaluate check_e2026add92f2_23 e = .opposed ↔ Violated check_e2026add92f2_23 e :=
  conflict_iff _ _
example : tests check_e2026add92f2_23 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云浮市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a2107d03c80423
原文节选
第十七条（节选）　新建、扩建、改建居民小区、商业综合体等建筑及其配套设施的，建设单位应当在阳台（露台）、地下车库等用水部位设置独立的污水排放管道，并接入公共污水管网。
条件下的两项义务
-/
def check_a17d194bf51c_17 : Branch := ⟨.dd, "新建、扩建、改建居民小区、商业综合体等建筑及其配套设施的", "建设单位", "在阳台（露台）、地下车库等用水部位设置独立的污水排放管道", "接入公共污水管网"⟩
theorem rule_a17d194bf51c_17 (e) :
    evaluate check_a17d194bf51c_17 e = .opposed ↔ Violated check_a17d194bf51c_17 e :=
  conflict_iff _ _
example : tests check_a17d194bf51c_17 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云浮市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181813cac0801814d46f17d5f25
原文节选
第二十九条（节选）　有关部门接到投诉、举报后，应当依法及时处理并反馈处理结果，并对投诉人、举报人信息予以保密。
条件下的两项义务
-/
def check_d797307f3cdf_29 : Branch := ⟨.dd, "有关部门接到投诉、举报后", "", "依法及时处理并反馈处理结果", "对投诉人、举报人信息予以保密"⟩
theorem rule_d797307f3cdf_29 (e) :
    evaluate check_d797307f3cdf_29 e = .opposed ↔ Violated check_d797307f3cdf_29 e :=
  conflict_iff _ _
example : tests check_d797307f3cdf_29 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第二十二条（节选）　广播、电视、报刊、网络等媒体和通信运营单位收到当地气象主管机构所属的气象台站发布的暴雨预警信号后，应当及时、准确、无偿地向公众传播，并标明发布时间和发布的气象台站名称。
条件下的两项义务
-/
def check_a3bfdf7b4694_22 : Branch := ⟨.dd, "广播、电视、报刊、网络等媒体和通信运营单位收到当地气象主管机构所属的气象台站发布的暴雨预警信号后", "", "及时、准确、无偿地向公众传播", "标明发布时间和发布的气象台站名称"⟩
theorem rule_a3bfdf7b4694_22 (e) :
    evaluate check_a3bfdf7b4694_22 e = .opposed ↔ Violated check_a3bfdf7b4694_22 e :=
  conflict_iff _ _
example : tests check_a3bfdf7b4694_22 =
    (.aligned, .opposed, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云浮市暴雨灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dd84279a44132
原文节选
第二十六条（节选）　情况紧急的，应当立即组织群众开展自救、互救等先期处置工作。
分句条件义务
-/
def check_a3bfdf7b4694_26 : Branch := ⟨.d, "情况紧急的", "", "立即组织群众开展自救、互救等先期处置工作", ""⟩
theorem rule_a3bfdf7b4694_26 (e) :
    evaluate check_a3bfdf7b4694_26 e = .opposed ↔ Violated check_a3bfdf7b4694_26 e :=
  conflict_iff _ _
example : tests check_a3bfdf7b4694_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第二十六条（节选）　在村庄规划区内使用集体土地进行乡镇企业、乡村公共设施和公益事业建设的，建设单位或者个人应当向镇人民政府提出申请，依法取得乡村建设规划许可证。
分句条件义务
-/
def check_598401ebae92_26 : Branch := ⟨.d, "在村庄规划区内使用集体土地进行乡镇企业、乡村公共设施和公益事业建设的", "建设单位或者个人", "向镇人民政府提出申请，依法取得乡村建设规划许可证", ""⟩
theorem rule_598401ebae92_26 (e) :
    evaluate check_598401ebae92_26 e = .opposed ↔ Violated check_598401ebae92_26 e :=
  conflict_iff _ _
example : tests check_598401ebae92_26 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云浮市村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817bca2118017bca88da370094
原文节选
第四十八条（节选）　被监督检查的单位和人员应当予以配合，不得妨碍和阻挠依法进行的监督检查。
义务与禁止
-/
def check_598401ebae92_48 : Branch := ⟨.db, "", "被监督检查的单位和人员", "予以配合", "妨碍和阻挠依法进行的监督检查"⟩
theorem rule_598401ebae92_48 (e) :
    evaluate check_598401ebae92_48 e = .opposed ↔ Violated check_598401ebae92_48 e :=
  conflict_iff _ _
example : tests check_598401ebae92_48 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《云浮市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2107a00bc381a
原文节选
第二十二条（节选）　未依法取得排污许可证的，不得排放污染物。
分句条件禁止
-/
def check_212ff0d5ddb7_22 : Branch := ⟨.b, "未依法取得排污许可证的", "", "排放污染物", ""⟩
theorem rule_212ff0d5ddb7_22 (e) :
    evaluate check_212ff0d5ddb7_22 e = .opposed ↔ Violated check_212ff0d5ddb7_22 e :=
  conflict_iff _ _
example : tests check_212ff0d5ddb7_22 =
    (.opposed, .opposed, .aligned, .aligned, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云浮市石材生产加工污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21082b0f80993
原文节选
第四十条（节选）　造成损失的，应当依法予以赔偿。
分句条件义务
-/
def check_4f588c050059_40 : Branch := ⟨.d, "造成损失的", "", "依法予以赔偿", ""⟩
theorem rule_4f588c050059_40 (e) :
    evaluate check_4f588c050059_40 e = .opposed ↔ Violated check_4f588c050059_40 e :=
  conflict_iff _ _
example : tests check_4f588c050059_40 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《云浮市磨刀山遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290194de2295df602d
原文节选
第十二条（节选）　确需变更的，应当依法按照原审批程序报批。
分句条件义务
-/
def check_ff5339fdfd24_12 : Branch := ⟨.d, "确需变更的", "", "依法按照原审批程序报批", ""⟩
theorem rule_ff5339fdfd24_12 (e) :
    evaluate check_ff5339fdfd24_12 e = .opposed ↔ Violated check_ff5339fdfd24_12 e :=
  conflict_iff _ _
example : tests check_ff5339fdfd24_12 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement
