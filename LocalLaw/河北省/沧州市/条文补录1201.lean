import LocalLaw.Procedure

/- 定义依次保存核对方式、义务词前的原文、程序限定和行为。前文为空时主体须从上下文确定。
先按完整条文核对主体、适用条件、例外及义务是否已到履行时点。done 只记录行为本身。
时间要求按原文核实，不能把“及时”换算成固定天数。定期和每年按本次选定的一个周期核对。
书面、如实、会同、公开及指定依据分别取证。免费和无偿仅就是否收费核对，未知金额保留待核。
引文止于逗号时只核对该段，后续要求未在此展开。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Procedure

/- 《沧州市南大港湿地保护规定》
https://flk.npc.gov.cn/detail?id=ff8081819aedd494019b0249fffc129e
原文节选
第十五条（节选）　黄骅市人民政府文化旅游主管部门应当会同有关部门做好南大港湿地旅游资源的普查评估工作，
会同办理
-/
def check_cfa38e4c2242_15 : Rule := ⟨.joint, "黄骅市人民政府文化旅游主管部门", "会同有关部门", "做好南大港湿地旅游资源的普查评估工作"⟩
theorem rule_cfa38e4c2242_15 (e : Evidence) :
    review check_cfa38e4c2242_15 e = .complete ↔ fulfilled check_cfa38e4c2242_15 e :=
  complete_iff check_cfa38e4c2242_15 e
example : tests check_cfa38e4c2242_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沧州市地下水管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca535b1366c78
原文节选
第二十六条（节选）　市、县级水行政主管部门应当定期组织开展本行政区域内地下水取水工程核查，
周期办理
-/
def check_f5e44d2c5062_26 : Rule := ⟨.period, "市、县级水行政主管部门", "定期", "组织开展本行政区域内地下水取水工程核查"⟩
theorem rule_f5e44d2c5062_26 (e : Evidence) :
    review check_f5e44d2c5062_26 e = .complete ↔ fulfilled check_f5e44d2c5062_26 e :=
  complete_iff check_f5e44d2c5062_26 e
example : tests check_f5e44d2c5062_26 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第六十条（节选）　市人民代表大会及其常务委员会制定的地方性法规公布后，其文本以及草案的说明、审议结果报告等，应当及时在市人民代表大会常务委员会公报、沧州市人大网站和《沧州日报》上刊载。
及时办理
-/
def check_97292c2c5e99_60 : Rule := ⟨.time, "市人民代表大会及其常务委员会制定的地方性法规公布后，其文本以及草案的说明、审议结果报告等，", "及时", "在市人民代表大会常务委员会公报、沧州市人大网站和《沧州日报》上刊载"⟩
theorem rule_97292c2c5e99_60 (e : Evidence) :
    review check_97292c2c5e99_60 e = .complete ↔ fulfilled check_97292c2c5e99_60 e :=
  complete_iff check_97292c2c5e99_60 e
example : tests check_97292c2c5e99_60 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沧州市地方立法条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193b45d82b86156
原文节选
第六十八条（节选）　市人民代表大会各专门委员会、常务委员会工作机构应当会同有关部门加强法规解读宣传和立法工作宣传，
会同办理
-/
def check_97292c2c5e99_68 : Rule := ⟨.joint, "市人民代表大会各专门委员会、常务委员会工作机构", "会同有关部门", "加强法规解读宣传和立法工作宣传"⟩
theorem rule_97292c2c5e99_68 (e : Evidence) :
    review check_97292c2c5e99_68 e = .complete ↔ fulfilled check_97292c2c5e99_68 e :=
  complete_iff check_97292c2c5e99_68 e
example : tests check_97292c2c5e99_68 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沧州市大运河文化遗产保护若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818a8fbf3c646e
原文节选
第十五条（节选）　收到建议后，文化和旅游主管部门应当及时进行勘验，
及时办理
-/
def check_123e0dc55969_15 : Rule := ⟨.time, "收到建议后，文化和旅游主管部门", "及时", "进行勘验"⟩
theorem rule_123e0dc55969_15 (e : Evidence) :
    review check_123e0dc55969_15 e = .complete ↔ fulfilled check_123e0dc55969_15 e :=
  complete_iff check_123e0dc55969_15 e
example : tests check_123e0dc55969_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沧州市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70185761ff99c5c59
原文节选
第三十二条（节选）　排水户和个人因发生事故或者其他突发事件，排放的污水可能危及排水与污水处理设施安全运行的，应当立即采取措施消除危害，
立即办理
-/
def check_f9432a4443f3_32 : Rule := ⟨.time, "排水户和个人因发生事故或者其他突发事件，排放的污水可能危及排水与污水处理设施安全运行的，", "立即", "采取措施消除危害"⟩
theorem rule_f9432a4443f3_32 (e : Evidence) :
    review check_f9432a4443f3_32 e = .complete ↔ fulfilled check_f9432a4443f3_32 e :=
  complete_iff check_f9432a4443f3_32 e
example : tests check_f9432a4443f3_32 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文节选
第十五条（节选）　市、县级人民政府及有关部门、精神文明建设委员会及其办事机构，应当定期组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动，
周期办理
-/
def check_70fe7d2fcdf7_15 : Rule := ⟨.period, "市、县级人民政府及有关部门、精神文明建设委员会及其办事机构，", "定期", "组织开展文明城市、文明村镇、文明单位、文明家庭、文明校园等创建活动"⟩
theorem rule_70fe7d2fcdf7_15 (e : Evidence) :
    review check_70fe7d2fcdf7_15 e = .complete ↔ fulfilled check_70fe7d2fcdf7_15 e :=
  complete_iff check_70fe7d2fcdf7_15 e
example : tests check_70fe7d2fcdf7_15 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沧州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e051e977d0c44
原文节选
第十六条（节选）　车站、高速公路服务区、政务大厅、医疗机构、大型商场、文体场馆、景区、公园等公共场所应当按照有关规定设置母婴室、第三卫生间等设施。
依指定依据办理
-/
def check_70fe7d2fcdf7_16 : Rule := ⟨.basis, "车站、高速公路服务区、政务大厅、医疗机构、大型商场、文体场馆、景区、公园等公共场所", "按照有关规定", "设置母婴室、第三卫生间等设施"⟩
theorem rule_70fe7d2fcdf7_16 (e : Evidence) :
    review check_70fe7d2fcdf7_16 e = .complete ↔ fulfilled check_70fe7d2fcdf7_16 e :=
  complete_iff check_70fe7d2fcdf7_16 e
example : tests check_70fe7d2fcdf7_16 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沧州市电梯安全条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193afcf8c6e2aa1
原文节选
第三十五条（节选）　电梯使用单位接到应急救援电话报警后，应当立即启动电梯应急事故救援预案，
立即办理
-/
def check_729e86370a9c_35 : Rule := ⟨.time, "电梯使用单位接到应急救援电话报警后，", "立即", "启动电梯应急事故救援预案"⟩
theorem rule_729e86370a9c_35 (e : Evidence) :
    review check_729e86370a9c_35 e = .complete ↔ fulfilled check_729e86370a9c_35 e :=
  complete_iff check_729e86370a9c_35 e
example : tests check_729e86370a9c_35 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

/- 《沧州市餐厨垃圾管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b287dfc018b45c012dc09d8
原文节选
第二十二条（节选）　市、县级环境卫生主管部门应当会同有关部门制定餐厨垃圾管理应急预案，
会同办理
-/
def check_5d81d5b50af1_22 : Rule := ⟨.joint, "市、县级环境卫生主管部门", "会同有关部门", "制定餐厨垃圾管理应急预案"⟩
theorem rule_5d81d5b50af1_22 (e : Evidence) :
    review check_5d81d5b50af1_22 e = .complete ↔ fulfilled check_5d81d5b50af1_22 e :=
  complete_iff check_5d81d5b50af1_22 e
example : tests check_5d81d5b50af1_22 =
    [.complete, .wrongMode, .omitted, .outside, .pending, .pending, .pending] := by rfl

end LocalLaw.Supplement
