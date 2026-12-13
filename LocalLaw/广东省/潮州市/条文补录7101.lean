import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《潮州市促进茶产业高质量发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967fae3a6b3ad4
原文节选
第一条（节选）　为了促进茶产业提质增效，推动茶产业高质量发展，根据《中华人民共和国农业法》《中华人民共和国乡村振兴促进法》《中华人民共和国食品安全法》《中华人民共和国农产品质量安全法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_11821b26a3c3_1 : Rule :=
  ⟨"促进茶产业提质增效", "推动茶产业高质量发展", [], (some "根据《中华人民共和国农业法》《中华人民共和国乡村振兴促进法》《中华人民共和国食品安全法》《中华人民共和国农产品质量安全法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_11821b26a3c3_1 (e : Evidence) :
    review check_11821b26a3c3_1 e = .allSupported ↔ aligned check_11821b26a3c3_1 e :=
  allSupported_iff check_11821b26a3c3_1 e
example : tests check_11821b26a3c3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潮州市凤凰山区域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176930eae9f22eb
原文节选
第一条（节选）　为了加强凤凰山区域生态环境的保护，促进生态文明建设，实现经济社会可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国森林法》《中华人民共和国农业法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fcdadaa00a97_1 : Rule :=
  ⟨"加强凤凰山区域生态环境的保护", "促进生态文明建设", ["实现经济社会可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国森林法》《中华人民共和国农业法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_fcdadaa00a97_1 (e : Evidence) :
    review check_fcdadaa00a97_1 e = .allSupported ↔ aligned check_fcdadaa00a97_1 e :=
  allSupported_iff check_fcdadaa00a97_1 e
example : tests check_fcdadaa00a97_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潮州市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff80818191d6169401921cebf6d33aee
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，发挥立法的引领和推动作用，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_03071e0ac407_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等法律法规"), (some "结合本市实际")⟩
theorem rule_03071e0ac407_1 (e : Evidence) :
    review check_03071e0ac407_1 e = .allSupported ↔ aligned check_03071e0ac407_1 e :=
  allSupported_iff check_03071e0ac407_1 e
example : tests check_03071e0ac407_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潮州市历史文化名城保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf065401a21039c7b17ebb
原文节选
第一条（节选）　为了加强本市历史文化名城的保护与管理，继承和保护优秀历史文化遗产，促进城乡建设和社会文化协调发展，根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c36883064121_1 : Rule :=
  ⟨"加强本市历史文化名城的保护与管理", "继承和保护优秀历史文化遗产", ["促进城乡建设和社会文化协调发展"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国文物保护法》《历史文化名城名镇名村保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_c36883064121_1 (e : Evidence) :
    review check_c36883064121_1 e = .allSupported ↔ aligned check_c36883064121_1 e :=
  allSupported_iff check_c36883064121_1 e
example : tests check_c36883064121_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潮州市古茶树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a6ec9bec538c8
原文节选
第一条（节选）　为了加强古茶树保护管理，促进古茶树资源合理开发利用，根据《中华人民共和国森林法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c1244ccf90f3_1 : Rule :=
  ⟨"加强古茶树保护管理", "促进古茶树资源合理开发利用", [], (some "根据《中华人民共和国森林法》等法律法规"), (some "结合本市实际")⟩
theorem rule_c1244ccf90f3_1 (e : Evidence) :
    review check_c1244ccf90f3_1 e = .allSupported ↔ aligned check_c1244ccf90f3_1 e :=
  allSupported_iff check_c1244ccf90f3_1 e
example : tests check_c1244ccf90f3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潮州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf000801a2068e9d027a74
原文节选
第一条（节选）　为了加强城市市容和环境卫生管理，创造整洁、优美、文明的城市环境，根据《城市市容和环境卫生管理条例》和有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_33d3ab6c70fc_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "创造整洁、优美、文明的城市环境", [], (some "根据《城市市容和环境卫生管理条例》和有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_33d3ab6c70fc_1 (e : Evidence) :
    review check_33d3ab6c70fc_1 e = .allSupported ↔ aligned check_33d3ab6c70fc_1 e :=
  allSupported_iff check_33d3ab6c70fc_1 e
example : tests check_33d3ab6c70fc_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潮州市工艺美术保护与促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e957ed8c03676
原文节选
第一条（节选）　为了加强工艺美术保护和促进工作，推动工艺美术事业的繁荣与发展，根据《传统工艺美术保护条例》和有关法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_bf899bf67042_1 : Rule :=
  ⟨"加强工艺美术保护和促进工作", "推动工艺美术事业的繁荣与发展", [], (some "根据《传统工艺美术保护条例》和有关法规规定"), (some "结合本市实际")⟩
theorem rule_bf899bf67042_1 (e : Evidence) :
    review check_bf899bf67042_1 e = .allSupported ↔ aligned check_bf899bf67042_1 e :=
  allSupported_iff check_bf899bf67042_1 e
example : tests check_bf899bf67042_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潮州市志愿服务促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019bde4a8dbb6618
原文节选
第一条（节选）　为了保障志愿者、志愿服务组织和志愿服务对象的合法权益，鼓励和规范志愿服务活动，发展志愿服务事业，弘扬奉献、友爱、互助、进步的志愿服务精神，推动志愿服务事业高质量发展，培育和践行社会主义核心价值观，促进社会文明进步，根据《志愿服务条例》《广东省志愿服务条例》等相关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_5a4520f509c9_1 : Rule :=
  ⟨"保障志愿者、志愿服务组织和志愿服务对象的合法权益", "鼓励和规范志愿服务活动", ["发展志愿服务事业", "弘扬奉献、友爱、互助、进步的志愿服务精神", "推动志愿服务事业高质量发展", "培育和践行社会主义核心价值观", "促进社会文明进步"], (some "根据《志愿服务条例》《广东省志愿服务条例》等相关法律、法规"), (some "结合本市实际")⟩
theorem rule_5a4520f509c9_1 (e : Evidence) :
    review check_5a4520f509c9_1 e = .allSupported ↔ aligned check_5a4520f509c9_1 e :=
  allSupported_iff check_5a4520f509c9_1 e
example : tests check_5a4520f509c9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潮州市扬尘污染防治条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba681ce0d40168832621da18ac
原文节选
第一条（节选）　为了有效防治扬尘污染，保护和改善大气环境，保障公众健康，促进经济社会的可持续发展，根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_d550d5eb17b2_1 : Rule :=
  ⟨"有效防治扬尘污染", "保护和改善大气环境", ["保障公众健康", "促进经济社会的可持续发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国大气污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_d550d5eb17b2_1 (e : Evidence) :
    review check_d550d5eb17b2_1 e = .allSupported ↔ aligned check_d550d5eb17b2_1 e :=
  allSupported_iff check_d550d5eb17b2_1 e
example : tests check_d550d5eb17b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潮州市文化旅游促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d3bc018f4d0de1a674ed
原文节选
第一条（节选）　为了推进文化和旅游深度融合，促进文旅经济高质量发展，建设文化旅游城市，根据《中华人民共和国旅游法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2b4f352f131a_1 : Rule :=
  ⟨"推进文化和旅游深度融合", "促进文旅经济高质量发展", ["建设文化旅游城市"], (some "根据《中华人民共和国旅游法》等法律法规"), (some "结合本市实际")⟩
theorem rule_2b4f352f131a_1 (e : Evidence) :
    review check_2b4f352f131a_1 e = .allSupported ↔ aligned check_2b4f352f131a_1 e :=
  allSupported_iff check_2b4f352f131a_1 e
example : tests check_2b4f352f131a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潮州市电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0173effc20673ddc
原文节选
第一条（节选）　为了加强电力设施的建设与保护，维护公共安全，促进经济社会发展，根据《中华人民共和国电力法》《电力设施保护条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_741c424fed92_1 : Rule :=
  ⟨"加强电力设施的建设与保护", "维护公共安全", ["促进经济社会发展"], (some "根据《中华人民共和国电力法》《电力设施保护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_741c424fed92_1 (e : Evidence) :
    review check_741c424fed92_1 e = .allSupported ↔ aligned check_741c424fed92_1 e :=
  allSupported_iff check_741c424fed92_1 e
example : tests check_741c424fed92_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潮州市畲族文化保护条例》
https://flk.npc.gov.cn/detail?id=ff808181791b8077017979e0bd823b02
原文节选
第一条（节选）　为了继承和弘扬中华民族优秀传统文化，加强畲族文化的保护、传承和发展，根据《中华人民共和国非物质文化遗产法》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_87f4c2b0d161_1 : Rule :=
  ⟨"继承和弘扬中华民族优秀传统文化", "加强畲族文化的保护、传承和发展", [], (some "根据《中华人民共和国非物质文化遗产法》等法律、法规"), (some "结合本市实际")⟩
theorem rule_87f4c2b0d161_1 (e : Evidence) :
    review check_87f4c2b0d161_1 e = .allSupported ↔ aligned check_87f4c2b0d161_1 e :=
  allSupported_iff check_87f4c2b0d161_1 e
example : tests check_87f4c2b0d161_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潮州市红色文化资源保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9b80017e958986fe36b8
原文节选
第一条（节选）　为了加强红色文化资源的保护、管理和利用，传承红色基因和弘扬革命精神，培育和践行社会主义核心价值观，根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》《烈士褒扬条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_c27a8ab3f674_1 : Rule :=
  ⟨"加强红色文化资源的保护、管理和利用", "传承红色基因和弘扬革命精神", ["培育和践行社会主义核心价值观"], (some "根据《中华人民共和国文物保护法》《中华人民共和国英雄烈士保护法》《烈士褒扬条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_c27a8ab3f674_1 (e : Evidence) :
    review check_c27a8ab3f674_1 e = .allSupported ↔ aligned check_c27a8ab3f674_1 e :=
  allSupported_iff check_c27a8ab3f674_1 e
example : tests check_c27a8ab3f674_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潮州市韩江流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016be029219731f7
原文节选
第一条（节选）　为了加强本市韩江流域水环境保护，防治水污染，推进生态文明建设，促进经济社会与环境协调发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2c098f55f5e7_1 : Rule :=
  ⟨"加强本市韩江流域水环境保护", "防治水污染", ["推进生态文明建设", "促进经济社会与环境协调发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_2c098f55f5e7_1 (e : Evidence) :
    review check_2c098f55f5e7_1 e = .allSupported ↔ aligned check_2c098f55f5e7_1 e :=
  allSupported_iff check_2c098f55f5e7_1 e
example : tests check_2c098f55f5e7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《潮州市黄冈河流域水环境保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016be02e630a3242
原文节选
第一条（节选）　为了加强本市黄冈河流域水环境保护，防治水污染，推进生态文明建设，促进经济社会与环境协调发展，根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e2c06bf84c40_1 : Rule :=
  ⟨"加强本市黄冈河流域水环境保护", "防治水污染", ["推进生态文明建设", "促进经济社会与环境协调发展"], (some "根据《中华人民共和国环境保护法》《中华人民共和国水污染防治法》等法律法规"), (some "结合本市实际")⟩
theorem rule_e2c06bf84c40_1 (e : Evidence) :
    review check_e2c06bf84c40_1 e = .allSupported ↔ aligned check_e2c06bf84c40_1 e :=
  allSupported_iff check_e2c06bf84c40_1 e
example : tests check_e2c06bf84c40_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
