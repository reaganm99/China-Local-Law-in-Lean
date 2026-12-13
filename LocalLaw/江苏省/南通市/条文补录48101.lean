import LocalLaw.ActionRecords
import LocalLaw.Activities
import LocalLaw.Branches
import LocalLaw.Calendar
import LocalLaw.Catalogues
import LocalLaw.Concordance
import LocalLaw.Coordination
import LocalLaw.Criteria
import LocalLaw.Designations
import LocalLaw.GovernmentLevels
import LocalLaw.Guidance
import LocalLaw.Limits
import LocalLaw.Linked
import LocalLaw.LocalReferrals
import LocalLaw.Mandates
import LocalLaw.Measures
import LocalLaw.Numeric
import LocalLaw.OfficeRemits
import LocalLaw.Procedure
import LocalLaw.QualifiedEvents
import LocalLaw.Qualifiers
import LocalLaw.RecordSets
import LocalLaw.ReferencedActs
import LocalLaw.Referrals
import LocalLaw.Restrictions
import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第一条（节选）　为了保障和推进义务教育优质均衡发展，提高办学水平和教育质量，促进学生全面健康发展，根据《中华人民共和国义务教育法》《江苏省实施〈中华人民共和国义务教育法〉办法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e320eb98811e_1 : Rule :=
  ⟨"保障和推进义务教育优质均衡发展", "提高办学水平和教育质量", ["促进学生全面健康发展"], (some "根据《中华人民共和国义务教育法》《江苏省实施〈中华人民共和国义务教育法〉办法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e320eb98811e_1 (e : Evidence) :
    review check_e320eb98811e_1 e = .allSupported ↔ aligned check_e320eb98811e_1 e :=
  allSupported_iff check_e320eb98811e_1 e
example : tests check_e320eb98811e_1 =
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

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文
第二条　本市行政区域内义务教育的优质均衡发展，适用本条例。
地域和事项 · 「本市行政区域内义务教育的优质均衡发展，适用本条例。」
-/
def domain_e320eb98811e_2 : Domain := ⟨"江苏省", "南通市", "义务教育的优质均衡发展", false⟩
def check_e320eb98811e_2 := route domain_e320eb98811e_2
theorem rule_e320eb98811e_2 (p c : String) (fact : String → Evidence) (other : Evidence) :
    check_e320eb98811e_2 p c fact other = .included ↔ territory domain_e320eb98811e_2 p c ∧
    fact domain_e320eb98811e_2.subject = .yes ∧ (domain_e320eb98811e_2.hasReferral = false ∨ other = .no) :=
  included_iff domain_e320eb98811e_2 p c fact other
example : check_e320eb98811e_2 "江苏省" "南通市" (fun _ => .yes) .no = .included := by decide
example : check_e320eb98811e_2 "江苏省" "" (fun _ => .yes) .no = .outsideClause := by decide
example : check_e320eb98811e_2 "江苏省" "南通市" (fun _ => .unknown) .no = .unconfirmed := by decide

end LocalLaw.Supplement

/- 按所引分句核对制度建设、文件制定编制与纳入事项。主体、适用条件、例外、核对时点均须查阅全文。
“建立健全”需分别核实建立和健全两项，纳入或列入需同时确认具体事项和指定的文件或范围。
列入预算不直接说明资金已经支出。事项内部的范围和要求合并核对，逗号后的其他要求须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Measures

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第三条（节选）　市、县级人民政府应当把义务教育优质均衡发展纳入国民经济和社会发展规划，
纳入或列入事项
-/
def check_e320eb98811e_3 : Rule := ⟨.includeIn "国民经济和社会发展规划", "市、县级人民政府", "义务教育优质均衡发展"⟩
theorem rule_e320eb98811e_3 (e : Evidence) :
    review check_e320eb98811e_3 e = .missing ↔ gap check_e320eb98811e_3 e :=
  gap_iff check_e320eb98811e_3 e
example : tests check_e320eb98811e_3 =
    [.met, .missing, .missing, .missing, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 按原文核对一个具体机关和一件事项。direct 直接列明负责机关，allocated 还要核实分工。
inScope 须已核实主体、地域、事项、适用条件及例外。按分工履行的机关只核对分内工作。
未查明是否履行与已查明未履行分开记录。结果不判断违法或责任承担。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Mandates

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第四条（节选）　市、县级教育主管部门负责本行政区域内义务教育优质均衡发展的实施工作。
直接负责事项
-/
def check_e320eb98811e_4 : Rule := ⟨.direct, "市、县级教育主管部门", "本行政区域内义务教育优质均衡发展的实施工作"⟩
theorem rule_e320eb98811e_4 (x : Record) :
    assess check_e320eb98811e_4 x = .missing ↔
      x.inScope check_e320eb98811e_4.office check_e320eb98811e_4.matter = .yes ∧
      allocation check_e320eb98811e_4 x = .yes ∧ x.performed check_e320eb98811e_4.office check_e320eb98811e_4.matter = .no :=
  missing_iff _ _
example : tests check_e320eb98811e_4 =
    [.performed, .missing, .missing, .missing, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第五条（节选）　确定或者调整施教区范围适用重大行政决策程序，应当开展民意调查、征求公众意见、召开听证会、组织专家论证、开展风险评估、进行合法性审查等活动，
同一记录办理事项核对
-/
def check_e320eb98811e_5 : Rule :=
  ⟨"确定或者调整施教区范围适用重大行政决策程序，应当", false, .actCarryOut, "民意调查、征求公众意见、召开听证会、组织专家论证、开展风险评估、进行合法性审查等活动"⟩
theorem rule_e320eb98811e_5 (e : Evidence) :
    review check_e320eb98811e_5 e = .matched ↔ backed check_e320eb98811e_5 e :=
  matched_iff check_e320eb98811e_5 e
example : tests check_e320eb98811e_5 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement

/- 核对所引义务词支配的两个片段，分别记录前文、连接词前的要求、附加限定和所连接的要求。
核实主体、时点和例外时须看全文。各段中的选择、并列、转引、目的及条件须整体判断。
“并”表示两段要求均纳入核对，不推断必须按书写顺序履行。未另列的修饰语仍在各段内核实。
定期或及时的具体时点须另核，不设推定期限。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Linked

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第六条（节选）　县级教育主管部门应当根据核准的办学规模和学校办学条件、标准班额等，编制学校年度招生计划，并向社会公布。
并列公开核对
-/
def check_e320eb98811e_6 : Rule := ⟨"县级教育主管部门", "根据核准的办学规模和学校办学条件、标准班额等，编制学校年度招生计划", .audience "向社会", "公布"⟩
theorem rule_e320eb98811e_6 (e : Evidence) :
    review check_e320eb98811e_6 e = .met ↔ fulfilled check_e320eb98811e_6 e :=
  met_iff check_e320eb98811e_6 e
example : tests check_e320eb98811e_6 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第十二条（节选）　市、县级人民政府应当按照就近入学的需要，依法及时组织编制、修订学校布局规划，并向社会公布。
并列公开核对
-/
def check_e320eb98811e_12 : Rule := ⟨"市、县级人民政府", "按照就近入学的需要，依法及时组织编制、修订学校布局规划", .audience "向社会", "公布"⟩
theorem rule_e320eb98811e_12 (e : Evidence) :
    review check_e320eb98811e_12 e = .met ↔ fulfilled check_e320eb98811e_12 e :=
  met_iff check_e320eb98811e_12 e
example : tests check_e320eb98811e_12 =
    [.met, .firstMissing, .secondMissing, .bothMissing, .met, .detailMissing, .met, .met,
     .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文
第七条　学校应当严格按照招生计划开展招生活动，随机均衡分班，不得有下列行为：
（一）通过考试、评测、面谈等方式招生；
（二）以各类考试、竞赛、培训成绩或者证书证明等作为招生、编班的依据或者参考；
（三）收取与招生入学挂钩的费用；
（四）设立重点班、快慢班、特长班、创新班、实验班等，为选拔学生进行二次分班；
（五）违背义务教育均衡发展要求的其他行为。
禁止行为 · 「学校应当严格按照招生计划开展招生活动，随机均衡分班，不得有下列行为：」
-/
def check_e320eb98811e_7 (x1 x2 x3 x4 x5 : Bool) : Bool := x1 || x2 || x3 || x4 || x5
theorem rule_e320eb98811e_7 (x1 x2 x3 x4 x5 : Bool) :
    check_e320eb98811e_7 x1 x2 x3 x4 x5 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false := by
  simp [check_e320eb98811e_7, and_assoc]
example : (check_e320eb98811e_7 false false false false false, check_e320eb98811e_7 false false false false true, check_e320eb98811e_7 true false false false false) =
    (false, true, true) := by decide

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文
第三十条　市、县级人民政府及其教育主管部门应当建立学生课业负担监测、公布制度，不得下达升学指标，不得将考试成绩或者升学情况作为考评学校、教师的唯一依据。
学校、教师应当采取措施切实减轻学生课业负担，不得有下列行为：
（一）违反国家有关学生书面作业量和作业难度的规定，布置重复性或者惩罚性作业，给家长布置作业或者让家长代为评改作业；
（二）违规组织考试，公布或者变相公布学生考试成绩或者排名；
（三）利用假期、公休日、课余课后时间组织或者变相组织集体教学或者集体补课；
（四）组织学生参加与教育教学无关的社会活动或者未经教育主管部门批准的各类比赛、竞赛、评优、推优活动；
（五）组织或者变相组织学生参加校外培训机构举办的有偿补课或者培训活动；
（六）国家和省、市有关规定禁止的其他行为。
禁止行为 · 「学校、教师应当采取措施切实减轻学生课业负担，不得有下列行为：」
-/
def check_e320eb98811e_30 (x1 x2 x3 x4 x5 x6 : Bool) : Bool := x1 || x2 || x3 || x4 || x5 || x6
theorem rule_e320eb98811e_30 (x1 x2 x3 x4 x5 x6 : Bool) :
    check_e320eb98811e_30 x1 x2 x3 x4 x5 x6 = false ↔ x1 = false ∧ x2 = false ∧ x3 = false ∧ x4 = false ∧ x5 = false ∧ x6 = false := by
  simp [check_e320eb98811e_30, and_assoc]
example : (check_e320eb98811e_30 false false false false false false, check_e320eb98811e_30 false false false false false true, check_e320eb98811e_30 true false false false false false) =
    (false, true, true) := by decide

end LocalLaw.Supplement

/- 按节选核对同一事项的主体、动作、完整对象和明示修饰语。
仅核对本次行为是否符合该项描述，范围、适用时点、例外和后文另核。
明确否定才填 no，信息缺失填 unknown。未命中本次记录不说明其他记录或整条的履行情况。
并列词和选择词连同后续短语整体取证。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedEvents

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第八条（节选）　市、县级人民政府应当保障适龄的残疾儿童和少年、困境家庭儿童和少年、农村留守儿童和少年依法接受并完成义务教育，
正向行为及其限定核对
-/
def check_e320eb98811e_8 : Rule :=
  ⟨"市、县级人民政府", .duty, none, "保障", "适龄的残疾儿童和少年、困境家庭儿童和少年、农村留守儿童和少年依法接受并完成义务教育"⟩
theorem rule_e320eb98811e_8 (e : Evidence) :
    review check_e320eb98811e_8 e = .fulfilled ∨ review check_e320eb98811e_8 e = .exercised ∨
      review check_e320eb98811e_8 e = .prohibited ↔ occurred check_e320eb98811e_8 e :=
  event_iff check_e320eb98811e_8 e
example : tests check_e320eb98811e_8 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第十六条（节选）　县域义务教育教学设施设备的配置应当符合国家和省相关办学标准，
正向行为及其限定核对
-/
def check_e320eb98811e_16 : Rule :=
  ⟨"县域义务教育教学设施设备的配置", .duty, none, "符合", "国家和省相关办学标准"⟩
theorem rule_e320eb98811e_16 (e : Evidence) :
    review check_e320eb98811e_16 e = .fulfilled ∨ review check_e320eb98811e_16 e = .exercised ∨
      review check_e320eb98811e_16 e = .prohibited ↔ occurred check_e320eb98811e_16 e :=
  event_iff check_e320eb98811e_16 e
example : tests check_e320eb98811e_16 =
    [.fulfilled, .outside, .pending, .missing, .pending, .missing, .pending, .missing, .pending,
     .fulfilled, .fulfilled, .missing, .missing] := by rfl

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第十条（节选）　义务教育经费投入、使用和管理情况应当每年向本级人民代表大会或者其常务委员会报告，
逐年办理
-/
def check_e320eb98811e_10 : Rule := ⟨.period, "义务教育经费投入、使用和管理情况", "每年", "向本级人民代表大会或者其常务委员会报告"⟩
theorem rule_e320eb98811e_10 (e : Evidence) :
    review check_e320eb98811e_10 e = .complete ↔ fulfilled check_e320eb98811e_10 e :=
  complete_iff check_e320eb98811e_10 e
example : tests check_e320eb98811e_10 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 核对同一事项下参与双方与原文所列协作关系。协助、配合等关系按原文方向分别匹配。
“由”分支只核对列明的分工，“可以”不推定义务。“应当”和“必须”另核实际履行。
主体资格、未拆分的共同主体、任务中的限制、例外和后续独立程序须另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Coordination

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第十一条（节选）　市、县级财政部门应当会同教育主管部门，制定高于国家基准定额的学校学生人均公用经费标准，并根据学生人均培养成本、物价变动、发展需求等因素建立动态调整机制。
会同办理义务核对
-/
def check_e320eb98811e_11 : Rule := ⟨"", "市、县级财政部门", .duty, .joint, "教育主管部门", "制定高于国家基准定额的学校学生人均公用经费标准，并根据学生人均培养成本、物价变动、发展需求等因素建立动态调整机制"⟩
theorem rule_e320eb98811e_11 (e : Evidence) :
    review check_e320eb98811e_11 e = outcome .duty (e check_e320eb98811e_11).performed ∧
      outcome .duty (e check_e320eb98811e_11).performed ≠ .pending ↔
    corresponds check_e320eb98811e_11 e ∧ outcome .duty (e check_e320eb98811e_11).performed ≠ .pending :=
  review_iff check_e320eb98811e_11 e
example : tests check_e320eb98811e_11 =
    [.fulfilled, .otherArrangement, .otherArrangement, .otherArrangement, .otherArrangement, .notFulfilled, .pending, .outside, .wrongFirst, .wrongPartner,
     .pending, .pending, .pending] := by rfl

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

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第十三条（节选）　市、县级人民政府应当保障义务教育用地，不得将污染、地质灾害易发等地块及其周边作为教育用地。
义务与禁止
-/
def check_e320eb98811e_13 : Branch := ⟨.db, "", "市、县级人民政府", "保障义务教育用地", "将污染、地质灾害易发等地块及其周边作为教育用地"⟩
theorem rule_e320eb98811e_13 (e) :
    evaluate check_e320eb98811e_13 e = .opposed ↔ Violated check_e320eb98811e_13 e :=
  conflict_iff _ _
example : tests check_e320eb98811e_13 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第二十六条（节选）　学校应当按照国家规定开设课程，不得随意增减课时、改变难度、调整进度；
义务与禁止
-/
def check_e320eb98811e_26 : Branch := ⟨.db, "", "学校", "按照国家规定开设课程", "随意增减课时、改变难度、调整进度"⟩
theorem rule_e320eb98811e_26 (e) :
    evaluate check_e320eb98811e_26 e = .opposed ↔ Violated check_e320eb98811e_26 e :=
  conflict_iff _ _
example : tests check_e320eb98811e_26 =
    (.opposed, .aligned, .opposed, .opposed, .actionPending, .outside, .scopePending, .opposed) := by rfl

end LocalLaw.Supplement

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第十四条（节选）　市、县级人民政府及其教育主管部门可以采取集团化办学、结对共建、组建教育共同体或者学区联盟等联合办学形式，均衡配置教育资源，统一师资配置、教学管理、考评标准。
可选行为逐份记录核对
-/
def check_e320eb98811e_14 : Rule :=
  ⟨"市、县级人民政府及其教育主管部门", .permission, "采取集团化办学、结对共建、组建教育共同体或者学区联盟等联合办学形式，均衡配置教育资源，统一师资配置、教学管理、考评标准"⟩
theorem rule_e320eb98811e_14 (s allSeen : Fact) (xs : List Entry) :
    (review check_e320eb98811e_14 s allSeen xs = positive check_e320eb98811e_14.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e320eb98811e_14 x) ∧
    (review check_e320eb98811e_14 s allSeen xs = negative check_e320eb98811e_14.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e320eb98811e_14 xs = .no) :=
  ⟨positive_iff check_e320eb98811e_14 s allSeen xs, negative_iff check_e320eb98811e_14 s allSeen xs⟩
example : tests check_e320eb98811e_14 =
    [.outside, .pending, .chosen, .chosen, .unused, .pending, .pending, .unused, .pending,
     .unused, .pending, .pending, .chosen, .chosen, .unused] := by rfl

end LocalLaw.Supplement

/- 节选由逗号分隔的依据与行动。依次列出义务词前文、依据类别、原文依据和动作。
责任人、条件、例外与核对时点均须依据全文确定。依指定要求办理需核对依据是否明确以及行动是否符合。
根据具体事实采取措施时须核实措施是否以该事实为依据。“结合”核实是否考虑所列因素。
核对行动时须查明完整范围。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Guidance

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第十五条（节选）　市、县级教育主管部门应当按照省有关标准，实行标准班额办学，
依明示要求办理
-/
def check_e320eb98811e_15 : Rule := ⟨"市、县级教育主管部门", .instruction, "按照省有关标准", "实行标准班额办学"⟩
theorem rule_e320eb98811e_15 (e : Evidence) :
    review check_e320eb98811e_15 e = .missing ↔ gap check_e320eb98811e_15 e :=
  gap_iff check_e320eb98811e_15 e
example : tests check_e320eb98811e_15 =
    [.met, .missing, .missing, .met, .met, .pending, .missing, .pending, .outside] := by rfl

end LocalLaw.Supplement

/- 仅按所引清单的原始序号核对单项。总起句、每项内容及例外均须依据全文确定。
先核对象与条件、例外，再核相应的义务是否履行或所禁行为是否发生。未知与不适用分别记录。
权利、职权、可选措施与职责分别识别，不以未行使推定义务违反。
同项内的选择、并列、否定、期限及转引条件整体核实。不据此判断全条履行情况或法律后果。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Catalogues

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第十七条（节选）　市、县级人民政府应当采取下列措施加强教育信息化建设：（一）组织建设教育管理数据库、资源中心应用系统和智慧教育云服务平台、大数据中心等信息化系统；（二）开发覆盖义务教育主要学科重点难点的南通名校课程、名师课堂等教育资源，与学术资源、电子图书等一并植入智慧教育公共服务体系；（三）加强农村学校信息化建设，缩小城乡学校信息化建设差距；（四）促进信息技术与学科教学深度融合，通过在线教学、在线培训、网络教研、网络备课等方式，推进优质教育资源区域共建共享；（五）有利于加强教育信息化建设的其他措施。
清单义务适用
-/
def check_e320eb98811e_17 : Rule := ⟨.duty, "市、县级人民政府应当采取下列措施加强教育信息化建设：", ["组织建设教育管理数据库、资源中心应用系统和智慧教育云服务平台、大数据中心等信息化系统", "开发覆盖义务教育主要学科重点难点的南通名校课程、名师课堂等教育资源，与学术资源、电子图书等一并植入智慧教育公共服务体系", "加强农村学校信息化建设，缩小城乡学校信息化建设差距", "促进信息技术与学科教学深度融合，通过在线教学、在线培训、网络教研、网络备课等方式，推进优质教育资源区域共建共享", "有利于加强教育信息化建设的其他措施"]⟩
theorem rule_e320eb98811e_17 (e : Evidence) (k : Nat) (s : String)
    (h : check_e320eb98811e_17.items[k]? = some s) (a : eligible e s) :
    review check_e320eb98811e_17 e (k+1) = resolve .duty (e.acted s) :=
  applicable check_e320eb98811e_17 e k s h a
example : tests check_e320eb98811e_17 =
    [.invalidIndex, .met, .unmet, .pending, .excepted, .pending, .outside, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文
第十八条　实行以县级为主、市域调剂、动态调整的教职工编制管理机制，统一城乡学校教职工编制标准。教职工编制、各级专业技术职务岗位总额的核准与分配，应当符合下列规定：
（一）县级机构编制、人力资源和社会保障部门应当根据国家、省有关规定，每一至二年核定一次；
（二）根据教育发展需求，按照规定比例适当增加专任教师编制；
（三）教育主管部门按照班额、生源等情况，将核定的学校教职工编制和岗位总额统筹分配到学校，并报同级机构编制、人力资源和社会保障、财政部门备案；
（四）高级教师岗位的核准与分配，应当向农村学校和薄弱学校倾斜；
（五）学校应当确保每个班级师资力量大体相当；
（六）国家和省、市的其他有关规定。
任何部门、组织不得挤占、挪用、截留教师编制。未经市、县级教育主管部门批准，不得抽调、借用教师。确因工作需要抽调、借用的，累计不得超过六个月。
数量上限 · 「不得超过六个月」
-/
def check_e320eb98811e_18 := ceilingMet 6
theorem rule_e320eb98811e_18 (actual : Nat) : check_e320eb98811e_18 actual = true ↔ actual - 6 = 0 :=
  ceiling_excess 6 actual
example : (check_e320eb98811e_18 5, check_e320eb98811e_18 6, check_e320eb98811e_18 7) = (true, true, false) := by decide

end LocalLaw.Supplement

/- 按句中明示的主体和整段事项核对记录。身份、权限地域、适用条件和例外另查。
主体有多方时须依原文确认分工。职责、应办、可选、行权和禁止分别判断。
未见行为不等于违法。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.OfficeRemits

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第十九条（节选）　县级教育主管部门按照相关规定会同有关部门制定本县域内公办学校教师岗位结构比例标准、公开招聘和聘用管理办法、培养培训计划以及业绩考核方案，规范人事档案管理和退休管理服务。
明示公共机构与工作事项核对
-/
def check_e320eb98811e_19 : Rule :=
  ⟨"县级教育主管部门", "按照相关规定会同有关部门制定本县域内公办学校教师岗位结构比例标准、公开招聘和聘用管理办法、培养培训计划以及业绩考核方案，规范人事档案管理和退休管理服务", .responsible⟩
theorem rule_e320eb98811e_19 (e : Evidence) :
    review check_e320eb98811e_19 e = finding check_e320eb98811e_19.role true ↔ e.sameCase = true ∧
    e.identity check_e320eb98811e_19.office = .yes ∧ e.jurisdiction = .yes ∧
    e.withinRemit check_e320eb98811e_19.remit = .yes ∧ e.conditions = .yes ∧
    e.action check_e320eb98811e_19.office check_e320eb98811e_19.remit = .yes :=
  seen_iff check_e320eb98811e_19 e
example : tests check_e320eb98811e_19 =
    [.carriedOut, .absent, .pending, .outside, .outside, .pending, .outside, .pending,
     .outside, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文
第二十条　市、县级人民政府应当统筹规划教师队伍建设，开展教师培养培训，并采取下列措施：
（一）制定优惠政策，吸引优秀教育人才到本地从事义务教育工作，鼓励本地优秀毕业生报考师范院校、乡村定向师范生，鼓励符合条件的优秀教师长期从教、终身从教；
（二）实行五年一个周期并且不少于三百六十个学时的教师全员轮训制度；
（三）按照不低于当地教师工资（含绩效工资）的百分之一点五安排教师培训经费；
（四）为教师学历提升提供政策支持和经费保障；
（五）有利于教师队伍建设的其他措施。
公办学校按照不低于年度公用经费预算总额的百分之五安排校内教师培训经费；民办学校应当每年在学费收入中安排不少于百分之五的资金用于教师队伍建设。
比例下限 · 「不少于百分之五」
-/
def check_e320eb98811e_20 := fractionMin 5 100
theorem rule_e320eb98811e_20 (total part : Nat) :
    check_e320eb98811e_20 total part = true ↔ 0 < total ∧ part ≤ total ∧ 5 * total - 100 * part = 0 :=
  fraction_min_gap 5 100 total part
example : (check_e320eb98811e_20 100 4, check_e320eb98811e_20 100 5, check_e320eb98811e_20 100 6, check_e320eb98811e_20 0 0, check_e320eb98811e_20 100 101) =
    (false, true, true, false, false) := by decide

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文
第二十三条　市、县级人民政府及其有关部门应当采取下列措施，加强农村学校和薄弱学校教师队伍建设：
（一）与相关高等院校联合，采取定向招生、定向培养、定期服务等方式，为农村学校及教学点培养能够承担多门学科教学任务的教师；
（二）各类培训活动机会应当向农村学校和薄弱学校的教师倾斜；
（三）鼓励名师名校长、在职特级教师、学科带头人、骨干教师以及身体健康的退休优秀教师定期到农村学校和薄弱学校任职或者挂职、任教或者支教；
（四）实行乡村优秀青年教师培养奖励计划，定期开展教学素养展示和教学名师评选活动，对教育教学业绩突出的乡村教师予以表彰奖励；
（五）将有三年以上农村学校或者薄弱学校工作经历作为新任公办学校校长的必要条件；
（六）将有二年以上农村学校或者薄弱学校任教经历作为公办学校教师申报高级教师职称、评选县学科带头人及以上学术荣誉的必要条件；
（七）在农村学校从事专业技术工作十年、二十年、三十年以上，分别申报中级、副高级、正高级职称的教师，可以不受本单位职称岗位结构比例限制；
（八）在落实省关于乡镇工作人员补贴政策的基础上，按照不低于百分之二十的比例提高农村学校和办学点教师的补贴发放标准；
（九）有利于加强农村学校和薄弱学校教师队伍建设的其他措施。
比例下限 · 「不低于百分之二十」
-/
def check_e320eb98811e_23 := fractionMin 20 100
theorem rule_e320eb98811e_23 (total part : Nat) :
    check_e320eb98811e_23 total part = true ↔ 0 < total ∧ part ≤ total ∧ 20 * total - 100 * part = 0 :=
  fraction_min_gap 20 100 total part
example : (check_e320eb98811e_23 100 19, check_e320eb98811e_23 100 20, check_e320eb98811e_23 100 21, check_e320eb98811e_23 0 0, check_e320eb98811e_23 100 101) =
    (false, true, true, false, false) := by decide

end LocalLaw.Supplement

/- 对每份材料分别核对原文中的完整主体、行为及事项关联。跨材料的两项片段不能相互代替。
前置条件、时点、并列关系及法定例外由外部核准。记录不全且没有匹配时保留待核。
仅判断所指行为，不能据此推断整个条文的履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.RecordSets
open LocalLaw.Conditional (Fact)

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第二十一条（节选）　县级教育、机构编制、人力资源和社会保障等部门应当为公办学校配齐配足思想政治、音乐、体育等各学科教师。
义务履行逐份记录核对
-/
def check_e320eb98811e_21 : Rule :=
  ⟨"县级教育、机构编制、人力资源和社会保障等部门", .duty, "为公办学校配齐配足思想政治、音乐、体育等各学科教师"⟩
theorem rule_e320eb98811e_21 (s allSeen : Fact) (xs : List Entry) :
    (review check_e320eb98811e_21 s allSeen xs = positive check_e320eb98811e_21.mode ↔
     s = .yes ∧ ∃ x ∈ xs, verified check_e320eb98811e_21 x) ∧
    (review check_e320eb98811e_21 s allSeen xs = negative check_e320eb98811e_21.mode ↔
     s = .yes ∧ allSeen = .yes ∧ search check_e320eb98811e_21 xs = .no) :=
  ⟨positive_iff check_e320eb98811e_21 s allSeen xs, negative_iff check_e320eb98811e_21 s allSeen xs⟩
example : tests check_e320eb98811e_21 =
    [.outside, .pending, .recorded, .recorded, .missing, .pending, .pending, .missing, .pending,
     .missing, .pending, .pending, .recorded, .recorded, .missing] := by rfl

end LocalLaw.Supplement

/- 依次保留“由”字前文、指定主体、角色、具体动作、是否明示依法办理、是否另行制定或规定。
仅核对所引分句的分工。完整条件、主体层级、地域、例外、时间及其他分句均须查阅全文确认。
角色分类不能替代对具体动作的核实。明示“依法”或“另行”时另核该要求，未明示不表示免于遵守法律。
不据此认定特定决定是否应当作出、是否已获批准或法律责任是否成立。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Designations

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第二十二条（节选）　公办学校校长、教师交流轮岗的实施、激励以及考核等具体办法，由市、县级教育主管部门制定，
制定编制主体
-/
def check_e320eb98811e_22 : Rule := ⟨"公办学校校长、教师交流轮岗的实施、激励以及考核等具体办法，", "市、县级教育主管部门", .prepare, "制定", false, false⟩
theorem rule_e320eb98811e_22 (e : Evidence) :
    review check_e320eb98811e_22 e = .missing ↔ gap check_e320eb98811e_22 e :=
  gap_iff check_e320eb98811e_22 e
example : tests check_e320eb98811e_22 =
    [.missing, .missing, .met, .missing, .missing, .missing, .missing, .missing, .met, .met, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 逐一核对条文所列地方政府和所属部门，限同一地区、同一事项。
“市”与“设区的市”、括号中的县级市按所引条文的称谓选取。仅处理本模型列出的类别。
其他建制、当地层级对应不明、职能变更及并列部门分工不清时不得自行套用。
“负责”核对职责归属，“可以”和“有权”核对许可。义务的实际履行另取证。
任务中未拆开的条件、时限、例外及后续程序由外部核实。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GovernmentLevels

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第二十四条（节选）　市、县级人民政府应当建立教师与当地公务员工资收入增长长效联动机制，确保教师的平均工资收入水平不低于或者高于当地公务员的平均工资收入水平。
层级履行核对
-/
def check_e320eb98811e_24 : Rule :=
  ⟨"市、县级人民政府", [.city, .countyCity, .county, .district], none, false, .duty, "建立教师与当地公务员工资收入增长长效联动机制，确保教师的平均工资收入水平不低于或者高于当地公务员的平均工资收入水平"⟩
theorem rule_e320eb98811e_24 (e : Evidence) :
    review check_e320eb98811e_24 e = .differentLevel ↔
    (e check_e320eb98811e_24).area = .yes ∧ ∃ k, (e check_e320eb98811e_24).category = some k ∧
      k ∉ check_e320eb98811e_24.named := other_level_iff check_e320eb98811e_24 e
example : tests check_e320eb98811e_24 =
    [.differentLevel, .fulfilled, .differentLevel, .fulfilled, .fulfilled, .fulfilled, .differentLevel, .differentLevel, .missing, .pending, .outside, .pending, .pending, .differentBody, .pending, .notApplicable, .pending, .fulfilled, .differentBody, .pending] := by rfl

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

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文
第二十五条　学校应当于每年教师节期间组织教师开展宣誓活动，具体办法由市教育主管部门制定。
教师任职、任教期间不得有下列行为：
（一）有违背党和国家方针政策的言行；
（二）自行办学或者到校外培训机构兼职取酬，有偿补课或者强制、变相强制学生参加有偿补课活动；
（三）侮辱学生人格或者超过正常限度对学生实施教育惩戒；
（四）以任何方式索要或者收受学生、学生父母以及其他监护人、近亲属赠送的财物或者免费参加其所组织的旅游、娱乐等活动；
（五）其他违反《中小学教师职业道德规范》的行为。
县级教育主管部门会同有关部门建立师德考核负面清单制度，将师德考核作为教师资格定期注册、职称评审、岗位聘用、评优评先的首要内容，实行师德一票否决制。
分项禁止 · 「教师任职、任教期间不得有下列行为：」
-/
def check_e320eb98811e_25 := review .prohibition 5
theorem rule_e320eb98811e_25 (xs : List Item) :
    check_e320eb98811e_25 xs = .prohibited ↔ xs.length = 5 ∧ Item.yes ∈ xs :=
  finding_iff .prohibition 5 xs
example : check_e320eb98811e_25 (.yes :: List.replicate 4 .unknown) = .prohibited := by decide
example : check_e320eb98811e_25 (List.replicate 5 .no) = .clear := by decide
example : check_e320eb98811e_25 (List.replicate 5 .unknown) = .pending := by decide
example : check_e320eb98811e_25 (List.replicate 4 .yes) = .wrongCount := by decide

end LocalLaw.Supplement

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第二十七条（节选）　市、县级教育主管部门应当加强和改进教研工作，理顺教研管理体制，明确教研机构职责，配齐学科专职教研员，建立教研员与农村学校、薄弱学校联系制度。
应为事项正反记录核对
-/
def check_e320eb98811e_27 : Rule :=
  ⟨"市、县级教育主管部门", .duty, "加强和改进教研工作，理顺教研管理体制，明确教研机构职责，配齐学科专职教研员，建立教研员与农村学校、薄弱学校联系制度"⟩
theorem rule_e320eb98811e_27 (e : Evidence) :
    (review check_e320eb98811e_27 e = present check_e320eb98811e_27.mode ↔ eligible check_e320eb98811e_27 e ∧
      e.confirms check_e320eb98811e_27.conduct = .yes ∧ e.refutes check_e320eb98811e_27.conduct = .no) ∧
    (review check_e320eb98811e_27 e = absent check_e320eb98811e_27.mode ↔ eligible check_e320eb98811e_27 e ∧
      e.confirms check_e320eb98811e_27.conduct = .no ∧ e.refutes check_e320eb98811e_27.conduct = .yes) ∧
    (review check_e320eb98811e_27 e = .conflict ↔ eligible check_e320eb98811e_27 e ∧
      e.confirms check_e320eb98811e_27.conduct = .yes ∧ e.refutes check_e320eb98811e_27.conduct = .yes) :=
  outcomes check_e320eb98811e_27 e
example : tests check_e320eb98811e_27 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 每段只核对标明的片段。适用主体、行为、条件、例外与后果均需另行判断。
比例按原文选择分母，要求总量为正且所计份额不大于总量。过半数不含恰好一半。
数值按原文单位输入非负整数，年龄用已满周岁。提前量计算与文字基准的差，不推断截止日期。
罚款按分计，按单位计罚时输入单价。上限只检查是否超额，倍数以已确定的正数金额为基数。
这是档案节选的局部形式化，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Limits

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文
第二十八条　学校应当坚持立德树人，促进学生德智体美劳全面发展。教育教学活动应当符合下列规定：
（一）将社会主义核心价值观教育贯穿到教育教学全过程，促进学生形成良好行为习惯和法治意识；
（二）采取多种形式丰富教学内容，拓宽知识体系，全面提升学生阅读与表达素养。有条件的学校应当开设中华优秀文化和地方传统文化课程；
（三）严格执行学生体质健康合格标准，保证学生每日在校锻炼时间不少于一小时；每年举办至少一次学生运动会，协助学生掌握一至二项运动技能；
（四）将艺术素养纳入学生综合素质评价指标，定期开展艺术展演和校园艺术节活动，保证学生在校期间可以参加至少一项艺术活动，协助学生掌握一至二项艺术技能；
（五）开展形式多样的校内外劳动、职业体验、志愿服务等社会实践活动，实行学生值日制度，劳动教育课时不少于综合实践活动课时的一半；
（六）国家和省、市有关促进学生全面发展的其他规定。
数量下限 · 「不少于一小时」
-/
def check_e320eb98811e_28 := floorMet 1
theorem rule_e320eb98811e_28 (actual : Nat) : check_e320eb98811e_28 actual = true ↔ 1 - actual = 0 :=
  floor_gap 1 actual
example : (check_e320eb98811e_28 0, check_e320eb98811e_28 1, check_e320eb98811e_28 2) = (false, true, true) := by decide

end LocalLaw.Supplement

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第二十九条（节选）　不得挤占、删减心理健康课时课程。
直接禁止行为
-/
def check_e320eb98811e_29 : Rule := ⟨.direct, "", "", "挤占、删减心理健康课时课程"⟩
theorem rule_e320eb98811e_29 (e : Evidence) :
    review check_e320eb98811e_29 e = .conflict ↔ conflictFacts check_e320eb98811e_29 e :=
  conflict_iff check_e320eb98811e_29 e
example : tests check_e320eb98811e_29 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement

/- 依次列出主体、动作和事项。只核对节选分句，具体范围、适用条件、期限和例外须依据全文确认。
对“加强”须另核加强程度。仅有活动记录不足以表明已经加强，依据不足时保留待核。
“组织开展”和“组织实施”分别核实组织与实际执行情况，执行可由被组织方完成。
“组织”后的事项整体核对，不据此推断组织者负有亲自实施的义务。后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Activities

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第三十一条（节选）　市、县级教育主管部门应当组织开展学生体质健康监测报告和干预活动，
组织开展活动
-/
def check_e320eb98811e_31 : Rule := ⟨"市、县级教育主管部门", .organizeConduct, "学生体质健康监测报告和干预活动"⟩
theorem rule_e320eb98811e_31 (e : Evidence) :
    review check_e320eb98811e_31 e = .missing ↔ gap check_e320eb98811e_31 e :=
  gap_iff check_e320eb98811e_31 e
example : tests check_e320eb98811e_31 =
    [.met, .missing, .missing, .missing, .missing, .met, .outside, .pending] := by rfl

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

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文
第三十二条　校外培训机构面向义务教育阶段学生开设的学科培训类服务，应当符合下列规定：
（一）培训内容符合相关国家课程方案和课程标准，培训班次与培训对象所处年级相匹配，培训进度不得超过当地中小学同期进度，不得布置作业；
（二）选用的教材与其培训项目及培训计划相匹配，并报当地县级教育主管部门审定或者备案；
（三）所聘任的从事义务教育阶段语文、数学、外语、物理、化学、生物等学科类培训的授课教师，具有相应的教师资格证书，聘任的外籍教师依法具有专业资质和相应条件；
（四）法律、法规的其他有关规定。
市、县级教育主管部门会同民政、市场监督管理、应急管理等部门，对校外培训机构的办学资质、教师资格、培训范围和内容、安全管理等依法开展专项检查、日常检查、年度检查等工作，建立黑白名单和动态管理机制。
分项义务 · 「校外培训机构面向义务教育阶段学生开设的学科培训类服务，应当符合下列规定：」
-/
def check_e320eb98811e_32 := review .obligation 4
theorem rule_e320eb98811e_32 (xs : List Item) :
    check_e320eb98811e_32 xs = .unmet ↔ xs.length = 4 ∧ Item.no ∈ xs :=
  finding_iff .obligation 4 xs
example : check_e320eb98811e_32 (.no :: List.replicate 3 .unknown) = .unmet := by decide
example : check_e320eb98811e_32 (List.replicate 4 .yes) = .clear := by decide
example : check_e320eb98811e_32 (List.replicate 4 .unknown) = .pending := by decide
example : check_e320eb98811e_32 (List.replicate 3 .no) = .wrongCount := by decide

end LocalLaw.Supplement

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第三十三条（节选）　市、县级人民政府应当依法建立家庭教育指导服务站点，
行动合法性核对
-/
def check_e320eb98811e_33 : Rule := ⟨"市、县级人民政府", .lawful, "依法", "建立家庭教育指导服务站点"⟩
theorem rule_e320eb98811e_33 (e : Evidence) :
    review check_e320eb98811e_33 e = .met ↔ fulfilled check_e320eb98811e_33 e :=
  met_iff check_e320eb98811e_33 e
example : tests check_e320eb98811e_33 =
    [.met, .pending, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第三十四条（节选）　市、县级教育主管部门应当定期对本行政区域内落实教育公平政策、推动优质资源共享，
周期办理
-/
def check_e320eb98811e_34 : Rule := ⟨.period, "市、县级教育主管部门", "定期", "对本行政区域内落实教育公平政策、推动优质资源共享"⟩
theorem rule_e320eb98811e_34 (e : Evidence) :
    review check_e320eb98811e_34 e = .complete ↔ fulfilled check_e320eb98811e_34 e :=
  complete_iff check_e320eb98811e_34 e
example : tests check_e320eb98811e_34 =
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

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第三十五条（节选）　违反本条例规定的行为，法律、法规已有法律责任规定的，从其规定。
法律法规转致
-/
def check_e320eb98811e_35 : Rule := ⟨"e320eb98811e_35", .regulations, "违反本条例规定的行为，法律、法规已有法律责任规定的"⟩
theorem rule_e320eb98811e_35 (x : Evidence) :
    review check_e320eb98811e_35 x = .follow ↔ supported check_e320eb98811e_35 x :=
  supported_iff check_e320eb98811e_35 x
example : tests check_e320eb98811e_35 =
    [.outside, .follow, .follow, .follow, .pending, .pending, .outside, .outside] := by rfl

end LocalLaw.Supplement

/- 只核对本地转引事项的办理记录。事项的条件、主体、例外和程序均应按原文另核。
参照时核对可比性，补充适用时核实原文明示的规定空缺。其他转引仍须核实全部前提。
不推导被转引文件的具体内容、适用效力或法律后果。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.LocalReferrals

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第三十六条（节选）　市人民政府及其有关部门违反前款规定的，依照有关法律法规的规定处理。
转引依据与办理记录
-/
def check_e320eb98811e_36 : Rule :=
  ⟨"市人民政府及其有关部门违反前款规定的，", "有关法律法规的规定", "处理", .direct⟩
theorem rule_e320eb98811e_36 (e : Evidence) :
    documented check_e320eb98811e_36 e = true ↔ e.sameVersion = true ∧ e.inScope check_e320eb98811e_36.matter = .yes ∧
      e.identified check_e320eb98811e_36.basis = .yes ∧ e.fits check_e320eb98811e_36.matter check_e320eb98811e_36.basis = .yes ∧
      condition check_e320eb98811e_36.mode e = true ∧ e.performed check_e320eb98811e_36.basis check_e320eb98811e_36.action = .yes :=
  documented_iff check_e320eb98811e_36 e
example : tests check_e320eb98811e_36 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第三十七条（节选）　民办学校、校外培训机构违反前款规定的，依照有关法律、法规的规定处理。
转引依据与办理记录
-/
def check_e320eb98811e_37 : Rule :=
  ⟨"民办学校、校外培训机构违反前款规定的，", "有关法律、法规的规定", "处理", .direct⟩
theorem rule_e320eb98811e_37 (e : Evidence) :
    documented check_e320eb98811e_37 e = true ↔ e.sameVersion = true ∧ e.inScope check_e320eb98811e_37.matter = .yes ∧
      e.identified check_e320eb98811e_37.basis = .yes ∧ e.fits check_e320eb98811e_37.matter check_e320eb98811e_37.basis = .yes ∧
      condition check_e320eb98811e_37.mode e = true ∧ e.performed check_e320eb98811e_37.basis check_e320eb98811e_37.action = .yes :=
  documented_iff check_e320eb98811e_37 e
example : tests check_e320eb98811e_37 =
    [true, false, false, false, false, false, false, true, true, true, true] := by rfl

end LocalLaw.Supplement

/- 核对引文中的办理事项。适用前提、例外和同一事项关系由外部确定，另行核准被援引依据及版本、
行为记录和符合性。参照适用还需核准参照范围与调整。没有解析依据时不能判断已经符合规定。
不推定所引文件的内容、效力或条文的全部法律后果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ReferencedActs
open LocalLaw.Conditional (Fact)

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第三十八条（节选）　本条例所称薄弱学校、优质普通高中，由市、县级教育主管部门按照有关规定确定。
按明文援引核对办理
-/
def check_e320eb98811e_38 : Rule :=
  ⟨"本条例所称薄弱学校、优质普通高中，由市、县级教育主管部门", "按照", "有关规定", "确定", .direct⟩
theorem rule_e320eb98811e_38 (e : Evidence) :
    review check_e320eb98811e_38 e = success check_e320eb98811e_38.mode ↔
    e.scope check_e320eb98811e_38.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e320eb98811e_38.authority = .yes ∧ e.version check_e320eb98811e_38.authority = .yes ∧
    route check_e320eb98811e_38 e = .yes ∧ e.performed check_e320eb98811e_38.act = .yes ∧
    e.conformity check_e320eb98811e_38.authority check_e320eb98811e_38.act = .yes :=
  success_iff check_e320eb98811e_38 e
example : tests check_e320eb98811e_38 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第三十九条（节选）　市直管的学校，由市人民政府及其教育、财政等主管部门按照本条例关于县级人民政府及其教育、财政等主管部门职责、权限的规定进行管理。
按明文援引核对办理
-/
def check_e320eb98811e_39 : Rule :=
  ⟨"市直管的学校，由市人民政府及其教育、财政等主管部门", "按照", "本条例关于县级人民政府及其教育、财政等主管部门职责、权限的规定", "进行管理", .direct⟩
theorem rule_e320eb98811e_39 (e : Evidence) :
    review check_e320eb98811e_39 e = success check_e320eb98811e_39.mode ↔
    e.scope check_e320eb98811e_39.context = .yes ∧ e.sameMatter = .yes ∧
    e.resolved check_e320eb98811e_39.authority = .yes ∧ e.version check_e320eb98811e_39.authority = .yes ∧
    route check_e320eb98811e_39 e = .yes ∧ e.performed check_e320eb98811e_39.act = .yes ∧
    e.conformity check_e320eb98811e_39.authority check_e320eb98811e_39.act = .yes :=
  success_iff check_e320eb98811e_39 e
example : tests check_e320eb98811e_39 =
    [.directMatch, .outside, .pending, .unrelated, .pending, .wrongBasis, .pending,
     .wrongVersion, .pending, .directMatch, .directMatch, .actAbsent, .pending, .inconsistent, .pending] := by rfl

end LocalLaw.Supplement

/- 原文以每段的国家库版本 ID 为准。每条只检验标明的片段。
列举项 x1、x2 … 依照原文（一）（二）… 顺序。调用方先核对适用范围、例外和各项事实。
禁止行为与任一情形只判断是否命中至少一项。全部条件只判断是否同时满足各项。
罚款按分核对已选区间，按单位计罚时输入单价。日数按原文单位计算余量，不推断起算或顺延。
施行日只比较公历日期，不推断其后的效力。各模型均待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Numeric

/- 《南通市义务教育优质均衡发展条例》
https://flk.npc.gov.cn/detail?id=ff80808176d5d4d80176d67a31af01ff
原文节选
第四十条（节选）　本条例自2021年3月1日起施行。
使用条文明写的起始日期。题录中的修订施行日期可能不同。
仅判断该日起算条件，不推断现行效力、例外、修订或旧法废止。
-/
def check_e320eb98811e_40 := reached 20210301
theorem rule_e320eb98811e_40 (d : Nat) (h : check_e320eb98811e_40 d) (later : Nat) (le : d ≤ later) :
    check_e320eb98811e_40 later := reached_later h le
example : ¬ check_e320eb98811e_40 20210228 ∧ check_e320eb98811e_40 20210301 := by
  unfold check_e320eb98811e_40 reached
  decide

end LocalLaw.Supplement
