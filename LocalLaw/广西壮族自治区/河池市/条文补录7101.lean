import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《河池市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c02c4248039d
原文节选
第一条（节选）　为了加强和规范城市市容和环境卫生管理，创造和维护整洁、优美、文明、宜居的城市环境，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_95c5dd905a4d_1 : Rule :=
  ⟨"加强和规范城市市容和环境卫生管理", "创造和维护整洁、优美、文明、宜居的城市环境", [], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_95c5dd905a4d_1 (e : Evidence) :
    review check_95c5dd905a4d_1 e = .allSupported ↔ aligned check_95c5dd905a4d_1 e :=
  allSupported_iff check_95c5dd905a4d_1 e
example : tests check_95c5dd905a4d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河池市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c016e7d902db
原文节选
第一条（节选）　为了加强城市建筑垃圾的管理，维护城市市容和环境卫生，推进建筑垃圾综合利用，保护和改善生态环境，根据《中华人民共和国固体废物污染环境防治法》、《城市市容和环境卫生管理条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_409349986b61_1 : Rule :=
  ⟨"加强城市建筑垃圾的管理", "维护城市市容和环境卫生", ["推进建筑垃圾综合利用", "保护和改善生态环境"], (some "根据《中华人民共和国固体废物污染环境防治法》、《城市市容和环境卫生管理条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_409349986b61_1 (e : Evidence) :
    review check_409349986b61_1 e = .allSupported ↔ aligned check_409349986b61_1 e :=
  allSupported_iff check_409349986b61_1 e
example : tests check_409349986b61_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河池市天然优质饮用水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c0243c86036f
原文节选
第一条（节选）　为了加强天然优质饮用水资源的保护和管理，促进天然优质饮用水资源产业有序、健康、可持续发展，根据《中华人民共和国水法》、《中华人民共和国矿产资源法》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_74554da5cc20_1 : Rule :=
  ⟨"加强天然优质饮用水资源的保护和管理", "促进天然优质饮用水资源产业有序、健康、可持续发展", [], (some "根据《中华人民共和国水法》、《中华人民共和国矿产资源法》等法律法规"), (some "结合本市实际")⟩
theorem rule_74554da5cc20_1 (e : Evidence) :
    review check_74554da5cc20_1 e = .allSupported ↔ aligned check_74554da5cc20_1 e :=
  allSupported_iff check_74554da5cc20_1 e
example : tests check_74554da5cc20_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河池市文明行为促进规定》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018e08e1554d6c01
原文节选
第一条（节选）　为了倡导和弘扬社会主义核心价值观，提升公民文明素养和社会文明程度，根据《广西壮族自治区文明行为促进条例》以及有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_7d17ccbfc9fd_1 : Rule :=
  ⟨"倡导和弘扬社会主义核心价值观", "提升公民文明素养和社会文明程度", [], (some "根据《广西壮族自治区文明行为促进条例》以及有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7d17ccbfc9fd_1 (e : Evidence) :
    review check_7d17ccbfc9fd_1 e = .allSupported ↔ aligned check_7d17ccbfc9fd_1 e :=
  allSupported_iff check_7d17ccbfc9fd_1 e
example : tests check_7d17ccbfc9fd_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河池市机动车停车条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efe3772c55c08
原文节选
第一条（节选）　为了加强本市机动车停车管理，推动停车场建设，规范停车秩序，提升城市交通管理水平，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_73ed7a73f7ae_1 : Rule :=
  ⟨"加强本市机动车停车管理", "推动停车场建设", ["规范停车秩序", "提升城市交通管理水平"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_73ed7a73f7ae_1 (e : Evidence) :
    review check_73ed7a73f7ae_1 e = .allSupported ↔ aligned check_73ed7a73f7ae_1 e :=
  allSupported_iff check_73ed7a73f7ae_1 e
example : tests check_73ed7a73f7ae_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河池市民间传世铜鼓保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816f8ed853016f8f44c385019b
原文节选
第一条（节选）　为了加强对民间传世铜鼓的保护，继承民族优秀的历史文化遗产，根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《广西壮族自治区文物保护条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f16056c8603f_1 : Rule :=
  ⟨"加强对民间传世铜鼓的保护", "继承民族优秀的历史文化遗产", [], (some "根据《中华人民共和国文物保护法》《中华人民共和国非物质文化遗产法》《广西壮族自治区文物保护条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_f16056c8603f_1 (e : Evidence) :
    review check_f16056c8603f_1 e = .allSupported ↔ aligned check_f16056c8603f_1 e :=
  allSupported_iff check_f16056c8603f_1 e
example : tests check_f16056c8603f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河池市秸秆露天焚烧管理和综合利用规定》
https://flk.npc.gov.cn/detail?id=ff808181927f12760196b2af42934ebd
原文节选
第一条（节选）　为了加强秸秆露天焚烧管理和综合利用工作，防治大气污染，保障公众健康，推进生态文明建设，根据《中华人民共和国大气污染防治法》、《广西壮族自治区大气污染防治条例》等法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_fff945b99c09_1 : Rule :=
  ⟨"加强秸秆露天焚烧管理和综合利用工作", "防治大气污染", ["保障公众健康", "推进生态文明建设"], (some "根据《中华人民共和国大气污染防治法》、《广西壮族自治区大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_fff945b99c09_1 (e : Evidence) :
    review check_fff945b99c09_1 e = .allSupported ↔ aligned check_fff945b99c09_1 e :=
  allSupported_iff check_fff945b99c09_1 e
example : tests check_fff945b99c09_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河池市立法条例》
https://flk.npc.gov.cn/detail?id=ff8081819dba1254019dbda3b6f90bb2
原文节选
第一条（节选）　为了规范本市立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进法治河池建设，根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_905f717b5231_1 : Rule :=
  ⟨"规范本市立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进法治河池建设"], (some "根据宪法和《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国立法法》、《广西壮族自治区立法条例》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_905f717b5231_1 (e : Evidence) :
    review check_905f717b5231_1 e = .allSupported ↔ aligned check_905f717b5231_1 e :=
  allSupported_iff check_905f717b5231_1 e
example : tests check_905f717b5231_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《河池市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c00901bf7d10
原文节选
第一条（节选）　为了加强非物质文化遗产保护，传承弘扬本市民族民间优秀传统文化，促进经济社会发展，根据《中华人民共和国非物质文化遗产法》和《广西壮族自治区非物质文化遗产保护条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7554250bfca3_1 : Rule :=
  ⟨"加强非物质文化遗产保护", "传承弘扬本市民族民间优秀传统文化", ["促进经济社会发展"], (some "根据《中华人民共和国非物质文化遗产法》和《广西壮族自治区非物质文化遗产保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7554250bfca3_1 (e : Evidence) :
    review check_7554250bfca3_1 e = .allSupported ↔ aligned check_7554250bfca3_1 e :=
  allSupported_iff check_7554250bfca3_1 e
example : tests check_7554250bfca3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
