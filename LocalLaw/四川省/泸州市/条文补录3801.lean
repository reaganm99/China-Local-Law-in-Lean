import LocalLaw.Conformity

/- 保留前文和规范词所指的完整依据。对结构清楚的并列原则逐项取证，
含并列修饰、选择、开放列举或其他限定的复合要求整体核对。
另列动作时核实动作与依据的对应关系及实际履行。引用内容、版本、适用范围和例外另核。
仅涉及节选的要求，后续分句另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Conformity

/- 《泸州市中心城区山体保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04244f0b95e6d
原文节选
第四条（节选）　山体保护应当遵循保护优先、科学规划、永续利用、公众参与、损害担责的原则。
原则适用核对
-/
def check_351d3dfb8959_4 : Rule := ⟨"山体保护", none, .principle, "保护优先、科学规划、永续利用、公众参与、损害担责的原则",
    "保护优先、科学规划、永续利用、公众参与、损害担责的原则", [], none⟩
theorem rule_351d3dfb8959_4 (e : Evidence) :
    review check_351d3dfb8959_4 e = .unmet ↔ gap check_351d3dfb8959_4 e :=
  gap_iff check_351d3dfb8959_4 e
example : tests check_351d3dfb8959_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《泸州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017563edbf4f2e13
原文节选
第十七条（节选）　市、县（区）人民政府应当根据文明行为促进工作需要，建立相关行政执法部门共同参与、协同配合的违法行为信息共享和执法合作机制。
办理依据核对
-/
def check_7271edafc76c_17 : Rule := ⟨"市、县（区）人民政府", none, .basedOn, "文明行为促进工作需要",
    "文明行为促进工作需要", [], some "建立相关行政执法部门共同参与、协同配合的违法行为信息共享和执法合作机制"⟩
theorem rule_7271edafc76c_17 (e : Evidence) :
    review check_7271edafc76c_17 e = .unmet ↔ gap check_7271edafc76c_17 e :=
  gap_iff check_7271edafc76c_17 e
example : tests check_7271edafc76c_17 =
    [.pending, .pending, .pending, .pending, .met, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《泸州市白酒历史文化遗产保护和发展条例》
https://flk.npc.gov.cn/detail?id=2c90e5b965c6ae130166bf01cd9c0a37
原文节选
第四条（节选）　白酒历史文化遗产保护和发展应当坚持保护为主、科学管理、合理利用和传承发展的原则。
原则适用核对
-/
def check_98c468a8704c_4 : Rule := ⟨"白酒历史文化遗产保护和发展", none, .principle, "保护为主、科学管理、合理利用和传承发展的原则",
    "保护为主、科学管理、合理利用和传承发展的原则", [], none⟩
theorem rule_98c468a8704c_4 (e : Evidence) :
    review check_98c468a8704c_4 e = .unmet ↔ gap check_98c468a8704c_4 e :=
  gap_iff check_98c468a8704c_4 e
example : tests check_98c468a8704c_4 =
    [.pending, .pending, .met, .pending, .pending, .pending, .unmet, .met, .pending, .pending, .outside, .pending, .met] := by rfl

/- 《泸州市违法建设治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282bc0616ec5
原文节选
第二十一条（节选）　城乡规划、住房和城乡建设等行政主管部门应当按照查处机关书面协助函的要求提供规划、建设的许可、审查、验收等证明材料。
依规办理核对
-/
def check_c33ddbb2cd12_21 : Rule := ⟨"城乡规划、住房和城乡建设等行政主管部门", none, .applyRule, "查处机关书面协助函的要求",
    "查处机关书面协助函的要求", [], some "提供规划、建设的许可、审查、验收等证明材料"⟩
theorem rule_c33ddbb2cd12_21 (e : Evidence) :
    review check_c33ddbb2cd12_21 e = .unmet ↔ gap check_c33ddbb2cd12_21 e :=
  gap_iff check_c33ddbb2cd12_21 e
example : tests check_c33ddbb2cd12_21 =
    [.pending, .pending, .pending, .met, .pending, .pending, .unmet, .unmet, .pending, .pending, .outside, .pending, .met] := by rfl

end LocalLaw.Supplement
