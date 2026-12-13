import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《湖北省人民代表大会及其常务委员会立法条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb3c3018a21b8bebf1229
原文节选
第六十三条（节选）　常务委员会认为报请批准的地方性法规同省人民政府的规章之间相互抵触的，可以根据情况作如下处理：（一）认为省人民政府的规章不适当的，可以批准报请批准的地方性法规；同时根据情况可以撤销省人民政府的规章或者责成省人民政府予以修改。（二）认为报请批准的地方性法规不适当的，但同宪法、法律、行政法规和本省地方性法规不相抵触的，可以在批准时提出修改意见，制定机关应当根据修改意见进行修改后公布。
按引导语核对前两项的归属
-/
def check_52bf21deac90_63 : Rule :=
  ⟨"常务委员会认为报请批准的地方性法规同省人民政府的规章之间相互抵触的，可以根据情况作如下处理", .member, "认为省人民政府的规章不适当的，可以批准报请批准的地方性法规；同时根据情况可以撤销省人民政府的规章或者责成省人民政府予以修改", "认为报请批准的地方性法规不适当的，但同宪法、法律、行政法规和本省地方性法规不相抵触的，可以在批准时提出修改意见，制定机关应当根据修改意见进行修改后公布"⟩
theorem rule_52bf21deac90_63 (e : Evidence) (i : Position) :
    review check_52bf21deac90_63 e i = .listed ↔
    e.applies check_52bf21deac90_63 i (words check_52bf21deac90_63 i) = .yes ∧
    e.fact check_52bf21deac90_63 i (words check_52bf21deac90_63 i) = .yes :=
  positive_iff check_52bf21deac90_63 e i
example : tests check_52bf21deac90_63 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省企业国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817b826c87017b86f076b6094d
原文节选
第五十五条（节选）　国有独资企业、国有独资公司、国有资本控股公司的管理者有下列行为之一，造成国有资产损失的，除依法承担赔偿责任外，履行出资人职责的机构应当对管理权限内的相关责任人扣发绩效薪金（奖金）或者予以处分，并视情节依法给予不得担任国有独资企业、国有独资公司、国有资本控股公司管理者的限制；对管理权限以外的责任人，由履行出资人职责的机构向相关部门提出处理建议：（一）利用职权收受贿赂或者取得其他非法收入和不当利益的；（二）侵占、挪用企业资产的；
按引导语核对前两项的归属
-/
def check_1607f82761db_55 : Rule :=
  ⟨"国有独资企业、国有独资公司、国有资本控股公司的管理者有下列行为之一，造成国有资产损失的，除依法承担赔偿责任外，履行出资人职责的机构应当对管理权限内的相关责任人扣发绩效薪金（奖金）或者予以处分，并视情节依法给予不得担任国有独资企业、国有独资公司、国有资本控股公司管理者的限制；对管理权限以外的责任人，由履行出资人职责的机构向相关部门提出处理建议", .member, "利用职权收受贿赂或者取得其他非法收入和不当利益的", "侵占、挪用企业资产的"⟩
theorem rule_1607f82761db_55 (e : Evidence) (i : Position) :
    review check_1607f82761db_55 e i = .listed ↔
    e.applies check_1607f82761db_55 i (words check_1607f82761db_55 i) = .yes ∧
    e.fact check_1607f82761db_55 i (words check_1607f82761db_55 i) = .yes :=
  positive_iff check_1607f82761db_55 e i
example : tests check_1607f82761db_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省企业负担监督条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612805477546e5
原文节选
第七条（节选）　下列涉及企业负担的事项，应当有法定依据；没有依据的，予以监督纠正：（一）涉及企业的行政事业性收费，以法律、法规、国务院及其财政、物价部门以及省人民政府的规定为依据，省人民政府所属工作部门和市、州、县（区）人民政府及其所属工作部门、乡（镇）人民政府无权自行设立；（二）涉及向企业收取的政府性基金，以法律、行政法规、国务院及其财政部门的规定为依据，地方各级人民政府及其所属工作部门无权自行设立；
按引导语核对前两项的归属
-/
def check_26ab622a738a_7 : Rule :=
  ⟨"下列涉及企业负担的事项，应当有法定依据；没有依据的，予以监督纠正", .member, "涉及企业的行政事业性收费，以法律、法规、国务院及其财政、物价部门以及省人民政府的规定为依据，省人民政府所属工作部门和市、州、县（区）人民政府及其所属工作部门、乡（镇）人民政府无权自行设立", "涉及向企业收取的政府性基金，以法律、行政法规、国务院及其财政部门的规定为依据，地方各级人民政府及其所属工作部门无权自行设立"⟩
theorem rule_26ab622a738a_7 (e : Evidence) (i : Position) :
    review check_26ab622a738a_7 e i = .listed ↔
    e.applies check_26ab622a738a_7 i (words check_26ab622a738a_7 i) = .yes ∧
    e.fact check_26ab622a738a_7 i (words check_26ab622a738a_7 i) = .yes :=
  positive_iff check_26ab622a738a_7 e i
example : tests check_26ab622a738a_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省全面深化改革促进条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128044aff45e9
原文节选
第三十八条（节选）　改革工作未达到预期效果或者已造成一定负面影响和损失，但同时符合以下情形的，全面深化改革领导机构、主管机关或者上级主管部门对有关单位和个人不作负面评价，不追究有关人员的责任：（一）改革方案的制定和实施不违反法律、法规有关规定的；（二）相关人员已经履行了勤勉尽责义务的；
按引导语核对前两项的归属
-/
def check_48e33b1633c8_38 : Rule :=
  ⟨"改革工作未达到预期效果或者已造成一定负面影响和损失，但同时符合以下情形的，全面深化改革领导机构、主管机关或者上级主管部门对有关单位和个人不作负面评价，不追究有关人员的责任", .member, "改革方案的制定和实施不违反法律、法规有关规定的", "相关人员已经履行了勤勉尽责义务的"⟩
theorem rule_48e33b1633c8_38 (e : Evidence) (i : Position) :
    review check_48e33b1633c8_38 e i = .listed ↔
    e.applies check_48e33b1633c8_38 i (words check_48e33b1633c8_38 i) = .yes ∧
    e.fact check_48e33b1633c8_38 i (words check_48e33b1633c8_38 i) = .yes :=
  positive_iff check_48e33b1633c8_38 e i
example : tests check_48e33b1633c8_38 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省公共图书馆条例》
https://flk.npc.gov.cn/detail?id=ff8081818364d90301840cba12317ed1
原文节选
第四十七条（节选）　公共图书馆及其工作人员有下列行为之一的，由文化主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）违反第二十四条规定，未按照国家有关规定处置馆藏文献信息的；（二）违反第二十五条规定，未建立安全管理制度、落实安全措施的；
按引导语核对前两项的归属
-/
def check_50741d75a530_47 : Rule :=
  ⟨"公共图书馆及其工作人员有下列行为之一的，由文化主管部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "违反第二十四条规定，未按照国家有关规定处置馆藏文献信息的", "违反第二十五条规定，未建立安全管理制度、落实安全措施的"⟩
theorem rule_50741d75a530_47 (e : Evidence) (i : Position) :
    review check_50741d75a530_47 e i = .listed ↔
    e.applies check_50741d75a530_47 i (words check_50741d75a530_47 i) = .yes ∧
    e.fact check_50741d75a530_47 i (words check_50741d75a530_47 i) = .yes :=
  positive_iff check_50741d75a530_47 e i
example : tests check_50741d75a530_47 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省县乡两级人民代表大会代表选举实施细则》
https://flk.npc.gov.cn/detail?id=ff808181791bc99d01795f7cd4881f04
原文节选
第二十三条（节选）　下列人员应当登记，依法准予行使选举权利：（一）被判处有期徒刑、拘役而没有附加剥夺政治权利的；（二）被判处管制而没有附加剥夺政治权利的；
按引导语核对前两项的归属
-/
def check_1baae04b3e56_23 : Rule :=
  ⟨"下列人员应当登记，依法准予行使选举权利", .member, "被判处有期徒刑、拘役而没有附加剥夺政治权利的", "被判处管制而没有附加剥夺政治权利的"⟩
theorem rule_1baae04b3e56_23 (e : Evidence) (i : Position) :
    review check_1baae04b3e56_23 e i = .listed ↔
    e.applies check_1baae04b3e56_23 i (words check_1baae04b3e56_23 i) = .yes ∧
    e.fact check_1baae04b3e56_23 i (words check_1baae04b3e56_23 i) = .yes :=
  positive_iff check_1baae04b3e56_23 e i
example : tests check_1baae04b3e56_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省司法鉴定条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016cb867ecbd0f4c
原文节选
第五十六条（节选）　司法鉴定人有下列情形之一的，由省人民政府司法行政部门给予警告，并责令改正；情节严重的，给予停止从事司法鉴定业务一个月以上三个月以下的处罚：（一）超出登记的业务范围从事司法鉴定业务的；（二）同时在两个以上司法鉴定机构从事司法鉴定业务的；
按引导语核对前两项的归属
-/
def check_8d9affa2c75a_56 : Rule :=
  ⟨"司法鉴定人有下列情形之一的，由省人民政府司法行政部门给予警告，并责令改正；情节严重的，给予停止从事司法鉴定业务一个月以上三个月以下的处罚", .member, "超出登记的业务范围从事司法鉴定业务的", "同时在两个以上司法鉴定机构从事司法鉴定业务的"⟩
theorem rule_8d9affa2c75a_56 (e : Evidence) (i : Position) :
    review check_8d9affa2c75a_56 e i = .listed ↔
    e.applies check_8d9affa2c75a_56 i (words check_8d9affa2c75a_56 i) = .yes ∧
    e.fact check_8d9affa2c75a_56 i (words check_8d9affa2c75a_56 i) = .yes :=
  positive_iff check_8d9affa2c75a_56 e i
example : tests check_8d9affa2c75a_56 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第十四条（节选）　对规范性文件进行审查，发现规范性文件存在下列不合法情形之一的，应当提出意见：（一）不符合宪法规定、宪法原则或者宪法精神的；（二）超越法定权限的；
按引导语核对前两项的归属
-/
def check_062169a98956_14 : Rule :=
  ⟨"对规范性文件进行审查，发现规范性文件存在下列不合法情形之一的，应当提出意见", .member, "不符合宪法规定、宪法原则或者宪法精神的", "超越法定权限的"⟩
theorem rule_062169a98956_14 (e : Evidence) (i : Position) :
    review check_062169a98956_14 e i = .listed ↔
    e.applies check_062169a98956_14 i (words check_062169a98956_14 i) = .yes ∧
    e.fact check_062169a98956_14 i (words check_062169a98956_14 i) = .yes :=
  positive_iff check_062169a98956_14 e i
example : tests check_062169a98956_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601941b8b4dd17aa8
原文节选
第十五条（节选）　对规范性文件进行审查，发现规范性文件存在下列明显不适当情形之一的，应当提出意见：（一）违背社会主义核心价值观和公序良俗的；（二）采取的措施与其目的不符合比例原则的；
按引导语核对前两项的归属
-/
def check_062169a98956_15 : Rule :=
  ⟨"对规范性文件进行审查，发现规范性文件存在下列明显不适当情形之一的，应当提出意见", .member, "违背社会主义核心价值观和公序良俗的", "采取的措施与其目的不符合比例原则的"⟩
theorem rule_062169a98956_15 (e : Evidence) (i : Position) :
    review check_062169a98956_15 e i = .listed ↔
    e.applies check_062169a98956_15 i (words check_062169a98956_15 i) = .yes ∧
    e.fact check_062169a98956_15 i (words check_062169a98956_15 i) = .yes :=
  positive_iff check_062169a98956_15 e i
example : tests check_062169a98956_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省土地管理实施办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857485c1698
原文节选
第二十五条（节选）　除按照《土地管理法》的规定应当报经国务院批准的征地外，征收下列土地由省人民政府批准：（一）35公顷以下的耕地（基本农田除外）；（二）70公顷以下的其他土地。
按引导语核对前两项的归属
-/
def check_4631bcea6ac5_25 : Rule :=
  ⟨"除按照《土地管理法》的规定应当报经国务院批准的征地外，征收下列土地由省人民政府批准", .member, "35公顷以下的耕地（基本农田除外）", "70公顷以下的其他土地"⟩
theorem rule_4631bcea6ac5_25 (e : Evidence) (i : Position) :
    review check_4631bcea6ac5_25 e i = .listed ↔
    e.applies check_4631bcea6ac5_25 i (words check_4631bcea6ac5_25 i) = .yes ∧
    e.fact check_4631bcea6ac5_25 i (words check_4631bcea6ac5_25 i) = .yes :=
  positive_iff check_4631bcea6ac5_25 e i
example : tests check_4631bcea6ac5_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8080816facb59c016fb295a9350cc4
原文节选
第十六条（节选）　负有土壤污染防治监督管理职责的部门进行监督检查，有权采取下列措施，任何单位和个人不得拒绝或者阻碍：（一）进入可能造成污染的场所实施现场检查，向有关单位和个人了解情况，查阅、复制有关文件资料；（二）责令立即消除或者限期消除土壤污染事故隐患；
按引导语核对前两项的归属
-/
def check_b306c911ce54_16 : Rule :=
  ⟨"负有土壤污染防治监督管理职责的部门进行监督检查，有权采取下列措施，任何单位和个人不得拒绝或者阻碍", .member, "进入可能造成污染的场所实施现场检查，向有关单位和个人了解情况，查阅、复制有关文件资料", "责令立即消除或者限期消除土壤污染事故隐患"⟩
theorem rule_b306c911ce54_16 (e : Evidence) (i : Position) :
    review check_b306c911ce54_16 e i = .listed ↔
    e.applies check_b306c911ce54_16 i (words check_b306c911ce54_16 i) = .yes ∧
    e.fact check_b306c911ce54_16 i (words check_b306c911ce54_16 i) = .yes :=
  positive_iff check_b306c911ce54_16 e i
example : tests check_b306c911ce54_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第七十二条（节选）　在重污染天气时段和区域，县级以上人民政府应当依据重污染天气的预警等级，及时启动应急预案，根据需要可以采取下列应急措施：（一）责令有关排污单位停产、限产或者错峰生产；（二）限制燃油机动车船行驶和非道路移动机械使用；
按引导语核对前两项的归属
-/
def check_5be3f7717b57_72 : Rule :=
  ⟨"在重污染天气时段和区域，县级以上人民政府应当依据重污染天气的预警等级，及时启动应急预案，根据需要可以采取下列应急措施", .member, "责令有关排污单位停产、限产或者错峰生产", "限制燃油机动车船行驶和非道路移动机械使用"⟩
theorem rule_5be3f7717b57_72 (e : Evidence) (i : Position) :
    review check_5be3f7717b57_72 e i = .listed ↔
    e.applies check_5be3f7717b57_72 i (words check_5be3f7717b57_72 i) = .yes ∧
    e.fact check_5be3f7717b57_72 i (words check_5be3f7717b57_72 i) = .yes :=
  positive_iff check_5be3f7717b57_72 e i
example : tests check_5be3f7717b57_72 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040cff0e77d93
原文节选
第八十六条（节选）　违反本条例第四十四条第一款、第二款，按照下列规定予以处罚：（一）在用机动车排放明显可见黑烟的，由公安机关交通管理部门暂扣车辆行驶证，责令限期改正，可以处200元以上1千元以下罚款；经排放检验合格的，发还车辆行驶证；（二）在用机动船舶不符合规定标准排放大气污染物或者排放明显可见黑烟的，由交通运输主管部门责令限期改正，处每艘5千元罚款。
按引导语核对前两项的归属
-/
def check_5be3f7717b57_86 : Rule :=
  ⟨"违反本条例第四十四条第一款、第二款，按照下列规定予以处罚", .member, "在用机动车排放明显可见黑烟的，由公安机关交通管理部门暂扣车辆行驶证，责令限期改正，可以处200元以上1千元以下罚款；经排放检验合格的，发还车辆行驶证", "在用机动船舶不符合规定标准排放大气污染物或者排放明显可见黑烟的，由交通运输主管部门责令限期改正，处每艘5千元罚款"⟩
theorem rule_5be3f7717b57_86 (e : Evidence) (i : Position) :
    review check_5be3f7717b57_86 e i = .listed ↔
    e.applies check_5be3f7717b57_86 i (words check_5be3f7717b57_86 i) = .yes ∧
    e.fact check_5be3f7717b57_86 i (words check_5be3f7717b57_86 i) = .yes :=
  positive_iff check_5be3f7717b57_86 e i
example : tests check_5be3f7717b57_86 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816f21a161016f36af1032636f
原文节选
第四十五条（节选）　涉及宗教内容的出版物和互联网宗教信息服务，应当符合有关法律、法规、规章的规定，并不得含有以下内容：（一）破坏信教公民与不信教公民和睦相处的；（二）破坏不同宗教之间和睦以及宗教内部和睦的；
按引导语核对前两项的归属
-/
def check_eb60720ae008_45 : Rule :=
  ⟨"涉及宗教内容的出版物和互联网宗教信息服务，应当符合有关法律、法规、规章的规定，并不得含有以下内容", .member, "破坏信教公民与不信教公民和睦相处的", "破坏不同宗教之间和睦以及宗教内部和睦的"⟩
theorem rule_eb60720ae008_45 (e : Evidence) (i : Position) :
    review check_eb60720ae008_45 e i = .listed ↔
    e.applies check_eb60720ae008_45 i (words check_eb60720ae008_45 i) = .yes ∧
    e.fact check_eb60720ae008_45 i (words check_eb60720ae008_45 i) = .yes :=
  positive_iff check_eb60720ae008_45 e i
example : tests check_eb60720ae008_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省实施《中华人民共和国广告法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e9dcef0dee
原文节选
第十一条（节选）　医疗广告不得含有下列内容：（一）含有不科学的表示功效的断言或者保证的；（二）宣传治愈率、有效率等诊疗效果的；
按引导语核对前两项禁止事项
-/
def check_926344260f0c_11 : Rule :=
  ⟨"医疗广告不得含有下列内容", .ban, "含有不科学的表示功效的断言或者保证的", "宣传治愈率、有效率等诊疗效果的"⟩
theorem rule_926344260f0c_11 (e : Evidence) (i : Position) :
    review check_926344260f0c_11 e i = .prohibited ↔
    e.applies check_926344260f0c_11 i (words check_926344260f0c_11 i) = .yes ∧
    e.fact check_926344260f0c_11 i (words check_926344260f0c_11 i) = .yes :=
  positive_iff check_926344260f0c_11 e i
example : tests check_926344260f0c_11 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《湖北省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a0181610f0d90021b
原文节选
第十九条（节选）　医疗保健机构对婴幼儿开展如下保健工作：（一）对新生儿进行登记，建立儿童保健手册。对早产儿以及有急重病症的新生儿进行重点监护。（二）开展新生儿先天性甲状腺功能低下和苯丙酮尿症等疾病的筛查，并提出医学意见。开展小儿营养不良等常见病和多发病的防治工作，提供有关保健服务。
按引导语核对前两项的归属
-/
def check_55aa4e3a1c75_19 : Rule :=
  ⟨"医疗保健机构对婴幼儿开展如下保健工作", .member, "对新生儿进行登记，建立儿童保健手册。对早产儿以及有急重病症的新生儿进行重点监护", "开展新生儿先天性甲状腺功能低下和苯丙酮尿症等疾病的筛查，并提出医学意见。开展小儿营养不良等常见病和多发病的防治工作，提供有关保健服务"⟩
theorem rule_55aa4e3a1c75_19 (e : Evidence) (i : Position) :
    review check_55aa4e3a1c75_19 e i = .listed ↔
    e.applies check_55aa4e3a1c75_19 i (words check_55aa4e3a1c75_19 i) = .yes ∧
    e.fact check_55aa4e3a1c75_19 i (words check_55aa4e3a1c75_19 i) = .yes :=
  positive_iff check_55aa4e3a1c75_19 e i
example : tests check_55aa4e3a1c75_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文节选
第十六条（节选）　无偿献血者或配偶或直系亲属可凭《无偿献血证》和《居民身份证》按下列规定用血：（一）无偿献血一次的，免费享用等量的医疗用血；（二）无偿献血累计六百毫升以上的，免费享用三倍量的医疗用血；
按引导语核对前两项的归属
-/
def check_464f23542bda_16 : Rule :=
  ⟨"无偿献血者或配偶或直系亲属可凭《无偿献血证》和《居民身份证》按下列规定用血", .member, "无偿献血一次的，免费享用等量的医疗用血", "无偿献血累计六百毫升以上的，免费享用三倍量的医疗用血"⟩
theorem rule_464f23542bda_16 (e : Evidence) (i : Position) :
    review check_464f23542bda_16 e i = .listed ↔
    e.applies check_464f23542bda_16 i (words check_464f23542bda_16 i) = .yes ∧
    e.fact check_464f23542bda_16 i (words check_464f23542bda_16 i) = .yes :=
  positive_iff check_464f23542bda_16 e i
example : tests check_464f23542bda_16 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省实施《中华人民共和国献血法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f9d00d3a92
原文节选
第十八条（节选）　符合下列情形之一的，由县以上人民政府或者卫生行政部门和红十字会依照国家规定给予表彰和奖励：（一）个人无偿献血累计四千毫升以上的；（二）单位或街道办事处、乡（镇）人民政府，连续三年超额完成献血计划的；
按引导语核对前两项的归属
-/
def check_464f23542bda_18 : Rule :=
  ⟨"符合下列情形之一的，由县以上人民政府或者卫生行政部门和红十字会依照国家规定给予表彰和奖励", .member, "个人无偿献血累计四千毫升以上的", "单位或街道办事处、乡（镇）人民政府，连续三年超额完成献血计划的"⟩
theorem rule_464f23542bda_18 (e : Evidence) (i : Position) :
    review check_464f23542bda_18 e i = .listed ↔
    e.applies check_464f23542bda_18 i (words check_464f23542bda_18 i) = .yes ∧
    e.fact check_464f23542bda_18 i (words check_464f23542bda_18 i) = .yes :=
  positive_iff check_464f23542bda_18 e i
example : tests check_464f23542bda_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第六十九条（节选）　机动车驾驶人驾驶机动车有下列行为之一的，处警告或者100元罚款：（一）违反禁令标志、禁止标线指示的；（二）遇前方机动车排队等候或者缓慢行驶时，从前方车辆两侧穿插或者超越行驶的；
按引导语核对前两项的归属
-/
def check_c95c89e21102_69 : Rule :=
  ⟨"机动车驾驶人驾驶机动车有下列行为之一的，处警告或者100元罚款", .member, "违反禁令标志、禁止标线指示的", "遇前方机动车排队等候或者缓慢行驶时，从前方车辆两侧穿插或者超越行驶的"⟩
theorem rule_c95c89e21102_69 (e : Evidence) (i : Position) :
    review check_c95c89e21102_69 e i = .listed ↔
    e.applies check_c95c89e21102_69 i (words check_c95c89e21102_69 i) = .yes ∧
    e.fact check_c95c89e21102_69 i (words check_c95c89e21102_69 i) = .yes :=
  positive_iff check_c95c89e21102_69 e i
example : tests check_c95c89e21102_69 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb0e71832540d
原文节选
第七十五条（节选）　有下列行为之一的，由公安机关交通管理部门对相关责任人员处500元以上1千元以下罚款；情节严重的，处2千元以下罚款：（一）未取得机动车驾驶证或者机动车驾驶证被吊销、暂扣的人驾驶机动车的；（二）将机动车交由未取得机动车驾驶证或者机动车驾驶证被吊销、暂扣的人驾驶的；
按引导语核对前两项的归属
-/
def check_c95c89e21102_75 : Rule :=
  ⟨"有下列行为之一的，由公安机关交通管理部门对相关责任人员处500元以上1千元以下罚款；情节严重的，处2千元以下罚款", .member, "未取得机动车驾驶证或者机动车驾驶证被吊销、暂扣的人驾驶机动车的", "将机动车交由未取得机动车驾驶证或者机动车驾驶证被吊销、暂扣的人驾驶的"⟩
theorem rule_c95c89e21102_75 (e : Evidence) (i : Position) :
    review check_c95c89e21102_75 e i = .listed ↔
    e.applies check_c95c89e21102_75 i (words check_c95c89e21102_75 i) = .yes ∧
    e.fact check_c95c89e21102_75 i (words check_c95c89e21102_75 i) = .yes :=
  positive_iff check_c95c89e21102_75 e i
example : tests check_c95c89e21102_75 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286147e02062
原文节选
第十四条（节选）　集会、游行、示威的参加人，必须遵守下列规定：（一）按照许可的目的、方式、标语、口号、起止时间、地点、路线及其他事项进行；（二）游行、示威应沿道路中心线右侧行进，服从人民警察指挥；
按引导语核对前两项义务
-/
def check_f5ce9bba9c43_14 : Rule :=
  ⟨"集会、游行、示威的参加人，必须遵守下列规定", .must, "按照许可的目的、方式、标语、口号、起止时间、地点、路线及其他事项进行", "游行、示威应沿道路中心线右侧行进，服从人民警察指挥"⟩
theorem rule_f5ce9bba9c43_14 (e : Evidence) (i : Position) :
    review check_f5ce9bba9c43_14 e i = .fulfilled ↔
    e.applies check_f5ce9bba9c43_14 i (words check_f5ce9bba9c43_14 i) = .yes ∧
    e.fact check_f5ce9bba9c43_14 i (words check_f5ce9bba9c43_14 i) = .yes :=
  positive_iff check_f5ce9bba9c43_14 e i
example : tests check_f5ce9bba9c43_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第四条（节选）　平安建设的主要任务是：（一）维护国家政治安全；（二）健全矛盾纠纷预防化解综合机制，防范各类风险；
按引导语核对前两项义务
-/
def check_1f657c3caf6d_4 : Rule :=
  ⟨"平安建设的主要任务是", .must, "维护国家政治安全", "健全矛盾纠纷预防化解综合机制，防范各类风险"⟩
theorem rule_1f657c3caf6d_4 (e : Evidence) (i : Position) :
    review check_1f657c3caf6d_4 e i = .fulfilled ↔
    e.applies check_1f657c3caf6d_4 i (words check_1f657c3caf6d_4 i) = .yes ∧
    e.fact check_1f657c3caf6d_4 i (words check_1f657c3caf6d_4 i) = .yes :=
  positive_iff check_1f657c3caf6d_4 e i
example : tests check_1f657c3caf6d_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湖北省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018ee5e4030c3881
原文节选
第五十一条（节选）　各级平安建设主管机关发现有关地方、部门和单位有下列情形之一的，可以采取通报、约谈、挂牌督办等形式进行督导，责令限期整改；逾期不整改、未按期完成整改目标或者存在其他严重情节的，由有权机关对负有责任的领导人员和直接责任人员按照国家和省有关规定予以处理：（一）未落实平安建设工作措施，基层基础工作薄弱，致使社会治安秩序混乱的；（二）发生特别重大或者在较短时间内连续发生重大群体性事件、刑事案件、公共安全事件的；
按引导语核对前两项的归属
-/
def check_1f657c3caf6d_51 : Rule :=
  ⟨"各级平安建设主管机关发现有关地方、部门和单位有下列情形之一的，可以采取通报、约谈、挂牌督办等形式进行督导，责令限期整改；逾期不整改、未按期完成整改目标或者存在其他严重情节的，由有权机关对负有责任的领导人员和直接责任人员按照国家和省有关规定予以处理", .member, "未落实平安建设工作措施，基层基础工作薄弱，致使社会治安秩序混乱的", "发生特别重大或者在较短时间内连续发生重大群体性事件、刑事案件、公共安全事件的"⟩
theorem rule_1f657c3caf6d_51 (e : Evidence) (i : Position) :
    review check_1f657c3caf6d_51 e i = .listed ↔
    e.applies check_1f657c3caf6d_51 i (words check_1f657c3caf6d_51 i) = .yes ∧
    e.fact check_1f657c3caf6d_51 i (words check_1f657c3caf6d_51 i) = .yes :=
  positive_iff check_1f657c3caf6d_51 e i
example : tests check_1f657c3caf6d_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省广播电视条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a016486b0d90501e2
原文节选
第二十八条（节选）　任何单位和个人不得制作、播放含有下列内容的节目：（一）危害国家统一、主权和领土完整的；（二）泄露国家秘密，危害国家安全，损害国家荣誉和利益的；
按引导语核对前两项禁止事项
-/
def check_361ff688f952_28 : Rule :=
  ⟨"任何单位和个人不得制作、播放含有下列内容的节目", .ban, "危害国家统一、主权和领土完整的", "泄露国家秘密，危害国家安全，损害国家荣誉和利益的"⟩
theorem rule_361ff688f952_28 (e : Evidence) (i : Position) :
    review check_361ff688f952_28 e i = .prohibited ↔
    e.applies check_361ff688f952_28 i (words check_361ff688f952_28 i) = .yes ∧
    e.fact check_361ff688f952_28 i (words check_361ff688f952_28 i) = .yes :=
  positive_iff check_361ff688f952_28 e i
example : tests check_361ff688f952_28 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《湖北省开发区条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040d2dc907dca
原文节选
第四十四条（节选）　开发区内进行的创新活动，未能达到预期效果或者造成一定损失，但同时符合以下情形的，免予追究相关人员的责任，对其不进行负面评价：（一）创新活动不违反法律、法规规定；（二）创新活动符合决策程序；
按引导语核对前两项的归属
-/
def check_6bc1d3a5fdd7_44 : Rule :=
  ⟨"开发区内进行的创新活动，未能达到预期效果或者造成一定损失，但同时符合以下情形的，免予追究相关人员的责任，对其不进行负面评价", .member, "创新活动不违反法律、法规规定", "创新活动符合决策程序"⟩
theorem rule_6bc1d3a5fdd7_44 (e : Evidence) (i : Position) :
    review check_6bc1d3a5fdd7_44 e i = .listed ↔
    e.applies check_6bc1d3a5fdd7_44 i (words check_6bc1d3a5fdd7_44 i) = .yes ∧
    e.fact check_6bc1d3a5fdd7_44 i (words check_6bc1d3a5fdd7_44 i) = .yes :=
  positive_iff check_6bc1d3a5fdd7_44 e i
example : tests check_6bc1d3a5fdd7_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d84b9c457106d
原文节选
第五十一条（节选）　国家工作人员在征兵工作中，有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）贪污贿赂的；（二）滥用职权或者玩忽职守的；
按引导语核对前两项的归属
-/
def check_968c326561c4_51 : Rule :=
  ⟨"国家工作人员在征兵工作中，有下列情形之一的，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "贪污贿赂的", "滥用职权或者玩忽职守的"⟩
theorem rule_968c326561c4_51 (e : Evidence) (i : Position) :
    review check_968c326561c4_51 e i = .listed ↔
    e.applies check_968c326561c4_51 i (words check_968c326561c4_51 i) = .yes ∧
    e.fact check_968c326561c4_51 i (words check_968c326561c4_51 i) = .yes :=
  positive_iff check_968c326561c4_51 e i
example : tests check_968c326561c4_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612804485145e5
原文节选
第四十一条（节选）　志愿服务组织有下列行为之一的，由民政部门、公安机关予以制止，责令改正；情节严重的，撤销登记；构成犯罪的，依法追究刑事责任：（一）利用志愿服务名义从事违法活动或者营利性活动的；（二）伪造志愿服务记录、提供虚假志愿服务证明的；
按引导语核对前两项的归属
-/
def check_2ea001829bc1_41 : Rule :=
  ⟨"志愿服务组织有下列行为之一的，由民政部门、公安机关予以制止，责令改正；情节严重的，撤销登记；构成犯罪的，依法追究刑事责任", .member, "利用志愿服务名义从事违法活动或者营利性活动的", "伪造志愿服务记录、提供虚假志愿服务证明的"⟩
theorem rule_2ea001829bc1_41 (e : Evidence) (i : Position) :
    review check_2ea001829bc1_41 e i = .listed ↔
    e.applies check_2ea001829bc1_41 i (words check_2ea001829bc1_41 i) = .yes ∧
    e.fact check_2ea001829bc1_41 i (words check_2ea001829bc1_41 i) = .yes :=
  positive_iff check_2ea001829bc1_41 e i
example : tests check_2ea001829bc1_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省林业管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a040d37cb345b9
原文节选
第十三条（节选）　护林组织和护林员协助林业主管部门做好下列工作：（一）宣传有关森林保护的政策、法律、法规和护林公约；（二）巡护森林，制止和协助查处盗伐、滥伐森林及其他破坏森林资源的行为；
按引导语核对前两项的归属
-/
def check_f689939c800a_13 : Rule :=
  ⟨"护林组织和护林员协助林业主管部门做好下列工作", .member, "宣传有关森林保护的政策、法律、法规和护林公约", "巡护森林，制止和协助查处盗伐、滥伐森林及其他破坏森林资源的行为"⟩
theorem rule_f689939c800a_13 (e : Evidence) (i : Position) :
    review check_f689939c800a_13 e i = .listed ↔
    e.applies check_f689939c800a_13 i (words check_f689939c800a_13 i) = .yes ∧
    e.fact check_f689939c800a_13 i (words check_f689939c800a_13 i) = .yes :=
  positive_iff check_f689939c800a_13 e i
example : tests check_f689939c800a_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省森林资源流转条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040d9c7345264
原文节选
第十五条（节选）　流入方应当依法保护和合理利用森林资源，保持森林资源数量不减少，提高森林生态质量，并遵守下列规定：（一）依法采伐森林、林木；（二）按照规定时限完成造林任务，开展森林资源培育；
按引导语核对前两项义务
-/
def check_e2a8a2e390c8_15 : Rule :=
  ⟨"流入方应当依法保护和合理利用森林资源，保持森林资源数量不减少，提高森林生态质量，并遵守下列规定", .must, "依法采伐森林、林木", "按照规定时限完成造林任务，开展森林资源培育"⟩
theorem rule_e2a8a2e390c8_15 (e : Evidence) (i : Position) :
    review check_e2a8a2e390c8_15 e i = .fulfilled ↔
    e.applies check_e2a8a2e390c8_15 i (words check_e2a8a2e390c8_15 i) = .yes ∧
    e.fact check_e2a8a2e390c8_15 i (words check_e2a8a2e390c8_15 i) = .yes :=
  positive_iff check_e2a8a2e390c8_15 e i
example : tests check_e2a8a2e390c8_15 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湖北省水路交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019efc664aa14a30
原文节选
第十八条（节选）　除依法不需要进行航道通航条件影响评价的工程外，建设下列与航道有关的工程，建设单位应当在工程可行性研究阶段就建设项目对航道通航条件的影响作出评价，并报交通运输主管部门审核：（一）跨越、穿越航道的桥梁、隧道、管道、渡槽、缆线等建筑物、构筑物；（二）通航河流上的永久性拦河闸坝；
按引导语核对前两项的归属
-/
def check_9e49b8e8a7f1_18 : Rule :=
  ⟨"除依法不需要进行航道通航条件影响评价的工程外，建设下列与航道有关的工程，建设单位应当在工程可行性研究阶段就建设项目对航道通航条件的影响作出评价，并报交通运输主管部门审核", .member, "跨越、穿越航道的桥梁、隧道、管道、渡槽、缆线等建筑物、构筑物", "通航河流上的永久性拦河闸坝"⟩
theorem rule_9e49b8e8a7f1_18 (e : Evidence) (i : Position) :
    review check_9e49b8e8a7f1_18 e i = .listed ↔
    e.applies check_9e49b8e8a7f1_18 i (words check_9e49b8e8a7f1_18 i) = .yes ∧
    e.fact check_9e49b8e8a7f1_18 i (words check_9e49b8e8a7f1_18 i) = .yes :=
  positive_iff check_9e49b8e8a7f1_18 e i
example : tests check_9e49b8e8a7f1_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e301730f0b3c742a1e
原文节选
第十条（节选）　公民对下列事项需要代理，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助：（一）依法请求国家赔偿的；（二）请求给予社会保险待遇或者最低生活保障待遇的；
按引导语核对前两项的归属
-/
def check_09bf010a5a0e_10 : Rule :=
  ⟨"公民对下列事项需要代理，因经济困难没有委托代理人的，可以向法律援助机构申请法律援助", .member, "依法请求国家赔偿的", "请求给予社会保险待遇或者最低生活保障待遇的"⟩
theorem rule_09bf010a5a0e_10 (e : Evidence) (i : Position) :
    review check_09bf010a5a0e_10 e i = .listed ↔
    e.applies check_09bf010a5a0e_10 i (words check_09bf010a5a0e_10 i) = .yes ∧
    e.fact check_09bf010a5a0e_10 i (words check_09bf010a5a0e_10 i) = .yes :=
  positive_iff check_09bf010a5a0e_10 e i
example : tests check_09bf010a5a0e_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=ff808081777d0c940177c9db7be14a9e
原文节选
第十一条（节选）　经营者应当依法诚信经营，恪守社会公德，并遵守下列规定：（一）在经营场所显著位置公示营业执照等法定证件；采用网络方式提供商品或者服务的，应当在其网站首页或者从事经营活动的主页面公示营业执照信息或者其电子链接标识；从事商业特许经营的，应当以显著方式标明特许人、被特许人的名称和标记；（二）所有商品或者服务应当按照规定明码标价，明确标示品名、规格、等级、产地、计价单位、价格等；
按引导语核对前两项义务
-/
def check_95bd2cc527c3_11 : Rule :=
  ⟨"经营者应当依法诚信经营，恪守社会公德，并遵守下列规定", .must, "在经营场所显著位置公示营业执照等法定证件；采用网络方式提供商品或者服务的，应当在其网站首页或者从事经营活动的主页面公示营业执照信息或者其电子链接标识；从事商业特许经营的，应当以显著方式标明特许人、被特许人的名称和标记", "所有商品或者服务应当按照规定明码标价，明确标示品名、规格、等级、产地、计价单位、价格等"⟩
theorem rule_95bd2cc527c3_11 (e : Evidence) (i : Position) :
    review check_95bd2cc527c3_11 e i = .fulfilled ↔
    e.applies check_95bd2cc527c3_11 i (words check_95bd2cc527c3_11 i) = .yes ∧
    e.fact check_95bd2cc527c3_11 i (words check_95bd2cc527c3_11 i) = .yes :=
  positive_iff check_95bd2cc527c3_11 e i
example : tests check_95bd2cc527c3_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《湖北省消防条例》
https://flk.npc.gov.cn/detail?id=ff8081817b8269ff017b86e7e6eb0d98
原文节选
第二十九条（节选）　人员密集场所应当在醒目位置设置视频、警示牌或者采用广播等形式对公众提示下列事项：（一）场所存在的火灾危险性；（二）场所的安全逃生路线、安全出口的具体位置以及遇到火灾等紧急情况时正确逃生、自救方法；
按引导语核对前两项的归属
-/
def check_0292a1a33743_29 : Rule :=
  ⟨"人员密集场所应当在醒目位置设置视频、警示牌或者采用广播等形式对公众提示下列事项", .member, "场所存在的火灾危险性", "场所的安全逃生路线、安全出口的具体位置以及遇到火灾等紧急情况时正确逃生、自救方法"⟩
theorem rule_0292a1a33743_29 (e : Evidence) (i : Position) :
    review check_0292a1a33743_29 e i = .listed ↔
    e.applies check_0292a1a33743_29 i (words check_0292a1a33743_29 i) = .yes ∧
    e.fact check_0292a1a33743_29 i (words check_0292a1a33743_29 i) = .yes :=
  positive_iff check_0292a1a33743_29 e i
example : tests check_0292a1a33743_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第二十八条（节选）　任何单位和个人不得在电力电缆保护区从事下列危害行为：（一）焚烧谷物、草料、木材、油料、垃圾等物品；（二）取土、开挖、采石、打桩、钻探或者倾倒腐蚀性化学物品等；
按引导语核对前两项禁止事项
-/
def check_1bdfdbe77caf_28 : Rule :=
  ⟨"任何单位和个人不得在电力电缆保护区从事下列危害行为", .ban, "焚烧谷物、草料、木材、油料、垃圾等物品", "取土、开挖、采石、打桩、钻探或者倾倒腐蚀性化学物品等"⟩
theorem rule_1bdfdbe77caf_28 (e : Evidence) (i : Position) :
    review check_1bdfdbe77caf_28 e i = .prohibited ↔
    e.applies check_1bdfdbe77caf_28 i (words check_1bdfdbe77caf_28 i) = .yes ∧
    e.fact check_1bdfdbe77caf_28 i (words check_1bdfdbe77caf_28 i) = .yes :=
  positive_iff check_1bdfdbe77caf_28 e i
example : tests check_1bdfdbe77caf_28 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第二十九条（节选）　在发电厂、变电站、换流站、开关站等厂、站保护区内，任何单位和个人不得从事下列活动：（一）堆放杂物、倾倒垃圾；（二）修建建筑物、构筑物；
按引导语核对前两项禁止事项
-/
def check_1bdfdbe77caf_29 : Rule :=
  ⟨"在发电厂、变电站、换流站、开关站等厂、站保护区内，任何单位和个人不得从事下列活动", .ban, "堆放杂物、倾倒垃圾", "修建建筑物、构筑物"⟩
theorem rule_1bdfdbe77caf_29 (e : Evidence) (i : Position) :
    review check_1bdfdbe77caf_29 e i = .prohibited ↔
    e.applies check_1bdfdbe77caf_29 i (words check_1bdfdbe77caf_29 i) = .yes ∧
    e.fact check_1bdfdbe77caf_29 i (words check_1bdfdbe77caf_29 i) = .yes :=
  positive_iff check_1bdfdbe77caf_29 e i
example : tests check_1bdfdbe77caf_29 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《湖北省电力设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280ee52b4f3f
原文节选
第三十条（节选）　在发电厂、变电站专用的水、油、气、灰、渣、煤等输送管线保护区及专用道路，任何单位和个人不得从事下列活动：（一）损坏或者封堵道路、管道；（二）擅自取土、挖沙、采石、打桩、钻探等作业；
按引导语核对前两项禁止事项
-/
def check_1bdfdbe77caf_30 : Rule :=
  ⟨"在发电厂、变电站专用的水、油、气、灰、渣、煤等输送管线保护区及专用道路，任何单位和个人不得从事下列活动", .ban, "损坏或者封堵道路、管道", "擅自取土、挖沙、采石、打桩、钻探等作业"⟩
theorem rule_1bdfdbe77caf_30 (e : Evidence) (i : Position) :
    review check_1bdfdbe77caf_30 e i = .prohibited ↔
    e.applies check_1bdfdbe77caf_30 i (words check_1bdfdbe77caf_30 i) = .yes ∧
    e.fact check_1bdfdbe77caf_30 i (words check_1bdfdbe77caf_30 i) = .yes :=
  positive_iff check_1bdfdbe77caf_30 e i
example : tests check_1bdfdbe77caf_30 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《湖北省矿产资源开采管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285a6aa619c9
原文节选
第十条（节选）　开采下列矿产资源的，由省地质矿产部门审批，并颁发采矿许可证：（一）省级规划矿区和对本省国民经济具有重要价值的矿区内的矿产资源；（二）开采地热、矿泉水、宝玉石资源；
按引导语核对前两项的归属
-/
def check_5816917c217b_10 : Rule :=
  ⟨"开采下列矿产资源的，由省地质矿产部门审批，并颁发采矿许可证", .member, "省级规划矿区和对本省国民经济具有重要价值的矿区内的矿产资源", "开采地热、矿泉水、宝玉石资源"⟩
theorem rule_5816917c217b_10 (e : Evidence) (i : Position) :
    review check_5816917c217b_10 e i = .listed ↔
    e.applies check_5816917c217b_10 i (words check_5816917c217b_10 i) = .yes ∧
    e.fact check_5816917c217b_10 i (words check_5816917c217b_10 i) = .yes :=
  positive_iff check_5816917c217b_10 e i
example : tests check_5816917c217b_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b59fe12d62134
原文节选
第四十条（节选）　自然人、法人或者非法人组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）红十字会以外的单位和个人以红十字会的名义开展募捐或者接受捐赠的；（二）编造、发布、传播涉及红十字会的虚假信息，损害红十字会名誉的；
按引导语核对前两项的归属
-/
def check_0bf31ff8f023_40 : Rule :=
  ⟨"自然人、法人或者非法人组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "红十字会以外的单位和个人以红十字会的名义开展募捐或者接受捐赠的", "编造、发布、传播涉及红十字会的虚假信息，损害红十字会名誉的"⟩
theorem rule_0bf31ff8f023_40 (e : Evidence) (i : Position) :
    review check_0bf31ff8f023_40 e i = .listed ↔
    e.applies check_0bf31ff8f023_40 i (words check_0bf31ff8f023_40 i) = .yes ∧
    e.fact check_0bf31ff8f023_40 i (words check_0bf31ff8f023_40 i) = .yes :=
  positive_iff check_0bf31ff8f023_40 e i
example : tests check_0bf31ff8f023_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018c5d41f93659d3
原文节选
第四十二条（节选）　本条例中下列用语的含义：（一）民用建筑，是指供人们居住和进行公共活动的建筑，主要包括居住建筑、国家机关办公建筑和商业、服务业、教育、卫生等公共建筑。（二）大型公共建筑，是指单体建筑面积2万平方米以上的公共建筑。
按引导语核对前两项的归属
-/
def check_eae75f59858a_42 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "民用建筑，是指供人们居住和进行公共活动的建筑，主要包括居住建筑、国家机关办公建筑和商业、服务业、教育、卫生等公共建筑", "大型公共建筑，是指单体建筑面积2万平方米以上的公共建筑"⟩
theorem rule_eae75f59858a_42 (e : Evidence) (i : Position) :
    review check_eae75f59858a_42 e i = .listed ↔
    e.applies check_eae75f59858a_42 i (words check_eae75f59858a_42 i) = .yes ∧
    e.fact check_eae75f59858a_42 i (words check_eae75f59858a_42 i) = .yes :=
  positive_iff check_eae75f59858a_42 e i
example : tests check_eae75f59858a_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省行政事业性国有资产监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ee5dd7d5665e2
原文节选
第二十八条（节选）　除国家另有规定外，有下列情形之一的，各部门及其所属单位应当委托资产评估机构对国有资产进行评估：（一）资产用于转让、拍卖、置换的；（二）整体或者部分改制为企业的；
按引导语核对前两项的归属
-/
def check_c95021a4b8fc_28 : Rule :=
  ⟨"除国家另有规定外，有下列情形之一的，各部门及其所属单位应当委托资产评估机构对国有资产进行评估", .member, "资产用于转让、拍卖、置换的", "整体或者部分改制为企业的"⟩
theorem rule_c95021a4b8fc_28 (e : Evidence) (i : Position) :
    review check_c95021a4b8fc_28 e i = .listed ↔
    e.applies check_c95021a4b8fc_28 i (words check_c95021a4b8fc_28 i) = .yes ∧
    e.fact check_c95021a4b8fc_28 i (words check_c95021a4b8fc_28 i) = .yes :=
  positive_iff check_c95021a4b8fc_28 e i
example : tests check_c95021a4b8fc_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省防震减灾条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612811869951fe
原文节选
第四十条（节选）　县级以上人民政府及其有关部门对下列防震减灾事项组织开展监督检查：（一）防震减灾规划的编制与实施；（二）防震减灾工作经费保障；
按引导语核对前两项的归属
-/
def check_2a344d7569b3_40 : Rule :=
  ⟨"县级以上人民政府及其有关部门对下列防震减灾事项组织开展监督检查", .member, "防震减灾规划的编制与实施", "防震减灾工作经费保障"⟩
theorem rule_2a344d7569b3_40 (e : Evidence) (i : Position) :
    review check_2a344d7569b3_40 e i = .listed ↔
    e.applies check_2a344d7569b3_40 i (words check_2a344d7569b3_40 i) = .yes ∧
    e.fact check_2a344d7569b3_40 i (words check_2a344d7569b3_40 i) = .yes :=
  positive_iff check_2a344d7569b3_40 e i
example : tests check_2a344d7569b3_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省雷电灾害防御条例》
https://flk.npc.gov.cn/detail?id=ff8080816ea719d7016eb155d8aa63e8
原文节选
第九条（节选）　下列建（构）筑物、场所或者设施必须安装符合技术规范要求的防雷装置：（一）建筑物防雷设计规范规定的一、二、三类防雷建（构）筑物；（二）重要的计算机设备和网络系统、电力、通信、广播电视设施，重要的导航场所和设施；
按引导语核对前两项的归属
-/
def check_0be4e1b69f9a_9 : Rule :=
  ⟨"下列建（构）筑物、场所或者设施必须安装符合技术规范要求的防雷装置", .member, "建筑物防雷设计规范规定的一、二、三类防雷建（构）筑物", "重要的计算机设备和网络系统、电力、通信、广播电视设施，重要的导航场所和设施"⟩
theorem rule_0be4e1b69f9a_9 (e : Evidence) (i : Position) :
    review check_0be4e1b69f9a_9 e i = .listed ↔
    e.applies check_0be4e1b69f9a_9 i (words check_0be4e1b69f9a_9 i) = .yes ∧
    e.fact check_0be4e1b69f9a_9 i (words check_0be4e1b69f9a_9 i) = .yes :=
  positive_iff check_0be4e1b69f9a_9 e i
example : tests check_0be4e1b69f9a_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第二十条（节选）　窃电时间可以查明的，按照下列方法计算窃电量：（一）在供电设施上擅自接线用电的，窃电量按私接设备额定容量（千伏安视同千瓦）乘以窃电时间计算；用自制、改制以及无铭牌容量的用电设备窃电的，按照可实测的电流值确定设备容量乘以窃电时间计算；（二）私自增加电力容量的，按照超过合同约定的容量乘以使用时间计算；
按引导语核对前两项的归属
-/
def check_a86c08691218_20 : Rule :=
  ⟨"窃电时间可以查明的，按照下列方法计算窃电量", .member, "在供电设施上擅自接线用电的，窃电量按私接设备额定容量（千伏安视同千瓦）乘以窃电时间计算；用自制、改制以及无铭牌容量的用电设备窃电的，按照可实测的电流值确定设备容量乘以窃电时间计算", "私自增加电力容量的，按照超过合同约定的容量乘以使用时间计算"⟩
theorem rule_a86c08691218_20 (e : Evidence) (i : Position) :
    review check_a86c08691218_20 e i = .listed ↔
    e.applies check_a86c08691218_20 i (words check_a86c08691218_20 i) = .yes ∧
    e.fact check_a86c08691218_20 i (words check_a86c08691218_20 i) = .yes :=
  positive_iff check_a86c08691218_20 e i
example : tests check_a86c08691218_20 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280764974935
原文节选
第二十一条（节选）　窃电时间不能查明的，按照下列方法确定窃电量：（一）能查明产量的，按照同类型用户的同类产品的单位耗电量和窃电单位的产品产量相乘计算用电量，加上其他辅助用电量，减去抄见电量；（二）用户现场检测系统装置正常计量的，按照用户现场检测系统装置记录电量减去抄见电量；
按引导语核对前两项的归属
-/
def check_a86c08691218_21 : Rule :=
  ⟨"窃电时间不能查明的，按照下列方法确定窃电量", .member, "能查明产量的，按照同类型用户的同类产品的单位耗电量和窃电单位的产品产量相乘计算用电量，加上其他辅助用电量，减去抄见电量", "用户现场检测系统装置正常计量的，按照用户现场检测系统装置记录电量减去抄见电量"⟩
theorem rule_a86c08691218_21 (e : Evidence) (i : Position) :
    review check_a86c08691218_21 e i = .listed ↔
    e.applies check_a86c08691218_21 i (words check_a86c08691218_21 i) = .yes ∧
    e.fact check_a86c08691218_21 i (words check_a86c08691218_21 i) = .yes :=
  positive_iff check_a86c08691218_21 e i
example : tests check_a86c08691218_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《湖北省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a040daa5e57e73
原文节选
第二十七条（节选）　食品生产加工小作坊、小餐饮和食品摊贩生产经营食品应当符合食品安全标准，并遵守下列规定：（一）食品原料、食品添加剂及食品相关产品来源合法并符合食品安全标准和国家相关规定；（二）用水符合国家规定的生活饮用水卫生标准；
按引导语核对前两项义务
-/
def check_73230c315ebb_27 : Rule :=
  ⟨"食品生产加工小作坊、小餐饮和食品摊贩生产经营食品应当符合食品安全标准，并遵守下列规定", .must, "食品原料、食品添加剂及食品相关产品来源合法并符合食品安全标准和国家相关规定", "用水符合国家规定的生活饮用水卫生标准"⟩
theorem rule_73230c315ebb_27 (e : Evidence) (i : Position) :
    review check_73230c315ebb_27 e i = .fulfilled ↔
    e.applies check_73230c315ebb_27 i (words check_73230c315ebb_27 i) = .yes ∧
    e.fact check_73230c315ebb_27 i (words check_73230c315ebb_27 i) = .yes :=
  positive_iff check_73230c315ebb_27 e i
example : tests check_73230c315ebb_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《神农架国家公园保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a040dc70db52a1
原文节选
第三十条（节选）　禁止在神农架国家公园内从事下列活动：（一）狩猎、捕捞、开垦、烧荒、采集泥炭、揭取草皮、捡拾鸟卵；（二）违反规定养殖、种植、砍伐、放牧、采石、挖沙、取土、取水；
按引导语核对前两项禁止事项
-/
def check_c51764d30e3d_30 : Rule :=
  ⟨"禁止在神农架国家公园内从事下列活动", .ban, "狩猎、捕捞、开垦、烧荒、采集泥炭、揭取草皮、捡拾鸟卵", "违反规定养殖、种植、砍伐、放牧、采石、挖沙、取土、取水"⟩
theorem rule_c51764d30e3d_30 (e : Evidence) (i : Position) :
    review check_c51764d30e3d_30 e i = .prohibited ↔
    e.applies check_c51764d30e3d_30 i (words check_c51764d30e3d_30 i) = .yes ∧
    e.fact check_c51764d30e3d_30 i (words check_c51764d30e3d_30 i) = .yes :=
  positive_iff check_c51764d30e3d_30 e i
example : tests check_c51764d30e3d_30 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

end LocalLaw.Supplement
