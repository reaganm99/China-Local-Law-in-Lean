import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《塞罕坝森林草原防火条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb346a045380
原文节选
第十七条（节选）　护林护草员应当履行下列职责:（一）宣传森林草原防火法律法规和安全知识,对进入防火区的人员进行宣传教育;（二）巡护森林草原,管护防火设施设备;
按引导语核对前两项义务
-/
def check_53829ec33b70_17 : Rule :=
  ⟨"护林护草员应当履行下列职责", .must, "宣传森林草原防火法律法规和安全知识,对进入防火区的人员进行宣传教育", "巡护森林草原,管护防火设施设备"⟩
theorem rule_53829ec33b70_17 (e : Evidence) (i : Position) :
    review check_53829ec33b70_17 e i = .fulfilled ↔
    e.applies check_53829ec33b70_17 i (words check_53829ec33b70_17 i) = .yes ∧
    e.fact check_53829ec33b70_17 i (words check_53829ec33b70_17 i) = .yes :=
  positive_iff check_53829ec33b70_17 e i
example : tests check_53829ec33b70_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第二十五条（节选）　承德避暑山庄及周围寺庙保护范围内禁止下列活动：（一）开山取石、打井、修渠、挖砂、取土、堆放垃圾及其他杂物；（二）建坟立碑；
按引导语核对前两项禁止事项
-/
def check_110a8015eabd_25 : Rule :=
  ⟨"承德避暑山庄及周围寺庙保护范围内禁止下列活动", .ban, "开山取石、打井、修渠、挖砂、取土、堆放垃圾及其他杂物", "建坟立碑"⟩
theorem rule_110a8015eabd_25 (e : Evidence) (i : Position) :
    review check_110a8015eabd_25 e i = .prohibited ↔
    e.applies check_110a8015eabd_25 i (words check_110a8015eabd_25 i) = .yes ∧
    e.fact check_110a8015eabd_25 i (words check_110a8015eabd_25 i) = .yes :=
  positive_iff check_110a8015eabd_25 e i
example : tests check_110a8015eabd_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《承德避暑山庄及周围寺庙保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f01902e72c94264e4
原文节选
第二十八条（节选）　在承德避暑山庄及周围寺庙保护和管理工作中有下列行为之一的，由其所在单位或者上级主管部门对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反有关规定出借或者非法侵占国有文物以及承德避暑山庄及周围寺庙保护与研究中具有重要意义的书籍、拓片、图纸、影视作品、档案资料的；（二）利用职务或者工作上的便利，侵吞、盗窃国有文物的；
按引导语核对前两项的归属
-/
def check_110a8015eabd_28 : Rule :=
  ⟨"在承德避暑山庄及周围寺庙保护和管理工作中有下列行为之一的，由其所在单位或者上级主管部门对负有责任的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "违反有关规定出借或者非法侵占国有文物以及承德避暑山庄及周围寺庙保护与研究中具有重要意义的书籍、拓片、图纸、影视作品、档案资料的", "利用职务或者工作上的便利，侵吞、盗窃国有文物的"⟩
theorem rule_110a8015eabd_28 (e : Evidence) (i : Position) :
    review check_110a8015eabd_28 e i = .listed ↔
    e.applies check_110a8015eabd_28 i (words check_110a8015eabd_28 i) = .yes ∧
    e.fact check_110a8015eabd_28 i (words check_110a8015eabd_28 i) = .yes :=
  positive_iff check_110a8015eabd_28 e i
example : tests check_110a8015eabd_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省专利条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72d6e019a0490b0847087
原文节选
第五十五条（节选）　违反本条例规定，单位和个人骗取专利奖励、资助的，由实施奖励、资助的县级以上人民政府及其有关部门采取如下措施；构成犯罪的，依法追究刑事责任：（一）追回资金，撤销奖励、资助；（二）五年内不再受理其提出的专利奖励、资助申请；
按引导语核对前两项的归属
-/
def check_d0d27f7af7c3_55 : Rule :=
  ⟨"违反本条例规定，单位和个人骗取专利奖励、资助的，由实施奖励、资助的县级以上人民政府及其有关部门采取如下措施；构成犯罪的，依法追究刑事责任", .member, "追回资金，撤销奖励、资助", "五年内不再受理其提出的专利奖励、资助申请"⟩
theorem rule_d0d27f7af7c3_55 (e : Evidence) (i : Position) :
    review check_d0d27f7af7c3_55 e i = .listed ↔
    e.applies check_d0d27f7af7c3_55 i (words check_d0d27f7af7c3_55 i) = .yes ∧
    e.fact check_d0d27f7af7c3_55 i (words check_d0d27f7af7c3_55 i) = .yes :=
  positive_iff check_d0d27f7af7c3_55 e i
example : tests check_d0d27f7af7c3_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文节选
第十四条（节选）　中医医疗广告不得含有下列内容：（一）表示功效、安全性的断言或者保证；（二）说明治愈率或者有效率；
按引导语核对前两项禁止事项
-/
def check_d4b8ae194634_14 : Rule :=
  ⟨"中医医疗广告不得含有下列内容", .ban, "表示功效、安全性的断言或者保证", "说明治愈率或者有效率"⟩
theorem rule_d4b8ae194634_14 (e : Evidence) (i : Position) :
    review check_d4b8ae194634_14 e i = .prohibited ↔
    e.applies check_d4b8ae194634_14 i (words check_d4b8ae194634_14 i) = .yes ∧
    e.fact check_d4b8ae194634_14 i (words check_d4b8ae194634_14 i) = .yes :=
  positive_iff check_d4b8ae194634_14 e i
example : tests check_d4b8ae194634_14 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文节选
第四十三条（节选）　依法开展下列与中医药有关的评审、评估、鉴定活动，应当成立中医药评审、评估、鉴定的专门组织，或者有中医药专家参加：（一）中医药科研课题的立项评审、成果鉴定和评奖；（二）中医药专业技术职务任职资格的评审；
按引导语核对前两项的归属
-/
def check_d4b8ae194634_43 : Rule :=
  ⟨"依法开展下列与中医药有关的评审、评估、鉴定活动，应当成立中医药评审、评估、鉴定的专门组织，或者有中医药专家参加", .member, "中医药科研课题的立项评审、成果鉴定和评奖", "中医药专业技术职务任职资格的评审"⟩
theorem rule_d4b8ae194634_43 (e : Evidence) (i : Position) :
    review check_d4b8ae194634_43 e i = .listed ↔
    e.applies check_d4b8ae194634_43 i (words check_d4b8ae194634_43 i) = .yes ∧
    e.fact check_d4b8ae194634_43 i (words check_d4b8ae194634_43 i) = .yes :=
  positive_iff check_d4b8ae194634_43 e i
example : tests check_d4b8ae194634_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d2536f903d06
原文节选
第四十四条（节选）　县级以上人民政府中医药主管部门及其他有关部门违反本条例规定，有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）擅自颁发执业许可证或者执业证书的；（二）不依法履行审查职责，批准发布的广告有虚假或者其他违反法律、行政法规的内容的；
按引导语核对前两项的归属
-/
def check_d4b8ae194634_44 : Rule :=
  ⟨"县级以上人民政府中医药主管部门及其他有关部门违反本条例规定，有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正；情节严重的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "擅自颁发执业许可证或者执业证书的", "不依法履行审查职责，批准发布的广告有虚假或者其他违反法律、行政法规的内容的"⟩
theorem rule_d4b8ae194634_44 (e : Evidence) (i : Position) :
    review check_d4b8ae194634_44 e i = .listed ↔
    e.applies check_d4b8ae194634_44 i (words check_d4b8ae194634_44 i) = .yes ∧
    e.fact check_d4b8ae194634_44 i (words check_d4b8ae194634_44 i) = .yes :=
  positive_iff check_d4b8ae194634_44 e i
example : tests check_d4b8ae194634_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省乡镇人民代表大会条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193d250f8cd1dd2
原文节选
第三十三条（节选）　乡镇人民代表大会代表除按时出席代表大会，认真行使代表的权利外，在人民代表大会闭会期间的任务是：（一）学习宪法、法律和人民代表大会的决议、决定，不断提高自身素质和水平；（二）根据人民代表大会的议题持代表证开展视察，为召开人民代表大会做好准备；
按引导语核对前两项的归属
-/
def check_adb475454362_33 : Rule :=
  ⟨"乡镇人民代表大会代表除按时出席代表大会，认真行使代表的权利外，在人民代表大会闭会期间的任务是", .member, "学习宪法、法律和人民代表大会的决议、决定，不断提高自身素质和水平", "根据人民代表大会的议题持代表证开展视察，为召开人民代表大会做好准备"⟩
theorem rule_adb475454362_33 (e : Evidence) (i : Position) :
    review check_adb475454362_33 e i = .listed ↔
    e.applies check_adb475454362_33 i (words check_adb475454362_33 i) = .yes ∧
    e.fact check_adb475454362_33 i (words check_adb475454362_33 i) = .yes :=
  positive_iff check_adb475454362_33 e i
example : tests check_adb475454362_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省人民代表大会常务委员会关于监督司法机关工作的规定》
https://flk.npc.gov.cn/detail?id=ff80818188d322d50188fc0cdf341793
原文节选
第十八条（节选）　司法机关对下列事项应当及时书面报告常务委员会：（一）贯彻执行宪法、法律、法规、上级和本级人民代表大会及其常务委员会决议、决定的重大措施；（二）拟提请常务委员会审议并作出决议、决定的事项；
按引导语核对前两项的归属
-/
def check_65abac0ec069_18 : Rule :=
  ⟨"司法机关对下列事项应当及时书面报告常务委员会", .member, "贯彻执行宪法、法律、法规、上级和本级人民代表大会及其常务委员会决议、决定的重大措施", "拟提请常务委员会审议并作出决议、决定的事项"⟩
theorem rule_65abac0ec069_18 (e : Evidence) (i : Position) :
    review check_65abac0ec069_18 e i = .listed ↔
    e.applies check_65abac0ec069_18 i (words check_65abac0ec069_18 i) = .yes ∧
    e.fact check_65abac0ec069_18 i (words check_65abac0ec069_18 i) = .yes :=
  positive_iff check_65abac0ec069_18 e i
example : tests check_65abac0ec069_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281cba2c5ded
原文节选
第十四条（节选）　县级以上人民政府及其有关部门对研究开发机构、高等院校和科技人员在本地实施的符合本条例第十三条规定的下列科技成果转化项目，可以在立项、建设用地和经费补助等方面予以支持：（一）通过设立科技企业、科技成果转移机构或者产业化基地，自行投资实施的转化项目；（二）将自主完成的科技成果以作价投资、折算股份或者出资比例等方式作为合作条件，与企业或者其他组织共同实施的转化项目；
按引导语核对前两项的归属
-/
def check_71bf86719977_14 : Rule :=
  ⟨"县级以上人民政府及其有关部门对研究开发机构、高等院校和科技人员在本地实施的符合本条例第十三条规定的下列科技成果转化项目，可以在立项、建设用地和经费补助等方面予以支持", .member, "通过设立科技企业、科技成果转移机构或者产业化基地，自行投资实施的转化项目", "将自主完成的科技成果以作价投资、折算股份或者出资比例等方式作为合作条件，与企业或者其他组织共同实施的转化项目"⟩
theorem rule_71bf86719977_14 (e : Evidence) (i : Position) :
    review check_71bf86719977_14 e i = .listed ↔
    e.applies check_71bf86719977_14 i (words check_71bf86719977_14 i) = .yes ∧
    e.fact check_71bf86719977_14 i (words check_71bf86719977_14 i) = .yes :=
  positive_iff check_71bf86719977_14 e i
example : tests check_71bf86719977_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省促进绿色建筑发展条例》
https://flk.npc.gov.cn/detail?id=ff80808174681d4a01746b79aba60bb6
原文节选
第四十一条（节选）　本条例中下列用语的含义：（一）民用建筑，是指居住建筑、办公建筑和用于商业、服务业、教育、卫生、交通等其他用途的公共建筑。包括工业用地范围内用于办公、生活服务用途的建筑。（二）装配式建筑，是指装配率符合国家和省有关标准要求，由预制部品部件在工地装配而成的建筑。包括装配式混凝土建筑、装配式钢结构建筑、装配式木结构建筑等。
按引导语核对前两项的归属
-/
def check_a3771ea957b4_41 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "民用建筑，是指居住建筑、办公建筑和用于商业、服务业、教育、卫生、交通等其他用途的公共建筑。包括工业用地范围内用于办公、生活服务用途的建筑", "装配式建筑，是指装配率符合国家和省有关标准要求，由预制部品部件在工地装配而成的建筑。包括装配式混凝土建筑、装配式钢结构建筑、装配式木结构建筑等"⟩
theorem rule_a3771ea957b4_41 (e : Evidence) (i : Position) :
    review check_a3771ea957b4_41 e i = .listed ↔
    e.applies check_a3771ea957b4_41 i (words check_a3771ea957b4_41 i) = .yes ∧
    e.fact check_a3771ea957b4_41 i (words check_a3771ea957b4_41 i) = .yes :=
  positive_iff check_a3771ea957b4_41 e i
example : tests check_a3771ea957b4_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省先进制造业发展促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d904dfc906737
原文节选
第十条（节选）　本省结合主导产业发展实际，优化提升传统产业、发展壮大新兴产业、前瞻布局未来产业，重点发展下列产业：（一）先进钢铁；（二）装备制造；
按引导语核对前两项的归属
-/
def check_094226f769fc_10 : Rule :=
  ⟨"本省结合主导产业发展实际，优化提升传统产业、发展壮大新兴产业、前瞻布局未来产业，重点发展下列产业", .member, "先进钢铁", "装备制造"⟩
theorem rule_094226f769fc_10 (e : Evidence) (i : Position) :
    review check_094226f769fc_10 e i = .listed ↔
    e.applies check_094226f769fc_10 i (words check_094226f769fc_10 i) = .yes ∧
    e.fact check_094226f769fc_10 i (words check_094226f769fc_10 i) = .yes :=
  positive_iff check_094226f769fc_10 e i
example : tests check_094226f769fc_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省农村土地承包条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a90cd5b91
原文节选
第六条（节选）　农村土地以家庭承包方式发包时，下列人员享有土地承包权：（一）原始户籍在本集体经济组织一直未迁出，且为实行家庭联产承包责任制前本集体经济组织的人员或者其直系后代；（二）因结婚、离婚由农村居民户籍迁入本集体经济组织的人员及子女，以及因合法收养关系迁入本集体经济组织的人员；
按引导语核对前两项的归属
-/
def check_178af47c225c_6 : Rule :=
  ⟨"农村土地以家庭承包方式发包时，下列人员享有土地承包权", .member, "原始户籍在本集体经济组织一直未迁出，且为实行家庭联产承包责任制前本集体经济组织的人员或者其直系后代", "因结婚、离婚由农村居民户籍迁入本集体经济组织的人员及子女，以及因合法收养关系迁入本集体经济组织的人员"⟩
theorem rule_178af47c225c_6 (e : Evidence) (i : Position) :
    review check_178af47c225c_6 e i = .listed ↔
    e.applies check_178af47c225c_6 i (words check_178af47c225c_6 i) = .yes ∧
    e.fact check_178af47c225c_6 i (words check_178af47c225c_6 i) = .yes :=
  positive_iff check_178af47c225c_6 e i
example : tests check_178af47c225c_6 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第二十三条（节选）　发生医疗纠纷后，医疗机构应当采取下列措施进行处置：（一）听取患者或者其近亲属意见，向其告知医疗纠纷的处理途径和程序，回答相关咨询和疑问，引导其依法解决纠纷；（二）告知患者或者其近亲属有关病历资料查阅、复制的规定；
按引导语核对前两项义务
-/
def check_fe38963de0b1_23 : Rule :=
  ⟨"发生医疗纠纷后，医疗机构应当采取下列措施进行处置", .must, "听取患者或者其近亲属意见，向其告知医疗纠纷的处理途径和程序，回答相关咨询和疑问，引导其依法解决纠纷", "告知患者或者其近亲属有关病历资料查阅、复制的规定"⟩
theorem rule_fe38963de0b1_23 (e : Evidence) (i : Position) :
    review check_fe38963de0b1_23 e i = .fulfilled ↔
    e.applies check_fe38963de0b1_23 i (words check_fe38963de0b1_23 i) = .yes ∧
    e.fact check_fe38963de0b1_23 i (words check_fe38963de0b1_23 i) = .yes :=
  positive_iff check_fe38963de0b1_23 e i
example : tests check_fe38963de0b1_23 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河北省医疗纠纷预防和处理条例》
https://flk.npc.gov.cn/detail?id=ff808181806420f3018068f4a8980e02
原文节选
第五十九条（节选）　医疗纠纷人民调解员有下列行为之一的，由医疗纠纷人民调解委员会给予批评教育、责令改正；情节严重的，依法予以解聘；构成犯罪的，依法追究刑事责任：（一）偏袒一方当事人；（二）侮辱当事人；
按引导语核对前两项的归属
-/
def check_fe38963de0b1_59 : Rule :=
  ⟨"医疗纠纷人民调解员有下列行为之一的，由医疗纠纷人民调解委员会给予批评教育、责令改正；情节严重的，依法予以解聘；构成犯罪的，依法追究刑事责任", .member, "偏袒一方当事人", "侮辱当事人"⟩
theorem rule_fe38963de0b1_59 (e : Evidence) (i : Position) :
    review check_fe38963de0b1_59 e i = .listed ↔
    e.applies check_fe38963de0b1_59 i (words check_fe38963de0b1_59 i) = .yes ∧
    e.fact check_fe38963de0b1_59 i (words check_fe38963de0b1_59 i) = .yes :=
  positive_iff check_fe38963de0b1_59 e i
example : tests check_fe38963de0b1_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省县乡两级人民代表大会选举实施细则》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906f83c1e5c02
原文节选
第八条（节选）　县乡两级选举委员会的职责：（一）组织选民学习、贯彻执行宪法、选举法、地方组织法和本细则；（二）制定选举工作计划，培训选举工作人员；
按引导语核对前两项义务
-/
def check_8cc259167bfe_8 : Rule :=
  ⟨"县乡两级选举委员会的职责", .must, "组织选民学习、贯彻执行宪法、选举法、地方组织法和本细则", "制定选举工作计划，培训选举工作人员"⟩
theorem rule_8cc259167bfe_8 (e : Evidence) (i : Position) :
    review check_8cc259167bfe_8 e i = .fulfilled ↔
    e.applies check_8cc259167bfe_8 i (words check_8cc259167bfe_8 i) = .yes ∧
    e.fact check_8cc259167bfe_8 i (words check_8cc259167bfe_8 i) = .yes :=
  positive_iff check_8cc259167bfe_8 e i
example : tests check_8cc259167bfe_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河北省反不正当竞争条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc8ac39f6835
原文节选
第三十三条（节选）　对实施不正当竞争行为的经营者，监督检查部门应当责令其停止违法行为，并采取下列措施予以制止：（一）监督其停止生产、销售，公开更正，消除影响；（二）收缴专门用于不正当竞争的模具、印板和其他作案工具；
按引导语核对前两项义务
-/
def check_6cd6b81ec9d7_33 : Rule :=
  ⟨"对实施不正当竞争行为的经营者，监督检查部门应当责令其停止违法行为，并采取下列措施予以制止", .must, "监督其停止生产、销售，公开更正，消除影响", "收缴专门用于不正当竞争的模具、印板和其他作案工具"⟩
theorem rule_6cd6b81ec9d7_33 (e : Evidence) (i : Position) :
    review check_6cd6b81ec9d7_33 e i = .fulfilled ↔
    e.applies check_6cd6b81ec9d7_33 i (words check_6cd6b81ec9d7_33 i) = .yes ∧
    e.fact check_6cd6b81ec9d7_33 i (words check_6cd6b81ec9d7_33 i) = .yes :=
  positive_iff check_6cd6b81ec9d7_33 e i
example : tests check_6cd6b81ec9d7_33 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第三十二条（节选）　制定机关收到书面审查意见后，提出的不予修改或者废止的理由不成立，或者未按照书面审查意见规定的期限修改或者废止规范性文件的，备案审查工作机构、相关专工委依法提出下列建议、议案，由人民代表大会常务委员会主任会议决定提请常务委员会会议审议：（一）确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止；（二）决定对下一级人民代表大会及其常务委员会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销。
按引导语核对前两项的归属
-/
def check_947ea75fd192_32 : Rule :=
  ⟨"制定机关收到书面审查意见后，提出的不予修改或者废止的理由不成立，或者未按照书面审查意见规定的期限修改或者废止规范性文件的，备案审查工作机构、相关专工委依法提出下列建议、议案，由人民代表大会常务委员会主任会议决定提请常务委员会会议审议", .member, "确认有关规范性文件违反法律、法规规定，要求制定机关限期修改或者废止", "决定对下一级人民代表大会及其常务委员会作出的不适当的决议、决定和本级人民政府、监察委员会、人民法院、人民检察院制定的不适当的规范性文件依法予以撤销"⟩
theorem rule_947ea75fd192_32 (e : Evidence) (i : Position) :
    review check_947ea75fd192_32 e i = .listed ↔
    e.applies check_947ea75fd192_32 i (words check_947ea75fd192_32 i) = .yes ∧
    e.fact check_947ea75fd192_32 i (words check_947ea75fd192_32 i) = .yes :=
  positive_iff check_947ea75fd192_32 e i
example : tests check_947ea75fd192_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省各级人民代表大会常务委员会规范性文件备案审查条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192adaa21b95f6d
原文节选
第四十三条（节选）　制定机关违反本条例规定，有下列情形的，由接受备案的人民代表大会常务委员会责令限期改正；逾期未改正的，予以通报；拒不改正的，可以建议有权机关对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未按照规定时限和要求报送规范性文件；（二）不按照书面处理计划、书面审查意见修改或者废止存在问题的规范性文件；
按引导语核对前两项的归属
-/
def check_947ea75fd192_43 : Rule :=
  ⟨"制定机关违反本条例规定，有下列情形的，由接受备案的人民代表大会常务委员会责令限期改正；逾期未改正的，予以通报；拒不改正的，可以建议有权机关对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "未按照规定时限和要求报送规范性文件", "不按照书面处理计划、书面审查意见修改或者废止存在问题的规范性文件"⟩
theorem rule_947ea75fd192_43 (e : Evidence) (i : Position) :
    review check_947ea75fd192_43 e i = .listed ↔
    e.applies check_947ea75fd192_43 i (words check_947ea75fd192_43 i) = .yes ∧
    e.fact check_947ea75fd192_43 i (words check_947ea75fd192_43 i) = .yes :=
  positive_iff check_947ea75fd192_43 e i
example : tests check_947ea75fd192_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省土壤污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a1535f49f2335b
原文节选
第十五条（节选）　农业农村、林业草原主管部门应当会同生态环境、自然资源主管部门对下列农用地地块进行重点监测：（一）产出的农产品污染物含量超标的；（二）作为或者曾作为污水灌溉区的；
按引导语核对前两项的归属
-/
def check_81c1a6dd6b79_15 : Rule :=
  ⟨"农业农村、林业草原主管部门应当会同生态环境、自然资源主管部门对下列农用地地块进行重点监测", .member, "产出的农产品污染物含量超标的", "作为或者曾作为污水灌溉区的"⟩
theorem rule_81c1a6dd6b79_15 (e : Evidence) (i : Position) :
    review check_81c1a6dd6b79_15 e i = .listed ↔
    e.applies check_81c1a6dd6b79_15 i (words check_81c1a6dd6b79_15 i) = .yes ∧
    e.fact check_81c1a6dd6b79_15 i (words check_81c1a6dd6b79_15 i) = .yes :=
  positive_iff check_81c1a6dd6b79_15 e i
example : tests check_81c1a6dd6b79_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省地方立法条例》
https://flk.npc.gov.cn/detail?id=ff80818189b5c330018a02bed3e73934
原文节选
第十九条（节选）　地方性法规的名称一般采用条例、实施办法、规定、决定、规则等形式：（一）对某一事项进行比较全面、系统规定的，一般采用条例；（二）为贯彻实施法律、行政法规进行具体、详细规定的，一般采用实施办法；
按引导语核对前两项的归属
-/
def check_acb76ce5812d_19 : Rule :=
  ⟨"地方性法规的名称一般采用条例、实施办法、规定、决定、规则等形式", .member, "对某一事项进行比较全面、系统规定的，一般采用条例", "为贯彻实施法律、行政法规进行具体、详细规定的，一般采用实施办法"⟩
theorem rule_acb76ce5812d_19 (e : Evidence) (i : Position) :
    review check_acb76ce5812d_19 e i = .listed ↔
    e.applies check_acb76ce5812d_19 i (words check_acb76ce5812d_19 i) = .yes ∧
    e.fact check_acb76ce5812d_19 i (words check_acb76ce5812d_19 i) = .yes :=
  positive_iff check_acb76ce5812d_19 e i
example : tests check_acb76ce5812d_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877f96d35e6
原文节选
第七条（节选）　按照法律、行政法规的规定划入基本农田保护区的耕地面积未达到上级人民政府下达的指标的，可以根据实际情况，将下列农用地划入基本农田：（一）土地开发、整理后新增加的集中连片、水利设施条件较好，土壤肥力较高的耕地；（二）原来是耕地，农业结构调整中用于畜牧养殖和水产养殖，在土地利用总体规划期内可以还耕的；
按引导语核对前两项的归属
-/
def check_701435618c7e_7 : Rule :=
  ⟨"按照法律、行政法规的规定划入基本农田保护区的耕地面积未达到上级人民政府下达的指标的，可以根据实际情况，将下列农用地划入基本农田", .member, "土地开发、整理后新增加的集中连片、水利设施条件较好，土壤肥力较高的耕地", "原来是耕地，农业结构调整中用于畜牧养殖和水产养殖，在土地利用总体规划期内可以还耕的"⟩
theorem rule_701435618c7e_7 (e : Evidence) (i : Position) :
    review check_701435618c7e_7 e i = .listed ↔
    e.applies check_701435618c7e_7 i (words check_701435618c7e_7 i) = .yes ∧
    e.fact check_701435618c7e_7 i (words check_701435618c7e_7 i) = .yes :=
  positive_iff check_701435618c7e_7 e i
example : tests check_701435618c7e_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a0196b7b0b26ba
原文节选
第七十三条（节选）　各级人民政府、负有大气环境保护监督管理职责的部门、机构有下列行为之一的，对负有责任的领导人员和直接责任人员给予记过、记大过或者降级处分；造成严重后果的，给予撤职或者开除处分；构成犯罪的，依法追究刑事责任：（一）违反法律法规、主体功能区定位、生态环境保护规划等盲目决策，致使大气环境遭受破坏；（二）在职责范围内对严重大气污染事件处置不力导致严重后果；
按引导语核对前两项的归属
-/
def check_72943cdb3206_73 : Rule :=
  ⟨"各级人民政府、负有大气环境保护监督管理职责的部门、机构有下列行为之一的，对负有责任的领导人员和直接责任人员给予记过、记大过或者降级处分；造成严重后果的，给予撤职或者开除处分；构成犯罪的，依法追究刑事责任", .member, "违反法律法规、主体功能区定位、生态环境保护规划等盲目决策，致使大气环境遭受破坏", "在职责范围内对严重大气污染事件处置不力导致严重后果"⟩
theorem rule_72943cdb3206_73 (e : Evidence) (i : Position) :
    review check_72943cdb3206_73 e i = .listed ↔
    e.applies check_72943cdb3206_73 i (words check_72943cdb3206_73 i) = .yes ∧
    e.fact check_72943cdb3206_73 i (words check_72943cdb3206_73 i) = .yes :=
  positive_iff check_72943cdb3206_73 e i
example : tests check_72943cdb3206_73 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省奖励和保护见义勇为条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128189a3a5954
原文节选
第三十七条（节选）　综治机构及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）在见义勇为行为申报、见义勇为行为人确认工作中不按照规定程序办理或者弄虚作假的；（二）因泄露见义勇为行为人及其近亲属要求保密的信息造成人身伤害、财产损失的；
按引导语核对前两项的归属
-/
def check_98777e5c8912_37 : Rule :=
  ⟨"综治机构及其工作人员违反本条例规定，有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "在见义勇为行为申报、见义勇为行为人确认工作中不按照规定程序办理或者弄虚作假的", "因泄露见义勇为行为人及其近亲属要求保密的信息造成人身伤害、财产损失的"⟩
theorem rule_98777e5c8912_37 (e : Evidence) (i : Position) :
    review check_98777e5c8912_37 e i = .listed ↔
    e.applies check_98777e5c8912_37 i (words check_98777e5c8912_37 i) = .yes ∧
    e.fact check_98777e5c8912_37 i (words check_98777e5c8912_37 i) = .yes :=
  positive_iff check_98777e5c8912_37 e i
example : tests check_98777e5c8912_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第十三条（节选）　县级以上人民政府学校主管部门负责所管理学校的下列安全工作：（一）建立健全学校安全管理和预防控制机制，制定学校安全应急预案；（二）对学校安全工作进行检查，督促学校及时消除安全隐患；
按引导语核对前两项的归属
-/
def check_e731cc5329d4_13 : Rule :=
  ⟨"县级以上人民政府学校主管部门负责所管理学校的下列安全工作", .member, "建立健全学校安全管理和预防控制机制，制定学校安全应急预案", "对学校安全工作进行检查，督促学校及时消除安全隐患"⟩
theorem rule_e731cc5329d4_13 (e : Evidence) (i : Position) :
    review check_e731cc5329d4_13 e i = .listed ↔
    e.applies check_e731cc5329d4_13 i (words check_e731cc5329d4_13 i) = .yes ∧
    e.fact check_e731cc5329d4_13 i (words check_e731cc5329d4_13 i) = .yes :=
  positive_iff check_e731cc5329d4_13 e i
example : tests check_e731cc5329d4_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第十四条（节选）　公安机关负责学校下列安全工作：（一）依法保障学校及其周边治安安全；（二）依照国务院《校车安全管理条例》履行校车安全管理的相关职责，加强学校周边道路交通安全管理；
按引导语核对前两项的归属
-/
def check_e731cc5329d4_14 : Rule :=
  ⟨"公安机关负责学校下列安全工作", .member, "依法保障学校及其周边治安安全", "依照国务院《校车安全管理条例》履行校车安全管理的相关职责，加强学校周边道路交通安全管理"⟩
theorem rule_e731cc5329d4_14 (e : Evidence) (i : Position) :
    review check_e731cc5329d4_14 e i = .listed ↔
    e.applies check_e731cc5329d4_14 i (words check_e731cc5329d4_14 i) = .yes ∧
    e.fact check_e731cc5329d4_14 i (words check_e731cc5329d4_14 i) = .yes :=
  positive_iff check_e731cc5329d4_14 e i
example : tests check_e731cc5329d4_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第六十条（节选）　因下列情形之一造成的学生伤害事故，学校已经尽到了教育、管理职责，行为并无不当的，依法不承担责任：（一）地震、雷击、台风、洪水等不可抗的自然因素造成的；（二）来自学校外部的突发性、偶发性侵害造成的；
按引导语核对前两项的归属
-/
def check_e731cc5329d4_60 : Rule :=
  ⟨"因下列情形之一造成的学生伤害事故，学校已经尽到了教育、管理职责，行为并无不当的，依法不承担责任", .member, "地震、雷击、台风、洪水等不可抗的自然因素造成的", "来自学校外部的突发性、偶发性侵害造成的"⟩
theorem rule_e731cc5329d4_60 (e : Evidence) (i : Position) :
    review check_e731cc5329d4_60 e i = .listed ↔
    e.applies check_e731cc5329d4_60 i (words check_e731cc5329d4_60 i) = .yes ∧
    e.fact check_e731cc5329d4_60 i (words check_e731cc5329d4_60 i) = .yes :=
  positive_iff check_e731cc5329d4_60 e i
example : tests check_e731cc5329d4_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第六十四条（节选）　违反本条例规定，县级以上人民政府有下列行为之一的，由上级人民政府责令限期改正；造成学校安全事故的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未保障公办学校安全工作所必需经费的；（二）未建立学校安全保障和风险防控机制的；
按引导语核对前两项的归属
-/
def check_e731cc5329d4_64 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府有下列行为之一的，由上级人民政府责令限期改正；造成学校安全事故的，对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "未保障公办学校安全工作所必需经费的", "未建立学校安全保障和风险防控机制的"⟩
theorem rule_e731cc5329d4_64 (e : Evidence) (i : Position) :
    review check_e731cc5329d4_64 e i = .listed ↔
    e.applies check_e731cc5329d4_64 i (words check_e731cc5329d4_64 i) = .yes ∧
    e.fact check_e731cc5329d4_64 i (words check_e731cc5329d4_64 i) = .yes :=
  positive_iff check_e731cc5329d4_64 e i
example : tests check_e731cc5329d4_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省学校安全条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb80188fc0ce185027f
原文节选
第六十五条（节选）　违反本条例规定，县级以上人民政府学校主管部门及其工作人员有下列行为之一的，由本级人民政府或者上级主管部门责令限期改正；造成学校安全事故的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未建立学校安全工作制度的；（二）未对学校安全工作进行检查，督促学校及时消除安全隐患的；
按引导语核对前两项的归属
-/
def check_e731cc5329d4_65 : Rule :=
  ⟨"违反本条例规定，县级以上人民政府学校主管部门及其工作人员有下列行为之一的，由本级人民政府或者上级主管部门责令限期改正；造成学校安全事故的，对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "未建立学校安全工作制度的", "未对学校安全工作进行检查，督促学校及时消除安全隐患的"⟩
theorem rule_e731cc5329d4_65 (e : Evidence) (i : Position) :
    review check_e731cc5329d4_65 e i = .listed ↔
    e.applies check_e731cc5329d4_65 i (words check_e731cc5329d4_65 i) = .yes ∧
    e.fact check_e731cc5329d4_65 i (words check_e731cc5329d4_65 i) = .yes :=
  positive_iff check_e731cc5329d4_65 e i
example : tests check_e731cc5329d4_65 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ecc5bf240255e
原文节选
第十九条（节选）　生产经营单位应当建立健全下列安全生产规章制度：（一）全员安全生产责任制及其监督考核机制，安全生产标准化、管理台账、档案制度以及会议机制；（二）安全生产检查、安全风险分级管控、隐患排查治理和重大危险源管理制度；
按引导语核对前两项的归属
-/
def check_16c5d607e5bb_19 : Rule :=
  ⟨"生产经营单位应当建立健全下列安全生产规章制度", .member, "全员安全生产责任制及其监督考核机制，安全生产标准化、管理台账、档案制度以及会议机制", "安全生产检查、安全风险分级管控、隐患排查治理和重大危险源管理制度"⟩
theorem rule_16c5d607e5bb_19 (e : Evidence) (i : Position) :
    review check_16c5d607e5bb_19 e i = .listed ↔
    e.applies check_16c5d607e5bb_19 i (words check_16c5d607e5bb_19 i) = .yes ∧
    e.fact check_16c5d607e5bb_19 i (words check_16c5d607e5bb_19 i) = .yes :=
  positive_iff check_16c5d607e5bb_19 e i
example : tests check_16c5d607e5bb_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff80808174686e4f01746caff62d01d0
原文节选
第三条（节选）　居民委员会的任务：（一）宣传宪法、法律、法规和国家的政策，教育居民自觉遵守和执行；（二）执行居民会议的决议、决定；
按引导语核对前两项的归属
-/
def check_a2f8cfbacd3c_3 : Rule :=
  ⟨"居民委员会的任务", .member, "宣传宪法、法律、法规和国家的政策，教育居民自觉遵守和执行", "执行居民会议的决议、决定"⟩
theorem rule_a2f8cfbacd3c_3 (e : Evidence) (i : Position) :
    review check_a2f8cfbacd3c_3 e i = .listed ↔
    e.applies check_a2f8cfbacd3c_3 i (words check_a2f8cfbacd3c_3 i) = .yes ∧
    e.fact check_a2f8cfbacd3c_3 i (words check_a2f8cfbacd3c_3 i) = .yes :=
  positive_iff check_a2f8cfbacd3c_3 e i
example : tests check_a2f8cfbacd3c_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193b8ac132c75cd
原文节选
第十四条（节选）　企业、事业单位、社会组织违反劳动法律法规规定，有下列侵犯职工劳动权益情形的，工会应当代表职工与企业、事业单位、社会组织交涉，要求企业、事业单位、社会组织采取措施予以改正；企业、事业单位、社会组织应当予以研究处理，并向工会作出答复；企业、事业单位、社会组织拒不改正的，工会可以提请当地人民政府依法作出处理：（一）克扣、拖欠职工工资；（二）不提供劳动安全卫生条件；
按引导语核对前两项的归属
-/
def check_a3679e52960b_14 : Rule :=
  ⟨"企业、事业单位、社会组织违反劳动法律法规规定，有下列侵犯职工劳动权益情形的，工会应当代表职工与企业、事业单位、社会组织交涉，要求企业、事业单位、社会组织采取措施予以改正；企业、事业单位、社会组织应当予以研究处理，并向工会作出答复；企业、事业单位、社会组织拒不改正的，工会可以提请当地人民政府依法作出处理", .member, "克扣、拖欠职工工资", "不提供劳动安全卫生条件"⟩
theorem rule_a3679e52960b_14 (e : Evidence) (i : Position) :
    review check_a3679e52960b_14 e i = .listed ↔
    e.applies check_a3679e52960b_14 i (words check_a3679e52960b_14 i) = .yes ∧
    e.fact check_a3679e52960b_14 i (words check_a3679e52960b_14 i) = .yes :=
  positive_iff check_a3679e52960b_14 e i
example : tests check_a3679e52960b_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f08c61e3a
原文节选
第五条（节选）　父母或者其他监护人、学校教师应当对未成年人进行教育，预防和制止其下列行为：（一）旷课、辍学、流浪或者夜出不归；（二）妨碍公共秩序，破坏公共卫生；
按引导语核对前两项的归属
-/
def check_49adac10ca29_5 : Rule :=
  ⟨"父母或者其他监护人、学校教师应当对未成年人进行教育，预防和制止其下列行为", .member, "旷课、辍学、流浪或者夜出不归", "妨碍公共秩序，破坏公共卫生"⟩
theorem rule_49adac10ca29_5 (e : Evidence) (i : Position) :
    review check_49adac10ca29_5 e i = .listed ↔
    e.applies check_49adac10ca29_5 i (words check_49adac10ca29_5 i) = .yes ∧
    e.fact check_49adac10ca29_5 i (words check_49adac10ca29_5 i) = .yes :=
  positive_iff check_49adac10ca29_5 e i
example : tests check_49adac10ca29_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba688825240168974709580145
原文节选
第二十四条（节选）　自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）冒用、滥用、篡改红十字标志和名称的；（二）利用红十字标志和名称牟利的；
按引导语核对前两项的归属
-/
def check_a338067dce67_24 : Rule :=
  ⟨"自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "冒用、滥用、篡改红十字标志和名称的", "利用红十字标志和名称牟利的"⟩
theorem rule_a338067dce67_24 (e : Evidence) (i : Position) :
    review check_a338067dce67_24 e i = .listed ↔
    e.applies check_a338067dce67_24 i (words check_a338067dce67_24 i) = .yes ∧
    e.fact check_a338067dce67_24 i (words check_a338067dce67_24 i) = .yes :=
  positive_iff check_a338067dce67_24 e i
example : tests check_a338067dce67_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第七十七条（节选）　机动车驾驶人有下列行为之一的，处以二百元罚款：（一）驾驶未安装机动车号牌的机动车上道路行驶的；（二）未按规定安装或者故意遮挡、污损机动车号牌的；
按引导语核对前两项的归属
-/
def check_50416c5d08e1_77 : Rule :=
  ⟨"机动车驾驶人有下列行为之一的，处以二百元罚款", .member, "驾驶未安装机动车号牌的机动车上道路行驶的", "未按规定安装或者故意遮挡、污损机动车号牌的"⟩
theorem rule_50416c5d08e1_77 (e : Evidence) (i : Position) :
    review check_50416c5d08e1_77 e i = .listed ↔
    e.applies check_50416c5d08e1_77 i (words check_50416c5d08e1_77 i) = .yes ∧
    e.fact check_50416c5d08e1_77 i (words check_50416c5d08e1_77 i) = .yes :=
  positive_iff check_50416c5d08e1_77 e i
example : tests check_50416c5d08e1_77 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817cbadfae017ccb171a485044
原文节选
第七十八条（节选）　机动车驾驶人有下列违反高速公路通行规定行为之一的，处以二百元罚款：（一）驾驶禁止驶入高速公路的机动车行驶高速公路的；（二）低于规定的最低时速行驶的；
按引导语核对前两项的归属
-/
def check_50416c5d08e1_78 : Rule :=
  ⟨"机动车驾驶人有下列违反高速公路通行规定行为之一的，处以二百元罚款", .member, "驾驶禁止驶入高速公路的机动车行驶高速公路的", "低于规定的最低时速行驶的"⟩
theorem rule_50416c5d08e1_78 (e : Evidence) (i : Position) :
    review check_50416c5d08e1_78 e i = .listed ↔
    e.applies check_50416c5d08e1_78 i (words check_50416c5d08e1_78 i) = .yes ∧
    e.fact check_50416c5d08e1_78 i (words check_50416c5d08e1_78 i) = .yes :=
  positive_iff check_50416c5d08e1_78 e i
example : tests check_50416c5d08e1_78 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b
原文节选
第十二条（节选）　游行在行进中遇有下列不可预料的情形之一，不能按照许可的路线行进时，人民警察现场负责人有权改变游行队伍的行进路线：（一）发生重大交通事故或者交通堵塞的；（二）发生火灾或者其他自然灾害的；
按引导语核对前两项的归属
-/
def check_899137d7a792_12 : Rule :=
  ⟨"游行在行进中遇有下列不可预料的情形之一，不能按照许可的路线行进时，人民警察现场负责人有权改变游行队伍的行进路线", .member, "发生重大交通事故或者交通堵塞的", "发生火灾或者其他自然灾害的"⟩
theorem rule_899137d7a792_12 (e : Evidence) (i : Position) :
    review check_899137d7a792_12 e i = .listed ↔
    e.applies check_899137d7a792_12 i (words check_899137d7a792_12 i) = .yes ∧
    e.fact check_899137d7a792_12 i (words check_899137d7a792_12 i) = .yes :=
  positive_iff check_899137d7a792_12 e i
example : tests check_899137d7a792_12 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省实施《中华人民共和国集会游行示威法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ebc9bff53693b
原文节选
第十三条（节选）　依法举行集会、游行、示威过程中，组织者和参加者必须遵守下列事项：（一）服从人民警察的指挥，维护公共安全、公共秩序和公共卫生；（二）不得发表、呼喊、散发与集会、游行、示威目的不相符的演说、口号、宣传品；
按引导语核对前两项的归属
-/
def check_899137d7a792_13 : Rule :=
  ⟨"依法举行集会、游行、示威过程中，组织者和参加者必须遵守下列事项", .member, "服从人民警察的指挥，维护公共安全、公共秩序和公共卫生", "不得发表、呼喊、散发与集会、游行、示威目的不相符的演说、口号、宣传品"⟩
theorem rule_899137d7a792_13 (e : Evidence) (i : Position) :
    review check_899137d7a792_13 e i = .listed ↔
    e.applies check_899137d7a792_13 i (words check_899137d7a792_13 i) = .yes ∧
    e.fact check_899137d7a792_13 i (words check_899137d7a792_13 i) = .yes :=
  positive_iff check_899137d7a792_13 e i
example : tests check_899137d7a792_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省征兵工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819150415e019168964d953303
原文节选
第七条（节选）　兵役机关和有关部门在本级人民政府征兵办公室的统一组织下，按照职责分工做好下列征兵工作：（一）兵役机关负责会同宣传部门制定征兵宣传方案、开展征兵宣传，依法做好兵役登记、通知应征等征兵准备和送兵工作，会同有关部门对征兵工作实施监督检查；（二）教育部门负责核查应征公民的文化程度信息，按规定落实国家教育资助、退役后入学或者复学等大学生入伍优惠政策，指导普通高等学校、中等职业学校、普通高中开展征兵宣传；
按引导语核对前两项的归属
-/
def check_e6db9c955604_7 : Rule :=
  ⟨"兵役机关和有关部门在本级人民政府征兵办公室的统一组织下，按照职责分工做好下列征兵工作", .member, "兵役机关负责会同宣传部门制定征兵宣传方案、开展征兵宣传，依法做好兵役登记、通知应征等征兵准备和送兵工作，会同有关部门对征兵工作实施监督检查", "教育部门负责核查应征公民的文化程度信息，按规定落实国家教育资助、退役后入学或者复学等大学生入伍优惠政策，指导普通高等学校、中等职业学校、普通高中开展征兵宣传"⟩
theorem rule_e6db9c955604_7 (e : Evidence) (i : Position) :
    review check_e6db9c955604_7 e i = .listed ↔
    e.applies check_e6db9c955604_7 i (words check_e6db9c955604_7 i) = .yes ∧
    e.fact check_e6db9c955604_7 i (words check_e6db9c955604_7 i) = .yes :=
  positive_iff check_e6db9c955604_7 e i
example : tests check_e6db9c955604_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第三十五条（节选）　律师应当依法履行职责，不得以下列不正当方式影响依法办理案件：（一）未经当事人委托或者法律援助机构指派，以律师名义为当事人提供法律服务、介入案件，干扰依法办理案件；（二）对本人或者其他律师正在办理的案件进行歪曲、有误导性的宣传和评论，恶意炒作案件；
按引导语核对前两项的归属
-/
def check_bc4e25ffa328_35 : Rule :=
  ⟨"律师应当依法履行职责，不得以下列不正当方式影响依法办理案件", .member, "未经当事人委托或者法律援助机构指派，以律师名义为当事人提供法律服务、介入案件，干扰依法办理案件", "对本人或者其他律师正在办理的案件进行歪曲、有误导性的宣传和评论，恶意炒作案件"⟩
theorem rule_bc4e25ffa328_35 (e : Evidence) (i : Position) :
    review check_bc4e25ffa328_35 e i = .listed ↔
    e.applies check_bc4e25ffa328_35 i (words check_bc4e25ffa328_35 i) = .yes ∧
    e.fact check_bc4e25ffa328_35 i (words check_bc4e25ffa328_35 i) = .yes :=
  positive_iff check_bc4e25ffa328_35 e i
example : tests check_bc4e25ffa328_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省律师执业保障和规范条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb617a3f0f016188127ab3015f
原文节选
第五十条（节选）　国家机关、有关单位及其工作人员有下列情形之一的，由其主管部门或者监察机关责令改正；情节较重的，对直接负责的主管人员或者其他直接责任人员给予警告、记过、记大过处分；情节严重的，给予降级、撤职、开除处分；构成犯罪的，依法追究刑事责任：（一）无正当理由拒不接收律师提交的委托手续、案件材料，拒不告知案件有关情况的；（二）不配合、不协助或者阻碍律师依法收集证据，应当按照律师申请履行调查职责而没有履行，应当签发调查令而不予签发的；
按引导语核对前两项的归属
-/
def check_bc4e25ffa328_50 : Rule :=
  ⟨"国家机关、有关单位及其工作人员有下列情形之一的，由其主管部门或者监察机关责令改正；情节较重的，对直接负责的主管人员或者其他直接责任人员给予警告、记过、记大过处分；情节严重的，给予降级、撤职、开除处分；构成犯罪的，依法追究刑事责任", .member, "无正当理由拒不接收律师提交的委托手续、案件材料，拒不告知案件有关情况的", "不配合、不协助或者阻碍律师依法收集证据，应当按照律师申请履行调查职责而没有履行，应当签发调查令而不予签发的"⟩
theorem rule_bc4e25ffa328_50 (e : Evidence) (i : Position) :
    review check_bc4e25ffa328_50 e i = .listed ↔
    e.applies check_bc4e25ffa328_50 i (words check_bc4e25ffa328_50 i) = .yes ∧
    e.fact check_bc4e25ffa328_50 i (words check_bc4e25ffa328_50 i) = .yes :=
  positive_iff check_bc4e25ffa328_50 e i
example : tests check_bc4e25ffa328_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017ccb284b015b64
原文节选
第三十三条（节选）　志愿服务的经费来源：（一）政府财政支持；（二）社会捐赠和资助；
按引导语核对前两项的归属
-/
def check_7e0768fe959d_33 : Rule :=
  ⟨"志愿服务的经费来源", .member, "政府财政支持", "社会捐赠和资助"⟩
theorem rule_7e0768fe959d_33 (e : Evidence) (i : Position) :
    review check_7e0768fe959d_33 e i = .listed ↔
    e.applies check_7e0768fe959d_33 i (words check_7e0768fe959d_33 i) = .yes ∧
    e.fact check_7e0768fe959d_33 i (words check_7e0768fe959d_33 i) = .yes :=
  positive_iff check_7e0768fe959d_33 e i
example : tests check_7e0768fe959d_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第九条（节选）　公民应当遵守公共场所礼仪和管理规范，爱护公共设施、设备，维护公共秩序，自觉遵守下列规定：（一）着装整洁得体，举止文明；（二）等候服务依次排队，使用电梯时先下后上；
按引导语核对前两项义务
-/
def check_011995cd4a72_9 : Rule :=
  ⟨"公民应当遵守公共场所礼仪和管理规范，爱护公共设施、设备，维护公共秩序，自觉遵守下列规定", .must, "着装整洁得体，举止文明", "等候服务依次排队，使用电梯时先下后上"⟩
theorem rule_011995cd4a72_9 (e : Evidence) (i : Position) :
    review check_011995cd4a72_9 e i = .fulfilled ↔
    e.applies check_011995cd4a72_9 i (words check_011995cd4a72_9 i) = .yes ∧
    e.fact check_011995cd4a72_9 i (words check_011995cd4a72_9 i) = .yes :=
  positive_iff check_011995cd4a72_9 e i
example : tests check_011995cd4a72_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河北省文明行为促进条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016bc0f3c8ae2d54
原文节选
第十一条（节选）　公民应当遵守文明出行行为规范和道路交通安全管理规定，维护交通秩序与安全，自觉遵守下列规定：（一）按照有效客票记载的时间、班次和座位号乘坐，不得强占他人座位；（二）乘坐公共交通工具时，遵守乘坐规则，有序排队；
按引导语核对前两项的归属
-/
def check_011995cd4a72_11 : Rule :=
  ⟨"公民应当遵守文明出行行为规范和道路交通安全管理规定，维护交通秩序与安全，自觉遵守下列规定", .member, "按照有效客票记载的时间、班次和座位号乘坐，不得强占他人座位", "乘坐公共交通工具时，遵守乘坐规则，有序排队"⟩
theorem rule_011995cd4a72_11 (e : Evidence) (i : Position) :
    review check_011995cd4a72_11 e i = .listed ↔
    e.applies check_011995cd4a72_11 i (words check_011995cd4a72_11 i) = .yes ∧
    e.fact check_011995cd4a72_11 i (words check_011995cd4a72_11 i) = .yes :=
  positive_iff check_011995cd4a72_11 e i
example : tests check_011995cd4a72_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省新闻工作管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128754da53334
原文节选
第二十八条（节选）　新闻单位不得发表含有下列内容的新闻：（一）反对宪法确定的基本原则的；（二）危害国家统一、主权和领土完整的；
按引导语核对前两项禁止事项
-/
def check_8a75f6250797_28 : Rule :=
  ⟨"新闻单位不得发表含有下列内容的新闻", .ban, "反对宪法确定的基本原则的", "危害国家统一、主权和领土完整的"⟩
theorem rule_8a75f6250797_28 (e : Evidence) (i : Position) :
    review check_8a75f6250797_28 e i = .prohibited ↔
    e.applies check_8a75f6250797_28 i (words check_8a75f6250797_28 i) = .yes ∧
    e.fact check_8a75f6250797_28 i (words check_8a75f6250797_28 i) = .yes :=
  positive_iff check_8a75f6250797_28 e i
example : tests check_8a75f6250797_28 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《河北省母婴保健条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a13ffdfd63bec
原文节选
第三十条（节选）　县级以上人民政府卫生行政部门行使下列监督管理职权：（一）组织实施本地区母婴保健工作发展规划；（二）对《母婴保健法》和本条例的执行情况进行监督检查；
按引导语核对前两项的归属
-/
def check_78aeaaba71f9_30 : Rule :=
  ⟨"县级以上人民政府卫生行政部门行使下列监督管理职权", .member, "组织实施本地区母婴保健工作发展规划", "对《母婴保健法》和本条例的执行情况进行监督检查"⟩
theorem rule_78aeaaba71f9_30 (e : Evidence) (i : Position) :
    review check_78aeaaba71f9_30 e i = .listed ↔
    e.applies check_78aeaaba71f9_30 i (words check_78aeaaba71f9_30 i) = .yes ∧
    e.fact check_78aeaaba71f9_30 i (words check_78aeaaba71f9_30 i) = .yes :=
  positive_iff check_78aeaaba71f9_30 e i
example : tests check_78aeaaba71f9_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0221c5ce0ef9
原文节选
第十三条（节选）　除法律、法规另有规定外，政府采购的采购人、依法必须招标的项目的招标人以及相关代理机构，不得实施下列限制或者排斥民营经济组织的行为：（一）限定供应商、投标人的所有制形式、组织形式或者股权结构；（二）以不必要的登记注册或者设立分支机构等作为参与政府采购、投标活动的资格条件；
按引导语核对前两项的归属
-/
def check_f6a8a87281b7_13 : Rule :=
  ⟨"除法律、法规另有规定外，政府采购的采购人、依法必须招标的项目的招标人以及相关代理机构，不得实施下列限制或者排斥民营经济组织的行为", .member, "限定供应商、投标人的所有制形式、组织形式或者股权结构", "以不必要的登记注册或者设立分支机构等作为参与政府采购、投标活动的资格条件"⟩
theorem rule_f6a8a87281b7_13 (e : Evidence) (i : Position) :
    review check_f6a8a87281b7_13 e i = .listed ↔
    e.applies check_f6a8a87281b7_13 i (words check_f6a8a87281b7_13 i) = .yes ∧
    e.fact check_f6a8a87281b7_13 i (words check_f6a8a87281b7_13 i) = .yes :=
  positive_iff check_f6a8a87281b7_13 e i
example : tests check_f6a8a87281b7_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省水文管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018ca4fa21957f87
原文节选
第二十九条（节选）　在水文测验河段和观测场地的保护范围内禁止进行下列活动：（一）建设、设置影响水文观测的建筑物、构筑物和其他障碍物；（二）种植林木和高秆农作物；
按引导语核对前两项禁止事项
-/
def check_27b0267123e0_29 : Rule :=
  ⟨"在水文测验河段和观测场地的保护范围内禁止进行下列活动", .ban, "建设、设置影响水文观测的建筑物、构筑物和其他障碍物", "种植林木和高秆农作物"⟩
theorem rule_27b0267123e0_29 (e : Evidence) (i : Position) :
    review check_27b0267123e0_29 e i = .prohibited ↔
    e.applies check_27b0267123e0_29 i (words check_27b0267123e0_29 i) = .yes ∧
    e.fact check_27b0267123e0_29 i (words check_27b0267123e0_29 i) = .yes :=
  positive_iff check_27b0267123e0_29 e i
example : tests check_27b0267123e0_29 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《河北省沿海船舶边防治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe34e53f53
原文节选
第二十五条（节选）　公安边防机关及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）不依法办理出海边防证件的；（二）发现违反本条例的行为不依法处理的；
按引导语核对前两项的归属
-/
def check_5fe9abf6c46b_25 : Rule :=
  ⟨"公安边防机关及其工作人员有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "不依法办理出海边防证件的", "发现违反本条例的行为不依法处理的"⟩
theorem rule_5fe9abf6c46b_25 (e : Evidence) (i : Position) :
    review check_5fe9abf6c46b_25 e i = .listed ↔
    e.applies check_5fe9abf6c46b_25 i (words check_5fe9abf6c46b_25 i) = .yes ∧
    e.fact check_5fe9abf6c46b_25 i (words check_5fe9abf6c46b_25 i) = .yes :=
  positive_iff check_5fe9abf6c46b_25 e i
example : tests check_5fe9abf6c46b_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193afbae2a35968
原文节选
第三十条（节选）　申请人有材料证明属于下列人员之一的，免予核查经济困难状况：（一）无固定生活来源的未成年人、老年人、残疾人等特定群体；（二）社会救助、司法救助或者优抚对象；
按引导语核对前两项的归属
-/
def check_78fa0e06bc4f_30 : Rule :=
  ⟨"申请人有材料证明属于下列人员之一的，免予核查经济困难状况", .member, "无固定生活来源的未成年人、老年人、残疾人等特定群体", "社会救助、司法救助或者优抚对象"⟩
theorem rule_78fa0e06bc4f_30 (e : Evidence) (i : Position) :
    review check_78fa0e06bc4f_30 e i = .listed ↔
    e.applies check_78fa0e06bc4f_30 i (words check_78fa0e06bc4f_30 i) = .yes ∧
    e.fact check_78fa0e06bc4f_30 i (words check_78fa0e06bc4f_30 i) = .yes :=
  positive_iff check_78fa0e06bc4f_30 e i
example : tests check_78fa0e06bc4f_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192ad9f7bde0401
原文节选
第十二条（节选）　乡镇人民政府、街道办事处应当履行下列消防工作职责：（一）成立消防工作领导组织，明确专人和机构负责消防工作，开展火灾隐患排查整治、消防宣传教育；（二）根据县级消防规划，结合本地实际制定消防规划或者方案，并负责组织实施；
按引导语核对前两项义务
-/
def check_7f6d626aee9b_12 : Rule :=
  ⟨"乡镇人民政府、街道办事处应当履行下列消防工作职责", .must, "成立消防工作领导组织，明确专人和机构负责消防工作，开展火灾隐患排查整治、消防宣传教育", "根据县级消防规划，结合本地实际制定消防规划或者方案，并负责组织实施"⟩
theorem rule_7f6d626aee9b_12 (e : Evidence) (i : Position) :
    review check_7f6d626aee9b_12 e i = .fulfilled ↔
    e.applies check_7f6d626aee9b_12 i (words check_7f6d626aee9b_12 i) = .yes ∧
    e.fact check_7f6d626aee9b_12 i (words check_7f6d626aee9b_12 i) = .yes :=
  positive_iff check_7f6d626aee9b_12 e i
example : tests check_7f6d626aee9b_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河北省电信设施建设和保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281a64555b5d
原文节选
第三十四条（节选）　本条例下列用语的含义：（一）通信设备，是指通信铁塔、基站、中继站、微波站、直放站、室内分布系统、无线局域网（WLAN）系统、有线接入设备、公用电话终端等；（二）通信线路，是指光（电）缆、电力电缆等，交接箱、分（配）线盒等，管道、槽道、人井（手孔），电杆、拉线、吊线、挂钩等支撑加固和保护装置，标石、标志标牌、井盖等附属配套设施；
按引导语核对前两项的归属
-/
def check_a9ba5b68939c_34 : Rule :=
  ⟨"本条例下列用语的含义", .member, "通信设备，是指通信铁塔、基站、中继站、微波站、直放站、室内分布系统、无线局域网（WLAN）系统、有线接入设备、公用电话终端等", "通信线路，是指光（电）缆、电力电缆等，交接箱、分（配）线盒等，管道、槽道、人井（手孔），电杆、拉线、吊线、挂钩等支撑加固和保护装置，标石、标志标牌、井盖等附属配套设施"⟩
theorem rule_a9ba5b68939c_34 (e : Evidence) (i : Position) :
    review check_a9ba5b68939c_34 e i = .listed ↔
    e.applies check_a9ba5b68939c_34 i (words check_a9ba5b68939c_34 i) = .yes ∧
    e.fact check_a9ba5b68939c_34 i (words check_a9ba5b68939c_34 i) = .yes :=
  positive_iff check_a9ba5b68939c_34 e i
example : tests check_a9ba5b68939c_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省电力条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7ecd40198e93ccb064f43
原文节选
第六十四条（节选）　本条例下列用语的含义：（一）电力企业，包括发电企业、供电企业和售电企业。发电企业是指取得发电类电力业务许可，依法从事电能生产，将水能、化石能源、核能以及太阳能、风能、生物质能、地热能、海洋能等转换为电能的企业；供电企业是指投资、建设、运营和维护输配电网，拥有电网资产，取得输（供）电类电力业务许可，负责电网调度运行、提供输配电服务或者向其供电营业区电力用户提供供电服务的企业；售电企业是指通过电力市场进行电力交易，向电力用户提供售电服务的企业；（二）电力需求响应，是指应对短时电力供需紧张、新能源电力消纳困难等情况，通过经济激励为主的措施，引导电力用户根据电力系统运行的需求自愿调整用电行为，实现削峰填谷，提高电力系统灵活性，保障电力系统安全稳定运行，促进新能源电力消纳；
按引导语核对前两项的归属
-/
def check_7cba8fe9d43a_64 : Rule :=
  ⟨"本条例下列用语的含义", .member, "电力企业，包括发电企业、供电企业和售电企业。发电企业是指取得发电类电力业务许可，依法从事电能生产，将水能、化石能源、核能以及太阳能、风能、生物质能、地热能、海洋能等转换为电能的企业；供电企业是指投资、建设、运营和维护输配电网，拥有电网资产，取得输（供）电类电力业务许可，负责电网调度运行、提供输配电服务或者向其供电营业区电力用户提供供电服务的企业；售电企业是指通过电力市场进行电力交易，向电力用户提供售电服务的企业", "电力需求响应，是指应对短时电力供需紧张、新能源电力消纳困难等情况，通过经济激励为主的措施，引导电力用户根据电力系统运行的需求自愿调整用电行为，实现削峰填谷，提高电力系统灵活性，保障电力系统安全稳定运行，促进新能源电力消纳"⟩
theorem rule_7cba8fe9d43a_64 (e : Evidence) (i : Position) :
    review check_7cba8fe9d43a_64 e i = .listed ↔
    e.applies check_7cba8fe9d43a_64 i (words check_7cba8fe9d43a_64 i) = .yes ∧
    e.fact check_7cba8fe9d43a_64 i (words check_7cba8fe9d43a_64 i) = .yes :=
  positive_iff check_7cba8fe9d43a_64 e i
example : tests check_7cba8fe9d43a_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省电动自行车管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e008eb5017e0539caae0e09
原文节选
第二十五条（节选）　驾驶电动自行车上路行驶不得有下列影响通行安全的行为：（一）驾驶拼装或者违法加装、改装的电动自行车；（二）互相追逐、超速行驶、逆向行驶；
按引导语核对前两项禁止事项
-/
def check_5929cc01053f_25 : Rule :=
  ⟨"驾驶电动自行车上路行驶不得有下列影响通行安全的行为", .ban, "驾驶拼装或者违法加装、改装的电动自行车", "互相追逐、超速行驶、逆向行驶"⟩
theorem rule_5929cc01053f_25 (e : Evidence) (i : Position) :
    review check_5929cc01053f_25 e i = .prohibited ↔
    e.applies check_5929cc01053f_25 i (words check_5929cc01053f_25 i) = .yes ∧
    e.fact check_5929cc01053f_25 i (words check_5929cc01053f_25 i) = .yes :=
  positive_iff check_5929cc01053f_25 e i
example : tests check_5929cc01053f_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文节选
第五条（节选）　公安机关负责租赁房屋治安管理工作，履行下列职责：（一）负责出租人、承租人及其所有居住人员相关信息登记、查核工作，督促依法报送租赁房屋治安管理相关信息；（二）建立租赁房屋治安状况通报制度；
按引导语核对前两项义务
-/
def check_4158a3f5597b_5 : Rule :=
  ⟨"公安机关负责租赁房屋治安管理工作，履行下列职责", .must, "负责出租人、承租人及其所有居住人员相关信息登记、查核工作，督促依法报送租赁房屋治安管理相关信息", "建立租赁房屋治安状况通报制度"⟩
theorem rule_4158a3f5597b_5 (e : Evidence) (i : Position) :
    review check_4158a3f5597b_5 e i = .fulfilled ↔
    e.applies check_4158a3f5597b_5 i (words check_4158a3f5597b_5 i) = .yes ∧
    e.fact check_4158a3f5597b_5 i (words check_4158a3f5597b_5 i) = .yes :=
  positive_iff check_4158a3f5597b_5 e i
example : tests check_4158a3f5597b_5 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文节选
第十四条（节选）　出租人应当遵守以下规定：（一）查验承租人的身份证件，不得向无有效身份证件的人员出租房屋；（二）督促承租人中的流动人口、境外人员及时向公安机关申报居住登记、临时住宿登记；
按引导语核对前两项的归属
-/
def check_4158a3f5597b_14 : Rule :=
  ⟨"出租人应当遵守以下规定", .member, "查验承租人的身份证件，不得向无有效身份证件的人员出租房屋", "督促承租人中的流动人口、境外人员及时向公安机关申报居住登记、临时住宿登记"⟩
theorem rule_4158a3f5597b_14 (e : Evidence) (i : Position) :
    review check_4158a3f5597b_14 e i = .listed ↔
    e.applies check_4158a3f5597b_14 i (words check_4158a3f5597b_14 i) = .yes ∧
    e.fact check_4158a3f5597b_14 i (words check_4158a3f5597b_14 i) = .yes :=
  positive_iff check_4158a3f5597b_14 e i
example : tests check_4158a3f5597b_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文节选
第十八条（节选）　承租人应当遵守以下规定：（一）如实向出租人提供有效身份证件；（二）不得擅自向他人转租、转借租赁房屋，承租人经出租人同意，可以将承租房屋转租或者转借他人的，并按照本条例规定报送转租或者转借信息；
按引导语核对前两项的归属
-/
def check_4158a3f5597b_18 : Rule :=
  ⟨"承租人应当遵守以下规定", .member, "如实向出租人提供有效身份证件", "不得擅自向他人转租、转借租赁房屋，承租人经出租人同意，可以将承租房屋转租或者转借他人的，并按照本条例规定报送转租或者转借信息"⟩
theorem rule_4158a3f5597b_18 (e : Evidence) (i : Position) :
    review check_4158a3f5597b_18 e i = .listed ↔
    e.applies check_4158a3f5597b_18 i (words check_4158a3f5597b_18 i) = .yes ∧
    e.fact check_4158a3f5597b_18 i (words check_4158a3f5597b_18 i) = .yes :=
  positive_iff check_4158a3f5597b_18 e i
example : tests check_4158a3f5597b_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省租赁房屋治安管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eda66cde260f7
原文节选
第二十五条（节选）　违反本条例规定，公安、住房和城乡建设、应急管理等有关部门及其工作人员有下列情形之一的，对直接责任人员和直接负责的主管人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违反规定收取费用的；（二）对举报的违法犯罪活动，不依法及时受理和处理的；
按引导语核对前两项的归属
-/
def check_4158a3f5597b_25 : Rule :=
  ⟨"违反本条例规定，公安、住房和城乡建设、应急管理等有关部门及其工作人员有下列情形之一的，对直接责任人员和直接负责的主管人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "违反规定收取费用的", "对举报的违法犯罪活动，不依法及时受理和处理的"⟩
theorem rule_4158a3f5597b_25 (e : Evidence) (i : Position) :
    review check_4158a3f5597b_25 e i = .listed ↔
    e.applies check_4158a3f5597b_25 i (words check_4158a3f5597b_25 i) = .yes ∧
    e.fact check_4158a3f5597b_25 i (words check_4158a3f5597b_25 i) = .yes :=
  positive_iff check_4158a3f5597b_25 e i
example : tests check_4158a3f5597b_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省老年人权益保障条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9688824190168a71f06060860
原文节选
第五十五条（节选）　违反本条例有下列行为之一的，由行为人所在单位、基层群众性自治组织或者老年人组织给予批评教育，责令改正；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）拒绝赡养或者扶养老年人的；（二）歧视、侮辱、虐待或者遗弃老年人的；
按引导语核对前两项的归属
-/
def check_278e2a2c3dd0_55 : Rule :=
  ⟨"违反本条例有下列行为之一的，由行为人所在单位、基层群众性自治组织或者老年人组织给予批评教育，责令改正；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "拒绝赡养或者扶养老年人的", "歧视、侮辱、虐待或者遗弃老年人的"⟩
theorem rule_278e2a2c3dd0_55 (e : Evidence) (i : Position) :
    review check_278e2a2c3dd0_55 e i = .listed ↔
    e.applies check_278e2a2c3dd0_55 i (words check_278e2a2c3dd0_55 i) = .yes ∧
    e.fact check_278e2a2c3dd0_55 i (words check_278e2a2c3dd0_55 i) = .yes :=
  positive_iff check_278e2a2c3dd0_55 e i
example : tests check_278e2a2c3dd0_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省退役军人保障条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c0185762b26441ac1
原文节选
第六十九条（节选）　退役军人工作主管部门及其工作人员有下列行为之一的，由其上级主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）未按照规定确定退役军人安置待遇的；（二）在退役军人安置工作中出具虚假文件的；
按引导语核对前两项的归属
-/
def check_9542cafb405c_69 : Rule :=
  ⟨"退役军人工作主管部门及其工作人员有下列行为之一的，由其上级主管部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "未按照规定确定退役军人安置待遇的", "在退役军人安置工作中出具虚假文件的"⟩
theorem rule_9542cafb405c_69 (e : Evidence) (i : Position) :
    review check_9542cafb405c_69 e i = .listed ↔
    e.applies check_9542cafb405c_69 i (words check_9542cafb405c_69 i) = .yes ∧
    e.fact check_9542cafb405c_69 i (words check_9542cafb405c_69 i) = .yes :=
  positive_iff check_9542cafb405c_69 e i
example : tests check_9542cafb405c_69 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省重点建设项目稽察条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280f6c254fd4
原文节选
第二十二条（节选）　稽察特派员有下列行为之一，依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对被稽察单位违法、违纪问题隐匿不报的；（二）与被稽察单位串通编报虚假稽察报告的；
按引导语核对前两项的归属
-/
def check_a0af615bae36_22 : Rule :=
  ⟨"稽察特派员有下列行为之一，依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "对被稽察单位违法、违纪问题隐匿不报的", "与被稽察单位串通编报虚假稽察报告的"⟩
theorem rule_a0af615bae36_22 (e : Evidence) (i : Position) :
    review check_a0af615bae36_22 e i = .listed ↔
    e.applies check_a0af615bae36_22 i (words check_a0af615bae36_22 i) = .yes ∧
    e.fact check_a0af615bae36_22 i (words check_a0af615bae36_22 i) = .yes :=
  positive_iff check_a0af615bae36_22 e i
example : tests check_a0af615bae36_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《河北省长城保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f88017906ef5bf75ba7
原文节选
第六十四条（节选）　长城保护员未按照本条例规定履行职责，由长城所在地县级人民政府或者其文物主管部门给予批评教育；有下列行为之一并造成严重后果的，予以解聘；构成犯罪的，依法追究刑事责任：（一）发现破坏长城犯罪行为不及时报告的；（二）利用担任长城保护员之便，谋取非法利益的。
按引导语核对前两项的归属
-/
def check_ef59704e481b_64 : Rule :=
  ⟨"长城保护员未按照本条例规定履行职责，由长城所在地县级人民政府或者其文物主管部门给予批评教育；有下列行为之一并造成严重后果的，予以解聘；构成犯罪的，依法追究刑事责任", .member, "发现破坏长城犯罪行为不及时报告的", "利用担任长城保护员之便，谋取非法利益的"⟩
theorem rule_ef59704e481b_64 (e : Evidence) (i : Position) :
    review check_ef59704e481b_64 e i = .listed ↔
    e.applies check_ef59704e481b_64 i (words check_ef59704e481b_64 i) = .yes ∧
    e.fact check_ef59704e481b_64 i (words check_ef59704e481b_64 i) = .yes :=
  positive_iff check_ef59704e481b_64 e i
example : tests check_ef59704e481b_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《衡水湖保护和治理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a0196a20933d41
原文节选
第二十七条（节选）　除法律、行政法规另有规定外，禁止在自然保护区内从事下列行为：（一）过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞；（二）擅自开矿、采石、挖沙、取土；
按引导语核对前两项的归属
-/
def check_98953e5f8e97_27 : Rule :=
  ⟨"除法律、行政法规另有规定外，禁止在自然保护区内从事下列行为", .member, "过度放牧或者滥采野生植物，过度捕捞或者灭绝式捕捞", "擅自开矿、采石、挖沙、取土"⟩
theorem rule_98953e5f8e97_27 (e : Evidence) (i : Position) :
    review check_98953e5f8e97_27 e i = .listed ↔
    e.applies check_98953e5f8e97_27 i (words check_98953e5f8e97_27 i) = .yes ∧
    e.fact check_98953e5f8e97_27 i (words check_98953e5f8e97_27 i) = .yes :=
  positive_iff check_98953e5f8e97_27 e i
example : tests check_98953e5f8e97_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
