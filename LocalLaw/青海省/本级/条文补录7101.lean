import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《青海湖景区管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410c024d76436
原文节选
第一条（节选）　为了加强青海湖景区管理，严格保护和合理利用青海湖景区资源，根据国务院《风景名胜区条例》和有关法律、行政法规的规定，结合青海湖景区实际，制定本条例。
并列立法目的与制定依据
-/
def check_ca7e241896f9_1 : Rule :=
  ⟨"加强青海湖景区管理", "严格保护和合理利用青海湖景区资源", [], (some "根据国务院《风景名胜区条例》和有关法律、行政法规的规定"), (some "结合青海湖景区实际")⟩
theorem rule_ca7e241896f9_1 (e : Evidence) :
    review check_ca7e241896f9_1 e = .allSupported ↔ aligned check_ca7e241896f9_1 e :=
  allSupported_iff check_ca7e241896f9_1 e
example : tests check_ca7e241896f9_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海湖流域生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f99c0017e999ff926494f
原文节选
第一条（节选）　为了保护青海湖流域生态环境和自然资源，促进生态与经济和社会的协调发展，根据有关法律、行政法规，制定本条例。
并列立法目的与制定依据
-/
def check_4ca40e61779d_1 : Rule :=
  ⟨"保护青海湖流域生态环境和自然资源", "促进生态与经济和社会的协调发展", [], (some "根据有关法律、行政法规"), none⟩
theorem rule_4ca40e61779d_1 (e : Evidence) :
    review check_4ca40e61779d_1 e = .allSupported ↔ aligned check_4ca40e61779d_1 e :=
  allSupported_iff check_4ca40e61779d_1 e
example : tests check_4ca40e61779d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .allSupported, .allSupported] := by rfl

/- 《青海省专利促进与保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe30df340eb1
原文节选
第一条（节选）　为了鼓励发明创造，保护专利权人的合法权益，推动专利运用，培育新质生产力，促进科学技术进步和经济社会高质量发展，根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_aeb4c8f906f4_1 : Rule :=
  ⟨"鼓励发明创造", "保护专利权人的合法权益", ["推动专利运用", "培育新质生产力", "促进科学技术进步和经济社会高质量发展"], (some "根据《中华人民共和国专利法》、《中华人民共和国专利法实施细则》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_aeb4c8f906f4_1 (e : Evidence) :
    review check_aeb4c8f906f4_1 e = .allSupported ↔ aligned check_aeb4c8f906f4_1 e :=
  allSupported_iff check_aeb4c8f906f4_1 e
example : tests check_aeb4c8f906f4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省乡、民族乡、镇人民代表大会工作条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332e1f24a0f63
原文节选
第一条（节选）　为了规范乡、民族乡、镇人民代表大会的工作，推动乡镇人大建设，完善人民代表大会制度，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9b97a36c3f65_1 : Rule :=
  ⟨"规范乡、民族乡、镇人民代表大会的工作", "推动乡镇人大建设", ["完善人民代表大会制度"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》和《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的有关规定"), (some "结合本省实际")⟩
theorem rule_9b97a36c3f65_1 (e : Evidence) :
    review check_9b97a36c3f65_1 e = .allSupported ↔ aligned check_9b97a36c3f65_1 e :=
  allSupported_iff check_9b97a36c3f65_1 e
example : tests check_9b97a36c3f65_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b6ec2bd640847
原文节选
第一条（节选）　为了全面实施乡村振兴战略，促进农业全面升级、农村全面进步、农民全面发展，加快农业农村现代化，根据《中华人民共和国乡村振兴促进法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_442e73224606_1 : Rule :=
  ⟨"全面实施乡村振兴战略", "促进农业全面升级、农村全面进步、农民全面发展", ["加快农业农村现代化"], (some "根据《中华人民共和国乡村振兴促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_442e73224606_1 (e : Evidence) :
    review check_442e73224606_1 e = .allSupported ↔ aligned check_442e73224606_1 e :=
  allSupported_iff check_442e73224606_1 e
example : tests check_442e73224606_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省人大常委会关于预算审查前听取省人大代表和社会各界意见建议的若干规定》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612801801142fb
原文节选
第一条（节选）　为提高预算审查监督工作实效，提升预算编制的民主化、公开化、透明化、科学化水平，保障省人大代表和社会各界对预算工作的知情权、参与权和监督权，健全完善全面规范、公开透明的预算制度，根据《中华人民共和国各级人民代表大会常务委员会监督法》、《中华人民共和国预算法》等法律，结合工作实际，制定本规定。
并列立法目的与制定依据
-/
def check_534bc7be58d3_1 : Rule :=
  ⟨"提高预算审查监督工作实效", "提升预算编制的民主化、公开化、透明化、科学化水平", ["保障省人大代表和社会各界对预算工作的知情权、参与权和监督权", "健全完善全面规范、公开透明的预算制度"], (some "根据《中华人民共和国各级人民代表大会常务委员会监督法》、《中华人民共和国预算法》等法律"), (some "结合工作实际")⟩
theorem rule_534bc7be58d3_1 (e : Evidence) :
    review check_534bc7be58d3_1 e = .allSupported ↔ aligned check_534bc7be58d3_1 e :=
  allSupported_iff check_534bc7be58d3_1 e
example : tests check_534bc7be58d3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省人大常委会同省人民代表大会代表的联系办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f567923599
原文节选
第一条（节选）　为了加强同省人民代表大会代表的联系，保证代表依法履行职责，充分发挥代表的作用，根据地方组织法的有关规定，结合我省实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_aab7dead4818_1 : Rule :=
  ⟨"加强同省人民代表大会代表的联系", "保证代表依法履行职责", ["充分发挥代表的作用"], (some "根据地方组织法的有关规定"), (some "结合我省实际情况")⟩
theorem rule_aab7dead4818_1 (e : Evidence) :
    review check_aab7dead4818_1 e = .allSupported ↔ aligned check_aab7dead4818_1 e :=
  allSupported_iff check_aab7dead4818_1 e
example : tests check_aab7dead4818_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87d3e7c61656
原文节选
第一条（节选）　为了规范省人民代表大会及其常务委员会的立法活动，提高立法质量，发挥立法的引领和推动作用，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等法律的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e847b4816944_1 : Rule :=
  ⟨"规范省人民代表大会及其常务委员会的立法活动", "提高立法质量", ["发挥立法的引领和推动作用"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国立法法》等法律的规定"), (some "结合本省实际")⟩
theorem rule_e847b4816944_1 (e : Evidence) :
    review check_e847b4816944_1 e = .allSupported ↔ aligned check_e847b4816944_1 e :=
  allSupported_iff check_e847b4816944_1 e
example : tests check_e847b4816944_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省人民代表大会常务委员会讨论决定重大事项的规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128930bd749a4
原文节选
第一条（节选）　为保障省人民代表大会常务委员会（以下简称省人大常委会）依法行使讨论、决定重大事项的职权，促进重大决策科学化、民主化、法治化，根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律的规定，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_cd7700c51e5c_1 : Rule :=
  ⟨"保障省人民代表大会常务委员会（以下简称省人大常委会）依法行使讨论、决定重大事项的职权", "促进重大决策科学化、民主化、法治化", [], (some "根据《中华人民共和国宪法》《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律的规定"), (some "结合本省实际")⟩
theorem rule_cd7700c51e5c_1 (e : Evidence) :
    review check_cd7700c51e5c_1 e = .allSupported ↔ aligned check_cd7700c51e5c_1 e :=
  allSupported_iff check_cd7700c51e5c_1 e
example : tests check_cd7700c51e5c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819228918701926f5dbbc170a4
原文节选
第一条（节选）　为了健全省人民代表大会常务委员会（以下简称常务委员会）的议事程序，保障和规范其行使职权，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关规定，结合常务委员会工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_e2000a668a9f_1 : Rule :=
  ⟨"健全省人民代表大会常务委员会（以下简称常务委员会）的议事程序", "保障和规范其行使职权", [], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》等有关规定"), (some "结合常务委员会工作实际")⟩
theorem rule_e2000a668a9f_1 (e : Evidence) :
    review check_e2000a668a9f_1 e = .allSupported ↔ aligned check_e2000a668a9f_1 e :=
  allSupported_iff check_e2000a668a9f_1 e
example : tests check_e2000a668a9f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901959303145c626e
原文节选
第一条（节选）　为了保障省人民代表大会依法行使职权，规范议事内容和程序，提高议事质量和效率，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律，结合省人民代表大会的实际，制定本规则。
并列立法目的与制定依据
-/
def check_b84ce2eb02a2_1 : Rule :=
  ⟨"保障省人民代表大会依法行使职权", "规范议事内容和程序", ["提高议事质量和效率"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会选举法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》等有关法律"), (some "结合省人民代表大会的实际")⟩
theorem rule_b84ce2eb02a2_1 (e : Evidence) :
    review check_b84ce2eb02a2_1 e = .allSupported ↔ aligned check_b84ce2eb02a2_1 e :=
  allSupported_iff check_b84ce2eb02a2_1 e
example : tests check_b84ce2eb02a2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省人民调解工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe01143f19
原文节选
第一条（节选）　为了规范人民调解工作，提高人民调解质量，维护社会稳定，建设社会主义和谐社会，根据宪法和有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b40bb51e2733_1 : Rule :=
  ⟨"规范人民调解工作", "提高人民调解质量", ["维护社会稳定", "建设社会主义和谐社会"], (some "根据宪法和有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_b40bb51e2733_1 (e : Evidence) :
    review check_b40bb51e2733_1 e = .allSupported ↔ aligned check_b40bb51e2733_1 e :=
  allSupported_iff check_b40bb51e2733_1 e
example : tests check_b40bb51e2733_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280056e541a6
原文节选
第一条（节选）　为了保障职工依法行使民主管理权利，构建和谐的劳动关系，促进企业健康发展，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_33061315807e_1 : Rule :=
  ⟨"保障职工依法行使民主管理权利", "构建和谐的劳动关系", ["促进企业健康发展"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_33061315807e_1 (e : Evidence) :
    review check_33061315807e_1 e = .allSupported ↔ aligned check_33061315807e_1 e :=
  allSupported_iff check_33061315807e_1 e
example : tests check_33061315807e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3cb86b0222
原文节选
第一条（节选）　为了持续优化营商环境，维护市场主体合法权益，激发市场活力，推动高质量发展，根据国务院《优化营商环境条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b0874dab98fa_1 : Rule :=
  ⟨"持续优化营商环境", "维护市场主体合法权益", ["激发市场活力", "推动高质量发展"], (some "根据国务院《优化营商环境条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b0874dab98fa_1 (e : Evidence) :
    review check_b0874dab98fa_1 e = .allSupported ↔ aligned check_b0874dab98fa_1 e :=
  allSupported_iff check_b0874dab98fa_1 e
example : tests check_b0874dab98fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省促进民族团结进步条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a4358dd24015d
原文节选
第一条（节选）　为了巩固和发展平等团结互助和谐的社会主义民族关系，促进民族团结进步事业，根据《中华人民共和国宪法》《中华人民共和国民族区域自治法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6692b44af5fb_1 : Rule :=
  ⟨"巩固和发展平等团结互助和谐的社会主义民族关系", "促进民族团结进步事业", [], (some "根据《中华人民共和国宪法》《中华人民共和国民族区域自治法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6692b44af5fb_1 (e : Evidence) :
    review check_6692b44af5fb_1 e = .allSupported ↔ aligned check_6692b44af5fb_1 e :=
  allSupported_iff check_6692b44af5fb_1 e
example : tests check_6692b44af5fb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=ff8080817321d556017332d885490f46
原文节选
第一条（节选）　为了实施创新驱动发展战略，促进科技成果转化，规范科技成果转化活动，推动经济建设和社会发展，根据《中华人民共和国促进科技成果转化法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_ea0b539ec18d_1 : Rule :=
  ⟨"实施创新驱动发展战略", "促进科技成果转化", ["规范科技成果转化活动", "推动经济建设和社会发展"], (some "根据《中华人民共和国促进科技成果转化法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_ea0b539ec18d_1 (e : Evidence) :
    review check_ea0b539ec18d_1 e = .allSupported ↔ aligned check_ea0b539ec18d_1 e :=
  allSupported_iff check_ea0b539ec18d_1 e
example : tests check_ea0b539ec18d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省全民健身条例》
https://flk.npc.gov.cn/detail?id=ff808181857bca5e01859b018f5359d8
原文节选
第一条（节选）　为了实施全民健身国家战略，促进高原体育强省和健康青海建设，保障公民在全民健身活动中的合法权益，提高公民身体素质和健康水平，根据《中华人民共和国体育法》《全民健身条例》《公共文化体育设施条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_525242599ec7_1 : Rule :=
  ⟨"实施全民健身国家战略", "促进高原体育强省和健康青海建设", ["保障公民在全民健身活动中的合法权益", "提高公民身体素质和健康水平"], (some "根据《中华人民共和国体育法》《全民健身条例》《公共文化体育设施条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_525242599ec7_1 (e : Evidence) :
    review check_525242599ec7_1 e = .allSupported ↔ aligned check_525242599ec7_1 e :=
  allSupported_iff check_525242599ec7_1 e
example : tests check_525242599ec7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省公共信用信息条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178f397cf4f3ad7
原文节选
第一条（节选）　为了规范公共信用信息的归集、开放和使用，保障信息主体合法权益，推进社会信用体系建设，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5798ff94b3e4_1 : Rule :=
  ⟨"规范公共信用信息的归集、开放和使用", "保障信息主体合法权益", ["推进社会信用体系建设"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5798ff94b3e4_1 (e : Evidence) :
    review check_5798ff94b3e4_1 e = .allSupported ↔ aligned check_5798ff94b3e4_1 e :=
  allSupported_iff check_5798ff94b3e4_1 e
example : tests check_5798ff94b3e4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省公路路政条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ae5084b4dfc
原文节选
第一条（节选）　为了加强公路保护，保障公路完好、安全和畅通，根据《中华人民共和国公路法》《公路安全保护条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_15f3f914075c_1 : Rule :=
  ⟨"加强公路保护", "保障公路完好、安全和畅通", [], (some "根据《中华人民共和国公路法》《公路安全保护条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_15f3f914075c_1 (e : Evidence) :
    review check_15f3f914075c_1 e = .allSupported ↔ aligned check_15f3f914075c_1 e :=
  allSupported_iff check_15f3f914075c_1 e
example : tests check_15f3f914075c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612863e6a922e3
原文节选
第一条（节选）　为了规范农业机械管理，维护农业机械生产者、经营者和使用者的合法权益，加快农业机械化进程，促进农村牧区经济发展，根据《中华人民共和国农业机械化促进法》等法律和行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1da674b2f354_1 : Rule :=
  ⟨"规范农业机械管理", "维护农业机械生产者、经营者和使用者的合法权益", ["加快农业机械化进程", "促进农村牧区经济发展"], (some "根据《中华人民共和国农业机械化促进法》等法律和行政法规的规定"), (some "结合本省实际")⟩
theorem rule_1da674b2f354_1 (e : Evidence) :
    review check_1da674b2f354_1 e = .allSupported ↔ aligned check_1da674b2f354_1 e :=
  allSupported_iff check_1da674b2f354_1 e
example : tests check_1da674b2f354_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省劳动保障监察条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741063653960fa
原文节选
第一条（节选）　为规范和加强劳动保障监察工作，维护劳动者合法权益，促进经济发展与社会和谐，根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》和国务院《劳动保障监察条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_8f6298c8bfef_1 : Rule :=
  ⟨"规范和加强劳动保障监察工作", "维护劳动者合法权益", ["促进经济发展与社会和谐"], (some "根据《中华人民共和国劳动法》、《中华人民共和国劳动合同法》和国务院《劳动保障监察条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_8f6298c8bfef_1 (e : Evidence) :
    review check_8f6298c8bfef_1 e = .allSupported ↔ aligned check_8f6298c8bfef_1 e :=
  allSupported_iff check_8f6298c8bfef_1 e
example : tests check_8f6298c8bfef_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省县级以上人民代表大会代表议案暨代表建议、批评和意见的规定》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f99c61ec6
原文节选
第一条（节选）　为了保障本省县级以上地方各级人民代表大会依法行使提出议案、建议、批评和意见的权利，做好代表议案暨代表建议、批评和意见的办理工作，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的规定，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_19b73bc83fbb_1 : Rule :=
  ⟨"保障本省县级以上地方各级人民代表大会依法行使提出议案、建议、批评和意见的权利", "做好代表议案暨代表建议、批评和意见的办理工作", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国全国人民代表大会和地方各级人民代表大会代表法》的规定"), (some "结合本省实际")⟩
theorem rule_19b73bc83fbb_1 (e : Evidence) :
    review check_19b73bc83fbb_1 e = .allSupported ↔ aligned check_19b73bc83fbb_1 e :=
  allSupported_iff check_19b73bc83fbb_1 e
example : tests check_19b73bc83fbb_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=ff8081817e8f9846017e9a6721d972e2
原文节选
第一条（节选）　为了加强司法鉴定管理，规范司法鉴定活动，维护司法公正，根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_10e746c3e530_1 : Rule :=
  ⟨"加强司法鉴定管理", "规范司法鉴定活动", ["维护司法公正"], (some "根据《全国人民代表大会常务委员会关于司法鉴定管理问题的决定》和有关法律"), (some "结合本省实际")⟩
theorem rule_10e746c3e530_1 (e : Evidence) :
    review check_10e746c3e530_1 e = .allSupported ↔ aligned check_10e746c3e530_1 e :=
  allSupported_iff check_10e746c3e530_1 e
example : tests check_10e746c3e530_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f62a5e45c66
原文节选
第一条（节选）　为了规范和加强规范性文件备案审查工作，维护宪法、法律权威，根据宪法、《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_b29b9a103b77_1 : Rule :=
  ⟨"规范和加强规范性文件备案审查工作", "维护宪法、法律权威", [], (some "根据宪法、《中华人民共和国立法法》《中华人民共和国各级人民代表大会常务委员会监督法》等法律和《全国人民代表大会常务委员会关于完善和加强备案审查制度的决定》"), (some "结合本省实际")⟩
theorem rule_b29b9a103b77_1 (e : Evidence) :
    review check_b29b9a103b77_1 e = .allSupported ↔ aligned check_b29b9a103b77_1 e :=
  allSupported_iff check_b29b9a103b77_1 e
example : tests check_b29b9a103b77_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a3d21a92705c3
原文节选
第一条（节选）　为了规范国有土地上房屋征收与补偿活动，维护公共利益，保障被征收房屋所有权人（以下简称被征收人）的合法权益，根据《中华人民共和国民法典》《国有土地上房屋征收与补偿条例》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4379b9a28128_1 : Rule :=
  ⟨"规范国有土地上房屋征收与补偿活动", "维护公共利益", ["保障被征收房屋所有权人（以下简称被征收人）的合法权益"], (some "根据《中华人民共和国民法典》《国有土地上房屋征收与补偿条例》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4379b9a28128_1 (e : Evidence) :
    review check_4379b9a28128_1 e = .allSupported ↔ aligned check_4379b9a28128_1 e :=
  allSupported_iff check_4379b9a28128_1 e
example : tests check_4379b9a28128_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省土地管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019f071755b80401
原文节选
第一条（节选）　为了加强土地管理，保护、开发土地资源，合理利用土地，切实保护耕地，促进经济社会高质量发展，根据《中华人民共和国土地管理法》、《中华人民共和国土地管理法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_97e01ac587f5_1 : Rule :=
  ⟨"加强土地管理", "保护、开发土地资源", ["合理利用土地", "切实保护耕地", "促进经济社会高质量发展"], (some "根据《中华人民共和国土地管理法》、《中华人民共和国土地管理法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_97e01ac587f5_1 (e : Evidence) :
    review check_97e01ac587f5_1 e = .allSupported ↔ aligned check_97e01ac587f5_1 e :=
  allSupported_iff check_97e01ac587f5_1 e
example : tests check_97e01ac587f5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省地方病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ecf344f29
原文节选
第一条（节选）　为了有效预防、控制和消除地方病，保障公众身体健康与生命安全，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1a5f89e11c3b_1 : Rule :=
  ⟨"有效预防、控制和消除地方病", "保障公众身体健康与生命安全", [], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_1a5f89e11c3b_1 (e : Evidence) :
    review check_1a5f89e11c3b_1 e = .allSupported ↔ aligned check_1a5f89e11c3b_1 e :=
  allSupported_iff check_1a5f89e11c3b_1 e
example : tests check_1a5f89e11c3b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省城市房地产管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174101a43ca5d06
原文节选
第一条（节选）　为加强城市房地产管理，维护房地产市场秩序，保障房地产权利人的合法权益，促进房地产业的健康发展，根据《中华人民共和国城市房地产管理法》及有关法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fbe7b8f32a14_1 : Rule :=
  ⟨"加强城市房地产管理", "维护房地产市场秩序", ["保障房地产权利人的合法权益", "促进房地产业的健康发展"], (some "根据《中华人民共和国城市房地产管理法》及有关法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_fbe7b8f32a14_1 (e : Evidence) :
    review check_fbe7b8f32a14_1 e = .allSupported ↔ aligned check_fbe7b8f32a14_1 e :=
  allSupported_iff check_fbe7b8f32a14_1 e
example : tests check_fbe7b8f32a14_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174106dfc305d20
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，推进生态文明建设，坚持生态保护优先，推动高质量发展，创造高品质生活，根据《中华人民共和国大气污染防治法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_938f4dc14bcd_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["推进生态文明建设", "坚持生态保护优先", "推动高质量发展", "创造高品质生活"], (some "根据《中华人民共和国大气污染防治法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_938f4dc14bcd_1 (e : Evidence) :
    review check_938f4dc14bcd_1 e = .allSupported ↔ aligned check_938f4dc14bcd_1 e :=
  allSupported_iff check_938f4dc14bcd_1 e
example : tests check_938f4dc14bcd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef454e16a2d51
原文节选
第一条（节选）　为了加强安全生产工作，防止和减少生产安全事故，保障人民群众生命和财产安全，促进经济社会高质量发展，根据《中华人民共和国安全生产法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_4a0c77326696_1 : Rule :=
  ⟨"加强安全生产工作", "防止和减少生产安全事故", ["保障人民群众生命和财产安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国安全生产法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_4a0c77326696_1 (e : Evidence) :
    review check_4a0c77326696_1 e = .allSupported ↔ aligned check_4a0c77326696_1 e :=
  allSupported_iff check_4a0c77326696_1 e
example : tests check_4a0c77326696_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3d3644560203
原文节选
第一条（节选）　为了保障公民宗教信仰自由，维护宗教和睦与社会和谐，规范宗教事务管理，提高宗教工作法治化水平，根据宪法、有关法律和国务院《宗教事务条例》等行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f3c20823b84a_1 : Rule :=
  ⟨"保障公民宗教信仰自由", "维护宗教和睦与社会和谐", ["规范宗教事务管理", "提高宗教工作法治化水平"], (some "根据宪法、有关法律和国务院《宗教事务条例》等行政法规"), (some "结合本省实际")⟩
theorem rule_f3c20823b84a_1 (e : Evidence) :
    review check_f3c20823b84a_1 e = .allSupported ↔ aligned check_f3c20823b84a_1 e :=
  allSupported_iff check_f3c20823b84a_1 e
example : tests check_f3c20823b84a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省实施《中华人民共和国大气污染防治法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d6c7d1ca3
原文节选
第一条（节选）　为防治大气污染，保护和改善生活环境与生态环境，保障人体健康，促进经济可持续发展，根据《中华人民共和国大气污染防治法》等有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_3bce4ed058a1_1 : Rule :=
  ⟨"防治大气污染", "保护和改善生活环境与生态环境", ["保障人体健康", "促进经济可持续发展"], (some "根据《中华人民共和国大气污染防治法》等有关法律、法规"), (some "结合本省实际")⟩
theorem rule_3bce4ed058a1_1 (e : Evidence) :
    review check_3bce4ed058a1_1 e = .allSupported ↔ aligned check_3bce4ed058a1_1 e :=
  allSupported_iff check_3bce4ed058a1_1 e
example : tests check_3bce4ed058a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省实施《中华人民共和国文物保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01741078b50361b9
原文节选
第一条（节选）　为了保护和合理利用文物，传承优秀历史文化遗产，根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_b050fcd417b2_1 : Rule :=
  ⟨"保护和合理利用文物", "传承优秀历史文化遗产", [], (some "根据《中华人民共和国文物保护法》、《中华人民共和国文物保护法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b050fcd417b2_1 (e : Evidence) :
    review check_b050fcd417b2_1 e = .allSupported ↔ aligned check_b050fcd417b2_1 e :=
  allSupported_iff check_b050fcd417b2_1 e
example : tests check_b050fcd417b2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174108d741062a7
原文节选
第一条（节选）　为了保障村民依法实行自治，发展农村基层民主，维护村民的合法权益，根据《中华人民共和国村民委员会组织法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_655de84c6799_1 : Rule :=
  ⟨"保障村民依法实行自治", "发展农村基层民主", ["维护村民的合法权益"], (some "根据《中华人民共和国村民委员会组织法》"), (some "结合本省实际")⟩
theorem rule_655de84c6799_1 (e : Evidence) :
    review check_655de84c6799_1 e = .allSupported ↔ aligned check_655de84c6799_1 e :=
  allSupported_iff check_655de84c6799_1 e
example : tests check_655de84c6799_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943af2f509522c
原文节选
第一条（节选）　为了保障母亲和婴儿健康，提高出生人口素质，根据《中华人民共和国母婴保健法》和有关法律、法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_6fb228e6e27c_1 : Rule :=
  ⟨"保障母亲和婴儿健康", "提高出生人口素质", [], (some "根据《中华人民共和国母婴保健法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_6fb228e6e27c_1 (e : Evidence) :
    review check_6fb228e6e27c_1 e = .allSupported ↔ aligned check_6fb228e6e27c_1 e :=
  allSupported_iff check_6fb228e6e27c_1 e
example : tests check_6fb228e6e27c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省实施《中华人民共和国测绘法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285e53361d88
原文节选
第一条（节选）　为了加强测绘管理，保障测绘事业为经济建设和社会发展服务，根据《中华人民共和国测绘法》（以下简称测绘法）和有关法律、行政法规，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_21a7bf31c675_1 : Rule :=
  ⟨"加强测绘管理", "保障测绘事业为经济建设和社会发展服务", [], (some "根据《中华人民共和国测绘法》（以下简称测绘法）和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_21a7bf31c675_1 (e : Evidence) :
    review check_21a7bf31c675_1 e = .allSupported ↔ aligned check_21a7bf31c675_1 e :=
  allSupported_iff check_21a7bf31c675_1 e
example : tests check_21a7bf31c675_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128574c18169c
原文节选
第一条（节选）　为了加强我省渔业资源的保护、增殖、开发和合理利用，积极发展水产养殖业，保障渔业生产者的合法权益，促进渔业生产的全面发展，根据《中华人民共和国渔业法》和有关法律规定，结合我省实际，制定本办法。
并列立法目的与制定依据
-/
def check_a0f29f0a6fec_1 : Rule :=
  ⟨"加强我省渔业资源的保护、增殖、开发和合理利用", "积极发展水产养殖业", ["保障渔业生产者的合法权益", "促进渔业生产的全面发展"], (some "根据《中华人民共和国渔业法》和有关法律规定"), (some "结合我省实际")⟩
theorem rule_a0f29f0a6fec_1 (e : Evidence) :
    review check_a0f29f0a6fec_1 e = .allSupported ↔ aligned check_a0f29f0a6fec_1 e :=
  allSupported_iff check_a0f29f0a6fec_1 e
example : tests check_a0f29f0a6fec_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736e08018d87cfbd0273b1
原文节选
第一条（节选）　为了保障矿山生产安全，防止矿山事故，保护矿山职工的安全和健康，促进我省采矿业的发展，根据《中华人民共和国矿山安全法》的规定，结合我省实际，制定本办法。
并列立法目的与制定依据
-/
def check_92ee84967417_1 : Rule :=
  ⟨"保障矿山生产安全", "防止矿山事故", ["保护矿山职工的安全和健康", "促进我省采矿业的发展"], (some "根据《中华人民共和国矿山安全法》的规定"), (some "结合我省实际")⟩
theorem rule_92ee84967417_1 (e : Evidence) :
    review check_92ee84967417_1 e = .allSupported ↔ aligned check_92ee84967417_1 e :=
  allSupported_iff check_92ee84967417_1 e
example : tests check_92ee84967417_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016e1a7e6c700a73
原文节选
第一条（节选）　为了实施《中华人民共和国红十字会法》，促进红十字事业发展，结合本省实际，制定本办法。
并列立法目的及地方背景
-/
def check_47495c5b81e5_1 : Rule :=
  ⟨"实施《中华人民共和国红十字会法》", "促进红十字事业发展", [], none, (some "结合本省实际")⟩
theorem rule_47495c5b81e5_1 (e : Evidence) :
    review check_47495c5b81e5_1 e = .allSupported ↔ aligned check_47495c5b81e5_1 e :=
  allSupported_iff check_47495c5b81e5_1 e
example : tests check_47495c5b81e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .allSupported, .allSupported, .wrongLocality, .pending] := by rfl

/- 《青海省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128653b43241f
原文节选
第一条（节选）　为保护和拯救珍贵、濒危野生动物，保护、发展和合理开发利用野生动物资源，维护生态平衡，根据《中华人民共和国野生动物保护法》和有关法律、法规规定，结合我省实际，制定本办法。
并列立法目的与制定依据
-/
def check_af9bf155eacf_1 : Rule :=
  ⟨"保护和拯救珍贵、濒危野生动物", "保护、发展和合理开发利用野生动物资源", ["维护生态平衡"], (some "根据《中华人民共和国野生动物保护法》和有关法律、法规规定"), (some "结合我省实际")⟩
theorem rule_af9bf155eacf_1 (e : Evidence) :
    review check_af9bf155eacf_1 e = .allSupported ↔ aligned check_af9bf155eacf_1 e :=
  allSupported_iff check_af9bf155eacf_1 e
example : tests check_af9bf155eacf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d87ce92b6160b
原文节选
第一条（节选）　为了保障公民依法行使集会、游行、示威的权利，维护社会安定与公共秩序，根据《中华人民共和国宪法》、《中华人民共和国集会游行示威法》的规定，结合本省实际情况，制定本办法。
并列立法目的与制定依据
-/
def check_50a0708a700a_1 : Rule :=
  ⟨"保障公民依法行使集会、游行、示威的权利", "维护社会安定与公共秩序", [], (some "根据《中华人民共和国宪法》、《中华人民共和国集会游行示威法》的规定"), (some "结合本省实际情况")⟩
theorem rule_50a0708a700a_1 (e : Evidence) :
    review check_50a0708a700a_1 e = .allSupported ↔ aligned check_50a0708a700a_1 e :=
  allSupported_iff check_50a0708a700a_1 e
example : tests check_50a0708a700a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省实施河长制湖长制条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017cbb96557807c0
原文节选
第一条（节选）　为了保障河长制湖长制实施，加强河湖管理和保护，推进生态文明高地建设，根据《中华人民共和国水法》《中华人民共和国水污染防治法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_64ca5f05315d_1 : Rule :=
  ⟨"保障河长制湖长制实施", "加强河湖管理和保护", ["推进生态文明高地建设"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_64ca5f05315d_1 (e : Evidence) :
    review check_64ca5f05315d_1 e = .allSupported ↔ aligned check_64ca5f05315d_1 e :=
  allSupported_iff check_64ca5f05315d_1 e
example : tests check_64ca5f05315d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286c420a2aae
原文节选
第一条（节选）　为了加强建筑市场管理，维护建筑市场秩序，保障建筑市场各方当事人的合法权益，根据有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_37664d9b87a1_1 : Rule :=
  ⟨"加强建筑市场管理", "维护建筑市场秩序", ["保障建筑市场各方当事人的合法权益"], (some "根据有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_37664d9b87a1_1 (e : Evidence) :
    review check_37664d9b87a1_1 e = .allSupported ↔ aligned check_37664d9b87a1_1 e :=
  allSupported_iff check_37664d9b87a1_1 e
example : tests check_37664d9b87a1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省循环经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017ddc31baa103b2
原文节选
第一条（节选）　为了促进循环经济发展，构建绿色低碳循环发展经济体系，提高资源利用效率，保护和改善生态环境，实现可持续发展，根据《中华人民共和国循环经济促进法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a8790f13aa39_1 : Rule :=
  ⟨"促进循环经济发展", "构建绿色低碳循环发展经济体系", ["提高资源利用效率", "保护和改善生态环境", "实现可持续发展"], (some "根据《中华人民共和国循环经济促进法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a8790f13aa39_1 (e : Evidence) :
    review check_a8790f13aa39_1 e = .allSupported ↔ aligned check_a8790f13aa39_1 e :=
  allSupported_iff check_a8790f13aa39_1 e
example : tests check_a8790f13aa39_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省旅游条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174104506475f86
原文节选
第一条（节选）　为了保障旅游者、旅游经营者及旅游从业人员的合法权益，规范旅游市场秩序，保护和合理利用旅游资源，促进旅游业持续健康发展，根据《中华人民共和国旅游法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_6b7d01b36648_1 : Rule :=
  ⟨"保障旅游者、旅游经营者及旅游从业人员的合法权益", "规范旅游市场秩序", ["保护和合理利用旅游资源", "促进旅游业持续健康发展"], (some "根据《中华人民共和国旅游法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_6b7d01b36648_1 (e : Evidence) :
    review check_6b7d01b36648_1 e = .allSupported ↔ aligned check_6b7d01b36648_1 e :=
  allSupported_iff check_6b7d01b36648_1 e
example : tests check_6b7d01b36648_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017410d02a1264ca
原文节选
第一条（节选）　为了规范村民委员会选举工作，保障村民依法行使民主权利，根据《中华人民共和国村民委员会组织法》，结合本省实际，制定本办法。
并列立法目的与制定依据
-/
def check_a93a589f7836_1 : Rule :=
  ⟨"规范村民委员会选举工作", "保障村民依法行使民主权利", [], (some "根据《中华人民共和国村民委员会组织法》"), (some "结合本省实际")⟩
theorem rule_a93a589f7836_1 (e : Evidence) :
    review check_a93a589f7836_1 e = .allSupported ↔ aligned check_a93a589f7836_1 e :=
  allSupported_iff check_a93a589f7836_1 e
example : tests check_a93a589f7836_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省枸杞产业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943aa7f4ac4b47
原文节选
第一条（节选）　为了促进枸杞产业高质量发展，建设绿色有机农畜产品输出地，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_bc22e5c01edd_1 : Rule :=
  ⟨"促进枸杞产业高质量发展", "建设绿色有机农畜产品输出地", [], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_bc22e5c01edd_1 (e : Evidence) :
    review check_bc22e5c01edd_1 e = .allSupported ↔ aligned check_bc22e5c01edd_1 e :=
  allSupported_iff check_bc22e5c01edd_1 e
example : tests check_bc22e5c01edd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省档案条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b2672ab60090e
原文节选
第一条（节选）　为了加强档案管理、保护和利用，提高档案信息化建设水平，推进档案事业现代化，服务全省经济社会高质量发展，根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_fe9300b3a859_1 : Rule :=
  ⟨"加强档案管理、保护和利用", "提高档案信息化建设水平", ["推进档案事业现代化", "服务全省经济社会高质量发展"], (some "根据《中华人民共和国档案法》、《中华人民共和国档案法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_fe9300b3a859_1 (e : Evidence) :
    review check_fe9300b3a859_1 e = .allSupported ↔ aligned check_fe9300b3a859_1 e :=
  allSupported_iff check_fe9300b3a859_1 e
example : tests check_fe9300b3a859_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省民用机场管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b92e75643280c
原文节选
第一条（节选）　为了加强民用机场建设与管理，保障民用机场安全有序运营，维护当事人的合法权益，根据《中华人民共和国民用航空法》《民用机场管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a87929740bc3_1 : Rule :=
  ⟨"加强民用机场建设与管理", "保障民用机场安全有序运营", ["维护当事人的合法权益"], (some "根据《中华人民共和国民用航空法》《民用机场管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a87929740bc3_1 (e : Evidence) :
    review check_a87929740bc3_1 e = .allSupported ↔ aligned check_a87929740bc3_1 e :=
  allSupported_iff check_a87929740bc3_1 e
example : tests check_a87929740bc3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e019071392f6124cc
原文节选
第一条（节选）　为了加强水利工程管理和保护，保障水利工程安全运行，发挥水利工程功能和效益，根据《中华人民共和国水法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_a5ccae2ed23d_1 : Rule :=
  ⟨"加强水利工程管理和保护", "保障水利工程安全运行", ["发挥水利工程功能和效益"], (some "根据《中华人民共和国水法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_a5ccae2ed23d_1 (e : Evidence) :
    review check_a5ccae2ed23d_1 e = .allSupported ↔ aligned check_a5ccae2ed23d_1 e :=
  allSupported_iff check_a5ccae2ed23d_1 e
example : tests check_a5ccae2ed23d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省治理货物运输车辆超限超载条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c9751018d119ec3fb1458
原文节选
第一条（节选）　为了加强货物运输车辆超限超载治理，保障公路完好、安全和畅通，预防和减少交通事故，保护人民群众生命财产安全，根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》《公路安全保护条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_673cae17021f_1 : Rule :=
  ⟨"加强货物运输车辆超限超载治理", "保障公路完好、安全和畅通", ["预防和减少交通事故", "保护人民群众生命财产安全"], (some "根据《中华人民共和国公路法》《中华人民共和国道路交通安全法》《公路安全保护条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_673cae17021f_1 (e : Evidence) :
    review check_673cae17021f_1 e = .allSupported ↔ aligned check_673cae17021f_1 e :=
  allSupported_iff check_673cae17021f_1 e
example : tests check_673cae17021f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省法律援助若干规定》
https://flk.npc.gov.cn/detail?id=ff808181989c88400198a2abba814df4
原文节选
第一条（节选）　为了规范和促进法律援助工作，保障公民和有关当事人的合法权益，保障法律正确实施，维护社会公平正义，根据《中华人民共和国法律援助法》等法律、行政法规，结合本省实际，制定本规定。
并列立法目的与制定依据
-/
def check_b5aace081283_1 : Rule :=
  ⟨"规范和促进法律援助工作", "保障公民和有关当事人的合法权益", ["保障法律正确实施", "维护社会公平正义"], (some "根据《中华人民共和国法律援助法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_b5aace081283_1 (e : Evidence) :
    review check_b5aace081283_1 e = .allSupported ↔ aligned check_b5aace081283_1 e :=
  allSupported_iff check_b5aace081283_1 e
example : tests check_b5aace081283_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb9fbfef07c1
原文节选
第一条（节选）　为了预防火灾和减少火灾危害，加强应急救援工作，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》和有关法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_355d2b53d59e_1 : Rule :=
  ⟨"预防火灾和减少火灾危害", "加强应急救援工作", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》和有关法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_355d2b53d59e_1 (e : Evidence) :
    review check_355d2b53d59e_1 e = .allSupported ↔ aligned check_355d2b53d59e_1 e :=
  allSupported_iff check_355d2b53d59e_1 e
example : tests check_355d2b53d59e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省湟水流域水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181905e6b3e01907141dccb2552
原文节选
第一条（节选）　为了加强湟水流域水污染防治，保护和改善湟水水质，保障人民群众生活、生产用水安全，促进经济社会全面协调可持续发展，根据《中华人民共和国水污染防治法》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_886bc59cec07_1 : Rule :=
  ⟨"加强湟水流域水污染防治", "保护和改善湟水水质", ["保障人民群众生活、生产用水安全", "促进经济社会全面协调可持续发展"], (some "根据《中华人民共和国水污染防治法》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_886bc59cec07_1 (e : Evidence) :
    review check_886bc59cec07_1 e = .allSupported ↔ aligned check_886bc59cec07_1 e :=
  allSupported_iff check_886bc59cec07_1 e
example : tests check_886bc59cec07_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019bd91ed316572e
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务企业的合法权益，营造良好的生活和工作环境，促进社会和谐，根据《物业管理条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_e5747f0801cf_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务企业的合法权益", ["营造良好的生活和工作环境", "促进社会和谐"], (some "根据《物业管理条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_e5747f0801cf_1 (e : Evidence) :
    review check_e5747f0801cf_1 e = .allSupported ↔ aligned check_e5747f0801cf_1 e :=
  allSupported_iff check_e5747f0801cf_1 e
example : tests check_e5747f0801cf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ace47eb512a
原文节选
第一条（节选）　为了加强电梯安全工作，预防和减少电梯事故，保障人身和财产安全，根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_f59bb485620d_1 : Rule :=
  ⟨"加强电梯安全工作", "预防和减少电梯事故", ["保障人身和财产安全"], (some "根据《中华人民共和国特种设备安全法》《特种设备安全监察条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_f59bb485620d_1 (e : Evidence) :
    review check_f59bb485620d_1 e = .allSupported ↔ aligned check_f59bb485620d_1 e :=
  allSupported_iff check_f59bb485620d_1 e
example : tests check_f59bb485620d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省盐湖产业高质量发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819228951601926f4900b75bf1
原文节选
第一条（节选）　为了统筹推进盐湖资源的保护和开发利用，保障盐湖资源安全，建设世界级盐湖产业基地，促进盐湖产业高质量发展，加快形成新质生产力，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_39a728ffefc6_1 : Rule :=
  ⟨"统筹推进盐湖资源的保护和开发利用", "保障盐湖资源安全", ["建设世界级盐湖产业基地", "促进盐湖产业高质量发展", "加快形成新质生产力"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_39a728ffefc6_1 (e : Evidence) :
    review check_39a728ffefc6_1 e = .allSupported ↔ aligned check_39a728ffefc6_1 e :=
  allSupported_iff check_39a728ffefc6_1 e
example : tests check_39a728ffefc6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省矿产资源管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb2317b47a04
原文节选
第一条（节选）　为了加强矿产资源的勘查、开采、利用和保护工作，保障矿业权人的合法权益，促进我省矿业健康、有序发展，根据《中华人民共和国矿产资源法》和有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_06a1ef19c08b_1 : Rule :=
  ⟨"加强矿产资源的勘查、开采、利用和保护工作", "保障矿业权人的合法权益", ["促进我省矿业健康、有序发展"], (some "根据《中华人民共和国矿产资源法》和有关法律、法规"), (some "结合本省实际")⟩
theorem rule_06a1ef19c08b_1 (e : Evidence) :
    review check_06a1ef19c08b_1 e = .allSupported ↔ aligned check_06a1ef19c08b_1 e :=
  allSupported_iff check_06a1ef19c08b_1 e
example : tests check_06a1ef19c08b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省科学技术协会条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285d678e1c9d
原文节选
第一条（节选）　为了保障科学技术协会（以下简称科协）依法开展活动，发挥各级科协在社会主义现代化建设中的作用，根据《中华人民共和国科学技术进步法》和其他有关法律、法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_9bed4676d564_1 : Rule :=
  ⟨"保障科学技术协会（以下简称科协）依法开展活动", "发挥各级科协在社会主义现代化建设中的作用", [], (some "根据《中华人民共和国科学技术进步法》和其他有关法律、法规"), (some "结合本省实际")⟩
theorem rule_9bed4676d564_1 (e : Evidence) :
    review check_9bed4676d564_1 e = .allSupported ↔ aligned check_9bed4676d564_1 e :=
  allSupported_iff check_9bed4676d564_1 e
example : tests check_9bed4676d564_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174104efb8f5c25
原文节选
第一条（节选）　为了落实科学发展观和建设创新型国家的决策，实施科教兴青战略，加强科学技术普及（以下简称科普）工作，提高公民的科学文化素质，促进经济发展和社会进步，根据《中华人民共和国科学技术普及法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_1c0ae4883950_1 : Rule :=
  ⟨"落实科学发展观和建设创新型国家的决策", "实施科教兴青战略", ["加强科学技术普及（以下简称科普）工作", "提高公民的科学文化素质", "促进经济发展和社会进步"], (some "根据《中华人民共和国科学技术普及法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_1c0ae4883950_1 (e : Evidence) :
    review check_1c0ae4883950_1 e = .allSupported ↔ aligned check_1c0ae4883950_1 e :=
  allSupported_iff check_1c0ae4883950_1 e
example : tests check_1c0ae4883950_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省科学技术进步条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201741079709d5e04
原文节选
第一条（节选）　为了促进科学技术进步，增强自主创新能力，加快科学技术成果转化，推动经济社会发展，根据《中华人民共和国科学技术进步法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_522700cae99f_1 : Rule :=
  ⟨"促进科学技术进步", "增强自主创新能力", ["加快科学技术成果转化", "推动经济社会发展"], (some "根据《中华人民共和国科学技术进步法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_522700cae99f_1 (e : Evidence) :
    review check_522700cae99f_1 e = .allSupported ↔ aligned check_522700cae99f_1 e :=
  allSupported_iff check_522700cae99f_1 e
example : tests check_522700cae99f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省绿化条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174102745f95a16
原文节选
第一条（节选）　为加快国土绿化，改善生态环境，促进经济社会可持续发展，根据《中华人民共和国森林法》等法律、法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_485e4db4bdc5_1 : Rule :=
  ⟨"加快国土绿化", "改善生态环境", ["促进经济社会可持续发展"], (some "根据《中华人民共和国森林法》等法律、法规的规定"), (some "结合本省实际")⟩
theorem rule_485e4db4bdc5_1 (e : Evidence) :
    review check_485e4db4bdc5_1 e = .allSupported ↔ aligned check_485e4db4bdc5_1 e :=
  allSupported_iff check_485e4db4bdc5_1 e
example : tests check_485e4db4bdc5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa40199f100545d21ea
原文节选
第一条（节选）　为了保障老年人合法权益，发展老龄事业，弘扬中华民族敬老、养老、助老的美德，根据《中华人民共和国老年人权益保障法》等相关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c62b7ada4f1a_1 : Rule :=
  ⟨"保障老年人合法权益", "发展老龄事业", ["弘扬中华民族敬老、养老、助老的美德"], (some "根据《中华人民共和国老年人权益保障法》等相关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c62b7ada4f1a_1 (e : Evidence) :
    review check_c62b7ada4f1a_1 e = .allSupported ↔ aligned check_c62b7ada4f1a_1 e :=
  allSupported_iff check_c62b7ada4f1a_1 e
example : tests check_c62b7ada4f1a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省行政执法监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbe37ad830f0a
原文节选
第一条（节选）　为了加强和规范行政执法监督，促进严格规范公正文明执法，保障公民、法人和其他组织合法权益，推进法治政府建设，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《行政执法监督条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_5b672b06cc6b_1 : Rule :=
  ⟨"加强和规范行政执法监督", "促进严格规范公正文明执法", ["保障公民、法人和其他组织合法权益", "推进法治政府建设"], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《行政执法监督条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_5b672b06cc6b_1 (e : Evidence) :
    review check_5b672b06cc6b_1 e = .allSupported ↔ aligned check_5b672b06cc6b_1 e :=
  allSupported_iff check_5b672b06cc6b_1 e
example : tests check_5b672b06cc6b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省邮政条例》
https://flk.npc.gov.cn/detail?id=ff808181857bc62f01859b05b0173da1
原文节选
第一条（节选）　为了保障邮政普遍服务，加强对邮政市场的监督管理，维护邮政通信与信息安全，保护通信自由和通信秘密,保护用户合法权益，促进邮政业健康发展，根据《中华人民共和国邮政法》和有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_66dc5d6ff3a0_1 : Rule :=
  ⟨"保障邮政普遍服务", "加强对邮政市场的监督管理", ["维护邮政通信与信息安全", "保护通信自由和通信秘密,保护用户合法权益", "促进邮政业健康发展"], (some "根据《中华人民共和国邮政法》和有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_66dc5d6ff3a0_1 (e : Evidence) :
    review check_66dc5d6ff3a0_1 e = .allSupported ↔ aligned check_66dc5d6ff3a0_1 e :=
  allSupported_iff check_66dc5d6ff3a0_1 e
example : tests check_66dc5d6ff3a0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省预算绩效管理条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb7601859afa77cb3d9a
原文节选
第一条（节选）　为了加强预算绩效管理，优化财政资源配置，提高资金使用效益，提升公共服务质量，根据《中华人民共和国预算法》《中华人民共和国预算法实施条例》等法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_90d2ae39de53_1 : Rule :=
  ⟨"加强预算绩效管理", "优化财政资源配置", ["提高资金使用效益", "提升公共服务质量"], (some "根据《中华人民共和国预算法》《中华人民共和国预算法实施条例》等法律、行政法规"), (some "结合本省实际")⟩
theorem rule_90d2ae39de53_1 (e : Evidence) :
    review check_90d2ae39de53_1 e = .allSupported ↔ aligned check_90d2ae39de53_1 e :=
  allSupported_iff check_90d2ae39de53_1 e
example : tests check_90d2ae39de53_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420174107d26975e40
原文节选
第一条（节选）　为了加强饮用水水源保护，保障饮用水安全，根据《中华人民共和国水法》《中华人民共和国水污染防治法》等法律、行政法规的规定，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_138ffd036f79_1 : Rule :=
  ⟨"加强饮用水水源保护", "保障饮用水安全", [], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》等法律、行政法规的规定"), (some "结合本省实际")⟩
theorem rule_138ffd036f79_1 (e : Evidence) :
    review check_138ffd036f79_1 e = .allSupported ↔ aligned check_138ffd036f79_1 e :=
  allSupported_iff check_138ffd036f79_1 e
example : tests check_138ffd036f79_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省高原美丽城镇建设促进条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176880e4f4405a0
原文节选
第一条（节选）　为了促进高原美丽城镇建设，提升城镇功能品质，创造良好的生产生活环境，根据有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_c25e3eea7ada_1 : Rule :=
  ⟨"促进高原美丽城镇建设", "提升城镇功能品质", ["创造良好的生产生活环境"], (some "根据有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_c25e3eea7ada_1 (e : Evidence) :
    review check_c25e3eea7ada_1 e = .allSupported ↔ aligned check_c25e3eea7ada_1 e :=
  allSupported_iff check_c25e3eea7ada_1 e
example : tests check_c25e3eea7ada_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《青海省高速公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f319044e61557
原文节选
第一条（节选）　为了促进高速公路事业的发展，保障高速公路安全、畅通和完好，根据《中华人民共和国公路法》等有关法律、行政法规，结合本省实际，制定本条例。
并列立法目的与制定依据
-/
def check_32250ed8d37c_1 : Rule :=
  ⟨"促进高速公路事业的发展", "保障高速公路安全、畅通和完好", [], (some "根据《中华人民共和国公路法》等有关法律、行政法规"), (some "结合本省实际")⟩
theorem rule_32250ed8d37c_1 (e : Evidence) :
    review check_32250ed8d37c_1 e = .allSupported ↔ aligned check_32250ed8d37c_1 e :=
  allSupported_iff check_32250ed8d37c_1 e
example : tests check_32250ed8d37c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
