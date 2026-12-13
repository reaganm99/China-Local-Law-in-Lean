import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《深圳市义工服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e631332551
原文节选
第十二条（节选）　义工履行下列义务：（一）遵守义工服务组织的章程；（二）不得向服务对象收取报酬；
按引导语核对前两项的归属
-/
def check_859ead5dff3e_12 : Rule :=
  ⟨"义工履行下列义务", .member, "遵守义工服务组织的章程", "不得向服务对象收取报酬"⟩
theorem rule_859ead5dff3e_12 (e : Evidence) (i : Position) :
    review check_859ead5dff3e_12 e i = .listed ↔
    e.applies check_859ead5dff3e_12 i (words check_859ead5dff3e_12 i) = .yes ∧
    e.fact check_859ead5dff3e_12 i (words check_859ead5dff3e_12 i) = .yes :=
  positive_iff check_859ead5dff3e_12 e i
example : tests check_859ead5dff3e_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《深圳市人民代表大会代表建议、批评和意见办理规定》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e70a70262f
原文节选
第四十条（节选）　承办单位或者办理人员有下列情形之一的，常务委员会应当要求其限期改正，并报告处理结果；情节严重的，应当建议有关单位依法追究承办单位负责人及其他有关责任人员的责任：（一）无正当理由逾期不办理建议、批评和意见，或者办理答复后不按计划落实又不说明原因的；（二）贻误办理建议、批评和意见造成损失或者负面影响的；
按引导语核对前两项的归属
-/
def check_abd9cb42a643_40 : Rule :=
  ⟨"承办单位或者办理人员有下列情形之一的，常务委员会应当要求其限期改正，并报告处理结果；情节严重的，应当建议有关单位依法追究承办单位负责人及其他有关责任人员的责任", .member, "无正当理由逾期不办理建议、批评和意见，或者办理答复后不按计划落实又不说明原因的", "贻误办理建议、批评和意见造成损失或者负面影响的"⟩
theorem rule_abd9cb42a643_40 (e : Evidence) (i : Position) :
    review check_abd9cb42a643_40 e i = .listed ↔
    e.applies check_abd9cb42a643_40 i (words check_abd9cb42a643_40 i) = .yes ∧
    e.fact check_abd9cb42a643_40 i (words check_abd9cb42a643_40 i) = .yes :=
  positive_iff check_abd9cb42a643_40 e i
example : tests check_abd9cb42a643_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《深圳市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba74201740ac010fb527e
原文节选
第二十二条（节选）　住房困难家庭或者单身居民申请购买保障性住房应当符合下列条件：（一）家庭申请的，其全部家庭成员应当具有本市户籍。家庭成员的户籍因就学、服兵役迁出本市的，在就学、服兵役期间视为具有本市户籍；单身居民申请的，应当具有本市户籍；（二）家庭人均年收入或者单身居民年收入在申请受理日之前连续两年均不超过本市规定的购买保障性住房的收入线标准；
按引导语核对前两项义务
-/
def check_7257f4aa1490_22 : Rule :=
  ⟨"住房困难家庭或者单身居民申请购买保障性住房应当符合下列条件", .must, "家庭申请的，其全部家庭成员应当具有本市户籍。家庭成员的户籍因就学、服兵役迁出本市的，在就学、服兵役期间视为具有本市户籍；单身居民申请的，应当具有本市户籍", "家庭人均年收入或者单身居民年收入在申请受理日之前连续两年均不超过本市规定的购买保障性住房的收入线标准"⟩
theorem rule_7257f4aa1490_22 (e : Evidence) (i : Position) :
    review check_7257f4aa1490_22 e i = .fulfilled ↔
    e.applies check_7257f4aa1490_22 i (words check_7257f4aa1490_22 i) = .yes ∧
    e.fact check_7257f4aa1490_22 i (words check_7257f4aa1490_22 i) = .yes :=
  positive_iff check_7257f4aa1490_22 e i
example : tests check_7257f4aa1490_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《深圳市停车场规划建设和机动车停放管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018e88ed5ab86455
原文节选
第二十一条（节选）　经营性停车场的管理单位提供机动车停放服务时，应当履行以下职责：（一）在停车场出入口的显著位置明示停车场标志、服务项目、收费标准、停车场管理责任和管理制度；（二）执行市公安交管部门制定的停车场管理规定；
按引导语核对前两项义务
-/
def check_e77d893e5646_21 : Rule :=
  ⟨"经营性停车场的管理单位提供机动车停放服务时，应当履行以下职责", .must, "在停车场出入口的显著位置明示停车场标志、服务项目、收费标准、停车场管理责任和管理制度", "执行市公安交管部门制定的停车场管理规定"⟩
theorem rule_e77d893e5646_21 (e : Evidence) (i : Position) :
    review check_e77d893e5646_21 e i = .fulfilled ↔
    e.applies check_e77d893e5646_21 i (words check_e77d893e5646_21 i) = .yes ∧
    e.fact check_e77d893e5646_21 i (words check_e77d893e5646_21 i) = .yes :=
  positive_iff check_e77d893e5646_21 e i
example : tests check_e77d893e5646_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第十二条（节选）　区主管部门应当建立登记犬只的电子档案，记载下列事项：（一）养犬人的姓名、地址及联系方式；（二）犬只的品种、年龄、主要体貌特征；
按引导语核对前两项的归属
-/
def check_34e6d804f432_12 : Rule :=
  ⟨"区主管部门应当建立登记犬只的电子档案，记载下列事项", .member, "养犬人的姓名、地址及联系方式", "犬只的品种、年龄、主要体貌特征"⟩
theorem rule_34e6d804f432_12 (e : Evidence) (i : Position) :
    review check_34e6d804f432_12 e i = .listed ↔
    e.applies check_34e6d804f432_12 i (words check_34e6d804f432_12 i) = .yes ∧
    e.fact check_34e6d804f432_12 i (words check_34e6d804f432_12 i) = .yes :=
  positive_iff check_34e6d804f432_12 e i
example : tests check_34e6d804f432_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《深圳市养犬管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167bb056d642661
原文节选
第二十四条（节选）　禁止携带犬只进入下列场所，但盲人携带导盲犬和肢体重残人携带扶助犬的除外：（一）除出租小汽车以外的其他公共交通工具；（二）党政机关、医院、学校、幼儿园及其他少年儿童活动场所；
按引导语核对前两项的归属
-/
def check_34e6d804f432_24 : Rule :=
  ⟨"禁止携带犬只进入下列场所，但盲人携带导盲犬和肢体重残人携带扶助犬的除外", .member, "除出租小汽车以外的其他公共交通工具", "党政机关、医院、学校、幼儿园及其他少年儿童活动场所"⟩
theorem rule_34e6d804f432_24 (e : Evidence) (i : Position) :
    review check_34e6d804f432_24 e i = .listed ↔
    e.applies check_34e6d804f432_24 i (words check_34e6d804f432_24 i) = .yes ∧
    e.fact check_34e6d804f432_24 i (words check_34e6d804f432_24 i) = .yes :=
  positive_iff check_34e6d804f432_24 e i
example : tests check_34e6d804f432_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《深圳市海上交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905ccecf6726e9
原文节选
第三十八条（节选）　下列事项应当发布航行通告或者航行警告：（一）船舶和人员遇险；（二）航标和导航设施的设置、撤除、改建、变异或者失常；
按引导语核对前两项的归属
-/
def check_160e86615b3c_38 : Rule :=
  ⟨"下列事项应当发布航行通告或者航行警告", .member, "船舶和人员遇险", "航标和导航设施的设置、撤除、改建、变异或者失常"⟩
theorem rule_160e86615b3c_38 (e : Evidence) (i : Position) :
    review check_160e86615b3c_38 e i = .listed ↔
    e.applies check_160e86615b3c_38 i (words check_160e86615b3c_38 i) = .yes ∧
    e.fact check_160e86615b3c_38 i (words check_160e86615b3c_38 i) = .yes :=
  positive_iff check_160e86615b3c_38 e i
example : tests check_160e86615b3c_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《深圳市生活垃圾分类管理条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba742017405e622eb4e3c
原文节选
第十三条（节选）　生活垃圾分为可回收物、厨余垃圾、有害垃圾、其他垃圾，具体按照下列要求分类：（一）可回收物，是指适宜回收和资源化利用的垃圾，包括废弃的玻璃、金属、塑料、纸类、织物、家具、电器电子产品等；（二）厨余垃圾，是指容易腐烂的食物残渣、瓜皮果核等含有有机质的垃圾，包括家庭厨余垃圾、餐厨垃圾、其他厨余垃圾等；
按引导语核对前两项的归属
-/
def check_c9757f2a337c_13 : Rule :=
  ⟨"生活垃圾分为可回收物、厨余垃圾、有害垃圾、其他垃圾，具体按照下列要求分类", .member, "可回收物，是指适宜回收和资源化利用的垃圾，包括废弃的玻璃、金属、塑料、纸类、织物、家具、电器电子产品等", "厨余垃圾，是指容易腐烂的食物残渣、瓜皮果核等含有有机质的垃圾，包括家庭厨余垃圾、餐厨垃圾、其他厨余垃圾等"⟩
theorem rule_c9757f2a337c_13 (e : Evidence) (i : Position) :
    review check_c9757f2a337c_13 e i = .listed ↔
    e.applies check_c9757f2a337c_13 i (words check_c9757f2a337c_13 i) = .yes ∧
    e.fact check_c9757f2a337c_13 i (words check_c9757f2a337c_13 i) = .yes :=
  positive_iff check_c9757f2a337c_13 e i
example : tests check_c9757f2a337c_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
原文节选
第四条（节选）　本规定所称与深圳大运会有关的商标、专利、作品、特殊标志、商业秘密和其他创作成果是指：（一）国际大学生体育联合会（以下简称国际大体联）会徽、国际大体联国际大学生运动会商标、国际大体联颂歌、大运会圣火、国际大体联项目命名、国际大体联项目徽章等名称、图形或者其组合；（二）中国大学生体育协会（以下简称中国大体协）的名称、徽记和标志；
按引导语核对前两项的归属
-/
def check_dfaa6934c8e3_4 : Rule :=
  ⟨"本规定所称与深圳大运会有关的商标、专利、作品、特殊标志、商业秘密和其他创作成果是指", .member, "国际大学生体育联合会（以下简称国际大体联）会徽、国际大体联国际大学生运动会商标、国际大体联颂歌、大运会圣火、国际大体联项目命名、国际大体联项目徽章等名称、图形或者其组合", "中国大学生体育协会（以下简称中国大体协）的名称、徽记和标志"⟩
theorem rule_dfaa6934c8e3_4 (e : Evidence) (i : Position) :
    review check_dfaa6934c8e3_4 e i = .listed ↔
    e.applies check_dfaa6934c8e3_4 i (words check_dfaa6934c8e3_4 i) = .yes ∧
    e.fact check_dfaa6934c8e3_4 i (words check_dfaa6934c8e3_4 i) = .yes :=
  positive_iff check_dfaa6934c8e3_4 e i
example : tests check_dfaa6934c8e3_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
原文节选
第七条（节选）　深圳大运会组委会应当制定深圳大运会知识产权保护工作方案，依法及时采取以下措施保护深圳大运会知识产权：（一）申请商标注册；（二）申请特殊标志登记；
按引导语核对前两项义务
-/
def check_dfaa6934c8e3_7 : Rule :=
  ⟨"深圳大运会组委会应当制定深圳大运会知识产权保护工作方案，依法及时采取以下措施保护深圳大运会知识产权", .must, "申请商标注册", "申请特殊标志登记"⟩
theorem rule_dfaa6934c8e3_7 (e : Evidence) (i : Position) :
    review check_dfaa6934c8e3_7 e i = .fulfilled ↔
    e.applies check_dfaa6934c8e3_7 i (words check_dfaa6934c8e3_7 i) = .yes ∧
    e.fact check_dfaa6934c8e3_7 i (words check_dfaa6934c8e3_7 i) = .yes :=
  positive_iff check_dfaa6934c8e3_7 e i
example : tests check_dfaa6934c8e3_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《深圳市第26届世界夏季大学生运动会知识产权保护规定》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01740aab38bd5224
原文节选
第九条（节选）　禁止下列侵犯深圳大运会知识产权的行为：（一）未经许可，在同一种商品、服务上或者类似商品、服务上使用相同或者近似的大运会注册商标；（二）销售侵犯大运会注册商标专用权商品；
按引导语核对前两项禁止事项
-/
def check_dfaa6934c8e3_9 : Rule :=
  ⟨"禁止下列侵犯深圳大运会知识产权的行为", .ban, "未经许可，在同一种商品、服务上或者类似商品、服务上使用相同或者近似的大运会注册商标", "销售侵犯大运会注册商标专用权商品"⟩
theorem rule_dfaa6934c8e3_9 (e : Evidence) (i : Position) :
    review check_dfaa6934c8e3_9 e i = .prohibited ↔
    e.applies check_dfaa6934c8e3_9 i (words check_dfaa6934c8e3_9 i) = .yes ∧
    e.fact check_dfaa6934c8e3_9 i (words check_dfaa6934c8e3_9 i) = .yes :=
  positive_iff check_dfaa6934c8e3_9 e i
example : tests check_dfaa6934c8e3_9 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
