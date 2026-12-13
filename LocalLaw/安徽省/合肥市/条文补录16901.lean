import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《合肥市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ecfef18f71bb1
原文节选
第十条（节选）　发展改革、规划、建设、交通、文化广电新闻出版、工商、质监、环保、司法行政、城市管理行政执法、安全生产监督等有关部门以及学校所在地乡（镇）人民政府、街道办事处，应当按照职责分工，依法加强对学校及其周边地区建设活动和生产经营活动的监督管理，并及时制止和查处下列行为：（一）建设易燃、易爆、有毒、有害等对学校和学生人身安全有危害的项目的；（二）依傍学校围墙搭建建（构）筑物的；
按共同前提逐项核对前两项归属
-/
def check_44043b58d5e1_10 : Rule :=
  ⟨"发展改革、规划、建设、交通、文化广电新闻出版、工商、质监、环保、司法行政、城市管理行政执法、安全生产监督等有关部门以及学校所在地乡（镇）人民政府、街道办事处，应当按照职责分工，依法加强对学校及其周边地区建设活动和生产经营活动的监督管理，并及时制止和查处下列行为", .member, "建设易燃、易爆、有毒、有害等对学校和学生人身安全有危害的项目的", "依傍学校围墙搭建建（构）筑物的"⟩
theorem rule_44043b58d5e1_10 (e : Evidence) (i : Position) :
    review check_44043b58d5e1_10 e i = .listed ↔
    e.applies check_44043b58d5e1_10 i (words check_44043b58d5e1_10 i) = .yes ∧
    e.fact check_44043b58d5e1_10 i (words check_44043b58d5e1_10 i) = .yes :=
  positive_iff check_44043b58d5e1_10 e i
example : tests check_44043b58d5e1_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a084f999fb36b3
原文节选
第十八条（节选）　公民应当遵守下列乡村行为规范：（一）保持房前屋后环境卫生、整洁，不随意堆放垃圾、粪便、土石、柴草等杂物；（二）圈养家禽家畜，保持饲养环境卫生，不影响周边生活环境；
按共同前提逐项核对前两项归属
-/
def check_78a127bf9176_18 : Rule :=
  ⟨"公民应当遵守下列乡村行为规范", .member, "保持房前屋后环境卫生、整洁，不随意堆放垃圾、粪便、土石、柴草等杂物", "圈养家禽家畜，保持饲养环境卫生，不影响周边生活环境"⟩
theorem rule_78a127bf9176_18 (e : Evidence) (i : Position) :
    review check_78a127bf9176_18 e i = .listed ↔
    e.applies check_78a127bf9176_18 i (words check_78a127bf9176_18 i) = .yes ∧
    e.fact check_78a127bf9176_18 i (words check_78a127bf9176_18 i) = .yes :=
  positive_iff check_78a127bf9176_18 e i
example : tests check_78a127bf9176_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市消防条例》
https://flk.npc.gov.cn/detail?id=ff80818185c453880185c78a0e0306d9
原文节选
第十八条（节选）　容易造成群死群伤火灾的人员密集场所、易燃易爆单位和高层、地下公共建筑等高危单位，除应当做好本条例第十四条、第十六条、第十七条规定的工作外，还应当做好下列工作：（一）定期召开消防安全工作会议，研究本单位消防工作；（二）建立消防安全评估制度，定期开展消防安全评估，评估结果向社会公开；
按共同前提逐项核对前两项归属
-/
def check_d236f17a97c9_18 : Rule :=
  ⟨"容易造成群死群伤火灾的人员密集场所、易燃易爆单位和高层、地下公共建筑等高危单位，除应当做好本条例第十四条、第十六条、第十七条规定的工作外，还应当做好下列工作", .member, "定期召开消防安全工作会议，研究本单位消防工作", "建立消防安全评估制度，定期开展消防安全评估，评估结果向社会公开"⟩
theorem rule_d236f17a97c9_18 (e : Evidence) (i : Position) :
    review check_d236f17a97c9_18 e i = .listed ↔
    e.applies check_d236f17a97c9_18 i (words check_d236f17a97c9_18 i) = .yes ∧
    e.fact check_d236f17a97c9_18 i (words check_d236f17a97c9_18 i) = .yes :=
  positive_iff check_d236f17a97c9_18 e i
example : tests check_d236f17a97c9_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301754a31cacc1ad4
原文节选
第二十六条（节选）　生活垃圾收集、运输单位应当符合国家有关规定，并做好下列工作：（一）按照规定配备相应的收集、运输设备和作业人员；（二）将生活垃圾收集、运输至符合规定的生活垃圾转运设施或者处理场所；
按共同前提逐项核对前两项归属
-/
def check_e29b95f24a95_26 : Rule :=
  ⟨"生活垃圾收集、运输单位应当符合国家有关规定，并做好下列工作", .member, "按照规定配备相应的收集、运输设备和作业人员", "将生活垃圾收集、运输至符合规定的生活垃圾转运设施或者处理场所"⟩
theorem rule_e29b95f24a95_26 (e : Evidence) (i : Position) :
    review check_e29b95f24a95_26 e i = .listed ↔
    e.applies check_e29b95f24a95_26 i (words check_e29b95f24a95_26 i) = .yes ∧
    e.fact check_e29b95f24a95_26 i (words check_e29b95f24a95_26 i) = .yes :=
  positive_iff check_e29b95f24a95_26 e i
example : tests check_e29b95f24a95_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《合肥市社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612845a43a04e3
原文节选
第十五条（节选）　家庭实行户主安全负责制：（一）教育家庭成员遵纪守法，处理好邻里之间的关系；（二）预防火灾、盗窃等案件或事故的发生，及时消除不安全隐患；
按共同前提逐项核对前两项归属
-/
def check_4938627d94e0_15 : Rule :=
  ⟨"家庭实行户主安全负责制", .member, "教育家庭成员遵纪守法，处理好邻里之间的关系", "预防火灾、盗窃等案件或事故的发生，及时消除不安全隐患"⟩
theorem rule_4938627d94e0_15 (e : Evidence) (i : Position) :
    review check_4938627d94e0_15 e i = .listed ↔
    e.applies check_4938627d94e0_15 i (words check_4938627d94e0_15 i) = .yes ∧
    e.fact check_4938627d94e0_15 i (words check_4938627d94e0_15 i) = .yes :=
  positive_iff check_4938627d94e0_15 e i
example : tests check_4938627d94e0_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
