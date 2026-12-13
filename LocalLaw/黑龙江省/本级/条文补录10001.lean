import LocalLaw.QualifiedConduct

/- 以完整前文确定主体、适用条件与例外。在同一事项中分别核实基础行为和该句明示的限定。
例如已向他人送交文件不足以证明向本条指定的对象送交。限定中的标准、期限及其他细节需外部核实。
本模型核对该项限定，不能单凭它认定整条义务已履行。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.QualifiedConduct
open LocalLaw.Conditional (Fact)

/- 《黑龙江省人民代表大会专门委员会工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281b36d45c51
原文节选
第三十四条（节选）　专门委员会组成人员的发言应当由会议工作人员进行记录整理，编印会议纪要并存档备查。
义务限定核对·实施方
-/
def check_0637f9d1bc83_34 : Rule :=
  ⟨"专门委员会组成人员的发言应当", .executor, "由会议工作人员进行记录整理，编印会议纪要并存档备查"⟩
theorem rule_0637f9d1bc83_34 (e : Evidence) :
    (review check_0637f9d1bc83_34 e = .matched ↔
      e.scope check_0637f9d1bc83_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_0637f9d1bc83_34.conduct = .yes ∧ e.qualification check_0637f9d1bc83_34.aspect check_0637f9d1bc83_34.conduct = .yes) ∧
    (review check_0637f9d1bc83_34 e = .wrongQualification ↔
      e.scope check_0637f9d1bc83_34.context = .yes ∧ e.linked = .yes ∧
      e.action check_0637f9d1bc83_34.conduct = .yes ∧ e.qualification check_0637f9d1bc83_34.aspect check_0637f9d1bc83_34.conduct = .no) :=
  outcomes check_0637f9d1bc83_34 e
example : tests check_0637f9d1bc83_34 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省促进大数据发展应用条例》
https://flk.npc.gov.cn/detail?id=ff80818180e0a4410180f3c5afd12775
原文节选
第三条（节选）　本省大数据发展应用应当坚持规划引领、统筹衔接，共享开放、创新应用，政府引导、市场主导，依法管理、安全规范的原则。
义务限定核对·原则要求
-/
def check_c60da1b0126d_3 : Rule :=
  ⟨"本省大数据发展应用应当", .principle, "坚持规划引领、统筹衔接，共享开放、创新应用，政府引导、市场主导，依法管理、安全规范的原则"⟩
theorem rule_c60da1b0126d_3 (e : Evidence) :
    (review check_c60da1b0126d_3 e = .matched ↔
      e.scope check_c60da1b0126d_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_c60da1b0126d_3.conduct = .yes ∧ e.qualification check_c60da1b0126d_3.aspect check_c60da1b0126d_3.conduct = .yes) ∧
    (review check_c60da1b0126d_3 e = .wrongQualification ↔
      e.scope check_c60da1b0126d_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_c60da1b0126d_3.conduct = .yes ∧ e.qualification check_c60da1b0126d_3.aspect check_c60da1b0126d_3.conduct = .no) :=
  outcomes check_c60da1b0126d_3 e
example : tests check_c60da1b0126d_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省农村可再生能源开发利用条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bc6cad414a
原文节选
第六条（节选）　农村可再生能源开发利用应当坚持因地制宜、农民自愿，政府引导与市场运作相结合，节约、安全、清洁、方便并举，经济效益、社会效益和生态效益相统一的原则。
义务限定核对·原则要求
-/
def check_fbffbd5cd8bd_6 : Rule :=
  ⟨"农村可再生能源开发利用应当", .principle, "坚持因地制宜、农民自愿，政府引导与市场运作相结合，节约、安全、清洁、方便并举，经济效益、社会效益和生态效益相统一的原则"⟩
theorem rule_fbffbd5cd8bd_6 (e : Evidence) :
    (review check_fbffbd5cd8bd_6 e = .matched ↔
      e.scope check_fbffbd5cd8bd_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_fbffbd5cd8bd_6.conduct = .yes ∧ e.qualification check_fbffbd5cd8bd_6.aspect check_fbffbd5cd8bd_6.conduct = .yes) ∧
    (review check_fbffbd5cd8bd_6 e = .wrongQualification ↔
      e.scope check_fbffbd5cd8bd_6.context = .yes ∧ e.linked = .yes ∧
      e.action check_fbffbd5cd8bd_6.conduct = .yes ∧ e.qualification check_fbffbd5cd8bd_6.aspect check_fbffbd5cd8bd_6.conduct = .no) :=
  outcomes check_fbffbd5cd8bd_6 e
example : tests check_fbffbd5cd8bd_6 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省投资促进和服务保障条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196a31cd58345c4
原文节选
第十二条（节选）　县级以上人民政府及其有关部门、各类园区应当利用国家与其他国家和地区、国际组织建立的多边、双边投资促进合作机制，加强与重点国家、重点地区经贸交流与合作，吸引外商投资。
义务限定核对·行为方式
-/
def check_bd7007b3b854_12 : Rule :=
  ⟨"县级以上人民政府及其有关部门、各类园区应当", .means, "利用国家与其他国家和地区、国际组织建立的多边、双边投资促进合作机制，加强与重点国家、重点地区经贸交流与合作，吸引外商投资"⟩
theorem rule_bd7007b3b854_12 (e : Evidence) :
    (review check_bd7007b3b854_12 e = .matched ↔
      e.scope check_bd7007b3b854_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_bd7007b3b854_12.conduct = .yes ∧ e.qualification check_bd7007b3b854_12.aspect check_bd7007b3b854_12.conduct = .yes) ∧
    (review check_bd7007b3b854_12 e = .wrongQualification ↔
      e.scope check_bd7007b3b854_12.context = .yes ∧ e.linked = .yes ∧
      e.action check_bd7007b3b854_12.conduct = .yes ∧ e.qualification check_bd7007b3b854_12.aspect check_bd7007b3b854_12.conduct = .no) :=
  outcomes check_bd7007b3b854_12 e
example : tests check_bd7007b3b854_12 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省气候资源探测和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128519ef41159
原文节选
第三条（节选）　气候资源的探测和保护应当遵循自然规律，坚持利用与保护并重，因地制宜、综合有序、防止和减轻人类活动对气候及自然生态的影响，积极应对气候变化的原则。
义务限定核对·依据或标准
-/
def check_3fdf289c8f88_3 : Rule :=
  ⟨"气候资源的探测和保护应当", .basis, "遵循自然规律，坚持利用与保护并重，因地制宜、综合有序、防止和减轻人类活动对气候及自然生态的影响，积极应对气候变化的原则"⟩
theorem rule_3fdf289c8f88_3 (e : Evidence) :
    (review check_3fdf289c8f88_3 e = .matched ↔
      e.scope check_3fdf289c8f88_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_3fdf289c8f88_3.conduct = .yes ∧ e.qualification check_3fdf289c8f88_3.aspect check_3fdf289c8f88_3.conduct = .yes) ∧
    (review check_3fdf289c8f88_3 e = .wrongQualification ↔
      e.scope check_3fdf289c8f88_3.context = .yes ∧ e.linked = .yes ∧
      e.action check_3fdf289c8f88_3.conduct = .yes ∧ e.qualification check_3fdf289c8f88_3.aspect check_3fdf289c8f88_3.conduct = .no) :=
  outcomes check_3fdf289c8f88_3 e
example : tests check_3fdf289c8f88_3 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127dd67b41c2f
原文节选
第三十八条（节选）　社会各界应当根据全省科技活动周的主题开展科普活动。
义务限定核对·依据或标准
-/
def check_5fb3084b58f7_38 : Rule :=
  ⟨"社会各界应当", .basis, "根据全省科技活动周的主题开展科普活动"⟩
theorem rule_5fb3084b58f7_38 (e : Evidence) :
    (review check_5fb3084b58f7_38 e = .matched ↔
      e.scope check_5fb3084b58f7_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_5fb3084b58f7_38.conduct = .yes ∧ e.qualification check_5fb3084b58f7_38.aspect check_5fb3084b58f7_38.conduct = .yes) ∧
    (review check_5fb3084b58f7_38 e = .wrongQualification ↔
      e.scope check_5fb3084b58f7_38.context = .yes ∧ e.linked = .yes ∧
      e.action check_5fb3084b58f7_38.conduct = .yes ∧ e.qualification check_5fb3084b58f7_38.aspect check_5fb3084b58f7_38.conduct = .no) :=
  outcomes check_5fb3084b58f7_38 e
example : tests check_5fb3084b58f7_38 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省耕地保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0e9df5017d12f3fe2d09a5
原文节选
第四十条（节选）　耕地使用者应当在适宜区域，至少每三年对耕地进行一次深松深耕。
义务限定核对·时间地点或场合
-/
def check_cb770fcd9e39_40 : Rule :=
  ⟨"耕地使用者应当", .occasion, "在适宜区域，至少每三年对耕地进行一次深松深耕"⟩
theorem rule_cb770fcd9e39_40 (e : Evidence) :
    (review check_cb770fcd9e39_40 e = .matched ↔
      e.scope check_cb770fcd9e39_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_cb770fcd9e39_40.conduct = .yes ∧ e.qualification check_cb770fcd9e39_40.aspect check_cb770fcd9e39_40.conduct = .yes) ∧
    (review check_cb770fcd9e39_40 e = .wrongQualification ↔
      e.scope check_cb770fcd9e39_40.context = .yes ∧ e.linked = .yes ∧
      e.action check_cb770fcd9e39_40.conduct = .yes ∧ e.qualification check_cb770fcd9e39_40.aspect check_cb770fcd9e39_40.conduct = .no) :=
  outcomes check_cb770fcd9e39_40 e
example : tests check_cb770fcd9e39_40 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省调解条例》
https://flk.npc.gov.cn/detail?id=ff8081818beaa195018bf082fa6b1a1a
原文节选
第二十八条（节选）　行政调解权责清单应当在本部门或者本级政府网站上公开。
义务限定核对·时间地点或场合
-/
def check_018ffe94b876_28 : Rule :=
  ⟨"行政调解权责清单应当", .occasion, "在本部门或者本级政府网站上公开"⟩
theorem rule_018ffe94b876_28 (e : Evidence) :
    (review check_018ffe94b876_28 e = .matched ↔
      e.scope check_018ffe94b876_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_018ffe94b876_28.conduct = .yes ∧ e.qualification check_018ffe94b876_28.aspect check_018ffe94b876_28.conduct = .yes) ∧
    (review check_018ffe94b876_28 e = .wrongQualification ↔
      e.scope check_018ffe94b876_28.context = .yes ∧ e.linked = .yes ∧
      e.action check_018ffe94b876_28.conduct = .yes ∧ e.qualification check_018ffe94b876_28.aspect check_018ffe94b876_28.conduct = .no) :=
  outcomes check_018ffe94b876_28 e
example : tests check_018ffe94b876_28 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ec011e7fc6a83
原文节选
第七十八条（节选）　机动车在行驶中应当根据路面状况、可视距离，保持安全车速。
义务限定核对·依据或标准
-/
def check_d3f68cd1e21b_78 : Rule :=
  ⟨"机动车在行驶中应当", .basis, "根据路面状况、可视距离，保持安全车速"⟩
theorem rule_d3f68cd1e21b_78 (e : Evidence) :
    (review check_d3f68cd1e21b_78 e = .matched ↔
      e.scope check_d3f68cd1e21b_78.context = .yes ∧ e.linked = .yes ∧
      e.action check_d3f68cd1e21b_78.conduct = .yes ∧ e.qualification check_d3f68cd1e21b_78.aspect check_d3f68cd1e21b_78.conduct = .yes) ∧
    (review check_d3f68cd1e21b_78 e = .wrongQualification ↔
      e.scope check_d3f68cd1e21b_78.context = .yes ∧ e.linked = .yes ∧
      e.action check_d3f68cd1e21b_78.conduct = .yes ∧ e.qualification check_d3f68cd1e21b_78.aspect check_d3f68cd1e21b_78.conduct = .no) :=
  outcomes check_d3f68cd1e21b_78 e
example : tests check_d3f68cd1e21b_78 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

/- 《黑龙江省革命老区振兴发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018ab15b249d48b5
原文节选
第五条（节选）　老区建设促进会应当在促进革命老区振兴发展工作中发挥参谋助手、调查研究、舆论宣传、联系协调等方面的作用。
义务限定核对·时间地点或场合
-/
def check_1c689c164d0a_5 : Rule :=
  ⟨"老区建设促进会应当", .occasion, "在促进革命老区振兴发展工作中发挥参谋助手、调查研究、舆论宣传、联系协调等方面的作用"⟩
theorem rule_1c689c164d0a_5 (e : Evidence) :
    (review check_1c689c164d0a_5 e = .matched ↔
      e.scope check_1c689c164d0a_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_1c689c164d0a_5.conduct = .yes ∧ e.qualification check_1c689c164d0a_5.aspect check_1c689c164d0a_5.conduct = .yes) ∧
    (review check_1c689c164d0a_5 e = .wrongQualification ↔
      e.scope check_1c689c164d0a_5.context = .yes ∧ e.linked = .yes ∧
      e.action check_1c689c164d0a_5.conduct = .yes ∧ e.qualification check_1c689c164d0a_5.aspect check_1c689c164d0a_5.conduct = .no) :=
  outcomes check_1c689c164d0a_5 e
example : tests check_1c689c164d0a_5 =
    [.outside, .pending, .unrelated, .pending, .matched, .wrongQualification, .pending,
     .noAction, .noActionAndMismatch, .missingWithUnknown, .pending, .mismatchWithUnknown, .pending,
     .pending, .pending, .pending, .matched, .pending, .pending, .pending, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
