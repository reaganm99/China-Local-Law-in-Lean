import LocalLaw.ActionRecords

/- 仅检查是否有一份已核实的记录同时匹配该事项的案件、主体、行动与对象。
明示选择性行为、记录缺失、资料不足分别处理。对象按原文短语整体归类，
适用范围、条件、时段、例外及其他步骤另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ActionRecords

/- 《双鸭山城市综合管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d3e1ef2da5b6a
原文节选
第四条（节选）　城市综合管理应当遵循以人为本、服务为先、依法管理、公众参与的原则。
同一记录办理事项核对
-/
def check_b51ae05c5074_4 : Rule :=
  ⟨"城市综合管理应当", false, .actFollow, "以人为本、服务为先、依法管理、公众参与的原则"⟩
theorem rule_b51ae05c5074_4 (e : Evidence) :
    review check_b51ae05c5074_4 e = .matched ↔ backed check_b51ae05c5074_4 e :=
  matched_iff check_b51ae05c5074_4 e
example : tests check_b51ae05c5074_4 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

/- 《双鸭山市中心城区停车管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f40449f22a38
原文节选
第十五条（节选）　交通客运换乘场站、医院、学校和其他客流集中的公共场所周边道路，可以设置出租车专属停车泊位，
同一记录可选事项核对
-/
def check_f8e95ad0b481_15 : Rule :=
  ⟨"交通客运换乘场站、医院、学校和其他客流集中的公共场所周边道路，可以", true, .actSetUp, "出租车专属停车泊位"⟩
theorem rule_f8e95ad0b481_15 (e : Evidence) :
    review check_f8e95ad0b481_15 e = .matched ↔ backed check_f8e95ad0b481_15 e :=
  matched_iff check_f8e95ad0b481_15 e
example : tests check_f8e95ad0b481_15 =
    [.matched, .unused, .unused, .unused, .unused, .unused,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .unused, .unused, .unused, .unused, .unused] := by rfl

/- 《双鸭山市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01971ebad46b0c0d
原文节选
第七十三条（节选）　备案审查机关应当建立健全备案审查衔接联动机制，
同一记录办理事项核对
-/
def check_51f6c3c38542_73 : Rule :=
  ⟨"备案审查机关应当", false, .actBuildAndImprove, "备案审查衔接联动机制"⟩
theorem rule_51f6c3c38542_73 (e : Evidence) :
    review check_51f6c3c38542_73 e = .matched ↔ backed check_51f6c3c38542_73 e :=
  matched_iff check_51f6c3c38542_73 e
example : tests check_51f6c3c38542_73 =
    [.matched, .noRecord, .noRecord, .noRecord, .noRecord, .noRecord,
     .matched, .pending, .pending, .matched, .outside, .pending,
     .noRecord, .noRecord, .noRecord, .noRecord, .noRecord] := by rfl

end LocalLaw.Supplement
