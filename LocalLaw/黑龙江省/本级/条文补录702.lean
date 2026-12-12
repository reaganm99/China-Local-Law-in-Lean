import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《黑龙江省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201737a4bd2ca0b12
原文节选
第五条（节选）　县级以上人民政府有关部门应当按照各自的职责，共同做好道路运输管理相关工作。
县级以上职责
-/
def check_12453068b92d_5 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "按照各自的职责，共同做好道路运输管理相关工作", false⟩
theorem rule_12453068b92d_5 (xs : List Entry) :
    review check_12453068b92d_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_12453068b92d_5 x :=
  witness _ _
example : tests check_12453068b92d_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第二十六条（节选）　县级以上人民政府林业、国土资源、环境保护、草原等行政主管部门应当对开发和开采单位的地表植被恢复情况进行监督检查。
县级以上职责
-/
def check_f772b2d3d01d_26 : Rule := ⟨.countyUp, "县级以上人民政府林业、国土资源、环境保护、草原等行政主管部门", "对开发和开采单位的地表植被恢复情况进行监督检查", false⟩
theorem rule_f772b2d3d01d_26 (xs : List Entry) :
    review check_f772b2d3d01d_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f772b2d3d01d_26 x :=
  witness _ _
example : tests check_f772b2d3d01d_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省防沙治沙条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed4bed3114179
原文节选
第三十二条（节选）　各级人民政府及其林业行政主管部门应当对沙化土地治理责任的落实情况进行监督检查。
各级职责
-/
def check_f772b2d3d01d_32 : Rule := ⟨.localLevels, "各级人民政府及其林业行政主管部门", "对沙化土地治理责任的落实情况进行监督检查", false⟩
theorem rule_f772b2d3d01d_32 (xs : List Entry) :
    review check_f772b2d3d01d_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f772b2d3d01d_32 x :=
  witness _ _
example : tests check_f772b2d3d01d_32 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第六条（节选）　乡镇人民政府、街道办事处应当配合县级以上人民政府文化主管部门做好非物质文化遗产保护、保存工作。
乡镇和街道职责
-/
def check_6ca64c738f2d_6 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "配合县级以上人民政府文化主管部门做好非物质文化遗产保护、保存工作", false⟩
theorem rule_6ca64c738f2d_6 (xs : List Entry) :
    review check_6ca64c738f2d_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ca64c738f2d_6 x :=
  witness _ _
example : tests check_6ca64c738f2d_6 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第二十三条（节选）　县级以上人民政府文化主管部门应当将非物质文化遗产传播与农村文化、社区文化、校园文化、企业文化、军营文化建设相结合，组织开展代表性项目的展示和表演等活动。
县级以上职责
-/
def check_6ca64c738f2d_23 : Rule := ⟨.countyUp, "县级以上人民政府文化主管部门", "将非物质文化遗产传播与农村文化、社区文化、校园文化、企业文化、军营文化建设相结合，组织开展代表性项目的展示和表演等活动", false⟩
theorem rule_6ca64c738f2d_23 (xs : List Entry) :
    review check_6ca64c738f2d_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ca64c738f2d_23 x :=
  witness _ _
example : tests check_6ca64c738f2d_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第二十八条（节选）　县级以上人民政府应当引导扶持代表性项目生产性保护示范中心、示范基地或者示范园区建设，并在场所、资金和基础设施建设等方面给予支持。
县级以上职责
-/
def check_6ca64c738f2d_28 : Rule := ⟨.countyUp, "县级以上人民政府", "引导扶持代表性项目生产性保护示范中心、示范基地或者示范园区建设，并在场所、资金和基础设施建设等方面给予支持", false⟩
theorem rule_6ca64c738f2d_28 (xs : List Entry) :
    review check_6ca64c738f2d_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ca64c738f2d_28 x :=
  witness _ _
example : tests check_6ca64c738f2d_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第三十四条（节选）　县级以上人民政府及其有关部门应当对已经转化为文化产品、旅游产品或者文化服务的代表性项目，在场所提供、产品设计、扩大生产、宣传推介、产品销售等方面给予支持，推动其形成文化产业。
县级以上职责
-/
def check_6ca64c738f2d_34 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "对已经转化为文化产品、旅游产品或者文化服务的代表性项目，在场所提供、产品设计、扩大生产、宣传推介、产品销售等方面给予支持，推动其形成文化产业", false⟩
theorem rule_6ca64c738f2d_34 (xs : List Entry) :
    review check_6ca64c738f2d_34 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ca64c738f2d_34 x :=
  witness _ _
example : tests check_6ca64c738f2d_34 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省非物质文化遗产条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612806dc9e4899
原文节选
第三十五条（节选）　县级以上人民政府应当在旅游景区内为代表性项目的展示、表演创造条件，发挥代表性项目的特色优势，推动文化和旅游相互融合，发展独具特色的文化旅游。
县级以上职责
-/
def check_6ca64c738f2d_35 : Rule := ⟨.countyUp, "县级以上人民政府", "在旅游景区内为代表性项目的展示、表演创造条件，发挥代表性项目的特色优势，推动文化和旅游相互融合，发展独具特色的文化旅游", false⟩
theorem rule_6ca64c738f2d_35 (xs : List Entry) :
    review check_6ca64c738f2d_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6ca64c738f2d_35 x :=
  witness _ _
example : tests check_6ca64c738f2d_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第六条（节选）　各级人民政府应当在预算草案、预算调整方案、决算草案中，及时、完整、真实编制政府债务，细化、完善相关报告内容。
各级职责
-/
def check_8cc466d56f62_6 : Rule := ⟨.localLevels, "各级人民政府", "在预算草案、预算调整方案、决算草案中，及时、完整、真实编制政府债务，细化、完善相关报告内容", false⟩
theorem rule_8cc466d56f62_6 (xs : List Entry) :
    review check_8cc466d56f62_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8cc466d56f62_6 x :=
  witness _ _
example : tests check_8cc466d56f62_6 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省预算审查监督条例》
https://flk.npc.gov.cn/detail?id=ff8081817bdd7e17017be2e97e813099
原文节选
第三十三条（节选）　县级以上人民政府应当向本级人民代表大会常务委员会报送政府债务预算收支安排情况表，反映政府债务限额、新增债务、预计余额、债券项目安排等情况。
县级以上职责
-/
def check_8cc466d56f62_33 : Rule := ⟨.countyUp, "县级以上人民政府", "向本级人民代表大会常务委员会报送政府债务预算收支安排情况表，反映政府债务限额、新增债务、预计余额、债券项目安排等情况", false⟩
theorem rule_8cc466d56f62_33 (xs : List Entry) :
    review check_8cc466d56f62_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8cc466d56f62_33 x :=
  witness _ _
example : tests check_8cc466d56f62_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第七条（节选）　乡（镇）人民政府、街道办事处应当将食品安全监管工作纳入社会综合治理网格化管理，明确网格内食品安全监管联络员及具体职责，推动监管力量下沉基层。
乡镇和街道职责
-/
def check_0060519ef94d_7 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "将食品安全监管工作纳入社会综合治理网格化管理，明确网格内食品安全监管联络员及具体职责，推动监管力量下沉基层", false⟩
theorem rule_0060519ef94d_7 (xs : List Entry) :
    review check_0060519ef94d_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0060519ef94d_7 x :=
  witness _ _
example : tests check_0060519ef94d_7 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第五十八条（节选）　县级以上人民政府农业农村、市场监督管理等部门应当加强食用农产品种植养殖环节信息和食品生产经营环节信息归集，并依托食品安全监督管理服务平台推动数据整合，实现信息可追溯。
县级以上职责
-/
def check_0060519ef94d_58 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、市场监督管理等部门", "加强食用农产品种植养殖环节信息和食品生产经营环节信息归集，并依托食品安全监督管理服务平台推动数据整合，实现信息可追溯", false⟩
theorem rule_0060519ef94d_58 (xs : List Entry) :
    review check_0060519ef94d_58 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0060519ef94d_58 x :=
  witness _ _
example : tests check_0060519ef94d_58 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d85adac981ca0
原文节选
第一百条（节选）　县级以上人民政府市场监督管理、卫生健康、农业农村等部门应当按照各自职责加强食品安全保障，加大供应商审核和食品检验力度。
县级以上职责
-/
def check_0060519ef94d_100 : Rule := ⟨.countyUp, "县级以上人民政府市场监督管理、卫生健康、农业农村等部门", "按照各自职责加强食品安全保障，加大供应商审核和食品检验力度", false⟩
theorem rule_0060519ef94d_100 (xs : List Entry) :
    review check_0060519ef94d_100 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0060519ef94d_100 x :=
  witness _ _
example : tests check_0060519ef94d_100 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第五条（节选）　县级以上人民政府应当建立由自然资源主管部门作为牵头部门，农业农村、水行政、发展改革、财政、生态环境、林业和草原、公安、交通运输、市场监管等有关部门和邮政管理机构组成的黑土地保护利用工作联席会议制度，加强协调指导，明确工作责任，推动黑土地保护利用工作落实。
县级以上职责
-/
def check_66727f392d76_5 : Rule := ⟨.countyUp, "县级以上人民政府", "建立由自然资源主管部门作为牵头部门，农业农村、水行政、发展改革、财政、生态环境、林业和草原、公安、交通运输、市场监管等有关部门和邮政管理机构组成的黑土地保护利用工作联席会议制度，加强协调指导，明确工作责任，推动黑土地保护利用工作落实", false⟩
theorem rule_66727f392d76_5 (xs : List Entry) :
    review check_66727f392d76_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66727f392d76_5 x :=
  witness _ _
example : tests check_66727f392d76_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第八条（节选）　县级以上人民政府应当将黑土地保护目标完成情况纳入考核内容。
县级以上职责
-/
def check_66727f392d76_8 : Rule := ⟨.countyUp, "县级以上人民政府", "将黑土地保护目标完成情况纳入考核内容", false⟩
theorem rule_66727f392d76_8 (xs : List Entry) :
    review check_66727f392d76_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66727f392d76_8 x :=
  witness _ _
example : tests check_66727f392d76_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第十四条（节选）　各级人民政府应当在黑土地保护周组织开展黑土地保护主题活动。
各级职责
-/
def check_66727f392d76_14 : Rule := ⟨.localLevels, "各级人民政府", "在黑土地保护周组织开展黑土地保护主题活动", false⟩
theorem rule_66727f392d76_14 (xs : List Entry) :
    review check_66727f392d76_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66727f392d76_14 x :=
  witness _ _
example : tests check_66727f392d76_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第二十二条（节选）　县级以上人民政府应当建立黑土地保护激励机制，通过实施项目、保护试点和发放补贴等扶持政策，提高农业生产经营者和有关管理单位保护黑土地的积极性。
县级以上职责
-/
def check_66727f392d76_22 : Rule := ⟨.countyUp, "县级以上人民政府", "建立黑土地保护激励机制，通过实施项目、保护试点和发放补贴等扶持政策，提高农业生产经营者和有关管理单位保护黑土地的积极性", false⟩
theorem rule_66727f392d76_22 (xs : List Entry) :
    review check_66727f392d76_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66727f392d76_22 x :=
  witness _ _
example : tests check_66727f392d76_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第二十五条（节选）　县级以上人民政府自然资源主管部门应当会同农业农村、水行政、公安、交通运输、市场监管等部门和邮政管理机构建立健全保护黑土地资源监督管理制度，提高对盗挖、滥挖、非法买卖黑土和其他破坏黑土地资源、生态环境行为的综合治理能力。
县级以上职责
-/
def check_66727f392d76_25 : Rule := ⟨.countyUp, "县级以上人民政府自然资源主管部门", "会同农业农村、水行政、公安、交通运输、市场监管等部门和邮政管理机构建立健全保护黑土地资源监督管理制度，提高对盗挖、滥挖、非法买卖黑土和其他破坏黑土地资源、生态环境行为的综合治理能力", false⟩
theorem rule_66727f392d76_25 (xs : List Entry) :
    review check_66727f392d76_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66727f392d76_25 x :=
  witness _ _
example : tests check_66727f392d76_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第三十一条（节选）　县级以上人民政府应当采取措施，支持农药、肥料、农用薄膜等农业投入品包装物、废弃物的回收以及资源化利用或者无害化处理。
县级以上职责
-/
def check_66727f392d76_31 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施，支持农药、肥料、农用薄膜等农业投入品包装物、废弃物的回收以及资源化利用或者无害化处理", false⟩
theorem rule_66727f392d76_31 (xs : List Entry) :
    review check_66727f392d76_31 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66727f392d76_31 x :=
  witness _ _
example : tests check_66727f392d76_31 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第三十二条（节选）　县级以上人民政府应当支持开展畜禽粪污无害化处理和资源化利用。
县级以上职责
-/
def check_66727f392d76_32 : Rule := ⟨.countyUp, "县级以上人民政府", "支持开展畜禽粪污无害化处理和资源化利用", false⟩
theorem rule_66727f392d76_32 (xs : List Entry) :
    review check_66727f392d76_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66727f392d76_32 x :=
  witness _ _
example : tests check_66727f392d76_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第四十一条（节选）　县级以上人民政府应当制定并组织实施高标准农田建设规划，提高农田建设标准和质量，建设集中连片、设施配套、旱涝保收、高产稳产、生态良好的高标准农田。
县级以上职责
-/
def check_66727f392d76_41 : Rule := ⟨.countyUp, "县级以上人民政府", "制定并组织实施高标准农田建设规划，提高农田建设标准和质量，建设集中连片、设施配套、旱涝保收、高产稳产、生态良好的高标准农田", false⟩
theorem rule_66727f392d76_41 (xs : List Entry) :
    review check_66727f392d76_41 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66727f392d76_41 x :=
  witness _ _
example : tests check_66727f392d76_41 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《黑龙江省黑土地保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081818cfd7b15018d0a9e81422514
原文节选
第四十九条（节选）　县级以上人民政府有关部门应当依法严格审查省际间黑土的运输和交易。
县级以上职责
-/
def check_66727f392d76_49 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "依法严格审查省际间黑土的运输和交易", false⟩
theorem rule_66727f392d76_49 (xs : List Entry) :
    review check_66727f392d76_49 xs = .conflict ↔ ∃ x ∈ xs, contrary check_66727f392d76_49 x :=
  witness _ _
example : tests check_66727f392d76_49 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《龙凤山区域大气本底站气象设施和气象探测环境保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804b1234651
原文节选
第十条（节选）　任何单位和个人不得擅自涂改、移动、破坏、损毁保护标志。
普遍禁止
-/
def check_baa0f220def7_10 : Rule := ⟨.publicActors, "任何单位和个人", "擅自涂改、移动、破坏、损毁保护标志", true⟩
theorem rule_baa0f220def7_10 (xs : List Entry) :
    review check_baa0f220def7_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_baa0f220def7_10 x :=
  witness _ _
example : tests check_baa0f220def7_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
