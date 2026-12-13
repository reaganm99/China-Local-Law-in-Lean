import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《牡丹江市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0196a34405de26a9
原文节选
第一条（节选）　为了规范本市地方立法活动，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_6a4070e826e5_1 : Rule :=
  ⟨"规范本市地方立法活动", "提高立法质量", ["发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》、《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》"), (some "结合本市实际")⟩
theorem rule_6a4070e826e5_1 (e : Evidence) :
    review check_6a4070e826e5_1 e = .allSupported ↔ aligned check_6a4070e826e5_1 e :=
  allSupported_iff check_6a4070e826e5_1 e
example : tests check_6a4070e826e5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《牡丹江市人民代表大会常务委员会议事规则》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a005a696d4680
原文节选
第一条（节选）　为了健全牡丹江市人民代表大会常务委员会（以下简称常务委员会）的议事程序，保障和规范其行使职权，根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律，结合工作实际，制定本规则。
并列立法目的与制定依据
-/
def check_10f051256158_1 : Rule :=
  ⟨"健全牡丹江市人民代表大会常务委员会（以下简称常务委员会）的议事程序", "保障和规范其行使职权", [], (some "根据《中华人民共和国地方各级人民代表大会和地方各级人民政府组织法》、《中华人民共和国各级人民代表大会常务委员会监督法》等有关法律"), (some "结合工作实际")⟩
theorem rule_10f051256158_1 (e : Evidence) :
    review check_10f051256158_1 e = .allSupported ↔ aligned check_10f051256158_1 e :=
  allSupported_iff check_10f051256158_1 e
example : tests check_10f051256158_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《牡丹江市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a5d00180f3fbb34d29a3
原文节选
第一条（节选）　为了规范住宅物业管理活动，维护业主、物业服务人等相关主体的合法权益，改善人民群众的居住环境，根据《中华人民共和国民法典》《物业管理条例》《黑龙江省住宅物业管理条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_e0f78c6b535f_1 : Rule :=
  ⟨"规范住宅物业管理活动", "维护业主、物业服务人等相关主体的合法权益", ["改善人民群众的居住环境"], (some "根据《中华人民共和国民法典》《物业管理条例》《黑龙江省住宅物业管理条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_e0f78c6b535f_1 (e : Evidence) :
    review check_e0f78c6b535f_1 e = .allSupported ↔ aligned check_e0f78c6b535f_1 e :=
  allSupported_iff check_e0f78c6b535f_1 e
example : tests check_e0f78c6b535f_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《牡丹江市餐厨废弃物管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1438e0e3b68cf
原文节选
第一条（节选）　为了加强餐厨废弃物管理，促进餐厨废弃物资源化利用和无害化处理，维护城市环境卫生，保障食品安全和公众身体健康，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_124fd57301a6_1 : Rule :=
  ⟨"加强餐厨废弃物管理", "促进餐厨废弃物资源化利用和无害化处理", ["维护城市环境卫生", "保障食品安全和公众身体健康"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_124fd57301a6_1 (e : Evidence) :
    review check_124fd57301a6_1 e = .allSupported ↔ aligned check_124fd57301a6_1 e :=
  allSupported_iff check_124fd57301a6_1 e
example : tests check_124fd57301a6_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《镜泊湖水域船舶管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1439160416916
原文节选
第一条（节选）　为了加强镜泊湖水域船舶管理，维护镜泊湖水域交通运输秩序，保护镜泊湖水域生态环境，根据有关法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_e1e2cd7aaa95_1 : Rule :=
  ⟨"加强镜泊湖水域船舶管理", "维护镜泊湖水域交通运输秩序", ["保护镜泊湖水域生态环境"], (some "根据有关法律、法规"), (some "结合实际")⟩
theorem rule_e1e2cd7aaa95_1 (e : Evidence) :
    review check_e1e2cd7aaa95_1 e = .allSupported ↔ aligned check_e1e2cd7aaa95_1 e :=
  allSupported_iff check_e1e2cd7aaa95_1 e
example : tests check_e1e2cd7aaa95_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《镜泊湖水生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819bdff392019be9b058fd4e1b
原文节选
第一条（节选）　为了保护和改善镜泊湖水生态环境，防治镜泊湖及其集水区域的水污染，推进生态文明建设，促进高质量发展，实现人与自然和谐共生，根据有关法律、法规，结合实际，制定本条例。
并列立法目的与制定依据
-/
def check_7621443fc67e_1 : Rule :=
  ⟨"保护和改善镜泊湖水生态环境", "防治镜泊湖及其集水区域的水污染", ["推进生态文明建设", "促进高质量发展", "实现人与自然和谐共生"], (some "根据有关法律、法规"), (some "结合实际")⟩
theorem rule_7621443fc67e_1 (e : Evidence) :
    review check_7621443fc67e_1 e = .allSupported ↔ aligned check_7621443fc67e_1 e :=
  allSupported_iff check_7621443fc67e_1 e
example : tests check_7621443fc67e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
