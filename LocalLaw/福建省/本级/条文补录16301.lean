import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第四十条（节选）　实验区按照国家有关规定，在优惠期限内实行以下税收优惠政策：（一）在制定产业准入及优惠目录的基础上，对实验区内符合国家规定的鼓励类产业企业减按15%税率征收企业所得税；（二）注册在实验区的保险企业向注册在实验区的企业提供国际航运保险业务取得的收入，免征营业税；
按引导语核对前两项的归属
-/
def check_f566009be44a_40 : Rule :=
  ⟨"实验区按照国家有关规定，在优惠期限内实行以下税收优惠政策", .member, "在制定产业准入及优惠目录的基础上，对实验区内符合国家规定的鼓励类产业企业减按15%税率征收企业所得税", "注册在实验区的保险企业向注册在实验区的企业提供国际航运保险业务取得的收入，免征营业税"⟩
theorem rule_f566009be44a_40 (e : Evidence) (i : Position) :
    review check_f566009be44a_40 e i = .listed ↔
    e.applies check_f566009be44a_40 i (words check_f566009be44a_40 i) = .yes ∧
    e.fact check_f566009be44a_40 i (words check_f566009be44a_40 i) = .yes :=
  positive_iff check_f566009be44a_40 e i
example : tests check_f566009be44a_40 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《平潭综合实验区条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd92083e96
原文节选
第六十二条（节选）　除法律、行政法规另有规定外，国家工作人员在实验区为推进改革创新出现失误，符合以下情形的，可以免予追究有关人员的责任：（一）改革创新方案的制定和实施程序未违反有关规定的；（二）个人和所在单位没有牟取非法利益的；
按引导语核对前两项的归属
-/
def check_f566009be44a_62 : Rule :=
  ⟨"除法律、行政法规另有规定外，国家工作人员在实验区为推进改革创新出现失误，符合以下情形的，可以免予追究有关人员的责任", .member, "改革创新方案的制定和实施程序未违反有关规定的", "个人和所在单位没有牟取非法利益的"⟩
theorem rule_f566009be44a_62 (e : Evidence) (i : Position) :
    review check_f566009be44a_62 e i = .listed ↔
    e.applies check_f566009be44a_62 i (words check_f566009be44a_62 i) = .yes ∧
    e.fact check_f566009be44a_62 i (words check_f566009be44a_62 i) = .yes :=
  positive_iff check_f566009be44a_62 e i
example : tests check_f566009be44a_62 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第二十五条（节选）　基层医疗机构应当在市、县（市、区）卫生健康主管部门的指导和监督下，为本市常住六十五周岁以上居家老年人提供下列服务：（一）建立老年人健康档案，提供定期免费体检、健康咨询等服务；（二）开展家庭医生签约服务，提供常见病、慢性病和多发病的防治、医疗、护理、康复等服务；
按引导语核对前两项的归属
-/
def check_d74f3835b931_25 : Rule :=
  ⟨"基层医疗机构应当在市、县（市、区）卫生健康主管部门的指导和监督下，为本市常住六十五周岁以上居家老年人提供下列服务", .member, "建立老年人健康档案，提供定期免费体检、健康咨询等服务", "开展家庭医生签约服务，提供常见病、慢性病和多发病的防治、医疗、护理、康复等服务"⟩
theorem rule_d74f3835b931_25 (e : Evidence) (i : Position) :
    review check_d74f3835b931_25 e i = .listed ↔
    e.applies check_d74f3835b931_25 i (words check_d74f3835b931_25 i) = .yes ∧
    e.fact check_d74f3835b931_25 i (words check_d74f3835b931_25 i) = .yes :=
  positive_iff check_d74f3835b931_25 e i
example : tests check_d74f3835b931_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福州市居家养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081817d2837d2017d3704be534406
原文节选
第四十四条（节选）　本条例中下列用语的含义：（一）居家养老服务机构，是指经合法登记备案的为居家老年人提供养老服务的各类组织。（二）居家养老服务设施，是指为居家老年人提供生活照料、康复护理、休闲娱乐等养老服务场所及其附属设施，包括乡镇（街道）居家养老服务中心，社区（村）居家养老服务站、农村幸福院等。
按引导语核对前两项的归属
-/
def check_d74f3835b931_44 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "居家养老服务机构，是指经合法登记备案的为居家老年人提供养老服务的各类组织", "居家养老服务设施，是指为居家老年人提供生活照料、康复护理、休闲娱乐等养老服务场所及其附属设施，包括乡镇（街道）居家养老服务中心，社区（村）居家养老服务站、农村幸福院等"⟩
theorem rule_d74f3835b931_44 (e : Evidence) (i : Position) :
    review check_d74f3835b931_44 e i = .listed ↔
    e.applies check_d74f3835b931_44 i (words check_d74f3835b931_44 i) = .yes ∧
    e.fact check_d74f3835b931_44 i (words check_d74f3835b931_44 i) = .yes :=
  positive_iff check_d74f3835b931_44 e i
example : tests check_d74f3835b931_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612878aa143642
原文节选
第八条（节选）　专业技术人员所在单位应履行下列职责：（一）贯彻继续教育的法律、法规和政策，制定本单位继续教育计划和管理方法，并组织实施。接受上级主管部门或人事行政部门的检查、指导和监督；（二）保证专业技术人员参加继续教育的时间和国家规定的工资福利待遇，提供必要的学习经费和其他条件；
按引导语核对前两项义务
-/
def check_60835743f05b_8 : Rule :=
  ⟨"专业技术人员所在单位应履行下列职责", .must, "贯彻继续教育的法律、法规和政策，制定本单位继续教育计划和管理方法，并组织实施。接受上级主管部门或人事行政部门的检查、指导和监督", "保证专业技术人员参加继续教育的时间和国家规定的工资福利待遇，提供必要的学习经费和其他条件"⟩
theorem rule_60835743f05b_8 (e : Evidence) (i : Position) :
    review check_60835743f05b_8 e i = .fulfilled ↔
    e.applies check_60835743f05b_8 i (words check_60835743f05b_8 i) = .yes ∧
    e.fact check_60835743f05b_8 i (words check_60835743f05b_8 i) = .yes :=
  positive_iff check_60835743f05b_8 e i
example : tests check_60835743f05b_8 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《福建省义务教育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f57f7f35b5
原文节选
第六十一条（节选）　地方各级人民政府及其有关部门违反本条例规定，有下列情形之一的，由上级人民政府或者上级人民政府有关部门给予通报批评，责令限期改正；情节严重或者拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分：（一）未依法保障义务教育需要的建设用地，或者擅自改变学校土地使用性质的；（二）未依法履行义务教育经费保障职责的；
按引导语核对前两项的归属
-/
def check_6d460a97e7f6_61 : Rule :=
  ⟨"地方各级人民政府及其有关部门违反本条例规定，有下列情形之一的，由上级人民政府或者上级人民政府有关部门给予通报批评，责令限期改正；情节严重或者拒不改正的，对直接负责的主管人员和其他直接责任人员依法给予处分", .member, "未依法保障义务教育需要的建设用地，或者擅自改变学校土地使用性质的", "未依法履行义务教育经费保障职责的"⟩
theorem rule_6d460a97e7f6_61 (e : Evidence) (i : Position) :
    review check_6d460a97e7f6_61 e i = .listed ↔
    e.applies check_6d460a97e7f6_61 i (words check_6d460a97e7f6_61 i) = .yes ∧
    e.fact check_6d460a97e7f6_61 i (words check_6d460a97e7f6_61 i) = .yes :=
  positive_iff check_6d460a97e7f6_61 e i
example : tests check_6d460a97e7f6_61 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第十四条（节选）　人事争议仲裁委员会按照下列规定受理人事争议案件，法律、法规另有规定的，从其规定：（一）省人事争议仲裁委员会受理省属在榕事业单位以及中央属在榕事业单位的人事争议案件；（二）设区的市人事争议仲裁委员会受理市属事业单位，以及在设区的市（福州市除外）行政区域内的中央属事业单位、省属事业单位的人事争议案件；
按引导语核对前两项的归属
-/
def check_5182caef76ce_14 : Rule :=
  ⟨"人事争议仲裁委员会按照下列规定受理人事争议案件，法律、法规另有规定的，从其规定", .member, "省人事争议仲裁委员会受理省属在榕事业单位以及中央属在榕事业单位的人事争议案件", "设区的市人事争议仲裁委员会受理市属事业单位，以及在设区的市（福州市除外）行政区域内的中央属事业单位、省属事业单位的人事争议案件"⟩
theorem rule_5182caef76ce_14 (e : Evidence) (i : Position) :
    review check_5182caef76ce_14 e i = .listed ↔
    e.applies check_5182caef76ce_14 i (words check_5182caef76ce_14 i) = .yes ∧
    e.fact check_5182caef76ce_14 i (words check_5182caef76ce_14 i) = .yes :=
  positive_iff check_5182caef76ce_14 e i
example : tests check_5182caef76ce_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省事业单位人事争议处理规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9fa457730aa4
原文节选
第二十八条（节选）　当事人及有关人员在人事争议处理过程中有下列行为之一的，由人事争议仲裁委员会给予批评教育，责令改正；情节严重的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定给予处罚；构成犯罪的，依法追究刑事责任：（一）干扰仲裁委员会调解、仲裁人事争议，阻碍仲裁工作人员执行职务的；（二）提供虚假证据的；
按引导语核对前两项的归属
-/
def check_5182caef76ce_28 : Rule :=
  ⟨"当事人及有关人员在人事争议处理过程中有下列行为之一的，由人事争议仲裁委员会给予批评教育，责令改正；情节严重的，由公安机关依照《中华人民共和国治安管理处罚法》的有关规定给予处罚；构成犯罪的，依法追究刑事责任", .member, "干扰仲裁委员会调解、仲裁人事争议，阻碍仲裁工作人员执行职务的", "提供虚假证据的"⟩
theorem rule_5182caef76ce_28 (e : Evidence) (i : Position) :
    review check_5182caef76ce_28 e i = .listed ↔
    e.applies check_5182caef76ce_28 i (words check_5182caef76ce_28 i) = .yes ∧
    e.fact check_5182caef76ce_28 i (words check_5182caef76ce_28 i) = .yes :=
  positive_iff check_5182caef76ce_28 e i
example : tests check_5182caef76ce_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省企业集体协商和集体合同条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280625b847d2
原文节选
第三十条（节选）　违反本条例规定，有下列情形之一的，由劳动行政主管部门以书面形式责令限期改正；拒不改正的，劳动行政主管部门应当予以通报批评：（一）拒绝或者故意拖延集体协商的；（二）不提供或者不按时、不如实提供集体协商所需资料的；
按引导语核对前两项的归属
-/
def check_4f4d54f4ee91_30 : Rule :=
  ⟨"违反本条例规定，有下列情形之一的，由劳动行政主管部门以书面形式责令限期改正；拒不改正的，劳动行政主管部门应当予以通报批评", .member, "拒绝或者故意拖延集体协商的", "不提供或者不按时、不如实提供集体协商所需资料的"⟩
theorem rule_4f4d54f4ee91_30 (e : Evidence) (i : Position) :
    review check_4f4d54f4ee91_30 e i = .listed ↔
    e.applies check_4f4d54f4ee91_30 i (words check_4f4d54f4ee91_30 i) = .yes ∧
    e.fact check_4f4d54f4ee91_30 i (words check_4f4d54f4ee91_30 i) = .yes :=
  positive_iff check_4f4d54f4ee91_30 e i
example : tests check_4f4d54f4ee91_30 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省促进公平竞争条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760192b6dcb09424fe
原文节选
第二十一条（节选）　经营者应当诚信经营，不得采取下列方式，对其商品的性能、功能、质量、销售状况、用户评价、曾获荣誉等作虚假或者引人误解的商业宣传，欺骗、误导消费者：（一）虚构交易额、成交量、预约量等与经营有关的信息；（二）采用谎称现货、虚构预订、虚假抢购，或者伪造口碑、恶意设置话题、制造虚假舆论热点等方式进行营销；
按引导语核对前两项的归属
-/
def check_189e56389d61_21 : Rule :=
  ⟨"经营者应当诚信经营，不得采取下列方式，对其商品的性能、功能、质量、销售状况、用户评价、曾获荣誉等作虚假或者引人误解的商业宣传，欺骗、误导消费者", .member, "虚构交易额、成交量、预约量等与经营有关的信息", "采用谎称现货、虚构预订、虚假抢购，或者伪造口碑、恶意设置话题、制造虚假舆论热点等方式进行营销"⟩
theorem rule_189e56389d61_21 (e : Evidence) (i : Position) :
    review check_189e56389d61_21 e i = .listed ↔
    e.applies check_189e56389d61_21 i (words check_189e56389d61_21 i) = .yes ∧
    e.fact check_189e56389d61_21 i (words check_189e56389d61_21 i) = .yes :=
  positive_iff check_189e56389d61_21 e i
example : tests check_189e56389d61_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省农民专业合作社条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f544a33571
原文节选
第三十五条（节选）　农民专业合作社理事长、理事及其他管理人员有下列行为之一的，由有关部门依法查处，没收违法所得，造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任：(一)侵占、挪用或者私分本社资产的；(二)违反章程规定或者未经成员大会同意，将本社资金借贷给他人或者以本社资产为他人提供担保的；
按引导语核对前两项的归属
-/
def check_a8884e08eb54_35 : Rule :=
  ⟨"农民专业合作社理事长、理事及其他管理人员有下列行为之一的，由有关部门依法查处，没收违法所得，造成损失的，依法承担赔偿责任；构成犯罪的，依法追究刑事责任", .member, "侵占、挪用或者私分本社资产的", "违反章程规定或者未经成员大会同意，将本社资金借贷给他人或者以本社资产为他人提供担保的"⟩
theorem rule_a8884e08eb54_35 (e : Evidence) (i : Position) :
    review check_a8884e08eb54_35 e i = .listed ↔
    e.applies check_a8884e08eb54_35 i (words check_a8884e08eb54_35 i) = .yes ∧
    e.fact check_a8884e08eb54_35 i (words check_a8884e08eb54_35 i) = .yes :=
  positive_iff check_a8884e08eb54_35 e i
example : tests check_a8884e08eb54_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省农民负担监督管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fe971d3fc4
原文节选
第二十一条（节选）　农民负担监督管理部门查处违反本条例规定的行为时，可以采取下列措施：（一）询问违反本条例规定的行为人和责任人；（二）调查违反本条例规定的有关活动；
按引导语核对前两项的归属
-/
def check_0e82387f850e_21 : Rule :=
  ⟨"农民负担监督管理部门查处违反本条例规定的行为时，可以采取下列措施", .member, "询问违反本条例规定的行为人和责任人", "调查违反本条例规定的有关活动"⟩
theorem rule_0e82387f850e_21 (e : Evidence) (i : Position) :
    review check_0e82387f850e_21 e i = .listed ↔
    e.applies check_0e82387f850e_21 i (words check_0e82387f850e_21 i) = .yes ∧
    e.fact check_0e82387f850e_21 i (words check_0e82387f850e_21 i) = .yes :=
  positive_iff check_0e82387f850e_21 e i
example : tests check_0e82387f850e_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省初级卫生保健条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff3e3a407b
原文节选
第三条（节选）　初级卫生保健的基本内容包括:（一）健全城乡三级医疗预防保健网络，提供适宜的医疗预防保健服务；（二）建立城镇医疗保险制度与农村合作医疗等多种形式的城乡社会医疗保障制度；
按引导语核对前两项的归属
-/
def check_476a402fd75c_3 : Rule :=
  ⟨"初级卫生保健的基本内容包括", .member, "健全城乡三级医疗预防保健网络，提供适宜的医疗预防保健服务", "建立城镇医疗保险制度与农村合作医疗等多种形式的城乡社会医疗保障制度"⟩
theorem rule_476a402fd75c_3 (e : Evidence) (i : Position) :
    review check_476a402fd75c_3 e i = .listed ↔
    e.applies check_476a402fd75c_3 i (words check_476a402fd75c_3 i) = .yes ∧
    e.fact check_476a402fd75c_3 i (words check_476a402fd75c_3 i) = .yes :=
  positive_iff check_476a402fd75c_3 e i
example : tests check_476a402fd75c_3 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省历史文化名城名镇名村和传统村落保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827ae4d6a72
原文节选
第三十九条（节选）　历史文化名城、街区、名镇、名村和传统村落应当建立保护工作档案，包括：（一）保护工作日志、大事记；（二）保护规划及其实施档案；
按引导语核对前两项的归属
-/
def check_87beb5c038b7_39 : Rule :=
  ⟨"历史文化名城、街区、名镇、名村和传统村落应当建立保护工作档案，包括", .member, "保护工作日志、大事记", "保护规划及其实施档案"⟩
theorem rule_87beb5c038b7_39 (e : Evidence) (i : Position) :
    review check_87beb5c038b7_39 e i = .listed ↔
    e.applies check_87beb5c038b7_39 i (words check_87beb5c038b7_39 i) = .yes ∧
    e.fact check_87beb5c038b7_39 i (words check_87beb5c038b7_39 i) = .yes :=
  positive_iff check_87beb5c038b7_39 e i
example : tests check_87beb5c038b7_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省土地权属争议处理办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ee507f2e1a
原文节选
第十条（节选）　但由于下列原因发生变更的，按变更后的现状确定集体土地所有权：（一）由于村、队、社、场合并或分割等管理体制的变化引起土地所有权变更的；（二）由于土地开发、国家征地、集体兴办企事业或者自然灾害等原因进行过土地调整的；
按引导语核对前两项的归属
-/
def check_e799d3fb3980_10 : Rule :=
  ⟨"但由于下列原因发生变更的，按变更后的现状确定集体土地所有权", .member, "由于村、队、社、场合并或分割等管理体制的变化引起土地所有权变更的", "由于土地开发、国家征地、集体兴办企事业或者自然灾害等原因进行过土地调整的"⟩
theorem rule_e799d3fb3980_10 (e : Evidence) (i : Position) :
    review check_e799d3fb3980_10 e i = .listed ↔
    e.applies check_e799d3fb3980_10 i (words check_e799d3fb3980_10 i) = .yes ∧
    e.fact check_e799d3fb3980_10 i (words check_e799d3fb3980_10 i) = .yes :=
  positive_iff check_e799d3fb3980_10 e i
example : tests check_e799d3fb3980_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省土地监察条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750bc6018f0a267a966edb
原文节选
第二十一条（节选）　经查证认定有下列土地违法行为之一的，土地管理部门应当及时发出《责令停止土地违法行为通知书》，予以制止：（一）非法占用土地，无权或越权非法批准占用土地的；（二）擅自改变原批准土地用途或未按土地使用权出让合同规定开发、利用土地的；
按引导语核对前两项的归属
-/
def check_358088361cfc_21 : Rule :=
  ⟨"经查证认定有下列土地违法行为之一的，土地管理部门应当及时发出《责令停止土地违法行为通知书》，予以制止", .member, "非法占用土地，无权或越权非法批准占用土地的", "擅自改变原批准土地用途或未按土地使用权出让合同规定开发、利用土地的"⟩
theorem rule_358088361cfc_21 (e : Evidence) (i : Position) :
    review check_358088361cfc_21 e i = .listed ↔
    e.applies check_358088361cfc_21 i (words check_358088361cfc_21 i) = .yes ∧
    e.fact check_358088361cfc_21 i (words check_358088361cfc_21 i) = .yes :=
  positive_iff check_358088361cfc_21 e i
example : tests check_358088361cfc_21 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省城乡供水条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd0ec2a14c5d
原文节选
第四十一条（节选）　禁止任何单位和个人实施以下行为：（一）擅自将自建供水设施管网系统与城乡公共供水管网系统连接；（二）在城乡供水设施上直接装泵抽水或者安装影响正常供水的其他设施；
按引导语核对前两项禁止事项
-/
def check_0188c5294eeb_41 : Rule :=
  ⟨"禁止任何单位和个人实施以下行为", .ban, "擅自将自建供水设施管网系统与城乡公共供水管网系统连接", "在城乡供水设施上直接装泵抽水或者安装影响正常供水的其他设施"⟩
theorem rule_0188c5294eeb_41 (e : Evidence) (i : Position) :
    review check_0188c5294eeb_41 e i = .prohibited ↔
    e.applies check_0188c5294eeb_41 i (words check_0188c5294eeb_41 i) = .yes ∧
    e.fact check_0188c5294eeb_41 i (words check_0188c5294eeb_41 i) = .yes :=
  positive_iff check_0188c5294eeb_41 e i
example : tests check_0188c5294eeb_41 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《福建省城市市容和环境卫生管理办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a046c39b0b7887
原文节选
第三十一条（节选）　单位或个人有下列行为之一的，由市容环境卫生行政主管部门或其委托的单位责令其改正、采取补救措施，并可按下列规定处以罚款；拒不改正的，加倍罚款：（一）在市区随地吐痰的，处以五元罚款；（二）乱倒粪便、随地便溺的，处以十元至五十元罚款；
按引导语核对前两项的归属
-/
def check_a67a2579b4a4_31 : Rule :=
  ⟨"单位或个人有下列行为之一的，由市容环境卫生行政主管部门或其委托的单位责令其改正、采取补救措施，并可按下列规定处以罚款；拒不改正的，加倍罚款", .member, "在市区随地吐痰的，处以五元罚款", "乱倒粪便、随地便溺的，处以十元至五十元罚款"⟩
theorem rule_a67a2579b4a4_31 (e : Evidence) (i : Position) :
    review check_a67a2579b4a4_31 e i = .listed ↔
    e.applies check_a67a2579b4a4_31 i (words check_a67a2579b4a4_31 i) = .yes ∧
    e.fact check_a67a2579b4a4_31 i (words check_a67a2579b4a4_31 i) = .yes :=
  positive_iff check_a67a2579b4a4_31 e i
example : tests check_a67a2579b4a4_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第十一条（节选）　基本农田保护区的划定程序为：（一）县级人民政府土地行政主管部门和农业行政主管部门根据上级下达的基本农田面积指标，会同其他有关部门编制本行政区域内的基本农田保护区规划方案，经县级人民政府审定，报设区的市人民政府批准后组织实施；（二）乡（镇）人民政府根据县级人民政府下达的基本农田保护面积指标，按行政村划定保护面积，并绘制基本农田平面图和乡（镇）基本农田保护区分布图；
按引导语核对前两项的归属
-/
def check_bd5961d96c6d_11 : Rule :=
  ⟨"基本农田保护区的划定程序为", .member, "县级人民政府土地行政主管部门和农业行政主管部门根据上级下达的基本农田面积指标，会同其他有关部门编制本行政区域内的基本农田保护区规划方案，经县级人民政府审定，报设区的市人民政府批准后组织实施", "乡（镇）人民政府根据县级人民政府下达的基本农田保护面积指标，按行政村划定保护面积，并绘制基本农田平面图和乡（镇）基本农田保护区分布图"⟩
theorem rule_bd5961d96c6d_11 (e : Evidence) (i : Position) :
    review check_bd5961d96c6d_11 e i = .listed ↔
    e.applies check_bd5961d96c6d_11 i (words check_bd5961d96c6d_11 i) = .yes ∧
    e.fact check_bd5961d96c6d_11 i (words check_bd5961d96c6d_11 i) = .yes :=
  positive_iff check_bd5961d96c6d_11 e i
example : tests check_bd5961d96c6d_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016a9f7d017f0a7b
原文节选
第二十七条（节选）　违反本条例规定，改变基本农田地形地貌，破坏种植条件，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，由县级以上地方人民政府土地行政主管部门区别下列不同情形给予处罚:（一）被破坏的基本农田可以恢复原种植条件的，责令限期恢复，并处以占用基本农田的耕地开垦费的一倍罚款；（二）被破坏的基本农田无法恢复原种植条件的，处以占用基本农田的耕地开垦费的二倍罚款。
按引导语核对前两项的归属
-/
def check_bd5961d96c6d_27 : Rule :=
  ⟨"违反本条例规定，改变基本农田地形地貌，破坏种植条件，构成犯罪的，依法追究刑事责任；尚不构成犯罪的，由县级以上地方人民政府土地行政主管部门区别下列不同情形给予处罚", .member, "被破坏的基本农田可以恢复原种植条件的，责令限期恢复，并处以占用基本农田的耕地开垦费的一倍罚款", "被破坏的基本农田无法恢复原种植条件的，处以占用基本农田的耕地开垦费的二倍罚款"⟩
theorem rule_bd5961d96c6d_27 (e : Evidence) (i : Position) :
    review check_bd5961d96c6d_27 e i = .listed ↔
    e.applies check_bd5961d96c6d_27 i (words check_bd5961d96c6d_27 i) = .yes ∧
    e.fact check_bd5961d96c6d_27 i (words check_bd5961d96c6d_27 i) = .yes :=
  positive_iff check_bd5961d96c6d_27 e i
example : tests check_bd5961d96c6d_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省奖励和保护见义勇为人员条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f87152390c
原文节选
第二十八条（节选）　见义勇为经费来源：(一)县级以上地方人民政府每年安排的见义勇为专项经费；(二)社会团体、单位和个人的捐赠；
按引导语核对前两项的归属
-/
def check_0f8ef197873c_28 : Rule :=
  ⟨"见义勇为经费来源", .member, "县级以上地方人民政府每年安排的见义勇为专项经费", "社会团体、单位和个人的捐赠"⟩
theorem rule_0f8ef197873c_28 (e : Evidence) (i : Position) :
    review check_0f8ef197873c_28 e i = .listed ↔
    e.applies check_0f8ef197873c_28 i (words check_0f8ef197873c_28 i) = .yes ∧
    e.fact check_0f8ef197873c_28 i (words check_0f8ef197873c_28 i) = .yes :=
  positive_iff check_0f8ef197873c_28 e i
example : tests check_0f8ef197873c_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第九条（节选）　县级以上地方人民政府教育、人力资源和社会保障等学校主管部门履行下列学校安全工作职责：（一）建立健全学校安全管理制度，制定学校安全管理工作考核目标；（二）指导、监督学校建立并落实消防安全、房屋使用安全、校园交通安全、实习实训安全、实验安全、食品安全等安全管理工作制度和措施；
按引导语核对前两项义务
-/
def check_b5496b09eb24_9 : Rule :=
  ⟨"县级以上地方人民政府教育、人力资源和社会保障等学校主管部门履行下列学校安全工作职责", .must, "建立健全学校安全管理制度，制定学校安全管理工作考核目标", "指导、监督学校建立并落实消防安全、房屋使用安全、校园交通安全、实习实训安全、实验安全、食品安全等安全管理工作制度和措施"⟩
theorem rule_b5496b09eb24_9 (e : Evidence) (i : Position) :
    review check_b5496b09eb24_9 e i = .fulfilled ↔
    e.applies check_b5496b09eb24_9 i (words check_b5496b09eb24_9 i) = .yes ∧
    e.fact check_b5496b09eb24_9 i (words check_b5496b09eb24_9 i) = .yes :=
  positive_iff check_b5496b09eb24_9 e i
example : tests check_b5496b09eb24_9 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《福建省学校安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019db44ca8c932b6
原文节选
第十一条（节选）　县级以上地方人民政府有关行政部门按照职责分工，履行下列学校安全工作职责：（一）市场监督管理部门指导学校做好食品安全管理，依法负责对学校集中用餐食品安全、学校周边食品安全以及学校周边店铺出售的文具、玩具、运动器械等产品质量实施监督管理，加强对校服等学生用品产品质量的监督抽查，查处涉及学校食品安全、产品质量的违法行为；（二）生态环境部门指导学校做好校园环境保护工作，加强对学校周边排放污染物的企业事业单位和其他生产经营者的监督管理，依法查处生态环境违法行为，防止环境污染；
按引导语核对前两项义务
-/
def check_b5496b09eb24_11 : Rule :=
  ⟨"县级以上地方人民政府有关行政部门按照职责分工，履行下列学校安全工作职责", .must, "市场监督管理部门指导学校做好食品安全管理，依法负责对学校集中用餐食品安全、学校周边食品安全以及学校周边店铺出售的文具、玩具、运动器械等产品质量实施监督管理，加强对校服等学生用品产品质量的监督抽查，查处涉及学校食品安全、产品质量的违法行为", "生态环境部门指导学校做好校园环境保护工作，加强对学校周边排放污染物的企业事业单位和其他生产经营者的监督管理，依法查处生态环境违法行为，防止环境污染"⟩
theorem rule_b5496b09eb24_11 (e : Evidence) (i : Position) :
    review check_b5496b09eb24_11 e i = .fulfilled ↔
    e.applies check_b5496b09eb24_11 i (words check_b5496b09eb24_11 i) = .yes ∧
    e.fact check_b5496b09eb24_11 i (words check_b5496b09eb24_11 i) = .yes :=
  positive_iff check_b5496b09eb24_11 e i
example : tests check_b5496b09eb24_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《福建省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081819014ec3f0190258783963d9c
原文节选
第十八条（节选）　生产经营单位应当对下列人员在上岗前及时进行安全生产教育和培训，未经安全生产教育和培训合格的，不得上岗作业：（一）新进从业人员；（二）离岗六个月以上或者换岗的从业人员；
按引导语核对前两项的归属
-/
def check_9fd29a9da5cc_18 : Rule :=
  ⟨"生产经营单位应当对下列人员在上岗前及时进行安全生产教育和培训，未经安全生产教育和培训合格的，不得上岗作业", .member, "新进从业人员", "离岗六个月以上或者换岗的从业人员"⟩
theorem rule_9fd29a9da5cc_18 (e : Evidence) (i : Position) :
    review check_9fd29a9da5cc_18 e i = .listed ↔
    e.applies check_9fd29a9da5cc_18 i (words check_9fd29a9da5cc_18 i) = .yes ∧
    e.fact check_9fd29a9da5cc_18 i (words check_9fd29a9da5cc_18 i) = .yes :=
  positive_iff check_9fd29a9da5cc_18 e i
example : tests check_9fd29a9da5cc_18 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f7d31d3860
原文节选
第五条（节选）　台湾同胞投资者以公司、企业、其他经济组织名义来闽投资的，须向有关审批、登记机关出具下列证件之一：（一）有效的注册登记证明；（二）境外第三地相关部门出具的属台湾同胞投资的证明；
按引导语核对前两项的归属
-/
def check_c72ec35c080a_5 : Rule :=
  ⟨"台湾同胞投资者以公司、企业、其他经济组织名义来闽投资的，须向有关审批、登记机关出具下列证件之一", .member, "有效的注册登记证明", "境外第三地相关部门出具的属台湾同胞投资的证明"⟩
theorem rule_c72ec35c080a_5 (e : Evidence) (i : Position) :
    review check_c72ec35c080a_5 e i = .listed ↔
    e.applies check_c72ec35c080a_5 i (words check_c72ec35c080a_5 i) = .yes ∧
    e.fact check_c72ec35c080a_5 i (words check_c72ec35c080a_5 i) = .yes :=
  positive_iff check_c72ec35c080a_5 e i
example : tests check_c72ec35c080a_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f093133052
原文节选
第八条（节选）　下列情形以普通话为基本用语，国家法律规定可以使用方言或者少数民族语言的除外：（一）国家机关工作人员在办公、会议、面对社会公开讲话等公务活动时的用语；（二）学校及其他教育机构的教育教学用语；
按引导语核对前两项的归属
-/
def check_7c0a4edf3beb_8 : Rule :=
  ⟨"下列情形以普通话为基本用语，国家法律规定可以使用方言或者少数民族语言的除外", .member, "国家机关工作人员在办公、会议、面对社会公开讲话等公务活动时的用语", "学校及其他教育机构的教育教学用语"⟩
theorem rule_7c0a4edf3beb_8 (e : Evidence) (i : Position) :
    review check_7c0a4edf3beb_8 e i = .listed ↔
    e.applies check_7c0a4edf3beb_8 i (words check_7c0a4edf3beb_8 i) = .yes ∧
    e.fact check_7c0a4edf3beb_8 i (words check_7c0a4edf3beb_8 i) = .yes :=
  positive_iff check_7c0a4edf3beb_8 e i
example : tests check_7c0a4edf3beb_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第十条（节选）　医疗保健机构按当地人民政府卫生行政部门划定的服务区域为育龄妇女、孕产妇及胎婴儿提供下列保健服务：（一）孕产期卫生保健、孕育健康后代的咨询指导和医学教育；（二）建立孕产妇保健卡（册），定期进行产前检查和高危因素筛查；
按引导语核对前两项的归属
-/
def check_66e0ce365311_10 : Rule :=
  ⟨"医疗保健机构按当地人民政府卫生行政部门划定的服务区域为育龄妇女、孕产妇及胎婴儿提供下列保健服务", .member, "孕产期卫生保健、孕育健康后代的咨询指导和医学教育", "建立孕产妇保健卡（册），定期进行产前检查和高危因素筛查"⟩
theorem rule_66e0ce365311_10 (e : Evidence) (i : Position) :
    review check_66e0ce365311_10 e i = .listed ↔
    e.applies check_66e0ce365311_10 i (words check_66e0ce365311_10 i) = .yes ∧
    e.fact check_66e0ce365311_10 i (words check_66e0ce365311_10 i) = .yes :=
  positive_iff check_66e0ce365311_10 e i
example : tests check_66e0ce365311_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国母婴保健法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128507e5d103e
原文节选
第十六条（节选）　医疗保健机构应当提供以下婴幼儿保健服务：（一）科学育儿、母乳喂养、合理营养和防范意外事故的指导；（二）建立婴幼儿保健卡（册），访视新生儿；
按引导语核对前两项义务
-/
def check_66e0ce365311_16 : Rule :=
  ⟨"医疗保健机构应当提供以下婴幼儿保健服务", .must, "科学育儿、母乳喂养、合理营养和防范意外事故的指导", "建立婴幼儿保健卡（册），访视新生儿"⟩
theorem rule_66e0ce365311_16 (e : Evidence) (i : Position) :
    review check_66e0ce365311_16 e i = .fulfilled ↔
    e.applies check_66e0ce365311_16 i (words check_66e0ce365311_16 i) = .yes ∧
    e.fact check_66e0ce365311_16 i (words check_66e0ce365311_16 i) = .yes :=
  positive_iff check_66e0ce365311_16 e i
example : tests check_66e0ce365311_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第二十六条（节选）　经营者向消费者提供商品或者服务所使用的格式条款，不得有下列免除经营者责任、加重消费者责任或者排除消费者主要权利的规定：（一）免除或者部分免除经营者造成消费者死亡或者人身损害而应当承担的法律责任；（二）免除或者部分免除因经营者故意或者重大过失造成消费者财产损失而应当承担的赔偿责任；
按引导语核对前两项的归属
-/
def check_daa5c4dc28a9_26 : Rule :=
  ⟨"经营者向消费者提供商品或者服务所使用的格式条款，不得有下列免除经营者责任、加重消费者责任或者排除消费者主要权利的规定", .member, "免除或者部分免除经营者造成消费者死亡或者人身损害而应当承担的法律责任", "免除或者部分免除因经营者故意或者重大过失造成消费者财产损失而应当承担的赔偿责任"⟩
theorem rule_daa5c4dc28a9_26 (e : Evidence) (i : Position) :
    review check_daa5c4dc28a9_26 e i = .listed ↔
    e.applies check_daa5c4dc28a9_26 i (words check_daa5c4dc28a9_26 i) = .yes ∧
    e.fact check_daa5c4dc28a9_26 i (words check_daa5c4dc28a9_26 i) = .yes :=
  positive_iff check_daa5c4dc28a9_26 e i
example : tests check_daa5c4dc28a9_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第二十七条（节选）　下列合同的格式条款有第二十七条第一款所列情形之一的，县级以上市场监督管理部门和其他有关行政主管部门负有监督处理的职责：（一）房屋买卖、中介合同；（二）物业服务合同；
按引导语核对前两项的归属
-/
def check_daa5c4dc28a9_27 : Rule :=
  ⟨"下列合同的格式条款有第二十七条第一款所列情形之一的，县级以上市场监督管理部门和其他有关行政主管部门负有监督处理的职责", .member, "房屋买卖、中介合同", "物业服务合同"⟩
theorem rule_daa5c4dc28a9_27 (e : Evidence) (i : Position) :
    review check_daa5c4dc28a9_27 e i = .listed ↔
    e.applies check_daa5c4dc28a9_27 i (words check_daa5c4dc28a9_27 i) = .yes ∧
    e.fact check_daa5c4dc28a9_27 i (words check_daa5c4dc28a9_27 i) = .yes :=
  positive_iff check_daa5c4dc28a9_27 e i
example : tests check_daa5c4dc28a9_27 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国消费者权益保护法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a04617e8b86fe3
原文节选
第六十条（节选）　经营者提供商品或者服务有下列欺诈行为之一的，应当按照消费者的要求增加赔偿其受到的损失，增加赔偿的金额为消费者购买该商品的价款或者接受该服务的费用的三倍；增加赔偿的金额不足五百元的，为五百元：（一）销售掺杂、掺假、以假充真、以次充好的商品，或者以不合格商品冒充合格商品的；（二）销售国家明令淘汰或者过期、失效、变质商品的；
按引导语核对前两项的归属
-/
def check_daa5c4dc28a9_60 : Rule :=
  ⟨"经营者提供商品或者服务有下列欺诈行为之一的，应当按照消费者的要求增加赔偿其受到的损失，增加赔偿的金额为消费者购买该商品的价款或者接受该服务的费用的三倍；增加赔偿的金额不足五百元的，为五百元", .member, "销售掺杂、掺假、以假充真、以次充好的商品，或者以不合格商品冒充合格商品的", "销售国家明令淘汰或者过期、失效、变质商品的"⟩
theorem rule_daa5c4dc28a9_60 (e : Evidence) (i : Position) :
    review check_daa5c4dc28a9_60 e i = .listed ↔
    e.applies check_daa5c4dc28a9_60 i (words check_daa5c4dc28a9_60 i) = .yes ∧
    e.fact check_daa5c4dc28a9_60 i (words check_daa5c4dc28a9_60 i) = .yes :=
  positive_iff check_daa5c4dc28a9_60 e i
example : tests check_daa5c4dc28a9_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第四十八条（节选）　违反本办法第二十六条规定，未依法取得捕捞许可证擅自进行捕捞的，没收渔获物和违法所得，并按照下列规定分别处以罚款：（一）船长大于或者等于二十四米的海洋机动渔业船舶，处五万元至十万元的罚款；（二）船长大于或者等于十二米且小于二十四米的海洋机动渔业船舶，处二万元至五万元的罚款；
按引导语核对前两项的归属
-/
def check_8324ad2d5752_48 : Rule :=
  ⟨"违反本办法第二十六条规定，未依法取得捕捞许可证擅自进行捕捞的，没收渔获物和违法所得，并按照下列规定分别处以罚款", .member, "船长大于或者等于二十四米的海洋机动渔业船舶，处五万元至十万元的罚款", "船长大于或者等于十二米且小于二十四米的海洋机动渔业船舶，处二万元至五万元的罚款"⟩
theorem rule_8324ad2d5752_48 (e : Evidence) (i : Position) :
    review check_8324ad2d5752_48 e i = .listed ↔
    e.applies check_8324ad2d5752_48 i (words check_8324ad2d5752_48 i) = .yes ∧
    e.fact check_8324ad2d5752_48 i (words check_8324ad2d5752_48 i) = .yes :=
  positive_iff check_8324ad2d5752_48 e i
example : tests check_8324ad2d5752_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国渔业法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016f0e510abc6610
原文节选
第四十九条（节选）　违反本办法第二十六条规定，未按照捕捞许可证关于作业类型、场所、时限和渔具数量规定进行捕捞的，没收渔获物和违法所得，可以按照下列规定并处罚款：（一）船长大于或者等于二十四米的海洋机动渔业船舶，处三万元至五万元的罚款；（二）船长大于或者等于十二米且小于二十四米的海洋机动渔业船舶，处一万元至三万元的罚款；
按引导语核对前两项的归属
-/
def check_8324ad2d5752_49 : Rule :=
  ⟨"违反本办法第二十六条规定，未按照捕捞许可证关于作业类型、场所、时限和渔具数量规定进行捕捞的，没收渔获物和违法所得，可以按照下列规定并处罚款", .member, "船长大于或者等于二十四米的海洋机动渔业船舶，处三万元至五万元的罚款", "船长大于或者等于十二米且小于二十四米的海洋机动渔业船舶，处一万元至三万元的罚款"⟩
theorem rule_8324ad2d5752_49 (e : Evidence) (i : Position) :
    review check_8324ad2d5752_49 e i = .listed ↔
    e.applies check_8324ad2d5752_49 i (words check_8324ad2d5752_49 i) = .yes ∧
    e.fact check_8324ad2d5752_49 i (words check_8324ad2d5752_49 i) = .yes :=
  positive_iff check_8324ad2d5752_49 e i
example : tests check_8324ad2d5752_49 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第十三条（节选）　井下采掘作业遇到下列情况时，必须探水前进：（一）接近含水层、导水断层、流砂层、砾石层、溶洞或陷落柱；（二）接近积水的老窑、旧巷或灌过泥浆的采空区；
按引导语核对前两项的归属
-/
def check_536d3066d874_13 : Rule :=
  ⟨"井下采掘作业遇到下列情况时，必须探水前进", .member, "接近含水层、导水断层、流砂层、砾石层、溶洞或陷落柱", "接近积水的老窑、旧巷或灌过泥浆的采空区"⟩
theorem rule_536d3066d874_13 (e : Evidence) (i : Position) :
    review check_536d3066d874_13 e i = .listed ↔
    e.applies check_536d3066d874_13 i (words check_536d3066d874_13 i) = .yes ∧
    e.fact check_536d3066d874_13 i (words check_536d3066d874_13 i) = .yes :=
  positive_iff check_536d3066d874_13 e i
example : tests check_536d3066d874_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612807b3a0498e
原文节选
第二十九条（节选）　矿山企业尚未为职工投工伤保险的，在矿山事故中伤残的企业职工，治疗期间工资照发，所需医疗费用由企业支付；自定残之日起，矿山企业应按下列规定以所在地（市）上年度职工平均工资为标准，一次性付给伤残者伤残抚恤费：（一）属于一、二级伤残的，应付给三十年的年平均工资；（二）属于三、四级伤残的，应付给二十五年的年平均工资；
按引导语核对前两项的归属
-/
def check_536d3066d874_29 : Rule :=
  ⟨"矿山企业尚未为职工投工伤保险的，在矿山事故中伤残的企业职工，治疗期间工资照发，所需医疗费用由企业支付；自定残之日起，矿山企业应按下列规定以所在地（市）上年度职工平均工资为标准，一次性付给伤残者伤残抚恤费", .member, "属于一、二级伤残的，应付给三十年的年平均工资", "属于三、四级伤残的，应付给二十五年的年平均工资"⟩
theorem rule_536d3066d874_29 (e : Evidence) (i : Position) :
    review check_536d3066d874_29 e i = .listed ↔
    e.applies check_536d3066d874_29 i (words check_536d3066d874_29 i) = .yes ∧
    e.fact check_536d3066d874_29 i (words check_536d3066d874_29 i) = .yes :=
  positive_iff check_536d3066d874_29 e i
example : tests check_536d3066d874_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第九条（节选）　本省登记的机动车应当按照下列规定喷涂、粘贴标识、标志:（一）重型、中型载货汽车及其挂车、拖拉机及其挂车、大型载客汽车、低速汽车的车身或者车厢后部用反光材料喷涂、粘贴放大的牌号。大型载客汽车、低速汽车喷涂、粘贴放大牌号的式样参照重型、中型载货汽车及其挂车放大牌号式样；（二）大型、中型营运载客汽车和低速汽车、营运载货汽车驾驶室两侧喷涂核定载客人数或者核定载质量；
按引导语核对前两项的归属
-/
def check_cfc84faa2a5f_9 : Rule :=
  ⟨"本省登记的机动车应当按照下列规定喷涂、粘贴标识、标志", .member, "重型、中型载货汽车及其挂车、拖拉机及其挂车、大型载客汽车、低速汽车的车身或者车厢后部用反光材料喷涂、粘贴放大的牌号。大型载客汽车、低速汽车喷涂、粘贴放大牌号的式样参照重型、中型载货汽车及其挂车放大牌号式样", "大型、中型营运载客汽车和低速汽车、营运载货汽车驾驶室两侧喷涂核定载客人数或者核定载质量"⟩
theorem rule_cfc84faa2a5f_9 (e : Evidence) (i : Position) :
    review check_cfc84faa2a5f_9 e i = .listed ↔
    e.applies check_cfc84faa2a5f_9 i (words check_cfc84faa2a5f_9 i) = .yes ∧
    e.fact check_cfc84faa2a5f_9 i (words check_cfc84faa2a5f_9 i) = .yes :=
  positive_iff check_cfc84faa2a5f_9 e i
example : tests check_cfc84faa2a5f_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第四十四条（节选）　机动车在高速公路上行驶时，不得低于规定的最低时速，但下列情况除外:（一）遇有雾、雨、雪、沙尘、冰雹等低能见度气象条件或者恶劣天气的；（二）遇有交通事故或者其他意外事件的；
按引导语核对前两项的归属
-/
def check_cfc84faa2a5f_44 : Rule :=
  ⟨"机动车在高速公路上行驶时，不得低于规定的最低时速，但下列情况除外", .member, "遇有雾、雨、雪、沙尘、冰雹等低能见度气象条件或者恶劣天气的", "遇有交通事故或者其他意外事件的"⟩
theorem rule_cfc84faa2a5f_44 (e : Evidence) (i : Position) :
    review check_cfc84faa2a5f_44 e i = .listed ↔
    e.applies check_cfc84faa2a5f_44 i (words check_cfc84faa2a5f_44 i) = .yes ∧
    e.fact check_cfc84faa2a5f_44 i (words check_cfc84faa2a5f_44 i) = .yes :=
  positive_iff check_cfc84faa2a5f_44 e i
example : tests check_cfc84faa2a5f_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第六十四条（节选）　但有下列行为之一的，处以五十元罚款:（一）使用伪造、变造的非机动车的号牌、行驶证或者其他非机动车的号牌、行驶证的；（二）依法应当登记方可上道路行驶的非机动车，未经登记上道路行驶的；
按引导语核对前两项的归属
-/
def check_cfc84faa2a5f_64 : Rule :=
  ⟨"但有下列行为之一的，处以五十元罚款", .member, "使用伪造、变造的非机动车的号牌、行驶证或者其他非机动车的号牌、行驶证的", "依法应当登记方可上道路行驶的非机动车，未经登记上道路行驶的"⟩
theorem rule_cfc84faa2a5f_64 (e : Evidence) (i : Position) :
    review check_cfc84faa2a5f_64 e i = .listed ↔
    e.applies check_cfc84faa2a5f_64 i (words check_cfc84faa2a5f_64 i) = .yes ∧
    e.fact check_cfc84faa2a5f_64 i (words check_cfc84faa2a5f_64 i) = .yes :=
  positive_iff check_cfc84faa2a5f_64 e i
example : tests check_cfc84faa2a5f_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第六十七条（节选）　机动车驾驶人有下列行为之一的，处以警告或者一百元罚款:（一）违反指示标志、标线通行的；（二）逆向行驶的；
按引导语核对前两项的归属
-/
def check_cfc84faa2a5f_67 : Rule :=
  ⟨"机动车驾驶人有下列行为之一的，处以警告或者一百元罚款", .member, "违反指示标志、标线通行的", "逆向行驶的"⟩
theorem rule_cfc84faa2a5f_67 (e : Evidence) (i : Position) :
    review check_cfc84faa2a5f_67 e i = .listed ↔
    e.applies check_cfc84faa2a5f_67 i (words check_cfc84faa2a5f_67 i) = .yes ∧
    e.fact check_cfc84faa2a5f_67 i (words check_cfc84faa2a5f_67 i) = .yes :=
  positive_iff check_cfc84faa2a5f_67 e i
example : tests check_cfc84faa2a5f_67 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第六十八条（节选）　机动车驾驶人有下列行为之一的，处以警告或者一百五十元罚款:（一）违反交通信号灯或者不服从交通警察指挥的；（二）违反禁令标志或者禁止标线指示的；
按引导语核对前两项的归属
-/
def check_cfc84faa2a5f_68 : Rule :=
  ⟨"机动车驾驶人有下列行为之一的，处以警告或者一百五十元罚款", .member, "违反交通信号灯或者不服从交通警察指挥的", "违反禁令标志或者禁止标线指示的"⟩
theorem rule_cfc84faa2a5f_68 (e : Evidence) (i : Position) :
    review check_cfc84faa2a5f_68 e i = .listed ↔
    e.applies check_cfc84faa2a5f_68 i (words check_cfc84faa2a5f_68 i) = .yes ∧
    e.fact check_cfc84faa2a5f_68 i (words check_cfc84faa2a5f_68 i) = .yes :=
  positive_iff check_cfc84faa2a5f_68 e i
example : tests check_cfc84faa2a5f_68 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287b917d37ab
原文节选
第七十四条（节选）　有下列行为之一的，处以一千五百元罚款:（一）改变机动车型号、发动机号、车架号或者车辆识别代码的；（二）擅自改变已登记的机动车的结构、构造或者特征的；
按引导语核对前两项的归属
-/
def check_cfc84faa2a5f_74 : Rule :=
  ⟨"有下列行为之一的，处以一千五百元罚款", .member, "改变机动车型号、发动机号、车架号或者车辆识别代码的", "擅自改变已登记的机动车的结构、构造或者特征的"⟩
theorem rule_cfc84faa2a5f_74 (e : Evidence) (i : Position) :
    review check_cfc84faa2a5f_74 e i = .listed ↔
    e.applies check_cfc84faa2a5f_74 i (words check_cfc84faa2a5f_74 i) = .yes ∧
    e.fact check_cfc84faa2a5f_74 i (words check_cfc84faa2a5f_74 i) = .yes :=
  positive_iff check_cfc84faa2a5f_74 e i
example : tests check_cfc84faa2a5f_74 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省平安建设条例》
https://flk.npc.gov.cn/detail?id=ff80818198a7eafa0198df5ee39c00d8
原文节选
第四条（节选）　平安建设的主要任务是：（一）维护国家政治安全；（二）防范和化解社会风险；
按引导语核对前两项义务
-/
def check_55dd285e32aa_4 : Rule :=
  ⟨"平安建设的主要任务是", .must, "维护国家政治安全", "防范和化解社会风险"⟩
theorem rule_55dd285e32aa_4 (e : Evidence) (i : Position) :
    review check_55dd285e32aa_4 e i = .fulfilled ↔
    e.applies check_55dd285e32aa_4 i (words check_55dd285e32aa_4 i) = .yes ∧
    e.fact check_55dd285e32aa_4 i (words check_55dd285e32aa_4 i) = .yes :=
  positive_iff check_55dd285e32aa_4 e i
example : tests check_55dd285e32aa_4 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《福建省广播电视设施保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280bb19b4c84
原文节选
第八条（节选）　禁止任何组织或者个人实施下列行为：（一）截断、损毁广播电视传输设施；（二）在中短波广播发射台发射天线场地地网范围内，进行建筑施工、从事深挖超过30厘米的作业；
按引导语核对前两项禁止事项
-/
def check_568a48b678f6_8 : Rule :=
  ⟨"禁止任何组织或者个人实施下列行为", .ban, "截断、损毁广播电视传输设施", "在中短波广播发射台发射天线场地地网范围内，进行建筑施工、从事深挖超过30厘米的作业"⟩
theorem rule_568a48b678f6_8 (e : Evidence) (i : Position) :
    review check_568a48b678f6_8 e i = .prohibited ↔
    e.applies check_568a48b678f6_8 i (words check_568a48b678f6_8 i) = .yes ∧
    e.fact check_568a48b678f6_8 i (words check_568a48b678f6_8 i) = .yes :=
  positive_iff check_568a48b678f6_8 e i
example : tests check_568a48b678f6_8 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第二十四条（节选）　应征公民服役期间享受以下优惠待遇：（一）原租赁的公房，在履行租赁合同、按时交纳租金的情况下，租赁和使用权应当予以保留；（二）拆迁补偿安置时，应当计入家庭人数；
按引导语核对前两项的归属
-/
def check_39a786f2b6fd_24 : Rule :=
  ⟨"应征公民服役期间享受以下优惠待遇", .member, "原租赁的公房，在履行租赁合同、按时交纳租金的情况下，租赁和使用权应当予以保留", "拆迁补偿安置时，应当计入家庭人数"⟩
theorem rule_39a786f2b6fd_24 (e : Evidence) (i : Position) :
    review check_39a786f2b6fd_24 e i = .listed ↔
    e.applies check_39a786f2b6fd_24 i (words check_39a786f2b6fd_24 i) = .yes ∧
    e.fact check_39a786f2b6fd_24 i (words check_39a786f2b6fd_24 i) = .yes :=
  positive_iff check_39a786f2b6fd_24 e i
example : tests check_39a786f2b6fd_24 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286160db207c
原文节选
第三十五条（节选）　公民有下列行为之一，依照治安管理有关法律规定给予处罚；构成犯罪的，依法追究刑事责任：（一）阻碍征兵工作人员依法执行公务的；（二）用殴打、限制人身自由等方法阻挠适龄公民参加兵役登记、体格检查或者应征入伍的；
按引导语核对前两项的归属
-/
def check_39a786f2b6fd_35 : Rule :=
  ⟨"公民有下列行为之一，依照治安管理有关法律规定给予处罚；构成犯罪的，依法追究刑事责任", .member, "阻碍征兵工作人员依法执行公务的", "用殴打、限制人身自由等方法阻挠适龄公民参加兵役登记、体格检查或者应征入伍的"⟩
theorem rule_39a786f2b6fd_35 (e : Evidence) (i : Position) :
    review check_39a786f2b6fd_35 e i = .listed ↔
    e.applies check_39a786f2b6fd_35 i (words check_39a786f2b6fd_35 i) = .yes ∧
    e.fact check_39a786f2b6fd_35 i (words check_39a786f2b6fd_35 i) = .yes :=
  positive_iff check_39a786f2b6fd_35 e i
example : tests check_39a786f2b6fd_35 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第五十九条（节选）　相关行业主管部门及乡（镇）人民政府、街道办事处应当加强对下列自建房的监督管理，对违反房屋使用安全管理规定的行为，依法予以查处：（一）位于城乡结合部、城中村、安置区、学校和医院周边、工业园区、旅游景区等区域的；（二）用于餐饮、住宿、网吧、影视歌厅、培训机构、托管教育、体育健身场所的；
按引导语核对前两项的归属
-/
def check_acc8978a5a84_59 : Rule :=
  ⟨"相关行业主管部门及乡（镇）人民政府、街道办事处应当加强对下列自建房的监督管理，对违反房屋使用安全管理规定的行为，依法予以查处", .member, "位于城乡结合部、城中村、安置区、学校和医院周边、工业园区、旅游景区等区域的", "用于餐饮、住宿、网吧、影视歌厅、培训机构、托管教育、体育健身场所的"⟩
theorem rule_acc8978a5a84_59 (e : Evidence) (i : Position) :
    review check_acc8978a5a84_59 e i = .listed ↔
    e.applies check_acc8978a5a84_59 i (words check_acc8978a5a84_59 i) = .yes ∧
    e.fact check_acc8978a5a84_59 i (words check_acc8978a5a84_59 i) = .yes :=
  positive_iff check_acc8978a5a84_59 e i
example : tests check_acc8978a5a84_59 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省房屋使用安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f127601966587a3aa6ad4
原文节选
第七十三条（节选）　本条例中下列用语的含义：（一）党政机关，是指依照《党政机关办公用房管理办法》规定的，党的机关、人大机关、行政机关、政协机关、监察机关、审判机关、检察机关，工会、共青团、妇联等人民团体和参照《中华人民共和国公务员法》管理的事业单位。（二）设计工作年限，是指设计规定的结构或者结构构件不需进行大修即可按预定目的使用的年限。
按引导语核对前两项的归属
-/
def check_acc8978a5a84_73 : Rule :=
  ⟨"本条例中下列用语的含义", .member, "党政机关，是指依照《党政机关办公用房管理办法》规定的，党的机关、人大机关、行政机关、政协机关、监察机关、审判机关、检察机关，工会、共青团、妇联等人民团体和参照《中华人民共和国公务员法》管理的事业单位", "设计工作年限，是指设计规定的结构或者结构构件不需进行大修即可按预定目的使用的年限"⟩
theorem rule_acc8978a5a84_73 (e : Evidence) (i : Position) :
    review check_acc8978a5a84_73 e i = .listed ↔
    e.applies check_acc8978a5a84_73 i (words check_acc8978a5a84_73 i) = .yes ∧
    e.fact check_acc8978a5a84_73 i (words check_acc8978a5a84_73 i) = .yes :=
  positive_iff check_acc8978a5a84_73 e i
example : tests check_acc8978a5a84_73 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省房屋消费者权益保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127eef8352eca
原文节选
第十五条（节选）　经营者有下列欺诈行为之一的，消费者有权请求人民法院或者仲裁机构变更或者撤销合同，并可以要求经营者加倍赔偿损失：（一）将违法建设的房屋销售给不知情的消费者的；（二）将同一房屋销售给不同消费者的；
按引导语核对前两项的归属
-/
def check_63ac0f9702a5_15 : Rule :=
  ⟨"经营者有下列欺诈行为之一的，消费者有权请求人民法院或者仲裁机构变更或者撤销合同，并可以要求经营者加倍赔偿损失", .member, "将违法建设的房屋销售给不知情的消费者的", "将同一房屋销售给不同消费者的"⟩
theorem rule_63ac0f9702a5_15 (e : Evidence) (i : Position) :
    review check_63ac0f9702a5_15 e i = .listed ↔
    e.applies check_63ac0f9702a5_15 i (words check_63ac0f9702a5_15 i) = .yes ∧
    e.fact check_63ac0f9702a5_15 i (words check_63ac0f9702a5_15 i) = .yes :=
  positive_iff check_63ac0f9702a5_15 e i
example : tests check_63ac0f9702a5_15 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省未成年人保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b4397e9c0409e
原文节选
第三十九条（节选）　未成年人的父母或者其他监护人应当提高网络素养，规范自身使用网络的行为，加强对未成年人使用网络行为的教育、示范、引导和监督，履行下列责任：（一）通过在智能终端产品上安装未成年人网络保护软件、选择适合未成年人的服务模式和管理功能等方式，避免未成年人接触危害或者可能影响其身心健康的网络信息；（二）合理安排未成年人使用网络的时间，预防未成年人沉迷网络；
按引导语核对前两项的归属
-/
def check_db4030f7699c_39 : Rule :=
  ⟨"未成年人的父母或者其他监护人应当提高网络素养，规范自身使用网络的行为，加强对未成年人使用网络行为的教育、示范、引导和监督，履行下列责任", .member, "通过在智能终端产品上安装未成年人网络保护软件、选择适合未成年人的服务模式和管理功能等方式，避免未成年人接触危害或者可能影响其身心健康的网络信息", "合理安排未成年人使用网络的时间，预防未成年人沉迷网络"⟩
theorem rule_db4030f7699c_39 (e : Evidence) (i : Position) :
    review check_db4030f7699c_39 e i = .listed ↔
    e.applies check_db4030f7699c_39 i (words check_db4030f7699c_39 i) = .yes ∧
    e.fact check_db4030f7699c_39 i (words check_db4030f7699c_39 i) = .yes :=
  positive_iff check_db4030f7699c_39 e i
example : tests check_db4030f7699c_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省林木林地权属争议处理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f1a2333170
原文节选
第十三条（节选）　没有本条例第十一条、第十二条规定的处理依据的，下列材料可以作为处理林木林地权属争议的依据：（一）人民法院作出的有关林木林地权属的生效法律文书；（二）当事人所在地人民政府共同的上一级地方人民政府作出的涉及林木林地权属的决定；
按引导语核对前两项的归属
-/
def check_4d05489d519a_13 : Rule :=
  ⟨"没有本条例第十一条、第十二条规定的处理依据的，下列材料可以作为处理林木林地权属争议的依据", .member, "人民法院作出的有关林木林地权属的生效法律文书", "当事人所在地人民政府共同的上一级地方人民政府作出的涉及林木林地权属的决定"⟩
theorem rule_4d05489d519a_13 (e : Evidence) (i : Position) :
    review check_4d05489d519a_13 e i = .listed ↔
    e.applies check_4d05489d519a_13 i (words check_4d05489d519a_13 i) = .yes ∧
    e.fact check_4d05489d519a_13 i (words check_4d05489d519a_13 i) = .yes :=
  positive_iff check_4d05489d519a_13 e i
example : tests check_4d05489d519a_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省武夷山国家公园条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190256e7de652ff
原文节选
第五十一条（节选）　武夷山国家公园管理机构会同江西省武夷山国家公园管理机构，共同开展下列工作：（一）将国家公园现有基础设施作为有机整体进行改造提升，建设和改造省际重点哨卡，共同出资维修、养护重点区域的管护道路。（二）加强区域内生物资源与环境要素调查、监测与研究工作，推动科研监测平台深度融合，开展共同研究，共享科研成果。
按引导语核对前两项的归属
-/
def check_3111ea86d4ef_51 : Rule :=
  ⟨"武夷山国家公园管理机构会同江西省武夷山国家公园管理机构，共同开展下列工作", .member, "将国家公园现有基础设施作为有机整体进行改造提升，建设和改造省际重点哨卡，共同出资维修、养护重点区域的管护道路", "加强区域内生物资源与环境要素调查、监测与研究工作，推动科研监测平台深度融合，开展共同研究，共享科研成果"⟩
theorem rule_3111ea86d4ef_51 (e : Evidence) (i : Position) :
    review check_3111ea86d4ef_51 e i = .listed ↔
    e.applies check_3111ea86d4ef_51 i (words check_3111ea86d4ef_51 i) = .yes ∧
    e.fact check_3111ea86d4ef_51 i (words check_3111ea86d4ef_51 i) = .yes :=
  positive_iff check_3111ea86d4ef_51 e i
example : tests check_3111ea86d4ef_51 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b360e06ff11c2
原文节选
第十四条（节选）　除法律、行政法规另有规定外，政府采购的采购人、采购代理机构以及依法必须进行招标项目的招标人，应当及时、有效、完整发布或者提供采购项目信息和招标信息，不得实施下列行为：（一）限定供应商、投标人的所有制形式、组织形式或者股权结构；（二）限定保证金形式，或者指定出具保函、保单的金融机构、担保机构、保险机构；
按引导语核对前两项的归属
-/
def check_7598e0f34fdd_14 : Rule :=
  ⟨"除法律、行政法规另有规定外，政府采购的采购人、采购代理机构以及依法必须进行招标项目的招标人，应当及时、有效、完整发布或者提供采购项目信息和招标信息，不得实施下列行为", .member, "限定供应商、投标人的所有制形式、组织形式或者股权结构", "限定保证金形式，或者指定出具保函、保单的金融机构、担保机构、保险机构"⟩
theorem rule_7598e0f34fdd_14 (e : Evidence) (i : Position) :
    review check_7598e0f34fdd_14 e i = .listed ↔
    e.applies check_7598e0f34fdd_14 i (words check_7598e0f34fdd_14 i) = .yes ∧
    e.fact check_7598e0f34fdd_14 i (words check_7598e0f34fdd_14 i) = .yes :=
  positive_iff check_7598e0f34fdd_14 e i
example : tests check_7598e0f34fdd_14 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省气象条例》
https://flk.npc.gov.cn/detail?id=ff8081818160c35a01816156de0a08e1
原文节选
第五条（节选）　地方气象事业主要为当地经济建设和社会发展服务，包括下列项目：（一）区域气象观测、气象信息网络、气象灾害预警、气象预报服务、电视天气预报制作、气象科学知识普及、气象科学研究；（二）气候变化影响评估、气候资源区划、气候资源开发利用和保护；
按引导语核对前两项的归属
-/
def check_3ff2f7382de5_5 : Rule :=
  ⟨"地方气象事业主要为当地经济建设和社会发展服务，包括下列项目", .member, "区域气象观测、气象信息网络、气象灾害预警、气象预报服务、电视天气预报制作、气象科学知识普及、气象科学研究", "气候变化影响评估、气候资源区划、气候资源开发利用和保护"⟩
theorem rule_3ff2f7382de5_5 (e : Evidence) (i : Position) :
    review check_3ff2f7382de5_5 e i = .listed ↔
    e.applies check_3ff2f7382de5_5 i (words check_3ff2f7382de5_5 i) = .yes ∧
    e.fact check_3ff2f7382de5_5 i (words check_3ff2f7382de5_5 i) = .yes :=
  positive_iff check_3ff2f7382de5_5 e i
example : tests check_3ff2f7382de5_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第十一条（节选）　各成员单位按照下列规定履行职责，其所属的海上搜救队伍、设施和设备服从海上搜救中心统一组织、协调、指挥：（一）海事管理机构承担海上搜救中心的日常工作，具体履行海上搜寻救助行动的组织、协调、指挥职能；（二）海洋与渔业部门或者履行海洋渔业职责的其他部门负责组织本系统力量及协调组织渔业船舶参加海上搜寻救助行动，提供海洋预报、监测等信息；
按引导语核对前两项的归属
-/
def check_f310a655a25c_11 : Rule :=
  ⟨"各成员单位按照下列规定履行职责，其所属的海上搜救队伍、设施和设备服从海上搜救中心统一组织、协调、指挥", .member, "海事管理机构承担海上搜救中心的日常工作，具体履行海上搜寻救助行动的组织、协调、指挥职能", "海洋与渔业部门或者履行海洋渔业职责的其他部门负责组织本系统力量及协调组织渔业船舶参加海上搜寻救助行动，提供海洋预报、监测等信息"⟩
theorem rule_f310a655a25c_11 (e : Evidence) (i : Position) :
    review check_f310a655a25c_11 e i = .listed ↔
    e.applies check_f310a655a25c_11 i (words check_f310a655a25c_11 i) = .yes ∧
    e.fact check_f310a655a25c_11 i (words check_f310a655a25c_11 i) = .yes :=
  positive_iff check_f310a655a25c_11 e i
example : tests check_f310a655a25c_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省海上搜寻救助条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c018529ed3c1b2b55
原文节选
第四十一条（节选）　参加海上搜寻救助行动的人员受伤、致残或者死亡的，按照下列规定办理：（一）适用《工伤保险条例》的，按照工伤保险的规定享受工伤保险待遇；不适用《工伤保险条例》的，由险情发生地沿海县级以上地方人民政府按照工伤保险待遇支付费用；（二）参加海上搜寻救助行动的海上搜寻救助志愿者及其他个人，符合条件的，由沿海县级以上地方人民政府依法给予见义勇为奖励；
按引导语核对前两项的归属
-/
def check_f310a655a25c_41 : Rule :=
  ⟨"参加海上搜寻救助行动的人员受伤、致残或者死亡的，按照下列规定办理", .member, "适用《工伤保险条例》的，按照工伤保险的规定享受工伤保险待遇；不适用《工伤保险条例》的，由险情发生地沿海县级以上地方人民政府按照工伤保险待遇支付费用", "参加海上搜寻救助行动的海上搜寻救助志愿者及其他个人，符合条件的，由沿海县级以上地方人民政府依法给予见义勇为奖励"⟩
theorem rule_f310a655a25c_41 (e : Evidence) (i : Position) :
    review check_f310a655a25c_41 e i = .listed ↔
    e.applies check_f310a655a25c_41 i (words check_f310a655a25c_41 i) = .yes ∧
    e.fact check_f310a655a25c_41 i (words check_f310a655a25c_41 i) = .yes :=
  positive_iff check_f310a655a25c_41 e i
example : tests check_f310a655a25c_41 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省海岸治安管理条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a05a1a30e6df4
原文节选
第二十三条（节选）　出海船舶和人员不得有下列行为：（一）未取得有关部门核发的驾驶证书、操作证书驾驶机动船舶；（二）涂改、伪造、冒用、故意遮盖船名船号或者船舶识别牌号；
按引导语核对前两项禁止事项
-/
def check_2a297d8fe7c6_23 : Rule :=
  ⟨"出海船舶和人员不得有下列行为", .ban, "未取得有关部门核发的驾驶证书、操作证书驾驶机动船舶", "涂改、伪造、冒用、故意遮盖船名船号或者船舶识别牌号"⟩
theorem rule_2a297d8fe7c6_23 (e : Evidence) (i : Position) :
    review check_2a297d8fe7c6_23 e i = .prohibited ↔
    e.applies check_2a297d8fe7c6_23 i (words check_2a297d8fe7c6_23 i) = .yes ∧
    e.fact check_2a297d8fe7c6_23 i (words check_2a297d8fe7c6_23 i) = .yes :=
  positive_iff check_2a297d8fe7c6_23 e i
example : tests check_2a297d8fe7c6_23 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第十一条（节选）　县级以上地方人民政府应当履行下列消防工作职责：（一）建立健全消防安全委员会工作制度，明确相关单位工作职责，研究、协调解决消防工作重大问题；（二）建立常态化消防安全综合治理机制；
按引导语核对前两项义务
-/
def check_ef8e53219b83_11 : Rule :=
  ⟨"县级以上地方人民政府应当履行下列消防工作职责", .must, "建立健全消防安全委员会工作制度，明确相关单位工作职责，研究、协调解决消防工作重大问题", "建立常态化消防安全综合治理机制"⟩
theorem rule_ef8e53219b83_11 (e : Evidence) (i : Position) :
    review check_ef8e53219b83_11 e i = .fulfilled ↔
    e.applies check_ef8e53219b83_11 i (words check_ef8e53219b83_11 i) = .yes ∧
    e.fact check_ef8e53219b83_11 i (words check_ef8e53219b83_11 i) = .yes :=
  positive_iff check_ef8e53219b83_11 e i
example : tests check_ef8e53219b83_11 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第十二条（节选）　县级以上地方人民政府消防救援机构应当履行下列消防工作职责：（一）承担城乡综合性消防救援工作，负责指挥调度相关灾害事故救援行动，承担重要会议、大型活动消防安全保卫工作；（二）承担火灾预防、消防监督执法以及火灾事故调查处理相关工作，依法行使消防安全综合监管职能，推动落实消防安全责任制；
按引导语核对前两项义务
-/
def check_ef8e53219b83_12 : Rule :=
  ⟨"县级以上地方人民政府消防救援机构应当履行下列消防工作职责", .must, "承担城乡综合性消防救援工作，负责指挥调度相关灾害事故救援行动，承担重要会议、大型活动消防安全保卫工作", "承担火灾预防、消防监督执法以及火灾事故调查处理相关工作，依法行使消防安全综合监管职能，推动落实消防安全责任制"⟩
theorem rule_ef8e53219b83_12 (e : Evidence) (i : Position) :
    review check_ef8e53219b83_12 e i = .fulfilled ↔
    e.applies check_ef8e53219b83_12 i (words check_ef8e53219b83_12 i) = .yes ∧
    e.fact check_ef8e53219b83_12 i (words check_ef8e53219b83_12 i) = .yes :=
  positive_iff check_ef8e53219b83_12 e i
example : tests check_ef8e53219b83_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《福建省消防条例》
https://flk.npc.gov.cn/detail?id=ff80818188c8b06b0188dd0b283c4b9b
原文节选
第十六条（节选）　乡（镇）人民政府、街道办事处应当履行下列消防工作职责：（一）确定消防安全组织及专兼职工作人员，健全消防安全网格化管理；（二）指导、支持和帮助村（居）民委员会制定防火安全公约、开展群众性的消防工作；
按引导语核对前两项义务
-/
def check_ef8e53219b83_16 : Rule :=
  ⟨"乡（镇）人民政府、街道办事处应当履行下列消防工作职责", .must, "确定消防安全组织及专兼职工作人员，健全消防安全网格化管理", "指导、支持和帮助村（居）民委员会制定防火安全公约、开展群众性的消防工作"⟩
theorem rule_ef8e53219b83_16 (e : Evidence) (i : Position) :
    review check_ef8e53219b83_16 e i = .fulfilled ↔
    e.applies check_ef8e53219b83_16 i (words check_ef8e53219b83_16 i) = .yes ∧
    e.fact check_ef8e53219b83_16 i (words check_ef8e53219b83_16 i) = .yes :=
  positive_iff check_ef8e53219b83_16 e i
example : tests check_ef8e53219b83_16 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《福建省渔港和渔业船舶管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877601d3553
原文节选
第四十五条（节选）　本条例下列用语的含义是:（一）渔港水域是指渔港的港池、锚地、避风湾和航道。（二）渔港设施是指渔港的防波堤、防沙堤、防潮堤、护岸堤、码头、通信、助航、导航标志等设施。
按引导语核对前两项的归属
-/
def check_e15f6fdb746a_45 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "渔港水域是指渔港的港池、锚地、避风湾和航道", "渔港设施是指渔港的防波堤、防沙堤、防潮堤、护岸堤、码头、通信、助航、导航标志等设施"⟩
theorem rule_e15f6fdb746a_45 (e : Evidence) (i : Position) :
    review check_e15f6fdb746a_45 e i = .listed ↔
    e.applies check_e15f6fdb746a_45 i (words check_e15f6fdb746a_45 i) = .yes ∧
    e.fact check_e15f6fdb746a_45 i (words check_e15f6fdb746a_45 i) = .yes :=
  positive_iff check_e15f6fdb746a_45 e i
example : tests check_e15f6fdb746a_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612800d7d84242
原文节选
第四十五条（节选）　港口所在地地方人民政府、省人民政府交通主管部门、港口行政管理部门及其他有关部门有下列行为之一的，由其上级行政机关或者监察部门按照管理权限，责令限期改正，并根据情节对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）对未按港口规划批准港口建设项目，或者擅自修改港口规划的；（二）违法批准建设港口设施使用港口岸线、违法批准建设港口危险货物作业场所或者实施卫生除害处理的专用场所的；
按引导语核对前两项的归属
-/
def check_5ab1fd097ab2_45 : Rule :=
  ⟨"港口所在地地方人民政府、省人民政府交通主管部门、港口行政管理部门及其他有关部门有下列行为之一的，由其上级行政机关或者监察部门按照管理权限，责令限期改正，并根据情节对直接负责的主管人员和其他直接责任人员依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "对未按港口规划批准港口建设项目，或者擅自修改港口规划的", "违法批准建设港口设施使用港口岸线、违法批准建设港口危险货物作业场所或者实施卫生除害处理的专用场所的"⟩
theorem rule_5ab1fd097ab2_45 (e : Evidence) (i : Position) :
    review check_5ab1fd097ab2_45 e i = .listed ↔
    e.applies check_5ab1fd097ab2_45 i (words check_5ab1fd097ab2_45 i) = .yes ∧
    e.fact check_5ab1fd097ab2_45 i (words check_5ab1fd097ab2_45 i) = .yes :=
  positive_iff check_5ab1fd097ab2_45 e i
example : tests check_5ab1fd097ab2_45 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省湿地保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529e99f426c47
原文节选
第十三条（节选）　下列湿地，应当列入省级重要湿地名录：（一）定期栖息有五千只以上野生水禽，或者某一种（含亚种）野生水禽数量占全球总数的千分之一以上，或者全国该种群数量百分之五以上的野生水禽在此栖息度过终生或者生活史中某一阶段的湿地；（二）定期栖息某一依赖湿地的非鸟类动物物种或者亚种的个体数量占全球该种群数量的千分之五以上的湿地；
按引导语核对前两项的归属
-/
def check_34bc449f8e32_13 : Rule :=
  ⟨"下列湿地，应当列入省级重要湿地名录", .member, "定期栖息有五千只以上野生水禽，或者某一种（含亚种）野生水禽数量占全球总数的千分之一以上，或者全国该种群数量百分之五以上的野生水禽在此栖息度过终生或者生活史中某一阶段的湿地", "定期栖息某一依赖湿地的非鸟类动物物种或者亚种的个体数量占全球该种群数量的千分之五以上的湿地"⟩
theorem rule_34bc449f8e32_13 (e : Evidence) (i : Position) :
    review check_34bc449f8e32_13 e i = .listed ↔
    e.applies check_34bc449f8e32_13 i (words check_34bc449f8e32_13 i) = .yes ∧
    e.fact check_34bc449f8e32_13 i (words check_34bc449f8e32_13 i) = .yes :=
  positive_iff check_34bc449f8e32_13 e i
example : tests check_34bc449f8e32_13 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省物业管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb546018a219067b70d82
原文节选
第六十条（节选）　发生以下危及房屋使用安全或者公共安全的紧急情况时，物业服务企业应当及时通知业主委员会、临时物业管理委员会或者相关业主，并立即组织维修、更新或者采取应急防范措施：（一）共有用房及共用部位屋顶、外墙出现严重渗漏；（二）电梯出现安全隐患或者出现故障无法正常运行；
按引导语核对前两项的归属
-/
def check_52156570acf2_60 : Rule :=
  ⟨"发生以下危及房屋使用安全或者公共安全的紧急情况时，物业服务企业应当及时通知业主委员会、临时物业管理委员会或者相关业主，并立即组织维修、更新或者采取应急防范措施", .member, "共有用房及共用部位屋顶、外墙出现严重渗漏", "电梯出现安全隐患或者出现故障无法正常运行"⟩
theorem rule_52156570acf2_60 (e : Evidence) (i : Position) :
    review check_52156570acf2_60 e i = .listed ↔
    e.applies check_52156570acf2_60 i (words check_52156570acf2_60 i) = .yes ∧
    e.fact check_52156570acf2_60 i (words check_52156570acf2_60 i) = .yes :=
  positive_iff check_52156570acf2_60 e i
example : tests check_52156570acf2_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省生态公益林条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178fd1d52474cf0
原文节选
第三十二条（节选）　森林生态效益补偿资金的补偿对象是生态公益林的所有者、承包者或者经营者：（一）生态公益林未发包和流转的，补偿对象是农村集体经济组织或者国有、集体林（农）场；（二）依据《中华人民共和国农村土地承包法》承包生态公益林的，补偿对象是承包者；
按引导语核对前两项的归属
-/
def check_f4396bc09c9d_32 : Rule :=
  ⟨"森林生态效益补偿资金的补偿对象是生态公益林的所有者、承包者或者经营者", .member, "生态公益林未发包和流转的，补偿对象是农村集体经济组织或者国有、集体林（农）场", "依据《中华人民共和国农村土地承包法》承包生态公益林的，补偿对象是承包者"⟩
theorem rule_f4396bc09c9d_32 (e : Evidence) (i : Position) :
    review check_f4396bc09c9d_32 e i = .listed ↔
    e.applies check_f4396bc09c9d_32 i (words check_f4396bc09c9d_32 i) = .yes ∧
    e.fact check_f4396bc09c9d_32 i (words check_f4396bc09c9d_32 i) = .yes :=
  positive_iff check_f4396bc09c9d_32 e i
example : tests check_f4396bc09c9d_32 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省生态环境保护条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a046b7e9566ac5
原文节选
第六十九条（节选）　本条例下列用语的含义是：（一）“午间”是指十二时至十四时三十分期间；“夜间”是指二十二时至次日六时期间。（二）“噪声敏感建筑物”是指用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等需要保持安静的建筑物。
按引导语核对前两项的归属
-/
def check_476cf185ee3b_69 : Rule :=
  ⟨"本条例下列用语的含义是", .member, "“午间”是指十二时至十四时三十分期间；“夜间”是指二十二时至次日六时期间", "“噪声敏感建筑物”是指用于居住、科学研究、医疗卫生、文化教育、机关团体办公、社会福利等需要保持安静的建筑物"⟩
theorem rule_476cf185ee3b_69 (e : Evidence) (i : Position) :
    review check_476cf185ee3b_69 e i = .listed ↔
    e.applies check_476cf185ee3b_69 i (words check_476cf185ee3b_69 i) = .yes ∧
    e.fact check_476cf185ee3b_69 i (words check_476cf185ee3b_69 i) = .yes :=
  positive_iff check_476cf185ee3b_69 e i
example : tests check_476cf185ee3b_69 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省电力设施建设保护和供用电秩序维护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127ff877c40c2
原文节选
第四十四条（节选）　窃电量按照下列方法之一计算确定：(一)接入电源设备的额定容量乘以实际窃电时间；(二)按照用电信息采集设备所采集的用电信息计算；
按引导语核对前两项的归属
-/
def check_e3195043a382_44 : Rule :=
  ⟨"窃电量按照下列方法之一计算确定", .member, "接入电源设备的额定容量乘以实际窃电时间", "按照用电信息采集设备所采集的用电信息计算"⟩
theorem rule_e3195043a382_44 (e : Evidence) (i : Position) :
    review check_e3195043a382_44 e i = .listed ↔
    e.applies check_e3195043a382_44 i (words check_e3195043a382_44 i) = .yes ∧
    e.fact check_e3195043a382_44 i (words check_e3195043a382_44 i) = .yes :=
  positive_iff check_e3195043a382_44 e i
example : tests check_e3195043a382_44 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a04272295553e9
原文节选
第二十九条（节选）　严重失信行为限于下列行为：（一）严重危害人民群众身体健康和生命安全的；（二）严重破坏市场公平竞争秩序和社会正常秩序的；
按引导语核对前两项的归属
-/
def check_57dff31da651_29 : Rule :=
  ⟨"严重失信行为限于下列行为", .member, "严重危害人民群众身体健康和生命安全的", "严重破坏市场公平竞争秩序和社会正常秩序的"⟩
theorem rule_57dff31da651_29 (e : Evidence) (i : Position) :
    review check_57dff31da651_29 e i = .listed ↔
    e.applies check_57dff31da651_29 i (words check_57dff31da651_29 i) = .yes ∧
    e.fact check_57dff31da651_29 i (words check_57dff31da651_29 i) = .yes :=
  positive_iff check_57dff31da651_29 e i
example : tests check_57dff31da651_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省红十字会条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d017443d41e0804b8
原文节选
第二十五条（节选）　自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任：（一）冒用、滥用、篡改红十字标志和名称的；（二）利用红十字标志和名称或者容易导致混淆的标志和名称牟利的；
按引导语核对前两项的归属
-/
def check_73a95ddf73e6_25 : Rule :=
  ⟨"自然人、法人或者其他组织有下列情形之一，造成损害的，依法承担民事责任；构成违反治安管理行为的，依法给予治安管理处罚；构成犯罪的，依法追究刑事责任", .member, "冒用、滥用、篡改红十字标志和名称的", "利用红十字标志和名称或者容易导致混淆的标志和名称牟利的"⟩
theorem rule_73a95ddf73e6_25 (e : Evidence) (i : Position) :
    review check_73a95ddf73e6_25 e i = .listed ↔
    e.applies check_73a95ddf73e6_25 i (words check_73a95ddf73e6_25 i) = .yes ∧
    e.fact check_73a95ddf73e6_25 i (words check_73a95ddf73e6_25 i) = .yes :=
  positive_iff check_73a95ddf73e6_25 e i
example : tests check_73a95ddf73e6_25 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省红色文化遗存保护条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f7018529f0d12d6c6c
原文节选
第十二条（节选）　申请红色文化遗存认定应当提交下列材料：（一）申请报告。包括名称、类型、详细地点或者来源、保护责任人；（二）所有权人同意申报的材料；
按引导语核对前两项义务
-/
def check_3e274fecfd86_12 : Rule :=
  ⟨"申请红色文化遗存认定应当提交下列材料", .must, "申请报告。包括名称、类型、详细地点或者来源、保护责任人", "所有权人同意申报的材料"⟩
theorem rule_3e274fecfd86_12 (e : Evidence) (i : Position) :
    review check_3e274fecfd86_12 e i = .fulfilled ↔
    e.applies check_3e274fecfd86_12 i (words check_3e274fecfd86_12 i) = .yes ∧
    e.fact check_3e274fecfd86_12 i (words check_3e274fecfd86_12 i) = .yes :=
  positive_iff check_3e274fecfd86_12 e i
example : tests check_3e274fecfd86_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《福建省航道条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127fd82033e83
原文节选
第三十一条（节选）　航道建设、养护和管理资金来源：(一)县级以上地方人民政府财政拨款；(二)国家专项资金和省人民政府行业管理资金。
按引导语核对前两项的归属
-/
def check_8279be21f511_31 : Rule :=
  ⟨"航道建设、养护和管理资金来源", .member, "县级以上地方人民政府财政拨款", "国家专项资金和省人民政府行业管理资金"⟩
theorem rule_8279be21f511_31 (e : Evidence) (i : Position) :
    review check_8279be21f511_31 e i = .listed ↔
    e.applies check_8279be21f511_31 i (words check_8279be21f511_31 i) = .yes ∧
    e.fact check_8279be21f511_31 i (words check_8279be21f511_31 i) = .yes :=
  positive_iff check_8279be21f511_31 e i
example : tests check_8279be21f511_31 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第八条（节选）　设立行政事业性收费项目应当具有以下依据之一：（一）法律；（二）行政法规及国务院发布的规定；
按引导语核对前两项的归属
-/
def check_f3d71c1a3787_8 : Rule :=
  ⟨"设立行政事业性收费项目应当具有以下依据之一", .member, "法律", "行政法规及国务院发布的规定"⟩
theorem rule_f3d71c1a3787_8 (e : Evidence) (i : Position) :
    review check_f3d71c1a3787_8 e i = .listed ↔
    e.applies check_f3d71c1a3787_8 i (words check_f3d71c1a3787_8 i) = .yes ∧
    e.fact check_f3d71c1a3787_8 i (words check_f3d71c1a3787_8 i) = .yes :=
  positive_iff check_f3d71c1a3787_8 e i
example : tests check_f3d71c1a3787_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612827c4846a89
原文节选
第十一条（节选）　行政事业性收费标准依据收费性质分类核定，核定前应当开展成本监审或者成本调查：（一）管理类，按照补偿成本的原则，根据实施该项管理的合理费用开支与经费来源情况核定；（二）资源环境类，按照补偿环境污染治理和生态环境修复成本，并逐步使污染损坏环境承担支出高于主动治理成本的原则核定；
按引导语核对前两项的归属
-/
def check_f3d71c1a3787_11 : Rule :=
  ⟨"行政事业性收费标准依据收费性质分类核定，核定前应当开展成本监审或者成本调查", .member, "管理类，按照补偿成本的原则，根据实施该项管理的合理费用开支与经费来源情况核定", "资源环境类，按照补偿环境污染治理和生态环境修复成本，并逐步使污染损坏环境承担支出高于主动治理成本的原则核定"⟩
theorem rule_f3d71c1a3787_11 (e : Evidence) (i : Position) :
    review check_f3d71c1a3787_11 e i = .listed ↔
    e.applies check_f3d71c1a3787_11 i (words check_f3d71c1a3787_11 i) = .yes ∧
    e.fact check_f3d71c1a3787_11 i (words check_f3d71c1a3787_11 i) = .yes :=
  positive_iff check_f3d71c1a3787_11 e i
example : tests check_f3d71c1a3787_11 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省行政执法条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016c73cd96ca07b9
原文节选
第五十四条（节选）　下列材料不得作为行政执法决定的依据：（一）违反法定程序收集的；（二）以非法偷拍、偷录、窃听等手段获取侵害他人合法权益取得的；
按引导语核对前两项禁止事项
-/
def check_10af3cef6da8_54 : Rule :=
  ⟨"下列材料不得作为行政执法决定的依据", .ban, "违反法定程序收集的", "以非法偷拍、偷录、窃听等手段获取侵害他人合法权益取得的"⟩
theorem rule_10af3cef6da8_54 (e : Evidence) (i : Position) :
    review check_10af3cef6da8_54 e i = .prohibited ↔
    e.applies check_10af3cef6da8_54 i (words check_10af3cef6da8_54 i) = .yes ∧
    e.fact check_10af3cef6da8_54 i (words check_10af3cef6da8_54 i) = .yes :=
  positive_iff check_10af3cef6da8_54 e i
example : tests check_10af3cef6da8_54 =
    [.prohibited, .clear, .clear, .prohibited, .pending, .prohibited, .prohibited, .pending,
     .outside, .clear, .clear, .outside, .pending, .clear, .clear, .pending] := by rfl

/- 《福建省行政监察案件移送规定》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016a9f94aeab0a97
原文节选
第九条（节选）　行政监察机关受理的行政违纪案件，经审查认为依法应追究刑事责任的，应根据《中华人民共和国刑事诉讼法》规定将下列材料移送有管辖权的司法机关：（一）移送案件通知书；（二）证据材料；
按引导语核对前两项的归属
-/
def check_8651ef4bffe6_9 : Rule :=
  ⟨"行政监察机关受理的行政违纪案件，经审查认为依法应追究刑事责任的，应根据《中华人民共和国刑事诉讼法》规定将下列材料移送有管辖权的司法机关", .member, "移送案件通知书", "证据材料"⟩
theorem rule_8651ef4bffe6_9 (e : Evidence) (i : Position) :
    review check_8651ef4bffe6_9 e i = .listed ↔
    e.applies check_8651ef4bffe6_9 i (words check_8651ef4bffe6_9 i) = .yes ∧
    e.fact check_8651ef4bffe6_9 i (words check_8651ef4bffe6_9 i) = .yes :=
  positive_iff check_8651ef4bffe6_9 e i
example : tests check_8651ef4bffe6_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第六十七条（节选）　违反本条例的规定，道路旅客运输站（场）经营者有下列情形之一的，由县级以上道路运输管理机构责令改正，处三千元罚款；有违法所得的，没收违法所得：（一）未按照规定为合法进站（场）的客运车辆合理安排发车时间，公平售票的；（二）擅自接纳未经批准进站（场）营运的车辆在站（场）内从事经营活动的；
按引导语核对前两项的归属
-/
def check_5a4237eca946_67 : Rule :=
  ⟨"违反本条例的规定，道路旅客运输站（场）经营者有下列情形之一的，由县级以上道路运输管理机构责令改正，处三千元罚款；有违法所得的，没收违法所得", .member, "未按照规定为合法进站（场）的客运车辆合理安排发车时间，公平售票的", "擅自接纳未经批准进站（场）营运的车辆在站（场）内从事经营活动的"⟩
theorem rule_5a4237eca946_67 (e : Evidence) (i : Position) :
    review check_5a4237eca946_67 e i = .listed ↔
    e.applies check_5a4237eca946_67 i (words check_5a4237eca946_67 i) = .yes ∧
    e.fact check_5a4237eca946_67 i (words check_5a4237eca946_67 i) = .yes :=
  positive_iff check_5a4237eca946_67 e i
example : tests check_5a4237eca946_67 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省道路运输条例》
https://flk.npc.gov.cn/detail?id=ff808181927f1276019666479cfe74e9
原文节选
第六十九条（节选）　违反本条例的规定，机动车维修经营者有下列情形之一的，由县级以上道路运输管理机构责令改正，按照下列规定处罚；有违法所得的，没收违法所得：（一）未按照有关技术标准和工艺规范维修车辆的，处一千元以上三千元以下罚款；（二）未按照规定建立维修配件采购登记台帐、机动车维修档案的，处一千元以上三千元以下罚款。
按引导语核对前两项的归属
-/
def check_5a4237eca946_69 : Rule :=
  ⟨"违反本条例的规定，机动车维修经营者有下列情形之一的，由县级以上道路运输管理机构责令改正，按照下列规定处罚；有违法所得的，没收违法所得", .member, "未按照有关技术标准和工艺规范维修车辆的，处一千元以上三千元以下罚款", "未按照规定建立维修配件采购登记台帐、机动车维修档案的，处一千元以上三千元以下罚款"⟩
theorem rule_5a4237eca946_69 (e : Evidence) (i : Position) :
    review check_5a4237eca946_69 e i = .listed ↔
    e.applies check_5a4237eca946_69 i (words check_5a4237eca946_69 i) = .yes ∧
    e.fact check_5a4237eca946_69 i (words check_5a4237eca946_69 i) = .yes :=
  positive_iff check_5a4237eca946_69 e i
example : tests check_5a4237eca946_69 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省闽江、九龙江流域保护管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819150444501916a66e8e439bc
原文节选
第六十条（节选）　本条例下列用语的含义：（一）本条例所称闽江流域，是指由闽江干流、支流和湖泊形成的集水区域所涉及的龙岩、三明、南平、宁德、泉州、莆田、福州的相关县级行政区域。闽江干流是指闽江延平延福门至闽江马尾入海河口，流经南平、三明、宁德、福州的闽江主河段；闽江支流是指直接或者间接流入闽江干流的河流。（二）本条例所称九龙江流域，是指由九龙江干流、支流和湖泊形成的集水区域所涉及的龙岩、三明、漳州、泉州、厦门的相关县级行政区域。
按引导语核对前两项的归属
-/
def check_c69bb6a47609_60 : Rule :=
  ⟨"本条例下列用语的含义", .member, "本条例所称闽江流域，是指由闽江干流、支流和湖泊形成的集水区域所涉及的龙岩、三明、南平、宁德、泉州、莆田、福州的相关县级行政区域。闽江干流是指闽江延平延福门至闽江马尾入海河口，流经南平、三明、宁德、福州的闽江主河段；闽江支流是指直接或者间接流入闽江干流的河流", "本条例所称九龙江流域，是指由九龙江干流、支流和湖泊形成的集水区域所涉及的龙岩、三明、漳州、泉州、厦门的相关县级行政区域"⟩
theorem rule_c69bb6a47609_60 (e : Evidence) (i : Position) :
    review check_c69bb6a47609_60 e i = .listed ↔
    e.applies check_c69bb6a47609_60 i (words check_c69bb6a47609_60 i) = .yes ∧
    e.fact check_c69bb6a47609_60 i (words check_c69bb6a47609_60 i) = .yes :=
  positive_iff check_c69bb6a47609_60 e i
example : tests check_c69bb6a47609_60 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《福建省防洪条例》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1bedf4690cd9
原文节选
第五十条（节选）　县级以上地方人民政府水行政主管部门或者其他有关部门以及水库、水电站等水工程管理单位有下列情形之一的，负有责任的主管人员或者其他直接责任人员由其所在单位或者有关行政主管部门依法给予行政处分；构成犯罪的，依法追究刑事责任：（一）拒不执行防御洪水方案、防御台风方案、防汛抢险指令、汛期调度运用计划等；（二）在本条例规定的地质灾害危险区内随意规划或者擅自批准建设项目；
按引导语核对前两项的归属
-/
def check_f0948cd3f72e_50 : Rule :=
  ⟨"县级以上地方人民政府水行政主管部门或者其他有关部门以及水库、水电站等水工程管理单位有下列情形之一的，负有责任的主管人员或者其他直接责任人员由其所在单位或者有关行政主管部门依法给予行政处分；构成犯罪的，依法追究刑事责任", .member, "拒不执行防御洪水方案、防御台风方案、防汛抢险指令、汛期调度运用计划等", "在本条例规定的地质灾害危险区内随意规划或者擅自批准建设项目"⟩
theorem rule_f0948cd3f72e_50 (e : Evidence) (i : Position) :
    review check_f0948cd3f72e_50 e i = .listed ↔
    e.applies check_f0948cd3f72e_50 i (words check_f0948cd3f72e_50 i) = .yes ∧
    e.fact check_f0948cd3f72e_50 i (words check_f0948cd3f72e_50 i) = .yes :=
  positive_iff check_f0948cd3f72e_50 e i
example : tests check_f0948cd3f72e_50 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
