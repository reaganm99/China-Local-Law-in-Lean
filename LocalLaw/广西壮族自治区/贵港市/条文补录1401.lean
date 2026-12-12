import LocalLaw.Standards

/- 按所引分句核对并列原则、标准、规划或规定。依次记录依据类别、义务词前文、动词和核对项。
主体、事项、适用范围及例外须依据全文核实。并列原则只在各项均应核对的前提下分别取证。
涉及所引标准、规划或规定的，须先查明适用版本和内容。完整要求作为一项核对，未拆分其内部关系。
未确认具体依据时保留待核，不能仅凭本模型认定满足或违反外部规定。
逗号后的其他要求另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Standards

/- 《贵港市古码头保护利用条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187f0934c5f7983
原文节选
第二十四条（节选）　利用方案应当符合古码头保护规划，
规划方案核对
-/
def check_1956de628438_24 : Rule := ⟨.planning, "利用方案", "符合", "古码头保护规划", []⟩
theorem rule_1956de628438_24 (e : Evidence) :
    review check_1956de628438_24 e = .unmet ↔ gap check_1956de628438_24 e :=
  gap_iff check_1956de628438_24 e
example : tests check_1956de628438_24 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵港市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80808176f4de080176fa0f054e06d4
原文节选
第十九条（节选）　车辆清洗场(点)应当符合城市环境卫生标准、城市排水和交通安全等要求。
规定要求核对
-/
def check_cb7414ef6d48_19 : Rule := ⟨.provisions, "车辆清洗场(点)", "符合", "城市环境卫生标准、城市排水和交通安全等要求", []⟩
theorem rule_cb7414ef6d48_19 (e : Evidence) :
    review check_cb7414ef6d48_19 e = .unmet ↔ gap check_cb7414ef6d48_19 e :=
  gap_iff check_cb7414ef6d48_19 e
example : tests check_cb7414ef6d48_19 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵港市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f410ea40154
原文节选
第八条（节选）　城市道路的建设应当坚持统一规划、合理布局、先地下后地上、配套实施的原则，
并列原则核对
-/
def check_64044345efd6_8 : Rule := ⟨.principles, "城市道路的建设", "坚持", "统一规划", ["合理布局", "先地下后地上", "配套实施"]⟩
theorem rule_64044345efd6_8 (e : Evidence) :
    review check_64044345efd6_8 e = .unmet ↔ gap check_64044345efd6_8 e :=
  gap_iff check_64044345efd6_8 e
example : tests check_64044345efd6_8 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文节选
第十四条（节选）　在金田起义遗址保护范围内，因特殊情况确需进行工程建设的，应当符合金田起义遗址保护规划，
规划方案核对
-/
def check_39860db91a69_14 : Rule := ⟨.planning, "在金田起义遗址保护范围内，因特殊情况确需进行工程建设的，", "符合", "金田起义遗址保护规划", []⟩
theorem rule_39860db91a69_14 (e : Evidence) :
    review check_39860db91a69_14 e = .unmet ↔ gap check_39860db91a69_14 e :=
  gap_iff check_39860db91a69_14 e
example : tests check_39860db91a69_14 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文节选
第十五条（节选）　在金田起义遗址建设控制地带内进行工程建设的，其位置、体量、高度、风格、外观、色调等应当符合金田起义遗址保护规划，
规划方案核对
-/
def check_39860db91a69_15 : Rule := ⟨.planning, "在金田起义遗址建设控制地带内进行工程建设的，其位置、体量、高度、风格、外观、色调等", "符合", "金田起义遗址保护规划", []⟩
theorem rule_39860db91a69_15 (e : Evidence) :
    review check_39860db91a69_15 e = .unmet ↔ gap check_39860db91a69_15 e :=
  gap_iff check_39860db91a69_15 e
example : tests check_39860db91a69_15 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵港市太平天国金田起义遗址保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638b2084a54ce4
原文节选
第十八条（节选）　金田起义遗址的利用应当符合金田起义遗址保护规划，
规划方案核对
-/
def check_39860db91a69_18 : Rule := ⟨.planning, "金田起义遗址的利用", "符合", "金田起义遗址保护规划", []⟩
theorem rule_39860db91a69_18 (e : Evidence) :
    review check_39860db91a69_18 e = .unmet ↔ gap check_39860db91a69_18 e :=
  gap_iff check_39860db91a69_18 e
example : tests check_39860db91a69_18 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵港市平南龚州生态园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e03bf4723053a
原文节选
第三条（节选）　生态园规划、建设、保护和管理应当坚持科学规划、严格保护、统一管理和永续利用的原则。
并列原则核对
-/
def check_75bb43cd6416_3 : Rule := ⟨.principles, "生态园规划、建设、保护和管理", "坚持", "科学规划", ["严格保护", "统一管理和永续利用"]⟩
theorem rule_75bb43cd6416_3 (e : Evidence) :
    review check_75bb43cd6416_3 e = .unmet ↔ gap check_75bb43cd6416_3 e :=
  gap_iff check_75bb43cd6416_3 e
example : tests check_75bb43cd6416_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵港市户外广告和招牌设置管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f530e8f510b0f
原文节选
第六条（节选）　设置户外广告和招牌应当符合城乡规划、城市容貌标准、安全规范的要求，
规定要求核对
-/
def check_25818a237a10_6 : Rule := ⟨.provisions, "设置户外广告和招牌", "符合", "城乡规划、城市容貌标准、安全规范的要求", []⟩
theorem rule_25818a237a10_6 (e : Evidence) :
    review check_25818a237a10_6 e = .unmet ↔ gap check_25818a237a10_6 e :=
  gap_iff check_25818a237a10_6 e
example : tests check_25818a237a10_6 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第三条（节选）　鹏山保护应当坚持科学规划、保护优先、合理开发、持续发展的原则，
并列原则核对
-/
def check_9010004980d3_3 : Rule := ⟨.principles, "鹏山保护", "坚持", "科学规划", ["保护优先", "合理开发", "持续发展"]⟩
theorem rule_9010004980d3_3 (e : Evidence) :
    review check_9010004980d3_3 e = .unmet ↔ gap check_9010004980d3_3 e :=
  gap_iff check_9010004980d3_3 e
example : tests check_9010004980d3_3 =
    [.met, .unmet, .unmet, .met, .outside, .pending, .pending] := by rfl

/- 《贵港市鹏山保护条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee2eb01863a56049d4ddb
原文节选
第二十五条（节选）　在鹏山保护范围内的旅游开发项目，应当符合鹏山保护专项规划和详细规划，
规划方案核对
-/
def check_9010004980d3_25 : Rule := ⟨.planning, "在鹏山保护范围内的旅游开发项目，", "符合", "鹏山保护专项规划和详细规划", []⟩
theorem rule_9010004980d3_25 (e : Evidence) :
    review check_9010004980d3_25 e = .unmet ↔ gap check_9010004980d3_25 e :=
  gap_iff check_9010004980d3_25 e
example : tests check_9010004980d3_25 =
    [.met, .unmet, .pending, .pending, .outside, .pending, .pending] := by rfl

end LocalLaw.Supplement
