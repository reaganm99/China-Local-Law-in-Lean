import LocalLaw.BasisActions

/- 按原文确认办理记录是否依据所列授权、事实或规则。外部先核实完整适用条件、例外与办理主体。
授权包括原文指明的职责分工。按实际需要等办理时，先查相应事实，再核对行为与该项依据的关系。
仅核对本地条文所指的办理关系，不展开所引规则，不认定效力或违法。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.BasisActions
open LocalLaw.Conditional (Fact)

/- 《岳阳历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019a963bec754ac2
原文节选
第三十六条（节选）　岳阳市城市规划区范围内岳阳县、临湘市人民政府，南湖新区管理委员会按照本条例第三条规定的区人民政府职责执行。
授权范围和办理记录
-/
def check_6327cbbf263b_36 : Rule :=
  ⟨"岳阳市城市规划区范围内岳阳县、临湘市人民政府，南湖新区管理委员会", .authorization, "按照本条例第三条规定的区人民政府职责", "执行"⟩
theorem rule_6327cbbf263b_36 (e : Evidence) :
    review check_6327cbbf263b_36 e = .recorded ↔ e.scope check_6327cbbf263b_36.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6327cbbf263b_36 e = .yes ∧ e.record check_6327cbbf263b_36.action = .yes ∧
      e.follows check_6327cbbf263b_36.basis check_6327cbbf263b_36.action = .yes :=
  recorded_iff check_6327cbbf263b_36 e
example : tests check_6327cbbf263b_36 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《岳阳市东洞庭湖国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96927fe92016928cb55c4011c
原文节选
第二十五条（节选）　外国人进入保护区的，按照国家的有关法律、法规和规定执行。
明示办理依据和办理记录
-/
def check_6c24c17b7428_25 : Rule :=
  ⟨"外国人进入保护区的，", .standard, "按照国家的有关法律、法规和规定", "执行"⟩
theorem rule_6c24c17b7428_25 (e : Evidence) :
    review check_6c24c17b7428_25 e = .recorded ↔ e.scope check_6c24c17b7428_25.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_6c24c17b7428_25 e = .yes ∧ e.record check_6c24c17b7428_25.action = .yes ∧
      e.follows check_6c24c17b7428_25.basis check_6c24c17b7428_25.action = .yes :=
  recorded_iff check_6c24c17b7428_25 e
example : tests check_6c24c17b7428_25 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《岳阳市危险货物道路运输站场管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bed1052ce
原文节选
第九条（节选）　南湖新区、屈原管理区的管理委员会依照本规定做好辖区内危货站（场）的监督管理工作。
明示办理依据和办理记录
-/
def check_8054b392227b_9 : Rule :=
  ⟨"南湖新区、屈原管理区的管理委员会", .standard, "依照本规定", "做好辖区内危货站（场）的监督管理工作"⟩
theorem rule_8054b392227b_9 (e : Evidence) :
    review check_8054b392227b_9 e = .recorded ↔ e.scope check_8054b392227b_9.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_8054b392227b_9 e = .yes ∧ e.record check_8054b392227b_9.action = .yes ∧
      e.follows check_8054b392227b_9.basis check_8054b392227b_9.action = .yes :=
  recorded_iff check_8054b392227b_9 e
example : tests check_8054b392227b_9 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《岳阳市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c996b019a963bec8552c8
原文节选
第三十七条（节选）　南湖新区、屈原管理区管理机构按照有关法律、法规的规定和市人民政府规定的职责做好管理范围内扬尘污染防治有关工作。
授权范围和办理记录
-/
def check_0aa6eda68f80_37 : Rule :=
  ⟨"南湖新区、屈原管理区管理机构", .authorization, "按照有关法律、法规的规定和市人民政府规定的职责", "做好管理范围内扬尘污染防治有关工作"⟩
theorem rule_0aa6eda68f80_37 (e : Evidence) :
    review check_0aa6eda68f80_37 e = .recorded ↔ e.scope check_0aa6eda68f80_37.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_0aa6eda68f80_37 e = .yes ∧ e.record check_0aa6eda68f80_37.action = .yes ∧
      e.follows check_0aa6eda68f80_37.basis check_0aa6eda68f80_37.action = .yes :=
  recorded_iff check_0aa6eda68f80_37 e
example : tests check_0aa6eda68f80_37 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .beyondRemit, .pending, .recorded, .recorded, .recorded, .recorded, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

/- 《岳阳市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d31014da21790
原文节选
第十一条（节选）　市、县（市、区）住房和城乡建设主管部门根据本级机动车停车设施专项规划，制定公共停车场年度建设计划，明确资金来源并组织实施。
明示办理依据和办理记录
-/
def check_32942594e3c1_11 : Rule :=
  ⟨"市、县（市、区）住房和城乡建设主管部门", .standard, "根据本级机动车停车设施专项规划", "制定公共停车场年度建设计划，明确资金来源并组织实施"⟩
theorem rule_32942594e3c1_11 (e : Evidence) :
    review check_32942594e3c1_11 e = .recorded ↔ e.scope check_32942594e3c1_11.context = .yes ∧ e.sameCase = .yes ∧
      basisFact check_32942594e3c1_11 e = .yes ∧ e.record check_32942594e3c1_11.action = .yes ∧
      e.follows check_32942594e3c1_11.basis check_32942594e3c1_11.action = .yes :=
  recorded_iff check_32942594e3c1_11 e
example : tests check_32942594e3c1_11 =
    [.recorded, .outside, .pending, .unrelated, .pending,
     .recorded, .recorded, .recorded, .recorded, .sourceDoesNotApply, .pending, .notRecorded, .pending, .wrongBasis, .pending] := by rfl

end LocalLaw.Supplement
