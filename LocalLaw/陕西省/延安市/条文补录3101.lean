import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第二十五条（节选）　列入市人民代表大会会议议程的法规案，必要时，主席团常务主席可以召开各代表团团长会议，
可选议事与提交程序
-/
def check_eda75d09a9c1_25 : Rule := ⟨"列入市人民代表大会会议议程的法规案，必要时，主席团常务主席", some "必要时", none, .convene, "召开", "各代表团团长会议"⟩
theorem rule_eda75d09a9c1_25 (e : Evidence) (c : Claim) :
    review check_eda75d09a9c1_25 e c = .supported ↔ supported check_eda75d09a9c1_25 e c :=
  supported_iff check_eda75d09a9c1_25 e c
example : tests check_eda75d09a9c1_25 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第二十七条（节选）　法规案在审议中有重大问题需要进一步调查研究的，经主席团提出，由大会全体会议决定，可以授权常务委员会根据代表的意见进一步审议，
可选委托、授权及邀请
-/
def check_eda75d09a9c1_27 : Rule := ⟨"法规案在审议中有重大问题需要进一步调查研究的，经主席团提出，由大会全体会议决定，", none, none, .entrust, "授权", "常务委员会根据代表的意见进一步审议"⟩
theorem rule_eda75d09a9c1_27 (e : Evidence) (c : Claim) :
    review check_eda75d09a9c1_27 e c = .supported ↔ supported check_eda75d09a9c1_27 e c :=
  supported_iff check_eda75d09a9c1_27 e c
example : tests check_eda75d09a9c1_27 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第三十一条（节选）　常务委员会审议法规案时，根据需要，可以召开联组会议或者全体会议，
可选议事与提交程序
-/
def check_eda75d09a9c1_31 : Rule := ⟨"常务委员会审议法规案时，根据需要，", some "根据需要", none, .convene, "召开", "联组会议或者全体会议"⟩
theorem rule_eda75d09a9c1_31 (e : Evidence) (c : Claim) :
    review check_eda75d09a9c1_31 e c = .supported ↔ supported check_eda75d09a9c1_31 e c :=
  supported_iff check_eda75d09a9c1_31 e c
example : tests check_eda75d09a9c1_31 =
    [.supported, .pending, .pending, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第三十四条（节选）　有关的工作委员会对列入常务委员会会议议程的法规案可以进行审查，
可选办理方式
-/
def check_eda75d09a9c1_34 : Rule := ⟨"有关的工作委员会对列入常务委员会会议议程的法规案", none, none, .method, "进行", "审查"⟩
theorem rule_eda75d09a9c1_34 (e : Evidence) (c : Claim) :
    review check_eda75d09a9c1_34 e c = .supported ↔ supported check_eda75d09a9c1_34 e c :=
  supported_iff check_eda75d09a9c1_34 e c
example : tests check_eda75d09a9c1_34 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《延安市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019348b2f7c77c10
原文节选
第四十四条（节选）　对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，可以合并表决，
可选办理方式
-/
def check_eda75d09a9c1_44 : Rule := ⟨"对多部法规中涉及同类事项的个别条款进行修改，一并提出法规案的，经常务委员会主任会议决定，", some "经常务委员会主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_eda75d09a9c1_44 (e : Evidence) (c : Claim) :
    review check_eda75d09a9c1_44 e c = .supported ↔ supported check_eda75d09a9c1_44 e c :=
  supported_iff check_eda75d09a9c1_44 e c
example : tests check_eda75d09a9c1_44 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《延安市城市市容市貌管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019fd67114ea38de
原文节选
第二十一条（节选）　为方便城市居民生活，市、县（市、区）人民政府可以确定特定路段、场地、时间准许设置临时便民摊点。
可选决策程序
-/
def check_acb4bdf41d93_21 : Rule := ⟨"为方便城市居民生活，市、县（市、区）人民政府", none, none, .decision, "确定", "特定路段、场地、时间准许设置临时便民摊点"⟩
theorem rule_acb4bdf41d93_21 (e : Evidence) (c : Claim) :
    review check_acb4bdf41d93_21 e c = .supported ↔ supported check_acb4bdf41d93_21 e c :=
  supported_iff check_acb4bdf41d93_21 e c
example : tests check_acb4bdf41d93_21 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《延安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ac6708b509c
原文节选
第二十条（节选）　如遇低温等情况，市、县（市、区）人民政府可以决定提前供热或者延期停热，
可选决策程序
-/
def check_670cafe70ca9_20 : Rule := ⟨"如遇低温等情况，市、县（市、区）人民政府", none, none, .decision, "决定", "提前供热或者延期停热"⟩
theorem rule_670cafe70ca9_20 (e : Evidence) (c : Claim) :
    review check_670cafe70ca9_20 e c = .supported ↔ supported check_670cafe70ca9_20 e c :=
  supported_iff check_670cafe70ca9_20 e c
example : tests check_670cafe70ca9_20 =
    [.pending, .supported, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《延安市魏长城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a1613b6fc72161
原文节选
第十条（节选）　对地处偏远、没有利用单位的魏长城段落，所在地的县人民政府或者其文物主管部门可以聘请长城保护员对魏长城进行巡查、看护，
可选委托、授权及邀请
-/
def check_e7cd2e14b1ae_10 : Rule := ⟨"对地处偏远、没有利用单位的魏长城段落，所在地的县人民政府或者其文物主管部门", none, none, .entrust, "聘请", "长城保护员对魏长城进行巡查、看护"⟩
theorem rule_e7cd2e14b1ae_10 (e : Evidence) (c : Claim) :
    review check_e7cd2e14b1ae_10 e c = .supported ↔ supported check_e7cd2e14b1ae_10 e c :=
  supported_iff check_e7cd2e14b1ae_10 e c
example : tests check_e7cd2e14b1ae_10 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
