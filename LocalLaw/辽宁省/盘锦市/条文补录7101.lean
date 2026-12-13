import LocalLaw.StatedAims

/- 第一条的立法目的按并列短语分项建模，不给目的排序或赋权。
制定依据和地方实际另列为背景。给定同一方案对各目的的影响，区分支持、冲突和证据不足。
这只是目的对照，不由此认定具体义务、效力或方案合法性。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedAims

/- 《盘锦市城乡容貌和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c64e97140a3b
原文节选
第一条（节选）　为了加强城乡容貌和环境卫生管理，创造和维护整洁、优美、宜居的城乡环境，促进国际化中等发达城市建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_7431e7d7edf4_1 : Rule :=
  ⟨"加强城乡容貌和环境卫生管理", "创造和维护整洁、优美、宜居的城乡环境", ["促进国际化中等发达城市建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_7431e7d7edf4_1 (e : Evidence) :
    review check_7431e7d7edf4_1 e = .allSupported ↔ aligned check_7431e7d7edf4_1 e :=
  allSupported_iff check_7431e7d7edf4_1 e
example : tests check_7431e7d7edf4_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盘锦市城镇绿化管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5d7ae9e09d5
原文节选
第一条（节选）　为了促进城镇绿化事业的发展，保护和改善生态环境，建设宜居城镇，根据《城市绿化条例》《辽宁省城镇绿化条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_31bcd5be220a_1 : Rule :=
  ⟨"促进城镇绿化事业的发展", "保护和改善生态环境", ["建设宜居城镇"], (some "根据《城市绿化条例》《辽宁省城镇绿化条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_31bcd5be220a_1 (e : Evidence) :
    review check_31bcd5be220a_1 e = .allSupported ↔ aligned check_31bcd5be220a_1 e :=
  allSupported_iff check_31bcd5be220a_1 e
example : tests check_31bcd5be220a_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盘锦市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187cb629e0e245e
原文节选
第一条（节选）　为了保护和改善环境，防治大气污染，保障公众健康，推进绿色低碳发展，促进生态文明建设，根据《中华人民共和国大气污染防治法》《辽宁省大气污染防治条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_cd7a6bbd4b11_1 : Rule :=
  ⟨"保护和改善环境", "防治大气污染", ["保障公众健康", "推进绿色低碳发展", "促进生态文明建设"], (some "根据《中华人民共和国大气污染防治法》《辽宁省大气污染防治条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_cd7a6bbd4b11_1 (e : Evidence) :
    review check_cd7a6bbd4b11_1 e = .allSupported ↔ aligned check_cd7a6bbd4b11_1 e :=
  allSupported_iff check_cd7a6bbd4b11_1 e
example : tests check_cd7a6bbd4b11_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盘锦市房屋建筑和市政基础设施工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179c5c6e22309af
原文节选
第一条（节选）　为了明确房屋建筑和市政基础设施工程（以下简称工程）质量责任，加强工程质量管理，保护人民群众生命和财产安全，根据《中华人民共和国建筑法》《建设工程质量管理条例》《辽宁省建设工程质量条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_8dc7d9afe504_1 : Rule :=
  ⟨"明确房屋建筑和市政基础设施工程（以下简称工程）质量责任", "加强工程质量管理", ["保护人民群众生命和财产安全"], (some "根据《中华人民共和国建筑法》《建设工程质量管理条例》《辽宁省建设工程质量条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_8dc7d9afe504_1 (e : Evidence) :
    review check_8dc7d9afe504_1 e = .allSupported ↔ aligned check_8dc7d9afe504_1 e :=
  allSupported_iff check_8dc7d9afe504_1 e
example : tests check_8dc7d9afe504_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盘锦市机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193519d64605d85
原文节选
第一条（节选）　为了规范和维护机动车停放秩序，改善交通环境，根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等法律、法规的规定，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_0fe9c2265cb7_1 : Rule :=
  ⟨"规范和维护机动车停放秩序", "改善交通环境", [], (some "根据《中华人民共和国道路交通安全法》《中华人民共和国城乡规划法》等法律、法规的规定"), (some "结合本市实际")⟩
theorem rule_0fe9c2265cb7_1 (e : Evidence) :
    review check_0fe9c2265cb7_1 e = .allSupported ↔ aligned check_0fe9c2265cb7_1 e :=
  allSupported_iff check_0fe9c2265cb7_1 e
example : tests check_0fe9c2265cb7_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盘锦市殡葬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a7ad2e7017a7ea0bd900515
原文节选
第一条（节选）　为了加强殡葬管理，推进殡葬改革，保护和节约土地资源，促进社会主义精神文明和生态文明建设，根据有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_dad7e0fe9aa0_1 : Rule :=
  ⟨"加强殡葬管理", "推进殡葬改革", ["保护和节约土地资源", "促进社会主义精神文明和生态文明建设"], (some "根据有关法律、法规"), (some "结合本市实际")⟩
theorem rule_dad7e0fe9aa0_1 (e : Evidence) :
    review check_dad7e0fe9aa0_1 e = .allSupported ↔ aligned check_dad7e0fe9aa0_1 e :=
  allSupported_iff check_dad7e0fe9aa0_1 e
example : tests check_dad7e0fe9aa0_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盘锦市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179c595daee053f
原文节选
第一条（节选）　为了加强本市城乡生活垃圾分类管理，提升生活垃圾减量化、资源化、无害化水平，改善城乡人居环境，促进生态文明建设和经济社会可持续发展，根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》等有关法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_89320eefb500_1 : Rule :=
  ⟨"加强本市城乡生活垃圾分类管理", "提升生活垃圾减量化、资源化、无害化水平", ["改善城乡人居环境", "促进生态文明建设和经济社会可持续发展"], (some "根据《中华人民共和国固体废物污染环境防治法》《中华人民共和国循环经济促进法》《城市市容和环境卫生管理条例》等有关法律、法规"), (some "结合本市实际")⟩
theorem rule_89320eefb500_1 (e : Evidence) :
    review check_89320eefb500_1 e = .allSupported ↔ aligned check_89320eefb500_1 e :=
  allSupported_iff check_89320eefb500_1 e
example : tests check_89320eefb500_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

/- 《盘锦市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179c63487f70a37
原文节选
第一条（节选）　为了推动节约用水，提高水资源利用效率，建设节水型社会，促进经济社会可持续发展，根据《中华人民共和国水法》《辽宁省节约用水条例》等法律、法规，结合本市实际，制定本条例。
并列立法目的与制定依据
-/
def check_53638b5fc022_1 : Rule :=
  ⟨"推动节约用水", "提高水资源利用效率", ["建设节水型社会", "促进经济社会可持续发展"], (some "根据《中华人民共和国水法》《辽宁省节约用水条例》等法律、法规"), (some "结合本市实际")⟩
theorem rule_53638b5fc022_1 (e : Evidence) :
    review check_53638b5fc022_1 e = .allSupported ↔ aligned check_53638b5fc022_1 e :=
  allSupported_iff check_53638b5fc022_1 e
example : tests check_53638b5fc022_1 =
    [.allSupported, .partialSupport, .partialSupport, .neutral, .mixed, .mixed,
     .adverse, .pending, .pending, .pending, .wrongBasis, .pending, .wrongLocality, .pending] := by rfl

end LocalLaw.Supplement
