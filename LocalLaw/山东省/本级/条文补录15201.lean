import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《山东省厂务公开条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c7dde308b9
原文节选
第四条（节选）　实行厂务公开应当遵循合法、真实、及时，维护职工合法权益和促进单位发展稳定相结合的原则。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_fedf9fe73e64_4 : Rule :=
  ⟨"实行厂务公开", "实行厂务公开", "", "遵循合法、真实、及时，维护职工合法权益和促进单位发展稳定相结合的原则", .duty⟩
theorem rule_fedf9fe73e64_4 (e : Evidence) :
    review check_fedf9fe73e64_4 e = outcome check_fedf9fe73e64_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_fedf9fe73e64_4.context = .yes ∧ e.party check_fedf9fe73e64_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fedf9fe73e64_4.action = .yes ∧ qualification check_fedf9fe73e64_4 e = .yes :=
  review_iff check_fedf9fe73e64_4 e
example : tests check_fedf9fe73e64_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省标准化条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f24f01732d4a468f396b
原文节选
第八条（节选）　标准制定应当有利于科学合理利用资源，推广科学技术成果，提高经济效益、社会效益、生态效益，对标国际标准和国内外先进标准，做到技术上先进、经济上合理，突出山东优势和特色，形成推动高质量发展的山东标准体系。
事项及完整规范内容核对·履行义务
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_9a2c971c9263_8 : Rule :=
  ⟨"标准制定", "标准制定", "", "有利于科学合理利用资源，推广科学技术成果，提高经济效益、社会效益、生态效益，对标国际标准和国内外先进标准，做到技术上先进、经济上合理，突出山东优势和特色，形成推动高质量发展的山东标准体系", .duty⟩
theorem rule_9a2c971c9263_8 (e : Evidence) :
    review check_9a2c971c9263_8 e = outcome check_9a2c971c9263_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_9a2c971c9263_8.context = .yes ∧ e.party check_9a2c971c9263_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_9a2c971c9263_8.action = .yes ∧ qualification check_9a2c971c9263_8 e = .yes :=
  review_iff check_9a2c971c9263_8 e
example : tests check_9a2c971c9263_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《山东省青岛前湾保税港区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cc6f3a0cc0
原文节选
第三十一条（节选）　保税港区内企业可以按国家有关规定在境内外发行债券、股票。
事项及完整规范内容核对·选择办理
-/
-- 主体栏为原句直接限定的对象或事项。事项本身需要符合要求时，不据此指定负责机关。
def check_39e54b726faf_31 : Rule :=
  ⟨"保税港区内企业", "保税港区内企业", "", "按国家有关规定在境内外发行债券、股票", .choice⟩
theorem rule_39e54b726faf_31 (e : Evidence) :
    review check_39e54b726faf_31 e = outcome check_39e54b726faf_31.mode true ↔ e.sameEvent = true ∧
    e.applies check_39e54b726faf_31.context = .yes ∧ e.party check_39e54b726faf_31.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_39e54b726faf_31.action = .yes ∧ qualification check_39e54b726faf_31 e = .yes :=
  review_iff check_39e54b726faf_31 e
example : tests check_39e54b726faf_31 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

end LocalLaw.Supplement
