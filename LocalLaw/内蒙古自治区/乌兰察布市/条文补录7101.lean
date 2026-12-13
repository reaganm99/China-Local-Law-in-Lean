import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《乌兰察布市人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff80818190734f1d0190954295bc1989
原文节选
第一条（节选）　为了规范乌兰察布市人民代表大会及其常务委员会的立法活动，完善立法程序，提高立法质量，发挥立法的引领和推动作用，全面推进依法治市，根据《中华人民共和国立法法》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0250b44c6cf1_1 : Rule :=
  ⟨"规范乌兰察布市人民代表大会及其常务委员会的立法活动", "完善立法程序", ["提高立法质量", "发挥立法的引领和推动作用", "全面推进依法治市"], (some "根据《中华人民共和国立法法》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_0250b44c6cf1_1 (e : Evidence) :
    review check_0250b44c6cf1_1 e = .allSupported ↔ aligned check_0250b44c6cf1_1 e :=
  allSupported_iff check_0250b44c6cf1_1 e
example : tests check_0250b44c6cf1_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌兰察布市城市园林绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cbb6f6d5004e0
原文节选
第一条（节选）　为了促进城市园林绿化事业健康发展，保护生态环境和园林绿化建设成果，提升城市空间品质，改善城市人居环境，满足人民群众对美好生活的需求，根据国务院《城市绿化条例》等有关法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_3b4c1bf9b062_1 : Rule :=
  ⟨"促进城市园林绿化事业健康发展", "保护生态环境和园林绿化建设成果", ["提升城市空间品质", "改善城市人居环境", "满足人民群众对美好生活的需求"], (some "根据国务院《城市绿化条例》等有关法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_3b4c1bf9b062_1 (e : Evidence) :
    review check_3b4c1bf9b062_1 e = .allSupported ↔ aligned check_3b4c1bf9b062_1 e :=
  allSupported_iff check_3b4c1bf9b062_1 e
example : tests check_3b4c1bf9b062_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌兰察布市城镇生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0571670a846ec
原文节选
第一条（节选）　为了加强生活垃圾分类管理，改善人居环境，促进生态文明建设和经济社会高质量发展，根据《中华人民共和国生态环境法典》、《内蒙古自治区城乡生活垃圾管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_233a3a071395_1 : Rule :=
  ⟨"加强生活垃圾分类管理", "改善人居环境", ["促进生态文明建设和经济社会高质量发展"], (some "根据《中华人民共和国生态环境法典》、《内蒙古自治区城乡生活垃圾管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_233a3a071395_1 (e : Evidence) :
    review check_233a3a071395_1 e = .allSupported ↔ aligned check_233a3a071395_1 e :=
  allSupported_iff check_233a3a071395_1 e
example : tests check_233a3a071395_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌兰察布市物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a29b13b2e756b
原文节选
第一条（节选）　为了规范物业管理活动，维护业主和物业服务人的合法权益，营造良好的生活和工作环境，根据《中华人民共和国民法典》和国务院《物业管理条例》《内蒙古自治区物业管理条例》等法律、法规规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_2220f4bfd8f0_1 : Rule :=
  ⟨"规范物业管理活动", "维护业主和物业服务人的合法权益", ["营造良好的生活和工作环境"], (some "根据《中华人民共和国民法典》和国务院《物业管理条例》《内蒙古自治区物业管理条例》等法律、法规规定"), (some "结合本市实际")⟩
theorem rule_2220f4bfd8f0_1 (e : Evidence) :
    review check_2220f4bfd8f0_1 e = .allSupported ↔ aligned check_2220f4bfd8f0_1 e :=
  allSupported_iff check_2220f4bfd8f0_1 e
example : tests check_2220f4bfd8f0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌兰察布市粉尘污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1cf04ce01a21043f8920479
原文节选
第一条（节选）　为了保护大气环境，有效防治粉尘污染，保障公众健康和生态环境权益，建设生态文明，促进经济社会可持续发展，根据《中华人民共和国生态环境法典》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0caaa235db99_1 : Rule :=
  ⟨"保护大气环境", "有效防治粉尘污染", ["保障公众健康和生态环境权益", "建设生态文明", "促进经济社会可持续发展"], (some "根据《中华人民共和国生态环境法典》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_0caaa235db99_1 (e : Evidence) :
    review check_0caaa235db99_1 e = .allSupported ↔ aligned check_0caaa235db99_1 e :=
  allSupported_iff check_0caaa235db99_1 e
example : tests check_0caaa235db99_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《乌兰察布市辉腾锡勒草原保护条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198cf58c9544d88
原文节选
第一条（节选）　为了加强对辉腾锡勒草原的保护与管理，维护区域草原生态环境安全，促进生态文明建设，根据《中华人民共和国草原法》《中华人民共和国自然保护区条例》《内蒙古自治区基本草原保护条例》等法律、法规，结合辉腾锡勒草原实际，制定本条例。
并列立法目的与制定依据
-/
def check_7453f5508b8e_1 : Rule :=
  ⟨"加强对辉腾锡勒草原的保护与管理", "维护区域草原生态环境安全", ["促进生态文明建设"], (some "根据《中华人民共和国草原法》《中华人民共和国自然保护区条例》《内蒙古自治区基本草原保护条例》等法律、法规"), (some "结合辉腾锡勒草原实际")⟩
theorem rule_7453f5508b8e_1 (e : Evidence) :
    review check_7453f5508b8e_1 e = .allSupported ↔ aligned check_7453f5508b8e_1 e :=
  allSupported_iff check_7453f5508b8e_1 e
example : tests check_7453f5508b8e_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
