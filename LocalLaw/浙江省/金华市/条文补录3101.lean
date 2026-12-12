import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文节选
第六条（节选）　村（居）民委员会可以依法组织村（居）民制定村规民约或者居民公约，
可选组织及规划
-/
def check_d597e9f794cd_6 : Rule := ⟨"村（居）民委员会", none, some "依法", .organization, "组织", "村（居）民制定村规民约或者居民公约"⟩
theorem rule_d597e9f794cd_6 (e : Evidence) (c : Claim) :
    review check_d597e9f794cd_6 e c = .supported ↔ supported check_d597e9f794cd_6 e c :=
  supported_iff check_d597e9f794cd_6 e c
example : tests check_d597e9f794cd_6 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《金华市农村生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b4189ca3421
原文节选
第十四条（节选）　乡（镇）人民政府、街道办事处是农村生活垃圾从垃圾集中存放点至垃圾处置设施、场所的分类收集、运输责任人，可以通过政府购买服务的方式委托垃圾收集、运输经营者具体实施生活垃圾分类收集、运输工作。
可选办理方式
-/
def check_d597e9f794cd_14 : Rule := ⟨"乡（镇）人民政府、街道办事处是农村生活垃圾从垃圾集中存放点至垃圾处置设施、场所的分类收集、运输责任人，", none, none, .method, "通过", "政府购买服务的方式委托垃圾收集、运输经营者具体实施生活垃圾分类收集、运输工作"⟩
theorem rule_d597e9f794cd_14 (e : Evidence) (c : Claim) :
    review check_d597e9f794cd_14 e c = .supported ↔ supported check_d597e9f794cd_14 e c :=
  supported_iff check_d597e9f794cd_14 e c
example : tests check_d597e9f794cd_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第二十一条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_9b09218cc756_21 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_9b09218cc756_21 (e : Evidence) (c : Claim) :
    review check_9b09218cc756_21 e c = .supported ↔ supported check_9b09218cc756_21 e c :=
  supported_iff check_9b09218cc756_21 e c
example : tests check_9b09218cc756_21 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第二十三条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_9b09218cc756_23 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_9b09218cc756_23 (e : Evidence) (c : Claim) :
    review check_9b09218cc756_23 e c = .supported ↔ supported check_9b09218cc756_23 e c :=
  supported_iff check_9b09218cc756_23 e c
example : tests check_9b09218cc756_23 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第三十二条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议进行审议，
可选议事与提交程序
-/
def check_9b09218cc756_32 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议进行审议"⟩
theorem rule_9b09218cc756_32 (e : Evidence) (c : Claim) :
    review check_9b09218cc756_32 e c = .supported ↔ supported check_9b09218cc756_32 e c :=
  supported_iff check_9b09218cc756_32 e c
example : tests check_9b09218cc756_32 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第四十三条（节选）　地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，可以决定将个别意见分歧较大的重要条款提请常务委员会会议单独表决。
可选决策程序
-/
def check_9b09218cc756_43 : Rule := ⟨"地方性法规草案表决稿交付常务委员会会议表决前，主任会议根据常务委员会会议审议的情况，", none, none, .decision, "决定", "将个别意见分歧较大的重要条款提请常务委员会会议单独表决"⟩
theorem rule_9b09218cc756_43 (e : Evidence) (c : Claim) :
    review check_9b09218cc756_43 e c = .supported ↔ supported check_9b09218cc756_43 e c :=
  supported_iff check_9b09218cc756_43 e c
example : tests check_9b09218cc756_43 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《金华市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f93f45001
原文节选
第四十五条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_9b09218cc756_45 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_9b09218cc756_45 (e : Evidence) (c : Claim) :
    review check_9b09218cc756_45 e c = .supported ↔ supported check_9b09218cc756_45 e c :=
  supported_iff check_9b09218cc756_45 e c
example : tests check_9b09218cc756_45 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《金华市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba0be4019dce1ec9e4390f
原文节选
第二十一条（节选）　业主大会可以设立业主监督委员会，
可选组织及规划
-/
def check_9d30557dfcb1_21 : Rule := ⟨"业主大会", none, none, .organization, "设立", "业主监督委员会"⟩
theorem rule_9d30557dfcb1_21 (e : Evidence) (c : Claim) :
    review check_9d30557dfcb1_21 e c = .supported ↔ supported check_9d30557dfcb1_21 e c :=
  supported_iff check_9d30557dfcb1_21 e c
example : tests check_9d30557dfcb1_21 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《金华市红色资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b01894407afff10bf
原文节选
第十五条（节选）　修缮、修复费用由保护责任人承担，市、县（市、区）人民政府可以给予适当经费补助。
可选办理方式
-/
def check_c75a32c3a4b7_15 : Rule := ⟨"修缮、修复费用由保护责任人承担，市、县（市、区）人民政府", none, none, .method, "给予", "适当经费补助"⟩
theorem rule_c75a32c3a4b7_15 (e : Evidence) (c : Claim) :
    review check_c75a32c3a4b7_15 e c = .supported ↔ supported check_c75a32c3a4b7_15 e c :=
  supported_iff check_c75a32c3a4b7_15 e c
example : tests check_c75a32c3a4b7_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
