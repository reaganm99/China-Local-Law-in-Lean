import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《唐山市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301756e2ab6383fe1
原文节选
第一条（节选）　为了加强城市供水用水管理，保障城市供水用水安全，维护供水单位和用水单位及个人的合法权益，根据《中华人民共和国水法》《城市供水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8f7c494d0a49_1 : Rule :=
  ⟨"加强城市供水用水管理", "保障城市供水用水安全", ["维护供水单位和用水单位及个人的合法权益"], (some "根据《中华人民共和国水法》《城市供水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8f7c494d0a49_1 (e : Evidence) :
    review check_8f7c494d0a49_1 e = .allSupported ↔ aligned check_8f7c494d0a49_1 e :=
  allSupported_iff check_8f7c494d0a49_1 e
example : tests check_8f7c494d0a49_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《唐山市文物保护管理办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612874aa3c3294
原文节选
第一条（节选）　为加强文物的保护和管理，发挥文物在社会主义现代化建设中的作用，根据《中华人民共和国文物保护法》和《河北省文物保护管理条例》及有关法律、法规的规定，结合本市实际，制定本办法。
并列立法目的与制定依据
-/
def check_c63d367dcba8_1 : Rule :=
  ⟨"加强文物的保护和管理", "发挥文物在社会主义现代化建设中的作用", [], (some "根据《中华人民共和国文物保护法》和《河北省文物保护管理条例》及有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_c63d367dcba8_1 (e : Evidence) :
    review check_c63d367dcba8_1 e = .allSupported ↔ aligned check_c63d367dcba8_1 e :=
  allSupported_iff check_c63d367dcba8_1 e
example : tests check_c63d367dcba8_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《唐山市集中式饮用水水源地保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979abbfde36903
原文节选
第一条（节选）　为了加强集中式饮用水水源地保护管理，保障饮用水安全，维护公众健康，推进生态文明建设，促进经济社会高质量发展，根据《中华人民共和国水法》《中华人民共和国水污染防治法》《河北省水污染防治条例》《河北省地下水管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_481b91635ff2_1 : Rule :=
  ⟨"加强集中式饮用水水源地保护管理", "保障饮用水安全", ["维护公众健康", "推进生态文明建设", "促进经济社会高质量发展"], (some "根据《中华人民共和国水法》《中华人民共和国水污染防治法》《河北省水污染防治条例》《河北省地下水管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_481b91635ff2_1 (e : Evidence) :
    review check_481b91635ff2_1 e = .allSupported ↔ aligned check_481b91635ff2_1 e :=
  allSupported_iff check_481b91635ff2_1 e
example : tests check_481b91635ff2_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
