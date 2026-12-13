import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《柳州市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff80818181d8254f0182107ef99b27b8
原文节选
第二十五条（节选）　政府投资建设的公共停车场和道路停车泊位，需要委托第三方经营的，应当依法依规选择具备条件的经营服务主体进行经营管理，经营者缴纳的国有资源（资产）有偿使用收入按规定纳入一般公共预算管理，用于公共停车场的建设、维护和管理等方面支出。
条件与规范方向核对
-/
def check_892e1d1ea7c3_25 : Rule :=
  ⟨"政府投资建设的公共停车场和道路停车泊位，需要委托第三方经营", .condition, "", .duty, "依法依规选择具备条件的经营服务主体进行经营管理，经营者缴纳的国有资源（资产）有偿使用收入按规定纳入一般公共预算管理，用于公共停车场的建设、维护和管理等方面支出"⟩
theorem rule_892e1d1ea7c3_25 (e : Evidence) :
    (review check_892e1d1ea7c3_25 e = .missing ∨ review check_892e1d1ea7c3_25 e = .prohibited) ↔
    conflict check_892e1d1ea7c3_25 e := conflict_iff check_892e1d1ea7c3_25 e
example : tests check_892e1d1ea7c3_25 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

end LocalLaw.Supplement
