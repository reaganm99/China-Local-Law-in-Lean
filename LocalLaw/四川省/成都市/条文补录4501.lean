import LocalLaw.AfterApproval

/- 分别核实同一事项的报请、机关、有效决定以及批准后的行为。
列有两项动作时，每一项均须在决定之后，不能只用第一项的日期代替另一项的日期。
同一时间序号不能据此断定先后。前文和例外、其他程序、实际日期与效力另核。
自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.AfterApproval

/- 《成都市《中华人民共和国渔业法》实施办法》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13e5c7c6c381b
原文节选
第十二条（节选）　商品鱼生产基地和重要养殖水域，由市或者区（市）县渔业行政主管部门拟定水产养殖保护区以及保护措施，并报经同级人民政府批准后执行。
报批后单项程序核对
-/
def check_10943c2a2fd2_12 : Rule := ⟨"商品鱼生产基地和重要养殖水域，由市或者区（市）县渔业行政主管部门拟定水产养殖保护区以及保护措施，并", "报经", "同级人民政府", .approval, .execute, none⟩
theorem rule_10943c2a2fd2_12 (e : Evidence) : review check_10943c2a2fd2_12 e = .met ↔ inOrder check_10943c2a2fd2_12 e :=
  ordered_iff check_10943c2a2fd2_12 e
example : tests check_10943c2a2fd2_12 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《成都市公共厕所管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f601837c94925031e5
原文节选
第八条（节选）　市和区（市）县城市管理部门应当会同规划和自然资源、农业农村等部门，根据城乡居住人口密度、流动人群数量、公共场所分布状态等影响公厕需求的因素，依照《城市环境卫生设施规划标准》《城市公共厕所设计标准》《农村公共厕所建设与管理规范》等标准、规范，将公厕纳入环境卫生设施专项规划，报本级人民政府批准后组织实施。
报批后单项程序核对
-/
def check_a88d2e34a41d_8 : Rule := ⟨"市和区（市）县城市管理部门应当会同规划和自然资源、农业农村等部门，根据城乡居住人口密度、流动人群数量、公共场所分布状态等影响公厕需求的因素，依照《城市环境卫生设施规划标准》《城市公共厕所设计标准》《农村公共厕所建设与管理规范》等标准、规范，将公厕纳入环境卫生设施专项规划，", "报", "本级人民政府", .approval, .organize, none⟩
theorem rule_a88d2e34a41d_8 (e : Evidence) : review check_a88d2e34a41d_8 e = .met ↔ inOrder check_a88d2e34a41d_8 e :=
  ordered_iff check_a88d2e34a41d_8 e
example : tests check_a88d2e34a41d_8 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《成都市公园条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282061c861fa
原文节选
第七条（节选）　市园林行政管理部门应会同有关行政管理部门依据成都市城市总体规划、分区规划和绿地系统规划编制公园发展规划和实施计划，报市人民政府批准后实施。
报批后单项程序核对
-/
def check_150ddaea0c1c_7 : Rule := ⟨"市园林行政管理部门应会同有关行政管理部门依据成都市城市总体规划、分区规划和绿地系统规划编制公园发展规划和实施计划，", "报", "市人民政府", .approval, .implement, none⟩
theorem rule_150ddaea0c1c_7 (e : Evidence) : review check_150ddaea0c1c_7 e = .met ↔ inOrder check_150ddaea0c1c_7 e :=
  ordered_iff check_150ddaea0c1c_7 e
example : tests check_150ddaea0c1c_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《成都市城市景观风貌保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016b7d34b0792413
原文节选
第二十条（节选）　建设主管部门负责组织编制公共区域特色艺术品建设导则，报本级人民政府批准后执行。
报批后单项程序核对
-/
def check_9bd4cf5abcf3_20 : Rule := ⟨"建设主管部门负责组织编制公共区域特色艺术品建设导则，", "报", "本级人民政府", .approval, .execute, none⟩
theorem rule_9bd4cf5abcf3_20 (e : Evidence) : review check_9bd4cf5abcf3_20 e = .met ↔ inOrder check_9bd4cf5abcf3_20 e :=
  ordered_iff check_9bd4cf5abcf3_20 e
example : tests check_9bd4cf5abcf3_20 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《成都市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebf217c693efe
原文节选
第十四条（节选）　城市管理部门应当拟订实施市容和环境卫生责任区制度的具体方案，报同级人民政府批准后执行。
报批后单项程序核对
-/
def check_20990d653258_14 : Rule := ⟨"城市管理部门应当拟订实施市容和环境卫生责任区制度的具体方案，", "报", "同级人民政府", .approval, .execute, none⟩
theorem rule_20990d653258_14 (e : Evidence) : review check_20990d653258_14 e = .met ↔ inOrder check_20990d653258_14 e :=
  ordered_iff check_20990d653258_14 e
example : tests check_20990d653258_14 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《成都市都江堰灌区保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15714662f43a0
原文节选
第十六条（节选）　水利工程管理范围内，新建、改建、扩建各类建设项目的，建设单位或者个人应当事先征得水利工程管理单位、所有权人同意，报经有管辖权的水行政主管部门批准后实施，
报批后单项程序核对
-/
def check_54ccddac04ca_16 : Rule := ⟨"水利工程管理范围内，新建、改建、扩建各类建设项目的，建设单位或者个人应当事先征得水利工程管理单位、所有权人同意，", "报经", "有管辖权的水行政主管部门", .approval, .implement, none⟩
theorem rule_54ccddac04ca_16 (e : Evidence) : review check_54ccddac04ca_16 e = .met ↔ inOrder check_54ccddac04ca_16 e :=
  ordered_iff check_54ccddac04ca_16 e
example : tests check_54ccddac04ca_16 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

/- 《成都市食用农产品质量安全条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281fc5876146
原文节选
第七条（节选）　市和区（市）县人民政府农业行政主管部门应根据自然条件、土地利用规划和食用农产品的生产特点及质量安全要求，制定本行政区域食用农产品生产布局规划，报本级人民政府批准后向社会公布。
报批后单项程序核对
-/
def check_1c42001855f0_7 : Rule := ⟨"市和区（市）县人民政府农业行政主管部门应根据自然条件、土地利用规划和食用农产品的生产特点及质量安全要求，制定本行政区域食用农产品生产布局规划，", "报", "本级人民政府", .approval, .publicNotice, none⟩
theorem rule_1c42001855f0_7 (e : Evidence) : review check_1c42001855f0_7 e = .met ↔ inOrder check_1c42001855f0_7 e :=
  ordered_iff check_1c42001855f0_7 e
example : tests check_1c42001855f0_7 =
    [.met, .pending, .unmet, .pending, .met, .met, .met, .unmet, .unmet, .unmet,
     .pending, .outside, .pending] := by rfl

end LocalLaw.Supplement
