import LocalLaw.Qualifiers

/- 依次保留义务词前文、核对类别、完整修饰语和所涉动作。
责任主体、适用条件、履行时点、例外以及动作的完整含义均须结合全文核实。
先核对行动是否发生，再核实适用依据和限定要求。优先顺位、及时性、严格程度等均不预设数值。
无法确定具体标准或是否达到要求时保留待核。未列明“依法”也不代表可以不遵守法律。
仅覆盖节选的分句，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Qualifiers

/- 《荆门市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192d26bd9f20519
原文节选
第十六条（节选）　有关专门委员会、常务委员会有关工作机构以及有关方面应当提前参与地方性法规草案起草工作，
行动时效性核对
-/
def check_fcaf3647d60e_16 : Rule := ⟨"有关专门委员会、常务委员会有关工作机构以及有关方面", .timing, "提前", "参与地方性法规草案起草工作"⟩
theorem rule_fcaf3647d60e_16 (e : Evidence) :
    review check_fcaf3647d60e_16 e = .met ↔ fulfilled check_fcaf3647d60e_16 e :=
  met_iff check_fcaf3647d60e_16 e
example : tests check_fcaf3647d60e_16 =
    [.pending, .pending, .met, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《荆门市实施《湖北省非物质文化遗产条例》办法》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017edc5e3c5a1759
原文节选
第二十七条（节选）　对合理利用非物质文化遗产代表性项目开发文化产品和文化服务，符合文化产业发展专项资金支持方向的，财政主管部门应当优先予以支持。
行动优先性核对
-/
def check_06aadd6bd363_27 : Rule := ⟨"对合理利用非物质文化遗产代表性项目开发文化产品和文化服务，符合文化产业发展专项资金支持方向的，财政主管部门", .priority, "优先", "予以支持"⟩
theorem rule_06aadd6bd363_27 (e : Evidence) :
    review check_06aadd6bd363_27 e = .met ↔ fulfilled check_06aadd6bd363_27 e :=
  met_iff check_06aadd6bd363_27 e
example : tests check_06aadd6bd363_27 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

/- 《荆门市沮漳河流域保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04768d8947626
原文节选
第十三条（节选）　沮漳河流域水资源保护与利用，应当优先满足居民生活用水，
行动优先性核对
-/
def check_ba0116bd5c90_13 : Rule := ⟨"沮漳河流域水资源保护与利用，", .priority, "优先", "满足居民生活用水"⟩
theorem rule_ba0116bd5c90_13 (e : Evidence) :
    review check_ba0116bd5c90_13 e = .met ↔ fulfilled check_ba0116bd5c90_13 e :=
  met_iff check_ba0116bd5c90_13 e
example : tests check_ba0116bd5c90_13 =
    [.pending, .met, .pending, .pending, .pending, .omitted, .defect, .pending, .pending, .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
