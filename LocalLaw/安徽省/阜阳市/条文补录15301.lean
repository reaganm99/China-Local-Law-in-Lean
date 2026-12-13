import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第二十一条（节选）　市、县（市、区）人民政府及有关部门应当鼓励支持市场主体持续推进产品、技术、商业模式和管理创新，建立研发投入增长机制。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c6a2eefc720_21 : Rule :=
  ⟨"市、县（市、区）人民政府及有关部门", "市、县（市、区）人民政府及有关部门", "", "鼓励支持市场主体持续推进产品、技术、商业模式和管理创新，建立研发投入增长机制", .duty⟩
theorem rule_3c6a2eefc720_21 (e : Evidence) :
    review check_3c6a2eefc720_21 e = outcome check_3c6a2eefc720_21.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c6a2eefc720_21.context = .yes ∧ e.party check_3c6a2eefc720_21.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c6a2eefc720_21.action = .yes ∧ qualification check_3c6a2eefc720_21 e = .yes :=
  review_iff check_3c6a2eefc720_21 e
example : tests check_3c6a2eefc720_21 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阜阳市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a203f471c07a9
原文节选
第三十六条（节选）　海关、商务等部门应当根据国家有关规定优化通关流程，完善企业申报模式，优化各类便利化口岸通关措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3c6a2eefc720_36 : Rule :=
  ⟨"海关、商务等部门", "海关、商务等部门", "", "根据国家有关规定优化通关流程，完善企业申报模式，优化各类便利化口岸通关措施", .duty⟩
theorem rule_3c6a2eefc720_36 (e : Evidence) :
    review check_3c6a2eefc720_36 e = outcome check_3c6a2eefc720_36.mode true ↔ e.sameEvent = true ∧
    e.applies check_3c6a2eefc720_36.context = .yes ∧ e.party check_3c6a2eefc720_36.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3c6a2eefc720_36.action = .yes ∧ qualification check_3c6a2eefc720_36 e = .yes :=
  review_iff check_3c6a2eefc720_36 e
example : tests check_3c6a2eefc720_36 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第六条（节选）　财政、司法行政、民政、生态环境、应急管理、经济和信息化、数据资源等部门，应当按照各自职责做好物业管理相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_abd2098a1b60_6 : Rule :=
  ⟨"财政、司法行政、民政、生态环境、应急管理、经济和信息化、数据资源等部门，", "本分句依上下文确定的适用主体", "", "按照各自职责做好物业管理相关工作", .duty⟩
theorem rule_abd2098a1b60_6 (e : Evidence) :
    review check_abd2098a1b60_6 e = outcome check_abd2098a1b60_6.mode true ↔ e.sameEvent = true ∧
    e.applies check_abd2098a1b60_6.context = .yes ∧ e.party check_abd2098a1b60_6.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abd2098a1b60_6.action = .yes ∧ qualification check_abd2098a1b60_6 e = .yes :=
  review_iff check_abd2098a1b60_6 e
example : tests check_abd2098a1b60_6 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阜阳市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c8a31cfde5378
原文节选
第三十五条（节选）　应急维修费用应当向业主公示，并从相关业主的专项维修资金分户账中按照专有面积分摊列支。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_abd2098a1b60_35 : Rule :=
  ⟨"应急维修费用", "应急维修费用", "", "向业主公示，并从相关业主的专项维修资金分户账中按照专有面积分摊列支", .duty⟩
theorem rule_abd2098a1b60_35 (e : Evidence) :
    review check_abd2098a1b60_35 e = outcome check_abd2098a1b60_35.mode true ↔ e.sameEvent = true ∧
    e.applies check_abd2098a1b60_35.context = .yes ∧ e.party check_abd2098a1b60_35.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_abd2098a1b60_35.action = .yes ∧ qualification check_abd2098a1b60_35 e = .yes :=
  review_iff check_abd2098a1b60_35 e
example : tests check_abd2098a1b60_35 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阜阳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c85f018074825981126f
原文节选
第五条（节选）　卫生健康、市场监管、房屋管理、城乡建设、民政、发展改革等部门以及精神文明建设工作机构应当按照各自职责，依法做好养犬管理相关工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_4f3fb5581378_5 : Rule :=
  ⟨"卫生健康、市场监管、房屋管理、城乡建设、民政、发展改革等部门以及精神文明建设工作机构", "卫生健康、市场监管、房屋管理、城乡建设、民政、发展改革等部门以及精神文明建设工作机构", "", "按照各自职责，依法做好养犬管理相关工作", .duty⟩
theorem rule_4f3fb5581378_5 (e : Evidence) :
    review check_4f3fb5581378_5 e = outcome check_4f3fb5581378_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_4f3fb5581378_5.context = .yes ∧ e.party check_4f3fb5581378_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_4f3fb5581378_5.action = .yes ∧ qualification check_4f3fb5581378_5 e = .yes :=
  review_iff check_4f3fb5581378_5 e
example : tests check_4f3fb5581378_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阜阳市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401761ce1f7183fff
原文节选
第三十四条（节选）　在燃气设施保护范围内，有关单位从事敷设管道、打桩、顶进、挖掘、钻探等可能影响燃气设施安全活动的，应当与燃气经营企业共同制定燃气设施保护方案，并采取相应的安全保护措施。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_20b1da958355_34 : Rule :=
  ⟨"在燃气设施保护范围内，有关单位从事敷设管道、打桩、顶进、挖掘、钻探等可能影响燃气设施安全活动的，", "本分句依上下文确定的适用主体", "", "与燃气经营企业共同制定燃气设施保护方案，并采取相应的安全保护措施", .duty⟩
theorem rule_20b1da958355_34 (e : Evidence) :
    review check_20b1da958355_34 e = outcome check_20b1da958355_34.mode true ↔ e.sameEvent = true ∧
    e.applies check_20b1da958355_34.context = .yes ∧ e.party check_20b1da958355_34.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_20b1da958355_34.action = .yes ∧ qualification check_20b1da958355_34 e = .yes :=
  review_iff check_20b1da958355_34 e
example : tests check_20b1da958355_34 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文节选
第九条（节选）　宾馆、商场、医院、公共娱乐场所等应当在各楼层的显著位置设置疏散引导箱，配备安全疏散辅助器材。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5d737dec897_9 : Rule :=
  ⟨"宾馆、商场、医院、公共娱乐场所等", "本分句依上下文确定的适用主体", "", "在各楼层的显著位置设置疏散引导箱，配备安全疏散辅助器材", .duty⟩
theorem rule_d5d737dec897_9 (e : Evidence) :
    review check_d5d737dec897_9 e = outcome check_d5d737dec897_9.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5d737dec897_9.context = .yes ∧ e.party check_d5d737dec897_9.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5d737dec897_9.action = .yes ∧ qualification check_d5d737dec897_9 e = .yes :=
  review_iff check_d5d737dec897_9 e
example : tests check_d5d737dec897_9 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阜阳市消防安全管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819878641401987e56eb2f2fda
原文节选
第十四条（节选）　供电企业应当对供电设施、线路定期检测，及时更换、改造老化供电设施和线路，加强用电安全管理。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_d5d737dec897_14 : Rule :=
  ⟨"供电企业", "供电企业", "", "对供电设施、线路定期检测，及时更换、改造老化供电设施和线路，加强用电安全管理", .duty⟩
theorem rule_d5d737dec897_14 (e : Evidence) :
    review check_d5d737dec897_14 e = outcome check_d5d737dec897_14.mode true ↔ e.sameEvent = true ∧
    e.applies check_d5d737dec897_14.context = .yes ∧ e.party check_d5d737dec897_14.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_d5d737dec897_14.action = .yes ∧ qualification check_d5d737dec897_14 e = .yes :=
  review_iff check_d5d737dec897_14 e
example : tests check_d5d737dec897_14 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第八条（节选）　生活垃圾处置应当综合运用焚烧处理、生化处理、卫生填埋等方法，鼓励生活垃圾处理先进技术的应用和研发。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e9bab3be2d2_8 : Rule :=
  ⟨"生活垃圾处置", "生活垃圾处置", "", "综合运用焚烧处理、生化处理、卫生填埋等方法，鼓励生活垃圾处理先进技术的应用和研发", .duty⟩
theorem rule_3e9bab3be2d2_8 (e : Evidence) :
    review check_3e9bab3be2d2_8 e = outcome check_3e9bab3be2d2_8.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e9bab3be2d2_8.context = .yes ∧ e.party check_3e9bab3be2d2_8.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e9bab3be2d2_8.action = .yes ∧ qualification check_3e9bab3be2d2_8 e = .yes :=
  review_iff check_3e9bab3be2d2_8 e
example : tests check_3e9bab3be2d2_8 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《阜阳市生活垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a085517bf33b38
原文节选
第二十条（节选）　市城管执法部门应当会同市环境保护等主管部门根据有利于减量化、资源化和便于识别、便于分类投放的原则，以及本市生活垃圾的特性、处置方式，制定生活垃圾分类指南，定期修订并公布。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_3e9bab3be2d2_20 : Rule :=
  ⟨"市城管执法部门", "市城管执法部门", "", "会同市环境保护等主管部门根据有利于减量化、资源化和便于识别、便于分类投放的原则，以及本市生活垃圾的特性、处置方式，制定生活垃圾分类指南，定期修订并公布", .duty⟩
theorem rule_3e9bab3be2d2_20 (e : Evidence) :
    review check_3e9bab3be2d2_20 e = outcome check_3e9bab3be2d2_20.mode true ↔ e.sameEvent = true ∧
    e.applies check_3e9bab3be2d2_20.context = .yes ∧ e.party check_3e9bab3be2d2_20.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_3e9bab3be2d2_20.action = .yes ∧ qualification check_3e9bab3be2d2_20 e = .yes :=
  review_iff check_3e9bab3be2d2_20 e
example : tests check_3e9bab3be2d2_20 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
