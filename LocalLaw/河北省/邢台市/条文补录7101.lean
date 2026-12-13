import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《邢台市传统村落保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a61162c782b73
原文节选
第一条（节选）　为了加强传统村落保护，传承优秀历史文化，合理利用传统村落资源，全面推进乡村振兴，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_4c5890a747ac_1 : Rule :=
  ⟨"加强传统村落保护", "传承优秀历史文化", ["合理利用传统村落资源", "全面推进乡村振兴"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_4c5890a747ac_1 (e : Evidence) :
    review check_4c5890a747ac_1 e = .allSupported ↔ aligned check_4c5890a747ac_1 e :=
  allSupported_iff check_4c5890a747ac_1 e
example : tests check_4c5890a747ac_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邢台市住宅小区消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a15373c60335ba
原文节选
第一条（节选）　为了加强住宅小区消防安全管理，预防火灾和减少火灾危害，保护人身、财产安全，维护公共安全，根据《中华人民共和国消防法》、《河北省消防条例》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_7ea45063f623_1 : Rule :=
  ⟨"加强住宅小区消防安全管理", "预防火灾和减少火灾危害", ["保护人身、财产安全", "维护公共安全"], (some "根据《中华人民共和国消防法》、《河北省消防条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7ea45063f623_1 (e : Evidence) :
    review check_7ea45063f623_1 e = .allSupported ↔ aligned check_7ea45063f623_1 e :=
  allSupported_iff check_7ea45063f623_1 e
example : tests check_7ea45063f623_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邢台市古树名木保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019eca3366a73e98
原文节选
第一条（节选）　为了加强对古树名木的保护，推进生态文明建设，传承中华优秀传统文化，根据《中华人民共和国森林法》《古树名木保护条例》等有关法律、法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_5a1d8e80f35b_1 : Rule :=
  ⟨"加强对古树名木的保护", "推进生态文明建设", ["传承中华优秀传统文化"], (some "根据《中华人民共和国森林法》《古树名木保护条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_5a1d8e80f35b_1 (e : Evidence) :
    review check_5a1d8e80f35b_1 e = .allSupported ↔ aligned check_5a1d8e80f35b_1 e :=
  allSupported_iff check_5a1d8e80f35b_1 e
example : tests check_5a1d8e80f35b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邢台市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f445150fcc
原文节选
第一条（节选）　为了规范本市地方立法活动，健全立法制度，提高立法质量，发挥立法的引领和推动作用，根据宪法和《中华人民共和国立法法》、《河北省地方立法条例》的有关规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fa1053320658_1 : Rule :=
  ⟨"规范本市地方立法活动", "健全立法制度", ["提高立法质量", "发挥立法的引领和推动作用"], (some "根据宪法和《中华人民共和国立法法》、《河北省地方立法条例》的有关规定"), (some "结合本市实际")⟩
theorem rule_fa1053320658_1 (e : Evidence) :
    review check_fa1053320658_1 e = .allSupported ↔ aligned check_fa1053320658_1 e :=
  allSupported_iff check_fa1053320658_1 e
example : tests check_fa1053320658_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邢台市城乡生活垃圾处理一体化管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9681cdbbd01688352e3d11988
原文节选
第一条（节选）　为了规范城乡生活垃圾处理，控制污染，保护环境，根据《中华人民共和国固体废物污染环境防治法》《河北省城市市容和环境卫生条例》等有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_46c7c08395e7_1 : Rule :=
  ⟨"规范城乡生活垃圾处理", "控制污染", ["保护环境"], (some "根据《中华人民共和国固体废物污染环境防治法》《河北省城市市容和环境卫生条例》等有关法律法规"), (some "结合本市实际")⟩
theorem rule_46c7c08395e7_1 (e : Evidence) :
    review check_46c7c08395e7_1 e = .allSupported ↔ aligned check_46c7c08395e7_1 e :=
  allSupported_iff check_46c7c08395e7_1 e
example : tests check_46c7c08395e7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邢台市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187aa33300187b736cc582548
原文节选
第一条（节选）　为加强城市市容和环境卫生管理，促进文明城市建设，创造整洁优美、生态宜居的城市环境，提高居民生活质量，根据有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_b29cbe1416e3_1 : Rule :=
  ⟨"加强城市市容和环境卫生管理", "促进文明城市建设", ["创造整洁优美、生态宜居的城市环境", "提高居民生活质量"], (some "根据有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_b29cbe1416e3_1 (e : Evidence) :
    review check_b29cbe1416e3_1 e = .allSupported ↔ aligned check_b29cbe1416e3_1 e :=
  allSupported_iff check_b29cbe1416e3_1 e
example : tests check_b29cbe1416e3_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邢台市城镇供水用水条例》
https://flk.npc.gov.cn/detail?id=ff80808174670a67017467cf9922034a
原文节选
第一条（节选）　为了规范城镇供水用水管理，保障供水安全，维护供水用水双方合法权益，根据《中华人民共和国水法》《城市供水条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_70730fdfe497_1 : Rule :=
  ⟨"规范城镇供水用水管理", "保障供水安全", ["维护供水用水双方合法权益"], (some "根据《中华人民共和国水法》《城市供水条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_70730fdfe497_1 (e : Evidence) :
    review check_70730fdfe497_1 e = .allSupported ↔ aligned check_70730fdfe497_1 e :=
  allSupported_iff check_70730fdfe497_1 e
example : tests check_70730fdfe497_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邢台市工业企业大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172da4962961083
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康，推进生态文明建设，促进经济社会可持续发展，根据《中华人民共和国大气污染防治法》《河北省大气污染防治条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f05aa59b9a07_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进生态文明建设", "促进经济社会可持续发展"], (some "根据《中华人民共和国大气污染防治法》《河北省大气污染防治条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_f05aa59b9a07_1 (e : Evidence) :
    review check_f05aa59b9a07_1 e = .allSupported ↔ aligned check_f05aa59b9a07_1 e :=
  allSupported_iff check_f05aa59b9a07_1 e
example : tests check_f05aa59b9a07_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邢台市工业遗产保护与利用条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172da4d1a7511de
原文节选
第一条（节选）　为了加强对工业遗产的保护与利用，传承和展示邢台工业文明，根据相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fe9b8ebaac3c_1 : Rule :=
  ⟨"加强对工业遗产的保护与利用", "传承和展示邢台工业文明", [], (some "根据相关法律法规"), (some "结合本市实际")⟩
theorem rule_fe9b8ebaac3c_1 (e : Evidence) :
    review check_fe9b8ebaac3c_1 e = .allSupported ↔ aligned check_fe9b8ebaac3c_1 e :=
  allSupported_iff check_fe9b8ebaac3c_1 e
example : tests check_fe9b8ebaac3c_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邢台市快递业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018edfc69dce4e85
原文节选
第一条（节选）　为了优化快递市场环境，激发行业创新活力，维护快递用户、快递企业及其从业人员等各方主体合法权益，保障和促进快递业高质量发展，根据《中华人民共和国邮政法》、《快递暂行条例》和《河北省邮政条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_34e1cbc683f0_1 : Rule :=
  ⟨"优化快递市场环境", "激发行业创新活力", ["维护快递用户、快递企业及其从业人员等各方主体合法权益", "保障和促进快递业高质量发展"], (some "根据《中华人民共和国邮政法》、《快递暂行条例》和《河北省邮政条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_34e1cbc683f0_1 (e : Evidence) :
    review check_34e1cbc683f0_1 e = .allSupported ↔ aligned check_34e1cbc683f0_1 e :=
  allSupported_iff check_34e1cbc683f0_1 e
example : tests check_34e1cbc683f0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邢台市政务服务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a02cc727f43b5
原文节选
第一条（节选）　为了推进政务服务标准化、规范化、便利化，提高行政效能，优化营商环境，建设人民满意的法治政府和服务型政府，保护和激发市场主体活力，推动高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_f181d0377f91_1 : Rule :=
  ⟨"推进政务服务标准化、规范化、便利化", "提高行政效能", ["优化营商环境", "建设人民满意的法治政府和服务型政府", "保护和激发市场主体活力", "推动高质量发展"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_f181d0377f91_1 (e : Evidence) :
    review check_f181d0377f91_1 e = .allSupported ↔ aligned check_f181d0377f91_1 e :=
  allSupported_iff check_f181d0377f91_1 e
example : tests check_f181d0377f91_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邢台市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e056117db0e48
原文节选
第一条（节选）　为了培育和践行社会主义核心价值观，传承和弘扬中华传统美德，提高公民文明素养和社会文明程度，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_21bfd8a7fbb4_1 : Rule :=
  ⟨"培育和践行社会主义核心价值观", "传承和弘扬中华传统美德", ["提高公民文明素养和社会文明程度"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_21bfd8a7fbb4_1 (e : Evidence) :
    review check_21bfd8a7fbb4_1 e = .allSupported ↔ aligned check_21bfd8a7fbb4_1 e :=
  allSupported_iff check_21bfd8a7fbb4_1 e
example : tests check_21bfd8a7fbb4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邢台市百泉泉域水资源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab019781f1bfad0f96
原文节选
第一条（节选）　为了加强百泉泉域水资源保护，维护泉域生态系统，推进水生态文明城市建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_256c269c871b_1 : Rule :=
  ⟨"加强百泉泉域水资源保护", "维护泉域生态系统", ["推进水生态文明城市建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_256c269c871b_1 (e : Evidence) :
    review check_256c269c871b_1 e = .allSupported ↔ aligned check_256c269c871b_1 e :=
  allSupported_iff check_256c269c871b_1 e
example : tests check_256c269c871b_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邢台市社会信用促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818aa15b876041
原文节选
第一条（节选）　为了弘扬和践行社会主义核心价值观，促进社会信用体系建设，提高信用信息管理和应用水平，保护信用主体合法权益，提高全社会的诚信意识和信用水平，营造诚实守信的社会环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_14e16e130e0d_1 : Rule :=
  ⟨"弘扬和践行社会主义核心价值观", "促进社会信用体系建设", ["提高信用信息管理和应用水平", "保护信用主体合法权益", "提高全社会的诚信意识和信用水平", "营造诚实守信的社会环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_14e16e130e0d_1 (e : Evidence) :
    review check_14e16e130e0d_1 e = .allSupported ↔ aligned check_14e16e130e0d_1 e :=
  allSupported_iff check_14e16e130e0d_1 e
example : tests check_14e16e130e0d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《邢台市邢窑文化保护传承利用条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192ae594c3478ef
原文节选
第一条（节选）　为了推进邢窑文化的保护传承利用，促进邢窑文化产业高质量发展，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_fe77a4f81f68_1 : Rule :=
  ⟨"推进邢窑文化的保护传承利用", "促进邢窑文化产业高质量发展", [], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_fe77a4f81f68_1 (e : Evidence) :
    review check_fe77a4f81f68_1 e = .allSupported ↔ aligned check_fe77a4f81f68_1 e :=
  allSupported_iff check_fe77a4f81f68_1 e
example : tests check_fe77a4f81f68_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
