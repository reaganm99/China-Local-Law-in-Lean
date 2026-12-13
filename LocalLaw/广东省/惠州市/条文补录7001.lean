import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《惠州市供电设施管理和供电服务条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0194de2691a209b6
原文节选
第九条（节选）　因新建、改建、扩建供电设施，确需拆迁建筑物、构筑物及其附属设施，或者损害农作物，砍伐树木、竹子等高杆植物的，供电设施建设单位应当与有关权属人签订书面协议，按照国家、省和市有关规定给予一次性经济补偿。
条件与规范方向核对
-/
def check_8f5ab9f310b9_9 : Rule :=
  ⟨"因新建、改建、扩建供电设施，确需拆迁建筑物、构筑物及其附属设施，或者损害农作物，砍伐树木、竹子等高杆植物", .condition, "供电设施建设单位", .duty, "与有关权属人签订书面协议，按照国家、省和市有关规定给予一次性经济补偿"⟩
theorem rule_8f5ab9f310b9_9 (e : Evidence) :
    (review check_8f5ab9f310b9_9 e = .missing ∨ review check_8f5ab9f310b9_9 e = .prohibited) ↔
    conflict check_8f5ab9f310b9_9 e := conflict_iff check_8f5ab9f310b9_9 e
example : tests check_8f5ab9f310b9_9 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
