import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《江苏省12345热线条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f6cf019db47a527155ef
原文节选
第三十五条（节选）　诉求人有下列情形之一的，由热线主管部门、热线工作机构、承办单位、有关机关予以劝阻、教育和批评；构成违反治安管理行为的，依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：（一）歪曲、捏造事实，利用12345热线谋取不正当利益或者损害他人合法权益；（二）无正当理由反复使用、长时间占用12345热线资源；
按引导语核对前两项的归属
-/
def check_aa13687ab1fb_35 : Rule :=
  ⟨"诉求人有下列情形之一的，由热线主管部门、热线工作机构、承办单位、有关机关予以劝阻、教育和批评；构成违反治安管理行为的，依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任", .member, "歪曲、捏造事实，利用12345热线谋取不正当利益或者损害他人合法权益", "无正当理由反复使用、长时间占用12345热线资源"⟩
theorem rule_aa13687ab1fb_35 (e : Evidence) (i : Position) :
    review check_aa13687ab1fb_35 e i = .listed ↔
    e.applies check_aa13687ab1fb_35 i (words check_aa13687ab1fb_35 i) = .yes ∧
    e.fact check_aa13687ab1fb_35 i (words check_aa13687ab1fb_35 i) = .yes :=
  positive_iff check_aa13687ab1fb_35 e i
example : tests check_aa13687ab1fb_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省不动产登记条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176d16987b1575d
原文节选
第一百零六条（节选）　当事人有下列行为之一，构成违反治安管理行为的，依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：（一）采用隐瞒有关情况、提供虚假材料、冒充他人等欺骗手段申请登记，或者查询、复制登记资料；（二）伪造、变造不动产权属证书；
按引导语核对前两项的归属
-/
def check_4b6702646b86_106 : Rule :=
  ⟨"当事人有下列行为之一，构成违反治安管理行为的，依法给予治安管理处罚；给他人造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任", .member, "采用隐瞒有关情况、提供虚假材料、冒充他人等欺骗手段申请登记，或者查询、复制登记资料", "伪造、变造不动产权属证书"⟩
theorem rule_4b6702646b86_106 (e : Evidence) (i : Position) :
    review check_4b6702646b86_106 e i = .listed ↔
    e.applies check_4b6702646b86_106 i (words check_4b6702646b86_106 i) = .yes ∧
    e.fact check_4b6702646b86_106 i (words check_4b6702646b86_106 i) = .yes :=
  positive_iff check_4b6702646b86_106 e i
example : tests check_4b6702646b86_106 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省中医药条例》
https://flk.npc.gov.cn/detail?id=ff808081749157b201749a06ea2403e4
原文节选
第七十一条（节选）　县级以上地方人民政府中医药主管部门及其他有关部门有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）违法颁发执业许可证或者执业证书的；（二）发现违法行为不依法查处的；
按引导语核对前两项的归属
-/
def check_ce5961234a58_71 : Rule :=
  ⟨"县级以上地方人民政府中医药主管部门及其他有关部门有下列行为之一的，由本级人民政府或者上级人民政府有关部门责令改正，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "违法颁发执业许可证或者执业证书的", "发现违法行为不依法查处的"⟩
theorem rule_ce5961234a58_71 (e : Evidence) (i : Position) :
    review check_ce5961234a58_71 e i = .listed ↔
    e.applies check_ce5961234a58_71 i (words check_ce5961234a58_71 i) = .yes ∧
    e.fact check_ce5961234a58_71 i (words check_ce5961234a58_71 i) = .yes :=
  positive_iff check_ce5961234a58_71 e i
example : tests check_ce5961234a58_71 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第三十三条（节选）　学校有下列情形之一的，由教育行政部门或者其他有关部门对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任：（一）安全管理制度不健全、管理混乱、学生伤害事故预防措施不落实，经有关部门督促限期改正而逾期未改的；（二）校舍或者其他教育教学、生活服务设施设备存在安全隐患，未及时采取措施的；
按引导语核对前两项的归属
-/
def check_14effadbe613_33 : Rule :=
  ⟨"学校有下列情形之一的，由教育行政部门或者其他有关部门对直接负责的主管人员和其他直接责任人员给予行政处分；构成犯罪的，依法追究刑事责任", .member, "安全管理制度不健全、管理混乱、学生伤害事故预防措施不落实，经有关部门督促限期改正而逾期未改的", "校舍或者其他教育教学、生活服务设施设备存在安全隐患，未及时采取措施的"⟩
theorem rule_14effadbe613_33 (e : Evidence) (i : Position) :
    review check_14effadbe613_33 e i = .listed ↔
    e.applies check_14effadbe613_33 i (words check_14effadbe613_33 i) = .yes ∧
    e.fact check_14effadbe613_33 i (words check_14effadbe613_33 i) = .yes :=
  positive_iff check_14effadbe613_33 e i
example : tests check_14effadbe613_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省中小学生人身伤害事故预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01967b7c829d4888
原文节选
第三十六条（节选）　当事人以及其他有关人员对学生伤害事故的处理有下列情形之一的，教育行政部门或者其他有关部门应当及时予以制止，造成损失的，应当依法赔偿；构成违反治安管理处罚行为的，由公安机关依法处理；构成犯罪的，依法追究刑事责任：（一）侮辱、殴打、恐吓学校教职员工、学生的；（二）侵占、损毁学校教育教学、生活服务设施设备和其他财产的；
按引导语核对前两项的归属
-/
def check_14effadbe613_36 : Rule :=
  ⟨"当事人以及其他有关人员对学生伤害事故的处理有下列情形之一的，教育行政部门或者其他有关部门应当及时予以制止，造成损失的，应当依法赔偿；构成违反治安管理处罚行为的，由公安机关依法处理；构成犯罪的，依法追究刑事责任", .member, "侮辱、殴打、恐吓学校教职员工、学生的", "侵占、损毁学校教育教学、生活服务设施设备和其他财产的"⟩
theorem rule_14effadbe613_36 (e : Evidence) (i : Position) :
    review check_14effadbe613_36 e i = .listed ↔
    e.applies check_14effadbe613_36 i (words check_14effadbe613_36 i) = .yes ∧
    e.fact check_14effadbe613_36 i (words check_14effadbe613_36 i) = .yes :=
  positive_iff check_14effadbe613_36 e i
example : tests check_14effadbe613_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省企业事业单位内部治安保卫条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb329e8d52e1
原文节选
第三十七条（节选）　公安机关及其人民警察有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任：（一）接到单位报警后不依法履行职责，造成人身伤害、财产损失，或者正常秩序受到严重影响的；（二）不如实记录监督检查情况、未按照规定时限复查单位整改情况，或者有其他不依法履行监督检查职责的行为，造成严重后果的；
按引导语核对前两项的归属
-/
def check_dfb792b14ae0_37 : Rule :=
  ⟨"公安机关及其人民警察有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "接到单位报警后不依法履行职责，造成人身伤害、财产损失，或者正常秩序受到严重影响的", "不如实记录监督检查情况、未按照规定时限复查单位整改情况，或者有其他不依法履行监督检查职责的行为，造成严重后果的"⟩
theorem rule_dfb792b14ae0_37 (e : Evidence) (i : Position) :
    review check_dfb792b14ae0_37 e i = .listed ↔
    e.applies check_dfb792b14ae0_37 i (words check_dfb792b14ae0_37 i) = .yes ∧
    e.fact check_dfb792b14ae0_37 i (words check_dfb792b14ae0_37 i) = .yes :=
  positive_iff check_dfb792b14ae0_37 e i
example : tests check_dfb792b14ae0_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第二十五条（节选）　依法保障各类市场主体平等参与招标投标和政府采购的权利，招标人不得实施下列限制或者排斥潜在投标人或者供应商的行为：（一）设置或者限定潜在投标人或者投标人的所有制形式、组织形式；（二）设置超过项目实际需要的企业注册资本、资产总额、净资产规模、营业收入、利润、授信额度等财务指标；
按引导语核对前两项禁止事项
-/
def check_db1269d466ad_25 : Rule :=
  ⟨"依法保障各类市场主体平等参与招标投标和政府采购的权利，招标人不得实施下列限制或者排斥潜在投标人或者供应商的行为", .ban, "设置或者限定潜在投标人或者投标人的所有制形式、组织形式", "设置超过项目实际需要的企业注册资本、资产总额、净资产规模、营业收入、利润、授信额度等财务指标"⟩
theorem rule_db1269d466ad_25 (e : Evidence) (i : Position) :
    review check_db1269d466ad_25 e i = .prohibited ↔
    e.applies check_db1269d466ad_25 i (words check_db1269d466ad_25 i) = .yes ∧
    e.fact check_db1269d466ad_25 i (words check_db1269d466ad_25 i) = .yes :=
  positive_iff check_db1269d466ad_25 e i
example : tests check_db1269d466ad_25 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《江苏省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d06319b1472d
原文节选
第八十条（节选）　地方各级人民政府和有关部门、其他有关单位及其工作人员违反本条例规定，有下列情形的，由县级以上地方人民政府或者上级主管部门责令其停止损害行为；情节严重的，由县级以上地方人民政府对直接负责人和其他直接责任人员依法给予处分：（一）超越法定职权，违法干预应当由市场主体自主决定事项；（二）制定或者实施政策措施不依法平等对待各类市场主体；
按引导语核对前两项的归属
-/
def check_db1269d466ad_80 : Rule :=
  ⟨"地方各级人民政府和有关部门、其他有关单位及其工作人员违反本条例规定，有下列情形的，由县级以上地方人民政府或者上级主管部门责令其停止损害行为；情节严重的，由县级以上地方人民政府对直接负责人和其他直接责任人员依法给予处分", .member, "超越法定职权，违法干预应当由市场主体自主决定事项", "制定或者实施政策措施不依法平等对待各类市场主体"⟩
theorem rule_db1269d466ad_80 (e : Evidence) (i : Position) :
    review check_db1269d466ad_80 e i = .listed ↔
    e.applies check_db1269d466ad_80 i (words check_db1269d466ad_80 i) = .yes ∧
    e.fact check_db1269d466ad_80 i (words check_db1269d466ad_80 i) = .yes :=
  positive_iff check_db1269d466ad_80 e i
example : tests check_db1269d466ad_80 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省信访条例》
https://flk.npc.gov.cn/detail?id=ff8081817b63b679017b76003ac82279
原文节选
第十五条（节选）　人民法院负责下列信访事项：（一）对人民法院已经发生法律效力的刑事、民事、行政案件的判决、裁定和国家赔偿案件的决定不服的申诉；（二）对人民法院执行工作的申诉和控告，依法可以提出执行异议的除外；
按引导语核对前两项的归属
-/
def check_b6b5b679d27a_15 : Rule :=
  ⟨"人民法院负责下列信访事项", .member, "对人民法院已经发生法律效力的刑事、民事、行政案件的判决、裁定和国家赔偿案件的决定不服的申诉", "对人民法院执行工作的申诉和控告，依法可以提出执行异议的除外"⟩
theorem rule_b6b5b679d27a_15 (e : Evidence) (i : Position) :
    review check_b6b5b679d27a_15 e i = .listed ↔
    e.applies check_b6b5b679d27a_15 i (words check_b6b5b679d27a_15 i) = .yes ∧
    e.fact check_b6b5b679d27a_15 i (words check_b6b5b679d27a_15 i) = .yes :=
  positive_iff check_b6b5b679d27a_15 e i
example : tests check_b6b5b679d27a_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文节选
第七条（节选）　公安机关应当履行下列治安职责：（一）维护公共场所治安秩序，预防、制止危害社会治安秩序的行为；（二）指导和督促公共场所经营者落实各项安全保卫措施；
按引导语核对前两项义务
-/
def check_7932f6c1a851_7 : Rule :=
  ⟨"公安机关应当履行下列治安职责", .must, "维护公共场所治安秩序，预防、制止危害社会治安秩序的行为", "指导和督促公共场所经营者落实各项安全保卫措施"⟩
theorem rule_7932f6c1a851_7 (e : Evidence) (i : Position) :
    review check_7932f6c1a851_7 e i = .fulfilled ↔
    e.applies check_7932f6c1a851_7 i (words check_7932f6c1a851_7 i) = .yes ∧
    e.fact check_7932f6c1a851_7 i (words check_7932f6c1a851_7 i) = .yes :=
  positive_iff check_7932f6c1a851_7 e i
example : tests check_7932f6c1a851_7 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文节选
第十条（节选）　公共场所的设立和经营，应当具备下列治安安全条件：（一）备有应急照明装置，出入口通道畅通，在醒目位置张贴安全须知；（二）从业人员应当持有合法身份证件，外国人及其他境外人员还应当持有国家规定的其他证件；
按引导语核对前两项义务
-/
def check_7932f6c1a851_10 : Rule :=
  ⟨"公共场所的设立和经营，应当具备下列治安安全条件", .must, "备有应急照明装置，出入口通道畅通，在醒目位置张贴安全须知", "从业人员应当持有合法身份证件，外国人及其他境外人员还应当持有国家规定的其他证件"⟩
theorem rule_7932f6c1a851_10 (e : Evidence) (i : Position) :
    review check_7932f6c1a851_10 e i = .fulfilled ↔
    e.applies check_7932f6c1a851_10 i (words check_7932f6c1a851_10 i) = .yes ∧
    e.fact check_7932f6c1a851_10 i (words check_7932f6c1a851_10 i) = .yes :=
  positive_iff check_7932f6c1a851_10 e i
example : tests check_7932f6c1a851_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江苏省公共场所治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72aa4019a520ccf131ff8
原文节选
第二十五条（节选）　服务场所经营者有下列情形之一的，由公安机关责令限期改正，给予警告；情节严重的，责令服务场所停业整顿一个月至三个月：（一）雇用的从业人员没有本条例第十条第二项规定的证件或者证件不齐全的；（二）设置的包厢、包间不符合本条例第十一条第一款第一项规定的；
按引导语核对前两项的归属
-/
def check_7932f6c1a851_25 : Rule :=
  ⟨"服务场所经营者有下列情形之一的，由公安机关责令限期改正，给予警告；情节严重的，责令服务场所停业整顿一个月至三个月", .member, "雇用的从业人员没有本条例第十条第二项规定的证件或者证件不齐全的", "设置的包厢、包间不符合本条例第十一条第一款第一项规定的"⟩
theorem rule_7932f6c1a851_25 (e : Evidence) (i : Position) :
    review check_7932f6c1a851_25 e i = .listed ↔
    e.applies check_7932f6c1a851_25 i (words check_7932f6c1a851_25 i) = .yes ∧
    e.fact check_7932f6c1a851_25 i (words check_7932f6c1a851_25 i) = .yes :=
  positive_iff check_7932f6c1a851_25 e i
example : tests check_7932f6c1a851_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省公证条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c887f60967
原文节选
第二十五条（节选）　经公证并载明债务人愿意接受强制执行承诺的债权文书中约定的下列给付义务，债务人不履行或者履行不适当的，债权人可以依法向有管辖权的人民法院申请执行：（一）借款合同、还款协议（含具有还款内容的无名协议）以及债务人一方出具的还款承诺书中债务人所承担的还款义务；（二）借用合同、赊欠货物的合同、还物协议中债务人返还或者给付标的物的义务；
按引导语核对前两项的归属
-/
def check_0b7b3c3720a4_25 : Rule :=
  ⟨"经公证并载明债务人愿意接受强制执行承诺的债权文书中约定的下列给付义务，债务人不履行或者履行不适当的，债权人可以依法向有管辖权的人民法院申请执行", .member, "借款合同、还款协议（含具有还款内容的无名协议）以及债务人一方出具的还款承诺书中债务人所承担的还款义务", "借用合同、赊欠货物的合同、还物协议中债务人返还或者给付标的物的义务"⟩
theorem rule_0b7b3c3720a4_25 (e : Evidence) (i : Position) :
    review check_0b7b3c3720a4_25 e i = .listed ↔
    e.applies check_0b7b3c3720a4_25 i (words check_0b7b3c3720a4_25 i) = .yes ∧
    e.fact check_0b7b3c3720a4_25 i (words check_0b7b3c3720a4_25 i) = .yes :=
  positive_iff check_0b7b3c3720a4_25 e i
example : tests check_0b7b3c3720a4_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省农业生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bbe2aaf393e
原文节选
第三十四条（节选）　违反本条例规定的，按照下列规定进行处罚：（一）违反本条例第十九条规定，生产、销售、使用不符合国家强制性标准的农用薄膜的，由市场监督管理等部门按照职责分工责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额一倍至三倍的罚款；不及时清理、回收废旧农用薄膜的，由农业农村主管部门责令限期回收，并依照《中华人民共和国生态环境法典》相关规定予以处罚。（二）违反本条例第二十条规定，向农业生产者提供国家明令禁止生产或者撤销登记的农药，或者不按国家有关农药安全使用的规定使用农药的，由农业农村主管部门依照国务院《农药管理条例》相关规定予以处罚。
按引导语核对前两项的归属
-/
def check_65d92ce3a959_34 : Rule :=
  ⟨"违反本条例规定的，按照下列规定进行处罚", .member, "违反本条例第十九条规定，生产、销售、使用不符合国家强制性标准的农用薄膜的，由市场监督管理等部门按照职责分工责令停止生产、销售，没收违法生产、销售的产品，并处违法生产、销售产品货值金额一倍至三倍的罚款；不及时清理、回收废旧农用薄膜的，由农业农村主管部门责令限期回收，并依照《中华人民共和国生态环境法典》相关规定予以处罚", "违反本条例第二十条规定，向农业生产者提供国家明令禁止生产或者撤销登记的农药，或者不按国家有关农药安全使用的规定使用农药的，由农业农村主管部门依照国务院《农药管理条例》相关规定予以处罚"⟩
theorem rule_65d92ce3a959_34 (e : Evidence) (i : Position) :
    review check_65d92ce3a959_34 e i = .listed ↔
    e.applies check_65d92ce3a959_34 i (words check_65d92ce3a959_34 i) = .yes ∧
    e.fact check_65d92ce3a959_34 i (words check_65d92ce3a959_34 i) = .yes :=
  positive_iff check_65d92ce3a959_34 e i
example : tests check_65d92ce3a959_34 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省农村公路条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101712a46a2ed3f60
原文节选
第五十四条（节选）　本条例下列用语的含义：（一）县道是指连接县城和县（市、区）内乡镇、主要商品生产和集散地的公路，以及不属于国道、省道的县际间的公路。（二）乡道是指不属于县道以上公路的乡镇与乡镇之间、乡镇与行政村之间的公路。
按引导语核对前两项的归属
-/
def check_d1053381eeca_54 : Rule :=
  ⟨"本条例下列用语的含义", .member, "县道是指连接县城和县（市、区）内乡镇、主要商品生产和集散地的公路，以及不属于国道、省道的县际间的公路", "乡道是指不属于县道以上公路的乡镇与乡镇之间、乡镇与行政村之间的公路"⟩
theorem rule_d1053381eeca_54 (e : Evidence) (i : Position) :
    review check_d1053381eeca_54 e i = .listed ↔
    e.applies check_d1053381eeca_54 i (words check_d1053381eeca_54 i) = .yes ∧
    e.fact check_d1053381eeca_54 i (words check_d1053381eeca_54 i) = .yes :=
  positive_iff check_d1053381eeca_54 e i
example : tests check_d1053381eeca_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省农村集体资产管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a01645f4357f27f33
原文节选
第五十九条（节选）　农村集体经济组织的理事、监事、管理人员以及代行农村集体资产管理职能的村民委员会成员违反本条例规定，有下列情形之一的，由县级以上农村集体资产主管部门或者乡镇人民政府责令限期改正；造成损失的，由负有责任的人员依法承担赔偿责任；构成犯罪的，依法追究刑事责任：（一）非法改变农村集体资产所有权的；（二）低价处置、侵占、损害农村集体资产的；
按引导语核对前两项的归属
-/
def check_59d375b99fa9_59 : Rule :=
  ⟨"农村集体经济组织的理事、监事、管理人员以及代行农村集体资产管理职能的村民委员会成员违反本条例规定，有下列情形之一的，由县级以上农村集体资产主管部门或者乡镇人民政府责令限期改正；造成损失的，由负有责任的人员依法承担赔偿责任；构成犯罪的，依法追究刑事责任", .member, "非法改变农村集体资产所有权的", "低价处置、侵占、损害农村集体资产的"⟩
theorem rule_59d375b99fa9_59 (e : Evidence) (i : Position) :
    review check_59d375b99fa9_59 e i = .listed ↔
    e.applies check_59d375b99fa9_59 i (words check_59d375b99fa9_59 i) = .yes ∧
    e.fact check_59d375b99fa9_59 i (words check_59d375b99fa9_59 i) = .yes :=
  positive_iff check_59d375b99fa9_59 e i
example : tests check_59d375b99fa9_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省医疗纠纷预防与处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7bd0fd185d
原文节选
第五十八条（节选）　医疗机构违反本条例规定，有下列情形之一的，由卫生健康行政部门责令改正；情节严重的，依法对负有直接责任的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任：（一）违反卫生管理法律、法规和诊疗规范的；（二）未制定重大医疗纠纷处理预案，或者重大医疗纠纷处理预案未报送备案的；
按引导语核对前两项的归属
-/
def check_140d761491b5_58 : Rule :=
  ⟨"医疗机构违反本条例规定，有下列情形之一的，由卫生健康行政部门责令改正；情节严重的，依法对负有直接责任的主管人员和其他直接责任人员给予处分；构成犯罪的，依法追究刑事责任", .member, "违反卫生管理法律、法规和诊疗规范的", "未制定重大医疗纠纷处理预案，或者重大医疗纠纷处理预案未报送备案的"⟩
theorem rule_140d761491b5_58 (e : Evidence) (i : Position) :
    review check_140d761491b5_58 e i = .listed ↔
    e.applies check_140d761491b5_58 i (words check_140d761491b5_58 i) = .yes ∧
    e.fact check_140d761491b5_58 i (words check_140d761491b5_58 i) = .yes :=
  positive_iff check_140d761491b5_58 e i
example : tests check_140d761491b5_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第九条（节选）　省级历史文化名城，应当同时具备下列条件：（一）古代区域性政治、经济或者文化中心，建城历史在明代或者明代以前，目前仍保存着丰富的地上、地下历史文化遗迹或者实物遗存，口述及其他非物质文化遗产丰富，具有重要的历史、艺术、科学价值；或者近代发生过重要历史事件，对近代历史产生过重要影响。（二）城市传统风貌与格局具有特色，并具有代表古城风貌的历史街区。历史街区应当有一定的规模，且连成一片，至少要有一条以上的古街，其两侧古建筑仍为原物。
按引导语核对前两项义务
-/
def check_2890a8c09f0c_9 : Rule :=
  ⟨"省级历史文化名城，应当同时具备下列条件", .must, "古代区域性政治、经济或者文化中心，建城历史在明代或者明代以前，目前仍保存着丰富的地上、地下历史文化遗迹或者实物遗存，口述及其他非物质文化遗产丰富，具有重要的历史、艺术、科学价值；或者近代发生过重要历史事件，对近代历史产生过重要影响", "城市传统风貌与格局具有特色，并具有代表古城风貌的历史街区。历史街区应当有一定的规模，且连成一片，至少要有一条以上的古街，其两侧古建筑仍为原物"⟩
theorem rule_2890a8c09f0c_9 (e : Evidence) (i : Position) :
    review check_2890a8c09f0c_9 e i = .fulfilled ↔
    e.applies check_2890a8c09f0c_9 i (words check_2890a8c09f0c_9 i) = .yes ∧
    e.fact check_2890a8c09f0c_9 i (words check_2890a8c09f0c_9 i) = .yes :=
  positive_iff check_2890a8c09f0c_9 e i
example : tests check_2890a8c09f0c_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江苏省历史文化名城名镇保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283890247808
原文节选
第十条（节选）　省级历史文化名镇，应当同时具备下列条件：（一）城镇建成历史在清代或者清代以前，镇区传统风貌与格局具有特色，历史街区保存较为完整并有一定规模，其两侧古建筑基本为原物，具有较高历史文化价值。（二）文物古迹较为丰富，保存完好。历史延续较为完整，具有特色鲜明的口述及其他非物质文化遗产。镇区的各级文物保护单位应当有五处以上，其中应当有省级以上文物保护单位。
按引导语核对前两项义务
-/
def check_2890a8c09f0c_10 : Rule :=
  ⟨"省级历史文化名镇，应当同时具备下列条件", .must, "城镇建成历史在清代或者清代以前，镇区传统风貌与格局具有特色，历史街区保存较为完整并有一定规模，其两侧古建筑基本为原物，具有较高历史文化价值", "文物古迹较为丰富，保存完好。历史延续较为完整，具有特色鲜明的口述及其他非物质文化遗产。镇区的各级文物保护单位应当有五处以上，其中应当有省级以上文物保护单位"⟩
theorem rule_2890a8c09f0c_10 (e : Evidence) (i : Position) :
    review check_2890a8c09f0c_10 e i = .fulfilled ↔
    e.applies check_2890a8c09f0c_10 i (words check_2890a8c09f0c_10 i) = .yes ∧
    e.fact check_2890a8c09f0c_10 i (words check_2890a8c09f0c_10 i) = .yes :=
  positive_iff check_2890a8c09f0c_10 e i
example : tests check_2890a8c09f0c_10 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江苏省反家庭暴力条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c22c9f4492f
原文节选
第四十二条（节选）　下列材料可以作为申请人身安全保护令的证明材料：（一）出警记录、告诫书、伤情鉴定意见、诊疗记录；（二）证人证言、加害人保证书；
按引导语核对前两项的归属
-/
def check_dd8c7fba045f_42 : Rule :=
  ⟨"下列材料可以作为申请人身安全保护令的证明材料", .member, "出警记录、告诫书、伤情鉴定意见、诊疗记录", "证人证言、加害人保证书"⟩
theorem rule_dd8c7fba045f_42 (e : Evidence) (i : Position) :
    review check_dd8c7fba045f_42 e i = .listed ↔
    e.applies check_dd8c7fba045f_42 i (words check_dd8c7fba045f_42 i) = .yes ∧
    e.fact check_dd8c7fba045f_42 i (words check_dd8c7fba045f_42 i) = .yes :=
  positive_iff check_dd8c7fba045f_42 e i
example : tests check_dd8c7fba045f_42 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08a160174bf2d022f105e
原文节选
第二十一条（节选）　下列区域内的山地丘陵应当划定为山体资源特殊保护区：（一）城市和县人民政府所在地的镇的规划建设用地范围内；（二）自然保护区、风景名胜区、水土流失重点预防保护区、地质遗迹保护区和地质公园范围内；
按引导语核对前两项的归属
-/
def check_e47db444bd04_21 : Rule :=
  ⟨"下列区域内的山地丘陵应当划定为山体资源特殊保护区", .member, "城市和县人民政府所在地的镇的规划建设用地范围内", "自然保护区、风景名胜区、水土流失重点预防保护区、地质遗迹保护区和地质公园范围内"⟩
theorem rule_e47db444bd04_21 (e : Evidence) (i : Position) :
    review check_e47db444bd04_21 e i = .listed ↔
    e.applies check_e47db444bd04_21 i (words check_e47db444bd04_21 i) = .yes ∧
    e.fact check_e47db444bd04_21 i (words check_e47db444bd04_21 i) = .yes :=
  positive_iff check_e47db444bd04_21 e i
example : tests check_e47db444bd04_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省城市市容和环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a06bb784813906
原文节选
第七十一条（节选）　本条例下列用语的含义：（一）生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物，包括可回收物、有害垃圾、厨余垃圾和其他垃圾。其中，厨余垃圾包括家庭厨余垃圾、餐厨垃圾（餐厨废弃物）以及农贸市场、果品批发市场等产生的其他厨余垃圾。（二）建筑垃圾，是指建设单位、施工单位新建、改建、扩建和拆除各类建（构）筑物、管网等，以及居民装饰装修房屋过程中产生的弃土、弃料和其他固体废物，包括工程渣土、工程泥浆、工程垃圾、拆除垃圾、装修垃圾等。
按引导语核对前两项的归属
-/
def check_1761c1f1f33c_71 : Rule :=
  ⟨"本条例下列用语的含义", .member, "生活垃圾，是指在日常生活中或者为日常生活提供服务的活动中产生的固体废物，以及法律、行政法规规定视为生活垃圾的固体废物，包括可回收物、有害垃圾、厨余垃圾和其他垃圾。其中，厨余垃圾包括家庭厨余垃圾、餐厨垃圾（餐厨废弃物）以及农贸市场、果品批发市场等产生的其他厨余垃圾", "建筑垃圾，是指建设单位、施工单位新建、改建、扩建和拆除各类建（构）筑物、管网等，以及居民装饰装修房屋过程中产生的弃土、弃料和其他固体废物，包括工程渣土、工程泥浆、工程垃圾、拆除垃圾、装修垃圾等"⟩
theorem rule_1761c1f1f33c_71 (e : Evidence) (i : Position) :
    review check_1761c1f1f33c_71 e i = .listed ↔
    e.applies check_1761c1f1f33c_71 i (words check_1761c1f1f33c_71 i) = .yes ∧
    e.fact check_1761c1f1f33c_71 i (words check_1761c1f1f33c_71 i) = .yes :=
  positive_iff check_1761c1f1f33c_71 e i
example : tests check_1761c1f1f33c_71 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第五十七条（节选）　排放油烟污染物的餐饮服务业经营者应当采取下列措施，使污染物达标排放，并防止对附近居民的正常生活环境造成污染：（一）设置油烟净化装置，定期进行清洗维护，保持正常运行；（二）按照规范设置餐饮业专用烟道；
按引导语核对前两项的归属
-/
def check_30fd59594ff7_57 : Rule :=
  ⟨"排放油烟污染物的餐饮服务业经营者应当采取下列措施，使污染物达标排放，并防止对附近居民的正常生活环境造成污染", .member, "设置油烟净化装置，定期进行清洗维护，保持正常运行", "按照规范设置餐饮业专用烟道"⟩
theorem rule_30fd59594ff7_57 (e : Evidence) (i : Position) :
    review check_30fd59594ff7_57 e i = .listed ↔
    e.applies check_30fd59594ff7_57 i (words check_30fd59594ff7_57 i) = .yes ∧
    e.fact check_30fd59594ff7_57 i (words check_30fd59594ff7_57 i) = .yes :=
  positive_iff check_30fd59594ff7_57 e i
example : tests check_30fd59594ff7_57 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bb2cad515db
原文节选
第八十六条（节选）　本条例中下列用语的含义：（一）排污单位，是指向大气排放污染物的企业事业单位和其他生产经营者。（二）重点大气污染物，是指国家和省人民政府根据改善大气环境质量的需要，确定实施排放总量控制和削减的大气污染物。
按引导语核对前两项的归属
-/
def check_30fd59594ff7_86 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "排污单位，是指向大气排放污染物的企业事业单位和其他生产经营者", "重点大气污染物，是指国家和省人民政府根据改善大气环境质量的需要，确定实施排放总量控制和削减的大气污染物"⟩
theorem rule_30fd59594ff7_86 (e : Evidence) (i : Position) :
    review check_30fd59594ff7_86 e i = .listed ↔
    e.applies check_30fd59594ff7_86 i (words check_30fd59594ff7_86 i) = .yes ∧
    e.fact check_30fd59594ff7_86 i (words check_30fd59594ff7_86 i) = .yes :=
  positive_iff check_30fd59594ff7_86 e i
example : tests check_30fd59594ff7_86 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第十九条（节选）　除污染治理项目外，对太湖流域下列区域范围内新建、改建、扩建可能产生污染的建设项目的环境影响评价文件，有审批权的生态环境主管部门暂停受理，已经受理的暂停作出审批决定：（一）水功能区水质未达到规定标准的；（二）跨行政区域河流交界断面水质未达到控制目标的；
按引导语核对前两项的归属
-/
def check_f5c26ac4078e_19 : Rule :=
  ⟨"除污染治理项目外，对太湖流域下列区域范围内新建、改建、扩建可能产生污染的建设项目的环境影响评价文件，有审批权的生态环境主管部门暂停受理，已经受理的暂停作出审批决定", .member, "水功能区水质未达到规定标准的", "跨行政区域河流交界断面水质未达到控制目标的"⟩
theorem rule_f5c26ac4078e_19 (e : Evidence) (i : Position) :
    review check_f5c26ac4078e_19 e i = .listed ↔
    e.applies check_f5c26ac4078e_19 i (words check_f5c26ac4078e_19 i) = .yes ∧
    e.fact check_f5c26ac4078e_19 i (words check_f5c26ac4078e_19 i) = .yes :=
  positive_iff check_f5c26ac4078e_19 e i
example : tests check_f5c26ac4078e_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第四十三条（节选）　太湖流域一、二、三级保护区禁止下列行为：（一）新建、改建、扩建化学制浆造纸、制革、酿造、染料、印染、电镀以及其他排放含磷、氮等污染物的企业和项目，城镇污水集中处理等环境基础设施项目和第四十六条规定的情形除外；（二）销售、使用含磷洗涤用品；
按引导语核对前两项禁止事项
-/
def check_f5c26ac4078e_43 : Rule :=
  ⟨"太湖流域一、二、三级保护区禁止下列行为", .ban, "新建、改建、扩建化学制浆造纸、制革、酿造、染料、印染、电镀以及其他排放含磷、氮等污染物的企业和项目，城镇污水集中处理等环境基础设施项目和第四十六条规定的情形除外", "销售、使用含磷洗涤用品"⟩
theorem rule_f5c26ac4078e_43 (e : Evidence) (i : Position) :
    review check_f5c26ac4078e_43 e i = .prohibited ↔
    e.applies check_f5c26ac4078e_43 i (words check_f5c26ac4078e_43 i) = .yes ∧
    e.fact check_f5c26ac4078e_43 i (words check_f5c26ac4078e_43 i) = .yes :=
  positive_iff check_f5c26ac4078e_43 e i
example : tests check_f5c26ac4078e_43 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《江苏省太湖水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae136017ccb03cd3b4dae
原文节选
第五十四条（节选）　县级以上地方人民政府和有关部门及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；造成严重后果的，其主要负责人应当引咎辞职；构成犯罪的，依法追究刑事责任：（一）违反国家有关产业政策审批项目，造成环境污染或者生态破坏的；（二）不按照国家规定在限期内淘汰严重污染环境的落后生产技术、工艺、设备或者产品的；
按引导语核对前两项的归属
-/
def check_f5c26ac4078e_54 : Rule :=
  ⟨"县级以上地方人民政府和有关部门及其工作人员，有下列行为之一的，对直接负责的主管人员和其他直接责任人员，依法给予处分；造成严重后果的，其主要负责人应当引咎辞职；构成犯罪的，依法追究刑事责任", .member, "违反国家有关产业政策审批项目，造成环境污染或者生态破坏的", "不按照国家规定在限期内淘汰严重污染环境的落后生产技术、工艺、设备或者产品的"⟩
theorem rule_f5c26ac4078e_54 (e : Evidence) (i : Position) :
    review check_f5c26ac4078e_54 e i = .listed ↔
    e.applies check_f5c26ac4078e_54 i (words check_f5c26ac4078e_54 i) = .yes ∧
    e.fact check_f5c26ac4078e_54 i (words check_f5c26ac4078e_54 i) = .yes :=
  positive_iff check_f5c26ac4078e_54 e i
example : tests check_f5c26ac4078e_54 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb65c68cfd0167df32362d40a9
原文节选
第二十七条（节选）　对因见义勇为死亡人员的遗属，应当按照下列规定予以抚恤或者补助：（一）见义勇为人员属于烈士的，按照《烈士褒扬条例》享受相关待遇；（二）见义勇为人员不属于烈士，属于因公牺牲情形的，按照《军人抚恤优待条例》有关规定予以抚恤；属于视同工伤情形的，按照工伤保险有关规定享受一次性工亡补助金等待遇，并享受由当地财政部门安排、民政部门按照国家有关规定发放的遗属特别补助金；同时符合因公牺牲情形和视同工伤情形的，按照就高原则予以抚恤或者补助；
按引导语核对前两项的归属
-/
def check_2e4bcff4c1f2_27 : Rule :=
  ⟨"对因见义勇为死亡人员的遗属，应当按照下列规定予以抚恤或者补助", .member, "见义勇为人员属于烈士的，按照《烈士褒扬条例》享受相关待遇", "见义勇为人员不属于烈士，属于因公牺牲情形的，按照《军人抚恤优待条例》有关规定予以抚恤；属于视同工伤情形的，按照工伤保险有关规定享受一次性工亡补助金等待遇，并享受由当地财政部门安排、民政部门按照国家有关规定发放的遗属特别补助金；同时符合因公牺牲情形和视同工伤情形的，按照就高原则予以抚恤或者补助"⟩
theorem rule_2e4bcff4c1f2_27 (e : Evidence) (i : Position) :
    review check_2e4bcff4c1f2_27 e i = .listed ↔
    e.applies check_2e4bcff4c1f2_27 i (words check_2e4bcff4c1f2_27 i) = .yes ∧
    e.fact check_2e4bcff4c1f2_27 i (words check_2e4bcff4c1f2_27 i) = .yes :=
  positive_iff check_2e4bcff4c1f2_27 e i
example : tests check_2e4bcff4c1f2_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第二十二条（节选）　学校应当组织卫生专业技术人员或者保健教师做好下列工作：（一）制定学校卫生保健工作计划以及实施方案；（二）建立学生健康档案，负责学生健康管理；
按引导语核对前两项的归属
-/
def check_13606added3b_22 : Rule :=
  ⟨"学校应当组织卫生专业技术人员或者保健教师做好下列工作", .member, "制定学校卫生保健工作计划以及实施方案", "建立学生健康档案，负责学生健康管理"⟩
theorem rule_13606added3b_22 (e : Evidence) (i : Position) :
    review check_13606added3b_22 e i = .listed ↔
    e.applies check_13606added3b_22 i (words check_13606added3b_22 i) = .yes ∧
    e.fact check_13606added3b_22 i (words check_13606added3b_22 i) = .yes :=
  positive_iff check_13606added3b_22 e i
example : tests check_13606added3b_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省学生体质健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819b697249019b720953e2465a
原文节选
第四十一条（节选）　学校违反本条例规定，有下列行为之一的，由教育、人力资源社会保障、卫生健康、疾病预防控制、市场监督管理等部门按照各自职责责令改正，依法予以处理、处罚；对学校负有责任的领导人员和直接责任人员依法给予处分：（一）削减或者挤占体育课时的；（二）未保障学生在校体育锻炼时间的；
按引导语核对前两项的归属
-/
def check_13606added3b_41 : Rule :=
  ⟨"学校违反本条例规定，有下列行为之一的，由教育、人力资源社会保障、卫生健康、疾病预防控制、市场监督管理等部门按照各自职责责令改正，依法予以处理、处罚；对学校负有责任的领导人员和直接责任人员依法给予处分", .member, "削减或者挤占体育课时的", "未保障学生在校体育锻炼时间的"⟩
theorem rule_13606added3b_41 (e : Evidence) (i : Position) :
    review check_13606added3b_41 e i = .listed ↔
    e.applies check_13606added3b_41 i (words check_13606added3b_41 i) = .yes ∧
    e.fact check_13606added3b_41 i (words check_13606added3b_41 i) = .yes :=
  positive_iff check_13606added3b_41 e i
example : tests check_13606added3b_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c101705b2e196f6796
原文节选
第六十二条（节选）　违反本条例规定，有下列行为之一的，宗教事务部门以及公安、民政、自然资源、住房城乡建设、文化和旅游、应急管理、新闻出版等部门以及消防救援机构应当履行各自职责，依法予以查处；构成犯罪的，依法追究刑事责任：（一）在宗教活动场所内擅自改建、新建建筑物，宗教活动场所擅自扩建、异地重建，或者擅自改变宗教用地规定用途的；（二）以营利为目的在宗教活动场所内建设骨灰堂等殡葬设施的；
按引导语核对前两项的归属
-/
def check_35d9f85b351c_62 : Rule :=
  ⟨"违反本条例规定，有下列行为之一的，宗教事务部门以及公安、民政、自然资源、住房城乡建设、文化和旅游、应急管理、新闻出版等部门以及消防救援机构应当履行各自职责，依法予以查处；构成犯罪的，依法追究刑事责任", .member, "在宗教活动场所内擅自改建、新建建筑物，宗教活动场所擅自扩建、异地重建，或者擅自改变宗教用地规定用途的", "以营利为目的在宗教活动场所内建设骨灰堂等殡葬设施的"⟩
theorem rule_35d9f85b351c_62 (e : Evidence) (i : Position) :
    review check_35d9f85b351c_62 e i = .listed ↔
    e.applies check_35d9f85b351c_62 i (words check_35d9f85b351c_62 i) = .yes ∧
    e.fact check_35d9f85b351c_62 i (words check_35d9f85b351c_62 i) = .yes :=
  positive_iff check_35d9f85b351c_62 e i
example : tests check_35d9f85b351c_62 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c83baf091d
原文节选
第十条（节选）　下列情形以普通话为基本用语：（一）广播电台、电视台的播音、主持、采访等；（二）电影、电视剧用语（艺术形式和剧情特殊需要除外）；
按引导语核对前两项的归属
-/
def check_19eec91bc319_10 : Rule :=
  ⟨"下列情形以普通话为基本用语", .member, "广播电台、电视台的播音、主持、采访等", "电影、电视剧用语（艺术形式和剧情特殊需要除外）"⟩
theorem rule_19eec91bc319_10 (e : Evidence) (i : Position) :
    review check_19eec91bc319_10 e i = .listed ↔
    e.applies check_19eec91bc319_10 i (words check_19eec91bc319_10 i) = .yes ∧
    e.fact check_19eec91bc319_10 i (words check_19eec91bc319_10 i) = .yes :=
  positive_iff check_19eec91bc319_10 e i
example : tests check_19eec91bc319_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省实施《中华人民共和国森林法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a06bbf264a4832
原文节选
第十条（节选）　本省行政区域内的森林、林木，按照下列规定确定权属：（一）森林法以及相关法律、法规有规定的，从其规定。（二）单位与单位、单位与个人、个人与个人之间合作营造的林木，为合作各方共有，另有合同约定的，按合同的约定确定所有权。
按引导语核对前两项的归属
-/
def check_00d744c7fbe9_10 : Rule :=
  ⟨"本省行政区域内的森林、林木，按照下列规定确定权属", .member, "森林法以及相关法律、法规有规定的，从其规定", "单位与单位、单位与个人、个人与个人之间合作营造的林木，为合作各方共有，另有合同约定的，按合同的约定确定所有权"⟩
theorem rule_00d744c7fbe9_10 (e : Evidence) (i : Position) :
    review check_00d744c7fbe9_10 e i = .listed ↔
    e.applies check_00d744c7fbe9_10 i (words check_00d744c7fbe9_10 i) = .yes ∧
    e.fact check_00d744c7fbe9_10 i (words check_00d744c7fbe9_10 i) = .yes :=
  positive_iff check_00d744c7fbe9_10 e i
example : tests check_00d744c7fbe9_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818180929401818f73ab237679
原文节选
第三条（节选）　母婴保健服务主要包括下列事项：（一）有关母婴保健的科普宣传、教育和咨询；（二）婚前医学检查、婚前卫生咨询和指导；
按引导语核对前两项的归属
-/
def check_74545fd0383b_3 : Rule :=
  ⟨"母婴保健服务主要包括下列事项", .member, "有关母婴保健的科普宣传、教育和咨询", "婚前医学检查、婚前卫生咨询和指导"⟩
theorem rule_74545fd0383b_3 (e : Evidence) (i : Position) :
    review check_74545fd0383b_3 e i = .listed ↔
    e.applies check_74545fd0383b_3 i (words check_74545fd0383b_3 i) = .yes ∧
    e.fact check_74545fd0383b_3 i (words check_74545fd0383b_3 i) = .yes :=
  positive_iff check_74545fd0383b_3 e i
example : tests check_74545fd0383b_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第三十条（节选）　劳动者因依法参加下列社会活动占用工作时间的，用人单位应当视同劳动者提供正常劳动并支付其工资：（一）行使选举权或者被选举权；（二）人大代表、政协委员依法履行职责；
按引导语核对前两项的归属
-/
def check_3a48a7636af6_30 : Rule :=
  ⟨"劳动者因依法参加下列社会活动占用工作时间的，用人单位应当视同劳动者提供正常劳动并支付其工资", .member, "行使选举权或者被选举权", "人大代表、政协委员依法履行职责"⟩
theorem rule_3a48a7636af6_30 (e : Evidence) (i : Position) :
    review check_3a48a7636af6_30 e i = .listed ↔
    e.applies check_3a48a7636af6_30 i (words check_3a48a7636af6_30 i) = .yes ∧
    e.fact check_3a48a7636af6_30 i (words check_3a48a7636af6_30 i) = .yes :=
  positive_iff check_3a48a7636af6_30 e i
example : tests check_3a48a7636af6_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第三十五条（节选）　除下列款项外，用人单位不得从劳动者的工资中代扣：（一）劳动者应当缴纳的个人所得税；（二）劳动者个人应当缴纳的社会保险费和住房公积金；
按引导语核对前两项的归属
-/
def check_3a48a7636af6_35 : Rule :=
  ⟨"除下列款项外，用人单位不得从劳动者的工资中代扣", .member, "劳动者应当缴纳的个人所得税", "劳动者个人应当缴纳的社会保险费和住房公积金"⟩
theorem rule_3a48a7636af6_35 (e : Evidence) (i : Position) :
    review check_3a48a7636af6_35 e i = .listed ↔
    e.applies check_3a48a7636af6_35 i (words check_3a48a7636af6_35 i) = .yes ∧
    e.fact check_3a48a7636af6_35 i (words check_3a48a7636af6_35 i) = .yes :=
  positive_iff check_3a48a7636af6_35 e i
example : tests check_3a48a7636af6_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第五十三条（节选）　用人单位有下列行为之一的，由人力资源社会保障行政部门责令限期支付劳动者工资、加班加点工资、劳动者工资低于当地最低工资标准的差额部分；逾期不支付的，责令用人单位按照应付金额百分之五十以上百分之一百以下的标准向劳动者加付赔偿金：（一）克扣、无故拖欠劳动者工资；（二）拒不支付劳动者加班加点工资；
按引导语核对前两项的归属
-/
def check_3a48a7636af6_53 : Rule :=
  ⟨"用人单位有下列行为之一的，由人力资源社会保障行政部门责令限期支付劳动者工资、加班加点工资、劳动者工资低于当地最低工资标准的差额部分；逾期不支付的，责令用人单位按照应付金额百分之五十以上百分之一百以下的标准向劳动者加付赔偿金", .member, "克扣、无故拖欠劳动者工资", "拒不支付劳动者加班加点工资"⟩
theorem rule_3a48a7636af6_53 (e : Evidence) (i : Position) :
    review check_3a48a7636af6_53 e i = .listed ↔
    e.applies check_3a48a7636af6_53 i (words check_3a48a7636af6_53 i) = .yes ∧
    e.fact check_3a48a7636af6_53 i (words check_3a48a7636af6_53 i) = .yes :=
  positive_iff check_3a48a7636af6_53 e i
example : tests check_3a48a7636af6_53 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第六十条（节选）　人力资源社会保障行政部门及其工作人员违反本条例规定有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）玩忽职守、滥用职权；（二）利用职权谋取利益；
按引导语核对前两项的归属
-/
def check_3a48a7636af6_60 : Rule :=
  ⟨"人力资源社会保障行政部门及其工作人员违反本条例规定有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "玩忽职守、滥用职权", "利用职权谋取利益"⟩
theorem rule_3a48a7636af6_60 (e : Evidence) (i : Position) :
    review check_3a48a7636af6_60 e i = .listed ↔
    e.applies check_3a48a7636af6_60 i (words check_3a48a7636af6_60 i) = .yes ∧
    e.fact check_3a48a7636af6_60 i (words check_3a48a7636af6_60 i) = .yes :=
  positive_iff check_3a48a7636af6_60 e i
example : tests check_3a48a7636af6_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省工资支付条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b44c019eee46da3b019a
原文节选
第六十三条（节选）　本条例第二十条用于计算劳动者加班加点工资的标准，第二十四条、第二十八条、第二十九条、第三十条用于计算劳动者提供正常劳动支付月工资的标准，第二十六条用于计算不予支付月工资的标准应当按照下列原则确定：（一）用人单位与劳动者双方有约定的，从其约定；（二）双方没有约定的，或者双方的约定标准低于集体合同或者本单位工资支付制度标准的，按照集体合同或者本单位工资支付制度执行；
按引导语核对前两项的归属
-/
def check_3a48a7636af6_63 : Rule :=
  ⟨"本条例第二十条用于计算劳动者加班加点工资的标准，第二十四条、第二十八条、第二十九条、第三十条用于计算劳动者提供正常劳动支付月工资的标准，第二十六条用于计算不予支付月工资的标准应当按照下列原则确定", .member, "用人单位与劳动者双方有约定的，从其约定", "双方没有约定的，或者双方的约定标准低于集体合同或者本单位工资支付制度标准的，按照集体合同或者本单位工资支付制度执行"⟩
theorem rule_3a48a7636af6_63 (e : Evidence) (i : Position) :
    review check_3a48a7636af6_63 e i = .listed ↔
    e.applies check_3a48a7636af6_63 i (words check_3a48a7636af6_63 i) = .yes ∧
    e.fact check_3a48a7636af6_63 i (words check_3a48a7636af6_63 i) = .yes :=
  positive_iff check_3a48a7636af6_63 e i
example : tests check_3a48a7636af6_63 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省广告条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb688822730168abe434380a63
原文节选
第五十九条（节选）　有下列情形之一，违法事实清楚，当场可以查实，且当事人及时改正，主动消除或者减轻危害后果的，依法从轻、减轻处罚；违法行为轻微并及时纠正，没有造成危害后果的，依法不予处罚：（一）广告主在其经营场所或者利用自有媒体发布自有商品或者服务广告使用“国家级”“最高级”“最佳”等用语的；（二）通过大众传播媒介首次发布的广告未显著标明“广告”字样，但能够使消费者辨明其为广告的；
按引导语核对前两项的归属
-/
def check_48cf6f57df5d_59 : Rule :=
  ⟨"有下列情形之一，违法事实清楚，当场可以查实，且当事人及时改正，主动消除或者减轻危害后果的，依法从轻、减轻处罚；违法行为轻微并及时纠正，没有造成危害后果的，依法不予处罚", .member, "广告主在其经营场所或者利用自有媒体发布自有商品或者服务广告使用“国家级”“最高级”“最佳”等用语的", "通过大众传播媒介首次发布的广告未显著标明“广告”字样，但能够使消费者辨明其为广告的"⟩
theorem rule_48cf6f57df5d_59 (e : Evidence) (i : Position) :
    review check_48cf6f57df5d_59 e i = .listed ↔
    e.applies check_48cf6f57df5d_59 i (words check_48cf6f57df5d_59 i) = .yes ∧
    e.fact check_48cf6f57df5d_59 i (words check_48cf6f57df5d_59 i) = .yes :=
  positive_iff check_48cf6f57df5d_59 e i
example : tests check_48cf6f57df5d_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省广播电视管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b9617a3e490161c5a59f3305d7
原文节选
第三十条（节选）　禁止制作、播放含有下列内容的节目：（一）违反宪法确定的基本原则，煽动抗拒或者破坏宪法、法律、法规实施；（二）危害国家统一、主权和领土完整，泄露国家秘密，危害国家安全，损害国家尊严、荣誉和利益，宣扬恐怖主义、极端主义；
按引导语核对前两项禁止事项
-/
def check_5d84512d94fc_30 : Rule :=
  ⟨"禁止制作、播放含有下列内容的节目", .ban, "违反宪法确定的基本原则，煽动抗拒或者破坏宪法、法律、法规实施", "危害国家统一、主权和领土完整，泄露国家秘密，危害国家安全，损害国家尊严、荣誉和利益，宣扬恐怖主义、极端主义"⟩
theorem rule_5d84512d94fc_30 (e : Evidence) (i : Position) :
    review check_5d84512d94fc_30 e i = .prohibited ↔
    e.applies check_5d84512d94fc_30 i (words check_5d84512d94fc_30 i) = .yes ∧
    e.fact check_5d84512d94fc_30 i (words check_5d84512d94fc_30 i) = .yes :=
  positive_iff check_5d84512d94fc_30 e i
example : tests check_5d84512d94fc_30 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《江苏省建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283556577552
原文节选
第十八条（节选）　施工承包人必须为下列从事危险作业的人员办理意外伤害保险，支付保险费：（一）高层建筑的架子工；（二）塔吊安装工；
按引导语核对前两项的归属
-/
def check_1c8035c2d78a_18 : Rule :=
  ⟨"施工承包人必须为下列从事危险作业的人员办理意外伤害保险，支付保险费", .member, "高层建筑的架子工", "塔吊安装工"⟩
theorem rule_1c8035c2d78a_18 (e : Evidence) (i : Position) :
    review check_1c8035c2d78a_18 e i = .listed ↔
    e.applies check_1c8035c2d78a_18 i (words check_1c8035c2d78a_18 i) = .yes ∧
    e.fact check_1c8035c2d78a_18 i (words check_1c8035c2d78a_18 i) = .yes :=
  positive_iff check_1c8035c2d78a_18 e i
example : tests check_1c8035c2d78a_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省收费公路管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b89730197c3c9382e0a8e
原文节选
第十七条（节选）　收费公路的收费权可以转让，但有下列情形之一的不得转让：（一）长度小于一千米的二车道独立桥梁和隧道；（二）收费时间已超过批准收费期限三分之二；
按引导语核对前两项的归属
-/
def check_1fe930c4113d_17 : Rule :=
  ⟨"收费公路的收费权可以转让，但有下列情形之一的不得转让", .member, "长度小于一千米的二车道独立桥梁和隧道", "收费时间已超过批准收费期限三分之二"⟩
theorem rule_1fe930c4113d_17 (e : Evidence) (i : Position) :
    review check_1fe930c4113d_17 e i = .listed ↔
    e.applies check_1fe930c4113d_17 i (words check_1fe930c4113d_17 i) = .yes ∧
    e.fact check_1fe930c4113d_17 i (words check_1fe930c4113d_17 i) = .yes :=
  positive_iff check_1fe930c4113d_17 e i
example : tests check_1fe930c4113d_17 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省教育督导条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b236f017efb6276b56e17
原文节选
第十八条（节选）　教育督导机构对学校的下列事项实施督导：（一）党的建设，党建带团建队建，思想政治和意识形态工作情况；（二）依法依规办学情况；
按引导语核对前两项的归属
-/
def check_762e8b9b192b_18 : Rule :=
  ⟨"教育督导机构对学校的下列事项实施督导", .member, "党的建设，党建带团建队建，思想政治和意识形态工作情况", "依法依规办学情况"⟩
theorem rule_762e8b9b192b_18 (e : Evidence) (i : Position) :
    review check_762e8b9b192b_18 e i = .listed ↔
    e.applies check_762e8b9b192b_18 i (words check_762e8b9b192b_18 i) = .yes ∧
    e.fact check_762e8b9b192b_18 i (words check_762e8b9b192b_18 i) = .yes :=
  positive_iff check_762e8b9b192b_18 e i
example : tests check_762e8b9b192b_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省数据条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0195415f3e4813cb
原文节选
第三条（节选）　本条例中下列用语的含义：（一）数据，是指任何以电子或者其他方式对信息的记录。（二）数据处理，包括数据的收集、存储、使用、加工、传输、提供、公开、删除、销毁等。
按引导语核对前两项的归属
-/
def check_6b8312be9606_3 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "数据，是指任何以电子或者其他方式对信息的记录", "数据处理，包括数据的收集、存储、使用、加工、传输、提供、公开、删除、销毁等"⟩
theorem rule_6b8312be9606_3 (e : Evidence) (i : Position) :
    review check_6b8312be9606_3 e i = .listed ↔
    e.applies check_6b8312be9606_3 i (words check_6b8312be9606_3 i) = .yes ∧
    e.fact check_6b8312be9606_3 i (words check_6b8312be9606_3 i) = .yes :=
  positive_iff check_6b8312be9606_3 e i
example : tests check_6b8312be9606_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省核事故预防和应急管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127e5012a2409
原文节选
第三十七条（节选）　有关单位和个人有下列情形之一的，由有关主管部门责令改正，对有关责任人员依法给予处分；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）不按照规定制定核事故应急预案的；（二）拒不承担核事故应急准备义务的；
按引导语核对前两项的归属
-/
def check_933d4736365f_37 : Rule :=
  ⟨"有关单位和个人有下列情形之一的，由有关主管部门责令改正，对有关责任人员依法给予处分；构成违反治安管理行为的，由公安机关依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "不按照规定制定核事故应急预案的", "拒不承担核事故应急准备义务的"⟩
theorem rule_933d4736365f_37 (e : Evidence) (i : Position) :
    review check_933d4736365f_37 e i = .listed ↔
    e.applies check_933d4736365f_37 i (words check_933d4736365f_37 i) = .yes ∧
    e.fact check_933d4736365f_37 i (words check_933d4736365f_37 i) = .yes :=
  positive_iff check_933d4736365f_37 e i
example : tests check_933d4736365f_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第九条（节选）　县级以上地方各级各类档案馆是集中管理档案的文化事业机构，业务上接受同级档案主管部门的监督和指导，负责接收、收集、整理、保管和提供利用各自分管范围内的档案：（一）综合档案馆收集和管理本级国家机关、政党、社会团体和其他组织及其所属机构形成的档案，本级分管范围内各历史时期的档案和有关资料；（二）专门档案馆收集和管理某一专门领域或者某种特殊载体形态档案；
按引导语核对前两项的归属
-/
def check_65364a9ef3d4_9 : Rule :=
  ⟨"县级以上地方各级各类档案馆是集中管理档案的文化事业机构，业务上接受同级档案主管部门的监督和指导，负责接收、收集、整理、保管和提供利用各自分管范围内的档案", .member, "综合档案馆收集和管理本级国家机关、政党、社会团体和其他组织及其所属机构形成的档案，本级分管范围内各历史时期的档案和有关资料", "专门档案馆收集和管理某一专门领域或者某种特殊载体形态档案"⟩
theorem rule_65364a9ef3d4_9 (e : Evidence) (i : Position) :
    review check_65364a9ef3d4_9 e i = .listed ↔
    e.applies check_65364a9ef3d4_9 i (words check_65364a9ef3d4_9 i) = .yes ∧
    e.fact check_65364a9ef3d4_9 i (words check_65364a9ef3d4_9 i) = .yes :=
  positive_iff check_65364a9ef3d4_9 e i
example : tests check_65364a9ef3d4_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省档案管理条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c709b03b6d
原文节选
第二十九条（节选）　有下列行为之一的，由县级以上档案主管部门、有关主管部门责令其改正；逾期不改的，对单位直接负责的主管人员和其他责任人员依法给予处分；构成犯罪的，依法追究刑事责任：（一）档案工作没有实行集中统一管理，未按有关规定建立档案的；（二）违反本条例第十六条、第十七条规定，不按规定归档或者不按期移交档案的；
按引导语核对前两项的归属
-/
def check_65364a9ef3d4_29 : Rule :=
  ⟨"有下列行为之一的，由县级以上档案主管部门、有关主管部门责令其改正；逾期不改的，对单位直接负责的主管人员和其他责任人员依法给予处分；构成犯罪的，依法追究刑事责任", .member, "档案工作没有实行集中统一管理，未按有关规定建立档案的", "违反本条例第十六条、第十七条规定，不按规定归档或者不按期移交档案的"⟩
theorem rule_65364a9ef3d4_29 (e : Evidence) (i : Position) :
    review check_65364a9ef3d4_29 e i = .listed ↔
    e.applies check_65364a9ef3d4_29 i (words check_65364a9ef3d4_29 i) = .yes ∧
    e.fact check_65364a9ef3d4_29 i (words check_65364a9ef3d4_29 i) = .yes :=
  positive_iff check_65364a9ef3d4_29 e i
example : tests check_65364a9ef3d4_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省气候资源保护和开发利用条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128807b623a18
原文节选
第三十六条（节选）　本条例下列用语的含义：（一）气候资源，是指能被人类生产和生活所利用的太阳光照、热量、降水、云水、风以及其他可开发利用的大气成分等自然物质和能量。（二）气候可行性论证，是指依据已有的气候资源探测资料，运用科学手段和方法，对与气候条件密切相关的规划和建设项目的气候适宜性、风险性以及可能对局地气候产生的影响进行事前分析、预测和评估，并提出预防或者减轻不良影响的对策和措施的结论。
按引导语核对前两项的归属
-/
def check_e79c9ce463b2_36 : Rule :=
  ⟨"本条例下列用语的含义", .member, "气候资源，是指能被人类生产和生活所利用的太阳光照、热量、降水、云水、风以及其他可开发利用的大气成分等自然物质和能量", "气候可行性论证，是指依据已有的气候资源探测资料，运用科学手段和方法，对与气候条件密切相关的规划和建设项目的气候适宜性、风险性以及可能对局地气候产生的影响进行事前分析、预测和评估，并提出预防或者减轻不良影响的对策和措施的结论"⟩
theorem rule_e79c9ce463b2_36 (e : Evidence) (i : Position) :
    review check_e79c9ce463b2_36 e i = .listed ↔
    e.applies check_e79c9ce463b2_36 i (words check_e79c9ce463b2_36 i) = .yes ∧
    e.fact check_e79c9ce463b2_36 i (words check_e79c9ce463b2_36 i) = .yes :=
  positive_iff check_e79c9ce463b2_36 e i
example : tests check_e79c9ce463b2_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127cb76de0bcd
原文节选
第九条（节选）　各有关部门和单位应当按照下列规定履行相应职责：（一）海事管理机构负责管辖水域搜寻救助现场的水上交通管制，组织、协调相关船舶、设施参加水上搜寻救助行动，以及承担县级以上地方人民政府委托或者交办的其他工作；（二）海洋与渔业部门负责组织海洋水质、海潮、海浪等监测，协调渔业船舶参加水上搜寻救助行动，并对渔业船舶遇险应急提供必要的技术支持；
按引导语核对前两项义务
-/
def check_87c1b1e47fd8_9 : Rule :=
  ⟨"各有关部门和单位应当按照下列规定履行相应职责", .must, "海事管理机构负责管辖水域搜寻救助现场的水上交通管制，组织、协调相关船舶、设施参加水上搜寻救助行动，以及承担县级以上地方人民政府委托或者交办的其他工作", "海洋与渔业部门负责组织海洋水质、海潮、海浪等监测，协调渔业船舶参加水上搜寻救助行动，并对渔业船舶遇险应急提供必要的技术支持"⟩
theorem rule_87c1b1e47fd8_9 (e : Evidence) (i : Position) :
    review check_87c1b1e47fd8_9 e i = .fulfilled ↔
    e.applies check_87c1b1e47fd8_9 i (words check_87c1b1e47fd8_9 i) = .yes ∧
    e.fact check_87c1b1e47fd8_9 i (words check_87c1b1e47fd8_9 i) = .yes :=
  positive_iff check_87c1b1e47fd8_9 e i
example : tests check_87c1b1e47fd8_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江苏省水利工程管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06bbbaa7f1621
原文节选
第八条（节选）　为了保护水利工程设施的安全，发挥工程应有的效益，所有单位和个人必须遵守以下规定：（一）禁止损坏涵闸、抽水站、水电站等各类建筑物及机电设备、水文、通讯、供电、观测等设施；（二）禁止在堤坝、渠道上扒口、取土、打井、挖坑、埋葬、建窑、垦种、放牧和毁坏块石护坡、林木草皮等其他行为；
按引导语核对前两项的归属
-/
def check_09d692cefa33_8 : Rule :=
  ⟨"为了保护水利工程设施的安全，发挥工程应有的效益，所有单位和个人必须遵守以下规定", .member, "禁止损坏涵闸、抽水站、水电站等各类建筑物及机电设备、水文、通讯、供电、观测等设施", "禁止在堤坝、渠道上扒口、取土、打井、挖坑、埋葬、建窑、垦种、放牧和毁坏块石护坡、林木草皮等其他行为"⟩
theorem rule_09d692cefa33_8 (e : Evidence) (i : Position) :
    review check_09d692cefa33_8 e i = .listed ↔
    e.applies check_09d692cefa33_8 i (words check_09d692cefa33_8 i) = .yes ∧
    e.fact check_09d692cefa33_8 i (words check_09d692cefa33_8 i) = .yes :=
  positive_iff check_09d692cefa33_8 e i
example : tests check_09d692cefa33_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省水域治安管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282cb3346fd8
原文节选
第四十三条（节选）　公安机关人民警察在水域治安管理工作中，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任：（一）私分、侵占、挪用、故意损毁收缴财物的；（二）违反规定使用或者不及时返还被侵害人财物的；
按引导语核对前两项的归属
-/
def check_0ff3dfd51d73_43 : Rule :=
  ⟨"公安机关人民警察在水域治安管理工作中，有下列行为之一的，依法给予处分；构成犯罪的，依法追究刑事责任", .member, "私分、侵占、挪用、故意损毁收缴财物的", "违反规定使用或者不及时返还被侵害人财物的"⟩
theorem rule_0ff3dfd51d73_43 (e : Evidence) (i : Position) :
    review check_0ff3dfd51d73_43 e i = .listed ↔
    e.applies check_0ff3dfd51d73_43 i (words check_0ff3dfd51d73_43 i) = .yes ∧
    e.fact check_0ff3dfd51d73_43 i (words check_0ff3dfd51d73_43 i) = .yes :=
  positive_iff check_0ff3dfd51d73_43 e i
example : tests check_0ff3dfd51d73_43 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省水路交通运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601967b7f46801885
原文节选
第七十五条（节选）　本条例下列用语的含义：（一）船闸引航道，是指船闸（包括具有通航功能的节制闸、套闸等通航建筑物）两端上、下闸门以外的一段航道，其长度按照船闸设计文件确定。（二）港口公用基础设施，是指用于港口公用的航道、防波堤、锚地等设施。
按引导语核对前两项的归属
-/
def check_cea0c0e1bcaa_75 : Rule :=
  ⟨"本条例下列用语的含义", .member, "船闸引航道，是指船闸（包括具有通航功能的节制闸、套闸等通航建筑物）两端上、下闸门以外的一段航道，其长度按照船闸设计文件确定", "港口公用基础设施，是指用于港口公用的航道、防波堤、锚地等设施"⟩
theorem rule_cea0c0e1bcaa_75 (e : Evidence) (i : Position) :
    review check_cea0c0e1bcaa_75 e i = .listed ↔
    e.applies check_cea0c0e1bcaa_75 i (words check_cea0c0e1bcaa_75 i) = .yes ∧
    e.fact check_cea0c0e1bcaa_75 i (words check_cea0c0e1bcaa_75 i) = .yes :=
  positive_iff check_cea0c0e1bcaa_75 e i
example : tests check_cea0c0e1bcaa_75 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第十九条（节选）　符合经济困难条件并经民政、总工会等有关部门和单位认定的下列人员，因维护自身合法权益申请法律援助的，不受法律援助事项范围限制：（一）特困人员、最低生活保障对象、低保边缘家庭成员、支出型困难家庭成员等低收入人口；（二）无固定收入的重度残疾人；
按引导语核对前两项的归属
-/
def check_32614bfcebe5_19 : Rule :=
  ⟨"符合经济困难条件并经民政、总工会等有关部门和单位认定的下列人员，因维护自身合法权益申请法律援助的，不受法律援助事项范围限制", .member, "特困人员、最低生活保障对象、低保边缘家庭成员、支出型困难家庭成员等低收入人口", "无固定收入的重度残疾人"⟩
theorem rule_32614bfcebe5_19 (e : Evidence) (i : Position) :
    review check_32614bfcebe5_19 e i = .listed ↔
    e.applies check_32614bfcebe5_19 i (words check_32614bfcebe5_19 i) = .yes ∧
    e.fact check_32614bfcebe5_19 i (words check_32614bfcebe5_19 i) = .yes :=
  positive_iff check_32614bfcebe5_19 e i
example : tests check_32614bfcebe5_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省法律援助条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310192b2f7ae1a077c
原文节选
第二十九条（节选）　法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况：（一）无固定生活来源的未成年人、老年人、残疾人等特定群体；（二）社会救助、司法救助或者优抚对象；
按引导语核对前两项的归属
-/
def check_32614bfcebe5_29 : Rule :=
  ⟨"法律援助申请人有材料证明属于下列人员之一的，免予核查经济困难状况", .member, "无固定生活来源的未成年人、老年人、残疾人等特定群体", "社会救助、司法救助或者优抚对象"⟩
theorem rule_32614bfcebe5_29 (e : Evidence) (i : Position) :
    review check_32614bfcebe5_29 e i = .listed ↔
    e.applies check_32614bfcebe5_29 i (words check_32614bfcebe5_29 i) = .yes ∧
    e.fact check_32614bfcebe5_29 i (words check_32614bfcebe5_29 i) = .yes :=
  positive_iff check_32614bfcebe5_29 e i
example : tests check_32614bfcebe5_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省海域使用管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176d160256f48a5
原文节选
第十九条（节选）　符合海洋功能区划的海域使用申请，可能造成下列后果之一的，不得批准：（一）严重破坏海域资源、环境、自然景观和生态平衡的；（二）造成航道、港区、沿海港河淤积、堵塞以及其他有碍锚地、港口生产作业的；
按引导语核对前两项禁止事项
-/
def check_4a1e892b9c1c_19 : Rule :=
  ⟨"符合海洋功能区划的海域使用申请，可能造成下列后果之一的，不得批准", .ban, "严重破坏海域资源、环境、自然景观和生态平衡的", "造成航道、港区、沿海港河淤积、堵塞以及其他有碍锚地、港口生产作业的"⟩
theorem rule_4a1e892b9c1c_19 (e : Evidence) (i : Position) :
    review check_4a1e892b9c1c_19 e i = .prohibited ↔
    e.applies check_4a1e892b9c1c_19 i (words check_4a1e892b9c1c_19 i) = .yes ∧
    e.fact check_4a1e892b9c1c_19 i (words check_4a1e892b9c1c_19 i) = .yes :=
  positive_iff check_4a1e892b9c1c_19 e i
example : tests check_4a1e892b9c1c_19 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《江苏省消防条例》
https://flk.npc.gov.cn/detail?id=ff808181864a5d91018653f61bbd4f61
原文节选
第十七条（节选）　村民委员会、居民委员会应当履行下列消防工作职责：（一）建立健全消防安全制度，确定消防安全管理人；（二）协助乡镇人民政府、街道办事处或者有关部门开展相关消防工作；
按引导语核对前两项义务
-/
def check_01a9c73ee46d_17 : Rule :=
  ⟨"村民委员会、居民委员会应当履行下列消防工作职责", .must, "建立健全消防安全制度，确定消防安全管理人", "协助乡镇人民政府、街道办事处或者有关部门开展相关消防工作"⟩
theorem rule_01a9c73ee46d_17 (e : Evidence) (i : Position) :
    review check_01a9c73ee46d_17 e i = .fulfilled ↔
    e.applies check_01a9c73ee46d_17 i (words check_01a9c73ee46d_17 i) = .yes ∧
    e.fact check_01a9c73ee46d_17 i (words check_01a9c73ee46d_17 i) = .yes :=
  positive_iff check_01a9c73ee46d_17 e i
example : tests check_01a9c73ee46d_17 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江苏省燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01953c29103a4a11
原文节选
第六十五条（节选）　有下列情形之一，构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任：（一）阻碍燃气设施建设或者燃气设施抢修，致使燃气设施建设或者燃气设施抢修不能正常进行的；（二）扰乱燃气生产、经营秩序，致使生产经营不能正常进行的；
按引导语核对前两项的归属
-/
def check_bd58f25bb91e_65 : Rule :=
  ⟨"有下列情形之一，构成违反治安管理行为的，由公安机关依法处罚；构成犯罪的，依法追究刑事责任", .member, "阻碍燃气设施建设或者燃气设施抢修，致使燃气设施建设或者燃气设施抢修不能正常进行的", "扰乱燃气生产、经营秩序，致使生产经营不能正常进行的"⟩
theorem rule_bd58f25bb91e_65 (e : Evidence) (i : Position) :
    review check_bd58f25bb91e_65 e i = .listed ↔
    e.applies check_bd58f25bb91e_65 i (words check_bd58f25bb91e_65 i) = .yes ∧
    e.fact check_bd58f25bb91e_65 i (words check_bd58f25bb91e_65 i) = .yes :=
  positive_iff check_bd58f25bb91e_65 e i
example : tests check_bd58f25bb91e_65 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省爱国卫生条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127c6ee1707c3
原文节选
第九条（节选）　爱卫会成员单位应当按照本级人民政府确定的职责分工共同做好爱国卫生工作，履行下列主要职责：（一）发展改革部门负责统筹安排爱国卫生基本建设项目，做好爱国卫生专项规划立项审核；（二）教育行政部门负责加强对学生的健康教育，普及卫生知识，培养健康行为和生活方式，组织师生积极参加爱国卫生活动和卫生宣传活动；
按引导语核对前两项义务
-/
def check_2229c3ad0e74_9 : Rule :=
  ⟨"爱卫会成员单位应当按照本级人民政府确定的职责分工共同做好爱国卫生工作，履行下列主要职责", .must, "发展改革部门负责统筹安排爱国卫生基本建设项目，做好爱国卫生专项规划立项审核", "教育行政部门负责加强对学生的健康教育，普及卫生知识，培养健康行为和生活方式，组织师生积极参加爱国卫生活动和卫生宣传活动"⟩
theorem rule_2229c3ad0e74_9 (e : Evidence) (i : Position) :
    review check_2229c3ad0e74_9 e i = .fulfilled ↔
    e.applies check_2229c3ad0e74_9 i (words check_2229c3ad0e74_9 i) = .yes ∧
    e.fact check_2229c3ad0e74_9 i (words check_2229c3ad0e74_9 i) = .yes :=
  positive_iff check_2229c3ad0e74_9 e i
example : tests check_2229c3ad0e74_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江苏省生态公益林条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283ab0d47a25
原文节选
第二十二条（节选）　除第二十一条规定以外的生态公益林可以进行更新采伐、抚育采伐或者采挖、低效林分改造采伐，但下列生态公益林不得进行更新采伐：（一）坡度二十五度以上的生态公益林；（二）坡度二十五度以下天然形成的生态公益林；
按引导语核对前两项的归属
-/
def check_d0f5e6a79d4f_22 : Rule :=
  ⟨"除第二十一条规定以外的生态公益林可以进行更新采伐、抚育采伐或者采挖、低效林分改造采伐，但下列生态公益林不得进行更新采伐", .member, "坡度二十五度以上的生态公益林", "坡度二十五度以下天然形成的生态公益林"⟩
theorem rule_d0f5e6a79d4f_22 (e : Evidence) (i : Position) :
    review check_d0f5e6a79d4f_22 e i = .listed ↔
    e.applies check_d0f5e6a79d4f_22 i (words check_d0f5e6a79d4f_22 i) = .yes ∧
    e.fact check_d0f5e6a79d4f_22 i (words check_d0f5e6a79d4f_22 i) = .yes :=
  positive_iff check_d0f5e6a79d4f_22 e i
example : tests check_d0f5e6a79d4f_22 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省生活饮用水卫生监督条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0192b2eb9c0f72d6
原文节选
第三十七条（节选）　本条例中下列用语的含义：（一）集中式供水，是指由水源集中取水，通过输配水管网送到用户或者公共取水点的供水方式。（二）二次供水，是指对水压、水量的要求超出公共供水管网供水能力时，通过贮存、加压等设施经管道供给用户或者自用的供水方式。
按引导语核对前两项的归属
-/
def check_9ee561c83228_37 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "集中式供水，是指由水源集中取水，通过输配水管网送到用户或者公共取水点的供水方式", "二次供水，是指对水压、水量的要求超出公共供水管网供水能力时，通过贮存、加压等设施经管道供给用户或者自用的供水方式"⟩
theorem rule_9ee561c83228_37 (e : Evidence) (i : Position) :
    review check_9ee561c83228_37 e i = .listed ↔
    e.applies check_9ee561c83228_37 i (words check_9ee561c83228_37 i) = .yes ∧
    e.fact check_9ee561c83228_37 i (words check_9ee561c83228_37 i) = .yes :=
  positive_iff check_9ee561c83228_37 e i
example : tests check_9ee561c83228_37 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省社会保险基金监督条例》
https://flk.npc.gov.cn/detail?id=ff80808174a08f0e0174bf4dc82b116f
原文节选
第五十八条（节选）　县级以上地方人民政府相关部门、机构有下列行为之一的，由本级人民政府及其相关行政部门或者上级相关行政部门责令限期改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未履行社会保险基金监督法定职责的；（二）拒绝、阻挠社会保险基金监督检查的；
按引导语核对前两项的归属
-/
def check_c4ffbea6240c_58 : Rule :=
  ⟨"县级以上地方人民政府相关部门、机构有下列行为之一的，由本级人民政府及其相关行政部门或者上级相关行政部门责令限期改正；拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "未履行社会保险基金监督法定职责的", "拒绝、阻挠社会保险基金监督检查的"⟩
theorem rule_c4ffbea6240c_58 (e : Evidence) (i : Position) :
    review check_c4ffbea6240c_58 e i = .listed ↔
    e.applies check_c4ffbea6240c_58 i (words check_c4ffbea6240c_58 i) = .yes ∧
    e.fact check_c4ffbea6240c_58 i (words check_c4ffbea6240c_58 i) = .yes :=
  positive_iff check_c4ffbea6240c_58 e i
example : tests check_c4ffbea6240c_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b0cdeb1d01687
原文节选
第三十三条（节选）　违反本条例有下列情形之一的单位，由其上级主管部门对直接负责的主管人员和直接责任人，视情节轻重给予相应的行政处分；应当给予治安管理处罚的，由公安机关依照《中华人民共和国治安管理处罚条例》给予处罚；构成犯罪的，由司法机关依法追究其刑事责任：（一）治安状况混乱或者存在重大治安隐患，拒不整改或者整改不力造成严重后果的；（二）因疏于防范或者管理混乱，发生重大刑事案件或者重大治安灾害事故的；
按引导语核对前两项的归属
-/
def check_04dab6aed38c_33 : Rule :=
  ⟨"违反本条例有下列情形之一的单位，由其上级主管部门对直接负责的主管人员和直接责任人，视情节轻重给予相应的行政处分；应当给予治安管理处罚的，由公安机关依照《中华人民共和国治安管理处罚条例》给予处罚；构成犯罪的，由司法机关依法追究其刑事责任", .member, "治安状况混乱或者存在重大治安隐患，拒不整改或者整改不力造成严重后果的", "因疏于防范或者管理混乱，发生重大刑事案件或者重大治安灾害事故的"⟩
theorem rule_04dab6aed38c_33 (e : Evidence) (i : Position) :
    review check_04dab6aed38c_33 e i = .listed ↔
    e.applies check_04dab6aed38c_33 i (words check_04dab6aed38c_33 i) = .yes ∧
    e.fact check_04dab6aed38c_33 i (words check_04dab6aed38c_33 i) = .yes :=
  positive_iff check_04dab6aed38c_33 e i
example : tests check_04dab6aed38c_33 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省科学技术普及条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a797a79f1
原文节选
第十三条（节选）　科普工作的内容包括：（一）传播科学思想，介绍科学对人类社会发展的引导和促进作用；（二）宣传科学方法，介绍运用唯物辩证法和现代科技手段解决实际问题的知识；
按引导语核对前两项的归属
-/
def check_612dcd9a0340_13 : Rule :=
  ⟨"科普工作的内容包括", .member, "传播科学思想，介绍科学对人类社会发展的引导和促进作用", "宣传科学方法，介绍运用唯物辩证法和现代科技手段解决实际问题的知识"⟩
theorem rule_612dcd9a0340_13 (e : Evidence) (i : Position) :
    review check_612dcd9a0340_13 e i = .listed ↔
    e.applies check_612dcd9a0340_13 i (words check_612dcd9a0340_13 i) = .yes ∧
    e.fact check_612dcd9a0340_13 i (words check_612dcd9a0340_13 i) = .yes :=
  positive_iff check_612dcd9a0340_13 e i
example : tests check_612dcd9a0340_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省精神卫生条例》
https://flk.npc.gov.cn/detail?id=ff8081818180a12d01818f69ba6e0058
原文节选
第五十八条（节选）　违反本条例规定，精神卫生医疗机构、基层医疗卫生机构及其工作人员有下列行为之一的，由卫生健康部门责令改正；逾期不改正的，予以通报批评；造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分，对医务人员可以责令暂停六个月以下执业活动：（一）未按照规定登记报告严重精神障碍患者信息的；（二）未按照规定为严重精神障碍患者建立健康档案，开展随访管理的。
按引导语核对前两项的归属
-/
def check_ac36e71ba5c1_58 : Rule :=
  ⟨"违反本条例规定，精神卫生医疗机构、基层医疗卫生机构及其工作人员有下列行为之一的，由卫生健康部门责令改正；逾期不改正的，予以通报批评；造成严重后果的，对直接负责的主管人员和其他直接责任人员依法给予处分，对医务人员可以责令暂停六个月以下执业活动", .member, "未按照规定登记报告严重精神障碍患者信息的", "未按照规定为严重精神障碍患者建立健康档案，开展随访管理的"⟩
theorem rule_ac36e71ba5c1_58 (e : Evidence) (i : Position) :
    review check_ac36e71ba5c1_58 e i = .listed ↔
    e.applies check_ac36e71ba5c1_58 i (words check_ac36e71ba5c1_58 i) = .yes ∧
    e.fact check_ac36e71ba5c1_58 i (words check_ac36e71ba5c1_58 i) = .yes :=
  positive_iff check_ac36e71ba5c1_58 e i
example : tests check_ac36e71ba5c1_58 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第二十三条（节选）　红十字会财产的主要来源：（一）红十字会会员缴纳的会费；（二）境内外组织和个人捐赠的款物；
按引导语核对前两项的归属
-/
def check_b65dfe32da79_23 : Rule :=
  ⟨"红十字会财产的主要来源", .member, "红十字会会员缴纳的会费", "境内外组织和个人捐赠的款物"⟩
theorem rule_b65dfe32da79_23 (e : Evidence) (i : Position) :
    review check_b65dfe32da79_23 e i = .listed ↔
    e.applies check_b65dfe32da79_23 i (words check_b65dfe32da79_23 i) = .yes ∧
    e.fact check_b65dfe32da79_23 i (words check_b65dfe32da79_23 i) = .yes :=
  positive_iff check_b65dfe32da79_23 e i
example : tests check_b65dfe32da79_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff8081817cbae2b2017cc5ae95203886
原文节选
第五十五条（节选）　自然人、法人或者非法人组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）冒用、滥用、篡改红十字标志和名称的；（二）利用红十字标志和名称牟利的；
按引导语核对前两项的归属
-/
def check_b65dfe32da79_55 : Rule :=
  ⟨"自然人、法人或者非法人组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "冒用、滥用、篡改红十字标志和名称的", "利用红十字标志和名称牟利的"⟩
theorem rule_b65dfe32da79_55 (e : Evidence) (i : Position) :
    review check_b65dfe32da79_55 e i = .listed ↔
    e.applies check_b65dfe32da79_55 i (words check_b65dfe32da79_55 i) = .yes ∧
    e.fact check_b65dfe32da79_55 i (words check_b65dfe32da79_55 i) = .yes :=
  positive_iff check_b65dfe32da79_55 e i
example : tests check_b65dfe32da79_55 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省行业协会条例》
https://flk.npc.gov.cn/detail?id=ff808181971b83ab0197c3c7d36d3b73
原文节选
第二十九条（节选）　行业协会有下列情形之一的，由民政部门或者行业管理部门责令改正，给予警告，可以限期停止活动；情节严重的，由民政部门依法撤销登记：（一）通过制定行业规则或者其他方式妨碍市场公平竞争，损害非协会会员的合法权益或者损害社会公共利益的；（二）限制会员开展正当的经营活动或者参与其他社会活动的；
按引导语核对前两项的归属
-/
def check_13a0435d95ff_29 : Rule :=
  ⟨"行业协会有下列情形之一的，由民政部门或者行业管理部门责令改正，给予警告，可以限期停止活动；情节严重的，由民政部门依法撤销登记", .member, "通过制定行业规则或者其他方式妨碍市场公平竞争，损害非协会会员的合法权益或者损害社会公共利益的", "限制会员开展正当的经营活动或者参与其他社会活动的"⟩
theorem rule_13a0435d95ff_29 (e : Evidence) (i : Position) :
    review check_13a0435d95ff_29 e i = .listed ↔
    e.applies check_13a0435d95ff_29 i (words check_13a0435d95ff_29 i) = .yes ∧
    e.fact check_13a0435d95ff_29 i (words check_13a0435d95ff_29 i) = .yes :=
  positive_iff check_13a0435d95ff_29 e i
example : tests check_13a0435d95ff_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第二十三条（节选）　法律、法规、规章对地域管辖未作明确规定的，由行政管理事项发生地的行政机关管辖，但是有下列情形之一的除外：（一）涉及公民身份事项的，由其住所地行政机关管辖；住所地与经常居住地不一致的，由经常居住地行政机关管辖；住所地与经常居住地都不明确的，由其最后居住地行政机关管辖。（二）涉及法人或者其他组织主体资格事项的，由其主要营业地或者主要办事机构所在地行政机关管辖；主要营业地或者主要办事机构所在地不能确定的，由其注册地或者登记地行政机关管辖。
按引导语核对前两项的归属
-/
def check_9058c6e11002_23 : Rule :=
  ⟨"法律、法规、规章对地域管辖未作明确规定的，由行政管理事项发生地的行政机关管辖，但是有下列情形之一的除外", .member, "涉及公民身份事项的，由其住所地行政机关管辖；住所地与经常居住地不一致的，由经常居住地行政机关管辖；住所地与经常居住地都不明确的，由其最后居住地行政机关管辖", "涉及法人或者其他组织主体资格事项的，由其主要营业地或者主要办事机构所在地行政机关管辖；主要营业地或者主要办事机构所在地不能确定的，由其注册地或者登记地行政机关管辖"⟩
theorem rule_9058c6e11002_23 (e : Evidence) (i : Position) :
    review check_9058c6e11002_23 e i = .listed ↔
    e.applies check_9058c6e11002_23 i (words check_9058c6e11002_23 i) = .yes ∧
    e.fact check_9058c6e11002_23 i (words check_9058c6e11002_23 i) = .yes :=
  positive_iff check_9058c6e11002_23 e i
example : tests check_9058c6e11002_23 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省行政程序条例》
https://flk.npc.gov.cn/detail?id=ff80818182d99bf60182edacac912ca8
原文节选
第一百零六条（节选）　行政机关实施行政检查可以采取下列方法：（一）听取检查对象情况说明；（二）查阅、调取、复制相关资料；
按引导语核对前两项的归属
-/
def check_9058c6e11002_106 : Rule :=
  ⟨"行政机关实施行政检查可以采取下列方法", .member, "听取检查对象情况说明", "查阅、调取、复制相关资料"⟩
theorem rule_9058c6e11002_106 (e : Evidence) (i : Position) :
    review check_9058c6e11002_106 e i = .listed ↔
    e.applies check_9058c6e11002_106 i (words check_9058c6e11002_106 i) = .yes ∧
    e.fact check_9058c6e11002_106 i (words check_9058c6e11002_106 i) = .yes :=
  positive_iff check_9058c6e11002_106 e i
example : tests check_9058c6e11002_106 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省通榆河水污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a06b9cdd6514fb
原文节选
第四条（节选）　通榆河实行分级保护，划分为三级保护区：（一）一级保护区范围为，通榆河（新通扬运河海安至东温庄水库段）以及沿岸两侧各一公里，主要供水河道以及沿岸两侧各一公里，如泰运河（如泰运河闸至如海运河交汇口段）以及沿岸两侧各一公里区域；（二）二级保护区范围为，新沂河南偏泓、盐河和斗龙港、新洋港、黄沙港、射阳河、丁溪河（车路河）、沂南小河、沭新河等与通榆河平交的主要河道上溯五公里以及沿岸两侧各一公里区域；
按引导语核对前两项的归属
-/
def check_0da37261e464_4 : Rule :=
  ⟨"通榆河实行分级保护，划分为三级保护区", .member, "一级保护区范围为，通榆河（新通扬运河海安至东温庄水库段）以及沿岸两侧各一公里，主要供水河道以及沿岸两侧各一公里，如泰运河（如泰运河闸至如海运河交汇口段）以及沿岸两侧各一公里区域", "二级保护区范围为，新沂河南偏泓、盐河和斗龙港、新洋港、黄沙港、射阳河、丁溪河（车路河）、沂南小河、沭新河等与通榆河平交的主要河道上溯五公里以及沿岸两侧各一公里区域"⟩
theorem rule_0da37261e464_4 (e : Evidence) (i : Position) :
    review check_0da37261e464_4 e i = .listed ↔
    e.applies check_0da37261e464_4 i (words check_0da37261e464_4 i) = .yes ∧
    e.fact check_0da37261e464_4 i (words check_0da37261e464_4 i) = .yes :=
  positive_iff check_0da37261e464_4 e i
example : tests check_0da37261e464_4 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《江苏省道路交通安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018a24f073b103fe
原文节选
第十二条（节选）　车辆所有单位应当加强本单位道路交通安全管理，落实道路交通安全责任，消除交通安全隐患，防范和减少道路交通事故，并遵守下列规定：（一）对本单位人员开展经常性的道路交通安全教育，督促其遵守道路交通安全法律、法规；（二）机动车驾驶人应当具备相应的驾驶资格；
按引导语核对前两项义务
-/
def check_ea992f929534_12 : Rule :=
  ⟨"车辆所有单位应当加强本单位道路交通安全管理，落实道路交通安全责任，消除交通安全隐患，防范和减少道路交通事故，并遵守下列规定", .must, "对本单位人员开展经常性的道路交通安全教育，督促其遵守道路交通安全法律、法规", "机动车驾驶人应当具备相应的驾驶资格"⟩
theorem rule_ea992f929534_12 (e : Evidence) (i : Position) :
    review check_ea992f929534_12 e i = .fulfilled ↔
    e.applies check_ea992f929534_12 i (words check_ea992f929534_12 i) = .yes ∧
    e.fact check_ea992f929534_12 i (words check_ea992f929534_12 i) = .yes :=
  positive_iff check_ea992f929534_12 e i
example : tests check_ea992f929534_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《江苏省食品安全条例》
https://flk.npc.gov.cn/detail?id=ff8081818f19d612018f55cd5fe57cb8
原文节选
第十四条（节选）　除《中华人民共和国食品安全法》等法律、法规禁止生产经营的食品、食品添加剂和食品相关产品外，还禁止生产经营下列食品、食品添加剂和食品相关产品：（一）以废弃食用油脂加工制作的食品、食品添加剂；（二）注水或者注入其他可能危害人体健康物质的禽、畜、水产动物肉类；
按引导语核对前两项的归属
-/
def check_62d68ff1a1b0_14 : Rule :=
  ⟨"除《中华人民共和国食品安全法》等法律、法规禁止生产经营的食品、食品添加剂和食品相关产品外，还禁止生产经营下列食品、食品添加剂和食品相关产品", .member, "以废弃食用油脂加工制作的食品、食品添加剂", "注水或者注入其他可能危害人体健康物质的禽、畜、水产动物肉类"⟩
theorem rule_62d68ff1a1b0_14 (e : Evidence) (i : Position) :
    review check_62d68ff1a1b0_14 e i = .listed ↔
    e.applies check_62d68ff1a1b0_14 i (words check_62d68ff1a1b0_14 i) = .yes ∧
    e.fact check_62d68ff1a1b0_14 i (words check_62d68ff1a1b0_14 i) = .yes :=
  positive_iff check_62d68ff1a1b0_14 e i
example : tests check_62d68ff1a1b0_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
