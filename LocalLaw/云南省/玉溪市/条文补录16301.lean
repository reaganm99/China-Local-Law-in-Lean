import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第十二条（节选）　维护公共卫生，遵守下列行为规范：（一）爱护市容环境，不随地吐痰、便溺，不乱扔烟蒂、果皮、口香糖、纸屑等废弃物，不乱倒污水、污物；（二）不在建筑物、构筑物上乱刻乱画，不粘贴、悬挂有碍市容市貌的广告、标语、标识和其他宣传品；
按引导语核对前两项的归属
-/
def check_ebc49b155cab_12 : Rule :=
  ⟨"维护公共卫生，遵守下列行为规范", .member, "爱护市容环境，不随地吐痰、便溺，不乱扔烟蒂、果皮、口香糖、纸屑等废弃物，不乱倒污水、污物", "不在建筑物、构筑物上乱刻乱画，不粘贴、悬挂有碍市容市貌的广告、标语、标识和其他宣传品"⟩
theorem rule_ebc49b155cab_12 (e : Evidence) (i : Position) :
    review check_ebc49b155cab_12 e i = .listed ↔
    e.applies check_ebc49b155cab_12 i (words check_ebc49b155cab_12 i) = .yes ∧
    e.fact check_ebc49b155cab_12 i (words check_ebc49b155cab_12 i) = .yes :=
  positive_iff check_ebc49b155cab_12 e i
example : tests check_ebc49b155cab_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第十三条（节选）　保护生态环境，遵守下列行为规范：（一）保护生物多样性；（二）参加植树造林、护林防火等活动；
按引导语核对前两项的归属
-/
def check_ebc49b155cab_13 : Rule :=
  ⟨"保护生态环境，遵守下列行为规范", .member, "保护生物多样性", "参加植树造林、护林防火等活动"⟩
theorem rule_ebc49b155cab_13 (e : Evidence) (i : Position) :
    review check_ebc49b155cab_13 e i = .listed ↔
    e.applies check_ebc49b155cab_13 i (words check_ebc49b155cab_13 i) = .yes ∧
    e.fact check_ebc49b155cab_13 i (words check_ebc49b155cab_13 i) = .yes :=
  positive_iff check_ebc49b155cab_13 e i
example : tests check_ebc49b155cab_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第十七条（节选）　文明使用网络，遵守下列行为规范：（一）文明互动，理性表达；（二）抵制网络谣言和不良信息，不造谣、不信谣、不传谣；
按引导语核对前两项的归属
-/
def check_ebc49b155cab_17 : Rule :=
  ⟨"文明使用网络，遵守下列行为规范", .member, "文明互动，理性表达", "抵制网络谣言和不良信息，不造谣、不信谣、不传谣"⟩
theorem rule_ebc49b155cab_17 (e : Evidence) (i : Position) :
    review check_ebc49b155cab_17 e i = .listed ↔
    e.applies check_ebc49b155cab_17 i (words check_ebc49b155cab_17 i) = .yes ∧
    e.fact check_ebc49b155cab_17 i (words check_ebc49b155cab_17 i) = .yes :=
  positive_iff check_ebc49b155cab_17 e i
example : tests check_ebc49b155cab_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《玉溪市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817db1b755017dc15b7270261f
原文节选
第二十条（节选）　维护社区文明，遵守下列行为规范：（一）遵守市民公约、居民公约、管理规约；（二）爱护社区公用设施设备和公共绿地；
按引导语核对前两项的归属
-/
def check_ebc49b155cab_20 : Rule :=
  ⟨"维护社区文明，遵守下列行为规范", .member, "遵守市民公约、居民公约、管理规约", "爱护社区公用设施设备和公共绿地"⟩
theorem rule_ebc49b155cab_20 (e : Evidence) (i : Position) :
    review check_ebc49b155cab_20 e i = .listed ↔
    e.applies check_ebc49b155cab_20 i (words check_ebc49b155cab_20 i) = .yes ∧
    e.fact check_ebc49b155cab_20 i (words check_ebc49b155cab_20 i) = .yes :=
  positive_iff check_ebc49b155cab_20 e i
example : tests check_ebc49b155cab_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《玉溪市易门铜矿国家工业遗产保护和利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601939b04197d2baa
原文节选
第七条（节选）　工业遗产所有权人为工业遗产保护责任人，履行下列保护责任：（一）划定保护范围；（二）确定专门部门或者专人监测工业遗产的保护状况；
按引导语核对前两项的归属
-/
def check_b6de7b4ee791_7 : Rule :=
  ⟨"工业遗产所有权人为工业遗产保护责任人，履行下列保护责任", .member, "划定保护范围", "确定专门部门或者专人监测工业遗产的保护状况"⟩
theorem rule_b6de7b4ee791_7 (e : Evidence) (i : Position) :
    review check_b6de7b4ee791_7 e i = .listed ↔
    e.applies check_b6de7b4ee791_7 i (words check_b6de7b4ee791_7 i) = .yes ∧
    e.fact check_b6de7b4ee791_7 i (words check_b6de7b4ee791_7 i) = .yes :=
  positive_iff check_b6de7b4ee791_7 e i
example : tests check_b6de7b4ee791_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《玉溪市通海县历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b06ee8d5a2ee5
原文节选
第十七条（节选）　名城保护范围内禁止下列活动：（一）开山、采石、开矿等破坏传统格局和历史风貌的活动；（二）占用保护规划确定保留的园林绿地、河湖水系、道路等；
按引导语核对前两项禁止事项
-/
def check_6b0a80e7f27c_17 : Rule :=
  ⟨"名城保护范围内禁止下列活动", .ban, "开山、采石、开矿等破坏传统格局和历史风貌的活动", "占用保护规划确定保留的园林绿地、河湖水系、道路等"⟩
theorem rule_6b0a80e7f27c_17 (e : Evidence) (i : Position) :
    review check_6b0a80e7f27c_17 e i = .prohibited ↔
    e.applies check_6b0a80e7f27c_17 i (words check_6b0a80e7f27c_17 i) = .yes ∧
    e.fact check_6b0a80e7f27c_17 i (words check_6b0a80e7f27c_17 i) = .yes :=
  positive_iff check_6b0a80e7f27c_17 e i
example : tests check_6b0a80e7f27c_17 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《玉溪市革命遗址保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13416bbee7a89
原文节选
第三条（节选）　本条例所称革命遗址，是指下列反映辛亥革命以来，特别是中国共产党领导的新民主主义革命和社会主义建设时期，具有历史价值、教育作用和纪念意义的各种遗址、遗迹和纪念设施等：（一）重要机构、重要会议的遗址或者旧址；（二）重要人物故居、旧居、活动地或者墓地；
按引导语核对前两项的归属
-/
def check_5db6512e4cd0_3 : Rule :=
  ⟨"本条例所称革命遗址，是指下列反映辛亥革命以来，特别是中国共产党领导的新民主主义革命和社会主义建设时期，具有历史价值、教育作用和纪念意义的各种遗址、遗迹和纪念设施等", .member, "重要机构、重要会议的遗址或者旧址", "重要人物故居、旧居、活动地或者墓地"⟩
theorem rule_5db6512e4cd0_3 (e : Evidence) (i : Position) :
    review check_5db6512e4cd0_3 e i = .listed ↔
    e.applies check_5db6512e4cd0_3 i (words check_5db6512e4cd0_3 i) = .yes ∧
    e.fact check_5db6512e4cd0_3 i (words check_5db6512e4cd0_3 i) = .yes :=
  positive_iff check_5db6512e4cd0_3 e i
example : tests check_5db6512e4cd0_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
