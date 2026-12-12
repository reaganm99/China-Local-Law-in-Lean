import LocalLaw.Conditional

/- 按一个条号中的一整句建模，省略其余句，规范空格及换行。版本与条号见每段原文。
duty 和 ban 三项依次为条件、句内另列的主体、行为。主体为空时须根据语境确定。
both 三项依次为主体、首项义务、并列义务。两项都履行才记为符合。
输入须针对同一事件，先核对主体、语境、时间、例外和其他适用前提。标签内部的事实由外部核实。
probes 的六组输入（适用前提、行为一、行为二）依次是
（是，是，是）（是，否，待核）（是，是，否）（是，待核，是）（否，否，否）（待核，是，是）。
结果只反映与所选规范的关系，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conditional

/- 《西安市限制养犬条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101944f1cf44d3a58
原文节选
第四十三条（节选）　从事犬类养殖、诊疗等经营活动的，应当分别取得农业行政主管部门颁发的防疫条件合格证、动物诊疗许可证。
条件义务
-/
def check_763c0c26e42b_43 : Clause := .duty "从事犬类养殖、诊疗等经营活动的" "" "分别取得农业行政主管部门颁发的防疫条件合格证、动物诊疗许可证"
theorem rule_763c0c26e42b_43 (f : Key → Fact) :
    evaluate check_763c0c26e42b_43 f = .opposed ↔ Opposed check_763c0c26e42b_43 f :=
  opposed_iff _ _
example : probes check_763c0c26e42b_43 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第十条（节选）　确需变更的，应当按照规划编制程序报请批准。
条件义务
-/
def check_e4c0864c3966_10 : Clause := .duty "确需变更的" "" "按照规划编制程序报请批准"
theorem rule_e4c0864c3966_10 (f : Key → Fact) :
    evaluate check_e4c0864c3966_10 f = .opposed ↔ Opposed check_e4c0864c3966_10 f :=
  opposed_iff _ _
example : probes check_e4c0864c3966_10 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第四十条（节选）　供热企业无法保障安全稳定供热的，应当于当年集中供热开始之日的三个月前向集中供热行政主管部门或者开发区管理委员会报告。
条件义务
-/
def check_e4c0864c3966_40 : Clause := .duty "供热企业无法保障安全稳定供热的" "" "于当年集中供热开始之日的三个月前向集中供热行政主管部门或者开发区管理委员会报告"
theorem rule_e4c0864c3966_40 (f : Key → Fact) :
    evaluate check_e4c0864c3966_40 f = .opposed ↔ Opposed check_e4c0864c3966_40 f :=
  opposed_iff _ _
example : probes check_e4c0864c3966_40 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市集中供热条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017868778e2319b8
原文节选
第四十九条（节选）　用户未按规定交纳热费的，供热企业应当书面催告。
条件义务
-/
def check_e4c0864c3966_49 : Clause := .duty "用户未按规定交纳热费的" "供热企业" "书面催告"
theorem rule_e4c0864c3966_49 (f : Key → Fact) :
    evaluate check_e4c0864c3966_49 f = .opposed ↔ Opposed check_e4c0864c3966_49 f :=
  opposed_iff _ _
example : probes check_e4c0864c3966_49 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

/- 《西安市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f79b95a3e53c9
原文节选
第二十条（节选）　市政府财政、审计部门应当依法对市级各部门预算执行情况进行财政监督和审计监督，并加强对区、县政府在预算执行的监督。
并列义务
-/
def check_e4794d8d1fb3_20 : Clause := .both "市政府财政、审计部门" "依法对市级各部门预算执行情况进行财政监督和审计监督" "加强对区、县政府在预算执行的监督"
theorem rule_e4794d8d1fb3_20 (f : Key → Fact) :
    evaluate check_e4794d8d1fb3_20 f = .opposed ↔ Opposed check_e4794d8d1fb3_20 f :=
  opposed_iff _ _
example : probes check_e4794d8d1fb3_20 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

/- 《西安市预防和制止家庭暴力条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eba1772b49
原文节选
第十七条（节选）　人民法院对家庭暴力受害人在诉讼中遇到因客观原因不能自行收集证据等困难的，应当依法给予指导。
条件义务
-/
def check_0e210d04a60f_17 : Clause := .duty "人民法院对家庭暴力受害人在诉讼中遇到因客观原因不能自行收集证据等困难的" "" "依法给予指导"
theorem rule_0e210d04a60f_17 (f : Key → Fact) :
    evaluate check_0e210d04a60f_17 f = .opposed ↔ Opposed check_0e210d04a60f_17 f :=
  opposed_iff _ _
example : probes check_0e210d04a60f_17 =
    (.aligned, .opposed, .aligned, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement
