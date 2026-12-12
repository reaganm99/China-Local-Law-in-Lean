import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第二十一条（节选）　对学生人身伤害事故的民事赔偿事项，当事人可以协商处理；
可选办理方式
-/
def check_44043b58d5e1_21 : Rule := ⟨"对学生人身伤害事故的民事赔偿事项，当事人", none, none, .method, "协商", "处理"⟩
theorem rule_44043b58d5e1_21 (e : Evidence) (c : Claim) :
    review check_44043b58d5e1_21 e c = .supported ↔ supported check_44043b58d5e1_21 e c :=
  supported_iff check_44043b58d5e1_21 e c
example : tests check_44043b58d5e1_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第十二条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_85032ca7f8cb_12 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_85032ca7f8cb_12 (e : Evidence) (c : Claim) :
    review check_85032ca7f8cb_12 e c = .supported ↔ supported check_85032ca7f8cb_12 e c :=
  supported_iff check_85032ca7f8cb_12 e c
example : tests check_85032ca7f8cb_12 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《合肥市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128406b197feb
原文节选
第十四条（节选）　法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，可以授权市人民代表大会常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_85032ca7f8cb_14 : Rule := ⟨"法规案在审议中有重大问题需要进一步研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "市人民代表大会常务委员会根据代表的意见进一步审议"⟩
theorem rule_85032ca7f8cb_14 (e : Evidence) (c : Claim) :
    review check_85032ca7f8cb_14 e c = .supported ↔ supported check_85032ca7f8cb_14 e c :=
  supported_iff check_85032ca7f8cb_14 e c
example : tests check_85032ca7f8cb_14 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《合肥市促进民营经济发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a66c1b46c0624
原文节选
第十七条（节选）　民营经济组织可以按照自愿互助、风险共担、利益共享的原则，建立互助合作基金，
可选组织及规划
-/
def check_a9054735f30c_17 : Rule := ⟨"民营经济组织", none, some "按照自愿互助、风险共担、利益共享的原则", .organization, "建立", "互助合作基金"⟩
theorem rule_a9054735f30c_17 (e : Evidence) (c : Claim) :
    review check_a9054735f30c_17 e c = .supported ↔ supported check_a9054735f30c_17 e c :=
  supported_iff check_a9054735f30c_17 e c
example : tests check_a9054735f30c_17 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第十八条（节选）　涉及利用历史建筑的城市更新项目，在不影响历史文化价值并满足结构、消防安全等要求的基础上，可以依法通过改建、扩建、增设设施等方式进行合理改造。
可选办理方式
-/
def check_efbf6f3cbffc_18 : Rule := ⟨"涉及利用历史建筑的城市更新项目，在不影响历史文化价值并满足结构、消防安全等要求的基础上，", none, some "依法", .method, "通过", "改建、扩建、增设设施等方式进行合理改造"⟩
theorem rule_efbf6f3cbffc_18 (e : Evidence) (c : Claim) :
    review check_efbf6f3cbffc_18 e c = .supported ↔ supported check_efbf6f3cbffc_18 e c :=
  supported_iff check_efbf6f3cbffc_18 e c
example : tests check_efbf6f3cbffc_18 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第三十六条（节选）　老旧住房符合产权清晰、业主自愿、规划合规、资金自筹等条件的，物业权利人可以实施自主更新、原拆原建，
可选办理方式
-/
def check_efbf6f3cbffc_36 : Rule := ⟨"老旧住房符合产权清晰、业主自愿、规划合规、资金自筹等条件的，物业权利人", none, none, .method, "实施", "自主更新、原拆原建"⟩
theorem rule_efbf6f3cbffc_36 (e : Evidence) (c : Claim) :
    review check_efbf6f3cbffc_36 e c = .supported ↔ supported check_efbf6f3cbffc_36 e c :=
  supported_iff check_efbf6f3cbffc_36 e c
example : tests check_efbf6f3cbffc_36 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《合肥市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a1e8c2deb07fa9
原文节选
第三十八条（节选）　对多产权主体、多宗地块实施成片更新的，统筹主体或者实施主体可以通过房屋收购、置换、股权合作等方式实施产权归集，
可选办理方式
-/
def check_efbf6f3cbffc_38 : Rule := ⟨"对多产权主体、多宗地块实施成片更新的，统筹主体或者实施主体", none, none, .method, "通过", "房屋收购、置换、股权合作等方式实施产权归集"⟩
theorem rule_efbf6f3cbffc_38 (e : Evidence) (c : Claim) :
    review check_efbf6f3cbffc_38 e c = .supported ↔ supported check_efbf6f3cbffc_38 e c :=
  supported_iff check_efbf6f3cbffc_38 e c
example : tests check_efbf6f3cbffc_38 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《合肥市城市集中供热管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df3701773d7cbfb15dc2
原文节选
第三十一条（节选）　暂不具备按照两部制热价计费的居民用户，可以实行按照供热面积计收费用，
可选办理方式
-/
def check_ee7cbd50941c_31 : Rule := ⟨"暂不具备按照两部制热价计费的居民用户，", none, none, .method, "实行", "按照供热面积计收费用"⟩
theorem rule_ee7cbd50941c_31 (e : Evidence) (c : Claim) :
    review check_ee7cbd50941c_31 e c = .supported ↔ supported check_ee7cbd50941c_31 e c :=
  supported_iff check_ee7cbd50941c_31 e c
example : tests check_ee7cbd50941c_31 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《合肥市志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d3c36312f1
原文节选
第十二条（节选）　符合志愿服务组织章程的社会组织，可以申请成为志愿服务组织的团体会员。
可选申请及提议
-/
def check_badc40058ed6_12 : Rule := ⟨"符合志愿服务组织章程的社会组织，", none, none, .request, "申请", "成为志愿服务组织的团体会员"⟩
theorem rule_badc40058ed6_12 (e : Evidence) (c : Claim) :
    review check_badc40058ed6_12 e c = .supported ↔ supported check_badc40058ed6_12 e c :=
  supported_iff check_badc40058ed6_12 e c
example : tests check_badc40058ed6_12 =
    [.pending, .pending, .pending, .supported, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《合肥市文物保护办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288ae68e419c
原文节选
第三十二条（节选）　鼓励文物收藏单位与社会力量合作，可以依法通过限量复制、加盟制造、委托代理等形式参与文化创意产品开发。
可选办理方式
-/
def check_c88ce677dfa7_32 : Rule := ⟨"鼓励文物收藏单位与社会力量合作，", none, some "依法", .method, "通过", "限量复制、加盟制造、委托代理等形式参与文化创意产品开发"⟩
theorem rule_c88ce677dfa7_32 (e : Evidence) (c : Claim) :
    review check_c88ce677dfa7_32 e c = .supported ↔ supported check_c88ce677dfa7_32 e c :=
  supported_iff check_c88ce677dfa7_32 e c
example : tests check_c88ce677dfa7_32 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《合肥市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a084f8273c0ffa
原文节选
第十四条（节选）　在区域宏观调控和区域排污总量控制的前提下，排污单位可以依法进行排污权指标的交易。
可选办理方式
-/
def check_9dc5c5065217_14 : Rule := ⟨"在区域宏观调控和区域排污总量控制的前提下，排污单位", none, some "依法", .method, "进行", "排污权指标的交易"⟩
theorem rule_9dc5c5065217_14 (e : Evidence) (c : Claim) :
    review check_9dc5c5065217_14 e c = .supported ↔ supported check_9dc5c5065217_14 e c :=
  supported_iff check_9dc5c5065217_14 e c
example : tests check_9dc5c5065217_14 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文节选
第三条（节选）　既往无献血反应、符合健康检查要求的多次献血者主动要求再次献血的，年龄可以延长至六十周岁。
可选决策程序
-/
def check_4563cd8632d4_3 : Rule := ⟨"既往无献血反应、符合健康检查要求的多次献血者主动要求再次献血的，年龄", none, none, .decision, "延长", "至六十周岁"⟩
theorem rule_4563cd8632d4_3 (e : Evidence) (c : Claim) :
    review check_4563cd8632d4_3 e c = .supported ↔ supported check_4563cd8632d4_3 e c :=
  supported_iff check_4563cd8632d4_3 e c
example : tests check_4563cd8632d4_3 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《合肥市献血条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6e2138c7016e24c4b362001c
原文节选
第二十一条（节选）　对于参加无偿献血的人员，有关单位可以给予适当补贴和休息时间。
可选办理方式
-/
def check_4563cd8632d4_21 : Rule := ⟨"对于参加无偿献血的人员，有关单位", none, none, .method, "给予", "适当补贴和休息时间"⟩
theorem rule_4563cd8632d4_21 (e : Evidence) (c : Claim) :
    review check_4563cd8632d4_21 e c = .supported ↔ supported check_4563cd8632d4_21 e c :=
  supported_iff check_4563cd8632d4_21 e c
example : tests check_4563cd8632d4_21 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《合肥市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283825ae779e
原文节选
第二十一条（节选）　市、县（区）人大常委会对预算执行中的有关重大问题可以决定听取专题报告，
可选决策程序
-/
def check_b0a200cd1d0b_21 : Rule := ⟨"市、县（区）人大常委会对预算执行中的有关重大问题", none, none, .decision, "决定", "听取专题报告"⟩
theorem rule_b0a200cd1d0b_21 (e : Evidence) (c : Claim) :
    review check_b0a200cd1d0b_21 e c = .supported ↔ supported check_b0a200cd1d0b_21 e c :=
  supported_iff check_b0a200cd1d0b_21 e c
example : tests check_b0a200cd1d0b_21 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
