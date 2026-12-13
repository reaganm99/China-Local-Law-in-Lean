import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《兰州市什川古梨树保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818d0c98f0018d114f6dfb147a
原文节选
第二十六条（节选）　鼓励和促进古梨树保护的科学研究，推广古梨树保护的科研成果和技术，提高古梨树保护的水平，主要履行好以下保护利用责任：（一）申请地理标志产品保护和地理标志证明商标注册；（二）栽植培育新的梨树品种；（三）投资、参与古梨树保护及相关的科学研究活动；（四）开展古梨树利用交流合作，挖掘古梨树历史文化，打造古梨树景观品牌；（五）拥有自主知识产权的古梨树产品品牌，培育古梨树资源利用产业链，提升产品市场竞争力。
按项核对政策支持
-/
def check_452a65d7b3fd_26 : Rule :=
  ⟨"鼓励和促进古梨树保护的科学研究，推广古梨树保护的科研成果和技术，提高古梨树保护的水平，主要履行好以下保护利用责任：", .support, ["申请地理标志产品保护和地理标志证明商标注册", "栽植培育新的梨树品种", "投资、参与古梨树保护及相关的科学研究活动", "开展古梨树利用交流合作，挖掘古梨树历史文化，打造古梨树景观品牌", "拥有自主知识产权的古梨树产品品牌，培育古梨树资源利用产业链，提升产品市场竞争力"]⟩
theorem rule_452a65d7b3fd_26 (i : Nat) (e : Evidence) :
    review check_452a65d7b3fd_26 i e = positive check_452a65d7b3fd_26.mode ↔
    e.scope check_452a65d7b3fd_26.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_452a65d7b3fd_26 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_452a65d7b3fd_26 i e
example : tests check_452a65d7b3fd_26 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《兰州市供热用热条例》
https://flk.npc.gov.cn/detail?id=ff80818179b2ae250179d608d85e2d00
原文节选
第三十七条（节选）　供热设施的管理维护责任按照下列规定划分：(一)供热锅炉及附属设施由供热单位负责；(二)供热锅炉房、换热站至热用户楼栋单元阀前的管网和楼内共用供热设施由供热单位负责；(三)非居民用户的供热设施由房屋所有权人或管理人负责。
按项核对办理规定
-/
def check_196f303b1151_37 : Rule :=
  ⟨"供热设施的管理维护责任按照下列规定划分：", .standard, ["供热锅炉及附属设施由供热单位负责", "供热锅炉房、换热站至热用户楼栋单元阀前的管网和楼内共用供热设施由供热单位负责", "非居民用户的供热设施由房屋所有权人或管理人负责"]⟩
theorem rule_196f303b1151_37 (i : Nat) (e : Evidence) :
    review check_196f303b1151_37 i e = positive check_196f303b1151_37.mode ↔
    e.scope check_196f303b1151_37.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_196f303b1151_37 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_196f303b1151_37 i e
example : tests check_196f303b1151_37 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《兰州市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff80818197f7595f01981b6db5a6734c
原文节选
第二十条（节选）　市、县（区）人民政府相关部门可以采取下列措施，引导多元主体开展居家社区养老服务：（一）鼓励单位和个人利用住宅区附近闲置的场所和设施，依法开展养老服务；（二）鼓励物业服务人与房地产开发企业协商，将房地产开发企业自持的房屋改造为养老服务用房；（三）鼓励家政、物业等企业发挥自身优势，为老年人提供多样化养老服务；（四）鼓励机关、团体和企业事业单位开放所属服务场所，为老年人提供就餐、文化、娱乐、健身等服务；（五）鼓励邻里互助养老和老年人之间的互助服务，鼓励低龄健康老年人为高龄老年人提供服务；（六）鼓励设立家庭养老照护床位，由符合条件的养老服务机构为老年人提供上门照护服务。
按项核对可选方式
-/
def check_e0f019f0edb5_20 : Rule :=
  ⟨"市、县（区）人民政府相关部门可以采取下列措施，引导多元主体开展居家社区养老服务：", .option, ["鼓励单位和个人利用住宅区附近闲置的场所和设施，依法开展养老服务", "鼓励物业服务人与房地产开发企业协商，将房地产开发企业自持的房屋改造为养老服务用房", "鼓励家政、物业等企业发挥自身优势，为老年人提供多样化养老服务", "鼓励机关、团体和企业事业单位开放所属服务场所，为老年人提供就餐、文化、娱乐、健身等服务", "鼓励邻里互助养老和老年人之间的互助服务，鼓励低龄健康老年人为高龄老年人提供服务", "鼓励设立家庭养老照护床位，由符合条件的养老服务机构为老年人提供上门照护服务"]⟩
theorem rule_e0f019f0edb5_20 (i : Nat) (e : Evidence) :
    review check_e0f019f0edb5_20 i e = positive check_e0f019f0edb5_20.mode ↔
    e.scope check_e0f019f0edb5_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_e0f019f0edb5_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_e0f019f0edb5_20 i e
example : tests check_e0f019f0edb5_20 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《兰州市城乡规划条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68c03017de4e5dd2d356d
原文节选
第二十四条（节选）　经批准后的城乡总体规划确需修改的，应当按照以下要求进行：（一）修改总体规划确定的城镇规模、发展目标和整体功能布局及规划区范围，涉及多项强制性内容调整的，经原批准机关同意，应当按照制定规划的程序进行；（二）修改总体规划确定的强制性内容，不影响建设用地规模、发展目标和整体功能布局及规划区范围的，应当经原批准机关同意后，进行专题评估，编制修改方案，报原批准机关批准；（三）修改总体规划的非强制性内容，由组织编制机关在编制下一层次规划中具体作出修改。
按项核对办理要求
-/
def check_63e4f5ba690c_24 : Rule :=
  ⟨"经批准后的城乡总体规划确需修改的，应当按照以下要求进行：", .duty, ["修改总体规划确定的城镇规模、发展目标和整体功能布局及规划区范围，涉及多项强制性内容调整的，经原批准机关同意，应当按照制定规划的程序进行", "修改总体规划确定的强制性内容，不影响建设用地规模、发展目标和整体功能布局及规划区范围的，应当经原批准机关同意后，进行专题评估，编制修改方案，报原批准机关批准", "修改总体规划的非强制性内容，由组织编制机关在编制下一层次规划中具体作出修改"]⟩
theorem rule_63e4f5ba690c_24 (i : Nat) (e : Evidence) :
    review check_63e4f5ba690c_24 i e = positive check_63e4f5ba690c_24.mode ↔
    e.scope check_63e4f5ba690c_24.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_63e4f5ba690c_24 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_63e4f5ba690c_24 i e
example : tests check_63e4f5ba690c_24 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《兰州市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907351a50190bfd4d5f1340c
原文节选
第三十三条（节选）　本市行政区域内以河道为边界或者跨县（区）河道的治理与利用，按照下列规定执行：（一）位于边界的河道和水工程，应当严格执行有关方面共同商定的边界水事协议，实行联防联控制度；（二）在跨县（区）的河道上，未经统一规划和各方协议，上游不得扩大排水，下游不得设置阻水障碍缩小河道的排水能力；（三）执行协议过程中发生异议，各方可以协商解决或者申请上一级人民政府裁决。
按项核对办理规定
-/
def check_f772148ff8c2_33 : Rule :=
  ⟨"本市行政区域内以河道为边界或者跨县（区）河道的治理与利用，按照下列规定执行：", .standard, ["位于边界的河道和水工程，应当严格执行有关方面共同商定的边界水事协议，实行联防联控制度", "在跨县（区）的河道上，未经统一规划和各方协议，上游不得扩大排水，下游不得设置阻水障碍缩小河道的排水能力", "执行协议过程中发生异议，各方可以协商解决或者申请上一级人民政府裁决"]⟩
theorem rule_f772148ff8c2_33 (i : Nat) (e : Evidence) :
    review check_f772148ff8c2_33 i e = positive check_f772148ff8c2_33.mode ↔
    e.scope check_f772148ff8c2_33.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_f772148ff8c2_33 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_f772148ff8c2_33 i e
example : tests check_f772148ff8c2_33 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《兰州经济技术开发区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128073e70490a
原文节选
第二十条（节选）　开发区应当重点引进和开发下列先进技术或者高新技术：（一）与产业升级、发展新兴产业或者新产品有关的；（二）对企业技术改造和产品更新换代有促进作用的；（三）产品外销或者能够替代进口的；（四）生产工艺和制造技术先进的；（五）其他经有关部门认定的先进技术或者高新技术。
按项核对办理要求
-/
def check_b0d80e4bd7f5_20 : Rule :=
  ⟨"开发区应当重点引进和开发下列先进技术或者高新技术：", .duty, ["与产业升级、发展新兴产业或者新产品有关的", "对企业技术改造和产品更新换代有促进作用的", "产品外销或者能够替代进口的", "生产工艺和制造技术先进的", "其他经有关部门认定的先进技术或者高新技术"]⟩
theorem rule_b0d80e4bd7f5_20 (i : Nat) (e : Evidence) :
    review check_b0d80e4bd7f5_20 i e = positive check_b0d80e4bd7f5_20.mode ↔
    e.scope check_b0d80e4bd7f5_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b0d80e4bd7f5_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b0d80e4bd7f5_20 i e
example : tests check_b0d80e4bd7f5_20 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
