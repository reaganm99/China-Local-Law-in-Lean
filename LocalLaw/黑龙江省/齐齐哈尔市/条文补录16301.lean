import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《齐齐哈尔市城市供水用水管理条例》
https://flk.npc.gov.cn/detail?id=ff8080817703add20177182e00b81b45
原文节选
第二十条（节选）　任何单位和个人不得有下列行为：（一）掩埋、穿凿、损毁、盗窃城市供水设施及其电缆等附属配套设施；（二）在城市供水管网垂直地面上种植深根树木、埋设线杆、安装各类基桩；
按引导语核对前两项禁止事项
-/
def check_1245f874bc44_20 : Rule :=
  ⟨"任何单位和个人不得有下列行为", .ban, "掩埋、穿凿、损毁、盗窃城市供水设施及其电缆等附属配套设施", "在城市供水管网垂直地面上种植深根树木、埋设线杆、安装各类基桩"⟩
theorem rule_1245f874bc44_20 (e : Evidence) (i : Position) :
    review check_1245f874bc44_20 e i = .prohibited ↔
    e.applies check_1245f874bc44_20 i (words check_1245f874bc44_20 i) = .yes ∧
    e.fact check_1245f874bc44_20 i (words check_1245f874bc44_20 i) = .yes :=
  positive_iff check_1245f874bc44_20 e i
example : tests check_1245f874bc44_20 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《齐齐哈尔市城市道路管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128123bef52ca
原文节选
第四十条（节选）　建设行政主管部门以及市政设施管理部门的管理人员在行使职权过程中，有下列行为之一的，由其所在单位批评教育，责令改正；造成损失的，负责赔偿；情节严重的，按照管理权限给予行政处分；构成犯罪的，依法追究刑事责任：（一）在城市道路管理工作中违反国家和省、市城市道路管理法律、法规的；（二）未定期对城市道路进行养护、维修或者未按期修复竣工的；
按引导语核对前两项的归属
-/
def check_a8236ae3b22d_40 : Rule :=
  ⟨"建设行政主管部门以及市政设施管理部门的管理人员在行使职权过程中，有下列行为之一的，由其所在单位批评教育，责令改正；造成损失的，负责赔偿；情节严重的，按照管理权限给予行政处分；构成犯罪的，依法追究刑事责任", .member, "在城市道路管理工作中违反国家和省、市城市道路管理法律、法规的", "未定期对城市道路进行养护、维修或者未按期修复竣工的"⟩
theorem rule_a8236ae3b22d_40 (e : Evidence) (i : Position) :
    review check_a8236ae3b22d_40 e i = .listed ↔
    e.applies check_a8236ae3b22d_40 i (words check_a8236ae3b22d_40 i) = .yes ∧
    e.fact check_a8236ae3b22d_40 i (words check_a8236ae3b22d_40 i) = .yes :=
  positive_iff check_a8236ae3b22d_40 e i
example : tests check_a8236ae3b22d_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《齐齐哈尔市城镇排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab01979a78a5b36480
原文节选
第十六条（节选）　禁止从事下列危及城镇排水与污水处理设施安全的行为：（一）损毁、盗窃城镇排水与污水处理设施；（二）穿凿、堵塞城镇排水与污水处理设施；
按引导语核对前两项禁止事项
-/
def check_e7ff7a4e0033_16 : Rule :=
  ⟨"禁止从事下列危及城镇排水与污水处理设施安全的行为", .ban, "损毁、盗窃城镇排水与污水处理设施", "穿凿、堵塞城镇排水与污水处理设施"⟩
theorem rule_e7ff7a4e0033_16 (e : Evidence) (i : Position) :
    review check_e7ff7a4e0033_16 e i = .prohibited ↔
    e.applies check_e7ff7a4e0033_16 i (words check_e7ff7a4e0033_16 i) = .yes ∧
    e.fact check_e7ff7a4e0033_16 i (words check_e7ff7a4e0033_16 i) = .yes :=
  positive_iff check_e7ff7a4e0033_16 e i
example : tests check_e7ff7a4e0033_16 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《齐齐哈尔市城镇燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008c43017e33524932027a
原文节选
第十七条（节选）　燃气用户应当遵守安全用气规则，不得有下列行为：（一）超期使用国家明令淘汰的无熄火保护装置灶具、浴用直排式燃气热水器等燃气燃烧器具。（二）使用不具有燃气经营资质企业或个人提供的燃气或气瓶。
按引导语核对前两项的归属
-/
def check_4cbf957d3e1e_17 : Rule :=
  ⟨"燃气用户应当遵守安全用气规则，不得有下列行为", .member, "超期使用国家明令淘汰的无熄火保护装置灶具、浴用直排式燃气热水器等燃气燃烧器具", "使用不具有燃气经营资质企业或个人提供的燃气或气瓶"⟩
theorem rule_4cbf957d3e1e_17 (e : Evidence) (i : Position) :
    review check_4cbf957d3e1e_17 e i = .listed ↔
    e.applies check_4cbf957d3e1e_17 i (words check_4cbf957d3e1e_17 i) = .yes ∧
    e.fact check_4cbf957d3e1e_17 i (words check_4cbf957d3e1e_17 i) = .yes :=
  positive_iff check_4cbf957d3e1e_17 e i
example : tests check_4cbf957d3e1e_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《齐齐哈尔市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d9f60183d3f7adea37c9
原文节选
第三十二条（节选）　生活垃圾按照下列规定分类处理：（一）可回收物应在回收后进行资源化利用。（二）有害垃圾属于危险废物的，应委托有相应危险废物经营资质的单位进行处理。
按引导语核对前两项的归属
-/
def check_6677b34f8a8a_32 : Rule :=
  ⟨"生活垃圾按照下列规定分类处理", .member, "可回收物应在回收后进行资源化利用", "有害垃圾属于危险废物的，应委托有相应危险废物经营资质的单位进行处理"⟩
theorem rule_6677b34f8a8a_32 (e : Evidence) (i : Position) :
    review check_6677b34f8a8a_32 e i = .listed ↔
    e.applies check_6677b34f8a8a_32 i (words check_6677b34f8a8a_32 i) = .yes ∧
    e.fact check_6677b34f8a8a_32 i (words check_6677b34f8a8a_32 i) = .yes :=
  positive_iff check_6677b34f8a8a_32 e i
example : tests check_6677b34f8a8a_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文节选
第七条（节选）　倡导下列文明行为：（一）热爱家乡，宣传家乡，做文明鹤城人；（二）弘扬传统美德，注重家庭家教家风，孝老爱亲，邻里和睦；
按引导语核对前两项的归属
-/
def check_5234542de907_7 : Rule :=
  ⟨"倡导下列文明行为", .member, "热爱家乡，宣传家乡，做文明鹤城人", "弘扬传统美德，注重家庭家教家风，孝老爱亲，邻里和睦"⟩
theorem rule_5234542de907_7 (e : Evidence) (i : Position) :
    review check_5234542de907_7 e i = .listed ↔
    e.applies check_5234542de907_7 i (words check_5234542de907_7 i) = .yes ∧
    e.fact check_5234542de907_7 i (words check_5234542de907_7 i) = .yes :=
  positive_iff check_5234542de907_7 e i
example : tests check_5234542de907_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文节选
第八条（节选）　在维护公共秩序方面，遵守下列规定：（一）在公共场所着装、言行得体，使用电子设备避免干扰他人；（二）不在室内公共场所以及幼儿园、中小学校、妇幼保健机构等以未成年人、孕妇为主要服务对象的场所室外区域吸烟，不在公共交通工具内吸烟；
按引导语核对前两项的归属
-/
def check_5234542de907_8 : Rule :=
  ⟨"在维护公共秩序方面，遵守下列规定", .member, "在公共场所着装、言行得体，使用电子设备避免干扰他人", "不在室内公共场所以及幼儿园、中小学校、妇幼保健机构等以未成年人、孕妇为主要服务对象的场所室外区域吸烟，不在公共交通工具内吸烟"⟩
theorem rule_5234542de907_8 (e : Evidence) (i : Position) :
    review check_5234542de907_8 e i = .listed ↔
    e.applies check_5234542de907_8 i (words check_5234542de907_8 i) = .yes ∧
    e.fact check_5234542de907_8 i (words check_5234542de907_8 i) = .yes :=
  positive_iff check_5234542de907_8 e i
example : tests check_5234542de907_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《齐齐哈尔市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f60699dc8227a
原文节选
第九条（节选）　在维护交通秩序方面，遵守下列规定：（一）军车、警车、消防车、救护车、工程救援抢险车等执行紧急任务，其他车辆和行人应当主动让行；（二）不违规占用、使用公交专用道；
按引导语核对前两项的归属
-/
def check_5234542de907_9 : Rule :=
  ⟨"在维护交通秩序方面，遵守下列规定", .member, "军车、警车、消防车、救护车、工程救援抢险车等执行紧急任务，其他车辆和行人应当主动让行", "不违规占用、使用公交专用道"⟩
theorem rule_5234542de907_9 (e : Evidence) (i : Position) :
    review check_5234542de907_9 e i = .listed ↔
    e.applies check_5234542de907_9 i (words check_5234542de907_9 i) = .yes ∧
    e.fact check_5234542de907_9 i (words check_5234542de907_9 i) = .yes :=
  positive_iff check_5234542de907_9 e i
example : tests check_5234542de907_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《齐齐哈尔市残疾人保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201736f28c73502c9
原文节选
第三十四条（节选）　持有本市户籍的成年残疾人，无法单独立户且本人财产情况符合相关标准，具备下列条件的，按照单人户纳入低保范围：（一）持有本市城市户籍，残疾程度为一级、二级视力残疾或肢体残疾以及残疾程度为一级、二级、三级智力残疾、精神残疾或多重残疾，月收入低于本市城市低保标准的，纳入城市低保范围。（二）持有本市农村户籍，残疾程度为重度残疾，无业，生活贫困，靠家庭供养的，纳入农村低保范围。
按引导语核对前两项的归属
-/
def check_c2108b97db0c_34 : Rule :=
  ⟨"持有本市户籍的成年残疾人，无法单独立户且本人财产情况符合相关标准，具备下列条件的，按照单人户纳入低保范围", .member, "持有本市城市户籍，残疾程度为一级、二级视力残疾或肢体残疾以及残疾程度为一级、二级、三级智力残疾、精神残疾或多重残疾，月收入低于本市城市低保标准的，纳入城市低保范围", "持有本市农村户籍，残疾程度为重度残疾，无业，生活贫困，靠家庭供养的，纳入农村低保范围"⟩
theorem rule_c2108b97db0c_34 (e : Evidence) (i : Position) :
    review check_c2108b97db0c_34 e i = .listed ↔
    e.applies check_c2108b97db0c_34 i (words check_c2108b97db0c_34 i) = .yes ∧
    e.fact check_c2108b97db0c_34 i (words check_c2108b97db0c_34 i) = .yes :=
  positive_iff check_c2108b97db0c_34 e i
example : tests check_c2108b97db0c_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
