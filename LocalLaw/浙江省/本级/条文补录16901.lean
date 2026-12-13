import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《浙江省促进中小微企业发展条例》
https://flk.npc.gov.cn/detail?id=ff80818185e7f7ab018601d5457220c7
原文节选
第八条（节选）　县级以上人民政府及其有关部门应当制定和完善创业扶持政策，建立健全创业培训、辅导和教育体系，并按照职责开展下列工作：（一）人力资源社会保障主管部门会同有关部门，为有创业意愿或者创业计划的创业人员提供创业培训；（二）经济和信息化主管部门会同有关部门，为初创期的小型微型企业提供市场开拓、技术创新、知识产权、质量提升、管理诊断、融资担保、风险防范等方面的创业辅导；
按共同前提逐项核对前两项归属
-/
def check_11feac31dc92_8 : Rule :=
  ⟨"县级以上人民政府及其有关部门应当制定和完善创业扶持政策，建立健全创业培训、辅导和教育体系，并按照职责开展下列工作", .member, "人力资源社会保障主管部门会同有关部门，为有创业意愿或者创业计划的创业人员提供创业培训", "经济和信息化主管部门会同有关部门，为初创期的小型微型企业提供市场开拓、技术创新、知识产权、质量提升、管理诊断、融资担保、风险防范等方面的创业辅导"⟩
theorem rule_11feac31dc92_8 (e : Evidence) (i : Position) :
    review check_11feac31dc92_8 e i = .listed ↔
    e.applies check_11feac31dc92_8 i (words check_11feac31dc92_8 i) = .yes ∧
    e.fact check_11feac31dc92_8 i (words check_11feac31dc92_8 i) = .yes :=
  positive_iff check_11feac31dc92_8 e i
example : tests check_11feac31dc92_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省公安机关警务辅助人员条例》
https://flk.npc.gov.cn/detail?id=ff8081818364da140183e4b1171008a8
原文节选
第十四条（节选）　招聘下列特殊岗位的辅警，经上一级公安机关批准，其学历可以放宽至高中（中专），并可以适当简化招聘程序：（一）需要大型客车、船舶驾驶等资质的；（二）需要排爆搜救、擒拿格斗、警犬训导等专业特长的；
按共同前提逐项核对前两项归属
-/
def check_27ae4f0e088d_14 : Rule :=
  ⟨"招聘下列特殊岗位的辅警，经上一级公安机关批准，其学历可以放宽至高中（中专），并可以适当简化招聘程序", .member, "需要大型客车、船舶驾驶等资质的", "需要排爆搜救、擒拿格斗、警犬训导等专业特长的"⟩
theorem rule_27ae4f0e088d_14 (e : Evidence) (i : Position) :
    review check_27ae4f0e088d_14 e i = .listed ↔
    e.applies check_27ae4f0e088d_14 i (words check_27ae4f0e088d_14 i) = .yes ∧
    e.fact check_27ae4f0e088d_14 i (words check_27ae4f0e088d_14 i) = .yes :=
  positive_iff check_27ae4f0e088d_14 e i
example : tests check_27ae4f0e088d_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017529d13df40126
原文节选
第四十条（节选）　禁止任何单位或者个人进行下列活动：（一）在历史建筑上刻划、涂污；（二）在历史建筑内堆放易燃、易爆和腐蚀性的物品；
按共同前提逐项核对前两项归属
-/
def check_40b7dda35bc5_40 : Rule :=
  ⟨"禁止任何单位或者个人进行下列活动", .member, "在历史建筑上刻划、涂污", "在历史建筑内堆放易燃、易爆和腐蚀性的物品"⟩
theorem rule_40b7dda35bc5_40 (e : Evidence) (i : Position) :
    review check_40b7dda35bc5_40 e i = .listed ↔
    e.applies check_40b7dda35bc5_40 i (words check_40b7dda35bc5_40 i) = .yes ∧
    e.fact check_40b7dda35bc5_40 i (words check_40b7dda35bc5_40 i) = .yes :=
  positive_iff check_40b7dda35bc5_40 e i
example : tests check_40b7dda35bc5_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018533d819f73b9f
原文节选
第三十七条（节选）　港区内新建、改建、扩建下列建设项目，由应急管理部门依法进行安全条件、安全设施设计审查和建设项目运营的安全生产监督管理：（一）生产危险化学品的建设项目以及与该建设项目整体立项的储存建设项目；（二）使用危险化学品从事生产的建设项目以及与该建设项目整体立项的储存建设项目；
按共同前提逐项核对前两项归属
-/
def check_b5167ffa0dff_37 : Rule :=
  ⟨"港区内新建、改建、扩建下列建设项目，由应急管理部门依法进行安全条件、安全设施设计审查和建设项目运营的安全生产监督管理", .member, "生产危险化学品的建设项目以及与该建设项目整体立项的储存建设项目", "使用危险化学品从事生产的建设项目以及与该建设项目整体立项的储存建设项目"⟩
theorem rule_b5167ffa0dff_37 (e : Evidence) (i : Position) :
    review check_b5167ffa0dff_37 e i = .listed ↔
    e.applies check_b5167ffa0dff_37 i (words check_b5167ffa0dff_37 i) = .yes ∧
    e.fact check_b5167ffa0dff_37 i (words check_b5167ffa0dff_37 i) = .yes :=
  positive_iff check_b5167ffa0dff_37 e i
example : tests check_b5167ffa0dff_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285306a212aa
原文节选
第九十三条（节选）　本办法中下列用语的含义：（一）交叉路口，是指道路与道路之间的平面交叉部分，但交叉部分设有中心隔离设施或者划有中心线、分道线的除外。（二）机动车第三者责任强制保险，是指由保险公司对被保险机动车发生道路交通事故造成本车人员、被保险人以外的受害人的人身伤亡、财产损失，在责任限额内予以赔偿的强制性责任保险。
按共同前提逐项核对前两项归属
-/
def check_8466f6c8c5a3_93 : Rule :=
  ⟨"本办法中下列用语的含义", .member, "交叉路口，是指道路与道路之间的平面交叉部分，但交叉部分设有中心隔离设施或者划有中心线、分道线的除外", "机动车第三者责任强制保险，是指由保险公司对被保险机动车发生道路交通事故造成本车人员、被保险人以外的受害人的人身伤亡、财产损失，在责任限额内予以赔偿的强制性责任保险"⟩
theorem rule_8466f6c8c5a3_93 (e : Evidence) (i : Position) :
    review check_8466f6c8c5a3_93 e i = .listed ↔
    e.applies check_8466f6c8c5a3_93 i (words check_8466f6c8c5a3_93 i) = .yes ∧
    e.fact check_8466f6c8c5a3_93 i (words check_8466f6c8c5a3_93 i) = .yes :=
  positive_iff check_8466f6c8c5a3_93 e i
example : tests check_8466f6c8c5a3_93 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省少数民族权益保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c31fb1b77
原文节选
第二十五条（节选）　各级人民政府及有关部门应当采取措施，加大财政投入，促进少数民族文化体育事业发展：（一）支持少数民族文物、非物质文化遗产的保护和利用；（二）支持少数民族传统村落、古建筑、古民居等的保护和利用；
按共同前提逐项核对前两项归属
-/
def check_adda88e9c657_25 : Rule :=
  ⟨"各级人民政府及有关部门应当采取措施，加大财政投入，促进少数民族文化体育事业发展", .member, "支持少数民族文物、非物质文化遗产的保护和利用", "支持少数民族传统村落、古建筑、古民居等的保护和利用"⟩
theorem rule_adda88e9c657_25 (e : Evidence) (i : Position) :
    review check_adda88e9c657_25 e i = .listed ↔
    e.applies check_adda88e9c657_25 i (words check_adda88e9c657_25 i) = .yes ∧
    e.fact check_adda88e9c657_25 i (words check_adda88e9c657_25 i) = .yes :=
  positive_iff check_adda88e9c657_25 e i
example : tests check_adda88e9c657_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808081752661b1017529ce138a017f
原文节选
第十八条（节选）　从事本条例规定的房屋安全鉴定业务（含复核鉴定）的房屋安全鉴定机构应当为下列单位：（一）具有相应勘察、设计资质等级的勘察、设计单位；（二）同时具有地基基础工程检测、相应结构工程检测和见证取样检测资质的建设工程质量检测机构。
按共同前提逐项核对前两项归属
-/
def check_3386188d33d6_18 : Rule :=
  ⟨"从事本条例规定的房屋安全鉴定业务（含复核鉴定）的房屋安全鉴定机构应当为下列单位", .member, "具有相应勘察、设计资质等级的勘察、设计单位", "同时具有地基基础工程检测、相应结构工程检测和见证取样检测资质的建设工程质量检测机构"⟩
theorem rule_3386188d33d6_18 (e : Evidence) (i : Position) :
    review check_3386188d33d6_18 e i = .listed ↔
    e.applies check_3386188d33d6_18 i (words check_3386188d33d6_18 i) = .yes ∧
    e.fact check_3386188d33d6_18 i (words check_3386188d33d6_18 i) = .yes :=
  positive_iff check_3386188d33d6_18 e i
example : tests check_3386188d33d6_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省残疾人保障条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f45b4c3472
原文节选
第二十六条（节选）　各级人民政府和有关部门应当针对残疾人特殊困难和需求，完善覆盖城乡残疾人的基本生活保障制度:（一）对最低生活保障家庭中的重度残疾人，单独施保，全额发放低保金；（二）对符合条件的低收入家庭中的重度残疾人，参照当地最低生活保障标准全额发放补助金；
按共同前提逐项核对前两项归属
-/
def check_b8ea50ba8504_26 : Rule :=
  ⟨"各级人民政府和有关部门应当针对残疾人特殊困难和需求，完善覆盖城乡残疾人的基本生活保障制度", .member, "对最低生活保障家庭中的重度残疾人，单独施保，全额发放低保金", "对符合条件的低收入家庭中的重度残疾人，参照当地最低生活保障标准全额发放补助金"⟩
theorem rule_b8ea50ba8504_26 (e : Evidence) (i : Position) :
    review check_b8ea50ba8504_26 e i = .listed ↔
    e.applies check_b8ea50ba8504_26 i (words check_b8ea50ba8504_26 i) = .yes ∧
    e.fact check_b8ea50ba8504_26 i (words check_b8ea50ba8504_26 i) = .yes :=
  positive_iff check_b8ea50ba8504_26 e i
example : tests check_b8ea50ba8504_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省禁毒条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697220019b91382e65489b
原文节选
第三十八条（节选）　用人单位不得安排动态管控期间的吸毒人员从事下列涉及公共安全的岗位工作：（一）机动车、船舶、列车、轨道交通、航空器等运载工具的驾驶、信号、指挥等岗位；（二）电力、燃气、供热、供水、矿山、金属冶炼、建筑、石油、化工、仓储等行业中对公共安全负有重大责任的岗位；
按共同前提逐项核对前两项归属
-/
def check_45cded9256a2_38 : Rule :=
  ⟨"用人单位不得安排动态管控期间的吸毒人员从事下列涉及公共安全的岗位工作", .member, "机动车、船舶、列车、轨道交通、航空器等运载工具的驾驶、信号、指挥等岗位", "电力、燃气、供热、供水、矿山、金属冶炼、建筑、石油、化工、仓储等行业中对公共安全负有重大责任的岗位"⟩
theorem rule_45cded9256a2_38 (e : Evidence) (i : Position) :
    review check_45cded9256a2_38 e i = .listed ↔
    e.applies check_45cded9256a2_38 i (words check_45cded9256a2_38 i) = .yes ∧
    e.fact check_45cded9256a2_38 i (words check_45cded9256a2_38 i) = .yes :=
  positive_iff check_45cded9256a2_38 e i
example : tests check_45cded9256a2_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《浙江省计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b39d32a017b3e9161eb071d
原文节选
第三十五条（节选）　计量主管部门实施计量监督检查和查处计量违法行为，可以行使下列职权：（一）询问有关当事人和其他相关人员，并要求其提供证明材料和有关资料；（二）进入涉嫌违法行为发生场所实施现场检查、抽取样品；
按共同前提逐项核对前两项归属
-/
def check_1bc26374fed5_35 : Rule :=
  ⟨"计量主管部门实施计量监督检查和查处计量违法行为，可以行使下列职权", .member, "询问有关当事人和其他相关人员，并要求其提供证明材料和有关资料", "进入涉嫌违法行为发生场所实施现场检查、抽取样品"⟩
theorem rule_1bc26374fed5_35 (e : Evidence) (i : Position) :
    review check_1bc26374fed5_35 e i = .listed ↔
    e.applies check_1bc26374fed5_35 i (words check_1bc26374fed5_35 i) = .yes ∧
    e.fact check_1bc26374fed5_35 i (words check_1bc26374fed5_35 i) = .yes :=
  positive_iff check_1bc26374fed5_35 e i
example : tests check_1bc26374fed5_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
