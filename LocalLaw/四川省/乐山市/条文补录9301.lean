import LocalLaw.ItemReviews

/- 对照引导语和原列顺序，仅核对指定的完整分项。适用主体、共同前提、例外、证据关联、
分项条件和各项内部的事实由外部核实。未知事实不能当作反面证据。匹配一项不代表整份清单均已履行，
也不能单凭匹配结果认定违法、适用处罚或享有其他权利。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ItemReviews
open LocalLaw.Conditional (Fact)

/- 《乐山大佛世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a13ea019c2449e
原文节选
第十八条（节选）　在乐山大佛保护范围内进行下列活动，应当经乐山大佛保护管理机构审核同意后，依法办理相关审批手续：（一）举办体育赛事、大型游乐、演艺娱乐等活动；（二）从事影视拍摄等活动；（三）实地教学、科考等活动；（四）使用无人机；（五）其他影响景观景物和生态环境的活动。
按项核对办理要求
-/
def check_97f6520b1cbd_18 : Rule :=
  ⟨"在乐山大佛保护范围内进行下列活动，应当经乐山大佛保护管理机构审核同意后，依法办理相关审批手续：", .duty, ["举办体育赛事、大型游乐、演艺娱乐等活动", "从事影视拍摄等活动", "实地教学、科考等活动", "使用无人机", "其他影响景观景物和生态环境的活动"]⟩
theorem rule_97f6520b1cbd_18 (i : Nat) (e : Evidence) :
    review check_97f6520b1cbd_18 i e = positive check_97f6520b1cbd_18.mode ↔
    e.scope check_97f6520b1cbd_18.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_97f6520b1cbd_18 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_97f6520b1cbd_18 i e
example : tests check_97f6520b1cbd_18 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《乐山市东风堰世界灌溉工程遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b493019ed9da7d602a79
原文节选
第十六条（节选）　鼓励开展下列保护、利用和传承东风堰遗产的活动：（一）开展东风堰灌区续建配套和智慧化改造，保障灌溉功能持续稳定，提升灌溉效益、防洪效益和生态效益；（二）以东风堰—千佛岩景区为核心，依托沿线遗产、特色村庄、农业产业园等发展科普教育、研学活动和休闲观光农业，推进农文旅产业融合发展；（三）组织课题研究和交流合作，挖掘整理东风堰遗产相关的非物质文化遗产，开展遗产保护传承和活态展示展演，培育新型文化业态；（四）其他保护、利用和传承东风堰遗产的活动。
按项核对政策支持
-/
def check_62cc8d957b21_16 : Rule :=
  ⟨"鼓励开展下列保护、利用和传承东风堰遗产的活动：", .support, ["开展东风堰灌区续建配套和智慧化改造，保障灌溉功能持续稳定，提升灌溉效益、防洪效益和生态效益", "以东风堰—千佛岩景区为核心，依托沿线遗产、特色村庄、农业产业园等发展科普教育、研学活动和休闲观光农业，推进农文旅产业融合发展", "组织课题研究和交流合作，挖掘整理东风堰遗产相关的非物质文化遗产，开展遗产保护传承和活态展示展演，培育新型文化业态", "其他保护、利用和传承东风堰遗产的活动"]⟩
theorem rule_62cc8d957b21_16 (i : Nat) (e : Evidence) :
    review check_62cc8d957b21_16 i e = positive check_62cc8d957b21_16.mode ↔
    e.scope check_62cc8d957b21_16.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_62cc8d957b21_16 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_62cc8d957b21_16 i e
example : tests check_62cc8d957b21_16 =
    [.badIndex, .badIndex, .supportMatch, .supportMatch, .notMatched, .notMatched, .supportMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第二十一条（节选）　在促进绿色低碳的文明生活方式方面，遵守下列行为规范：（一）节约水、电、气等能源资源，推广绿色新能源运用；（二）倡导绿色出行，优先选择步行、骑行、乘坐公共交通工具等出行方式；（三）倡导文明就餐，适量点餐，推行分餐制，使用公筷公勺，践行“光盘行动”；（四）倡导优先使用可循环利用的产品，拒绝过度包装，减少使用一次性消费品；（五）做好生活垃圾的源头减量、分类投放、资源化利用；（六）其他促进绿色低碳文明生活方式的行为规范。
按项核对办理规定
-/
def check_c7e8ba34d264_21 : Rule :=
  ⟨"在促进绿色低碳的文明生活方式方面，遵守下列行为规范：", .standard, ["节约水、电、气等能源资源，推广绿色新能源运用", "倡导绿色出行，优先选择步行、骑行、乘坐公共交通工具等出行方式", "倡导文明就餐，适量点餐，推行分餐制，使用公筷公勺，践行“光盘行动”", "倡导优先使用可循环利用的产品，拒绝过度包装，减少使用一次性消费品", "做好生活垃圾的源头减量、分类投放、资源化利用", "其他促进绿色低碳文明生活方式的行为规范"]⟩
theorem rule_c7e8ba34d264_21 (i : Nat) (e : Evidence) :
    review check_c7e8ba34d264_21 i e = positive check_c7e8ba34d264_21.mode ↔
    e.scope check_c7e8ba34d264_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c7e8ba34d264_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c7e8ba34d264_21 i e
example : tests check_c7e8ba34d264_21 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《乐山市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13eb1db2e3eab
原文节选
第二十三条（节选）　在移风易俗方面，遵守下列行为规范：（一）崇尚科学，反对封建迷信；（二）不得利用宗教、家族势力或者其他形式干涉婚姻自由，不得允许、迫使未成年人结婚或者为未成年人订立婚约；（三）文明节俭操办婚丧嫁娶等事宜，反对并抵制高价彩礼、人情攀比、厚葬薄养、铺张浪费等陈规陋习；（四）不在城镇街道、公共场所停放遗体、搭设灵棚（堂）、摆设花圈，不在禁止区域焚烧、抛洒祭奠物品；（五）其他移风易俗的行为规范。
按项核对办理规定
-/
def check_c7e8ba34d264_23 : Rule :=
  ⟨"在移风易俗方面，遵守下列行为规范：", .standard, ["崇尚科学，反对封建迷信", "不得利用宗教、家族势力或者其他形式干涉婚姻自由，不得允许、迫使未成年人结婚或者为未成年人订立婚约", "文明节俭操办婚丧嫁娶等事宜，反对并抵制高价彩礼、人情攀比、厚葬薄养、铺张浪费等陈规陋习", "不在城镇街道、公共场所停放遗体、搭设灵棚（堂）、摆设花圈，不在禁止区域焚烧、抛洒祭奠物品", "其他移风易俗的行为规范"]⟩
theorem rule_c7e8ba34d264_23 (i : Nat) (e : Evidence) :
    review check_c7e8ba34d264_23 i e = positive check_c7e8ba34d264_23.mode ↔
    e.scope check_c7e8ba34d264_23.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_c7e8ba34d264_23 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_c7e8ba34d264_23 i e
example : tests check_c7e8ba34d264_23 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《乐山市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf0197c007dbaf0212
原文节选
第十九条（节选）　海绵城市设施运行维护责任人按照下列规定确定：（一）城市主次干道、绿地、广场、河湖水系等基础设施项目的海绵城市设施，由相应管理单位或者其委托的单位负责；（二）公共建筑、商业楼宇、住宅小区、工业厂区的海绵城市设施，由所有权人或者其委托的单位负责；（三）通过特许经营、政府购买服务等模式建设的海绵城市设施，由合同约定的运行维护主体负责；（四）运行维护责任人不明确的，按照“谁使用、谁维护”的原则确定；（五）海绵城市设施未完成移交的，由建设单位负责。
按项核对办理规定
-/
def check_0388459e1c40_19 : Rule :=
  ⟨"海绵城市设施运行维护责任人按照下列规定确定：", .standard, ["城市主次干道、绿地、广场、河湖水系等基础设施项目的海绵城市设施，由相应管理单位或者其委托的单位负责", "公共建筑、商业楼宇、住宅小区、工业厂区的海绵城市设施，由所有权人或者其委托的单位负责", "通过特许经营、政府购买服务等模式建设的海绵城市设施，由合同约定的运行维护主体负责", "运行维护责任人不明确的，按照“谁使用、谁维护”的原则确定", "海绵城市设施未完成移交的，由建设单位负责"]⟩
theorem rule_0388459e1c40_19 (i : Nat) (e : Evidence) :
    review check_0388459e1c40_19 i e = positive check_0388459e1c40_19.mode ↔
    e.scope check_0388459e1c40_19.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_0388459e1c40_19 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_0388459e1c40_19 i e
example : tests check_0388459e1c40_19 =
    [.badIndex, .badIndex, .standardMatch, .standardMatch, .notMatched, .notMatched, .standardMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

/- 《峨眉山世界文化和自然遗产保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a13ea1fe383d8c
原文节选
第二十一条（节选）　在峨眉山保护范围内进行下列活动，应当经峨眉山保护管理机构审核同意后，依法办理相关审批手续：（一）举办体育赛事、大型游乐、演艺娱乐等活动；（二）从事影视拍摄等活动；（三）野外教学、科考等活动；（四）商用、私用直升机起降等活动；（五）其他影响景观景物和生态环境的活动。
按项核对办理要求
-/
def check_6ddf28d3f5e0_21 : Rule :=
  ⟨"在峨眉山保护范围内进行下列活动，应当经峨眉山保护管理机构审核同意后，依法办理相关审批手续：", .duty, ["举办体育赛事、大型游乐、演艺娱乐等活动", "从事影视拍摄等活动", "野外教学、科考等活动", "商用、私用直升机起降等活动", "其他影响景观景物和生态环境的活动"]⟩
theorem rule_6ddf28d3f5e0_21 (i : Nat) (e : Evidence) :
    review check_6ddf28d3f5e0_21 i e = positive check_6ddf28d3f5e0_21.mode ↔
    e.scope check_6ddf28d3f5e0_21.heading = .yes ∧ e.linked = .yes ∧
    ∃ s, itemAt check_6ddf28d3f5e0_21 i = some s ∧ e.applies i s = .yes ∧ e.established i s = .yes :=
  positive_iff check_6ddf28d3f5e0_21 i e
example : tests check_6ddf28d3f5e0_21 =
    [.badIndex, .badIndex, .dutyMatch, .dutyMatch, .notMatched, .notMatched, .dutyMatch, .outside,
     .pending, .unrelated, .pending, .inapplicable, .pending, .pending] := by rfl

end LocalLaw.Supplement
