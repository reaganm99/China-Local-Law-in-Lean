import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《眉山市三苏遗址遗迹保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016d0445ae7054f5
原文节选
第一条（节选）　为了加强对眉山市三苏遗址遗迹的保护利用，传承和弘扬三苏文化，根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《四川省〈中华人民共和国文物保护法〉实施办法》等法律、法规，结合眉山市实际，制定本条例。
并列立法目的与制定依据
-/
def check_75ab04cb9e41_1 : Rule :=
  ⟨"加强对眉山市三苏遗址遗迹的保护利用", "传承和弘扬三苏文化", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国文物保护法实施条例》《四川省〈中华人民共和国文物保护法〉实施办法》等法律、法规"), (some "结合眉山市实际")⟩
theorem rule_75ab04cb9e41_1 (e : Evidence) :
    review check_75ab04cb9e41_1 e = .allSupported ↔ aligned check_75ab04cb9e41_1 e :=
  allSupported_iff check_75ab04cb9e41_1 e
example : tests check_75ab04cb9e41_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《眉山市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80818191d60d410191defea8f72260
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场主体活力和社会创造力，推动成渝地区双城经济圈建设和成德眉资同城化发展，促进眉山经济社会高质量发展，根据国务院《优化营商环境条例》《四川省优化营商环境条例》等法律、法规，结合眉山市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3d593e3ad18e_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场主体活力和社会创造力", "推动成渝地区双城经济圈建设和成德眉资同城化发展", "促进眉山经济社会高质量发展"], (some "根据国务院《优化营商环境条例》《四川省优化营商环境条例》等法律、法规"), (some "结合眉山市实际")⟩
theorem rule_3d593e3ad18e_1 (e : Evidence) :
    review check_3d593e3ad18e_1 e = .allSupported ↔ aligned check_3d593e3ad18e_1 e :=
  allSupported_iff check_3d593e3ad18e_1 e
example : tests check_3d593e3ad18e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《眉山市农村人居环境治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047879abc789a
原文节选
第一条（节选）　为了改善农村人居环境，建设美丽宜居乡村，根据有关法律、法规的规定，结合眉山市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e94d9ca5beb4_1 : Rule :=
  ⟨"改善农村人居环境", "建设美丽宜居乡村", [], (some "根据有关法律、法规的规定"), (some "结合眉山市实际")⟩
theorem rule_e94d9ca5beb4_1 (e : Evidence) :
    review check_e94d9ca5beb4_1 e = .allSupported ↔ aligned check_e94d9ca5beb4_1 e :=
  allSupported_iff check_e94d9ca5beb4_1 e
example : tests check_e94d9ca5beb4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《眉山市地方立法条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612820a6be624c
原文节选
第一条（节选）　为了规范立法活动，确保立法质量，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和四川省有关地方性法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6fd0924362eb_1 : Rule :=
  ⟨"规范立法活动", "确保立法质量", [], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》和四川省有关地方性法规"), (some "结合本市实际")⟩
theorem rule_6fd0924362eb_1 (e : Evidence) :
    review check_6fd0924362eb_1 e = .allSupported ↔ aligned check_6fd0924362eb_1 e :=
  allSupported_iff check_6fd0924362eb_1 e
example : tests check_6fd0924362eb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《眉山市城乡规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fd70c6158
原文节选
第一条（节选）　为了加强城乡规划管理，统筹城乡建设，协调城乡空间布局，保护生态资源，改善人居环境，根据《中华人民共和国城乡规划法》《四川省城乡规划条例》《四川省人民代表大会常务委员会关于制止和查处违法建设的决定》和有关法律、法规，结合眉山市实际，制定本条例。
并列立法目的与制定依据
-/
def check_adfa622165bf_1 : Rule :=
  ⟨"加强城乡规划管理", "统筹城乡建设", ["协调城乡空间布局", "保护生态资源", "改善人居环境"], (some "根据《中华人民共和国城乡规划法》《四川省城乡规划条例》《四川省人民代表大会常务委员会关于制止和查处违法建设的决定》和有关法律、法规"), (some "结合眉山市实际")⟩
theorem rule_adfa622165bf_1 (e : Evidence) :
    review check_adfa622165bf_1 e = .allSupported ↔ aligned check_adfa622165bf_1 e :=
  allSupported_iff check_adfa622165bf_1 e
example : tests check_adfa622165bf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《眉山市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04787aa5506e1
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康和生态环境权益，推动绿色低碳发展，建设生态文明，促进经济社会高质量发展，根据《中华人民共和国生态环境法典》等有关法律法规，结合眉山市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5ab7482024a3_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康和生态环境权益", "推动绿色低碳发展", "建设生态文明", "促进经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》等有关法律法规"), (some "结合眉山市实际")⟩
theorem rule_5ab7482024a3_1 (e : Evidence) :
    review check_5ab7482024a3_1 e = .allSupported ↔ aligned check_5ab7482024a3_1 e :=
  allSupported_iff check_5ab7482024a3_1 e
example : tests check_5ab7482024a3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《眉山市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba65c68cf70167ee6caec44a98
原文节选
第一条（节选）　为了规范和加强市容和环境卫生管理，创造整洁、优美、文明、和谐的城市人居环境，根据有关法律、法规的规定，结合眉山市实际，制定本条例。
并列立法目的与制定依据
-/
def check_97d3876da6a5_1 : Rule :=
  ⟨"规范和加强市容和环境卫生管理", "创造整洁、优美、文明、和谐的城市人居环境", [], (some "根据有关法律、法规的规定"), (some "结合眉山市实际")⟩
theorem rule_97d3876da6a5_1 (e : Evidence) :
    review check_97d3876da6a5_1 e = .allSupported ↔ aligned check_97d3876da6a5_1 e :=
  allSupported_iff check_97d3876da6a5_1 e
example : tests check_97d3876da6a5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《眉山市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb401904355877a3096
原文节选
第一条（节选）　为了规范物业管理活动，维护物业管理各方的合法权益，营造和谐、安全、文明的生活和工作环境，根据《中华人民共和国民法典》《物业管理条例》和《四川省物业管理条例》等法律、法规，结合眉山市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f8d46ccd85fa_1 : Rule :=
  ⟨"规范物业管理活动", "维护物业管理各方的合法权益", ["营造和谐、安全、文明的生活和工作环境"], (some "根据《中华人民共和国民法典》《物业管理条例》和《四川省物业管理条例》等法律、法规"), (some "结合眉山市实际")⟩
theorem rule_f8d46ccd85fa_1 (e : Evidence) :
    review check_f8d46ccd85fa_1 e = .allSupported ↔ aligned check_f8d46ccd85fa_1 e :=
  allSupported_iff check_f8d46ccd85fa_1 e
example : tests check_f8d46ccd85fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《眉山市集中式饮用水水源地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a047876ad67897
原文节选
第一条（节选）　为了加强集中式饮用水水源地保护，保障饮用水安全，维护公众健康，根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《四川省饮用水水源保护管理条例》等法律、法规，结合眉山市实际，制定本条例。
并列立法目的与制定依据
-/
def check_004236776583_1 : Rule :=
  ⟨"加强集中式饮用水水源地保护", "保障饮用水安全", ["维护公众健康"], (some "根据《中华人民共和国生态环境法典》、《中华人民共和国水法》、《四川省饮用水水源保护管理条例》等法律、法规"), (some "结合眉山市实际")⟩
theorem rule_004236776583_1 (e : Evidence) :
    review check_004236776583_1 e = .allSupported ↔ aligned check_004236776583_1 e :=
  allSupported_iff check_004236776583_1 e
example : tests check_004236776583_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《眉山市黑龙滩水库保护条例》
https://flk.npc.gov.cn/detail?id=ff80818188d322d501890ba85fd65fdd
原文节选
第一条（节选）　为了加强黑龙滩水库生态环境系统保护，防止水体污染，保护水库水质，保障资源节约集约、合理高效利用，促进生态优先、绿色低碳发展，推进生态文明建设，根据有关法律、法规，结合黑龙滩水库实际，制定本条例。
并列立法目的与制定依据
-/
def check_1b8df62c3d2f_1 : Rule :=
  ⟨"加强黑龙滩水库生态环境系统保护", "防止水体污染", ["保护水库水质", "保障资源节约集约、合理高效利用", "促进生态优先、绿色低碳发展", "推进生态文明建设"], (some "根据有关法律、法规"), (some "结合黑龙滩水库实际")⟩
theorem rule_1b8df62c3d2f_1 (e : Evidence) :
    review check_1b8df62c3d2f_1 e = .allSupported ↔ aligned check_1b8df62c3d2f_1 e :=
  allSupported_iff check_1b8df62c3d2f_1 e
example : tests check_1b8df62c3d2f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
