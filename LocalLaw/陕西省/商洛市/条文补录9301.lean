import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《商洛市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a2997df740558
原文节选
第十七条（节选）　建设单位应当向物业所在地的街道办事处、镇人民政府报送筹备首次业主大会会议所需的下列资料：（一）物业服务区域划分资料；（二）物业服务区域内建筑物面积清册；（三）业主名册及联系方式；（四）建筑规划总平面图；（五）共用设施设备的交接资料；（六）物业服务用房配置确认资料；（七）其他有关的文件资料。
按项核对办理要求
-/
def check_fce4f4cb8ec2_17 : Rule :=
  ⟨"建设单位应当向物业所在地的街道办事处、镇人民政府报送筹备首次业主大会会议所需的下列资料：", .duty, ["物业服务区域划分资料", "物业服务区域内建筑物面积清册", "业主名册及联系方式", "建筑规划总平面图", "共用设施设备的交接资料", "物业服务用房配置确认资料", "其他有关的文件资料"]⟩
theorem rule_fce4f4cb8ec2_17 (i : Nat) (e : Evidence) :
    review check_fce4f4cb8ec2_17 i e = positive check_fce4f4cb8ec2_17.mode ↔
    e.scope check_fce4f4cb8ec2_17.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_fce4f4cb8ec2_17 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_fce4f4cb8ec2_17 i e
example : tests check_fce4f4cb8ec2_17 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《商洛市制定地方性法规条例》
https://flk.npc.gov.cn/detail?id=ff808181968021090196b293bee11f78
原文节选
第七条（节选）　下列事项，由市人民代表大会制定地方性法规：（一）法律规定应当由市人民代表大会制定地方性法规的事项；（二）涉及市人民代表大会职权的事项；（三）属于本市行政区域特别重大事项。
按项核对地方立法事项
-/
def check_00137d7bc0d4_7 : Rule :=
  ⟨"下列事项，由市人民代表大会制定地方性法规：", .legislation, ["法律规定应当由市人民代表大会制定地方性法规的事项", "涉及市人民代表大会职权的事项", "属于本市行政区域特别重大事项"]⟩
theorem rule_00137d7bc0d4_7 (i : Nat) (e : Evidence) :
    review check_00137d7bc0d4_7 i e = positive check_00137d7bc0d4_7.mode ↔
    e.scope check_00137d7bc0d4_7.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_00137d7bc0d4_7 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_00137d7bc0d4_7 i e
example : tests check_00137d7bc0d4_7 =
    [.badIndex, .badIndex, .legislativeMatter, .legislativeMatter, .notMatched, .notMatched, .legislativeMatter, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《商洛市城市排水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819fad31e2019feada49ad7fcf
原文节选
第二十二条（节选）　排水设施的运营维护管理责任，按照下列规定确定：（一）城市公共排水设施由市、县（区）人民政府确定的排水设施运营维护单位负责；（二）自用排水设施由产权单位（人）或者受委托单位、使用人负责；（三）道路规划红线外的排水设施，由房屋管理部门或者物业管理单位负责；（四）对产权不明、无物业管理、无受委托单位管理，难以确定运营维护管理责任主体的排水设施，由所在县（区）人民政府确定责任主体。
按项核对办理规定
-/
def check_25738959af5e_22 : Rule :=
  ⟨"排水设施的运营维护管理责任，按照下列规定确定：", .standard, ["城市公共排水设施由市、县（区）人民政府确定的排水设施运营维护单位负责", "自用排水设施由产权单位（人）或者受委托单位、使用人负责", "道路规划红线外的排水设施，由房屋管理部门或者物业管理单位负责", "对产权不明、无物业管理、无受委托单位管理，难以确定运营维护管理责任主体的排水设施，由所在县（区）人民政府确定责任主体"]⟩
theorem rule_25738959af5e_22 (i : Nat) (e : Evidence) :
    review check_25738959af5e_22 i e = positive check_25738959af5e_22.mode ↔
    e.scope check_25738959af5e_22.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_25738959af5e_22 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_25738959af5e_22 i e
example : tests check_25738959af5e_22 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《商洛市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018e54926a9a3a09
原文节选
第十六条（节选）　海绵城市设施的运营维护责任主体按照下列规定确定：（一）市政设施、公园绿地、道路广场等基础设施项目的海绵城市设施应当由各项目管理单位或者各相关行业管理部门负责维护运营管理；（二）公共建筑、住宅小区等建设项目的海绵城市设施由产权人或者其委托的物业服务单位负责维护运营管理；（三）运营维护责任主体不明确的，按照“谁使用、谁维护”的原则确定运营维护责任主体。
按项核对办理规定
-/
def check_1b6df95c55ff_16 : Rule :=
  ⟨"海绵城市设施的运营维护责任主体按照下列规定确定：", .standard, ["市政设施、公园绿地、道路广场等基础设施项目的海绵城市设施应当由各项目管理单位或者各相关行业管理部门负责维护运营管理", "公共建筑、住宅小区等建设项目的海绵城市设施由产权人或者其委托的物业服务单位负责维护运营管理", "运营维护责任主体不明确的，按照“谁使用、谁维护”的原则确定运营维护责任主体"]⟩
theorem rule_1b6df95c55ff_16 (i : Nat) (e : Evidence) :
    review check_1b6df95c55ff_16 i e = positive check_1b6df95c55ff_16.mode ↔
    e.scope check_1b6df95c55ff_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_1b6df95c55ff_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_1b6df95c55ff_16 i e
example : tests check_1b6df95c55ff_16 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《商洛市陕南民歌保护传承发展条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101943ab208994bb0
原文节选
第三条（节选）　本条例保护传承的对象，包括下列具有历史、文学、艺术、美学价值的陕南民歌表现形式以及相关的实物、场所：（一）陕南民歌的歌词、曲调、曲牌、曲谱、曲目、民歌剧；（二）陕南民歌创作、收集、整理形成的资料；（三）陕南民歌特有的演唱方式、表演形式；（四）与陕南民歌相关的，具有代表性的器具实物、建筑设施和其他原始资料；（五）与陕南民歌相关的其他需要保护传承的对象。
按项核对列明范围
-/
def check_b5ce8fb7e257_3 : Rule :=
  ⟨"本条例保护传承的对象，包括下列具有历史、文学、艺术、美学价值的陕南民歌表现形式以及相关的实物、场所：", .includeItem, ["陕南民歌的歌词、曲调、曲牌、曲谱、曲目、民歌剧", "陕南民歌创作、收集、整理形成的资料", "陕南民歌特有的演唱方式、表演形式", "与陕南民歌相关的，具有代表性的器具实物、建筑设施和其他原始资料", "与陕南民歌相关的其他需要保护传承的对象"]⟩
theorem rule_b5ce8fb7e257_3 (i : Nat) (e : Evidence) :
    review check_b5ce8fb7e257_3 i e = positive check_b5ce8fb7e257_3.mode ↔
    e.scope check_b5ce8fb7e257_3.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_b5ce8fb7e257_3 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_b5ce8fb7e257_3 i e
example : tests check_b5ce8fb7e257_3 =
    [.badIndex, .badIndex, .included, .included, .notMatched, .notMatched, .included, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《商洛市非物质文化遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601943ab670144ffc
原文节选
第二十条（节选）　鼓励非物质文化遗产代表性传承人、项目保护单位、非物质文化遗产相关产品生产单位和其他社会力量，在有效保护的基础上，可以采取下列方式合理开发利用：（一）开展传统技艺产品设计研发工作，促进非物质文化遗产技术研究和成果转化应用推广；（二）建立非物质文化遗产工坊、传习所、新型创业基地等场所，为非物质文化遗产传播提供平台；（三）通过融资、合作、入股等市场机制，合理利用非物质文化遗产资源，开发具有商洛特色的传统文化产品和服务；（四）开展非物质文化遗产代表性项目对外合作与交流；（五）开展弘扬优秀非物质文化遗产为主题的文化艺术创作等。
按项核对可选方式
-/
def check_3a9cfdb4771e_20 : Rule :=
  ⟨"鼓励非物质文化遗产代表性传承人、项目保护单位、非物质文化遗产相关产品生产单位和其他社会力量，在有效保护的基础上，可以采取下列方式合理开发利用：", .option, ["开展传统技艺产品设计研发工作，促进非物质文化遗产技术研究和成果转化应用推广", "建立非物质文化遗产工坊、传习所、新型创业基地等场所，为非物质文化遗产传播提供平台", "通过融资、合作、入股等市场机制，合理利用非物质文化遗产资源，开发具有商洛特色的传统文化产品和服务", "开展非物质文化遗产代表性项目对外合作与交流", "开展弘扬优秀非物质文化遗产为主题的文化艺术创作等"]⟩
theorem rule_3a9cfdb4771e_20 (i : Nat) (e : Evidence) :
    review check_3a9cfdb4771e_20 i e = positive check_3a9cfdb4771e_20.mode ↔
    e.scope check_3a9cfdb4771e_20.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_3a9cfdb4771e_20 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_3a9cfdb4771e_20 i e
example : tests check_3a9cfdb4771e_20 =
    [.badIndex, .badIndex, .optionMatch, .optionMatch, .notMatched, .notMatched, .optionMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
