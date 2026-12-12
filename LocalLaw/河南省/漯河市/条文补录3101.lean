import LocalLaw.Discretion

/- 只核对“可以”所引选项。另列前文中能明确识别的必要性、同意、决定等条件，以及动作前的限定。
未另列不表示没有条件，主体、前置程序、其他分句和例外须结合全文核实。事项中的选择关系整体核对。
notStated 表示仅凭所引语句不推出必须行使或结果必然实现。所询选项与原文不同也不推导出禁止。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Discretion

/- 《漯河市中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4df37017718912de73417
原文节选
第八条（节选）　规模较大的住宅区，可以按照国家标准适当集中规划建设中小学校、幼儿园；
可选组织及规划
-/
def check_582952536ed1_8 : Rule := ⟨"规模较大的住宅区，", none, some "按照国家标准适当集中规划", .organization, "建设", "中小学校、幼儿园"⟩
theorem rule_582952536ed1_8 (e : Evidence) (c : Claim) :
    review check_582952536ed1_8 e c = .supported ↔ supported check_582952536ed1_8 e c :=
  supported_iff check_582952536ed1_8 e c
example : tests check_582952536ed1_8 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .formMismatch, .pending,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《漯河市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a08e27458a4c95
原文节选
第二十三条（节选）　餐厨垃圾的收集、运输和处理可以实行特许经营。
可选办理方式
-/
def check_7c1199979800_23 : Rule := ⟨"餐厨垃圾的收集、运输和处理", none, none, .method, "实行", "特许经营"⟩
theorem rule_7c1199979800_23 (e : Evidence) (c : Claim) :
    review check_7c1199979800_23 e c = .supported ↔ supported check_7c1199979800_23 e c :=
  supported_iff check_7c1199979800_23 e c
example : tests check_7c1199979800_23 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第十五条（节选）　业主大会可以设立业主监事会或者独立监事，
可选组织及规划
-/
def check_4a578a5cf8b0_15 : Rule := ⟨"业主大会", none, none, .organization, "设立", "业主监事会或者独立监事"⟩
theorem rule_4a578a5cf8b0_15 (e : Evidence) (c : Claim) :
    review check_4a578a5cf8b0_15 e c = .supported ↔ supported check_4a578a5cf8b0_15 e c :=
  supported_iff check_4a578a5cf8b0_15 e c
example : tests check_4a578a5cf8b0_15 =
    [.pending, .pending, .pending, .pending, .supported, .pending, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

/- 《漯河市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184ec44af311b11
原文节选
第三十条（节选）　业主缴纳以及经营所得收入补贴后，物业服务费仍然不足的，市、县、区人民政府可以给予补助。
可选办理方式
-/
def check_4a578a5cf8b0_30 : Rule := ⟨"业主缴纳以及经营所得收入补贴后，物业服务费仍然不足的，市、县、区人民政府", none, none, .method, "给予", "补助"⟩
theorem rule_4a578a5cf8b0_30 (e : Evidence) (c : Claim) :
    review check_4a578a5cf8b0_30 e c = .supported ↔ supported check_4a578a5cf8b0_30 e c :=
  supported_iff check_4a578a5cf8b0_30 e c
example : tests check_4a578a5cf8b0_30 =
    [.pending, .pending, .pending, .pending, .pending, .supported, .supported, .supported, .supported, .supported,
     .differentAction, .outside, .pending, .notStated, .notStated] := by rfl

end LocalLaw.Supplement
