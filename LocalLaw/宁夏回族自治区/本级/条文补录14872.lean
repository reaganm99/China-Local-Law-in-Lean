import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《宁夏回族自治区公民举报保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127de897e1d51
原文节选
第一条（节选）　为了加强廉政建设，保障公民依法行使举报国家机关和国家工作人员违纪、违法和犯罪行为的权利，根据《中华人民共和国宪法》、《中华人民共和国刑法》和其他法律、法规的有关规定，结合本自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_f69ec1744fd5_1 : Rule :=
  ⟨"加强廉政建设", "保障公民依法行使举报国家机关和国家工作人员违纪、违法和犯罪行为的权利", [], (some "根据《中华人民共和国宪法》、《中华人民共和国刑法》和其他法律、法规的有关规定"), (some "结合本自治区实际")⟩
theorem rule_f69ec1744fd5_1 (e : Evidence) :
    review check_f69ec1744fd5_1 e = .allSupported ↔ aligned check_f69ec1744fd5_1 e :=
  allSupported_iff check_f69ec1744fd5_1 e
example : tests check_f69ec1744fd5_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《宁夏回族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873359b312c
原文节选
第一条（节选）　为了保障未成年人健康成长，预防和减少未成年人犯罪，根据《中华人民共和国预防未成年人犯罪法》和有关法律、行政法规，结合自治区实际，制定本条例。
并列立法目的与制定依据
-/
def check_73080d1649fa_1 : Rule :=
  ⟨"保障未成年人健康成长", "预防和减少未成年人犯罪", [], (some "根据《中华人民共和国预防未成年人犯罪法》和有关法律、行政法规"), (some "结合自治区实际")⟩
theorem rule_73080d1649fa_1 (e : Evidence) :
    review check_73080d1649fa_1 e = .allSupported ↔ aligned check_73080d1649fa_1 e :=
  allSupported_iff check_73080d1649fa_1 e
example : tests check_73080d1649fa_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
