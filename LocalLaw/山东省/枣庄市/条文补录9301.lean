import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《枣庄市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9692e8253016979f734a062ed
原文节选
第九条（节选）　古树名木按照下列规定实行分级保护：（一）名木和树龄500年以上的古树，实行一级保护，由区（市）古树名木主管部门组织认定，逐级上报经省人民政府古树名木主管部门审核后，报省人民政府确认公布；（二）树龄300年以上不满500年的古树，实行二级保护，由区（市）古树名木主管部门组织认定，经市古树名木主管部门审核，由市林业部门汇总，报市人民政府确认公布；（三）树龄100年以上不满300年的古树以及古树后续资源，实行三级保护，由区（市）古树名木主管部门组织认定，经区（市）林业部门汇总，报本级人民政府确认公布。
按项核对办理规定
-/
def check_2063620f0223_9 : Rule :=
  ⟨"古树名木按照下列规定实行分级保护：", .standard, ["名木和树龄500年以上的古树，实行一级保护，由区（市）古树名木主管部门组织认定，逐级上报经省人民政府古树名木主管部门审核后，报省人民政府确认公布", "树龄300年以上不满500年的古树，实行二级保护，由区（市）古树名木主管部门组织认定，经市古树名木主管部门审核，由市林业部门汇总，报市人民政府确认公布", "树龄100年以上不满300年的古树以及古树后续资源，实行三级保护，由区（市）古树名木主管部门组织认定，经区（市）林业部门汇总，报本级人民政府确认公布"]⟩
theorem rule_2063620f0223_9 (i : Nat) (e : Evidence) :
    review check_2063620f0223_9 i e = positive check_2063620f0223_9.mode ↔
    e.scope check_2063620f0223_9.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_2063620f0223_9 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_2063620f0223_9 i e
example : tests check_2063620f0223_9 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《枣庄市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742eb9afd67973
原文节选
第十一条（节选）　新建城区居住区用地周边公园绿地布局应当按照下列原则确定：（一）三百米半径内应当至少规划建设一处两千平方米以上的公园绿地；（二）五百米半径内应当至少规划建设一处五千平方米以上的公园绿地。
按项核对办理要求
-/
def check_51c709f4ad2e_11 : Rule :=
  ⟨"新建城区居住区用地周边公园绿地布局应当按照下列原则确定：", .duty, ["三百米半径内应当至少规划建设一处两千平方米以上的公园绿地", "五百米半径内应当至少规划建设一处五千平方米以上的公园绿地"]⟩
theorem rule_51c709f4ad2e_11 (i : Nat) (e : Evidence) :
    review check_51c709f4ad2e_11 i e = positive check_51c709f4ad2e_11.mode ↔
    e.scope check_51c709f4ad2e_11.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_51c709f4ad2e_11 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_51c709f4ad2e_11 i e
example : tests check_51c709f4ad2e_11 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第十三条（节选）　下列山体应当纳入二级保护：（一）生态公益林范围内的山体；（二）国道、省道以及其他重要道路两侧可视范围内的山体；（三）环城国家生态公园、绿道两侧可视范围内的山体；（四）其他需要纳入二级保护的山体。
按项核对办理要求
-/
def check_0970d1bafc92_13 : Rule :=
  ⟨"下列山体应当纳入二级保护：", .duty, ["生态公益林范围内的山体", "国道、省道以及其他重要道路两侧可视范围内的山体", "环城国家生态公园、绿道两侧可视范围内的山体", "其他需要纳入二级保护的山体"]⟩
theorem rule_0970d1bafc92_13 (i : Nat) (e : Evidence) :
    review check_0970d1bafc92_13 i e = positive check_0970d1bafc92_13.mode ↔
    e.scope check_0970d1bafc92_13.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0970d1bafc92_13 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0970d1bafc92_13 i e
example : tests check_0970d1bafc92_13 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《枣庄市山体保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612830416e73cc
原文节选
第二十五条（节选）　破损山体修复治理的责任主体按照下列规定确定：（一）矿山权属清楚的，由采矿权人负责修复治理；（二）建设项目用地权属清楚的，由建设项目用地权属人负责修复治理；（三）责任主体灭失的，由市、区（市）人民政府、枣庄高新区管委会负责修复治理。
按项核对办理规定
-/
def check_0970d1bafc92_25 : Rule :=
  ⟨"破损山体修复治理的责任主体按照下列规定确定：", .standard, ["矿山权属清楚的，由采矿权人负责修复治理", "建设项目用地权属清楚的，由建设项目用地权属人负责修复治理", "责任主体灭失的，由市、区（市）人民政府、枣庄高新区管委会负责修复治理"]⟩
theorem rule_0970d1bafc92_25 (i : Nat) (e : Evidence) :
    review check_0970d1bafc92_25 i e = positive check_0970d1bafc92_25.mode ↔
    e.scope check_0970d1bafc92_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0970d1bafc92_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0970d1bafc92_25 i e
example : tests check_0970d1bafc92_25 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《枣庄市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d401685fe70be6129a
原文节选
第十八条（节选）　在饮用水水源一级保护区内，除禁止本条例第十六条、第十七条规定的行为外，禁止下列行为:（一）新建、改建、扩建与供水设施和保护水源无关的建设项目;（二）从事种植、畜禽养殖等农牧业活动以及旅游、游泳、垂钓等可能污染饮用水水源的行为;（三）建设输油管道或者输送污水的渠道、管道；（四）设置与供水需要无关的码头，停靠船舶；（五）法律、法规禁止的其他行为。
按项核对明列禁止
-/
def check_c4070f56d359_18 : Rule :=
  ⟨"在饮用水水源一级保护区内，除禁止本条例第十六条、第十七条规定的行为外，禁止下列行为:", .ban, ["新建、改建、扩建与供水设施和保护水源无关的建设项目", "从事种植、畜禽养殖等农牧业活动以及旅游、游泳、垂钓等可能污染饮用水水源的行为", "建设输油管道或者输送污水的渠道、管道", "设置与供水需要无关的码头，停靠船舶", "法律、法规禁止的其他行为"]⟩
theorem rule_c4070f56d359_18 (i : Nat) (e : Evidence) :
    review check_c4070f56d359_18 i e = positive check_c4070f56d359_18.mode ↔
    e.scope check_c4070f56d359_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c4070f56d359_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c4070f56d359_18 i e
example : tests check_c4070f56d359_18 =
    [.badIndex, .badIndex, .banMatch, .banMatch, .notMatched, .notMatched, .banMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
