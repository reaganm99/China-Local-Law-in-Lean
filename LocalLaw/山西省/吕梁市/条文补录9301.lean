import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《吕梁市古树名木保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817c636282017c73a7a25a70ce
原文节选
第十二条（节选）　县（市、区）人民政府古树名木主管部门应当按照国家和省古树名木鉴定规范对古树名木组织鉴定，并按照下列规定进行认定和公布：（一）一级古树和名木报省人民政府古树名木主管部门认定和公布；（二）二级古树由市人民政府古树名木主管部门认定和公布，报省人民政府古树名木主管部门备案；（三）三级古树由县（市、区）人民政府古树名木主管部门认定和公布，并分别报省、市人民政府古树名木主管部门备案。
按项核对办理要求
-/
def check_b1187f136563_12 : Rule :=
  ⟨"县（市、区）人民政府古树名木主管部门应当按照国家和省古树名木鉴定规范对古树名木组织鉴定，并按照下列规定进行认定和公布：", .duty, ["一级古树和名木报省人民政府古树名木主管部门认定和公布", "二级古树由市人民政府古树名木主管部门认定和公布，报省人民政府古树名木主管部门备案", "三级古树由县（市、区）人民政府古树名木主管部门认定和公布，并分别报省、市人民政府古树名木主管部门备案"]⟩
theorem rule_b1187f136563_12 (i : Nat) (e : Evidence) :
    review check_b1187f136563_12 i e = positive check_b1187f136563_12.mode ↔
    e.scope check_b1187f136563_12.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b1187f136563_12 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b1187f136563_12 i e
example : tests check_b1187f136563_12 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吕梁市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7559209217a0
原文节选
第十四条（节选）　市、县（市、区）人民政府及其有关部门应当采取下列措施，防治工业污染：（一）合理确定产业布局，落实国家高耗能、高污染和资源性行业准入条件规定，禁止新建、扩建高排放、高污染项目；（二）对列入高污染行业退出目录的项目有计划地调整退出，支持高污染项目实施技术改造或者自愿关闭、搬迁、转产；（三）鼓励和支持工业企业采用先进清洁生产技术、工艺和设备；（四）合理布局开发区、工业集聚区产业和规模，新建、改建、扩建项目充分考虑园区环境容量的承载能力，引导企业项目有序进入和退出园区。
按项核对办理要求
-/
def check_b0b99f4349c8_14 : Rule :=
  ⟨"市、县（市、区）人民政府及其有关部门应当采取下列措施，防治工业污染：", .duty, ["合理确定产业布局，落实国家高耗能、高污染和资源性行业准入条件规定，禁止新建、扩建高排放、高污染项目", "对列入高污染行业退出目录的项目有计划地调整退出，支持高污染项目实施技术改造或者自愿关闭、搬迁、转产", "鼓励和支持工业企业采用先进清洁生产技术、工艺和设备", "合理布局开发区、工业集聚区产业和规模，新建、改建、扩建项目充分考虑园区环境容量的承载能力，引导企业项目有序进入和退出园区"]⟩
theorem rule_b0b99f4349c8_14 (i : Nat) (e : Evidence) :
    review check_b0b99f4349c8_14 i e = positive check_b0b99f4349c8_14.mode ↔
    e.scope check_b0b99f4349c8_14.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b0b99f4349c8_14 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b0b99f4349c8_14 i e
example : tests check_b0b99f4349c8_14 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吕梁市控制和查处违法建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29b5001882ce922143eb5
原文节选
第五条（节选）　市、县（市、区）人民政府应当设立由相关部门参加的控制和查处违法建设指导协调机构，负责协调和处理下列工作：（一）制定控制和查处违法建设工作制度和方案，并组织实施；（二）指导、协调依法强制拆除工作；（三）协调处理控制和查处违法建设工作的重大问题；（四）落实上级政府督促、交办的违法建设查处事项；（五）协调解决控制和查处违法建设的其他事项。
按项核对办理要求
-/
def check_100b8614b602_5 : Rule :=
  ⟨"市、县（市、区）人民政府应当设立由相关部门参加的控制和查处违法建设指导协调机构，负责协调和处理下列工作：", .duty, ["制定控制和查处违法建设工作制度和方案，并组织实施", "指导、协调依法强制拆除工作", "协调处理控制和查处违法建设工作的重大问题", "落实上级政府督促、交办的违法建设查处事项", "协调解决控制和查处违法建设的其他事项"]⟩
theorem rule_100b8614b602_5 (i : Nat) (e : Evidence) :
    review check_100b8614b602_5 i e = positive check_100b8614b602_5.mode ↔
    e.scope check_100b8614b602_5.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_100b8614b602_5 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_100b8614b602_5 i e
example : tests check_100b8614b602_5 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第二十五条（节选）　推进移风易俗，文明婚丧祭祀，公民自觉遵守下列规定：（一）文明节俭操办婚丧喜庆事宜，不得索要、收受高价彩礼，不得大操大办、铺张浪费；（二）树立厚养薄葬观念，生态殡葬，环保祭祀；（三）殡葬时不得在城镇街道停放遗体、搭设灵堂、摆放花圈、吹奏鼓乐、抛撒冥纸、吊唁和进行游街活动；（四）不得在广场、公园、绿地、城市道路等公共场所焚烧祭品；（五）其他婚丧祭祀文明行为规范。
按项核对办理规定
-/
def check_bc072e6bf9dd_25 : Rule :=
  ⟨"推进移风易俗，文明婚丧祭祀，公民自觉遵守下列规定：", .standard, ["文明节俭操办婚丧喜庆事宜，不得索要、收受高价彩礼，不得大操大办、铺张浪费", "树立厚养薄葬观念，生态殡葬，环保祭祀", "殡葬时不得在城镇街道停放遗体、搭设灵堂、摆放花圈、吹奏鼓乐、抛撒冥纸、吊唁和进行游街活动", "不得在广场、公园、绿地、城市道路等公共场所焚烧祭品", "其他婚丧祭祀文明行为规范"]⟩
theorem rule_bc072e6bf9dd_25 (i : Nat) (e : Evidence) :
    review check_bc072e6bf9dd_25 i e = positive check_bc072e6bf9dd_25.mode ↔
    e.scope check_bc072e6bf9dd_25.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc072e6bf9dd_25 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bc072e6bf9dd_25 i e
example : tests check_bc072e6bf9dd_25 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《吕梁市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817d55643e017d7a30269a271e
原文节选
第二十八条（节选）　崇尚绿色健康低碳生活，倡导下列文明行为：（一）节约水、电、气等资源；（二）绿色出行，优先选择步行、骑车或者乘坐公共交通工具；（三）使用环保产品，拒绝高污染、高环境风险产品；（四）拒绝过度包装，自觉使用绿色包装；（五）积极参与全民健身、全民阅读和爱国卫生等活动；（六）其他绿色健康生活文明行为。
按项核对政策支持
-/
def check_bc072e6bf9dd_28 : Rule :=
  ⟨"崇尚绿色健康低碳生活，倡导下列文明行为：", .support, ["节约水、电、气等资源", "绿色出行，优先选择步行、骑车或者乘坐公共交通工具", "使用环保产品，拒绝高污染、高环境风险产品", "拒绝过度包装，自觉使用绿色包装", "积极参与全民健身、全民阅读和爱国卫生等活动", "其他绿色健康生活文明行为"]⟩
theorem rule_bc072e6bf9dd_28 (i : Nat) (e : Evidence) :
    review check_bc072e6bf9dd_28 i e = positive check_bc072e6bf9dd_28.mode ↔
    e.scope check_bc072e6bf9dd_28.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_bc072e6bf9dd_28 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_bc072e6bf9dd_28 i e
example : tests check_bc072e6bf9dd_28 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
