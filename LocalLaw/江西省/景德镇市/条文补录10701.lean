import LocalLaw.DutyEvidence

/- 本句按同一事项和原文完整要求核对支持与反向记录。外部核对主体、条件、例外和材料含义，
包括完整前文的限定、并列项目与可择行为。仅在明示办理场合或条件前件时增加相应核对。
反向记录需要实际材料。记录缺失和互相冲突分别处理，不据此判断违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.DutyEvidence
open LocalLaw.Conditional (Fact)

/- 《景德镇市城市山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e0191790a885e09ea
原文节选
第十四条（节选）　市、县（市、区）人民政府和高新技术产业开发区管理委员会、昌南新区管理委员会应当按照管辖权限依法确定责任单位，明确其城市山体保护责任，并向社会公布责任单位名录。
主语或事项与履行记录
-/
def check_01a0ac92ed24_14 : Rule :=
  ⟨"市、县（市、区）人民政府和高新技术产业开发区管理委员会、昌南新区管理委员会", .subject, "应当按照管辖权限依法确定责任单位，明确其城市山体保护责任，并向社会公布责任单位名录"⟩
theorem rule_01a0ac92ed24_14 (e : Evidence) :
    review check_01a0ac92ed24_14 e = .supports ↔ e.scope check_01a0ac92ed24_14.lead = .yes ∧
      e.subject check_01a0ac92ed24_14.lead = .yes ∧ frameMatches check_01a0ac92ed24_14 e = .yes ∧ e.excepted = .no ∧
      found check_01a0ac92ed24_14 e true = true ∧ found check_01a0ac92ed24_14 e false = false :=
  support_iff check_01a0ac92ed24_14 e
example : tests check_01a0ac92ed24_14 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

/- 《景德镇市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191791a9c0267d6
原文节选
第三十八条（节选）　因装饰装修产生的建筑垃圾以及其他零星少量建筑垃圾，应当袋装收集，按照有关管理部门、物业服务企业或者社区居民委员会指定的地点堆放。
主语或事项与履行记录
-/
def check_b059d200837b_38 : Rule :=
  ⟨"因装饰装修产生的建筑垃圾以及其他零星少量建筑垃圾，", .subject, "应当袋装收集，按照有关管理部门、物业服务企业或者社区居民委员会指定的地点堆放"⟩
theorem rule_b059d200837b_38 (e : Evidence) :
    review check_b059d200837b_38 e = .supports ↔ e.scope check_b059d200837b_38.lead = .yes ∧
      e.subject check_b059d200837b_38.lead = .yes ∧ frameMatches check_b059d200837b_38 e = .yes ∧ e.excepted = .no ∧
      found check_b059d200837b_38 e true = true ∧ found check_b059d200837b_38 e false = false :=
  support_iff check_b059d200837b_38 e
example : tests check_b059d200837b_38 =
    [.supports, .outside, .pending, .unrelated, .pending, .exception, .pending,
     .noRecord, .rebuts, .conflict, .conflict, .supports, .noRecord, .supports,
     .supports, .supports, .supports, .supports] := by rfl

end LocalLaw.Supplement
