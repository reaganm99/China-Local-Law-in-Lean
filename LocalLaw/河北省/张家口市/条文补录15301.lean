import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第十一条（节选）　生产经营单位是安全生产的责任主体，应当具备法律、法规和国家标准、行业标准规定的安全生产条件；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bddf5aebdfd_11 : Rule :=
  ⟨"生产经营单位是安全生产的责任主体，", "本分句依上下文确定的适用主体", "", "具备法律、法规和国家标准、行业标准规定的安全生产条件", .duty⟩
theorem rule_6bddf5aebdfd_11 (e : Evidence) :
    review check_6bddf5aebdfd_11 e = outcome check_6bddf5aebdfd_11.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bddf5aebdfd_11.context = .yes ∧ e.party check_6bddf5aebdfd_11.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bddf5aebdfd_11.action = .yes ∧ qualification check_6bddf5aebdfd_11 e = .yes :=
  review_iff check_6bddf5aebdfd_11 e
example : tests check_6bddf5aebdfd_11 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《张家口市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a049a998d60d4
原文节选
第十九条（节选）　生产经营单位不得将危险作业委托给不具备安全生产条件或者相应资质的单位或者个人。
前件合读与禁止行为
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_6bddf5aebdfd_19 : Rule :=
  ⟨"生产经营单位", "生产经营单位", "", "将危险作业委托给不具备安全生产条件或者相应资质的单位或者个人", .ban⟩
theorem rule_6bddf5aebdfd_19 (e : Evidence) :
    review check_6bddf5aebdfd_19 e = outcome check_6bddf5aebdfd_19.mode true ↔ e.sameEvent = true ∧
    e.applies check_6bddf5aebdfd_19.context = .yes ∧ e.party check_6bddf5aebdfd_19.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_6bddf5aebdfd_19.action = .yes ∧ qualification check_6bddf5aebdfd_19 e = .yes :=
  review_iff check_6bddf5aebdfd_19 e
example : tests check_6bddf5aebdfd_19 =
    [.forbiddenAct, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .noSuchAct, .pending, .forbiddenAct, .forbiddenAct] := by rfl

/- 《张家口市机动车停车场管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddda5018316a962d0345a
原文节选
第三十五条（节选）　收费的道路临时停车泊位应当给予车辆不少于三十分钟的免费停放时间；
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7ffe1730425c_35 : Rule :=
  ⟨"收费的道路临时停车泊位", "本分句依上下文确定的适用主体", "", "给予车辆不少于三十分钟的免费停放时间", .duty⟩
theorem rule_7ffe1730425c_35 (e : Evidence) :
    review check_7ffe1730425c_35 e = outcome check_7ffe1730425c_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_7ffe1730425c_35.context = .yes ∧ e.party check_7ffe1730425c_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7ffe1730425c_35.action = .yes ∧ qualification check_7ffe1730425c_35 e = .yes :=
  review_iff check_7ffe1730425c_35 e
example : tests check_7ffe1730425c_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《张家口市河道和水库管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401764b3f5d48612f
原文节选
第十六条（节选）　市、县级人民政府应当科学划定畜禽禁养区，依法关闭或者搬迁禁养区的畜禽养殖场，防止畜禽养殖污染河道和水库水体。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_2d43a677dec4_16 : Rule :=
  ⟨"市、县级人民政府", "市、县级人民政府", "", "科学划定畜禽禁养区，依法关闭或者搬迁禁养区的畜禽养殖场，防止畜禽养殖污染河道和水库水体", .duty⟩
theorem rule_2d43a677dec4_16 (e : Evidence) :
    review check_2d43a677dec4_16 e = outcome check_2d43a677dec4_16.mode true ↔ e.sameEvent = true ∧
    e.applies check_2d43a677dec4_16.context = .yes ∧ e.party check_2d43a677dec4_16.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_2d43a677dec4_16.action = .yes ∧ qualification check_2d43a677dec4_16 e = .yes :=
  review_iff check_2d43a677dec4_16 e
example : tests check_2d43a677dec4_16 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《张家口市烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b6ca0a40ba3
原文节选
第二十一条（节选）　举办焰火晚会以及其他大型焰火燃放活动应当依法取得公安部门的许可。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_cadff61806c5_21 : Rule :=
  ⟨"举办焰火晚会以及其他大型焰火燃放活动", "举办焰火晚会以及其他大型焰火燃放活动", "依法", "取得公安部门的许可", .duty⟩
theorem rule_cadff61806c5_21 (e : Evidence) :
    review check_cadff61806c5_21 e = outcome check_cadff61806c5_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_cadff61806c5_21.context = .yes ∧ e.party check_cadff61806c5_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_cadff61806c5_21.action = .yes ∧ qualification check_cadff61806c5_21 e = .yes :=
  review_iff check_cadff61806c5_21 e
example : tests check_cadff61806c5_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
