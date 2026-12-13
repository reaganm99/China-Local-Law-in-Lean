import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第九条（节选）　学校应当加强对学生伤害事故的防范，并履行下列职责：（一）根据不同年龄的学生的认知能力、身心特点、民事行为能力，经常对学生进行必要的安全教育、心理健康教育、自我保护和自救知识教育，增强学生的安全意识，提高防范能力；（二）建立健全学校安全管理和伤害事故预防的组织机构、工作制度，落实学校安全管理和学生伤害事故的预防措施；
按引导语核对前两项义务
-/
def check_a34320c337fa_9 : Rule :=
  ⟨"学校应当加强对学生伤害事故的防范，并履行下列职责", .must, "根据不同年龄的学生的认知能力、身心特点、民事行为能力，经常对学生进行必要的安全教育、心理健康教育、自我保护和自救知识教育，增强学生的安全意识，提高防范能力", "建立健全学校安全管理和伤害事故预防的组织机构、工作制度，落实学校安全管理和学生伤害事故的预防措施"⟩
theorem rule_a34320c337fa_9 (e : Evidence) (i : Position) :
    review check_a34320c337fa_9 e i = .fulfilled ↔
    e.applies check_a34320c337fa_9 i (words check_a34320c337fa_9 i) = .yes ∧
    e.fact check_a34320c337fa_9 i (words check_a34320c337fa_9 i) = .yes :=
  positive_iff check_a34320c337fa_9 e i
example : tests check_a34320c337fa_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第十五条（节选）　因下列情形之一造成的学生伤害事故，学校应当承担相应的法律责任：（一）学校的安全管理制度有明显疏漏，或者管理混乱，存在重大安全隐患的；（二）学校的教育教学和生活设施、设备等不符合国家、地方的安全、卫生标准的；
按引导语核对前两项的归属
-/
def check_a34320c337fa_15 : Rule :=
  ⟨"因下列情形之一造成的学生伤害事故，学校应当承担相应的法律责任", .member, "学校的安全管理制度有明显疏漏，或者管理混乱，存在重大安全隐患的", "学校的教育教学和生活设施、设备等不符合国家、地方的安全、卫生标准的"⟩
theorem rule_a34320c337fa_15 (e : Evidence) (i : Position) :
    review check_a34320c337fa_15 e i = .listed ↔
    e.applies check_a34320c337fa_15 i (words check_a34320c337fa_15 i) = .yes ∧
    e.fact check_a34320c337fa_15 i (words check_a34320c337fa_15 i) = .yes :=
  positive_iff check_a34320c337fa_15 e i
example : tests check_a34320c337fa_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第十六条（节选）　法律、法规另有规定的，从其规定：（一）学生在自行上学、放学或者离校后又自行返校途中发生的；（二）学生在教育教学活动中或者在学校负有管理责任的范围内擅自离开期间发生，学校已尽到管理职责的；
按引导语核对前两项的归属
-/
def check_a34320c337fa_16 : Rule :=
  ⟨"法律、法规另有规定的，从其规定", .member, "学生在自行上学、放学或者离校后又自行返校途中发生的", "学生在教育教学活动中或者在学校负有管理责任的范围内擅自离开期间发生，学校已尽到管理职责的"⟩
theorem rule_a34320c337fa_16 (e : Evidence) (i : Position) :
    review check_a34320c337fa_16 e i = .listed ↔
    e.applies check_a34320c337fa_16 i (words check_a34320c337fa_16 i) = .yes ∧
    e.fact check_a34320c337fa_16 i (words check_a34320c337fa_16 i) = .yes :=
  positive_iff check_a34320c337fa_16 e i
example : tests check_a34320c337fa_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第十八条（节选）　因下列情形之一造成的学生伤害事故，学生或者其父母、其他监护人应当承担相应的法律责任：（一）学生违反法律、法规，违反社会公共行为准则、学校的规章制度、纪律，实施了按其年龄、认知能力应当知道具有危险或者可能危及他人人身安全的行为的；（二）学生行为具有危险性，学校已经告诫、制止，但学生不听劝阻、拒不改正的；
按引导语核对前两项的归属
-/
def check_a34320c337fa_18 : Rule :=
  ⟨"因下列情形之一造成的学生伤害事故，学生或者其父母、其他监护人应当承担相应的法律责任", .member, "学生违反法律、法规，违反社会公共行为准则、学校的规章制度、纪律，实施了按其年龄、认知能力应当知道具有危险或者可能危及他人人身安全的行为的", "学生行为具有危险性，学校已经告诫、制止，但学生不听劝阻、拒不改正的"⟩
theorem rule_a34320c337fa_18 (e : Evidence) (i : Position) :
    review check_a34320c337fa_18 e i = .listed ↔
    e.applies check_a34320c337fa_18 i (words check_a34320c337fa_18 i) = .yes ∧
    e.fact check_a34320c337fa_18 i (words check_a34320c337fa_18 i) = .yes :=
  positive_iff check_a34320c337fa_18 e i
example : tests check_a34320c337fa_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ca9e950b17
原文节选
第三十二条（节选）　学校及其教职员有下列情形之一的，由教育行政主管部门以及相关部门对直接负责的主管人员和其他直接责任人员给予行政处分；情节严重的，依照有关法律、法规的规定给予处罚：（一）未按照本条例规定履行职责，存在重大安全隐患的；（二）由于学校及其教职员的过错，造成学生伤害事故的；
按引导语核对前两项的归属
-/
def check_a34320c337fa_32 : Rule :=
  ⟨"学校及其教职员有下列情形之一的，由教育行政主管部门以及相关部门对直接负责的主管人员和其他直接责任人员给予行政处分；情节严重的，依照有关法律、法规的规定给予处罚", .member, "未按照本条例规定履行职责，存在重大安全隐患的", "由于学校及其教职员的过错，造成学生伤害事故的"⟩
theorem rule_a34320c337fa_32 (e : Evidence) (i : Position) :
    review check_a34320c337fa_32 e i = .listed ↔
    e.applies check_a34320c337fa_32 i (words check_a34320c337fa_32 i) = .yes ∧
    e.fact check_a34320c337fa_32 i (words check_a34320c337fa_32 i) = .yes :=
  positive_iff check_a34320c337fa_32 e i
example : tests check_a34320c337fa_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市乡村建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736dae018dc53651ce6eb0
原文节选
第十二条（节选）　村庄规划应当包含下列主要内容：（一）近、远期村庄发展目标，建设用地规模和各项约束性指标；（二）村域生态、生产、生活融合的空间发展格局，生态保护、产业发展、村庄建设的主要区域和村庄整体景观风貌特征；
按引导语核对前两项的归属
-/
def check_c2dd2bc45fb5_12 : Rule :=
  ⟨"村庄规划应当包含下列主要内容", .member, "近、远期村庄发展目标，建设用地规模和各项约束性指标", "村域生态、生产、生活融合的空间发展格局，生态保护、产业发展、村庄建设的主要区域和村庄整体景观风貌特征"⟩
theorem rule_c2dd2bc45fb5_12 (e : Evidence) (i : Position) :
    review check_c2dd2bc45fb5_12 e i = .listed ↔
    e.applies check_c2dd2bc45fb5_12 i (words check_c2dd2bc45fb5_12 i) = .yes ∧
    e.fact check_c2dd2bc45fb5_12 i (words check_c2dd2bc45fb5_12 i) = .yes :=
  positive_iff check_c2dd2bc45fb5_12 e i
example : tests check_c2dd2bc45fb5_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第四十五条（节选）　物业服务人应当在物业管理区域内显著位置向全体业主公告下列信息：（一）物业服务人营业执照、项目负责人基本情况、联系方式、物业服务投诉电话；（二）物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等；
按引导语核对前两项的归属
-/
def check_fe2ad679a073_45 : Rule :=
  ⟨"物业服务人应当在物业管理区域内显著位置向全体业主公告下列信息", .member, "物业服务人营业执照、项目负责人基本情况、联系方式、物业服务投诉电话", "物业服务合同约定的服务内容、服务标准、收费项目、收费标准、收费方式等"⟩
theorem rule_fe2ad679a073_45 (e : Evidence) (i : Position) :
    review check_fe2ad679a073_45 e i = .listed ↔
    e.applies check_fe2ad679a073_45 i (words check_fe2ad679a073_45 i) = .yes ∧
    e.fact check_fe2ad679a073_45 i (words check_fe2ad679a073_45 i) = .yes :=
  positive_iff check_fe2ad679a073_45 e i
example : tests check_fe2ad679a073_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市住宅区物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0a87150e287d
原文节选
第六十五条（节选）　物业管理区域内禁止下列行为：（一）擅自改变物业的规划用途；（二）损坏或者违法变动房屋结构；
按引导语核对前两项禁止事项
-/
def check_fe2ad679a073_65 : Rule :=
  ⟨"物业管理区域内禁止下列行为", .ban, "擅自改变物业的规划用途", "损坏或者违法变动房屋结构"⟩
theorem rule_fe2ad679a073_65 (e : Evidence) (i : Position) :
    review check_fe2ad679a073_65 e i = .prohibited ↔
    e.applies check_fe2ad679a073_65 i (words check_fe2ad679a073_65 i) = .yes ∧
    e.fact check_fe2ad679a073_65 i (words check_fe2ad679a073_65 i) = .yes :=
  positive_iff check_fe2ad679a073_65 e i
example : tests check_fe2ad679a073_65 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《苏州市内河交通安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c5d8c06805e2
原文节选
第三十九条（节选）　除法律、法规规定外，船舶发生内河交通事故，有下列行为之一的，由地方海事管理机构根据当事人的其他行为与交通事故之间的因果关系，认定其负同等以下责任的，应当负同等责任；认定其负同等责任的，应当负主要责任；认定其负主要责任的，应当负全部责任：（一）未持有合格有效的船员适任证书或者船舶证书；（二）发生事故后逃逸或者擅自离开事故现场；
按引导语核对前两项的归属
-/
def check_633b3e8c3d07_39 : Rule :=
  ⟨"除法律、法规规定外，船舶发生内河交通事故，有下列行为之一的，由地方海事管理机构根据当事人的其他行为与交通事故之间的因果关系，认定其负同等以下责任的，应当负同等责任；认定其负同等责任的，应当负主要责任；认定其负主要责任的，应当负全部责任", .member, "未持有合格有效的船员适任证书或者船舶证书", "发生事故后逃逸或者擅自离开事故现场"⟩
theorem rule_633b3e8c3d07_39 (e : Evidence) (i : Position) :
    review check_633b3e8c3d07_39 e i = .listed ↔
    e.applies check_633b3e8c3d07_39 i (words check_633b3e8c3d07_39 i) = .yes ∧
    e.fact check_633b3e8c3d07_39 i (words check_633b3e8c3d07_39 i) = .yes :=
  positive_iff check_633b3e8c3d07_39 e i
example : tests check_633b3e8c3d07_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018ca420dd965682
原文节选
第十二条（节选）　市容环卫责任区的责任要求：（一）保持市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放、乱停车辆等行为；（二）保持环境卫生整洁，无暴露垃圾、粪便、渣土、污水、污迹和废弃物等；
按引导语核对前两项的归属
-/
def check_de15729894bf_12 : Rule :=
  ⟨"市容环卫责任区的责任要求", .member, "保持市容整洁，无乱设摊、乱搭建、乱张贴、乱涂写、乱刻画、乱吊挂、乱堆放、乱停车辆等行为", "保持环境卫生整洁，无暴露垃圾、粪便、渣土、污水、污迹和废弃物等"⟩
theorem rule_de15729894bf_12 (e : Evidence) (i : Position) :
    review check_de15729894bf_12 e i = .listed ↔
    e.applies check_de15729894bf_12 i (words check_de15729894bf_12 i) = .yes ∧
    e.fact check_de15729894bf_12 i (words check_de15729894bf_12 i) = .yes :=
  positive_iff check_de15729894bf_12 e i
example : tests check_de15729894bf_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市安全生产条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf290195414601162524
原文节选
第二十一条（节选）　生产经营单位发包生产经营项目或者出租场所、设备的，应当依法具备相应的安全生产条件，并履行下列安全生产职责：（一）不得发包、出租给不具备安全生产条件或者相应资质的单位或者个人。（二）签订安全生产管理协议或者在承包、租赁合同中约定各自的安全生产管理职责。
按引导语核对前两项的归属
-/
def check_a9176b608e05_21 : Rule :=
  ⟨"生产经营单位发包生产经营项目或者出租场所、设备的，应当依法具备相应的安全生产条件，并履行下列安全生产职责", .member, "不得发包、出租给不具备安全生产条件或者相应资质的单位或者个人", "签订安全生产管理协议或者在承包、租赁合同中约定各自的安全生产管理职责"⟩
theorem rule_a9176b608e05_21 (e : Evidence) (i : Position) :
    review check_a9176b608e05_21 e i = .listed ↔
    e.applies check_a9176b608e05_21 i (words check_a9176b608e05_21 i) = .yes ∧
    e.fact check_a9176b608e05_21 i (words check_a9176b608e05_21 i) = .yes :=
  positive_iff check_a9176b608e05_21 e i
example : tests check_a9176b608e05_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市平安建设条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967bd5774f1ca4
原文节选
第四条（节选）　平安建设的主要任务是：（一）维护国家政治安全；（二）防范社会风险和调处化解矛盾纠纷；
按引导语核对前两项义务
-/
def check_9dab65973c46_4 : Rule :=
  ⟨"平安建设的主要任务是", .must, "维护国家政治安全", "防范社会风险和调处化解矛盾纠纷"⟩
theorem rule_9dab65973c46_4 (e : Evidence) (i : Position) :
    review check_9dab65973c46_4 e i = .fulfilled ↔
    e.applies check_9dab65973c46_4 i (words check_9dab65973c46_4 i) = .yes ∧
    e.fact check_9dab65973c46_4 i (words check_9dab65973c46_4 i) = .yes :=
  positive_iff check_9dab65973c46_4 e i
example : tests check_9dab65973c46_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《苏州市房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba64fa820601658a512b0b0e90
原文节选
第四十条（节选）　县级市（区）人民政府对经鉴定为停止使用、整体拆除的危险房屋，可以采取下列房屋使用安全应急抢险措施，任何单位和个人不得阻挠：（一）控制水、电、燃气和燃料的供应；（二）划定警示区域；
按引导语核对前两项的归属
-/
def check_5d58f81c4c83_40 : Rule :=
  ⟨"县级市（区）人民政府对经鉴定为停止使用、整体拆除的危险房屋，可以采取下列房屋使用安全应急抢险措施，任何单位和个人不得阻挠", .member, "控制水、电、燃气和燃料的供应", "划定警示区域"⟩
theorem rule_5d58f81c4c83_40 (e : Evidence) (i : Position) :
    review check_5d58f81c4c83_40 e i = .listed ↔
    e.applies check_5d58f81c4c83_40 i (words check_5d58f81c4c83_40 i) = .yes ∧
    e.fact check_5d58f81c4c83_40 i (words check_5d58f81c4c83_40 i) = .yes :=
  positive_iff check_5d58f81c4c83_40 e i
example : tests check_5d58f81c4c83_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a251b1fac225b
原文节选
第十七条（节选）　综合督导和专项督导的工作程序是：（一）确定督导项目，向被督导单位发出书面通知；（二）被督导单位自查自评，并在规定时间内上报自查自评报告；
按引导语核对前两项的归属
-/
def check_841d0bc83b42_17 : Rule :=
  ⟨"综合督导和专项督导的工作程序是", .member, "确定督导项目，向被督导单位发出书面通知", "被督导单位自查自评，并在规定时间内上报自查自评报告"⟩
theorem rule_841d0bc83b42_17 (e : Evidence) (i : Position) :
    review check_841d0bc83b42_17 e i = .listed ↔
    e.applies check_841d0bc83b42_17 i (words check_841d0bc83b42_17 i) = .yes ∧
    e.fact check_841d0bc83b42_17 i (words check_841d0bc83b42_17 i) = .yes :=
  positive_iff check_841d0bc83b42_17 e i
example : tests check_841d0bc83b42_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市数据条例》
https://flk.npc.gov.cn/detail?id=ff808181857bbb76018584f63d76114b
原文节选
第五十四条（节选）　数据处理者开展数据处理活动，应当履行以下义务，保障数据安全：（一）建立健全全流程数据安全管理制度和技术保护机制；（二）组织开展数据安全教育培训；
按引导语核对前两项义务
-/
def check_d4fabcc0b2f3_54 : Rule :=
  ⟨"数据处理者开展数据处理活动，应当履行以下义务，保障数据安全", .must, "建立健全全流程数据安全管理制度和技术保护机制", "组织开展数据安全教育培训"⟩
theorem rule_d4fabcc0b2f3_54 (e : Evidence) (i : Position) :
    review check_d4fabcc0b2f3_54 e i = .fulfilled ↔
    e.applies check_d4fabcc0b2f3_54 i (words check_d4fabcc0b2f3_54 i) = .yes ∧
    e.fact check_d4fabcc0b2f3_54 i (words check_d4fabcc0b2f3_54 i) = .yes :=
  positive_iff check_d4fabcc0b2f3_54 e i
example : tests check_d4fabcc0b2f3_54 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第二十三条（节选）　在公共场所秩序方面，重点治理下列不文明行为：（一）扰乱公共场所秩序，大声喧哗；（二）娱乐、健身、招揽顾客时违反环境噪声污染防治规定，产生噪声干扰他人正常生活、工作、学习；
按引导语核对前两项的归属
-/
def check_92cac1c3cecb_23 : Rule :=
  ⟨"在公共场所秩序方面，重点治理下列不文明行为", .member, "扰乱公共场所秩序，大声喧哗", "娱乐、健身、招揽顾客时违反环境噪声污染防治规定，产生噪声干扰他人正常生活、工作、学习"⟩
theorem rule_92cac1c3cecb_23 (e : Evidence) (i : Position) :
    review check_92cac1c3cecb_23 e i = .listed ↔
    e.applies check_92cac1c3cecb_23 i (words check_92cac1c3cecb_23 i) = .yes ∧
    e.fact check_92cac1c3cecb_23 i (words check_92cac1c3cecb_23 i) = .yes :=
  positive_iff check_92cac1c3cecb_23 e i
example : tests check_92cac1c3cecb_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第二十五条（节选）　在道路交通安全方面，重点治理下列不文明行为：（一）驾驶机动车时随意变道、穿插、超车、逆行、加塞抢行，不规范使用灯光，在禁止区域或者路段鸣喇叭，行经人行横道不礼让行人，非紧急情况时在应急车道行驶或者停车；（二）驾驶机动车时吸烟、以手持方式使用电子设备等妨碍安全驾驶；
按引导语核对前两项的归属
-/
def check_92cac1c3cecb_25 : Rule :=
  ⟨"在道路交通安全方面，重点治理下列不文明行为", .member, "驾驶机动车时随意变道、穿插、超车、逆行、加塞抢行，不规范使用灯光，在禁止区域或者路段鸣喇叭，行经人行横道不礼让行人，非紧急情况时在应急车道行驶或者停车", "驾驶机动车时吸烟、以手持方式使用电子设备等妨碍安全驾驶"⟩
theorem rule_92cac1c3cecb_25 (e : Evidence) (i : Position) :
    review check_92cac1c3cecb_25 e i = .listed ↔
    e.applies check_92cac1c3cecb_25 i (words check_92cac1c3cecb_25 i) = .yes ∧
    e.fact check_92cac1c3cecb_25 i (words check_92cac1c3cecb_25 i) = .yes :=
  positive_iff check_92cac1c3cecb_25 e i
example : tests check_92cac1c3cecb_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市文明行为促进条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017f000934b01590
原文节选
第二十八条（节选）　在城乡社区生活方面，重点治理下列不文明行为：（一）违反规定搭建建筑物、构筑物；（二）装饰装修时违反有关作业、作息时间和环境噪声污染防治等规定；
按引导语核对前两项的归属
-/
def check_92cac1c3cecb_28 : Rule :=
  ⟨"在城乡社区生活方面，重点治理下列不文明行为", .member, "违反规定搭建建筑物、构筑物", "装饰装修时违反有关作业、作息时间和环境噪声污染防治等规定"⟩
theorem rule_92cac1c3cecb_28 (e : Evidence) (i : Position) :
    review check_92cac1c3cecb_28 e i = .listed ↔
    e.applies check_92cac1c3cecb_28 i (words check_92cac1c3cecb_28 i) = .yes ∧
    e.fact check_92cac1c3cecb_28 i (words check_92cac1c3cecb_28 i) = .yes :=
  positive_iff check_92cac1c3cecb_28 e i
example : tests check_92cac1c3cecb_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市档案条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba617a3f5b0161c65f3dae05ff
原文节选
第四十二条（节选）　有下列行为之一的，由档案行政管理部门、有关主管部门责令限期改正；情节严重的，对单位直接负责的主管人员和其他直接责任人员依法给予行政处分：（一）未经批准擅自设立档案馆的；（二）未按照规定建立档案或者档案管理制度的；
按引导语核对前两项的归属
-/
def check_3bcc3d766935_42 : Rule :=
  ⟨"有下列行为之一的，由档案行政管理部门、有关主管部门责令限期改正；情节严重的，对单位直接负责的主管人员和其他直接责任人员依法给予行政处分", .member, "未经批准擅自设立档案馆的", "未按照规定建立档案或者档案管理制度的"⟩
theorem rule_3bcc3d766935_42 (e : Evidence) (i : Position) :
    review check_3bcc3d766935_42 e i = .listed ↔
    e.applies check_3bcc3d766935_42 i (words check_3bcc3d766935_42 i) = .yes ∧
    e.fact check_3bcc3d766935_42 i (words check_3bcc3d766935_42 i) = .yes :=
  positive_iff check_3bcc3d766935_42 e i
example : tests check_3bcc3d766935_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101703cc78828558f
原文节选
第十二条（节选）　精神卫生服务内容包括：（一）心理健康促进和精神障碍预防；（二）心理咨询和心理治疗；
按引导语核对前两项的归属
-/
def check_d5bf01dbb330_12 : Rule :=
  ⟨"精神卫生服务内容包括", .member, "心理健康促进和精神障碍预防", "心理咨询和心理治疗"⟩
theorem rule_d5bf01dbb330_12 (e : Evidence) (i : Position) :
    review check_d5bf01dbb330_12 e i = .listed ↔
    e.applies check_d5bf01dbb330_12 i (words check_d5bf01dbb330_12 i) = .yes ∧
    e.fact check_d5bf01dbb330_12 i (words check_d5bf01dbb330_12 i) = .yes :=
  positive_iff check_d5bf01dbb330_12 e i
example : tests check_d5bf01dbb330_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff80818182ee363f0182f1861af20604
原文节选
第四十条（节选）　在道路上发生仅造成车辆损失的交通事故，有下列情形之一的，不适用互联网在线处理，当事人应当保护现场并立即报警、等候处理：（一）机动车无号牌的；（二）机动车碰撞建筑物、公共设施或者其他设施的；
按引导语核对前两项的归属
-/
def check_8c99fac24514_40 : Rule :=
  ⟨"在道路上发生仅造成车辆损失的交通事故，有下列情形之一的，不适用互联网在线处理，当事人应当保护现场并立即报警、等候处理", .member, "机动车无号牌的", "机动车碰撞建筑物、公共设施或者其他设施的"⟩
theorem rule_8c99fac24514_40 (e : Evidence) (i : Position) :
    review check_8c99fac24514_40 e i = .listed ↔
    e.applies check_8c99fac24514_40 i (words check_8c99fac24514_40 i) = .yes ∧
    e.fact check_8c99fac24514_40 i (words check_8c99fac24514_40 i) = .yes :=
  positive_iff check_8c99fac24514_40 e i
example : tests check_8c99fac24514_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第二十二条（节选）　从事货运代理、配载经营的，应当具备下列条件：（一）有与其经营规模和功能相适应的固定营业场所。1．经营货运代理业务的，其营业用房面积不少于五十平方米。但进入货运交易市场经营的，其营业面积可以按照市场设施条件核定；2．经营货运配载业务的，其营业场所面积不少于五十平方米、仓储面积不少于一百平方米。但进入货运交易市场经营的，其营业面积及仓储面积可以按照市场设施条件核定。（二）有与其经营规模相适应的装卸、信息等设施、设备。
按引导语核对前两项义务
-/
def check_03489d847355_22 : Rule :=
  ⟨"从事货运代理、配载经营的，应当具备下列条件", .must, "有与其经营规模和功能相适应的固定营业场所。1．经营货运代理业务的，其营业用房面积不少于五十平方米。但进入货运交易市场经营的，其营业面积可以按照市场设施条件核定；2．经营货运配载业务的，其营业场所面积不少于五十平方米、仓储面积不少于一百平方米。但进入货运交易市场经营的，其营业面积及仓储面积可以按照市场设施条件核定", "有与其经营规模相适应的装卸、信息等设施、设备"⟩
theorem rule_03489d847355_22 (e : Evidence) (i : Position) :
    review check_03489d847355_22 e i = .fulfilled ↔
    e.applies check_03489d847355_22 i (words check_03489d847355_22 i) = .yes ∧
    e.fact check_03489d847355_22 i (words check_03489d847355_22 i) = .yes :=
  positive_iff check_03489d847355_22 e i
example : tests check_03489d847355_22 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《苏州市道路运输条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f0161c6564c4d05e9
原文节选
第二十八条（节选）　从事汽车租赁经营的，应当向道路运输管理机构申请办理行政许可手续，租赁车辆应当使用道路运输管理机构统一制发的道路运输证件，并具备下列条件：（一）具备企业法人资格；（二）自有十辆以上客车，每辆座位数九座以下；
按引导语核对前两项义务
-/
def check_03489d847355_28 : Rule :=
  ⟨"从事汽车租赁经营的，应当向道路运输管理机构申请办理行政许可手续，租赁车辆应当使用道路运输管理机构统一制发的道路运输证件，并具备下列条件", .must, "具备企业法人资格", "自有十辆以上客车，每辆座位数九座以下"⟩
theorem rule_03489d847355_28 (e : Evidence) (i : Position) :
    review check_03489d847355_28 e i = .fulfilled ↔
    e.applies check_03489d847355_28 i (words check_03489d847355_28 i) = .yes ∧
    e.fact check_03489d847355_28 i (words check_03489d847355_28 i) = .yes :=
  positive_iff check_03489d847355_28 e i
example : tests check_03489d847355_28 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
