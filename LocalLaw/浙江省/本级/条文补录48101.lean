import LocalLaw.ActionBasis
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Conditional
import LocalLaw.Criteria
import LocalLaw.Numeric
import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《浙江省婚假规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928dcc5a6d17fe
原文节选
第一条（节选）　为了完善和落实积极生育支持措施，鼓励适龄婚育，保障职工权益，根据有关法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_f7ba03a42274_1 : Rule :=
  ⟨"完善和落实积极生育支持措施", "鼓励适龄婚育", ["保障职工权益"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f7ba03a42274_1 (e : Evidence) :
    review check_f7ba03a42274_1 e = .allSupported ↔ aligned check_f7ba03a42274_1 e :=
  allSupported_iff check_f7ba03a42274_1 e
example : tests check_f7ba03a42274_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement

/- 核对范围限于文中标出的适用句或编号清单。原文按版本定位，尚未逐条人工复核。
地域按省级地区和市州的规范全称输入，省级立法不限定下属城市。地域指法条要求的联系地点。
事项由外部按完整描述核定，other 仅表示转引条款所说的其他规定是否存在。
清单依次输入第（一）项到最后一项。义务项输入是否履行，禁止项输入行为是否发生，情形项输入是否成立。
适用主体、各项例外、多个行为之间的关系及法律后果另核。条件不适用填 exempt，尚未核实填 unknown。
clear 只表示在适用项中未找到确定的未履行项、禁止行为或触发情形，且没有未知项。
-/

namespace LocalLaw.Supplement
open LocalLaw.Criteria

/- 《浙江省婚假规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928dcc5a6d17fe
原文
第二条　本省行政区域内的国家机关、团体、企业、事业单位、社会组织、有雇工的个体工商户和其他组织等用人单位的职工休婚假，适用本规定。
地域和事项 · 「本省行政区域内的国家机关、团体、企业、事业单位、社会组织、有雇工的个体工商户和其他组织等用人单位的职工休婚假，适用本规定。」
-/
def domain_f7ba03a42274_2 : Domain := ⟨"浙江省", "", "的国家机关、团体、企业、事业单位、社会组织、有雇工的个体工商户和其他组织等用人单位的职工休婚假", false⟩
def check_f7ba03a42274_2 := route domain_f7ba03a42274_2
theorem rule_f7ba03a42274_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_f7ba03a42274_2 p c fact other = .included ↔ territory domain_f7ba03a42274_2 p c ∧
    fact domain_f7ba03a42274_2.subject = .yes ∧ (domain_f7ba03a42274_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_f7ba03a42274_2 p c fact other
example : check_f7ba03a42274_2 "浙江省" "" (fun _ => .yes) .no = .included := by decide
example : check_f7ba03a42274_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_f7ba03a42274_2 "浙江省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement
/- 前件包括本条列出的完整条件、共同限定及交叉引用。后件可能包括多个程序步骤，按整段保留。
核实同一事件、具体主体、适用范围和例外，分别判断事实条件与规定的时间关系。未核实资料不得填为肯定结论。
此处只定位进入该分支的前提，不据此认定行为发生、义务已履行、处罚成立或权利获准。自动节选，待人工复核。 -/
namespace LocalLaw.Supplement
open LocalLaw.Conditional (Fact)

/- 《浙江省婚假规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928dcc5a6d17fe
原文节选
第四条（节选）　职工休婚假的，其工资、奖金和其他福利待遇由用人单位照发。
前件和对应事项之事实前提
-/
-- 0 仅核事实，1 事前，2 事中，3 事后。第一个参数核对同一事项的适用前提，第三个参数核对例外。
def check_f7ba03a42274_4 (scope : Bool) (confirmed : String → Bool) (excepted : Bool) (_stage : Nat) : Option String :=
  if scope && confirmed "职工休婚假的" && !excepted && true then some "其工资、奖金和其他福利待遇由用人单位照发" else none
theorem rule_f7ba03a42274_4 (s : Bool) (c : String → Bool) (e : Bool) (stage : Nat) :
    (check_f7ba03a42274_4 s c e stage).isSome = true ↔
    s = true ∧ c "职工休婚假的" = true ∧ e = false := by
  simp [check_f7ba03a42274_4, and_assoc, apply_ite Option.isSome]
example : check_f7ba03a42274_4 true (fun _ => true) false 0 = some "其工资、奖金和其他福利待遇由用人单位照发" := rfl
example : check_f7ba03a42274_4 true (fun _ => false) false 0 = none := rfl
example : check_f7ba03a42274_4 true (fun _ => true) true 0 = none := rfl
example : check_f7ba03a42274_4 false (fun _ => true) false 1 = none := rfl

end LocalLaw.Supplement

/- 只核对以句号或分号结束的所引分句，规范空格及换行。未逐条人工复核。
Branch 各字段依次为模式、条件、主体、第一行为、第二行为。d 表示应当，b 表示不得。
条件为空时不额外设条件。主体为空时按原文上下文核实主体。对同一事件逐项提供是否发生的证据。
前四例依次为两行为皆有、仅第一项、仅第二项、两项皆无。单项模型忽略第二行为。
后四例为行为均未知、主体不适用、主体待核和条件不满足。未单列条件时最后一例复用仅第二项的情形。
主体资格、未写入该分句的上下文、例外、行为内部细节与法律后果均由外部核实。
-/

namespace LocalLaw.Supplement
open LocalLaw.Branches

/- 《浙江省婚假规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928dcc5a6d17fe
原文节选
第五条（节选）　职工选择休婚假的，应当自登记结婚之日起一年内休婚假；
分句条件义务
-/
def check_f7ba03a42274_5 : Branch := ⟨.d, "职工选择休婚假的", "", "自登记结婚之日起一年内休婚假", ""⟩
theorem rule_f7ba03a42274_5 (e) :
    evaluate check_f7ba03a42274_5 e = .opposed ↔ Violated check_f7ba03a42274_5 e :=
  conflict_iff _ _
example : tests check_f7ba03a42274_5 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

end LocalLaw.Supplement

/- 仅核对明示的办理依据与行动记录。不从节选补写义务。
须先核实前文、主体、权限、例外、适用版本和期限，依据与行动限于同一件事。
未发现材料不等于已确认未办理。证据不足填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionBasis

/- 《浙江省婚假规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928dcc5a6d17fe
原文节选
第七条（节选）　职工与用人单位因休婚假发生争议的，依照劳动人事争议调解仲裁等有关法律、法规的规定处理。
明列依据与办理记录核对
-/
def check_f7ba03a42274_7 : Rule :=
  ⟨"职工与用人单位因休婚假发生争议的，", .record, .rule, "依照劳动人事争议调解仲裁等有关法律、法规的规定", "处理"⟩
theorem rule_f7ba03a42274_7 (e : Evidence) :
    review check_f7ba03a42274_7 e = .matched ↔ confirmed check_f7ba03a42274_7 e :=
  matched_iff check_f7ba03a42274_7 e
example : tests check_f7ba03a42274_7 =
    [.matched, .outside, .pending, .noRecord, .pending, .pending, .deviation, .pending,
     .matched, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis, .wrongBasis] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《浙江省婚假规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928dcc5a6d17fe
原文
第八条　国家机关、事业单位以及其他参照公务员法管理的用人单位，存在违反本规定第五条第一款行为的，由有权机关责令限期改正；逾期不改正的，对负有责任的领导人员和直接责任人依法给予处理。
前款规定以外的其他用人单位存在违反本规定第五条第一款行为的，由人力资源社会保障部门责令限期改正；逾期不改正或者情节严重的，处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_f7ba03a42274_8 := inBand 500000 5000000
theorem rule_f7ba03a42274_8 (fen : Nat) :
    check_f7ba03a42274_8 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_f7ba03a42274_8 499999, check_f7ba03a42274_8 500000, check_f7ba03a42274_8 5000000, check_f7ba03a42274_8 5000001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《浙江省婚假规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01928dcc5a6d17fe
原文节选
第九条（节选）　本规定自公布之日起施行。
公布日由调用者按原文所指的公布事件提供。示例日期仅用于边界测试。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_f7ba03a42274_9 (published day : Nat) := reached published day
theorem rule_f7ba03a42274_9 (published d later : Nat) (h : check_f7ba03a42274_9 published d) (le : d ≤ later) :
    check_f7ba03a42274_9 published later := reached_later h le
example : ¬ check_f7ba03a42274_9 20240229 20240228 := by
  unfold check_f7ba03a42274_9 reached
  decide
example : check_f7ba03a42274_9 20240229 20240229 ∧ check_f7ba03a42274_9 20240229 20240301 := by
  unfold check_f7ba03a42274_9 reached
  decide

end LocalLaw.Supplement
