import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第十一条（节选）　对于专业性较强的法规草案，可以委托有关专家、教学科研单位、社会组织起草。
可选委托、授权及邀请
-/
def check_3315e9bdf69c_11 : Rule := ⟨"对于专业性较强的法规草案，", none, none, .entrust, "委托", "有关专家、教学科研单位、社会组织起草"⟩
theorem rule_3315e9bdf69c_11 (e : Evidence) (c : Claim) :
    review check_3315e9bdf69c_11 e c = .supported ↔ supported check_3315e9bdf69c_11 e c :=
  supported_iff check_3315e9bdf69c_11 e c
example : tests check_3315e9bdf69c_11 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四平市人民代表大会常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e241e62131
原文节选
第十三条（节选）　起草法规草案，根据需要可以邀请政协委员，
可选委托、授权及邀请
-/
def check_3315e9bdf69c_13 : Rule := ⟨"起草法规草案，根据需要", some "根据需要", none, .entrust, "邀请", "政协委员"⟩
theorem rule_3315e9bdf69c_13 (e : Evidence) (c : Claim) :
    review check_3315e9bdf69c_13 e c = .supported ↔ supported check_3315e9bdf69c_13 e c :=
  supported_iff check_3315e9bdf69c_13 e c
example : tests check_3315e9bdf69c_13 =
    [.pending, .pending, .supported, .pending, .pending, .pending, .conditionMissing, .pending, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四平市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101727936ba7d7792
原文节选
第六条（节选）　业主大会、业主委员会可以制订养犬公约，
可选组织及规划
-/
def check_039b165116c3_6 : Rule := ⟨"业主大会、业主委员会", none, none, .organization, "制订", "养犬公约"⟩
theorem rule_039b165116c3_6 (e : Evidence) (c : Claim) :
    review check_039b165116c3_6 e c = .supported ↔ supported check_039b165116c3_6 e c :=
  supported_iff check_039b165116c3_6 e c
example : tests check_039b165116c3_6 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《四平市市区挖掘管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add201773960a97a43da
原文节选
第九条（节选）　住房和城乡建设部门对其负有养护、维修责任的城市道路可以依法进行挖掘施工。
可选办理方式
-/
def check_8fee130c769f_9 : Rule := ⟨"住房和城乡建设部门对其负有养护、维修责任的城市道路", none, some "依法", .method, "进行", "挖掘施工"⟩
theorem rule_8fee130c769f_9 (e : Evidence) (c : Claim) :
    review check_8fee130c769f_9 e c = .supported ↔ supported check_8fee130c769f_9 e c :=
  supported_iff check_8fee130c769f_9 e c
example : tests check_8fee130c769f_9 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
