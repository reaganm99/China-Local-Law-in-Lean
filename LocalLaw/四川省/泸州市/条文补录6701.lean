import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《泸州市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01965cf531237f6d
原文节选
第七十一条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_27c17fb32b75_71 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_27c17fb32b75_71 (e : Evidence) :
    review check_27c17fb32b75_71 e = .matched ↔ backed check_27c17fb32b75_71 e :=
  matched_iff check_27c17fb32b75_71 e
example : tests check_27c17fb32b75_71 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《泸州市加强基层社会治理网格化服务管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d616940191dee5c95a1b64
原文节选
第十一条（节选）　城镇网格和有条件的农村网格可以配备专职网格员；
同一记录可选事项核对
-/
def check_d6dd2227706e_11 : Rule :=
  ⟨"城镇网格和有条件的农村网格可以", true, .actEquip, "专职网格员"⟩
theorem rule_d6dd2227706e_11 (e : Evidence) :
    review check_d6dd2227706e_11 e = .matched ↔ backed check_d6dd2227706e_11 e :=
  matched_iff check_d6dd2227706e_11 e
example : tests check_d6dd2227706e_11 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《泸州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018ba789a2920aeb
原文节选
第十七条（节选）　实施自行管理的物业服务区域应当制定管理规约，
同一记录办理事项核对
-/
def check_a28ed77b1bf1_17 : Rule :=
  ⟨"实施自行管理的物业服务区域应当", false, .actMake, "管理规约"⟩
theorem rule_a28ed77b1bf1_17 (e : Evidence) :
    review check_a28ed77b1bf1_17 e = .matched ↔ backed check_a28ed77b1bf1_17 e :=
  matched_iff check_a28ed77b1bf1_17 e
example : tests check_a28ed77b1bf1_17 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .matched, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《泸州市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a04244f0420c47
原文节选
第十八条（节选）　市、县（区）人民政府环境卫生主管部门应当组织对生活垃圾进行分类收集、运输和处理，
同一记录办理事项核对
-/
def check_9ddc0d9a03f8_18 : Rule :=
  ⟨"市、县（区）人民政府环境卫生主管部门应当", false, .actOrganize, "对生活垃圾进行分类收集、运输和处理"⟩
theorem rule_9ddc0d9a03f8_18 (e : Evidence) :
    review check_9ddc0d9a03f8_18 e = .matched ↔ backed check_9ddc0d9a03f8_18 e :=
  matched_iff check_9ddc0d9a03f8_18 e
example : tests check_9ddc0d9a03f8_18 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
