import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第二十三条（节选）　有下列情形之一的，所在地的街道办事处、乡镇人民政府应当在充分征求业主意见基础上，协调组织建立物业管理委员会：（一）新交付物业服务项目具备召开首次业主大会会议条件，但是未能按照本条例规定成立业主大会或者未能选举产生业主委员会的；（二）老旧小区需要实施物业管理的；
按引导语核对前两项的归属
-/
def check_d5f2004d02a6_23 : Rule :=
  ⟨"有下列情形之一的，所在地的街道办事处、乡镇人民政府应当在充分征求业主意见基础上，协调组织建立物业管理委员会", .member, "新交付物业服务项目具备召开首次业主大会会议条件，但是未能按照本条例规定成立业主大会或者未能选举产生业主委员会的", "老旧小区需要实施物业管理的"⟩
theorem rule_d5f2004d02a6_23 (e : Evidence) (i : Position) :
    review check_d5f2004d02a6_23 e i = .listed ↔
    e.applies check_d5f2004d02a6_23 i (words check_d5f2004d02a6_23 i) = .yes ∧
    e.fact check_d5f2004d02a6_23 i (words check_d5f2004d02a6_23 i) = .yes :=
  positive_iff check_d5f2004d02a6_23 e i
example : tests check_d5f2004d02a6_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《池州市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff80818187c296200187efe61fe474ff
原文节选
第三十七条（节选）　物业服务企业应当在物业管理区域内显著位置长期公开、及时更新下列信息：（一）物业服务项目负责人员的姓名、职务、联系方式等；（二）物业服务内容和标准、收费项目和标准等；
按引导语核对前两项的归属
-/
def check_d5f2004d02a6_37 : Rule :=
  ⟨"物业服务企业应当在物业管理区域内显著位置长期公开、及时更新下列信息", .member, "物业服务项目负责人员的姓名、职务、联系方式等", "物业服务内容和标准、收费项目和标准等"⟩
theorem rule_d5f2004d02a6_37 (e : Evidence) (i : Position) :
    review check_d5f2004d02a6_37 e i = .listed ↔
    e.applies check_d5f2004d02a6_37 i (words check_d5f2004d02a6_37 i) = .yes ∧
    e.fact check_d5f2004d02a6_37 i (words check_d5f2004d02a6_37 i) = .yes :=
  positive_iff check_d5f2004d02a6_37 e i
example : tests check_d5f2004d02a6_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《池州市农村供水条例》
https://flk.npc.gov.cn/detail?id=ff808181927f093101941b28f80e6957
原文节选
第十五条（节选）　专业机构作为供水单位的，应当依法取得取水许可和卫生许可，并遵守下列规定：（一）定期开展水质检测，并向有关部门报告检测结果；（二）对供水取水泵站、水厂、管网及其附属设施等定期进行巡查、维护和保养；
按引导语核对前两项义务
-/
def check_6ff258f3d1be_15 : Rule :=
  ⟨"专业机构作为供水单位的，应当依法取得取水许可和卫生许可，并遵守下列规定", .must, "定期开展水质检测，并向有关部门报告检测结果", "对供水取水泵站、水厂、管网及其附属设施等定期进行巡查、维护和保养"⟩
theorem rule_6ff258f3d1be_15 (e : Evidence) (i : Position) :
    review check_6ff258f3d1be_15 e i = .fulfilled ↔
    e.applies check_6ff258f3d1be_15 i (words check_6ff258f3d1be_15 i) = .yes ∧
    e.fact check_6ff258f3d1be_15 i (words check_6ff258f3d1be_15 i) = .yes :=
  positive_iff check_6ff258f3d1be_15 e i
example : tests check_6ff258f3d1be_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《池州市城市管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a08a4807b04f19
原文节选
第三十七条（节选）　下列场所或者建筑物、构筑物和设施，应当依法划定安全通道或者安全距离、危险区域和安全场所，并按照有关规定设置安全标识：（一）举办大型群众性活动的场所；（二）公共场所和其他人员密集场所；
按引导语核对前两项的归属
-/
def check_9ddf1a8e5ec8_37 : Rule :=
  ⟨"下列场所或者建筑物、构筑物和设施，应当依法划定安全通道或者安全距离、危险区域和安全场所，并按照有关规定设置安全标识", .member, "举办大型群众性活动的场所", "公共场所和其他人员密集场所"⟩
theorem rule_9ddf1a8e5ec8_37 (e : Evidence) (i : Position) :
    review check_9ddf1a8e5ec8_37 e i = .listed ↔
    e.applies check_9ddf1a8e5ec8_37 i (words check_9ddf1a8e5ec8_37 i) = .yes ∧
    e.fact check_9ddf1a8e5ec8_37 i (words check_9ddf1a8e5ec8_37 i) = .yes :=
  positive_iff check_9ddf1a8e5ec8_37 e i
example : tests check_9ddf1a8e5ec8_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《池州市河道采砂管理条例》
https://flk.npc.gov.cn/detail?id=ff808181915044450191b1a7b8a7521b
原文节选
第十二条（节选）　下列区域为禁采区：（一）河道防洪工程、河道和航道整治工程、水库枢纽、水文观测设施、水环境监测设施、航道设施、涵闸以及取水、排水、水电站等工程及其附属设施安全保护范围；（二）河道顶冲段、险工、险段、护堤地；
按引导语核对前两项的归属
-/
def check_5d04df693b27_12 : Rule :=
  ⟨"下列区域为禁采区", .member, "河道防洪工程、河道和航道整治工程、水库枢纽、水文观测设施、水环境监测设施、航道设施、涵闸以及取水、排水、水电站等工程及其附属设施安全保护范围", "河道顶冲段、险工、险段、护堤地"⟩
theorem rule_5d04df693b27_12 (e : Evidence) (i : Position) :
    review check_5d04df693b27_12 e i = .listed ↔
    e.applies check_5d04df693b27_12 i (words check_5d04df693b27_12 i) = .yes ∧
    e.fact check_5d04df693b27_12 i (words check_5d04df693b27_12 i) = .yes :=
  positive_iff check_5d04df693b27_12 e i
example : tests check_5d04df693b27_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
