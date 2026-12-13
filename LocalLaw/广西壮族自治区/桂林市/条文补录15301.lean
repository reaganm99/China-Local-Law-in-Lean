import LocalLaw.ScopedActs

/- 按整句核对适用语境、主体、例外、行为和明示方式。共同前提和省略的主体必须结合上下文另核。
上下文和主体按最后一处逗号分段定位，须合读。若一侧省略，使用前置语整体定位并另行核对。只有在同一事件中同时核实行为及方式，才确认行为命中。
否定、并列、择一、数量、时点和程序等内部条件由外部依原文核实。未命中不能直接推出合法或违法。
本组区分义务、禁止、权利和可选行为。自动节选，待人工复核。 -/

namespace LocalLaw.Supplement
open LocalLaw.ScopedActs

/- 《桂林市地方性法规制定条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2563fe3c7502
原文节选
第七条（节选）　规定本市特别重大事项的地方性法规，应当由市人民代表大会通过。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_fdd75db03942_7 : Rule :=
  ⟨"规定本市特别重大事项的地方性法规，", "本分句依上下文确定的适用主体", "", "由市人民代表大会通过", .duty⟩
theorem rule_fdd75db03942_7 (e : Evidence) :
    review check_fdd75db03942_7 e = outcome check_fdd75db03942_7.mode true ↔ e.sameEvent = true ∧
    e.applies check_fdd75db03942_7.context = .yes ∧ e.party check_fdd75db03942_7.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_fdd75db03942_7.action = .yes ∧ qualification check_fdd75db03942_7 e = .yes :=
  review_iff check_fdd75db03942_7 e
example : tests check_fdd75db03942_7 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《桂林市城市绿化条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2b3250179d0f2f5a41e3c
原文节选
第二十七条（节选）　因特殊原因需要迁移古树名木的，必须经市人民政府城市绿化行政主管部门审查同意，并报同级或者上级人民政府批准。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_745aa61d92a0_27 : Rule :=
  ⟨"因特殊原因需要迁移古树名木的，", "本分句依上下文确定的适用主体", "", "经市人民政府城市绿化行政主管部门审查同意，并报同级或者上级人民政府批准", .duty⟩
theorem rule_745aa61d92a0_27 (e : Evidence) :
    review check_745aa61d92a0_27 e = outcome check_745aa61d92a0_27.mode true ↔ e.sameEvent = true ∧
    e.applies check_745aa61d92a0_27.context = .yes ∧ e.party check_745aa61d92a0_27.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_745aa61d92a0_27.action = .yes ∧ qualification check_745aa61d92a0_27 e = .yes :=
  review_iff check_745aa61d92a0_27 e
example : tests check_745aa61d92a0_27 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第四条（节选）　灵渠保护工作应当贯彻保护为主、抢救第一、合理利用、加强管理的方针，实行政府统一领导、部门分工负责、社会共同参与的管理体制，以统一规划、统一管理、统筹协调、有效保护为原则，确保灵渠及其历史风貌和自然环境的真实性与完整性。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7d08e748f54f_4 : Rule :=
  ⟨"灵渠保护工作", "灵渠保护工作", "", "贯彻保护为主、抢救第一、合理利用、加强管理的方针，实行政府统一领导、部门分工负责、社会共同参与的管理体制，以统一规划、统一管理、统筹协调、有效保护为原则，确保灵渠及其历史风貌和自然环境的真实性与完整性", .duty⟩
theorem rule_7d08e748f54f_4 (e : Evidence) :
    review check_7d08e748f54f_4 e = outcome check_7d08e748f54f_4.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d08e748f54f_4.context = .yes ∧ e.party check_7d08e748f54f_4.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d08e748f54f_4.action = .yes ∧ qualification check_7d08e748f54f_4 e = .yes :=
  review_iff check_7d08e748f54f_4 e
example : tests check_7d08e748f54f_4 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

/- 《桂林市灵渠保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb134a017df0ee84ab2cfe
原文节选
第二十三条（节选）　兴安县人民政府根据灵渠保护规划和河道水质保护需要，可以在灵渠保护范围划定畜禽、水产网箱养殖的禁养或者限养区域，并向社会公布。
前件合读与选择办理
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_7d08e748f54f_23 : Rule :=
  ⟨"兴安县人民政府根据灵渠保护规划和河道水质保护需要，", "本分句依上下文确定的适用主体", "", "在灵渠保护范围划定畜禽、水产网箱养殖的禁养或者限养区域，并向社会公布", .choice⟩
theorem rule_7d08e748f54f_23 (e : Evidence) :
    review check_7d08e748f54f_23 e = outcome check_7d08e748f54f_23.mode true ↔ e.sameEvent = true ∧
    e.applies check_7d08e748f54f_23.context = .yes ∧ e.party check_7d08e748f54f_23.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_7d08e748f54f_23.action = .yes ∧ qualification check_7d08e748f54f_23 e = .yes :=
  review_iff check_7d08e748f54f_23 e
example : tests check_7d08e748f54f_23 =
    [.chosen, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .notChosen, .pending, .chosen, .chosen] := by rfl

/- 《桂林市红军长征湘江战役红色资源保护传承规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c32ce718118b3
原文节选
第五条（节选）　市、县级红军长征湘江战役文化保护传承机构和党史、档案、文化和旅游、文物、退役军人等红色资源管理部门，应当在同级党委宣传部门牵头建立的红色资源保护传承工作联席会议统筹、协调和指导下，根据各自职责加强本行政区域内红军长征湘江战役红色资源保护传承工作。
前件合读与履行义务
-/
-- 前件与主体栏合读。以逗号结束的前件不推定主体，另核主体或事项归属、其余分支和例外。只检查所引分句。
def check_dc4a1faa0598_5 : Rule :=
  ⟨"市、县级红军长征湘江战役文化保护传承机构和党史、档案、文化和旅游、文物、退役军人等红色资源管理部门，", "本分句依上下文确定的适用主体", "", "在同级党委宣传部门牵头建立的红色资源保护传承工作联席会议统筹、协调和指导下，根据各自职责加强本行政区域内红军长征湘江战役红色资源保护传承工作", .duty⟩
theorem rule_dc4a1faa0598_5 (e : Evidence) :
    review check_dc4a1faa0598_5 e = outcome check_dc4a1faa0598_5.mode true ↔ e.sameEvent = true ∧
    e.applies check_dc4a1faa0598_5.context = .yes ∧ e.party check_dc4a1faa0598_5.subject = .yes ∧ e.exempt = .no ∧
    e.performance check_dc4a1faa0598_5.action = .yes ∧ qualification check_dc4a1faa0598_5 e = .yes :=
  review_iff check_dc4a1faa0598_5 e
example : tests check_dc4a1faa0598_5 =
    [.performed, .outside, .outside, .pending, .outside, .pending, .exception, .pending,
     .missing, .pending, .performed, .performed] := by rfl

end LocalLaw.Supplement
