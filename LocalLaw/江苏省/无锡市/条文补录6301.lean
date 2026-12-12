import LocalLaw.StatedProcedure

/- 依据的名称、版本、适用对象和例外均须另核。只判断节选事项的明示办理要求。
选项未采用时不据此认定欠缺。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.StatedProcedure

/- 《无锡市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967ba584e74a60
原文节选
第二十八条（节选）　对于信用记录良好的企业，可以按照规定降低涉企保证金比例或者分期收缴。
可选办理依据核对
-/
def check_fdb5285a6d90_28 : Rule :=
  ⟨"对于信用记录良好的企业，可以", true, "按照规定", "降低涉企保证金比例或者分期收缴", .rules, false⟩
theorem rule_fdb5285a6d90_28 (e : Evidence) :
    review check_fdb5285a6d90_28 e = .met ↔ observed check_fdb5285a6d90_28 e :=
  met_iff check_fdb5285a6d90_28 e
example : tests check_fdb5285a6d90_28 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市出租汽车管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c40db504f2
原文节选
第二十七条（节选）　租赁服务车辆必须按照规定定期维护、检测，
明示办理依据核对
-/
def check_75b813b18933_27 : Rule :=
  ⟨"租赁服务车辆必须", false, "按照规定", "定期维护、检测", .rules, false⟩
theorem rule_75b813b18933_27 (e : Evidence) :
    review check_75b813b18933_27 e = .met ↔ observed check_75b813b18933_27 e :=
  met_iff check_75b813b18933_27 e
example : tests check_75b813b18933_27 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市宜兴紫砂保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805727930ea3
原文节选
第十三条（节选）　支持宜兴紫砂陶制作技艺非物质文化遗产代表性传承人通过带徒授艺等方式，开展宜兴紫砂文化保护传承相关活动，对艺术创作以及设立工作室等提供优惠便利，并可以按照规定给予相应奖补。
可选办理依据核对
-/
def check_922c826c40d6_13 : Rule :=
  ⟨"支持宜兴紫砂陶制作技艺非物质文化遗产代表性传承人通过带徒授艺等方式，开展宜兴紫砂文化保护传承相关活动，对艺术创作以及设立工作室等提供优惠便利，并可以", true, "按照规定", "给予相应奖补", .rules, false⟩
theorem rule_922c826c40d6_13 (e : Evidence) :
    review check_922c826c40d6_13 e = .met ↔ observed check_922c826c40d6_13 e :=
  met_iff check_922c826c40d6_13 e
example : tests check_922c826c40d6_13 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .unused, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0805fab9270b9
原文节选
第三十六条（节选）　经依法批准临时占用城市道路或者其他公共场地举办各类公益、商业活动的，举办单位或者个人应当按照规定设置生活垃圾收集容器、临时公共厕所等环境卫生设施，
明示办理依据核对
-/
def check_c19bf90261c5_36 : Rule :=
  ⟨"经依法批准临时占用城市道路或者其他公共场地举办各类公益、商业活动的，举办单位或者个人应当", false, "按照规定", "设置生活垃圾收集容器、临时公共厕所等环境卫生设施", .rules, false⟩
theorem rule_c19bf90261c5_36 (e : Evidence) :
    review check_c19bf90261c5_36 e = .met ↔ observed check_c19bf90261c5_36 e :=
  met_iff check_c19bf90261c5_36 e
example : tests check_c19bf90261c5_36 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市房屋安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017cc5f38035384b
原文节选
第十八条（节选）　物业服务人或者村（居）民委员会应当按照规定实施房屋装修登记制度，
明示办理依据核对
-/
def check_f073d67d341c_18 : Rule :=
  ⟨"物业服务人或者村（居）民委员会应当", false, "按照规定", "实施房屋装修登记制度", .rules, false⟩
theorem rule_f073d67d341c_18 (e : Evidence) :
    review check_f073d67d341c_18 e = .met ↔ observed check_f073d67d341c_18 e :=
  met_iff check_f073d67d341c_18 e
example : tests check_f073d67d341c_18 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市水环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a0805e65c40ec0
原文节选
第二十三条（节选）　工程泥浆水、井点降水、工地清洗水应当按照规定处理，
明示办理依据核对
-/
def check_163d6b0a7b41_23 : Rule :=
  ⟨"工程泥浆水、井点降水、工地清洗水应当", false, "按照规定", "处理", .rules, false⟩
theorem rule_163d6b0a7b41_23 (e : Evidence) :
    review check_163d6b0a7b41_23 e = .met ↔ observed check_163d6b0a7b41_23 e :=
  met_iff check_163d6b0a7b41_23 e
example : tests check_163d6b0a7b41_23 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

/- 《无锡市海绵城市建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ca3e8783938f7
原文节选
第二十条（节选）　在海绵城市建设施工许可环节，行政审批、住房城乡建设、水利、交通运输等部门应当按照各自职责将相关强制性标准作为审查内容。
明示办理依据核对
-/
def check_7af869af640b_20 : Rule :=
  ⟨"在海绵城市建设施工许可环节，行政审批、住房城乡建设、水利、交通运输等部门应当", false, "按照各自职责", "将相关强制性标准作为审查内容", .division, false⟩
theorem rule_7af869af640b_20 (e : Evidence) :
    review check_7af869af640b_20 e = .met ↔ observed check_7af869af640b_20 e :=
  met_iff check_7af869af640b_20 e
example : tests check_7af869af640b_20 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .pending, .met, .pending, .pending, .pending] := by rfl

/- 《无锡市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a080601d340ed1
原文节选
第五十条（节选）　户外广告牌、电子广告屏、公交候车亭、公共汽车和轨道交通车辆以及建设工地围挡，应当按照规定刊播、展示生活垃圾分类与减量公益广告。
明示办理依据核对
-/
def check_9e42d22ba14c_50 : Rule :=
  ⟨"户外广告牌、电子广告屏、公交候车亭、公共汽车和轨道交通车辆以及建设工地围挡，应当", false, "按照规定", "刊播、展示生活垃圾分类与减量公益广告", .rules, false⟩
theorem rule_9e42d22ba14c_50 (e : Evidence) :
    review check_9e42d22ba14c_50 e = .met ↔ observed check_9e42d22ba14c_50 e :=
  met_iff check_9e42d22ba14c_50 e
example : tests check_9e42d22ba14c_50 =
    [.met, .deviation, .pending, .met, .met, .deviation, .outside, .pending,
     .missing, .pending, .pending, .pending,
     .met, .pending, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
