import LocalLaw.EventClauses

/- 按条件或事件阶段核对条文明示的规范方向。逗号后、规范词前的文字保留原样。
主体指代、其他前提、例外和行为细节须结合全文另核。条件型不另设时间要求。
仅检查节选，不推断其他阶段的效果、违法责任或整条履行情况。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.EventClauses

/- 《青岛市供热条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebfe52a966131
原文节选
第二十三条（节选）　整改后仍不符合条件的，市供热行政主管部门应当按照规定取消其特许经营权，选择具备条件的供热单位托管，并确定托管期限。
条件与规范方向核对
-/
def check_9ebeece0cf03_23 : Rule :=
  ⟨"整改后仍不符合条件", .condition, "市供热行政主管部门", .duty, "按照规定取消其特许经营权，选择具备条件的供热单位托管，并确定托管期限"⟩
theorem rule_9ebeece0cf03_23 (e : Evidence) :
    (review check_9ebeece0cf03_23 e = .missing ∨ review check_9ebeece0cf03_23 e = .prohibited) ↔
    conflict check_9ebeece0cf03_23 e := conflict_iff check_9ebeece0cf03_23 e
example : tests check_9ebeece0cf03_23 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《青岛市劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff8081817f214a63017f24b619d11d24
原文节选
第二十四条（节选）　集体投诉的，投诉人可以推选代表投诉。
条件与规范方向核对
-/
def check_fd76a97fb452_24 : Rule :=
  ⟨"集体投诉", .condition, "投诉人", .option, "推选代表投诉"⟩
theorem rule_fd76a97fb452_24 (e : Evidence) :
    (review check_fd76a97fb452_24 e = .missing ∨ review check_fd76a97fb452_24 e = .prohibited) ↔
    conflict check_fd76a97fb452_24 e := conflict_iff check_fd76a97fb452_24 e
example : tests check_fd76a97fb452_24 =
    [.permitted, .unused, .pending, .outside, .pending, .inactive, .pending,
     .permitted, .permitted, .permitted, .permitted, .permitted] := by rfl

/- 《青岛市浮山森林公园和太平山中央公园保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b3558620a0742
原文节选
第四十五条（节选）　违反本条例规定，破坏浮山和太平山公园资源、环境或者损坏公园设施的，应当依法承担相应的民事责任。
条件与规范方向核对
-/
def check_a10912f5ae98_45 : Rule :=
  ⟨"违反本条例规定，破坏浮山和太平山公园资源、环境或者损坏公园设施", .condition, "", .duty, "依法承担相应的民事责任"⟩
theorem rule_a10912f5ae98_45 (e : Evidence) :
    (review check_a10912f5ae98_45 e = .missing ∨ review check_a10912f5ae98_45 e = .prohibited) ↔
    conflict check_a10912f5ae98_45 e := conflict_iff check_a10912f5ae98_45 e
example : tests check_a10912f5ae98_45 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《青岛市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=ff808181869cda400186a11f38c972aa
原文节选
第三十二条（节选）　查处机关依法作出的没收实物、违法收入决定，当事人逾期不履行的，查处机关应当依法予以执行。
条件与规范方向核对
-/
def check_c24146af72c0_32 : Rule :=
  ⟨"查处机关依法作出的没收实物、违法收入决定，当事人逾期不履行", .condition, "查处机关", .duty, "依法予以执行"⟩
theorem rule_c24146af72c0_32 (e : Evidence) :
    (review check_c24146af72c0_32 e = .missing ∨ review check_c24146af72c0_32 e = .prohibited) ↔
    conflict check_c24146af72c0_32 e := conflict_iff check_c24146af72c0_32 e
example : tests check_c24146af72c0_32 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .fulfilled, .fulfilled, .fulfilled, .fulfilled, .fulfilled] := by rfl

/- 《青岛市预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d1017196582c1a7140
原文节选
第十七条（节选）　市人民代表大会财政经济委员会召开会议进行初步审查时，市人民政府财政部门主要负责人及其他有关部门负责人应当到会说明情况，回答询问。
事项发生阶段核对
-/
def check_b6efe121ab1a_17 : Rule :=
  ⟨"市人民代表大会财政经济委员会召开会议进行初步审查", .during, "市人民政府财政部门主要负责人及其他有关部门负责人", .duty, "到会说明情况，回答询问"⟩
theorem rule_b6efe121ab1a_17 (e : Evidence) :
    (review check_b6efe121ab1a_17 e = .missing ∨ review check_b6efe121ab1a_17 e = .prohibited) ↔
    conflict check_b6efe121ab1a_17 e := conflict_iff check_b6efe121ab1a_17 e
example : tests check_b6efe121ab1a_17 =
    [.fulfilled, .missing, .pending, .outside, .pending, .inactive, .pending,
     .wrongPhase, .pending, .wrongPhase, .fulfilled, .wrongPhase] := by rfl

end LocalLaw.Supplement
