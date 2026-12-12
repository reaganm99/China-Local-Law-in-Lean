import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《安康市12345政务服务便民热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b215593a7647a
原文节选
第二十七条（节选）　经重点督办未解决的事项，12345热线管理机构可以组织服务对象、承办单位等协商处理；
可选组织及规划
-/
def check_59eb8441898c_27 : Rule := ⟨"经重点督办未解决的事项，12345热线管理机构", none, none, .organization, "组织", "服务对象、承办单位等协商处理"⟩
theorem rule_59eb8441898c_27 (e : Evidence) (c : Claim) :
    review check_59eb8441898c_27 e c = .supported ↔ supported check_59eb8441898c_27 e c :=
  supported_iff check_59eb8441898c_27 e c
example : tests check_59eb8441898c_27 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安康市化龙山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feae62c87003f
原文节选
第三十条（节选）　化龙山保护区的基础设施建设、资源管护、森林防火、抢险救灾、旅游服务等需要劳动用工的，在同等条件下可以优先聘用化龙山保护区内集体林地管护者和周边村（居）民。
可选委托、授权及邀请
-/
def check_bc198767c740_30 : Rule := ⟨"化龙山保护区的基础设施建设、资源管护、森林防火、抢险救灾、旅游服务等需要劳动用工的，在同等条件下", none, some "优先", .entrust, "聘用", "化龙山保护区内集体林地管护者和周边村（居）民"⟩
theorem rule_bc198767c740_30 (e : Evidence) (c : Claim) :
    review check_bc198767c740_30 e c = .supported ↔ supported check_bc198767c740_30 e c :=
  supported_iff check_bc198767c740_30 e c
example : tests check_bc198767c740_30 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第十八条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_3ecba978946f_18 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_3ecba978946f_18 (e : Evidence) (c : Claim) :
    review check_3ecba978946f_18 e c = .supported ↔ supported check_3ecba978946f_18 e c :=
  supported_iff check_3ecba978946f_18 e c
example : tests check_3ecba978946f_18 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第二十条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_3ecba978946f_20 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_3ecba978946f_20 (e : Evidence) (c : Claim) :
    review check_3ecba978946f_20 e c = .supported ↔ supported check_3ecba978946f_20 e c :=
  supported_iff check_3ecba978946f_20 e c
example : tests check_3ecba978946f_20 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第二十五条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_3ecba978946f_25 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_3ecba978946f_25 (e : Evidence) (c : Claim) :
    review check_3ecba978946f_25 e c = .supported ↔ supported check_3ecba978946f_25 e c :=
  supported_iff check_3ecba978946f_25 e c
example : tests check_3ecba978946f_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第三十九条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_3ecba978946f_39 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_3ecba978946f_39 (e : Evidence) (c : Claim) :
    review check_3ecba978946f_39 e c = .supported ↔ supported check_3ecba978946f_39 e c :=
  supported_iff check_3ecba978946f_39 e c
example : tests check_3ecba978946f_39 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安康市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d70e018f844cb9595b7b
原文节选
第四十一条（节选）　列入省人民代表大会常务委员会会议议程报请批准的法规，在批准决定草案交付表决前，市人民代表大会常务委员会可以依法要求撤回。
可选申请及提议
-/
def check_3ecba978946f_41 : Rule := ⟨"列入省人民代表大会常务委员会会议议程报请批准的法规，在批准决定草案交付表决前，市人民代表大会常务委员会", none, some "依法", .request, "要求", "撤回"⟩
theorem rule_3ecba978946f_41 (e : Evidence) (c : Claim) :
    review check_3ecba978946f_41 e c = .supported ↔ supported check_3ecba978946f_41 e c :=
  supported_iff check_3ecba978946f_41 e c
example : tests check_3ecba978946f_41 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安康市汉调二黄艺术保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e50ec274362b6
原文节选
第十三条（节选）　市、县（市、区）人民政府在尊重当地居民意愿的前提下，可以依法设立以汉调二黄艺术保护传承为核心，
可选组织及规划
-/
def check_5b9ac36e4944_13 : Rule := ⟨"市、县（市、区）人民政府在尊重当地居民意愿的前提下，", none, some "依法", .organization, "设立", "以汉调二黄艺术保护传承为核心"⟩
theorem rule_5b9ac36e4944_13 (e : Evidence) (c : Claim) :
    review check_5b9ac36e4944_13 e c = .supported ↔ supported check_5b9ac36e4944_13 e c :=
  supported_iff check_5b9ac36e4944_13 e c
example : tests check_5b9ac36e4944_13 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安康市物业服务与管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018828f0d8f37825
原文节选
第五十一条（节选）　业主可以根据本条例第三十条的规定，决定采用招标或者协议的方式选聘物业服务人。
可选决策程序
-/
def check_653562bb8a03_51 : Rule := ⟨"业主", none, some "根据本条例第三十条的规定", .decision, "决定", "采用招标或者协议的方式选聘物业服务人"⟩
theorem rule_653562bb8a03_51 (e : Evidence) (c : Claim) :
    review check_653562bb8a03_51 e c = .supported ↔ supported check_653562bb8a03_51 e c :=
  supported_iff check_653562bb8a03_51 e c
example : tests check_653562bb8a03_51 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文节选
第十二条（节选）　人大街道工委可以组织街道居民议事会依法对涉及街道的民生实事项目进行票选推荐。
可选组织及规划
-/
def check_f027bfb22b4c_12 : Rule := ⟨"人大街道工委", none, none, .organization, "组织", "街道居民议事会依法对涉及街道的民生实事项目进行票选推荐"⟩
theorem rule_f027bfb22b4c_12 (e : Evidence) (c : Claim) :
    review check_f027bfb22b4c_12 e c = .supported ↔ supported check_f027bfb22b4c_12 e c :=
  supported_iff check_f027bfb22b4c_12 e c
example : tests check_f027bfb22b4c_12 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文节选
第十七条（节选）　人大街道工委可以组织街道居民议事会成员，
可选组织及规划
-/
def check_f027bfb22b4c_17 : Rule := ⟨"人大街道工委", none, none, .organization, "组织", "街道居民议事会成员"⟩
theorem rule_f027bfb22b4c_17 (e : Evidence) (c : Claim) :
    review check_f027bfb22b4c_17 e c = .supported ↔ supported check_f027bfb22b4c_17 e c :=
  supported_iff check_f027bfb22b4c_17 e c
example : tests check_f027bfb22b4c_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《安康市街道居民议事工作规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db90a54aa7b36
原文节选
第十八条（节选）　人大街道工委可以根据实际工作需要，组织有关方面的街道居民议事会成员围绕特定议题开展专项议事活动。
可选组织及规划
-/
def check_f027bfb22b4c_18 : Rule := ⟨"人大街道工委", none, some "根据实际工作需要", .organization, "组织", "有关方面的街道居民议事会成员围绕特定议题开展专项议事活动"⟩
theorem rule_f027bfb22b4c_18 (e : Evidence) (c : Claim) :
    review check_f027bfb22b4c_18 e c = .supported ↔ supported check_f027bfb22b4c_18 e c :=
  supported_iff check_f027bfb22b4c_18 e c
example : tests check_f027bfb22b4c_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
