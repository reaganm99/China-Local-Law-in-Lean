import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第八条（节选）　教育行政部门应当履行下列职责:（一）会同有关部门建立学生人身伤害事故预防的协作机制，制定学校安全应急预案；（二）指导、督促学校建立安全管理制度，检查学校学生人身伤害事故预防措施落实情况；
按引导语核对前两项义务
-/
def check_328fb01f80c8_8 : Rule :=
  ⟨"教育行政部门应当履行下列职责", .must, "会同有关部门建立学生人身伤害事故预防的协作机制，制定学校安全应急预案", "指导、督促学校建立安全管理制度，检查学校学生人身伤害事故预防措施落实情况"⟩
theorem rule_328fb01f80c8_8 (e : Evidence) (i : Position) :
    review check_328fb01f80c8_8 e i = .fulfilled ↔
    e.applies check_328fb01f80c8_8 i (words check_328fb01f80c8_8 i) = .yes ∧
    e.fact check_328fb01f80c8_8 i (words check_328fb01f80c8_8 i) = .yes :=
  positive_iff check_328fb01f80c8_8 e i
example : tests check_328fb01f80c8_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第二十六条（节选）　因下列情形之一造成的学生人身伤害事故，学校应当承担责任：（一）学校提供给学生使用的校舍、场地，其他教育教学和生活设施设备，以及食品、药品、饮用水等，不符合国家安全卫生质量标准或者使用标准的；（二）学校的安全保卫、消防、设施设备管理等安全制度有明显疏漏，或者管理混乱，存在安全隐患的；
按引导语核对前两项的归属
-/
def check_328fb01f80c8_26 : Rule :=
  ⟨"因下列情形之一造成的学生人身伤害事故，学校应当承担责任", .member, "学校提供给学生使用的校舍、场地，其他教育教学和生活设施设备，以及食品、药品、饮用水等，不符合国家安全卫生质量标准或者使用标准的", "学校的安全保卫、消防、设施设备管理等安全制度有明显疏漏，或者管理混乱，存在安全隐患的"⟩
theorem rule_328fb01f80c8_26 (e : Evidence) (i : Position) :
    review check_328fb01f80c8_26 e i = .listed ↔
    e.applies check_328fb01f80c8_26 i (words check_328fb01f80c8_26 i) = .yes ∧
    e.fact check_328fb01f80c8_26 i (words check_328fb01f80c8_26 i) = .yes :=
  positive_iff check_328fb01f80c8_26 e i
example : tests check_328fb01f80c8_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮南市中小学校学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ea3fee29b8
原文节选
第二十七条（节选）　因下列情形之一造成的学生人身伤害事故，学生、学生父母或者其他监护人应当依法承担相应的责任：（一）学生违反法律、法规的规定，违反社会公共行为准则，违反学校的规章制度和纪律，实施了按其认知能力应当知道可能危及自身及他人人身安全的行为的；（二）学生行为具有危险性，学校已尽告诫、制止等义务，但学生拒不改正的；
按引导语核对前两项的归属
-/
def check_328fb01f80c8_27 : Rule :=
  ⟨"因下列情形之一造成的学生人身伤害事故，学生、学生父母或者其他监护人应当依法承担相应的责任", .member, "学生违反法律、法规的规定，违反社会公共行为准则，违反学校的规章制度和纪律，实施了按其认知能力应当知道可能危及自身及他人人身安全的行为的", "学生行为具有危险性，学校已尽告诫、制止等义务，但学生拒不改正的"⟩
theorem rule_328fb01f80c8_27 (e : Evidence) (i : Position) :
    review check_328fb01f80c8_27 e i = .listed ↔
    e.applies check_328fb01f80c8_27 i (words check_328fb01f80c8_27 i) = .yes ∧
    e.fact check_328fb01f80c8_27 i (words check_328fb01f80c8_27 i) = .yes :=
  positive_iff check_328fb01f80c8_27 e i
example : tests check_328fb01f80c8_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第二十八条（节选）　物业服务企业应当在物业管理区域内显著位置长期公开、及时更新下列信息：（一）物业服务项目负责人员、工作人员的姓名、职务、联系方式等；（二）物业服务内容和标准、收费标准和方式等；
按引导语核对前两项的归属
-/
def check_07db8bafcc31_28 : Rule :=
  ⟨"物业服务企业应当在物业管理区域内显著位置长期公开、及时更新下列信息", .member, "物业服务项目负责人员、工作人员的姓名、职务、联系方式等", "物业服务内容和标准、收费标准和方式等"⟩
theorem rule_07db8bafcc31_28 (e : Evidence) (i : Position) :
    review check_07db8bafcc31_28 e i = .listed ↔
    e.applies check_07db8bafcc31_28 i (words check_07db8bafcc31_28 i) = .yes ∧
    e.fact check_07db8bafcc31_28 i (words check_07db8bafcc31_28 i) = .yes :=
  positive_iff check_07db8bafcc31_28 e i
example : tests check_07db8bafcc31_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮南市住宅小区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818073c77c018074862f42122f
原文节选
第三十五条（节选）　物业管理区域内禁止下列行为：（一）损坏或者擅自变动房屋承重结构、主体结构；（二）违反法律、法规和管理规约，或者未经有利害关系的业主同意，改变建筑物及其附属设施的用途；
按引导语核对前两项禁止事项
-/
def check_07db8bafcc31_35 : Rule :=
  ⟨"物业管理区域内禁止下列行为", .ban, "损坏或者擅自变动房屋承重结构、主体结构", "违反法律、法规和管理规约，或者未经有利害关系的业主同意，改变建筑物及其附属设施的用途"⟩
theorem rule_07db8bafcc31_35 (e : Evidence) (i : Position) :
    review check_07db8bafcc31_35 e i = .prohibited ↔
    e.applies check_07db8bafcc31_35 i (words check_07db8bafcc31_35 i) = .yes ∧
    e.fact check_07db8bafcc31_35 i (words check_07db8bafcc31_35 i) = .yes :=
  positive_iff check_07db8bafcc31_35 e i
example : tests check_07db8bafcc31_35 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《淮南市保护和奖励见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284072c77ff4
原文节选
第十四条（节选）　见义勇为负伤人员的医疗费用按照下列规定支付：（一）见义勇为人员参加工伤保险的，由工伤保险经办机构按照工伤保险规定支付；（二）见义勇为人员参加医疗保险的，由医疗保险经办机构按照医疗保险规定支付；
按引导语核对前两项的归属
-/
def check_9043f43d9c55_14 : Rule :=
  ⟨"见义勇为负伤人员的医疗费用按照下列规定支付", .member, "见义勇为人员参加工伤保险的，由工伤保险经办机构按照工伤保险规定支付", "见义勇为人员参加医疗保险的，由医疗保险经办机构按照医疗保险规定支付"⟩
theorem rule_9043f43d9c55_14 (e : Evidence) (i : Position) :
    review check_9043f43d9c55_14 e i = .listed ↔
    e.applies check_9043f43d9c55_14 i (words check_9043f43d9c55_14 i) = .yes ∧
    e.fact check_9043f43d9c55_14 i (words check_9043f43d9c55_14 i) = .yes :=
  positive_iff check_9043f43d9c55_14 e i
example : tests check_9043f43d9c55_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮南市停车场建设管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389105017a5052a70d1498
原文节选
第二十七条（节选）　机动车停放者应当遵守下列规定：（一）在允许停放的时段和区域有序停放车辆；（二）在收费停车场停放车辆的，按照规定支付停车服务费；
按引导语核对前两项义务
-/
def check_6c355f97f29f_27 : Rule :=
  ⟨"机动车停放者应当遵守下列规定", .must, "在允许停放的时段和区域有序停放车辆", "在收费停车场停放车辆的，按照规定支付停车服务费"⟩
theorem rule_6c355f97f29f_27 (e : Evidence) (i : Position) :
    review check_6c355f97f29f_27 e i = .fulfilled ↔
    e.applies check_6c355f97f29f_27 i (words check_6c355f97f29f_27 i) = .yes ∧
    e.fact check_6c355f97f29f_27 i (words check_6c355f97f29f_27 i) = .yes :=
  positive_iff check_6c355f97f29f_27 e i
example : tests check_6c355f97f29f_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《淮南市城市保障性住房条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016ed020fa7f2d7d
原文节选
第三十六条（节选）　违反本条例规定，弄虚作假骗取保障性住房或者货币补贴的，市房地产行政主管部门应当解除保障性住房合同或者货币补贴协议，收回保障性住房或者补贴资金，并按照下列情形分别予以处罚：（一）租赁保障性住房的，按照商品住房市场租赁价格补收租赁期间的租金，并按照补收租金的二倍处以罚款；（二）购买保障性住房的，按照商品住房市场租赁价格收取自合同签订之日起至搬迁之日期间的租金，并按照收取租金的三倍处以罚款；
按引导语核对前两项的归属
-/
def check_9e2aeb89dcff_36 : Rule :=
  ⟨"违反本条例规定，弄虚作假骗取保障性住房或者货币补贴的，市房地产行政主管部门应当解除保障性住房合同或者货币补贴协议，收回保障性住房或者补贴资金，并按照下列情形分别予以处罚", .member, "租赁保障性住房的，按照商品住房市场租赁价格补收租赁期间的租金，并按照补收租金的二倍处以罚款", "购买保障性住房的，按照商品住房市场租赁价格收取自合同签订之日起至搬迁之日期间的租金，并按照收取租金的三倍处以罚款"⟩
theorem rule_9e2aeb89dcff_36 (e : Evidence) (i : Position) :
    review check_9e2aeb89dcff_36 e i = .listed ↔
    e.applies check_9e2aeb89dcff_36 i (words check_9e2aeb89dcff_36 i) = .yes ∧
    e.fact check_9e2aeb89dcff_36 i (words check_9e2aeb89dcff_36 i) = .yes :=
  positive_iff check_9e2aeb89dcff_36 e i
example : tests check_9e2aeb89dcff_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮南市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0855ac0e4151c
原文节选
第八条（节选）　公民应当自觉遵守下列公共环境卫生文明行为规范：（一）不在禁止吸烟的公共场所吸烟；（二）不随地吐痰、便溺，不乱扔果皮、纸屑、烟蒂、饮料罐、口香糖、食物残渣、塑料袋等废弃物，不乱倒污水；
按引导语核对前两项的归属
-/
def check_8331c10064b1_8 : Rule :=
  ⟨"公民应当自觉遵守下列公共环境卫生文明行为规范", .member, "不在禁止吸烟的公共场所吸烟", "不随地吐痰、便溺，不乱扔果皮、纸屑、烟蒂、饮料罐、口香糖、食物残渣、塑料袋等废弃物，不乱倒污水"⟩
theorem rule_8331c10064b1_8 (e : Evidence) (i : Position) :
    review check_8331c10064b1_8 e i = .listed ↔
    e.applies check_8331c10064b1_8 i (words check_8331c10064b1_8 i) = .yes ∧
    e.fact check_8331c10064b1_8 i (words check_8331c10064b1_8 i) = .yes :=
  positive_iff check_8331c10064b1_8 e i
example : tests check_8331c10064b1_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮南市电梯安全管理条例》
https://flk.npc.gov.cn/detail?id=ff80818182fddabe01831c005d5660f0
原文节选
第十条（节选）　电梯使用单位是电梯使用安全的责任主体，按照下列规定予以确定:（一）新安装电梯未移交所有权人的，建设单位为使用单位；（二）电梯属于一个所有权人所有的，所有权人为使用单位；
按引导语核对前两项的归属
-/
def check_36bb9d6bc32e_10 : Rule :=
  ⟨"电梯使用单位是电梯使用安全的责任主体，按照下列规定予以确定", .member, "新安装电梯未移交所有权人的，建设单位为使用单位", "电梯属于一个所有权人所有的，所有权人为使用单位"⟩
theorem rule_36bb9d6bc32e_10 (e : Evidence) (i : Position) :
    review check_36bb9d6bc32e_10 e i = .listed ↔
    e.applies check_36bb9d6bc32e_10 i (words check_36bb9d6bc32e_10 i) = .yes ∧
    e.fact check_36bb9d6bc32e_10 i (words check_36bb9d6bc32e_10 i) = .yes :=
  positive_iff check_36bb9d6bc32e_10 e i
example : tests check_36bb9d6bc32e_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《淮南市道路交通安全管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d1dbf0116d
原文节选
第四十六条（节选）　发生道路交通事故后，车辆驾驶人有下列行为之一的，承担全部责任；但是，有证据证明对方当事人有过错的，可以减轻责任：（一）驾驶车辆离开现场的；（二）遗弃车辆离开现场或者报案后无正当理由离开现场未及时到达公安机关接受调查的；
按引导语核对前两项的归属
-/
def check_1310f342a142_46 : Rule :=
  ⟨"发生道路交通事故后，车辆驾驶人有下列行为之一的，承担全部责任；但是，有证据证明对方当事人有过错的，可以减轻责任", .member, "驾驶车辆离开现场的", "遗弃车辆离开现场或者报案后无正当理由离开现场未及时到达公安机关接受调查的"⟩
theorem rule_1310f342a142_46 (e : Evidence) (i : Position) :
    review check_1310f342a142_46 e i = .listed ↔
    e.applies check_1310f342a142_46 i (words check_1310f342a142_46 i) = .yes ∧
    e.fact check_1310f342a142_46 i (words check_1310f342a142_46 i) = .yes :=
  positive_iff check_1310f342a142_46 e i
example : tests check_1310f342a142_46 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
