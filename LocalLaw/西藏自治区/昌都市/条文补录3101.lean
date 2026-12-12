import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第十八条（节选）　根据工作需要，列入常务委员会年度立法计划的法规项目可以成立立法工作专班。
可选组织及规划
-/
def check_b1817d99a17d_18 : Rule := ⟨"根据工作需要，列入常务委员会年度立法计划的法规项目", some "根据工作需要", none, .organization, "成立", "立法工作专班"⟩
theorem rule_b1817d99a17d_18 (e : Evidence) (c : Claim) :
    review check_b1817d99a17d_18 e c = .supported ↔ supported check_b1817d99a17d_18 e c :=
  supported_iff check_b1817d99a17d_18 e c
example : tests check_b1817d99a17d_18 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第四十六条（节选）　对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，可以合并表决，
可选办理方式
-/
def check_b1817d99a17d_46 : Rule := ⟨"对多件地方性法规中涉及同类事项的个别条款进行修改，一并提出地方性法规案的，经主任会议决定，", some "经主任会议决定", none, .method, "合并", "表决"⟩
theorem rule_b1817d99a17d_46 (e : Evidence) (c : Claim) :
    review check_b1817d99a17d_46 e c = .supported ↔ supported check_b1817d99a17d_46 e c :=
  supported_iff check_b1817d99a17d_46 e c
example : tests check_b1817d99a17d_46 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《昌都市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01977d01baa852e1
原文节选
第六十二条（节选）　编制立法规划和年度立法计划，起草、修改法律关系复杂、存在重大意见分歧或者涉及利益关系重大调整的地方性法规草案，可以开展立法协商，
可选组织及规划
-/
def check_b1817d99a17d_62 : Rule := ⟨"编制立法规划和年度立法计划，起草、修改法律关系复杂、存在重大意见分歧或者涉及利益关系重大调整的地方性法规草案，", none, none, .organization, "开展", "立法协商"⟩
theorem rule_b1817d99a17d_62 (e : Evidence) (c : Claim) :
    review check_b1817d99a17d_62 e c = .supported ↔ supported check_b1817d99a17d_62 e c :=
  supported_iff check_b1817d99a17d_62 e c
example : tests check_b1817d99a17d_62 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
