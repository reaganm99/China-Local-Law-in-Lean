import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第三十五条（节选）　县（市、区）人民政府农业农村行政主管部门以及其他有关部门，应当加强农村农业面源污染防治的监督管理，指导农业生产者科学、合理地施用农药和化肥，推动农药、化肥减量增效，逐步实施废旧农膜回收和农业废弃物资源化利用。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2161f2e7789_35 : Rule :=
  ⟨"县（市、区）人民政府农业农村行政主管部门以及其他有关部门，", "本分句依上下文确定的适用主体", "", "加强农村农业面源污染防治的监督管理，指导农业生产者科学、合理地施用农药和化肥，推动农药、化肥减量增效，逐步实施废旧农膜回收和农业废弃物资源化利用", .duty⟩
theorem rule_d2161f2e7789_35 (e : Evidence) :
    review check_d2161f2e7789_35 e = outcome check_d2161f2e7789_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2161f2e7789_35.context = .yes ∧ e.party check_d2161f2e7789_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2161f2e7789_35.action = .yes ∧ qualification check_d2161f2e7789_35 e = .yes :=
  review_iff check_d2161f2e7789_35 e
example : tests check_d2161f2e7789_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临汾市农村环境卫生综合治理促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239e78672934
原文节选
第三十八条（节选）　产生农作物秸秆、废弃薄膜、废弃农药包装物等农业固体废物和危险废物的单位和个人，应当采取回收利用等措施，防止农业固体废物和危险废物对环境的污染。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d2161f2e7789_38 : Rule :=
  ⟨"产生农作物秸秆、废弃薄膜、废弃农药包装物等农业固体废物和危险废物的单位和个人，", "本分句依上下文确定的适用主体", "", "采取回收利用等措施，防止农业固体废物和危险废物对环境的污染", .duty⟩
theorem rule_d2161f2e7789_38 (e : Evidence) :
    review check_d2161f2e7789_38 e = outcome check_d2161f2e7789_38.mode true ↔ e.sameEvent = true ∧
    e.applies check_d2161f2e7789_38.context = .yes ∧ e.party check_d2161f2e7789_38.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d2161f2e7789_38.action = .yes ∧ qualification check_d2161f2e7789_38 e = .yes :=
  review_iff check_d2161f2e7789_38 e
example : tests check_d2161f2e7789_38 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第三十条（节选）　钢铁、发电、建材、焦化、有色金属、石油、化工、制药、矿山开采等企业，应当加强精细化管理，采取集中收集处理、密闭、围挡、遮盖、清扫、洒水等措施，控制、减少粉尘和气态污染物的排放。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d442be7e0010_30 : Rule :=
  ⟨"钢铁、发电、建材、焦化、有色金属、石油、化工、制药、矿山开采等企业，", "本分句依上下文确定的适用主体", "", "加强精细化管理，采取集中收集处理、密闭、围挡、遮盖、清扫、洒水等措施，控制、减少粉尘和气态污染物的排放", .duty⟩
theorem rule_d442be7e0010_30 (e : Evidence) :
    review check_d442be7e0010_30 e = outcome check_d442be7e0010_30.mode true ↔ e.sameEvent = true ∧
    e.applies check_d442be7e0010_30.context = .yes ∧ e.party check_d442be7e0010_30.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d442be7e0010_30.action = .yes ∧ qualification check_d442be7e0010_30 e = .yes :=
  review_iff check_d442be7e0010_30 e
example : tests check_d442be7e0010_30 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第二十九条（节选）　火灾危险性较大且具备设置火灾自动报警系统条件的文物建筑，应当设置火灾自动报警系统。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba257292c685_29 : Rule :=
  ⟨"火灾危险性较大且具备设置火灾自动报警系统条件的文物建筑，", "本分句依上下文确定的适用主体", "", "设置火灾自动报警系统", .duty⟩
theorem rule_ba257292c685_29 (e : Evidence) :
    review check_ba257292c685_29 e = outcome check_ba257292c685_29.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba257292c685_29.context = .yes ∧ e.party check_ba257292c685_29.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba257292c685_29.action = .yes ∧ qualification check_ba257292c685_29 e = .yes :=
  review_iff check_ba257292c685_29 e
example : tests check_ba257292c685_29 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《临汾市文物建筑消防安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818fc8e30c018fe15b95685328
原文节选
第三十四条（节选）　在文物建筑保护范围内举办大型群众性活动的，承办人应当依法向公安机关申请安全许可，按照国家和省有关规定执行。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_ba257292c685_34 : Rule :=
  ⟨"在文物建筑保护范围内举办大型群众性活动的，承办人", "本分句依上下文确定的适用主体", "依法", "向公安机关申请安全许可，按照国家和省有关规定执行", .duty⟩
theorem rule_ba257292c685_34 (e : Evidence) :
    review check_ba257292c685_34 e = outcome check_ba257292c685_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_ba257292c685_34.context = .yes ∧ e.party check_ba257292c685_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_ba257292c685_34.action = .yes ∧ qualification check_ba257292c685_34 e = .yes :=
  review_iff check_ba257292c685_34 e
example : tests check_ba257292c685_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .missing, .pending] := by rfl

end LocalLaw.Supplement
