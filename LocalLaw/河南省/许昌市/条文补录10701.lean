import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《许昌市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b9cc971603837
原文节选
第二十二条（节选）　在城市、镇规划区内以出让方式提供国有建设用地使用权的，在出让前应当由市、县（市）城乡规划主管部门依据控制性详细规划提出规划条件，作为国有建设用地使用权出让合同的组成部分。
前件与履行记录
-/
def check_751fefcb07a5_22 : Rule :=
  ⟨"在城市、镇规划区内以出让方式提供国有建设用地使用权的，在出让前", .condition, "应当由市、县（市）城乡规划主管部门依据控制性详细规划提出规划条件，作为国有建设用地使用权出让合同的组成部分"⟩
theorem rule_751fefcb07a5_22 (e : Evidence) :
    review check_751fefcb07a5_22 e = .supports ↔ e.scope check_751fefcb07a5_22.lead = .yes ∧
      e.subject check_751fefcb07a5_22.lead = .yes ∧ frameMatches check_751fefcb07a5_22 e = .yes ∧ e.excepted = .no ∧
      found check_751fefcb07a5_22 e true = true ∧ found check_751fefcb07a5_22 e false = false :=
  support_iff check_751fefcb07a5_22 e
example : tests check_751fefcb07a5_22 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .frameAbsent, .pending] := by rfl

/- 《许昌市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06f5c6d142473
原文节选
第三十一条（节选）　单位和餐饮经营者产生的餐厨垃圾应当单独收集和处置。
主语或事项与履行记录
-/
def check_9835f3a0e0aa_31 : Rule :=
  ⟨"单位和餐饮经营者产生的餐厨垃圾", .subject, "应当单独收集和处置"⟩
theorem rule_9835f3a0e0aa_31 (e : Evidence) :
    review check_9835f3a0e0aa_31 e = .supports ↔ e.scope check_9835f3a0e0aa_31.lead = .yes ∧
      e.subject check_9835f3a0e0aa_31.lead = .yes ∧ frameMatches check_9835f3a0e0aa_31 e = .yes ∧ e.excepted = .no ∧
      found check_9835f3a0e0aa_31 e true = true ∧ found check_9835f3a0e0aa_31 e false = false :=
  support_iff check_9835f3a0e0aa_31 e
example : tests check_9835f3a0e0aa_31 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《许昌市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6891105646
原文节选
第十五条（节选）　装饰装修房屋产生的建筑垃圾应当袋装收集，分类投放到物业服务企业、街道办事处或者乡镇人民政府指定的建筑垃圾临时堆放点。
主语或事项与履行记录
-/
def check_8a509f1694d2_15 : Rule :=
  ⟨"装饰装修房屋产生的建筑垃圾", .subject, "应当袋装收集，分类投放到物业服务企业、街道办事处或者乡镇人民政府指定的建筑垃圾临时堆放点"⟩
theorem rule_8a509f1694d2_15 (e : Evidence) :
    review check_8a509f1694d2_15 e = .supports ↔ e.scope check_8a509f1694d2_15.lead = .yes ∧
      e.subject check_8a509f1694d2_15.lead = .yes ∧ frameMatches check_8a509f1694d2_15 e = .yes ∧ e.excepted = .no ∧
      found check_8a509f1694d2_15 e true = true ∧ found check_8a509f1694d2_15 e false = false :=
  support_iff check_8a509f1694d2_15 e
example : tests check_8a509f1694d2_15 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《许昌市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f6cd8ec5671
原文节选
第十四条（节选）　新建公共建筑和新建高架桥、人行天桥、大型环卫设施等市政公共设施，应当按照相关标准和技术规范实施立体绿化。
主语或事项与履行记录
-/
def check_a4212af67cb9_14 : Rule :=
  ⟨"新建公共建筑和新建高架桥、人行天桥、大型环卫设施等市政公共设施，", .subject, "应当按照相关标准和技术规范实施立体绿化"⟩
theorem rule_a4212af67cb9_14 (e : Evidence) :
    review check_a4212af67cb9_14 e = .supports ↔ e.scope check_a4212af67cb9_14.lead = .yes ∧
      e.subject check_a4212af67cb9_14.lead = .yes ∧ frameMatches check_a4212af67cb9_14 e = .yes ∧ e.excepted = .no ∧
      found check_a4212af67cb9_14 e true = true ∧ found check_a4212af67cb9_14 e false = false :=
  support_iff check_a4212af67cb9_14 e
example : tests check_a4212af67cb9_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《许昌市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198efa09e7c58ed
原文节选
第十三条（节选）　市场经营主体应当诚信经营，明码标价，不做虚假宣传，不售卖假冒伪劣产品，不欺骗、误导消费者，不使用高音喇叭等推销商品，不妨碍公共秩序。
主语或事项与履行记录
-/
def check_f5baf8e9b95c_13 : Rule :=
  ⟨"市场经营主体", .subject, "应当诚信经营，明码标价，不做虚假宣传，不售卖假冒伪劣产品，不欺骗、误导消费者，不使用高音喇叭等推销商品，不妨碍公共秩序"⟩
theorem rule_f5baf8e9b95c_13 (e : Evidence) :
    review check_f5baf8e9b95c_13 e = .supports ↔ e.scope check_f5baf8e9b95c_13.lead = .yes ∧
      e.subject check_f5baf8e9b95c_13.lead = .yes ∧ frameMatches check_f5baf8e9b95c_13 e = .yes ∧ e.excepted = .no ∧
      found check_f5baf8e9b95c_13 e true = true ∧ found check_f5baf8e9b95c_13 e false = false :=
  support_iff check_f5baf8e9b95c_13 e
example : tests check_f5baf8e9b95c_13 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
