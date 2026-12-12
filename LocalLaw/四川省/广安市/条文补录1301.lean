import LocalLaw.Restrictions

/- 核对同一主体的一次具体行为。定义中依次给出类型、规范词前原文、另列限定和行为。
对直接禁止的分句，主体、条件及例外均以全文为准。没有明列前文时应先从上下文确定范围。
“擅自”按个案另核。“未经”分支核实有无在行为发生时已具备且覆盖本次行为的相应手续。
对多个可能适用的凭证须先综合核实，不能仅凭一份凭证不符认定缺少手续。
未触发本分句不能推出行为合法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Restrictions

/- 《广安市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4798321e4a
原文节选
第二十一条（节选）　建设单位不得擅自变更或者违背规划设计方案进行施工。
擅自行为限制
-/
def check_95a3f9332520_21 : Rule := ⟨.unilateral, "建设单位", "擅自", "变更或者违背规划设计方案进行施工"⟩
theorem rule_95a3f9332520_21 (e : Evidence) :
    review check_95a3f9332520_21 e = .conflict ↔ conflictFacts check_95a3f9332520_21 e :=
  conflict_iff check_95a3f9332520_21 e
example : tests check_95a3f9332520_21 =
    [.conflict, .notTriggered, .pending, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第十二条（节选）　城市主干道建（构）筑物临街外立面、顶部不得违章安装外置式防护栏（网）、遮阳（雨）蓬等设施。
直接禁止行为
-/
def check_74345f4028a3_12 : Rule := ⟨.direct, "城市主干道建（构）筑物临街外立面、顶部", "", "违章安装外置式防护栏（网）、遮阳（雨）蓬等设施"⟩
theorem rule_74345f4028a3_12 (e : Evidence) :
    review check_74345f4028a3_12 e = .conflict ↔ conflictFacts check_74345f4028a3_12 e :=
  conflict_iff check_74345f4028a3_12 e
example : tests check_74345f4028a3_12 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第十七条（节选）　城市主干道不得设置机动车停车泊位。
直接禁止行为
-/
def check_74345f4028a3_17 : Rule := ⟨.direct, "城市主干道", "", "设置机动车停车泊位"⟩
theorem rule_74345f4028a3_17 (e : Evidence) :
    review check_74345f4028a3_17 e = .conflict ↔ conflictFacts check_74345f4028a3_17 e :=
  conflict_iff check_74345f4028a3_17 e
example : tests check_74345f4028a3_17 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第二十七条（节选）　在居民楼、博物馆、图书馆和被核定为文物保护单位的建筑物内以及居民住宅区、学校、医院、机关等噪声敏感建筑物周围的公共场地，禁止从事产生社会生活噪声污染的活动。
直接禁止行为
-/
def check_74345f4028a3_27 : Rule := ⟨.direct, "在居民楼、博物馆、图书馆和被核定为文物保护单位的建筑物内以及居民住宅区、学校、医院、机关等噪声敏感建筑物周围的公共场地，", "", "从事产生社会生活噪声污染的活动"⟩
theorem rule_74345f4028a3_27 (e : Evidence) :
    review check_74345f4028a3_27 e = .conflict ↔ conflictFacts check_74345f4028a3_27 e :=
  conflict_iff check_74345f4028a3_27 e
example : tests check_74345f4028a3_27 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广安市市容环境卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fcc4dfc631ed5
原文节选
第三十条（节选）　禁止在城区主、次干道两侧、交通拥挤地段和车流量较大的交叉口设置车辆美容（清洗）、车辆维修等经营场所。
直接禁止行为
-/
def check_74345f4028a3_30 : Rule := ⟨.direct, "", "", "在城区主、次干道两侧、交通拥挤地段和车流量较大的交叉口设置车辆美容（清洗）、车辆维修等经营场所"⟩
theorem rule_74345f4028a3_30 (e : Evidence) :
    review check_74345f4028a3_30 e = .conflict ↔ conflictFacts check_74345f4028a3_30 e :=
  conflict_iff check_74345f4028a3_30 e
example : tests check_74345f4028a3_30 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《广安市集中式饮用水安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282f062e7273
原文节选
第十四条（节选）　集中式饮用水水源一级保护区内禁止新建、改建、扩建与供水设施和保护水源无关的建设项目。
直接禁止行为
-/
def check_6d672fd32cbf_14 : Rule := ⟨.direct, "集中式饮用水水源一级保护区内", "", "新建、改建、扩建与供水设施和保护水源无关的建设项目"⟩
theorem rule_6d672fd32cbf_14 (e : Evidence) :
    review check_6d672fd32cbf_14 e = .conflict ↔ conflictFacts check_6d672fd32cbf_14 e :=
  conflict_iff check_6d672fd32cbf_14 e
example : tests check_6d672fd32cbf_14 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

/- 《邓小平故里历史文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017ddabf8b8c21b4
原文节选
第三十八条（节选）　禁止歪曲、贬损、丑化、亵渎、否定、编造邓小平故里历史文化遗存。
直接禁止行为
-/
def check_23d23624f703_38 : Rule := ⟨.direct, "", "", "歪曲、贬损、丑化、亵渎、否定、编造邓小平故里历史文化遗存"⟩
theorem rule_23d23624f703_38 (e : Evidence) :
    review check_23d23624f703_38 e = .conflict ↔ conflictFacts check_23d23624f703_38 e :=
  conflict_iff check_23d23624f703_38 e
example : tests check_23d23624f703_38 =
    [.conflict, .conflict, .conflict, .conflict, .notTriggered, .notTriggered, .pending, .pending] := by rfl

end LocalLaw.Supplement
