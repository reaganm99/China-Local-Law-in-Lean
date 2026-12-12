import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《吴忠市城乡容貌和环境卫生治理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15dab723c7812
原文节选
第二十九条（节选）　商铺经营者不得有以下行为：（一）未按规定投放垃圾或者向店外公共区域、树坑及其他园林设施内抛弃垃圾、泼洒污水（物）等；（二）设置隔离桩、地锁等设施，或者设置道路路缘接坡；
列举前两项禁止核对
-/
def check_0ed34c737008_29 : Rule :=
  ⟨"商铺经营者不得有以下行为", .ban, "未按规定投放垃圾或者向店外公共区域、树坑及其他园林设施内抛弃垃圾、泼洒污水（物）等", "设置隔离桩、地锁等设施，或者设置道路路缘接坡"⟩
theorem rule_0ed34c737008_29 (e : Evidence) (i : Position) :
    review check_0ed34c737008_29 e i = .prohibited ↔
    e.applies check_0ed34c737008_29 i (words check_0ed34c737008_29 i) = .yes ∧
    e.fact check_0ed34c737008_29 i (words check_0ed34c737008_29 i) = .yes :=
  positive_iff check_0ed34c737008_29 e i
example : tests check_0ed34c737008_29 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《吴忠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016e00a17b7c527e
原文节选
第十七条（节选）　公民应当遵守以下居民小区行为规范：（一）遵守文明公约和管理制度，构建和谐邻里关系；（二）爱护和合理使用公共空间、设施设备，不擅自改装、连接户外电力线路、通讯线路或者上下水、天然气、暖气管道等；
列举前两项分别核对
-/
def check_04fb399c6b68_17 : Rule :=
  ⟨"公民应当遵守以下居民小区行为规范", .must, "遵守文明公约和管理制度，构建和谐邻里关系", "爱护和合理使用公共空间、设施设备，不擅自改装、连接户外电力线路、通讯线路或者上下水、天然气、暖气管道等"⟩
theorem rule_04fb399c6b68_17 (e : Evidence) (i : Position) :
    review check_04fb399c6b68_17 e i = .fulfilled ↔
    e.applies check_04fb399c6b68_17 i (words check_04fb399c6b68_17 i) = .yes ∧
    e.fact check_04fb399c6b68_17 i (words check_04fb399c6b68_17 i) = .yes :=
  positive_iff check_04fb399c6b68_17 e i
example : tests check_04fb399c6b68_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《吴忠市红色文化遗址保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282c93516fb1
原文节选
第十七条（节选）　在红色文化遗址及其保护范围内从事下列活动，应当履行报批手续：（一）实施建设项目的；（二）对红色文化遗址实施原址保护的；
列举前两项分别核对
-/
def check_7dbe70dc532a_17 : Rule :=
  ⟨"在红色文化遗址及其保护范围内从事下列活动，应当履行报批手续", .must, "实施建设项目的", "对红色文化遗址实施原址保护的"⟩
theorem rule_7dbe70dc532a_17 (e : Evidence) (i : Position) :
    review check_7dbe70dc532a_17 e i = .fulfilled ↔
    e.applies check_7dbe70dc532a_17 i (words check_7dbe70dc532a_17 i) = .yes ∧
    e.fact check_7dbe70dc532a_17 i (words check_7dbe70dc532a_17 i) = .yes :=
  positive_iff check_7dbe70dc532a_17 e i
example : tests check_7dbe70dc532a_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
