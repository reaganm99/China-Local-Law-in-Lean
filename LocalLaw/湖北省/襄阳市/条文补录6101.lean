import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《襄阳古城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a08a39a0df5ad3
原文节选
第十四条（节选）　襄阳古城保护对象主要包括：（一）襄阳古城传统格局、整体历史风貌、空间尺度和城墙城河体系，以及与襄阳古城相互依存的自然景观和生态环境；（二）襄阳北街、绿影壁巷等历史风貌区；
列举前两项归类核对
-/
def check_afa446c5bbe6_14 : Rule :=
  ⟨"襄阳古城保护对象主要包括", .member, "襄阳古城传统格局、整体历史风貌、空间尺度和城墙城河体系，以及与襄阳古城相互依存的自然景观和生态环境", "襄阳北街、绿影壁巷等历史风貌区"⟩
theorem rule_afa446c5bbe6_14 (e : Evidence) (i : Position) :
    review check_afa446c5bbe6_14 e i = .listed ↔
    e.applies check_afa446c5bbe6_14 i (words check_afa446c5bbe6_14 i) = .yes ∧
    e.fact check_afa446c5bbe6_14 i (words check_afa446c5bbe6_14 i) = .yes :=
  positive_iff check_afa446c5bbe6_14 e i
example : tests check_afa446c5bbe6_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《襄阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941bef03497f9a
原文节选
第二十四条（节选）　市、县（市、区）人民政府应当为海绵城市建设管理提供以下支持和保障：（一）加强海绵城市专业人才队伍建设，开展行业培训、技术交流等活动；（二）完善产业扶持政策，促进海绵城市建设相关产业发展壮大；
列举前两项分别核对
-/
def check_bc82e1c760da_24 : Rule :=
  ⟨"市、县（市、区）人民政府应当为海绵城市建设管理提供以下支持和保障", .must, "加强海绵城市专业人才队伍建设，开展行业培训、技术交流等活动", "完善产业扶持政策，促进海绵城市建设相关产业发展壮大"⟩
theorem rule_bc82e1c760da_24 (e : Evidence) (i : Position) :
    review check_bc82e1c760da_24 e i = .fulfilled ↔
    e.applies check_bc82e1c760da_24 i (words check_bc82e1c760da_24 i) = .yes ∧
    e.fact check_bc82e1c760da_24 i (words check_bc82e1c760da_24 i) = .yes :=
  positive_iff check_bc82e1c760da_24 e i
example : tests check_bc82e1c760da_24 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
