import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《烟台市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e0a5f6acd25d0
原文节选
第七条（节选）　经当事人申请，在土地出让前可以开展规划、施工预审批，
可选组织及规划
-/
def check_8fb5e13079f6_7 : Rule := ⟨"经当事人申请，在土地出让前", none, none, .organization, "开展", "规划、施工预审批"⟩
theorem rule_8fb5e13079f6_7 (e : Evidence) (c : Claim) :
    review check_8fb5e13079f6_7 e c = .supported ↔ supported check_8fb5e13079f6_7 e c :=
  supported_iff check_8fb5e13079f6_7 e c
example : tests check_8fb5e13079f6_7 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第十六条（节选）　专门委员会审议的时候，可以邀请提案人列席会议，
可选委托、授权及邀请
-/
def check_77fa3048e858_16 : Rule := ⟨"专门委员会审议的时候，", none, none, .entrust, "邀请", "提案人列席会议"⟩
theorem rule_77fa3048e858_16 (e : Evidence) (c : Claim) :
    review check_77fa3048e858_16 e c = .supported ↔ supported check_77fa3048e858_16 e c :=
  supported_iff check_77fa3048e858_16 e c
example : tests check_77fa3048e858_16 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第十七条（节选）　专门委员会和常务委员会工作机构进行制定地方性法规调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_77fa3048e858_17 : Rule := ⟨"专门委员会和常务委员会工作机构进行制定地方性法规调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_77fa3048e858_17 (e : Evidence) (c : Claim) :
    review check_77fa3048e858_17 e c = .supported ↔ supported check_77fa3048e858_17 e c :=
  supported_iff check_77fa3048e858_17 e c
example : tests check_77fa3048e858_17 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第二十二条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_77fa3048e858_22 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_77fa3048e858_22 (e : Evidence) (c : Claim) :
    review check_77fa3048e858_22 e c = .supported ↔ supported check_77fa3048e858_22 e c :=
  supported_iff check_77fa3048e858_22 e c
example : tests check_77fa3048e858_22 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第二十九条（节选）　常务委员会会议审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_77fa3048e858_29 : Rule := ⟨"常务委员会会议审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_77fa3048e858_29 (e : Evidence) (c : Claim) :
    review check_77fa3048e858_29 e c = .supported ↔ supported check_77fa3048e858_29 e c :=
  supported_iff check_77fa3048e858_29 e c
example : tests check_77fa3048e858_29 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第四十三条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_77fa3048e858_43 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_77fa3048e858_43 (e : Evidence) (c : Claim) :
    review check_77fa3048e858_43 e c = .supported ↔ supported check_77fa3048e858_43 e c :=
  supported_iff check_77fa3048e858_43 e c
example : tests check_77fa3048e858_43 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《烟台市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e793f026c3
原文节选
第四十八条（节选）　没有自行起草条件的，可以提出制定地方性法规的建议，
可选申请及提议
-/
def check_77fa3048e858_48 : Rule := ⟨"没有自行起草条件的，", none, none, .request, "提出", "制定地方性法规的建议"⟩
theorem rule_77fa3048e858_48 (e : Evidence) (c : Claim) :
    review check_77fa3048e858_48 e c = .supported ↔ supported check_77fa3048e858_48 e c :=
  supported_iff check_77fa3048e858_48 e c
example : tests check_77fa3048e858_48 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《烟台市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703c4f3285530c
原文节选
第三十二条（节选）　对侵占、破坏山体等损害社会公共利益的行为，致使社会公共利益受到侵害的，检察机关、符合法律规定的社会组织可以依法提起公益诉讼。
可选申请及提议
-/
def check_7fc810291c8b_32 : Rule := ⟨"对侵占、破坏山体等损害社会公共利益的行为，致使社会公共利益受到侵害的，检察机关、符合法律规定的社会组织", none, some "依法", .request, "提起", "公益诉讼"⟩
theorem rule_7fc810291c8b_32 (e : Evidence) (c : Claim) :
    review check_7fc810291c8b_32 e c = .supported ↔ supported check_7fc810291c8b_32 e c :=
  supported_iff check_7fc810291c8b_32 e c
example : tests check_7fc810291c8b_32 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《烟台市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017075bb7c147be0
原文节选
第二十二条（节选）　对民营经济组织申请使用工业用地可以实行弹性出让或者以租赁方式供地；
可选办理方式
-/
def check_e5b0635233d0_22 : Rule := ⟨"对民营经济组织申请使用工业用地", none, none, .method, "实行", "弹性出让或者以租赁方式供地"⟩
theorem rule_e5b0635233d0_22 (e : Evidence) (c : Claim) :
    review check_e5b0635233d0_22 e c = .supported ↔ supported check_e5b0635233d0_22 e c :=
  supported_iff check_e5b0635233d0_22 e c
example : tests check_e5b0635233d0_22 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《烟台市科技创新促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198f58517892869
原文节选
第十四条（节选）　对于涉及国家利益和社会公共利益的重大技术攻关项目，市人民政府可以通过下达指令性任务等方式组织攻关。
可选办理方式
-/
def check_fe5095ff7cc8_14 : Rule := ⟨"对于涉及国家利益和社会公共利益的重大技术攻关项目，市人民政府", none, none, .method, "通过", "下达指令性任务等方式组织攻关"⟩
theorem rule_fe5095ff7cc8_14 (e : Evidence) (c : Claim) :
    review check_fe5095ff7cc8_14 e c = .supported ↔ supported check_fe5095ff7cc8_14 e c :=
  supported_iff check_fe5095ff7cc8_14 e c
example : tests check_fe5095ff7cc8_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文节选
第七条（节选）　鼓励、引导和扶持酿酒葡萄种植者参加酿酒葡萄种植保险，市、区（市）人民政府可以给予保险费补贴。
可选办理方式
-/
def check_20a4169b798d_7 : Rule := ⟨"鼓励、引导和扶持酿酒葡萄种植者参加酿酒葡萄种植保险，市、区（市）人民政府", none, none, .method, "给予", "保险费补贴"⟩
theorem rule_20a4169b798d_7 (e : Evidence) (c : Claim) :
    review check_20a4169b798d_7 e c = .supported ↔ supported check_20a4169b798d_7 e c :=
  supported_iff check_20a4169b798d_7 e c
example : tests check_20a4169b798d_7 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《烟台葡萄酒产区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b7fe16a84b5b
原文节选
第二十条（节选）　符合烟台葡萄酒地理标志产品国家标准的生产者，可以申请使用烟台葡萄酒地理标志产品专用标志、烟台葡萄酒地理标志证明商标。
可选申请及提议
-/
def check_20a4169b798d_20 : Rule := ⟨"符合烟台葡萄酒地理标志产品国家标准的生产者，", none, none, .request, "申请", "使用烟台葡萄酒地理标志产品专用标志、烟台葡萄酒地理标志证明商标"⟩
theorem rule_20a4169b798d_20 (e : Evidence) (c : Claim) :
    review check_20a4169b798d_20 e c = .supported ↔ supported check_20a4169b798d_20 e c :=
  supported_iff check_20a4169b798d_20 e c
example : tests check_20a4169b798d_20 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
