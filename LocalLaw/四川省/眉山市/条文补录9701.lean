import LocalLaw.Concordance

/- 正反材料按同一条款、主体、场合及完整行为核对，适用情境、例外、时点与行为内部各条件由外部核实。
禁止行为未发生与无材料分别记录。未选用某种方式、未行使权利均不作违反义务处理。
两种材料相互冲突时暂不判定实际履行情况，不推断整条法律效果。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Concordance
open LocalLaw.Conditional (Fact)

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第六十四条（节选）　市、区县人民政府应当有序推进老旧住宅小区改造，准确认定范围、统筹安排时序、科学编制计划、合理确定项目，落实补助资金加强老旧住宅小区配套基础设施或者公共服务设施的建设、更新、改造、提升，逐步改善老旧住宅小区人居环境。
应为事项正反记录核对
-/
def check_f8d46ccd85fa_64 : Rule :=
  ⟨"市、区县人民政府", .duty, "有序推进老旧住宅小区改造，准确认定范围、统筹安排时序、科学编制计划、合理确定项目，落实补助资金加强老旧住宅小区配套基础设施或者公共服务设施的建设、更新、改造、提升，逐步改善老旧住宅小区人居环境"⟩
theorem rule_f8d46ccd85fa_64 (e : Evidence) :
    (review check_f8d46ccd85fa_64 e = present check_f8d46ccd85fa_64.mode ↔ eligible check_f8d46ccd85fa_64 e ∧
      e.confirms check_f8d46ccd85fa_64.conduct = .yes ∧ e.refutes check_f8d46ccd85fa_64.conduct = .no) ∧
    (review check_f8d46ccd85fa_64 e = absent check_f8d46ccd85fa_64.mode ↔ eligible check_f8d46ccd85fa_64 e ∧
      e.confirms check_f8d46ccd85fa_64.conduct = .no ∧ e.refutes check_f8d46ccd85fa_64.conduct = .yes) ∧
    (review check_f8d46ccd85fa_64 e = .conflict ↔ eligible check_f8d46ccd85fa_64 e ∧
      e.confirms check_f8d46ccd85fa_64.conduct = .yes ∧ e.refutes check_f8d46ccd85fa_64.conduct = .yes) :=
  outcomes check_f8d46ccd85fa_64 e
example : tests check_f8d46ccd85fa_64 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第二十三条（节选）　市人民政府水行政主管部门在编制水资源综合利用规划时，应当对黑龙滩水库水资源科学论证、合理分配，优先保障城乡居民生活用水和农业生产用水，保障防汛调度需要，兼顾工业用水、生态环境用水。
应为事项正反记录核对
-/
def check_1b8df62c3d2f_23 : Rule :=
  ⟨"市人民政府水行政主管部门在编制水资源综合利用规划时，", .duty, "对黑龙滩水库水资源科学论证、合理分配，优先保障城乡居民生活用水和农业生产用水，保障防汛调度需要，兼顾工业用水、生态环境用水"⟩
theorem rule_1b8df62c3d2f_23 (e : Evidence) :
    (review check_1b8df62c3d2f_23 e = present check_1b8df62c3d2f_23.mode ↔ eligible check_1b8df62c3d2f_23 e ∧
      e.confirms check_1b8df62c3d2f_23.conduct = .yes ∧ e.refutes check_1b8df62c3d2f_23.conduct = .no) ∧
    (review check_1b8df62c3d2f_23 e = absent check_1b8df62c3d2f_23.mode ↔ eligible check_1b8df62c3d2f_23 e ∧
      e.confirms check_1b8df62c3d2f_23.conduct = .no ∧ e.refutes check_1b8df62c3d2f_23.conduct = .yes) ∧
    (review check_1b8df62c3d2f_23 e = .conflict ↔ eligible check_1b8df62c3d2f_23 e ∧
      e.confirms check_1b8df62c3d2f_23.conduct = .yes ∧ e.refutes check_1b8df62c3d2f_23.conduct = .yes) :=
  outcomes check_1b8df62c3d2f_23 e
example : tests check_1b8df62c3d2f_23 =
    [.outside, .pending, .excepted, .pending, .unrelated, .pending, .conflict,
     .performed, .pending, .omitted, .noEvidence, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
