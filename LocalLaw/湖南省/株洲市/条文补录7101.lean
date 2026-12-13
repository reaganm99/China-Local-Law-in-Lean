import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《株洲市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019448f28279024b
原文节选
第一条（节选）　为了规范地方立法活动，提高立法质量，维护社会主义法制的统一，发挥立法的引领和推动作用，根据《中华人民共和国立法法》、《湖南省地方立法条例》和有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ed2baa808c77_1 : Rule :=
  ⟨"规范地方立法活动", "提高立法质量", ["维护社会主义法制的统一", "发挥立法的引领和推动作用"], (some "根据《中华人民共和国立法法》、《湖南省地方立法条例》和有关法律法规"), (some "结合本市实际")⟩
theorem rule_ed2baa808c77_1 (e : Evidence) :
    review check_ed2baa808c77_1 e = .allSupported ↔ aligned check_ed2baa808c77_1 e :=
  allSupported_iff check_ed2baa808c77_1 e
example : tests check_ed2baa808c77_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《株洲市公共安全视频图像信息系统管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfc99da3426f1
原文节选
第一条（节选）　为了规范公共安全视频图像信息系统的规划、建设、使用和管理，维护公共安全，提高公共服务水平，保障公民、法人和其他组织的合法权益，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_47f443314003_1 : Rule :=
  ⟨"规范公共安全视频图像信息系统的规划、建设、使用和管理", "维护公共安全", ["提高公共服务水平", "保障公民、法人和其他组织的合法权益"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_47f443314003_1 (e : Evidence) :
    review check_47f443314003_1 e = .allSupported ↔ aligned check_47f443314003_1 e :=
  allSupported_iff check_47f443314003_1 e
example : tests check_47f443314003_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《株洲市农村村庄规划建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa775c2512b
原文节选
第一条（节选）　为了加强农村村庄规划建设管理，协调空间布局，改善人居环境，建设美丽村庄，促进乡村振兴，根据《中华人民共和国城乡规划法》《中华人民共和国土地管理法》《村庄和集镇规划建设管理条例》等法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_ae0edef0af31_1 : Rule :=
  ⟨"加强农村村庄规划建设管理", "协调空间布局", ["改善人居环境", "建设美丽村庄", "促进乡村振兴"], (some "根据《中华人民共和国城乡规划法》《中华人民共和国土地管理法》《村庄和集镇规划建设管理条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_ae0edef0af31_1 (e : Evidence) :
    review check_ae0edef0af31_1 e = .allSupported ↔ aligned check_ae0edef0af31_1 e :=
  allSupported_iff check_ae0edef0af31_1 e
example : tests check_ae0edef0af31_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《株洲市大气污染协同防治条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601951d7c14835997
原文节选
第一条（节选）　为了加强大气污染协同防治，保护和改善大气环境，推进生态文明建设，促进经济社会可持续发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_df2181ab4a52_1 : Rule :=
  ⟨"加强大气污染协同防治", "保护和改善大气环境", ["推进生态文明建设", "促进经济社会可持续发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_df2181ab4a52_1 (e : Evidence) :
    review check_df2181ab4a52_1 e = .allSupported ↔ aligned check_df2181ab4a52_1 e :=
  allSupported_iff check_df2181ab4a52_1 e
example : tests check_df2181ab4a52_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《株洲市工业遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440cda01a18aa6795f5118
原文节选
第一条（节选）　为了加强对工业遗产的保护，传承和展示株洲工业文明，根据相关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3914d4ff0e53_1 : Rule :=
  ⟨"加强对工业遗产的保护", "传承和展示株洲工业文明", [], (some "根据相关法律法规"), (some "结合本市实际")⟩
theorem rule_3914d4ff0e53_1 (e : Evidence) :
    review check_3914d4ff0e53_1 e = .allSupported ↔ aligned check_3914d4ff0e53_1 e :=
  allSupported_iff check_3914d4ff0e53_1 e
example : tests check_3914d4ff0e53_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《株洲市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199855afd01998f92734d1678
原文节选
第一条（节选）　为了推进海绵城市建设，规范海绵城市建设管理，实现洪涝污共治，保护和改善城市水生态环境，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7d8ce92a3769_1 : Rule :=
  ⟨"推进海绵城市建设", "规范海绵城市建设管理", ["实现洪涝污共治", "保护和改善城市水生态环境"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7d8ce92a3769_1 (e : Evidence) :
    review check_7d8ce92a3769_1 e = .allSupported ↔ aligned check_7d8ce92a3769_1 e :=
  allSupported_iff check_7d8ce92a3769_1 e
example : tests check_7d8ce92a3769_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《株洲市电力设施保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d67188170650e
原文节选
第一条（节选）　为了加强电力设施保护，保障电力安全稳定运行，维护公共安全，促进经济社会高质量发展，根据《中华人民共和国电力法》、国务院《电力设施保护条例》、《湖南省电力设施保护和供用电秩序维护条例》等法律法规，结合本市实际，制定本规定。
并列立法目的与制定依据
-/
def check_c4140f9d5dbf_1 : Rule :=
  ⟨"加强电力设施保护", "保障电力安全稳定运行", ["维护公共安全", "促进经济社会高质量发展"], (some "根据《中华人民共和国电力法》、国务院《电力设施保护条例》、《湖南省电力设施保护和供用电秩序维护条例》等法律法规"), (some "结合本市实际")⟩
theorem rule_c4140f9d5dbf_1 (e : Evidence) :
    review check_c4140f9d5dbf_1 e = .allSupported ↔ aligned check_c4140f9d5dbf_1 e :=
  allSupported_iff check_c4140f9d5dbf_1 e
example : tests check_c4140f9d5dbf_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《株洲市畜禽养殖污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a144173201a18aa8127a0c17
原文节选
第一条（节选）　为了防治畜禽养殖污染，保护和改善生态环境，促进畜牧业持续健康发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_824367abfa9d_1 : Rule :=
  ⟨"防治畜禽养殖污染", "保护和改善生态环境", ["促进畜牧业持续健康发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_824367abfa9d_1 (e : Evidence) :
    review check_824367abfa9d_1 e = .allSupported ↔ aligned check_824367abfa9d_1 e :=
  allSupported_iff check_824367abfa9d_1 e
example : tests check_824367abfa9d_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《株洲市萍水河—渌水流域协同保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018cfca1a586274d
原文节选
第一条（节选）　为了加强萍水河—渌水流域协同保护，提升流域水生态系统质量，推进生态文明建设，推动湘赣边区域高质量发展，根据有关法律法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2f6d0f1aee5e_1 : Rule :=
  ⟨"加强萍水河—渌水流域协同保护", "提升流域水生态系统质量", ["推进生态文明建设", "推动湘赣边区域高质量发展"], (some "根据有关法律法规"), (some "结合本市实际")⟩
theorem rule_2f6d0f1aee5e_1 (e : Evidence) :
    review check_2f6d0f1aee5e_1 e = .allSupported ↔ aligned check_2f6d0f1aee5e_1 e :=
  allSupported_iff check_2f6d0f1aee5e_1 e
example : tests check_2f6d0f1aee5e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
