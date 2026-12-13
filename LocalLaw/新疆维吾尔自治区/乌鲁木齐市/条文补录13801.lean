import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《乌鲁木齐市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197ce9bc3683f94
原文节选
第三条（节选）　制定地方性法规应当坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，聚焦社会稳定和长治久安总目标，为全面推进依法治市提供法治保障。
适用语境与履行义务
-/
def check_4fb05441b184_3 : Rule :=
  ⟨"制定地方性法规", "制定地方性法规", "", "坚持中国共产党的领导，坚持以马克思列宁主义、毛泽东思想、邓小平理论、“三个代表”重要思想、科学发展观、习近平新时代中国特色社会主义思想为指导，完整准确全面贯彻新时代党的治疆方略，聚焦社会稳定和长治久安总目标，为全面推进依法治市提供法治保障", .duty⟩
theorem rule_4fb05441b184_3 (e : Evidence) :
    review check_4fb05441b184_3 e = outcome check_4fb05441b184_3.mode true ↔ e.sameEvent = true ∧
    e.applies check_4fb05441b184_3.context = .yes ∧ e.party check_4fb05441b184_3.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4fb05441b184_3.action = .yes ∧ qualification check_4fb05441b184_3 e = .yes :=
  review_iff check_4fb05441b184_3 e
example : tests check_4fb05441b184_3 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乌鲁木齐市城市热力管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612862217e2136
原文节选
第二十七条（节选）　在供热期内，居民室内温度应当不低于二十摄氏度。
适用语境与履行义务
-/
def check_b5316fb27c78_27 : Rule :=
  ⟨"在供热期内", "居民室内温度", "", "不低于二十摄氏度", .duty⟩
theorem rule_b5316fb27c78_27 (e : Evidence) :
    review check_b5316fb27c78_27 e = outcome check_b5316fb27c78_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_b5316fb27c78_27.context = .yes ∧ e.party check_b5316fb27c78_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b5316fb27c78_27.action = .yes ∧ qualification check_b5316fb27c78_27 e = .yes :=
  review_iff check_b5316fb27c78_27 e
example : tests check_b5316fb27c78_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《乌鲁木齐市户外广告设施设置管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612864262d231a
原文节选
第十九条（节选）　户外广告设施达到设计使用年限时，户外广告设施设置者应当及时予以更新。
限定方式与履行义务
-/
def check_b8a3b682fcd5_19 : Rule :=
  ⟨"户外广告设施达到设计使用年限时", "户外广告设施设置者", "及时", "予以更新", .duty⟩
theorem rule_b8a3b682fcd5_19 (e : Evidence) :
    review check_b8a3b682fcd5_19 e = outcome check_b8a3b682fcd5_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_b8a3b682fcd5_19.context = .yes ∧ e.party check_b8a3b682fcd5_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_b8a3b682fcd5_19.action = .yes ∧ qualification check_b8a3b682fcd5_19 e = .yes :=
  review_iff check_b8a3b682fcd5_19 e
example : tests check_b8a3b682fcd5_19 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

/- 《乌鲁木齐市投资环境保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016d6b9b5d492c48
原文节选
第十条（节选）　投资者和企业索取书面信息资料，有关机关应当提供。
适用语境与履行义务
-/
def check_55bb1cc815a9_10 : Rule :=
  ⟨"投资者和企业索取书面信息资料", "有关机关", "", "提供", .duty⟩
theorem rule_55bb1cc815a9_10 (e : Evidence) :
    review check_55bb1cc815a9_10 e = outcome check_55bb1cc815a9_10.mode true ↔ e.sameEvent = true ∧
    e.applies check_55bb1cc815a9_10.context = .yes ∧ e.party check_55bb1cc815a9_10.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_55bb1cc815a9_10.action = .yes ∧ qualification check_55bb1cc815a9_10 e = .yes :=
  review_iff check_55bb1cc815a9_10 e
example : tests check_55bb1cc815a9_10 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
