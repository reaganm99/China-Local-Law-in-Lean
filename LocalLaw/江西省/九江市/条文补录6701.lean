import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第四条（节选）　城市市容管理和执法工作应当遵循以人为本、服务优先，
同一记录办理事项核对
-/
def check_61f000019b6e_4 : Rule :=
  ⟨"城市市容管理和执法工作应当", false, .actFollow, "以人为本、服务优先"⟩
theorem rule_61f000019b6e_4 (e : Evidence) :
    review check_61f000019b6e_4 e = .matched ↔ backed check_61f000019b6e_4 e :=
  matched_iff check_61f000019b6e_4 e
example : tests check_61f000019b6e_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第十二条（节选）　临街建筑物的管线、油烟管道应当设置在密闭式建筑物管廊内，
同一记录办理事项核对
-/
def check_61f000019b6e_12 : Rule :=
  ⟨"临街建筑物的管线、油烟管道应当", false, .actSetUp, "在密闭式建筑物管廊内"⟩
theorem rule_61f000019b6e_12 (e : Evidence) :
    review check_61f000019b6e_12 e = .matched ↔ backed check_61f000019b6e_12 e :=
  matched_iff check_61f000019b6e_12 e
example : tests check_61f000019b6e_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《九江市城市市容管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0162f573eb313bd5
原文节选
第三十条（节选）　运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当采取包扎、覆盖、密闭等措施，
同一记录办理事项核对
-/
def check_61f000019b6e_30 : Rule :=
  ⟨"运输煤炭、垃圾、渣土、砂石、土方、灰浆等散装、流体物料的车辆应当", false, .actTake, "包扎、覆盖、密闭等措施"⟩
theorem rule_61f000019b6e_30 (e : Evidence) :
    review check_61f000019b6e_30 e = .matched ↔ backed check_61f000019b6e_30 e :=
  matched_iff check_61f000019b6e_30 e
example : tests check_61f000019b6e_30 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《九江市城市湖泊保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168a79f375608b4
原文节选
第三条（节选）　城市湖泊保护应当遵循科学规划、保护优先、综合治理、限制利用、属地管理、社会参与的原则，
同一记录办理事项核对
-/
def check_a29c84314523_3 : Rule :=
  ⟨"城市湖泊保护应当", false, .actFollow, "科学规划、保护优先、综合治理、限制利用、属地管理、社会参与的原则"⟩
theorem rule_a29c84314523_3 (e : Evidence) :
    review check_a29c84314523_3 e = .matched ↔ backed check_a29c84314523_3 e :=
  matched_iff check_a29c84314523_3 e
example : tests check_a29c84314523_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第十二条（节选）　城市道路主干道、次干道应当设置非机动车道，
同一记录办理事项核对
-/
def check_b8255bb92e67_12 : Rule :=
  ⟨"城市道路主干道、次干道应当", false, .actSetUp, "非机动车道"⟩
theorem rule_b8255bb92e67_12 (e : Evidence) :
    review check_b8255bb92e67_12 e = .matched ↔ backed check_b8255bb92e67_12 e :=
  matched_iff check_b8255bb92e67_12 e
example : tests check_b8255bb92e67_12 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《九江市城市道路通行管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1016fc1cee1a008ae
原文节选
第三十五条（节选）　下肢残疾的残疾人可以申请残疾人机动轮椅车登记，
同一记录可选事项核对
-/
def check_b8255bb92e67_35 : Rule :=
  ⟨"下肢残疾的残疾人可以", true, .actApplyFor, "残疾人机动轮椅车登记"⟩
theorem rule_b8255bb92e67_35 (e : Evidence) :
    review check_b8255bb92e67_35 e = .matched ↔ backed check_b8255bb92e67_35 e :=
  matched_iff check_b8255bb92e67_35 e
example : tests check_b8255bb92e67_35 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《九江市立法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96214c50101630b90d1bd28cc
原文节选
第三条（节选）　制定地方性法规应当遵循《中华人民共和国立法法》规定的立法原则，
同一记录办理事项核对
-/
def check_ea03e2b1a720_3 : Rule :=
  ⟨"制定地方性法规应当", false, .actFollow, "《中华人民共和国立法法》规定的立法原则"⟩
theorem rule_ea03e2b1a720_3 (e : Evidence) :
    review check_ea03e2b1a720_3 e = .matched ↔ backed check_ea03e2b1a720_3 e :=
  matched_iff check_ea03e2b1a720_3 e
example : tests check_ea03e2b1a720_3 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
