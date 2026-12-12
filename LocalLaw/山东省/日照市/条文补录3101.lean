import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《日照市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817f245c9f017f24d0448e0a1b
原文节选
第十五条（节选）　乡镇、街道养老综合服务中心、社区养老服务中心、农村幸福院的服务用房，可以通过购置、置换、租赁、新（改、扩）建等方式完成配置。
可选办理方式
-/
def check_3d1a6aedcaf1_15 : Rule := ⟨"乡镇、街道养老综合服务中心、社区养老服务中心、农村幸福院的服务用房，", none, none, .method, "通过", "购置、置换、租赁、新（改、扩）建等方式完成配置"⟩
theorem rule_3d1a6aedcaf1_15 (e : Evidence) (c : Claim) :
    review check_3d1a6aedcaf1_15 e c = .supported ↔ supported check_3d1a6aedcaf1_15 e c :=
  supported_iff check_3d1a6aedcaf1_15 e c
example : tests check_3d1a6aedcaf1_15 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第十一条（节选）　专门委员会和常务委员会工作机构进行立法调研，可以邀请有关的市人民代表大会代表参加。
可选委托、授权及邀请
-/
def check_7c2358d84109_11 : Rule := ⟨"专门委员会和常务委员会工作机构进行立法调研，", none, none, .entrust, "邀请", "有关的市人民代表大会代表参加"⟩
theorem rule_7c2358d84109_11 (e : Evidence) (c : Claim) :
    review check_7c2358d84109_11 e c = .supported ↔ supported check_7c2358d84109_11 e c :=
  supported_iff check_7c2358d84109_11 e c
example : tests check_7c2358d84109_11 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第十六条（节选）　列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_7c2358d84109_16 : Rule := ⟨"列入市人民代表大会会议议程的地方性法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_7c2358d84109_16 (e : Evidence) (c : Claim) :
    review check_7c2358d84109_16 e c = .supported ↔ supported check_7c2358d84109_16 e c :=
  supported_iff check_7c2358d84109_16 e c
example : tests check_7c2358d84109_16 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第十八条（节选）　地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_7c2358d84109_18 : Rule := ⟨"地方性法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_7c2358d84109_18 (e : Evidence) (c : Claim) :
    review check_7c2358d84109_18 e c = .supported ↔ supported check_7c2358d84109_18 e c :=
  supported_iff check_7c2358d84109_18 e c
example : tests check_7c2358d84109_18 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第二十五条（节选）　常务委员会审议地方性法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_7c2358d84109_25 : Rule := ⟨"常务委员会审议地方性法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_7c2358d84109_25 (e : Evidence) (c : Claim) :
    review check_7c2358d84109_25 e c = .supported ↔ supported check_7c2358d84109_25 e c :=
  supported_iff check_7c2358d84109_25 e c
example : tests check_7c2358d84109_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《日照市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612824d7066727
原文节选
第三十九条（节选）　对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_7c2358d84109_39 : Rule := ⟨"对多部地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_7c2358d84109_39 (e : Evidence) (c : Claim) :
    review check_7c2358d84109_39 e c = .supported ↔ supported check_7c2358d84109_39 e c :=
  supported_iff check_7c2358d84109_39 e c
example : tests check_7c2358d84109_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第十四条（节选）　老旧住宅小区、医院、学校等可以利用地上、地下空间设置临时停靠通道，
可选办理方式
-/
def check_59751a7ced43_14 : Rule := ⟨"老旧住宅小区、医院、学校等", none, none, .method, "利用", "地上、地下空间设置临时停靠通道"⟩
theorem rule_59751a7ced43_14 (e : Evidence) (c : Claim) :
    review check_59751a7ced43_14 e c = .supported ↔ supported check_59751a7ced43_14 e c :=
  supported_iff check_59751a7ced43_14 e c
example : tests check_59751a7ced43_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《日照市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183ea2a2ad416dd
原文节选
第二十三条（节选）　住宅小区现有停车设施不能满足停车需要的，在不影响通行、消防安全且符合相关法律、法规前提下，由业主依法共同决定，可以利用业主共有场地、道路设置临时停车设施。
可选办理方式
-/
def check_59751a7ced43_23 : Rule := ⟨"住宅小区现有停车设施不能满足停车需要的，在不影响通行、消防安全且符合相关法律、法规前提下，由业主依法共同决定，", none, none, .method, "利用", "业主共有场地、道路设置临时停车设施"⟩
theorem rule_59751a7ced43_23 (e : Evidence) (c : Claim) :
    review check_59751a7ced43_23 e c = .supported ↔ supported check_59751a7ced43_23 e c :=
  supported_iff check_59751a7ced43_23 e c
example : tests check_59751a7ced43_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《日照市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f7a4150b5e7c
原文节选
第二十六条（节选）　划定为一个物业服务区域分期开发建设的建设项目，先期开发部分符合业主大会成立条件的，可以成立业主大会、选举产生业主委员会。
可选组织及规划
-/
def check_72c390d7a7aa_26 : Rule := ⟨"划定为一个物业服务区域分期开发建设的建设项目，先期开发部分符合业主大会成立条件的，", none, none, .organization, "成立", "业主大会、选举产生业主委员会"⟩
theorem rule_72c390d7a7aa_26 (e : Evidence) (c : Claim) :
    review check_72c390d7a7aa_26 e c = .supported ↔ supported check_72c390d7a7aa_26 e c :=
  supported_iff check_72c390d7a7aa_26 e c
example : tests check_72c390d7a7aa_26 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《日照市饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a02412fd797f3f
原文节选
第十五条（节选）　市、县（区）人民政府根据饮用水水源水质状况、供水变化等情况，可以提出调整饮用水水源保护区及其范围的方案，
可选申请及提议
-/
def check_bf14dc861168_15 : Rule := ⟨"市、县（区）人民政府根据饮用水水源水质状况、供水变化等情况，", none, none, .request, "提出", "调整饮用水水源保护区及其范围的方案"⟩
theorem rule_bf14dc861168_15 (e : Evidence) (c : Claim) :
    review check_bf14dc861168_15 e c = .supported ↔ supported check_bf14dc861168_15 e c :=
  supported_iff check_bf14dc861168_15 e c
example : tests check_bf14dc861168_15 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
