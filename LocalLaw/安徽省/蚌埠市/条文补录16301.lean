import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《蚌埠市住宅物业管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b86bf01975223de4d316e
原文节选
第四十一条（节选）　公共收益由业主共同决定，可以用于下列物业管理支出：（一）补充专项维修资金；（二）共用部位、共用设施设备的维修养护费用，但物业服务合同另有约定的除外；
按引导语核对前两项的归属
-/
def check_95f0f617c283_41 : Rule :=
  ⟨"公共收益由业主共同决定，可以用于下列物业管理支出", .member, "补充专项维修资金", "共用部位、共用设施设备的维修养护费用，但物业服务合同另有约定的除外"⟩
theorem rule_95f0f617c283_41 (e : Evidence) (i : Position) :
    review check_95f0f617c283_41 e i = .listed ↔
    e.applies check_95f0f617c283_41 i (words check_95f0f617c283_41 i) = .yes ∧
    e.fact check_95f0f617c283_41 i (words check_95f0f617c283_41 i) = .yes :=
  positive_iff check_95f0f617c283_41 e i
example : tests check_95f0f617c283_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文节选
第二十条（节选）　有下列行为之一的，由公共资源交易综合监督管理部门或者其他有关部门责令限期改正，依法予以处罚；构成犯罪的，依法追究刑事责任：（一）公共资源交易项目实施主体违反本条例第八条第二款第一项、第四项、第六项规定的；（二）公共资源交易项目代理机构违反本条例第九条第三项、第四项规定的；
按引导语核对前两项的归属
-/
def check_394f4cc1c28f_20 : Rule :=
  ⟨"有下列行为之一的，由公共资源交易综合监督管理部门或者其他有关部门责令限期改正，依法予以处罚；构成犯罪的，依法追究刑事责任", .member, "公共资源交易项目实施主体违反本条例第八条第二款第一项、第四项、第六项规定的", "公共资源交易项目代理机构违反本条例第九条第三项、第四项规定的"⟩
theorem rule_394f4cc1c28f_20 (e : Evidence) (i : Position) :
    review check_394f4cc1c28f_20 e i = .listed ↔
    e.applies check_394f4cc1c28f_20 i (words check_394f4cc1c28f_20 i) = .yes ∧
    e.fact check_394f4cc1c28f_20 i (words check_394f4cc1c28f_20 i) = .yes :=
  positive_iff check_394f4cc1c28f_20 e i
example : tests check_394f4cc1c28f_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《蚌埠市公共资源交易监督管理条例》
https://flk.npc.gov.cn/detail?id=ff80818185c455590185c792225110e3
原文节选
第二十一条（节选）　公共资源交易综合监督管理部门、交易平台运行服务机构、有关行业主管部门及其工作人员，有下列行为之一的，由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法行使审批、备案、监管、处罚等行政监督管理职能；（二）非法干预公共资源交易；
按引导语核对前两项的归属
-/
def check_394f4cc1c28f_21 : Rule :=
  ⟨"公共资源交易综合监督管理部门、交易平台运行服务机构、有关行业主管部门及其工作人员，有下列行为之一的，由有关机关对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "违法行使审批、备案、监管、处罚等行政监督管理职能", "非法干预公共资源交易"⟩
theorem rule_394f4cc1c28f_21 (e : Evidence) (i : Position) :
    review check_394f4cc1c28f_21 e i = .listed ↔
    e.applies check_394f4cc1c28f_21 i (words check_394f4cc1c28f_21 i) = .yes ∧
    e.fact check_394f4cc1c28f_21 i (words check_394f4cc1c28f_21 i) = .yes :=
  positive_iff check_394f4cc1c28f_21 e i
example : tests check_394f4cc1c28f_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《蚌埠市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0853d46172d80
原文节选
第九条（节选）　倡导和鼓励公民下列行为：（一）文明用餐，适量点餐，自觉使用公筷公勺；（二）合理使用免费提供的公共产品和服务，减少使用不可降解塑料袋、塑料餐具等一次性制品；
按引导语核对前两项的归属
-/
def check_21fdee3ac3dc_9 : Rule :=
  ⟨"倡导和鼓励公民下列行为", .member, "文明用餐，适量点餐，自觉使用公筷公勺", "合理使用免费提供的公共产品和服务，减少使用不可降解塑料袋、塑料餐具等一次性制品"⟩
theorem rule_21fdee3ac3dc_9 (e : Evidence) (i : Position) :
    review check_21fdee3ac3dc_9 e i = .listed ↔
    e.applies check_21fdee3ac3dc_9 i (words check_21fdee3ac3dc_9 i) = .yes ∧
    e.fact check_21fdee3ac3dc_9 i (words check_21fdee3ac3dc_9 i) = .yes :=
  positive_iff check_21fdee3ac3dc_9 e i
example : tests check_21fdee3ac3dc_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《蚌埠市电动自行车管理规定》
https://flk.npc.gov.cn/detail?id=ff8081818b6b8423018b8481307152d7
原文节选
第十一条（节选）　使用电动自行车从事快递、外卖、闪送等经营活动的企业应当落实安全生产主体责任，加强对电动自行车及其驾驶人的管理，并执行下列规定：（一）将电动自行车安全纳入内部安全生产管理；（二）建立健全电动自行车及其驾驶人管理台账，对驾驶人开展通行安全和车辆停放、充电安全教育；
按引导语核对前两项义务
-/
def check_e43c8de0c809_11 : Rule :=
  ⟨"使用电动自行车从事快递、外卖、闪送等经营活动的企业应当落实安全生产主体责任，加强对电动自行车及其驾驶人的管理，并执行下列规定", .must, "将电动自行车安全纳入内部安全生产管理", "建立健全电动自行车及其驾驶人管理台账，对驾驶人开展通行安全和车辆停放、充电安全教育"⟩
theorem rule_e43c8de0c809_11 (e : Evidence) (i : Position) :
    review check_e43c8de0c809_11 e i = .fulfilled ↔
    e.applies check_e43c8de0c809_11 i (words check_e43c8de0c809_11 i) = .yes ∧
    e.fact check_e43c8de0c809_11 i (words check_e43c8de0c809_11 i) = .yes :=
  positive_iff check_e43c8de0c809_11 e i
example : tests check_e43c8de0c809_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《蚌埠市龙子湖景区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0853cafb23a2d
原文节选
第二十一条（节选）　任何单位和个人不得有下列污染景区大气的行为：（一）排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟；（二）在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目；
按引导语核对前两项禁止事项
-/
def check_71a5902281b4_21 : Rule :=
  ⟨"任何单位和个人不得有下列污染景区大气的行为", .ban, "排放油烟的餐饮服务业经营者未安装油烟净化设施、不正常使用油烟净化设施或者未采取其他油烟净化措施，超过排放标准排放油烟", "在居民住宅楼、未配套设立专用烟道的商住综合楼、商住综合楼内与居住层相邻的商业楼层内新建、改建、扩建产生油烟、异味、废气的餐饮服务项目"⟩
theorem rule_71a5902281b4_21 (e : Evidence) (i : Position) :
    review check_71a5902281b4_21 e i = .prohibited ↔
    e.applies check_71a5902281b4_21 i (words check_71a5902281b4_21 i) = .yes ∧
    e.fact check_71a5902281b4_21 i (words check_71a5902281b4_21 i) = .yes :=
  positive_iff check_71a5902281b4_21 e i
example : tests check_71a5902281b4_21 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
