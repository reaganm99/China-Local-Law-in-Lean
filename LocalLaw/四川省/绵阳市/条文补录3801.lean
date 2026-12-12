import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《绵阳市历史建筑和历史文化街区保护条例》
https://flk.npc.gov.cn/detail?id=ff808081713927d10171b57ca45e1502
原文节选
第二十五条（节选）　县（市、区）人民政府住房和城乡建设主管部门应当根据历史建筑的保存情况和重要程度，编制年度修缮计划。
办理依据核对
-/
def check_08d775fd3901_25 : Rule := ⟨"县（市、区）人民政府住房和城乡建设主管部门", none, .basedOn, "历史建筑的保存情况和重要程度",
    "历史建筑的保存情况和重要程度", [], some "编制年度修缮计划"⟩
theorem rule_08d775fd3901_25 (e : Evidence) :
    review check_08d775fd3901_25 e = .unmet ↔ gap check_08d775fd3901_25 e :=
  gap_iff check_08d775fd3901_25 e
example : tests check_08d775fd3901_25 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《绵阳市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a042677baa5fc2
原文节选
第十二条（节选）　有关单位和个人应当按照本条例规定，做好责任区内的市容和环境卫生工作。
依规办理核对
-/
def check_76429ab315e3_12 : Rule := ⟨"有关单位和个人", none, .applyRule, "本条例规定",
    "本条例规定", [], some "做好责任区内的市容和环境卫生工作"⟩
theorem rule_76429ab315e3_12 (e : Evidence) :
    review check_76429ab315e3_12 e = .unmet ↔ gap check_76429ab315e3_12 e :=
  gap_iff check_76429ab315e3_12 e
example : tests check_76429ab315e3_12 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《绵阳市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191deea75141ff3
原文节选
第三条（节选）　海绵城市建设管理应当坚持生态为本、自然循环、规划引领、统筹推进、政府引导、社会参与的原则。
原则适用核对
-/
def check_660871b695af_3 : Rule := ⟨"海绵城市建设管理", none, .principle, "生态为本、自然循环、规划引领、统筹推进、政府引导、社会参与的原则",
    "生态为本、自然循环、规划引领、统筹推进、政府引导、社会参与的原则", [], none⟩
theorem rule_660871b695af_3 (e : Evidence) :
    review check_660871b695af_3 e = .unmet ↔ gap check_660871b695af_3 e :=
  gap_iff check_660871b695af_3 e
example : tests check_660871b695af_3 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
