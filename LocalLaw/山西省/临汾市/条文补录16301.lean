import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《临汾市农村自建房屋质量管理办法》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880177fc75dcc61763
原文节选
第二十七条（节选）　违反本办法规定，在农村自建房屋监督管理工作中依法履行公职的人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）对符合条件的建房人的宅基地审批、规划许可、开工登记、竣工资料建档拒不受理或者未按规定办理的；（二）未按规定履行监督管理或者巡查检查职责，对违规建房行为不予制止，造成质量安全事故、财产损失的；
按引导语核对前两项的归属
-/
def check_78ea5423b7fe_27 : Rule :=
  ⟨"违反本办法规定，在农村自建房屋监督管理工作中依法履行公职的人员有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "对符合条件的建房人的宅基地审批、规划许可、开工登记、竣工资料建档拒不受理或者未按规定办理的", "未按规定履行监督管理或者巡查检查职责，对违规建房行为不予制止，造成质量安全事故、财产损失的"⟩
theorem rule_78ea5423b7fe_27 (e : Evidence) (i : Position) :
    review check_78ea5423b7fe_27 e i = .listed ↔
    e.applies check_78ea5423b7fe_27 i (words check_78ea5423b7fe_27 i) = .yes ∧
    e.fact check_78ea5423b7fe_27 i (words check_78ea5423b7fe_27 i) = .yes :=
  positive_iff check_78ea5423b7fe_27 e i
example : tests check_78ea5423b7fe_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临汾市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f61b95cd82c8b
原文节选
第十一条（节选）　市人民代表大会及其常务委员会根据本市具体情况和实际需要，对下列事项可以制定法规：（一）本市行政区域内涉及城乡建设与管理、生态文明建设、历史文化保护、基层治理等四方面需要制定法规的事项；（二）法律对设区的市制定地方性法规的事项另有规定的，从其规定。
按引导语核对前两项的归属
-/
def check_832ca0ef4d41_11 : Rule :=
  ⟨"市人民代表大会及其常务委员会根据本市具体情况和实际需要，对下列事项可以制定法规", .member, "本市行政区域内涉及城乡建设与管理、生态文明建设、历史文化保护、基层治理等四方面需要制定法规的事项", "法律对设区的市制定地方性法规的事项另有规定的，从其规定"⟩
theorem rule_832ca0ef4d41_11 (e : Evidence) (i : Position) :
    review check_832ca0ef4d41_11 e i = .listed ↔
    e.applies check_832ca0ef4d41_11 i (words check_832ca0ef4d41_11 i) = .yes ∧
    e.fact check_832ca0ef4d41_11 i (words check_832ca0ef4d41_11 i) = .yes :=
  positive_iff check_832ca0ef4d41_11 e i
example : tests check_832ca0ef4d41_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临汾市城市建筑垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239c4ac024cf
原文节选
第三十三条（节选）　建筑垃圾消纳场所运营单位、资源化利用特许经营单位当遵守下列规定：（一）按照有关技术规范进行作业，按照设计容量分区、分类填放、堆放；（二）按照规定公示消纳场地平面图、进场路线图；
按引导语核对前两项的归属
-/
def check_c74753939a5b_33 : Rule :=
  ⟨"建筑垃圾消纳场所运营单位、资源化利用特许经营单位当遵守下列规定", .member, "按照有关技术规范进行作业，按照设计容量分区、分类填放、堆放", "按照规定公示消纳场地平面图、进场路线图"⟩
theorem rule_c74753939a5b_33 (e : Evidence) (i : Position) :
    review check_c74753939a5b_33 e i = .listed ↔
    e.applies check_c74753939a5b_33 i (words check_c74753939a5b_33 i) = .yes ∧
    e.fact check_c74753939a5b_33 i (words check_c74753939a5b_33 i) = .yes :=
  positive_iff check_c74753939a5b_33 e i
example : tests check_c74753939a5b_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临汾市城市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019e6ddb2b4238c9
原文节选
第三十五条（节选）　本条例下列用语的含义：（一）可回收物，是指适宜回收利用的城市生活垃圾，包括废弃的玻璃、金属、塑料、纸类、织物、家具、电器电子产品等。（二）厨余垃圾，是指易腐烂、含有机质的城市生活垃圾，包括居民家庭日常生活中产生的家庭厨余垃圾，相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中产生的餐厨垃圾，以及农贸市场、农产品批发市场、菜市场产生的其他厨余垃圾。
按引导语核对前两项的归属
-/
def check_fd6de7a768f1_35 : Rule :=
  ⟨"本条例下列用语的含义", .member, "可回收物，是指适宜回收利用的城市生活垃圾，包括废弃的玻璃、金属、塑料、纸类、织物、家具、电器电子产品等", "厨余垃圾，是指易腐烂、含有机质的城市生活垃圾，包括居民家庭日常生活中产生的家庭厨余垃圾，相关企业和公共机构在食品加工、饮食服务、单位供餐等活动中产生的餐厨垃圾，以及农贸市场、农产品批发市场、菜市场产生的其他厨余垃圾"⟩
theorem rule_fd6de7a768f1_35 (e : Evidence) (i : Position) :
    review check_fd6de7a768f1_35 e i = .listed ↔
    e.applies check_fd6de7a768f1_35 i (words check_fd6de7a768f1_35 i) = .yes ∧
    e.fact check_fd6de7a768f1_35 i (words check_fd6de7a768f1_35 i) = .yes :=
  positive_iff check_fd6de7a768f1_35 e i
example : tests check_fd6de7a768f1_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临汾市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a1239d3975292d
原文节选
第五十七条（节选）　市、县（市、区）人民政府应当根据重污染天气的预警等级，启动应急预案，可以采取下列应急措施：（一）责令有关企业停产、限产或者错峰生产管控；（二）限制部分机动车行驶和非道路移动机械使用；
按引导语核对前两项的归属
-/
def check_d442be7e0010_57 : Rule :=
  ⟨"市、县（市、区）人民政府应当根据重污染天气的预警等级，启动应急预案，可以采取下列应急措施", .member, "责令有关企业停产、限产或者错峰生产管控", "限制部分机动车行驶和非道路移动机械使用"⟩
theorem rule_d442be7e0010_57 (e : Evidence) (i : Position) :
    review check_d442be7e0010_57 e i = .listed ↔
    e.applies check_d442be7e0010_57 i (words check_d442be7e0010_57 i) = .yes ∧
    e.fact check_d442be7e0010_57 i (words check_d442be7e0010_57 i) = .yes :=
  positive_iff check_d442be7e0010_57 e i
example : tests check_d442be7e0010_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临汾市电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817d0ea263017d12223054077f
原文节选
第十二条（节选）　任何单位和个人不得实施下列行为:（一）拼装电动自行车;（二）改装电动自行车的动力装置和限速装置;
按引导语核对前两项禁止事项
-/
def check_b2dfcd624314_12 : Rule :=
  ⟨"任何单位和个人不得实施下列行为", .ban, "拼装电动自行车", "改装电动自行车的动力装置和限速装置"⟩
theorem rule_b2dfcd624314_12 (e : Evidence) (i : Position) :
    review check_b2dfcd624314_12 e i = .prohibited ↔
    e.applies check_b2dfcd624314_12 i (words check_b2dfcd624314_12 i) = .yes ∧
    e.fact check_b2dfcd624314_12 i (words check_b2dfcd624314_12 i) = .yes :=
  positive_iff check_b2dfcd624314_12 e i
example : tests check_b2dfcd624314_12 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《临汾市红色文化资源保护传承条例》
https://flk.npc.gov.cn/detail?id=ff80818186024df301860adbb58631d8
原文节选
第十二条（节选）　列入保护名录的不可移动红色文化资源保护范围内，不得从事下列活动:（一）在旧址、遗址、故居、旧居等红色文化资源上刻划、涂抹；（二）倾倒、焚烧垃圾和其他废弃物；
按引导语核对前两项禁止事项
-/
def check_91d93685b12e_12 : Rule :=
  ⟨"列入保护名录的不可移动红色文化资源保护范围内，不得从事下列活动", .ban, "在旧址、遗址、故居、旧居等红色文化资源上刻划、涂抹", "倾倒、焚烧垃圾和其他废弃物"⟩
theorem rule_91d93685b12e_12 (e : Evidence) (i : Position) :
    review check_91d93685b12e_12 e i = .prohibited ↔
    e.applies check_91d93685b12e_12 i (words check_91d93685b12e_12 i) = .yes ∧
    e.fact check_91d93685b12e_12 i (words check_91d93685b12e_12 i) = .yes :=
  positive_iff check_91d93685b12e_12 e i
example : tests check_91d93685b12e_12 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第十八条（节选）　禁止在饮用水水源准保护区内从事下列活动：（一）向水体排放、倾倒工业废渣、城乡垃圾或者其他废弃物；（二）直接或间接向水体排放不符合国家以及地方规定排放标准的废水；
按引导语核对前两项的归属
-/
def check_95c4083e6d74_18 : Rule :=
  ⟨"禁止在饮用水水源准保护区内从事下列活动", .member, "向水体排放、倾倒工业废渣、城乡垃圾或者其他废弃物", "直接或间接向水体排放不符合国家以及地方规定排放标准的废水"⟩
theorem rule_95c4083e6d74_18 (e : Evidence) (i : Position) :
    review check_95c4083e6d74_18 e i = .listed ↔
    e.applies check_95c4083e6d74_18 i (words check_95c4083e6d74_18 i) = .yes ∧
    e.fact check_95c4083e6d74_18 i (words check_95c4083e6d74_18 i) = .yes :=
  positive_iff check_95c4083e6d74_18 e i
example : tests check_95c4083e6d74_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第十九条（节选）　禁止在饮用水水源二级保护区内从事下列活动：（一）设置排污口；（二）新建、改建、扩建排放污染物的建设项目；
按引导语核对前两项的归属
-/
def check_95c4083e6d74_19 : Rule :=
  ⟨"禁止在饮用水水源二级保护区内从事下列活动", .member, "设置排污口", "新建、改建、扩建排放污染物的建设项目"⟩
theorem rule_95c4083e6d74_19 (e : Evidence) (i : Position) :
    review check_95c4083e6d74_19 e i = .listed ↔
    e.applies check_95c4083e6d74_19 i (words check_95c4083e6d74_19 i) = .yes ∧
    e.fact check_95c4083e6d74_19 i (words check_95c4083e6d74_19 i) = .yes :=
  positive_iff check_95c4083e6d74_19 e i
example : tests check_95c4083e6d74_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《临汾市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a1239f6cde24f5
原文节选
第二十一条（节选）　在饮用水地下水源保护区、准保护区内，除禁止从事本条例第十八条、第十九条、第二十条规定的行为外，还应当遵守下列规定：（一）人工回灌补给地下水，不得恶化地下水质；（二）农田灌溉水的水质，应当符合国家农田灌溉水质标准；
按引导语核对前两项的归属
-/
def check_95c4083e6d74_21 : Rule :=
  ⟨"在饮用水地下水源保护区、准保护区内，除禁止从事本条例第十八条、第十九条、第二十条规定的行为外，还应当遵守下列规定", .member, "人工回灌补给地下水，不得恶化地下水质", "农田灌溉水的水质，应当符合国家农田灌溉水质标准"⟩
theorem rule_95c4083e6d74_21 (e : Evidence) (i : Position) :
    review check_95c4083e6d74_21 e i = .listed ↔
    e.applies check_95c4083e6d74_21 i (words check_95c4083e6d74_21 i) = .yes ∧
    e.fact check_95c4083e6d74_21 i (words check_95c4083e6d74_21 i) = .yes :=
  positive_iff check_95c4083e6d74_21 e i
example : tests check_95c4083e6d74_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
