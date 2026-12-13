import LocalLaw.BanRecords
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Conditional
import LocalLaw.ConditionalRoutes
import LocalLaw.ConsequenceChecks
import LocalLaw.Criteria
import LocalLaw.Designations
import LocalLaw.Directions
import LocalLaw.EventClauses
import LocalLaw.JointTasks
import LocalLaw.Linked
import LocalLaw.Mandates
import LocalLaw.Measures
import LocalLaw.Numeric
import LocalLaw.PairedNorms
import LocalLaw.Permissions
import LocalLaw.Procedure
import LocalLaw.Qualifiers
import LocalLaw.Reach
import LocalLaw.RecordSets
import LocalLaw.Referrals
import LocalLaw.Restrictions
import LocalLaw.ScopedActs
import LocalLaw.Standards
import LocalLaw.StatedAims
import Std

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第一条（节选）　为了加强电动自行车管理，引导文明出行，预防和减少交通事故、火灾事故，保障人民生命财产安全，根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国道路交通安全法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_434727e10285_1 : Rule :=
  ⟨"加强电动自行车管理", "引导文明出行", ["预防和减少交通事故、火灾事故", "保障人民生命财产安全"], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国产品质量法》《中华人民共和国道路交通安全法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_434727e10285_1 (e : Evidence) :
    review check_434727e10285_1 e = .allSupported ↔ aligned check_434727e10285_1 e :=
  allSupported_iff check_434727e10285_1 e
example : tests check_434727e10285_1 =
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

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文
第二条　本省行政区域内电动自行车的生产、销售、维修、登记、通行及相关管理活动，适用本条例。
地域和事项 · 「本省行政区域内电动自行车的生产、销售、维修、登记、通行及相关管理活动，适用本条例。」
-/
def domain_434727e10285_2 : Domain := ⟨"江苏省", "", "电动自行车的生产、销售、维修、登记、通行及相关管理活动", false⟩
def check_434727e10285_2 := route domain_434727e10285_2
theorem rule_434727e10285_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_434727e10285_2 p c fact other = .included ↔ territory domain_434727e10285_2 p c ∧
    fact domain_434727e10285_2.subject = .yes ∧ (domain_434727e10285_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_434727e10285_2 p c fact other
example : check_434727e10285_2 "江苏省" "" (fun _ => .yes) .no = .included := by decide
example : check_434727e10285_2 "" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_434727e10285_2 "江苏省" "" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第三条（节选）　电动自行车管理应当遵循保障安全、方便群众、源头管理、协同共治的原则。
并列原则核对
-/
def check_434727e10285_3 : Rule := ⟨.principles, "电动自行车管理", "遵循", "保障安全", ["方便群众", "源头管理", "协同共治"]⟩
theorem rule_434727e10285_3 (e : Evidence) :
    review check_434727e10285_3 e = .unmet ↔ gap check_434727e10285_3 e :=
  gap_iff check_434727e10285_3 e
example : tests check_434727e10285_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第四条（节选）　县级以上地方人民政府应当加强对本行政区域内电动自行车管理工作的领导，建立工作协调机制，保障工作所需经费，督促有关部门依法履行监管职责。
县级以上职责
-/
def check_434727e10285_4 : Rule := ⟨.countyUp, "县级以上地方人民政府", "加强对本行政区域内电动自行车管理工作的领导，建立工作协调机制，保障工作所需经费，督促有关部门依法履行监管职责", false⟩
theorem rule_434727e10285_4 (xs : List Entry) :
    review check_434727e10285_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_434727e10285_4 x :=
  witness _ _
example : tests check_434727e10285_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第五条（节选）　市场监督管理部门负责电动自行车及其充电器、蓄电池、电动机等零部件生产、销售和维修的监督管理。
直接负责事项
-/
def check_434727e10285_5 : Rule := ⟨.direct, "市场监督管理部门", "电动自行车及其充电器、蓄电池、电动机等零部件生产、销售和维修的监督管理"⟩
theorem rule_434727e10285_5 (x : Record) :
    assess check_434727e10285_5 x = .missing ↔
      x.inScope check_434727e10285_5.office check_434727e10285_5.matter = .yes ∧
      allocation check_434727e10285_5 x = .yes ∧ x.performed check_434727e10285_5.office check_434727e10285_5.matter = .no :=
  missing_iff _ _
example : tests check_434727e10285_5 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第六条（节选）　电动自行车相关行业协会应当加强行业自律管理，引导、协调、监督会员单位依法从事生产、销售、维修、回收等经营活动，促进电动自行车行业健康有序发展。
并列三项任务
-/
def check_434727e10285_6 : Rule := ⟨"电动自行车相关行业协会", "加强行业自律管理", "引导、协调、监督会员单位依法从事生产、销售、维修、回收等经营活动", ["促进电动自行车行业健康有序发展"]⟩
theorem rule_434727e10285_6 (x : Record) :
    review check_434727e10285_6 x = .missing ↔ gap check_434727e10285_6 x :=
  missing_iff check_434727e10285_6 x
example : tests check_434727e10285_6 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第七条（节选）　学校应当将电动自行车的交通安全和消防安全教育纳入法治宣传教育内容。
纳入或列入事项
-/
def check_434727e10285_7 : Rule := ⟨.includeIn "法治宣传教育内容", "学校", "电动自行车的交通安全和消防安全教育"⟩
theorem rule_434727e10285_7 (e : Evidence) :
    review check_434727e10285_7 e = .missing ↔ gap check_434727e10285_7 e :=
  gap_iff check_434727e10285_7 e
example : tests check_434727e10285_7 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第八条（节选）　有关部门应当向社会公布接受投诉举报的方式，
社会公开
-/
def check_434727e10285_8 : Rule := ⟨.publicNotice, "有关部门", "向社会", "公布接受投诉举报的方式"⟩
theorem rule_434727e10285_8 (e : Evidence) :
    review check_434727e10285_8 e = .complete ↔ fulfilled check_434727e10285_8 e :=
  complete_iff check_434727e10285_8 e
example : tests check_434727e10285_8 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第十条（节选）　省市场监督管理部门应当向社会公开电动自行车获得强制性产品认证相关信息的查询途径。
社会公开
-/
def check_434727e10285_10 : Rule := ⟨.publicNotice, "省市场监督管理部门", "向社会", "公开电动自行车获得强制性产品认证相关信息的查询途径"⟩
theorem rule_434727e10285_10 (e : Evidence) :
    review check_434727e10285_10 e = .complete ↔ fulfilled check_434727e10285_10 e :=
  complete_iff check_434727e10285_10 e
example : tests check_434727e10285_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第九条（节选）　生产用于国内销售的电动自行车和进口的电动自行车的设计最高时速、整车质量、外形尺寸、防火阻燃性能等应当符合强制性国家标准。
标准规范核对
-/
def check_434727e10285_9 : Rule := ⟨.technical, "生产用于国内销售的电动自行车和进口的电动自行车的设计最高时速、整车质量、外形尺寸、防火阻燃性能等", "符合", "强制性国家标准", []⟩
theorem rule_434727e10285_9 (e : Evidence) :
    review check_434727e10285_9 e = .unmet ↔ gap check_434727e10285_9 e :=
  gap_iff check_434727e10285_9 e
example : tests check_434727e10285_9 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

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

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第十一条（节选）　通过电子商务平台进行销售的，应当在披露的商品信息中包含相关信息。
分句条件义务
-/
def check_434727e10285_11 : Branch := ⟨.d, "通过电子商务平台进行销售的", "", "在披露的商品信息中包含相关信息", ""⟩
theorem rule_434727e10285_11 (e) :
    evaluate check_434727e10285_11 e = .opposed ↔ Violated check_434727e10285_11 e :=
  conflict_iff _ _
example : tests check_434727e10285_11 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第十六条（节选）　对申请材料不齐全或者不符合法定形式的，应当一次性告知需要补正的全部内容。
分句条件义务
-/
def check_434727e10285_16 : Branch := ⟨.d, "对申请材料不齐全或者不符合法定形式的", "", "一次性告知需要补正的全部内容", ""⟩
theorem rule_434727e10285_16 (e) :
    evaluate check_434727e10285_16 e = .opposed ↔ Violated check_434727e10285_16 e :=
  conflict_iff _ _
example : tests check_434727e10285_16 =
    (.aligned, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .outside) := by rfl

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

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文
第十二条　任何单位和个人不得实施下列行为：
（一）拼装电动自行车；
（二）改装电动自行车的电动机和蓄电池等动力装置，或者更换不符合强制性国家标准的电动机和蓄电池；
（三）改装电动自行车的速度装置，使最高时速超过强制性国家标准；
（四）在电动自行车上加装车篷、车厢等改变外形结构影响行驶安全的装置。
分项禁止 · 「任何单位和个人不得实施下列行为：」
-/
def check_434727e10285_12 := review .prohibition 4
theorem rule_434727e10285_12 (xs : List Item) :
    check_434727e10285_12 xs = .prohibited ↔ xs.length = 4 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 4 xs
example : check_434727e10285_12 (.yes :: List.replicate 3 .unknown) = .prohibited := by decide
example : check_434727e10285_12 (List.replicate 4 .no) = .clear := by decide
example : check_434727e10285_12 (List.replicate 4 .unknown) = .pending := by decide
example : check_434727e10285_12 (List.replicate 3 .yes) = .wrongCount := by decide

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第十三条（节选）　鼓励电动自行车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动自行车和不符合电动自行车强制性国家标准的电动两轮车。
鼓励事项
-/
def check_434727e10285_13 : Rule := ⟨.encourage, "", none, "电动自行车生产者、销售者、维修者采取以旧换新、折价回购等方式回收废旧电动自行车和不符合电动自行车强制性国家标准的电动两轮车"⟩
theorem rule_434727e10285_13 (e : Evidence) (c : Claim) :
    review check_434727e10285_13 e c = .matchesText ↔ applies check_434727e10285_13 e c :=
  matches_iff check_434727e10285_13 e c
example : tests check_434727e10285_13 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第三十三条（节选）　鼓励电动自行车所有人投保第三者责任险、驾乘人员人身意外伤害险等险种。
鼓励事项
-/
def check_434727e10285_33 : Rule := ⟨.encourage, "", none, "电动自行车所有人投保第三者责任险、驾乘人员人身意外伤害险等险种"⟩
theorem rule_434727e10285_33 (e : Evidence) (c : Claim) :
    review check_434727e10285_33 e c = .matchesText ↔ applies check_434727e10285_33 e c :=
  matches_iff check_434727e10285_33 e c
example : tests check_434727e10285_33 .encouraged =
    [.matchesText, .notStated, .notStated, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第十四条（节选）　电动自行车废旧蓄电池按照固体废物依法管理，不得随意丢弃。
直接禁止行为
-/
def check_434727e10285_14 : Rule := ⟨.direct, "电动自行车废旧蓄电池按照固体废物依法管理，", "", "随意丢弃"⟩
theorem rule_434727e10285_14 (e : Evidence) :
    review check_434727e10285_14 e = .conflict ↔ conflictFacts check_434727e10285_14 e :=
  conflict_iff check_434727e10285_14 e
example : tests check_434727e10285_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文
第十五条　电动自行车上道路行驶，应当依法经所有人居住地设区的市、县（市）公安机关交通管理部门注册登记，取得电动自行车号牌。电动自行车自购车之日起三十日内，注册登记前，可以凭有效购车发票临时上道路行驶。
设区的市、县（市）公安机关交通管理部门应当加强对在本行政区域内使用的外地号牌电动自行车的管理。
日数余量 · 「自行车自购车之日起三十日内」
-/
def check_434727e10285_15 := remaining .day 30
theorem rule_434727e10285_15 (used : Nat) :
    (∃ r : Int, check_434727e10285_15 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_434727e10285_15 .day 29, check_434727e10285_15 .day 30, check_434727e10285_15 .day 31, check_434727e10285_15 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文
第十七条　已注册登记的电动自行车所有人姓名、名称或者联系方式等登记内容发生变更的，应当及时向公安机关交通管理部门申请变更登记。
已注册登记的电动自行车所有权发生转移的，转移后的所有人应当自车辆交付之日起三十日内向公安机关交通管理部门申请办理转移登记。
已注册登记的电动自行车达到使用年限或者因遗失、灭失等原因不再上道路行驶的，所有人应当向登记地公安机关交通管理部门申请办理注销登记。
日数余量 · 「自车辆交付之日起三十日内」
-/
def check_434727e10285_17 := remaining .day 30
theorem rule_434727e10285_17 (used : Nat) :
    (∃ r : Int, check_434727e10285_17 .day used = some r ∧ 0 ≤ r) ↔ used ≤ 30 :=
  remaining_iff .day 30 used
example : (check_434727e10285_17 .day 29, check_434727e10285_17 .day 30, check_434727e10285_17 .day 31, check_434727e10285_17 .workday 30) =
    (some 1, some 0, some (-1), none) := by decide

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第十八条（节选）　公安机关交通管理部门可以在政务服务中心、公安派出所以及符合条件的电动自行车销售点等场所设立电动自行车登记代办点。
主体许可行为
-/
def check_434727e10285_18 : Rule := ⟨.may, none, some "公安机关交通管理部门", "在政务服务中心、公安派出所以及符合条件的电动自行车销售点等场所设立电动自行车登记代办点"⟩
theorem rule_434727e10285_18 (x : Request) :
    basis check_434727e10285_18 x = .allowed ↔ established check_434727e10285_18 x :=
  basis_iff check_434727e10285_18 x
example : tests check_434727e10285_18 =
    [.allowed, .allowed, .allowed, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第十九条（节选）　电动自行车上道路行驶，应当在指定位置悬挂号牌，并保持清晰、完整，
并列行为核对
-/
def check_434727e10285_19 : Rule := ⟨"电动自行车上道路行驶，", "在指定位置悬挂号牌", .none, "保持清晰、完整"⟩
theorem rule_434727e10285_19 (e : Evidence) :
    review check_434727e10285_19 e = .met ↔ fulfilled check_434727e10285_19 e :=
  met_iff check_434727e10285_19 e
example : tests check_434727e10285_19 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .met, .met, .met,
     .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第二十二条（节选）　具体实施的时间和区域，由设区的市人民政府规定。
制定编制主体
-/
def check_434727e10285_22 : Rule := ⟨"具体实施的时间和区域，", "设区的市人民政府", .prepare, "规定", false, false⟩
theorem rule_434727e10285_22 (e : Evidence) :
    review check_434727e10285_22 e = .missing ↔ gap check_434727e10285_22 e :=
  gap_iff check_434727e10285_22 e
example : tests check_434727e10285_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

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

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文
第二十三条　驾驶电动自行车上道路行驶，应当遵守下列规定：
（一）在非机动车道内行驶，没有非机动车道的靠车行道右侧行驶；
（二）在非机动车道内行驶时速不得超过十五公里；
（三）遵守交通信号灯、交通标志、交通标线，服从交通警察指挥；
（四）遇红灯时，在非机动车道停止线或者待驶（转）区内依次等候；
（五）转弯前减速慢行、注意瞭望，转弯时让直行车辆、行人优先通行；
（六）行经人行横道时减速慢行，遇行人正在通过人行横道的，停车让行；
（七）行经没有交通信号的道路时，遇行人横过道路的，应当避让；
（八）在夜间或者遇有雨、雪、雾、霾等低能见度情况行驶时，应当开启照明灯，减速慢行；
（九）法律、法规关于非机动车道路通行的其他规定。
驾驶电动自行车上道路行驶，不得有逆向行驶、牵引动物、手持物品或者浏览电子设备等影响安全驾驶的行为，不得驶入禁止非机动车通行的区域。
禁止醉酒驾驶电动自行车。
分项义务 · 「驾驶电动自行车上道路行驶，应当遵守下列规定：」
-/
def check_434727e10285_23 := review .obligation 9
theorem rule_434727e10285_23 (xs : List Item) :
    check_434727e10285_23 xs = .unmet ↔ xs.length = 9 ∧ Item.no ∈ xs :=
  finding_iff .obligation 9 xs
example : check_434727e10285_23 (.no :: List.replicate 8 .unknown) = .unmet := by decide
example : check_434727e10285_23 (List.replicate 9 .yes) = .clear := by decide
example : check_434727e10285_23 (List.replicate 9 .unknown) = .pending := by decide
example : check_434727e10285_23 (List.replicate 8 .no) = .wrongCount := by decide

end LocalLaw.Supplement

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第二十四条（节选）　电动自行车与机动车夜间在窄路、窄桥会车时，机动车应当使用近光灯。
事项发生阶段核对
-/
def check_434727e10285_24 : Rule :=
  ⟨"电动自行车与机动车夜间在窄路、窄桥会车", .during, "机动车", .duty, "使用近光灯"⟩
theorem rule_434727e10285_24 (e : Evidence) :
    (review check_434727e10285_24 e = .missing ∨ review check_434727e10285_24 e = .prohibited) ↔
    conflict check_434727e10285_24 e := conflict_iff check_434727e10285_24 e
example : tests check_434727e10285_24 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement

/- 共用同一主体和适用前提，按重复出现的禁令词切分。每一项都按完整措辞核对，
应另核授权、例外、时点和各项内部限定。任一项已有肯定记录即可标出该行为，
只有每项均明确未发生才返回全未发生。没有证据不能作为未发生的证明。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BanRecords
open LocalLaw.Conditional (Fact)

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第二十五条（节选）　没有设置非机动车停放区域的，电动自行车停放不得占用盲道、人行道，不得妨碍其他车辆和行人通行，不得影响市容环境。
并列禁止记录核对
-/
def check_434727e10285_25 : Rule :=
  ⟨"没有设置非机动车停放区域的，电动自行车停放", ["不得占用盲道、人行道", "不得妨碍其他车辆和行人通行", "不得影响市容环境"]⟩
theorem rule_434727e10285_25 (e : Evidence) :
    (review check_434727e10285_25 e = .noneOccurred ↔
      check_434727e10285_25.prohibitions ≠ [] ∧ e.scope check_434727e10285_25.context = .yes ∧ e.linked = .yes ∧
      ∀ s ∈ check_434727e10285_25.prohibitions, e.occurred s = .no) ∧
    (review check_434727e10285_25 e = .prohibitedSeen ↔
      check_434727e10285_25.prohibitions ≠ [] ∧ e.scope check_434727e10285_25.context = .yes ∧ e.linked = .yes ∧
      ∃ s ∈ check_434727e10285_25.prohibitions, e.occurred s = .yes) :=
  outcomes check_434727e10285_25 e
example : tests check_434727e10285_25 =
    [.outside, .pending, .unrelated, .pending, .prohibitedSeen, .noneOccurred, .pending,
     .prohibitedSeen, .prohibitedSeen, .prohibitedSeen, .pending, .noItems] := by rfl

end LocalLaw.Supplement

/- 单独核实两个分句。共同主语、限定、前后阶段、对象和例外按同一事项完整补足，
各自核实适用前提与行为事实，不能从前句的事实直接推出后句。义务、禁令、权利和可选行为分别解释。
定理核对两种行为均有记录的条件，禁令下的发生表示命中禁令，权利未行使不能视为违反义务。
不核算金额、期限及后续法律责任。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.PairedNorms

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第二十六条（节选）　本条例实施前按照省、设区的市有关规定申领临时信息牌的电动两轮车，在设区的市人民政府规定的过渡期内可以上道路行驶，过渡期满后不得上道路行驶。
同句分段核对可选行为与禁止
-/
def check_434727e10285_26 : Rule :=
  ⟨⟨"本条例实施前按照省、设区的市有关规定申领临时信息牌的电动两轮车，在设区的市人民政府规定的过渡期内", .option, "上道路行驶"⟩, ⟨"过渡期满后", .ban, "上道路行驶"⟩⟩
theorem rule_434727e10285_26 (a b : Evidence) :
    review check_434727e10285_26 a b =
      (interpret check_434727e10285_26.first.mode .yes, interpret check_434727e10285_26.second.mode .yes) ↔
      (a.applies check_434727e10285_26.first = .yes ∧ a.occurrence check_434727e10285_26.first = .yes) ∧
      (b.applies check_434727e10285_26.second = .yes ∧ b.occurrence check_434727e10285_26.second = .yes) :=
  review_iff check_434727e10285_26 a b
example : tests check_434727e10285_26 =
    [.chosen, .notSeen, .unused, .breach, .pending, .pending, .outside, .outside,
     .pending, .pending, .breach, .chosen] := by rfl

end LocalLaw.Supplement

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第二十七条（节选）　县级以上地方人民政府应当优先发展公共交通，
行动优先性核对
-/
def check_434727e10285_27 : Rule := ⟨"县级以上地方人民政府", .priority, "优先", "发展公共交通"⟩
theorem rule_434727e10285_27 (e : Evidence) :
    review check_434727e10285_27 e = .met ↔ fulfilled check_434727e10285_27 e :=
  met_iff check_434727e10285_27 e
example : tests check_434727e10285_27 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 以同一主体和同一个“应当”或“必须”引出的并列动作作为分项核对的依据。
依次记录主体、前两项和其余项目。各项用原文顺序编号，适用性和是否已到履行时点须另核。
只对原文中各项确属共同要求的情形核对。涉及目的、效果或选择关系的解读须先人工确认。
未查明和确认缺项分开处理。只要有一项确认未履行，其他项目待核也可定位缺项。
不据此认定整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.JointTasks

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第二十八条（节选）　道路主管部门应当加强非机动车道的养护维修工作的监督管理，保障非机动车道完好。
并列两项任务
-/
def check_434727e10285_28 : Rule := ⟨"道路主管部门", "加强非机动车道的养护维修工作的监督管理", "保障非机动车道完好", []⟩
theorem rule_434727e10285_28 (x : Record) :
    review check_434727e10285_28 x = .missing ↔ gap check_434727e10285_28 x :=
  missing_iff check_434727e10285_28 x
example : tests check_434727e10285_28 =
    [.complete, .missing, .missing, .pending, .missing, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 依次记录原文引导用语的类型、前文、另列资格和完整事项。只核对此句能否支持所询表述。
主体、地域、对象、活动内容、具体条件和例外均须结合全文核实。未另列资格不表示无其他条件。
原文明列“有条件的”等限定时须单独取证。notStated 只表示这一用语未明示对应主张。
不能据此推断存在实施义务或补助请求权，也不排除其他条文另有规定。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Directions

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第二十九条（节选）　鼓励和支持在电动自行车集中停放场所设置充电设施。
鼓励与支持事项
-/
def check_434727e10285_29 : Rule := ⟨.both, "", none, "在电动自行车集中停放场所设置充电设施"⟩
theorem rule_434727e10285_29 (e : Evidence) (c : Claim) :
    review check_434727e10285_29 e c = .matchesText ↔ applies check_434727e10285_29 e c :=
  matches_iff check_434727e10285_29 e c
example : tests check_434727e10285_29 .both =
    [.matchesText, .matchesText, .matchesText, .notStated, .notStated, .matchesText, .matchesText,
     .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第三十条（节选）　城市管理部门应当在公共场所合理设置非机动车停放区域，引导电动自行车有序停放，加强电动自行车停放管理。
义务履行逐份记录核对
-/
def check_434727e10285_30 : Rule :=
  ⟨"城市管理部门", .duty, "在公共场所合理设置非机动车停放区域，引导电动自行车有序停放，加强电动自行车停放管理"⟩
theorem rule_434727e10285_30 (s allSeen : Fact) (xs : List Entry) :
    (review check_434727e10285_30 s allSeen xs = positive check_434727e10285_30.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_434727e10285_30 x) ∧
    (review check_434727e10285_30 s allSeen xs = negative check_434727e10285_30.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_434727e10285_30 xs = .no) :=
  ⟨positive_iff check_434727e10285_30 s allSeen xs, negative_iff check_434727e10285_30 s allSeen xs⟩
example : tests check_434727e10285_30 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对拟采取的行为。may 对应“可以”，right 对应“有权”。
condition 为 none 表示未单列前置短语。actor 为 none 时必须依上下文核实当事人。
主体资格、地域、例外、行为的具体内容和途径等由外部核实。资料不全时区分待核和已排除。
仅判断本句能否作为该行为的依据，不能推出必须行使、应当批准或者其他途径受禁止。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Permissions

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第三十一条（节选）　对不听劝阻、制止的，可以向负有消防监督管理职责的部门报告。
条件许可行为
-/
def check_434727e10285_31 : Rule := ⟨.may, some "对不听劝阻、制止的", none, "向负有消防监督管理职责的部门报告"⟩
theorem rule_434727e10285_31 (x : Request) :
    basis check_434727e10285_31 x = .allowed ↔ established check_434727e10285_31 x :=
  basis_iff check_434727e10285_31 x
example : tests check_434727e10285_31 =
    [.allowed, .outside, .pending, .outside, .outside, .pending, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第三十二条（节选）　工业和信息化、公安机关交通管理、生态环境、市场监督管理、商务、城市管理等部门和单位应当建立联合工作机制，
建立或设立事项
-/
def check_434727e10285_32 : Rule := ⟨.establish, "工业和信息化、公安机关交通管理、生态环境、市场监督管理、商务、城市管理等部门和单位", "联合工作机制"⟩
theorem rule_434727e10285_32 (e : Evidence) :
    review check_434727e10285_32 e = .missing ↔ gap check_434727e10285_32 e :=
  gap_iff check_434727e10285_32 e
example : tests check_434727e10285_32 =
    [.met, .missing, .met, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 各输入均指同一事件、同一当事人的经核实事实。否定条件须有明确事实，信息不足时不适用。
   仅判断定义前注释所列的分支。未命中不推出其他途径也不适用。 -/
namespace LocalLaw.Supplement

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第三十四条（节选）　使用电动自行车从事快递、外卖等经营活动的企业应当落实安全生产主体责任，对本单位所属的电动自行车驾驶人以及用于本单位业务经营的电动自行车进行管理，
分项核对（企业管理责任）
-/
-- 限本条适用企业，核对所属驾驶人和用于本企业经营的电动自行车管理有无缺项。
def appliesTo_434727e10285_34 (inScope managesRiders managesBikes : Bool) : Bool :=
  inScope && (!managesRiders || !managesBikes)
theorem rule_434727e10285_34 (inScope managesRiders managesBikes : Bool) :
    appliesTo_434727e10285_34 inScope managesRiders managesBikes = true ↔ inScope = true ∧ (managesRiders = false ∨ managesBikes = false) := by
  simp [appliesTo_434727e10285_34]
example : appliesTo_434727e10285_34 true true false = true := by decide
example : appliesTo_434727e10285_34 true false true = true := by decide
example : appliesTo_434727e10285_34 true false false = true := by decide
example : appliesTo_434727e10285_34 true true true = false := by decide
example : appliesTo_434727e10285_34 false true true = false := by decide
example : appliesTo_434727e10285_34 false true false = false := by decide
example : appliesTo_434727e10285_34 false false true = false := by decide
example : appliesTo_434727e10285_34 false false false = false := by decide

end LocalLaw.Supplement

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第三十五条（节选）　对违反本条例规定的行为，产品质量、产品认证、市容环境、污染防治、道路交通安全、消防安全等法律、法规有处罚规定的，按照其规定执行。
明示条件分句·处理依据转引核对
-/
def check_434727e10285_35 : Rule :=
  ⟨"对违反本条例规定的行为，产品质量、产品认证、市容环境、污染防治、道路交通安全、消防安全等法律、法规有处罚规定的", "按照其规定执行", .refer⟩
theorem rule_434727e10285_35 (e : Evidence) :
    inspectCase check_434727e10285_35 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_434727e10285_35.situation = .yes ∧ e.responseScope check_434727e10285_35.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_434727e10285_35.branch e = .yes ∧
    e.record check_434727e10285_35.branch check_434727e10285_35.response = .yes :=
  documented_iff check_434727e10285_35 e
example : tests check_434727e10285_35 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .pending, .documented, .documented] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文
第三十六条　违反本条例规定，有拼装、改装或者加装电动自行车的经营行为的，由市场监督管理部门处五千元以上五万元以下罚款。
罚款区间 · 「五千元以上五万元以下罚款」
-/
def check_434727e10285_36 := inBand 500000 5000000
theorem rule_434727e10285_36 (fen : Nat) :
    check_434727e10285_36 fen = true ↔ 500000 ≤ fen ∧ fen - 500000 ≤ 4500000 :=
  offset_iff 500000 5000000 fen (by decide)
example : (check_434727e10285_36 499999, check_434727e10285_36 500000, check_434727e10285_36 5000000, check_434727e10285_36 5000001) =
    (false, true, true, false) := by decide

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文
第三十九条　违反本条例规定，使用伪造、变造的号牌，或者使用其他电动自行车的号牌的，由公安机关交通管理部门扣留车辆，处二百元以上五百元以下罚款，并收缴号牌。
违反本条例规定，买卖、伪造、变造号牌的，由公安机关交通管理部门处五百元以上一千元以下罚款，并收缴号牌。
罚款区间 · 「二百元以上五百元以下罚款」
-/
def check_434727e10285_39 := inBand 20000 50000
theorem rule_434727e10285_39 (fen : Nat) :
    check_434727e10285_39 fen = true ↔ 20000 ≤ fen ∧ fen - 20000 ≤ 30000 :=
  offset_iff 20000 50000 fen (by decide)
example : (check_434727e10285_39 19999, check_434727e10285_39 20000, check_434727e10285_39 50000, check_434727e10285_39 50001) =
    (false, true, true, false) := by decide

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文
第四十一条　电动自行车驾乘人员未按照规定佩戴安全头盔的，由公安机关交通管理部门处警告或者二十元以上五十元以下罚款。
罚款区间 · 「二十元以上五十元以下罚款」
-/
def check_434727e10285_41 := inBand 2000 5000
theorem rule_434727e10285_41 (fen : Nat) :
    check_434727e10285_41 fen = true ↔ 2000 ≤ fen ∧ fen - 2000 ≤ 3000 :=
  offset_iff 2000 5000 fen (by decide)
example : (check_434727e10285_41 1999, check_434727e10285_41 2000, check_434727e10285_41 5000, check_434727e10285_41 5001) =
    (false, true, true, false) := by decide

end LocalLaw.Supplement

/- 仅判断完整条件成立时是否进入相应后件。前件内的否定、并列、择一、期限和交叉引用须整体核实。
适用主体、例外及后件的程序前提均另核。后件全文作为本分支的定位依据，仍须逐项核对其中的要求。
未触发不能反推出相反的实体结论。本模型不判断其他依据的效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ConditionalRoutes

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第三十七条（节选）　电动自行车所有人以欺骗等不正当手段取得电动自行车登记的，由公安机关交通管理部门收缴电动自行车号牌，撤销电动自行车登记，处二百元罚款。
分句明示条件·完整前件与指定办理分支
-/
def check_434727e10285_37 : Rule :=
  ⟨"电动自行车所有人以欺骗等不正当手段取得电动自行车登记的", "由公安机关交通管理部门收缴电动自行车号牌，撤销电动自行车登记，处二百元罚款", .assignment⟩
theorem rule_434727e10285_37 (e : Evidence) :
    applyRule check_434727e10285_37 e = result check_434727e10285_37.mode ↔
      e.sameMatter = true ∧ e.applicable = .yes ∧ e.conditionFacts check_434727e10285_37.condition = .yes ∧
      e.exceptionApplies = .no ∧ e.responseScope check_434727e10285_37.response = .yes :=
  triggered_iff check_434727e10285_37 e
example : tests check_434727e10285_37 =
    [.assigned, .outside, .outside, .pending, .notTriggered, .pending,
     .exception, .pending, .outside, .pending, .notTriggered] := by rfl

end LocalLaw.Supplement

/- 只核实地方条文首个分支的办理记录。分号以后的其他分支留原文供另查。
前件中的行为、主体、引文和因果关系按整体核实。后件的适用条件、例外和裁量须另外确认。
处分、处罚和追责均以有权机关已核实的事实为前提。资料不足不作肯定判断。
不计算金额，不认定违法或犯罪，不推导其他文件的实体规则。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ConsequenceChecks

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第三十八条（节选）　违反本条例规定，驾驶未经登记的电动自行车或者未按照规定在指定位置悬挂、故意遮挡、污损号牌上道路行驶的，由公安机关交通管理部门处五十元罚款。
明示条件分句·处罚条件及认定核对
-/
def check_434727e10285_38 : Rule :=
  ⟨"违反本条例规定，驾驶未经登记的电动自行车或者未按照规定在指定位置悬挂、故意遮挡、污损号牌上道路行驶的", "由公安机关交通管理部门处五十元罚款", .impose⟩
theorem rule_434727e10285_38 (e : Evidence) :
    inspectCase check_434727e10285_38 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_434727e10285_38.situation = .yes ∧ e.responseScope check_434727e10285_38.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_434727e10285_38.branch e = .yes ∧
    e.record check_434727e10285_38.branch check_434727e10285_38.response = .yes :=
  documented_iff check_434727e10285_38 e
example : tests check_434727e10285_38 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第四十条（节选）　违反本条例规定，驾驶超过使用年限或者拼装、改装、加装的电动自行车上道路行驶的，由公安机关交通管理部门扣留车辆，处二百元罚款；
明示条件分句·处罚条件及认定核对
-/
def check_434727e10285_40 : Rule :=
  ⟨"违反本条例规定，驾驶超过使用年限或者拼装、改装、加装的电动自行车上道路行驶的", "由公安机关交通管理部门扣留车辆，处二百元罚款", .impose⟩
theorem rule_434727e10285_40 (e : Evidence) :
    inspectCase check_434727e10285_40 e = .documented ↔ e.sameMatter = true ∧
    e.facts check_434727e10285_40.situation = .yes ∧ e.responseScope check_434727e10285_40.response = .yes ∧
    e.exceptionApplies = .no ∧ additional check_434727e10285_40.branch e = .yes ∧
    e.record check_434727e10285_40.branch check_434727e10285_40.response = .yes :=
  documented_iff check_434727e10285_40 e
example : tests check_434727e10285_40 =
    [.documented, .otherCase, .notTriggered, .pending, .otherCase, .pending,
     .exception, .pending, .unrecorded, .pending, .documented, .documented, .pending] := by rfl

end LocalLaw.Supplement

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第四十二条（节选）　市场监督管理、公安机关交通管理部门应当根据各自职责，将违法生产、销售、违法开展强制性产品认证以及严重道路交通安全违法行为予以记录，纳入个人、企业的征信管理体系。
明示主体的整句履行义务
-/
def check_434727e10285_42 : Rule :=
  ⟨"市场监督管理、公安机关交通管理部门", "市场监督管理、公安机关交通管理部门", "", "根据各自职责，将违法生产、销售、违法开展强制性产品认证以及严重道路交通安全违法行为予以记录，纳入个人、企业的征信管理体系", .duty⟩
theorem rule_434727e10285_42 (e : Evidence) :
    review check_434727e10285_42 e = outcome check_434727e10285_42.mode true ↔ e.sameEvent = true ∧
    e.applies check_434727e10285_42.context = .yes ∧ e.party check_434727e10285_42.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_434727e10285_42.action = .yes ∧ qualification check_434727e10285_42 e = .yes :=
  review_iff check_434727e10285_42 e
example : tests check_434727e10285_42 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement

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

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第四十三条（节选）　公安机关交通管理部门应当将交通技术监控记录的道路交通安全违法行为信息通知电动自行车所有人，并告知其在三十日内接受处理。
并列义务
-/
def check_434727e10285_43 : Clause := .both "公安机关交通管理部门" "将交通技术监控记录的道路交通安全违法行为信息通知电动自行车所有人" "告知其在三十日内接受处理"
theorem rule_434727e10285_43 (f : Key → Fact) :
    evaluate check_434727e10285_43 f = .opposed ↔ Opposed check_434727e10285_43 f :=
  opposed_iff _ _
example : probes check_434727e10285_43 =
    (.aligned, .opposed, .opposed, .actionPending, .outside, .scopePending) := by decide

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第四十四条（节选）　公安机关交通管理部门扣留车辆，应当及时作出处理，
及时办理
-/
def check_434727e10285_44 : Rule := ⟨.time, "公安机关交通管理部门扣留车辆，", "及时", "作出处理"⟩
theorem rule_434727e10285_44 (e : Evidence) :
    review check_434727e10285_44 e = .complete ↔ fulfilled check_434727e10285_44 e :=
  complete_iff check_434727e10285_44 e
example : tests check_434727e10285_44 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 只按地方条文核对特定责任分支和转致条件。三项依次为版本条号标识、指向和原文前提。
刑事分支须另有构成犯罪的认定。judicial 还保留“由司法机关”的明文限定，不据此判断案件。
转致分支区分法律、法律与行政法规、法律与法规。仅检验是否有符合本条所指事项的规定。
行为、主体、例外和适用范围须结合完整条文核实。未触发所引分支不能推得免除责任。
这里不展开所引规范的内容，也不认定其效力。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Referrals

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第四十五条（节选）　构成犯罪的，依法追究刑事责任。
刑事责任分支
-/
def check_434727e10285_45 : Rule := ⟨"434727e10285_45", .criminal, "构成犯罪的"⟩
theorem rule_434727e10285_45 (x : Evidence) :
    review check_434727e10285_45 x = .criminal ↔ supported check_434727e10285_45 x :=
  supported_iff check_434727e10285_45 x
example : tests check_434727e10285_45 =
    [.criminal, .outside, .outside, .outside, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《江苏省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172f8d53b771dd0
原文节选
第四十六条（节选）　本条例自2020年7月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_434727e10285_46 := reached 20200701
theorem rule_434727e10285_46 (d : Nat) (h : check_434727e10285_46 d) (later : Nat) (le : d ≤ later) :
    check_434727e10285_46 later := reached_later h le
example : ¬ check_434727e10285_46 20200630 ∧ check_434727e10285_46 20200701 := by
  unfold check_434727e10285_46 reached
  decide

end LocalLaw.Supplement
