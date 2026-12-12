import LocalLaw.GuidingPrinciples

/- 仅核对本段按顿号列出的各项。单项内部的并列或修饰关系保留为完整短语。
适用条件、定义和各项判断标准由外部确定。未核明时保留待核，不作权重加总或法律责任判断。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.GuidingPrinciples

/- 《衢州市优化涉企服务若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cd8b72a5f466e
原文节选
第三条（节选）　优化涉企服务工作遵循简政放权、公开透明、惠企高效的原则，
多项原则分项复核
-/
def check_99ca78556179_3 : Rule :=
  ⟨"优化涉企服务工作", "遵循", "简政放权", "公开透明", ["惠企高效"]⟩
theorem rule_99ca78556179_3 (e : Evidence) :
    review check_99ca78556179_3 e = .met ↔ confirmed check_99ca78556179_3 e :=
  met_iff check_99ca78556179_3 e
example : tests check_99ca78556179_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市农村住房建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808081774c7a3d01776c46a9d315ed
原文节选
第三条（节选）　农村住房建设管理遵循规划先行、节约集约、一户一宅、户有所居、安全适用的原则，
多项原则分项复核
-/
def check_b7005fb61a04_3 : Rule :=
  ⟨"农村住房建设管理", "遵循", "规划先行", "节约集约", ["一户一宅", "户有所居", "安全适用"]⟩
theorem rule_b7005fb61a04_3 (e : Evidence) :
    review check_b7005fb61a04_3 e = .met ↔ confirmed check_b7005fb61a04_3 e :=
  met_iff check_b7005fb61a04_3 e
example : tests check_b7005fb61a04_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a600d6f342722
原文节选
第二十八条（节选）　历史文化街区内临街建筑外立面的修缮，应当遵循修旧如旧、以存其真、以复其貌的原则，
多项原则分项复核
-/
def check_4b0f51f78fb4_28 : Rule :=
  ⟨"历史文化街区内临街建筑外立面的修缮，应当", "遵循", "修旧如旧", "以存其真", ["以复其貌"]⟩
theorem rule_4b0f51f78fb4_28 (e : Evidence) :
    review check_4b0f51f78fb4_28 e = .met ↔ confirmed check_4b0f51f78fb4_28 e :=
  met_iff check_4b0f51f78fb4_28 e
example : tests check_4b0f51f78fb4_28 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

/- 《衢州市工业固体废物管理若干规定》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a215ab6fb81f58
原文节选
第三条（节选）　工业固体废物管理遵循源头减量、综合利用、全程监管、就近处置的原则，
多项原则分项复核
-/
def check_411f5f8d79e5_3 : Rule :=
  ⟨"工业固体废物管理", "遵循", "源头减量", "综合利用", ["全程监管", "就近处置"]⟩
theorem rule_411f5f8d79e5_3 (e : Evidence) :
    review check_411f5f8d79e5_3 e = .met ↔ confirmed check_411f5f8d79e5_3 e :=
  met_iff check_411f5f8d79e5_3 e
example : tests check_411f5f8d79e5_3 =
    [.met, .unmet, .unmet, .pending, .pending, .unmet, .unmet, .pending,
     .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
