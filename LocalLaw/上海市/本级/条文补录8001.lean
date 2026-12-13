import LocalLaw.ExternalChoices

/- 仅判断是否触发转引或例外。须结合原文确认所指事项、前后条款和其他条件。
列出的依据逐类核实，同一依据须同时满足存在与适用两项。多人约定、组合来源按原文整体核实。
本项未触发不说明原规则必然适用。未核实的效力或冲突填待核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.ExternalChoices

/- 《上海市中小学校学生伤害事故处理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955fc30c7d2b24
原文节选
第八条（节选）　对学生伤害事故的发生有过错的责任人，应当承担损害赔偿责任，法律另有规定的，从其规定。
另有规定援引核对
-/
def check_911c981b2ee7_8 : Rule :=
  ⟨"对学生伤害事故的发生有过错的责任人，应当承担损害赔偿责任，", "法律另有规定", "的，从其规定", .law, [], true⟩
theorem rule_911c981b2ee7_8 (e : Evidence) :
    review check_911c981b2ee7_8 e = branch check_911c981b2ee7_8 ↔ matched check_911c981b2ee7_8 e :=
  branch_iff check_911c981b2ee7_8 e
example : tests check_911c981b2ee7_8 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市产品质量条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f471923487
原文节选
第四十条（节选）　违反本条例规定的行为，有关法律、行政法规已有处罚规定的，适用其规定。
另有规定援引核对
-/
def check_2515c7d45b79_40 : Rule :=
  ⟨"违反本条例规定的行为，", "有关法律、行政法规已有处罚规定", "的，适用其规定", .law, [.administrative], true⟩
theorem rule_2515c7d45b79_40 (e : Evidence) :
    review check_2515c7d45b79_40 e = branch check_2515c7d45b79_40 ↔ matched check_2515c7d45b79_40 e :=
  branch_iff check_2515c7d45b79_40 e
example : tests check_2515c7d45b79_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第十二条（节选）　除法律、法规另有规定外，企业等经营主体有权自主决定加入或者退出行业协会、商会等社会组织，任何单位和个人不得干预。
另有规定例外核对
-/
def check_9f983cac7d49_12 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，企业等经营主体有权自主决定加入或者退出行业协会、商会等社会组织，任何单位和个人不得干预", .law, [.regulation], false⟩
theorem rule_9f983cac7d49_12 (e : Evidence) :
    review check_9f983cac7d49_12 e = branch check_9f983cac7d49_12 ↔ matched check_9f983cac7d49_12 e :=
  branch_iff check_9f983cac7d49_12 e
example : tests check_9f983cac7d49_12 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第三十条（节选）　除法律、法规另有规定外，企业等经营主体有权自主选择中介服务机构，任何行政管理部门不得为其指定或者变相指定中介服务机构，不得强制或者变相强制企业等经营主体接受中介服务。
另有规定例外核对
-/
def check_9f983cac7d49_30 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，企业等经营主体有权自主选择中介服务机构，任何行政管理部门不得为其指定或者变相指定中介服务机构，不得强制或者变相强制企业等经营主体接受中介服务", .law, [.regulation], false⟩
theorem rule_9f983cac7d49_30 (e : Evidence) :
    review check_9f983cac7d49_30 e = branch check_9f983cac7d49_30 ↔ matched check_9f983cac7d49_30 e :=
  branch_iff check_9f983cac7d49_30 e
example : tests check_9f983cac7d49_30 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第三十四条（节选）　除法律、法规另有规定外，市、区人民政府及其部门签发的电子证照应当向市电子证照库实时归集，确保数据完整、准确。
另有规定例外核对
-/
def check_9f983cac7d49_34 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，市、区人民政府及其部门签发的电子证照应当向市电子证照库实时归集，确保数据完整、准确", .law, [.regulation], false⟩
theorem rule_9f983cac7d49_34 (e : Evidence) :
    review check_9f983cac7d49_34 e = branch check_9f983cac7d49_34 ↔ matched check_9f983cac7d49_34 e :=
  branch_iff check_9f983cac7d49_34 e
example : tests check_9f983cac7d49_34 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第三十六条（节选）　电子证照与纸质证照具有同等法律效力，但法律、行政法规另有规定的除外。
另有规定例外核对
-/
def check_9f983cac7d49_36 : Rule :=
  ⟨"电子证照与纸质证照具有同等法律效力，但", "法律、行政法规另有规定", "的除外", .law, [.administrative], false⟩
theorem rule_9f983cac7d49_36 (e : Evidence) :
    review check_9f983cac7d49_36 e = branch check_9f983cac7d49_36 ↔ matched check_9f983cac7d49_36 e :=
  branch_iff check_9f983cac7d49_36 e
example : tests check_9f983cac7d49_36 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019c51574b614bc1
原文节选
第七十五条（节选）　采取普遍停产、停业等措施的，应当提前书面通知企业或者向社会公告，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_9f983cac7d49_75 : Rule :=
  ⟨"采取普遍停产、停业等措施的，应当提前书面通知企业或者向社会公告，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_9f983cac7d49_75 (e : Evidence) :
    review check_9f983cac7d49_75 e = branch check_9f983cac7d49_75 ↔ matched check_9f983cac7d49_75 e :=
  branch_iff check_9f983cac7d49_75 e
example : tests check_9f983cac7d49_75 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市住房租赁条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c51843f8b4d51
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_c9246deba8e8_52 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_c9246deba8e8_52 (e : Evidence) :
    review check_c9246deba8e8_52 e = branch check_c9246deba8e8_52 ↔ matched check_c9246deba8e8_52 e :=
  branch_iff check_c9246deba8e8_52 e
example : tests check_c9246deba8e8_52 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市体育发展条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24da9e018cebe351d85720
原文节选
第六十五条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_5ebc768aea75_65 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_5ebc768aea75_65 (e : Evidence) :
    review check_5ebc768aea75_65 e = branch check_5ebc768aea75_65 ↔ matched check_5ebc768aea75_65 e :=
  branch_iff check_5ebc768aea75_65 e
example : tests check_5ebc768aea75_65 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第十条（节选）　用电计量装置和供电设施由供电企业维护，受电设施由电力用户维护，当事人另有约定的从其约定。
另有约定援引核对
-/
def check_bcdf40d25b74_10 : Rule :=
  ⟨"用电计量装置和供电设施由供电企业维护，受电设施由电力用户维护，", "当事人另有约定", "的从其约定", .agreement, [], true⟩
theorem rule_bcdf40d25b74_10 (e : Evidence) :
    review check_bcdf40d25b74_10 e = branch check_bcdf40d25b74_10 ↔ matched check_bcdf40d25b74_10 e :=
  branch_iff check_bcdf40d25b74_10 e
example : tests check_bcdf40d25b74_10 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《上海市供用电条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebc2caa0a3600
原文节选
第二十六条（节选）　除法律、法规另有规定外，供电企业有权拒绝任何单位和个人查询其他电力用户的信息。
另有规定例外核对
-/
def check_bcdf40d25b74_26 : Rule :=
  ⟨"除", "法律、法规另有规定", "外，供电企业有权拒绝任何单位和个人查询其他电力用户的信息", .law, [.regulation], false⟩
theorem rule_bcdf40d25b74_26 (e : Evidence) :
    review check_bcdf40d25b74_26 e = branch check_bcdf40d25b74_26 ↔ matched check_bcdf40d25b74_26 e :=
  branch_iff check_bcdf40d25b74_26 e
example : tests check_bcdf40d25b74_26 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市促进科技成果转化条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282857c76b28
原文节选
第四条（节选）　科技成果完成单位对其取得的科技成果转化收入，可以规定或者与科技人员约定奖励和报酬的方式、数额和时限并自主实施，但国家另有规定的除外。
另有规定例外核对
-/
def check_b064a02fb8d5_4 : Rule :=
  ⟨"科技成果完成单位对其取得的科技成果转化收入，可以规定或者与科技人员约定奖励和报酬的方式、数额和时限并自主实施，但", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_b064a02fb8d5_4 (e : Evidence) :
    review check_b064a02fb8d5_4 e = branch check_b064a02fb8d5_4 ↔ matched check_b064a02fb8d5_4 e :=
  branch_iff check_b064a02fb8d5_4 e
example : tests check_b064a02fb8d5_4 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《上海市公共卫生应急管理条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b82fb97b2b34
原文节选
第八十一条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_ebc060a6c84f_81 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_ebc060a6c84f_81 (e : Evidence) :
    review check_ebc060a6c84f_81 e = branch check_ebc060a6c84f_81 ↔ matched check_ebc060a6c84f_81 e :=
  branch_iff check_ebc060a6c84f_81 e
example : tests check_ebc060a6c84f_81 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市公共文化服务保障与促进条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c50177b838f2662b8a
原文节选
第五十五条（节选）　捐赠人单独捐赠或者主要由捐赠人出资建设的公共文化设施，可以由捐赠人个人冠名或者提出公共文化设施名称，经文化主管部门同意后，报同级人民政府批准，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_59b5edb871ff_55 : Rule :=
  ⟨"捐赠人单独捐赠或者主要由捐赠人出资建设的公共文化设施，可以由捐赠人个人冠名或者提出公共文化设施名称，经文化主管部门同意后，报同级人民政府批准，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_59b5edb871ff_55 (e : Evidence) :
    review check_59b5edb871ff_55 e = branch check_59b5edb871ff_55 ↔ matched check_59b5edb871ff_55 e :=
  branch_iff check_59b5edb871ff_55 e
example : tests check_59b5edb871ff_55 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081818def544c018dfa12238e7105
原文节选
第一百零三条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_47edc0560861_103 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_47edc0560861_103 (e : Evidence) :
    review check_47edc0560861_103 e = branch check_47edc0560861_103 ↔ matched check_47edc0560861_103 e :=
  branch_iff check_47edc0560861_103 e
example : tests check_47edc0560861_103 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市出版物发行管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5183a2a94f3b
原文节选
第三条（节选）　行政法规对音像制品的发行另有规定的，从其规定。
另有规定援引核对
-/
def check_d51453dc2516_3 : Rule :=
  ⟨"", "行政法规对音像制品的发行另有规定", "的，从其规定", .administrative, [], true⟩
theorem rule_d51453dc2516_3 (e : Evidence) :
    review check_d51453dc2516_3 e = branch check_d51453dc2516_3 ↔ matched check_d51453dc2516_3 e :=
  branch_iff check_d51453dc2516_3 e
example : tests check_d51453dc2516_3 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff808181868d680801869264036f7d25
原文节选
第三十三条（节选）　违反本条例规定的行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_64662c6e796e_33 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_64662c6e796e_33 (e : Evidence) :
    review check_64662c6e796e_33 e = branch check_64662c6e796e_33 ↔ matched check_64662c6e796e_33 e :=
  branch_iff check_64662c6e796e_33 e
example : tests check_64662c6e796e_33 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第十二条（节选）　劳动合同自双方当事人签字之日起生效，当事人对生效的期限或者条件有约定的，从其约定。
另有约定援引核对
-/
def check_0c5515efa38c_12 : Rule :=
  ⟨"劳动合同自双方当事人签字之日起生效，", "当事人对生效的期限或者条件有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_0c5515efa38c_12 (e : Evidence) :
    review check_0c5515efa38c_12 e = branch check_0c5515efa38c_12 ↔ matched check_0c5515efa38c_12 e :=
  branch_iff check_0c5515efa38c_12 e
example : tests check_0c5515efa38c_12 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第二十三条（节选）　当事人协商不成的，劳动合同应当继续履行，但法律、法规另有规定的除外。
另有规定例外核对
-/
def check_0c5515efa38c_23 : Rule :=
  ⟨"当事人协商不成的，劳动合同应当继续履行，但", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_0c5515efa38c_23 (e : Evidence) :
    review check_0c5515efa38c_23 e = branch check_0c5515efa38c_23 ↔ matched check_0c5515efa38c_23 e :=
  branch_iff check_0c5515efa38c_23 e
example : tests check_0c5515efa38c_23 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市劳动合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ec28ac2bdf
原文节选
第二十四条（节选）　当事人另有约定的，从其约定。
另有约定援引核对
-/
def check_0c5515efa38c_24 : Rule :=
  ⟨"", "当事人另有约定", "的，从其约定", .agreement, [], true⟩
theorem rule_0c5515efa38c_24 (e : Evidence) :
    review check_0c5515efa38c_24 e = branch check_0c5515efa38c_24 ↔ matched check_0c5515efa38c_24 e :=
  branch_iff check_0c5515efa38c_24 e
example : tests check_0c5515efa38c_24 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered, .notTriggered] := by rfl

/- 《上海市医疗保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b01954b2e425f0808
原文节选
第六十条（节选）　对违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_ce5b2d44e722_60 : Rule :=
  ⟨"对违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_ce5b2d44e722_60 (e : Evidence) :
    review check_ce5b2d44e722_60 e = branch check_ce5b2d44e722_60 ↔ matched check_ce5b2d44e722_60 e :=
  branch_iff check_ce5b2d44e722_60 e
example : tests check_ce5b2d44e722_60 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市单用途预付消费卡管理规定》
https://flk.npc.gov.cn/detail?id=ff8081819c46f9bb019c5166bf244e67
原文节选
第三十二条（节选）　违反本规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_99fe222c87bb_32 : Rule :=
  ⟨"违反本规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_99fe222c87bb_32 (e : Evidence) :
    review check_99fe222c87bb_32 e = branch check_99fe222c87bb_32 ↔ matched check_99fe222c87bb_32 e :=
  branch_iff check_99fe222c87bb_32 e
example : tests check_99fe222c87bb_32 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市城市更新条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d462f72586932
原文节选
第六十一条（节选）　违反本条例规定的行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_6b4826a0ef79_61 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_6b4826a0ef79_61 (e : Evidence) :
    review check_6b4826a0ef79_61 e = branch check_6b4826a0ef79_61 ↔ matched check_6b4826a0ef79_61 e :=
  branch_iff check_6b4826a0ef79_61 e
example : tests check_6b4826a0ef79_61 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市城市管理综合行政执法条例》
https://flk.npc.gov.cn/detail?id=ff8081818d736ac1018d786c84951a9f
原文节选
第十六条（节选）　除法律另有规定外，必须两人以上共同进行。
另有规定例外核对
-/
def check_36f69333fd7f_16 : Rule :=
  ⟨"除", "法律另有规定", "外，必须两人以上共同进行", .law, [], false⟩
theorem rule_36f69333fd7f_16 (e : Evidence) :
    review check_36f69333fd7f_16 e = branch check_36f69333fd7f_16 ↔ matched check_36f69333fd7f_16 e :=
  branch_iff check_36f69333fd7f_16 e
example : tests check_36f69333fd7f_16 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市外商投资条例》
https://flk.npc.gov.cn/detail?id=ff808081777d07c5017786222d950e13
原文节选
第三十九条（节选）　外商投资企业可以依法成立商会、协会，有权自主决定参加或者退出商会、协会，法律、法规另有规定的除外。
另有规定例外核对
-/
def check_c9d2e14e3855_39 : Rule :=
  ⟨"外商投资企业可以依法成立商会、协会，有权自主决定参加或者退出商会、协会，", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_c9d2e14e3855_39 (e : Evidence) :
    review check_c9d2e14e3855_39 e = branch check_c9d2e14e3855_39 ↔ matched check_c9d2e14e3855_39 e :=
  branch_iff check_c9d2e14e3855_39 e
example : tests check_c9d2e14e3855_39 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193191026277cba
原文节选
第四十一条（节选）　除国家另有规定外，用人单位不得以性别、婚育状况等为由，拒绝录（聘）用妇女或者差别化地提高对妇女的录（聘）用标准。
另有规定例外核对
-/
def check_60170d42a2fb_41 : Rule :=
  ⟨"除", "国家另有规定", "外，用人单位不得以性别、婚育状况等为由，拒绝录（聘）用妇女或者差别化地提高对妇女的录（聘）用标准", .state, [], false⟩
theorem rule_60170d42a2fb_41 (e : Evidence) :
    review check_60170d42a2fb_41 e = branch check_60170d42a2fb_41 ↔ matched check_60170d42a2fb_41 e :=
  branch_iff check_60170d42a2fb_41 e
example : tests check_60170d42a2fb_41 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《上海市实施《中华人民共和国农民专业合作社法》办法》
https://flk.npc.gov.cn/detail?id=ff8080817282cc9301729bdd467c180f
原文节选
第四十九条（节选）　对违反本办法的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_e04cbaf9dbe2_49 : Rule :=
  ⟨"对违反本办法的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_e04cbaf9dbe2_49 (e : Evidence) :
    review check_e04cbaf9dbe2_49 e = branch check_e04cbaf9dbe2_49 ↔ matched check_e04cbaf9dbe2_49 e :=
  branch_iff check_e04cbaf9dbe2_49 e
example : tests check_e04cbaf9dbe2_49 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018ce8af0f104293
原文节选
第九条（节选）　因农业结构调整、农业设施建设等，确需将永久基本农田以外的耕地转为其他农用地的，应当按照规定程序办理相关手续，并同步补充数量相等、质量相当、可以长期稳定利用的耕地，但国家另有规定的除外。
另有规定例外核对
-/
def check_0a5e96b40015_9 : Rule :=
  ⟨"因农业结构调整、农业设施建设等，确需将永久基本农田以外的耕地转为其他农用地的，应当按照规定程序办理相关手续，并同步补充数量相等、质量相当、可以长期稳定利用的耕地，但", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_0a5e96b40015_9 (e : Evidence) :
    review check_0a5e96b40015_9 e = branch check_0a5e96b40015_9 ↔ matched check_0a5e96b40015_9 e :=
  branch_iff check_0a5e96b40015_9 e
example : tests check_0a5e96b40015_9 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《上海市实施《中华人民共和国村民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173e71b9e903742
原文节选
第十五条（节选）　法律、法规对讨论决定村集体经济组织财产和成员权益的事项另有规定的，依照其规定。
另有规定援引核对
-/
def check_0fb7a48fcc14_15 : Rule :=
  ⟨"", "法律、法规对讨论决定村集体经济组织财产和成员权益的事项另有规定", "的，依照其规定", .law, [.regulation], true⟩
theorem rule_0fb7a48fcc14_15 (e : Evidence) :
    review check_0fb7a48fcc14_15 e = branch check_0fb7a48fcc14_15 ↔ matched check_0fb7a48fcc14_15 e :=
  branch_iff check_0fb7a48fcc14_15 e
example : tests check_0fb7a48fcc14_15 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市就业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181889567210188b7ecc606067d
原文节选
第七十六条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_cec54cbf2876_76 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_cec54cbf2876_76 (e : Evidence) :
    review check_cec54cbf2876_76 e = branch check_cec54cbf2876_76 ↔ matched check_cec54cbf2876_76 e :=
  branch_iff check_cec54cbf2876_76 e
example : tests check_cec54cbf2876_76 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市市容环境卫生管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d6964018692527b550143
原文节选
第六十七条（节选）　违反本条例规定的行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_99d08ad3a950_67 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_99d08ad3a950_67 (e : Evidence) :
    review check_99d08ad3a950_67 e = branch check_99d08ad3a950_67 ↔ matched check_99d08ad3a950_67 e :=
  branch_iff check_99d08ad3a950_67 e
example : tests check_99d08ad3a950_67 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市建筑市场管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869274dcfb081a
原文节选
第十九条（节选）　全部或者部分使用国有资金投资或者国家融资，以及使用国际组织或者外国政府贷款、援助资金之外的建设工程，可以不进行招标发包，但是国家另有规定的除外。
另有规定例外核对
-/
def check_0520e5e1d2ae_19 : Rule :=
  ⟨"全部或者部分使用国有资金投资或者国家融资，以及使用国际组织或者外国政府贷款、援助资金之外的建设工程，可以不进行招标发包，但是", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_0520e5e1d2ae_19 (e : Evidence) :
    review check_0520e5e1d2ae_19 e = branch check_0520e5e1d2ae_19 ↔ matched check_0520e5e1d2ae_19 e :=
  branch_iff check_0520e5e1d2ae_19 e
example : tests check_0520e5e1d2ae_19 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《上海市建设工程材料管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601955ff6e39c43b0
原文节选
第十七条（节选）　违反本条例规定的行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_c911e051243c_17 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_c911e051243c_17 (e : Evidence) :
    review check_c911e051243c_17 e = branch check_c911e051243c_17 ↔ matched check_c911e051243c_17 e :=
  branch_iff check_c911e051243c_17 e
example : tests check_c911e051243c_17 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市排水与污水处理条例》
https://flk.npc.gov.cn/detail?id=ff8080816fbc57c1017051fc91cd6140
原文节选
第四十七条（节选）　违反本条例规定的行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_efc9d9465cf8_47 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_efc9d9465cf8_47 (e : Evidence) :
    review check_efc9d9465cf8_47 e = branch check_efc9d9465cf8_47 ↔ matched check_efc9d9465cf8_47 e :=
  branch_iff check_efc9d9465cf8_47 e
example : tests check_efc9d9465cf8_47 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市数据条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f79964d067d
原文节选
第十八条（节选）　除法律、行政法规另有规定外，处理个人信息的，应当取得个人同意。
另有规定例外核对
-/
def check_73ae098bb7c2_18 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，处理个人信息的，应当取得个人同意", .law, [.administrative], false⟩
theorem rule_73ae098bb7c2_18 (e : Evidence) :
    review check_73ae098bb7c2_18 e = branch check_73ae098bb7c2_18 ↔ matched check_73ae098bb7c2_18 e :=
  branch_iff check_73ae098bb7c2_18 e
example : tests check_73ae098bb7c2_18 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市无障碍环境建设条例》
https://flk.npc.gov.cn/detail?id=ff80818187c29620018831f1c05d2633
原文节选
第七十二条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_8ffd735b1987_72 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_8ffd735b1987_72 (e : Evidence) :
    review check_8ffd735b1987_72 e = branch check_8ffd735b1987_72 ↔ matched check_8ffd735b1987_72 e :=
  branch_iff check_8ffd735b1987_72 e
example : tests check_8ffd735b1987_72 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市机关运行保障条例》
https://flk.npc.gov.cn/detail?id=ff808181868d64220186978bf7310490
原文节选
第十三条（节选）　除法律另有规定外，不得以任何形式将机关资产用于对外投资或者设立营利性组织。
另有规定例外核对
-/
def check_374ee63cd649_13 : Rule :=
  ⟨"除", "法律另有规定", "外，不得以任何形式将机关资产用于对外投资或者设立营利性组织", .law, [], false⟩
theorem rule_374ee63cd649_13 (e : Evidence) :
    review check_374ee63cd649_13 e = branch check_374ee63cd649_13 ↔ matched check_374ee63cd649_13 e :=
  branch_iff check_374ee63cd649_13 e
example : tests check_374ee63cd649_13 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市档案条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f4a200f0c235d
原文节选
第四十六条（节选）　除法律、行政法规另有规定外，不再以传统载体形式归档和移交。
另有规定例外核对
-/
def check_d5645e67f5b6_46 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不再以传统载体形式归档和移交", .law, [.administrative], false⟩
theorem rule_d5645e67f5b6_46 (e : Evidence) :
    review check_d5645e67f5b6_46 e = branch check_d5645e67f5b6_46 ↔ matched check_d5645e67f5b6_46 e :=
  branch_iff check_d5645e67f5b6_46 e
example : tests check_d5645e67f5b6_46 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c98d2019ac95b531c141e
原文节选
第七十八条（节选）　除法律、行政法规另有规定外，不得强制要求以审计结果作为结算依据。
另有规定例外核对
-/
def check_c452535b2b0c_78 : Rule :=
  ⟨"除", "法律、行政法规另有规定", "外，不得强制要求以审计结果作为结算依据", .law, [.administrative], false⟩
theorem rule_c452535b2b0c_78 (e : Evidence) :
    review check_c452535b2b0c_78 e = branch check_c452535b2b0c_78 ↔ matched check_c452535b2b0c_78 e :=
  branch_iff check_c452535b2b0c_78 e
example : tests check_c452535b2b0c_78 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .notTriggered, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市气象条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019318f20e052871
原文节选
第三十六条（节选）　违反本条例规定，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_3d1bc764b829_36 : Rule :=
  ⟨"违反本条例规定，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_3d1bc764b829_36 (e : Evidence) :
    review check_3d1bc764b829_36 e = branch check_3d1bc764b829_36 ↔ matched check_3d1bc764b829_36 e :=
  branch_iff check_3d1bc764b829_36 e
example : tests check_3d1bc764b829_36 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市水上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff8081817e00906b017e29b28c7c65d9
原文节选
第三十八条（节选）　违反本条例规定，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_c2f81e80b2e6_38 : Rule :=
  ⟨"违反本条例规定，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_c2f81e80b2e6_38 (e : Evidence) :
    review check_c2f81e80b2e6_38 e = branch check_c2f81e80b2e6_38 ↔ matched check_c2f81e80b2e6_38 e :=
  branch_iff check_c2f81e80b2e6_38 e
example : tests check_c2f81e80b2e6_38 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第二条（节选）　本市现有港区和规划港区内河段的管理，法律、法规另有规定的从其规定。
另有规定援引核对
-/
def check_b15b03ef2e8b_2 : Rule :=
  ⟨"本市现有港区和规划港区内河段的管理，", "法律、法规另有规定", "的从其规定", .law, [.regulation], true⟩
theorem rule_b15b03ef2e8b_2 (e : Evidence) :
    review check_b15b03ef2e8b_2 e = branch check_b15b03ef2e8b_2 ↔ matched check_b15b03ef2e8b_2 e :=
  branch_iff check_b15b03ef2e8b_2 e
example : tests check_b15b03ef2e8b_2 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市河道管理条例》
https://flk.npc.gov.cn/detail?id=ff808181868d696401869273ef1907f1
原文节选
第六条（节选）　本市境内的长江河段以及其他跨省、市的重要河段、边界河道的管理分工，国家另有规定的从其规定。
另有规定援引核对
-/
def check_b15b03ef2e8b_6 : Rule :=
  ⟨"本市境内的长江河段以及其他跨省、市的重要河段、边界河道的管理分工，", "国家另有规定", "的从其规定", .state, [], true⟩
theorem rule_b15b03ef2e8b_6 (e : Evidence) :
    review check_b15b03ef2e8b_6 e = branch check_b15b03ef2e8b_6 ↔ matched check_b15b03ef2e8b_6 e :=
  branch_iff check_b15b03ef2e8b_6 e
example : tests check_b15b03ef2e8b_6 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《上海市燃气条例》
https://flk.npc.gov.cn/detail?id=ff8081819c46fdc3019c5169a45d4c94
原文节选
第五十四条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_177d5a71248a_54 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_177d5a71248a_54 (e : Evidence) :
    review check_177d5a71248a_54 e = branch check_177d5a71248a_54 ↔ matched check_177d5a71248a_54 e :=
  branch_iff check_177d5a71248a_54 e
example : tests check_177d5a71248a_54 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市爱国卫生与健康促进条例》
https://flk.npc.gov.cn/detail?id=ff8081818b6b5560018b6efc5f970f1b
原文节选
第四十六条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_998b11a0c8b4_46 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_998b11a0c8b4_46 (e : Evidence) :
    review check_998b11a0c8b4_46 e = branch check_998b11a0c8b4_46 ↔ matched check_998b11a0c8b4_46 e :=
  branch_iff check_998b11a0c8b4_46 e
example : tests check_998b11a0c8b4_46 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市社会信用条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161282aa9f26d97
原文节选
第四十九条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_a75a1106ebe2_49 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_a75a1106ebe2_49 (e : Evidence) :
    review check_a75a1106ebe2_49 e = branch check_a75a1106ebe2_49 ↔ matched check_a75a1106ebe2_49 e :=
  branch_iff check_a75a1106ebe2_49 e
example : tests check_a75a1106ebe2_49 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市粮食安全保障条例》
https://flk.npc.gov.cn/detail?id=ff808181999a5e270199e69d5d1e17d6
原文节选
第六十一条（节选）　对违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_184b7bdb6999_61 : Rule :=
  ⟨"对违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_184b7bdb6999_61 (e : Evidence) :
    review check_184b7bdb6999_61 e = branch check_184b7bdb6999_61 ↔ matched check_184b7bdb6999_61 e :=
  branch_iff check_184b7bdb6999_61 e
example : tests check_184b7bdb6999_61 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184e01a8758091c
原文节选
第三十九条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_ed8919f13dc8_39 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_ed8919f13dc8_39 (e : Evidence) :
    review check_ed8919f13dc8_39 e = branch check_ed8919f13dc8_39 ↔ matched check_ed8919f13dc8_39 e :=
  branch_iff check_ed8919f13dc8_39 e
example : tests check_ed8919f13dc8_39 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市红色资源传承弘扬和保护利用条例》
https://flk.npc.gov.cn/detail?id=ff8081817d283474017d45c38b8d6874
原文节选
第五十三条（节选）　违反本条例规定的行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_37432314a98e_53 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_37432314a98e_53 (e : Evidence) :
    review check_37432314a98e_53 e = branch check_37432314a98e_53 ↔ matched check_37432314a98e_53 e :=
  branch_iff check_37432314a98e_53 e
example : tests check_37432314a98e_53 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市绿色建筑条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b019318d454c439b3
原文节选
第四十一条（节选）　违反本条例的行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_83b95ecc25f1_41 : Rule :=
  ⟨"违反本条例的行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_83b95ecc25f1_41 (e : Evidence) :
    review check_83b95ecc25f1_41 e = branch check_83b95ecc25f1_41 ↔ matched check_83b95ecc25f1_41 e :=
  branch_iff check_83b95ecc25f1_41 e
example : tests check_83b95ecc25f1_41 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第十九条（节选）　除国家另有规定的外，未经市卫生行政管理部门认可的，不得从事作业场所职业危害因素的委托测定。
另有规定例外核对
-/
def check_7e65e32e17f3_19 : Rule :=
  ⟨"除", "国家另有规定", "的外，未经市卫生行政管理部门认可的，不得从事作业场所职业危害因素的委托测定", .state, [], false⟩
theorem rule_7e65e32e17f3_19 (e : Evidence) :
    review check_7e65e32e17f3_19 e = branch check_7e65e32e17f3_19 ↔ matched check_7e65e32e17f3_19 e :=
  branch_iff check_7e65e32e17f3_19 e
example : tests check_7e65e32e17f3_19 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《上海市职业病防治条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285c7f741bc0
原文节选
第二十九条（节选）　国家另有规定的除外。
另有规定例外核对
-/
def check_7e65e32e17f3_29 : Rule :=
  ⟨"", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_7e65e32e17f3_29 (e : Evidence) :
    review check_7e65e32e17f3_29 e = branch check_7e65e32e17f3_29 ↔ matched check_7e65e32e17f3_29 e :=
  branch_iff check_7e65e32e17f3_29 e
example : tests check_7e65e32e17f3_29 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《上海市航道条例》
https://flk.npc.gov.cn/detail?id=ff8080816ecb2302016eceeebc1e0cd5
原文节选
第二十二条（节选）　但国家另有规定的除外。
另有规定例外核对
-/
def check_3b2b686147cd_22 : Rule :=
  ⟨"但", "国家另有规定", "的除外", .state, [], false⟩
theorem rule_3b2b686147cd_22 (e : Evidence) :
    review check_3b2b686147cd_22 e = branch check_3b2b686147cd_22 ↔ matched check_3b2b686147cd_22 e :=
  branch_iff check_3b2b686147cd_22 e
example : tests check_3b2b686147cd_22 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .excepted, .notTriggered] := by rfl

/- 《上海市船舶污染防治条例》
https://flk.npc.gov.cn/detail?id=ff808181869cd6290186b59984df336a
原文节选
第四十八条（节选）　违反本条例规定的行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_9a97b3fe4cc8_48 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_9a97b3fe4cc8_48 (e : Evidence) :
    review check_9a97b3fe4cc8_48 e = branch check_9a97b3fe4cc8_48 ↔ matched check_9a97b3fe4cc8_48 e :=
  branch_iff check_9a97b3fe4cc8_48 e
example : tests check_9a97b3fe4cc8_48 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市节约用水条例》
https://flk.npc.gov.cn/detail?id=ff8081819a7c97b2019ac9aebd101bea
原文节选
第四十条（节选）　违反本条例规定的行为，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_00e95d6e8d64_40 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_00e95d6e8d64_40 (e : Evidence) :
    review check_00e95d6e8d64_40 e = branch check_00e95d6e8d64_40 ↔ matched check_00e95d6e8d64_40 e :=
  branch_iff check_00e95d6e8d64_40 e
example : tests check_00e95d6e8d64_40 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市节约能源条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eee5e85d003cf
原文节选
第十七条（节选）　法律、法规另有规定的除外。
另有规定例外核对
-/
def check_0ed908e1adff_17 : Rule :=
  ⟨"", "法律、法规另有规定", "的除外", .law, [.regulation], false⟩
theorem rule_0ed908e1adff_17 (e : Evidence) :
    review check_0ed908e1adff_17 e = branch check_0ed908e1adff_17 ↔ matched check_0ed908e1adff_17 e :=
  branch_iff check_0ed908e1adff_17 e
example : tests check_0ed908e1adff_17 =
    [.excepted, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .excepted, .excepted, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市药品和医疗器械管理条例》
https://flk.npc.gov.cn/detail?id=ff80818194a5cf2901954b2c646b587f
原文节选
第五十二条（节选）　违反本条例规定的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_0b9a2e7e1cb4_52 : Rule :=
  ⟨"违反本条例规定的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_0b9a2e7e1cb4_52 (e : Evidence) :
    review check_0b9a2e7e1cb4_52 e = branch check_0b9a2e7e1cb4_52 ↔ matched check_0b9a2e7e1cb4_52 e :=
  branch_iff check_0b9a2e7e1cb4_52 e
example : tests check_0b9a2e7e1cb4_52 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市野生动物保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818a22132f018ab585f1a85581
原文节选
第三十四条（节选）　对违反本条例的行为，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_60f84f94d5f0_34 : Rule :=
  ⟨"对违反本条例的行为，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_60f84f94d5f0_34 (e : Evidence) :
    review check_60f84f94d5f0_34 e = branch check_60f84f94d5f0_34 ↔ matched check_60f84f94d5f0_34 e :=
  branch_iff check_60f84f94d5f0_34 e
example : tests check_60f84f94d5f0_34 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市铁路安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817a333243017a37b34e3f0583
原文节选
第三十八条（节选）　违反本条例规定，法律、行政法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_3e5067337c17_38 : Rule :=
  ⟨"违反本条例规定，", "法律、行政法规已有处理规定", "的，从其规定", .law, [.administrative], true⟩
theorem rule_3e5067337c17_38 (e : Evidence) :
    review check_3e5067337c17_38 e = branch check_3e5067337c17_38 ↔ matched check_3e5067337c17_38 e :=
  branch_iff check_3e5067337c17_38 e
example : tests check_3e5067337c17_38 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .notTriggered, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

/- 《上海市饮用水水源保护条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b2e8d017f4f5167092407
原文节选
第十三条（节选）　在饮用水水源一级保护区内，建设与供水设施和保护水源相关的建设项目，以及在饮用水水源二级保护区内，建设不排放污染物的建设项目的，其环境影响评价文件由市生态环境部门负责审批，国家另有规定的，从其规定。
另有规定援引核对
-/
def check_7cffcf441d6c_13 : Rule :=
  ⟨"在饮用水水源一级保护区内，建设与供水设施和保护水源相关的建设项目，以及在饮用水水源二级保护区内，建设不排放污染物的建设项目的，其环境影响评价文件由市生态环境部门负责审批，", "国家另有规定", "的，从其规定", .state, [], true⟩
theorem rule_7cffcf441d6c_13 (e : Evidence) :
    review check_7cffcf441d6c_13 e = branch check_7cffcf441d6c_13 ↔ matched check_7cffcf441d6c_13 e :=
  branch_iff check_7cffcf441d6c_13 e
example : tests check_7cffcf441d6c_13 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .refer, .notTriggered] := by rfl

/- 《上海市黄浦江苏州河滨水公共空间条例》
https://flk.npc.gov.cn/detail?id=ff8081817f420ac8017f4f6f8c5703a5
原文节选
第五十五条（节选）　违反本条例规定，法律、法规已有处理规定的，从其规定。
另有规定援引核对
-/
def check_4eb9d9312d05_55 : Rule :=
  ⟨"违反本条例规定，", "法律、法规已有处理规定", "的，从其规定", .law, [.regulation], true⟩
theorem rule_4eb9d9312d05_55 (e : Evidence) :
    review check_4eb9d9312d05_55 e = branch check_4eb9d9312d05_55 ↔ matched check_4eb9d9312d05_55 e :=
  branch_iff check_4eb9d9312d05_55 e
example : tests check_4eb9d9312d05_55 =
    [.refer, .outside, .pending, .notTriggered, .notTriggered, .pending, .pending,
     .notTriggered, .refer, .refer, .notTriggered, .notTriggered, .notTriggered, .notTriggered, .notTriggered] := by rfl

end LocalLaw.Supplement
