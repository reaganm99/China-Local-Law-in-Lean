import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《新乡市卫河保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06f504be655a0
原文节选
第三条（节选）　卫河保护应当坚持统筹规划、区域协同、预防为主、综合治理、损害担责、局部利益服从全局利益的原则。
原则适用核对
-/
def check_83843349cb10_3 : Rule := ⟨"卫河保护", none, .principle, "统筹规划、区域协同、预防为主、综合治理、损害担责、局部利益服从全局利益的原则",
    "统筹规划、区域协同、预防为主、综合治理、损害担责、局部利益服从全局利益的原则", [], none⟩
theorem rule_83843349cb10_3 (e : Evidence) :
    review check_83843349cb10_3 e = .unmet ↔ gap check_83843349cb10_3 e :=
  gap_iff check_83843349cb10_3 e
example : tests check_83843349cb10_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《新乡市居民住宅区消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819f12cdb7019f45f753bf080b
原文节选
第三十二条（节选）　业主或者物业使用人装饰装修房屋时，电器产品和燃气用具的安装、使用以及电器线路、燃气管道的设计、敷设，应当符合消防技术标准和有关管理规定的要求。
符合要求核对
-/
def check_589576e42ca4_32 : Rule := ⟨"业主或者物业使用人装饰装修房屋时，电器产品和燃气用具的安装、使用以及电器线路、燃气管道的设计、敷设，", none, .matchRule, "消防技术标准和有关管理规定的要求",
    "消防技术标准和有关管理规定的要求", [], none⟩
theorem rule_589576e42ca4_32 (e : Evidence) :
    review check_589576e42ca4_32 e = .unmet ↔ gap check_589576e42ca4_32 e :=
  gap_iff check_589576e42ca4_32 e
example : tests check_589576e42ca4_32 =
    [.pending, .met, .pending, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
