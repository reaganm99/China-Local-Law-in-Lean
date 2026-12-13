import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《包头市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d5cf4c14ce
原文节选
第四条（节选）　其基本原则是：（一）理论联系实际，按需施教，讲求实效；（二）为经济建设、社会进步服务；
按共同前提逐项核对前两项归属
-/
def check_5b2e5c24f544_4 : Rule :=
  ⟨"其基本原则是", .member, "理论联系实际，按需施教，讲求实效", "为经济建设、社会进步服务"⟩
theorem rule_5b2e5c24f544_4 (e : Evidence) (i : Position) :
    review check_5b2e5c24f544_4 e i = .listed ↔
    e.applies check_5b2e5c24f544_4 i (words check_5b2e5c24f544_4 i) = .yes ∧
    e.fact check_5b2e5c24f544_4 i (words check_5b2e5c24f544_4 i) = .yes :=
  positive_iff check_5b2e5c24f544_4 e i
example : tests check_5b2e5c24f544_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《包头市五当召保护管理条例》
https://flk.npc.gov.cn/detail?id=ff808181907350630190917c8696762b
原文节选
第六条（节选）　五当召是全国重点文物保护单位，依法有其保护范围和建设控制地带：（一）保护范围：东至东沙林庆东山顶，西至查干召西山顶，南至林肯布郎格大桥，北至敖包山顶向北延伸五百米；（二）建设控制地带：以保护范围为基础向四周延伸三公里，即西南至东经100°15′24″，北纬40°44′7.3″，西北至东经110°15′24″，北纬40°51′23.5″，东北至东经110°21′41.8″，北纬40°51′23.5″，东南至东经110°21′41.8″，北纬40°44′7.3″。
按共同前提逐项核对前两项归属
-/
def check_4028106d266e_6 : Rule :=
  ⟨"五当召是全国重点文物保护单位，依法有其保护范围和建设控制地带", .member, "保护范围：东至东沙林庆东山顶，西至查干召西山顶，南至林肯布郎格大桥，北至敖包山顶向北延伸五百米", "建设控制地带：以保护范围为基础向四周延伸三公里，即西南至东经100°15′24″，北纬40°44′7.3″，西北至东经110°15′24″，北纬40°51′23.5″，东北至东经110°21′41.8″，北纬40°51′23.5″，东南至东经110°21′41.8″，北纬40°44′7.3″"⟩
theorem rule_4028106d266e_6 (e : Evidence) (i : Position) :
    review check_4028106d266e_6 e i = .listed ↔
    e.applies check_4028106d266e_6 i (words check_4028106d266e_6 i) = .yes ∧
    e.fact check_4028106d266e_6 i (words check_4028106d266e_6 i) = .yes :=
  positive_iff check_4028106d266e_6 e i
example : tests check_4028106d266e_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《包头市南海子湿地自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a056dcf3c176fc
原文节选
第十条（节选）　除下列活动外，核心保护区内禁止人为活动：（一）为保护湿地保护区开展的调查监测、生态修复、管护巡护等活动，科研观测、基础测绘、文物和其他文化遗产保护、防灾减灾、应急救援活动，以及国家机关依法履行执法职责确需开展的活动；（二）原有居民必要的生产生活活动，以及确需保留、无法避让的已有重要基础设施的运行、维护、改造；
按共同前提逐项核对前两项归属
-/
def check_f60b14a063bb_10 : Rule :=
  ⟨"除下列活动外，核心保护区内禁止人为活动", .member, "为保护湿地保护区开展的调查监测、生态修复、管护巡护等活动，科研观测、基础测绘、文物和其他文化遗产保护、防灾减灾、应急救援活动，以及国家机关依法履行执法职责确需开展的活动", "原有居民必要的生产生活活动，以及确需保留、无法避让的已有重要基础设施的运行、维护、改造"⟩
theorem rule_f60b14a063bb_10 (e : Evidence) (i : Position) :
    review check_f60b14a063bb_10 e i = .listed ↔
    e.applies check_f60b14a063bb_10 i (words check_f60b14a063bb_10 i) = .yes ∧
    e.fact check_f60b14a063bb_10 i (words check_f60b14a063bb_10 i) = .yes :=
  positive_iff check_f60b14a063bb_10 e i
example : tests check_f60b14a063bb_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《包头市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019ed9766b4d4e4d
原文节选
第四十二条（节选）　鼓励在城市更新活动中以加强保障民生和激励公益贡献为导向核定容积率，在依法依规制定相关规则时，可以重点考虑以下情形：（一）为保障居民基本生活需求、补齐城市短板而实施的市政基础设施、公共服务设施、公共安全设施项目以及不增加户数的老旧住宅成套化改造等城市更新项目，在对周边不产生负面影响的前提下，其新增建筑规模可以不受规划容积率指标的制约；（二）在规划条件之外，对多保留不可移动文物和历史建筑、多无偿移交政府的公共服务设施等公益性贡献，其建筑面积可以按照贡献的相应建筑面积在原地或者异地补足；
按共同前提逐项核对前两项归属
-/
def check_ece0151f5db6_42 : Rule :=
  ⟨"鼓励在城市更新活动中以加强保障民生和激励公益贡献为导向核定容积率，在依法依规制定相关规则时，可以重点考虑以下情形", .member, "为保障居民基本生活需求、补齐城市短板而实施的市政基础设施、公共服务设施、公共安全设施项目以及不增加户数的老旧住宅成套化改造等城市更新项目，在对周边不产生负面影响的前提下，其新增建筑规模可以不受规划容积率指标的制约", "在规划条件之外，对多保留不可移动文物和历史建筑、多无偿移交政府的公共服务设施等公益性贡献，其建筑面积可以按照贡献的相应建筑面积在原地或者异地补足"⟩
theorem rule_ece0151f5db6_42 (e : Evidence) (i : Position) :
    review check_ece0151f5db6_42 e i = .listed ↔
    e.applies check_ece0151f5db6_42 i (words check_ece0151f5db6_42 i) = .yes ∧
    e.fact check_ece0151f5db6_42 i (words check_ece0151f5db6_42 i) = .yes :=
  positive_iff check_ece0151f5db6_42 e i
example : tests check_ece0151f5db6_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
