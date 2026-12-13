import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《湖州市乡镇街道行政规范性文件备案审查规定》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197cf1bc33e771b
原文节选
第一条（节选）　为了规范和加强乡镇街道行政规范性文件备案审查工作，维护社会主义法制的统一和尊严，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》和《浙江省各级人民代表大会常务委员会规范性文件备案审查条例》，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_b1d85655ba10_1 : Rule :=
  ⟨"规范和加强乡镇街道行政规范性文件备案审查工作", "维护社会主义法制的统一和尊严", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》和《浙江省各级人民代表大会常务委员会规范性文件备案审查条例》"), (some "结合本市实际")⟩
theorem rule_b1d85655ba10_1 (e : Evidence) :
    review check_b1d85655ba10_1 e = .allSupported ↔ aligned check_b1d85655ba10_1 e :=
  allSupported_iff check_b1d85655ba10_1 e
example : tests check_b1d85655ba10_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖州市农贸市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196c881129e4f90
原文节选
第一条（节选）　为了加强农贸市场管理，维护农贸市场秩序，提高农贸市场服务水平，更好满足人民群众生活需要，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c6dcdc1f69a7_1 : Rule :=
  ⟨"加强农贸市场管理", "维护农贸市场秩序", ["提高农贸市场服务水平", "更好满足人民群众生活需要"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c6dcdc1f69a7_1 (e : Evidence) :
    review check_c6dcdc1f69a7_1 e = .allSupported ↔ aligned check_c6dcdc1f69a7_1 e :=
  allSupported_iff check_c6dcdc1f69a7_1 e
example : tests check_c6dcdc1f69a7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80808174bf97d20174cd5eddab0833
原文节选
第一条（节选）　为了规范地方立法活动，完善地方立法程序，提高地方立法质量，发挥立法的引领和推动作用，根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_1a654801c6bd_1 : Rule :=
  ⟨"规范地方立法活动", "完善地方立法程序", ["提高地方立法质量", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》和《浙江省地方立法条例》"), (some "结合本市实际")⟩
theorem rule_1a654801c6bd_1 (e : Evidence) :
    review check_1a654801c6bd_1 e = .allSupported ↔ aligned check_1a654801c6bd_1 e :=
  allSupported_iff check_1a654801c6bd_1 e
example : tests check_1a654801c6bd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖州市城乡社区体育健身设施管理规定》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196578ef30e5675
原文节选
第一条（节选）　为了加强城乡社区体育健身设施管理，更好满足群众体育健身活动需要，根据《中华人民共和国体育法》《公共文化体育设施条例》《浙江省全民健身条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_62ccfc1bdc97_1 : Rule :=
  ⟨"加强城乡社区体育健身设施管理", "更好满足群众体育健身活动需要", [], (some "根据《中华人民共和国体育法》《公共文化体育设施条例》《浙江省全民健身条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_62ccfc1bdc97_1 (e : Evidence) :
    review check_62ccfc1bdc97_1 e = .allSupported ↔ aligned check_62ccfc1bdc97_1 e :=
  allSupported_iff check_62ccfc1bdc97_1 e
example : tests check_62ccfc1bdc97_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖州市大气污染防治规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06b28a66c329e
原文节选
第一条（节选）　为了持续改善大气环境质量，防治大气污染，保障公众健康，高质量发展建设生态文明典范城市，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_7dcdbfa21c99_1 : Rule :=
  ⟨"持续改善大气环境质量", "防治大气污染", ["保障公众健康", "高质量发展建设生态文明典范城市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7dcdbfa21c99_1 (e : Evidence) :
    review check_7dcdbfa21c99_1 e = .allSupported ↔ aligned check_7dcdbfa21c99_1 e :=
  allSupported_iff check_7dcdbfa21c99_1 e
example : tests check_7dcdbfa21c99_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖州市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b2975734178
原文节选
第一条（节选）　为了加强市容和环境卫生管理，创造整洁、优美的城市环境，提升生活品质，根据《城市市容和环境卫生管理条例》《浙江省城市市容和环境卫生管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_772446791586_1 : Rule :=
  ⟨"加强市容和环境卫生管理", "创造整洁、优美的城市环境", ["提升生活品质"], (some "根据《城市市容和环境卫生管理条例》《浙江省城市市容和环境卫生管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_772446791586_1 (e : Evidence) :
    review check_772446791586_1 e = .allSupported ↔ aligned check_772446791586_1 e :=
  allSupported_iff check_772446791586_1 e
example : tests check_772446791586_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖州市桑基鱼塘系统保护规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018cd8aebefc6610
原文节选
第一条（节选）　为了加强对桑基鱼塘系统的保护，促进农业文化传承、农业生态保护和农业可持续发展，根据有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_84f01610e703_1 : Rule :=
  ⟨"加强对桑基鱼塘系统的保护", "促进农业文化传承、农业生态保护和农业可持续发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_84f01610e703_1 (e : Evidence) :
    review check_84f01610e703_1 e = .allSupported ↔ aligned check_84f01610e703_1 e :=
  allSupported_iff check_84f01610e703_1 e
example : tests check_84f01610e703_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖州市湖笔保护和发展条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001881ea3d08156ea
原文节选
第一条（节选）　为了加强湖笔制作技艺的保护和传承，促进湖笔产业高质量发展，弘扬湖笔文化，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c360b4b296aa_1 : Rule :=
  ⟨"加强湖笔制作技艺的保护和传承", "促进湖笔产业高质量发展", ["弘扬湖笔文化"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_c360b4b296aa_1 (e : Evidence) :
    review check_c360b4b296aa_1 e = .allSupported ↔ aligned check_c360b4b296aa_1 e :=
  allSupported_iff check_c360b4b296aa_1 e
example : tests check_c360b4b296aa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖州市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dcdfc1fea2f4a
原文节选
第一条（节选）　为了规范物业管理活动，维护业主、物业服务人和其他当事人的合法权益，营造美好宜居环境，推进社区治理现代化，根据《中华人民共和国民法典》《物业管理条例》和《浙江省物业管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4b20664d0edc_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主、物业服务人和其他当事人的合法权益", ["营造美好宜居环境", "推进社区治理现代化"], (some "根据《中华人民共和国民法典》《物业管理条例》和《浙江省物业管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_4b20664d0edc_1 (e : Evidence) :
    review check_4b20664d0edc_1 e = .allSupported ↔ aligned check_4b20664d0edc_1 e :=
  allSupported_iff check_4b20664d0edc_1 e
example : tests check_4b20664d0edc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖州市电梯使用安全条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a0163fc5986ce713e
原文节选
第一条（节选）　为了加强电梯使用安全工作，预防和减少电梯事故，保障人身和财产安全，促进经济社会发展，根据《中华人民共和国特种设备安全法》《浙江省特种设备安全管理条例》和有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f53673ae11d6_1 : Rule :=
  ⟨"加强电梯使用安全工作", "预防和减少电梯事故", ["保障人身和财产安全", "促进经济社会发展"], (some "根据《中华人民共和国特种设备安全法》《浙江省特种设备安全管理条例》和有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f53673ae11d6_1 (e : Evidence) :
    review check_f53673ae11d6_1 e = .allSupported ↔ aligned check_f53673ae11d6_1 e :=
  allSupported_iff check_f53673ae11d6_1 e
example : tests check_f53673ae11d6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖州市绿色航运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06b28f72e4168
原文节选
第一条（节选）　为了防治船舶及其作业活动污染，推进航运绿色低碳发展，高质量发展建设生态文明典范城市，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_52f1fd04151d_1 : Rule :=
  ⟨"防治船舶及其作业活动污染", "推进航运绿色低碳发展", ["高质量发展建设生态文明典范城市"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_52f1fd04151d_1 (e : Evidence) :
    review check_52f1fd04151d_1 e = .allSupported ↔ aligned check_52f1fd04151d_1 e :=
  allSupported_iff check_52f1fd04151d_1 e
example : tests check_52f1fd04151d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖州市车辆停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818ba42296018bd0e981403c2f
原文节选
第一条（节选）　为了加强车辆停放管理，改善城市人居环境，提高城市治理现代化水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_613df14624c2_1 : Rule :=
  ⟨"加强车辆停放管理", "改善城市人居环境", ["提高城市治理现代化水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_613df14624c2_1 (e : Evidence) :
    review check_613df14624c2_1 e = .allSupported ↔ aligned check_613df14624c2_1 e :=
  allSupported_iff check_613df14624c2_1 e
example : tests check_613df14624c2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《湖州市预防和化解矛盾纠纷条例》
https://flk.npc.gov.cn/detail?id=ff8081817a388fca017a5ff111652523
原文节选
第一条（节选）　为了推进预防和化解矛盾纠纷工作，保障群众合法权益，提高社会治理现代化水平，维护社会和谐稳定，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_eaa655a05615_1 : Rule :=
  ⟨"推进预防和化解矛盾纠纷工作", "保障群众合法权益", ["提高社会治理现代化水平", "维护社会和谐稳定"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_eaa655a05615_1 (e : Evidence) :
    review check_eaa655a05615_1 e = .allSupported ↔ aligned check_eaa655a05615_1 e :=
  allSupported_iff check_eaa655a05615_1 e
example : tests check_eaa655a05615_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
