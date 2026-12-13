import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《广西壮族自治区企业民主管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127f3b71c33b7
原文节选
第四十八条（节选）　职工监事履行下列职责：（一）参与检查公司对涉及职工切身利益的法律、法规和公司规章制度的贯彻执行情况；（二）定期监督检查公司对职工各项保险基金、工会经费的提取缴纳情况和职工工资、福利、劳动保护、安全生产、社会保险等制度的执行情况；
列举前两项归类核对
-/
def check_b25e711425e5_48 : Rule :=
  ⟨"职工监事履行下列职责", .member, "参与检查公司对涉及职工切身利益的法律、法规和公司规章制度的贯彻执行情况", "定期监督检查公司对职工各项保险基金、工会经费的提取缴纳情况和职工工资、福利、劳动保护、安全生产、社会保险等制度的执行情况"⟩
theorem rule_b25e711425e5_48 (e : Evidence) (i : Position) :
    review check_b25e711425e5_48 e i = .listed ↔
    e.applies check_b25e711425e5_48 i (words check_b25e711425e5_48 i) = .yes ∧
    e.fact check_b25e711425e5_48 i (words check_b25e711425e5_48 i) = .yes :=
  positive_iff check_b25e711425e5_48 e i
example : tests check_b25e711425e5_48 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区地质环境保护条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193d3e265e047a5
原文节选
第十二条（节选）　采矿权人在采矿过程中，应当履行下列地质环境治理责任：（一）整治被破坏的土地、河道、航道，使之能够种植、养殖、行洪、通航或者可供其他利用；（二）整修露天采矿的边坡、断面并种草植树，使之与周围环境相协调；
列举前两项分别核对
-/
def check_092116ffa523_12 : Rule :=
  ⟨"采矿权人在采矿过程中，应当履行下列地质环境治理责任", .must, "整治被破坏的土地、河道、航道，使之能够种植、养殖、行洪、通航或者可供其他利用", "整修露天采矿的边坡、断面并种草植树，使之与周围环境相协调"⟩
theorem rule_092116ffa523_12 (e : Evidence) (i : Position) :
    review check_092116ffa523_12 e i = .fulfilled ↔
    e.applies check_092116ffa523_12 i (words check_092116ffa523_12 i) = .yes ∧
    e.fact check_092116ffa523_12 i (words check_092116ffa523_12 i) = .yes :=
  positive_iff check_092116ffa523_12 e i
example : tests check_092116ffa523_12 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区实施《中华人民共和国未成年人保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288f0055454c
原文节选
第五条（节选）　未成年人保护委员会的主要职责是：（一）拟定未成年人保护工作发展规划和年度工作计划，经批准后组织实施；（二）指导、协调有关部门宣传贯彻未成年人保护的法律、法规和政策，并对实施情况进行监督检查；
列举前两项归类核对
-/
def check_8874921c0d76_5 : Rule :=
  ⟨"未成年人保护委员会的主要职责是", .member, "拟定未成年人保护工作发展规划和年度工作计划，经批准后组织实施", "指导、协调有关部门宣传贯彻未成年人保护的法律、法规和政策，并对实施情况进行监督检查"⟩
theorem rule_8874921c0d76_5 (e : Evidence) (i : Position) :
    review check_8874921c0d76_5 e i = .listed ↔
    e.applies check_8874921c0d76_5 i (words check_8874921c0d76_5 i) = .yes ∧
    e.fact check_8874921c0d76_5 i (words check_8874921c0d76_5 i) = .yes :=
  positive_iff check_8874921c0d76_5 e i
example : tests check_8874921c0d76_5 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区建设工程质量管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb5424c0124ce
原文节选
第二十七条（节选）　工程竣工验收必须具备下列条件：（一）完成工程设计和合同约定的各项内容；（二）施工单位在工程完工后对工程质量进行了检查，确认工程质量符合有关法律、法规和工程建设强制性标准，符合设计文件及合同要求，并提出工程竣工报告；
列举前两项分别核对
-/
def check_e8d6f1c2289c_27 : Rule :=
  ⟨"工程竣工验收必须具备下列条件", .must, "完成工程设计和合同约定的各项内容", "施工单位在工程完工后对工程质量进行了检查，确认工程质量符合有关法律、法规和工程建设强制性标准，符合设计文件及合同要求，并提出工程竣工报告"⟩
theorem rule_e8d6f1c2289c_27 (e : Evidence) (i : Position) :
    review check_e8d6f1c2289c_27 e i = .fulfilled ↔
    e.applies check_e8d6f1c2289c_27 i (words check_e8d6f1c2289c_27 i) = .yes ∧
    e.fact check_e8d6f1c2289c_27 i (words check_e8d6f1c2289c_27 i) = .yes :=
  positive_iff check_e8d6f1c2289c_27 e i
example : tests check_e8d6f1c2289c_27 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区志愿服务条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174442ee98304e7
原文节选
第十四条（节选）　志愿者应当履行下列义务：（一）遵守法律法规，遵守志愿服务组织的章程和管理制度；（二）维护志愿者和志愿服务组织的形象和声誉,传播志愿服务理念；
列举前两项分别核对
-/
def check_36cb7aec25a5_14 : Rule :=
  ⟨"志愿者应当履行下列义务", .must, "遵守法律法规，遵守志愿服务组织的章程和管理制度", "维护志愿者和志愿服务组织的形象和声誉,传播志愿服务理念"⟩
theorem rule_36cb7aec25a5_14 (e : Evidence) (i : Position) :
    review check_36cb7aec25a5_14 e i = .fulfilled ↔
    e.applies check_36cb7aec25a5_14 i (words check_36cb7aec25a5_14 i) = .yes ∧
    e.fact check_36cb7aec25a5_14 i (words check_36cb7aec25a5_14 i) = .yes :=
  positive_iff check_36cb7aec25a5_14 e i
example : tests check_36cb7aec25a5_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区无线电管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818a1cb709018a3a49eade0769
原文节选
第十九条（节选）　备案信息包括：（一）销售者的名称、统一社会信用代码、联系方式；（二）实体经营场所地址或者网络销售平台名称和网址；
列举前两项归类核对
-/
def check_1b91ffc9bf2c_19 : Rule :=
  ⟨"备案信息包括", .member, "销售者的名称、统一社会信用代码、联系方式", "实体经营场所地址或者网络销售平台名称和网址"⟩
theorem rule_1b91ffc9bf2c_19 (e : Evidence) (i : Position) :
    review check_1b91ffc9bf2c_19 e i = .listed ↔
    e.applies check_1b91ffc9bf2c_19 i (words check_1b91ffc9bf2c_19 i) = .yes ∧
    e.fact check_1b91ffc9bf2c_19 i (words check_1b91ffc9bf2c_19 i) = .yes :=
  positive_iff check_1b91ffc9bf2c_19 e i
example : tests check_1b91ffc9bf2c_19 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区村民委员会选举办法》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f396019d47ec9a474bc1
原文节选
第十八条（节选）　村民选举委员会应当在投票前做好下列工作：（一）核准参加选举的人数；（二）在选举日前三日公布选举日投票的具体时间、地点和投票方式；
列举前两项分别核对
-/
def check_94fa0fd9c1e6_18 : Rule :=
  ⟨"村民选举委员会应当在投票前做好下列工作", .must, "核准参加选举的人数", "在选举日前三日公布选举日投票的具体时间、地点和投票方式"⟩
theorem rule_94fa0fd9c1e6_18 (e : Evidence) (i : Position) :
    review check_94fa0fd9c1e6_18 e i = .fulfilled ↔
    e.applies check_94fa0fd9c1e6_18 i (words check_94fa0fd9c1e6_18 i) = .yes ∧
    e.fact check_94fa0fd9c1e6_18 i (words check_94fa0fd9c1e6_18 i) = .yes :=
  positive_iff check_94fa0fd9c1e6_18 e i
example : tests check_94fa0fd9c1e6_18 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区燃气管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b074bbfd737c8
原文节选
第二十条（节选）　管道燃气特许经营协议应当包括以下内容：（一）特许经营的内容、区域以及期限；（二）所提供产品或者服务的质量和标准；
列举前两项分别核对
-/
def check_b298f7706940_20 : Rule :=
  ⟨"管道燃气特许经营协议应当包括以下内容", .must, "特许经营的内容、区域以及期限", "所提供产品或者服务的质量和标准"⟩
theorem rule_b298f7706940_20 (e : Evidence) (i : Position) :
    review check_b298f7706940_20 e i = .fulfilled ↔
    e.applies check_b298f7706940_20 i (words check_b298f7706940_20 i) = .yes ∧
    e.fact check_b298f7706940_20 i (words check_b298f7706940_20 i) = .yes :=
  positive_iff check_b298f7706940_20 e i
example : tests check_b298f7706940_20 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区税收保障条例》
https://flk.npc.gov.cn/detail?id=ff8081818e750aac018ef59fabc83660
原文节选
第十四条（节选）　有关国家机关应当履行下列税收协助义务：（一）向税务机关提供掌握的与税收征收管理有关的信息；（二）配合税务机关进行税源管控，防止税收流失；
列举前两项分别核对
-/
def check_7fee84fa050b_14 : Rule :=
  ⟨"有关国家机关应当履行下列税收协助义务", .must, "向税务机关提供掌握的与税收征收管理有关的信息", "配合税务机关进行税源管控，防止税收流失"⟩
theorem rule_7fee84fa050b_14 (e : Evidence) (i : Position) :
    review check_7fee84fa050b_14 e i = .fulfilled ↔
    e.applies check_7fee84fa050b_14 i (words check_7fee84fa050b_14 i) = .yes ∧
    e.fact check_7fee84fa050b_14 i (words check_7fee84fa050b_14 i) = .yes :=
  positive_iff check_7fee84fa050b_14 e i
example : tests check_7fee84fa050b_14 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区统计监督检查条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016eb501e2f61f77
原文节选
第八条（节选）　统计检查机构的职责是：（一）检查统计法律、法规的实施情况，揭发、检举、处理统计违法行为；（二）受理群众对统计违法行为的检举和控告；
列举前两项归类核对
-/
def check_a95482820f0a_8 : Rule :=
  ⟨"统计检查机构的职责是", .member, "检查统计法律、法规的实施情况，揭发、检举、处理统计违法行为", "受理群众对统计违法行为的检举和控告"⟩
theorem rule_a95482820f0a_8 (e : Evidence) (i : Position) :
    review check_a95482820f0a_8 e i = .listed ↔
    e.applies check_a95482820f0a_8 i (words check_a95482820f0a_8 i) = .yes ∧
    e.fact check_a95482820f0a_8 i (words check_a95482820f0a_8 i) = .yes :=
  positive_iff check_a95482820f0a_8 e i
example : tests check_a95482820f0a_8 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区著作权管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612857d4281725
原文节选
第二十一条（节选）　被侵权人、利害关系人要求著作权行政管理部门查处侵犯著作权的行为的，应当提交书面申请，申请书应当包括下列内容或者材料：（一）当事人的姓名、职业和地址，法人或者非法人单位的名称、地址和法定代表人或者主要负责人的姓名以及职务；（二）权利证明材料和被侵权的作品原件或者复制品；
列举前两项分别核对
-/
def check_efda952372af_21 : Rule :=
  ⟨"被侵权人、利害关系人要求著作权行政管理部门查处侵犯著作权的行为的，应当提交书面申请，申请书应当包括下列内容或者材料", .must, "当事人的姓名、职业和地址，法人或者非法人单位的名称、地址和法定代表人或者主要负责人的姓名以及职务", "权利证明材料和被侵权的作品原件或者复制品"⟩
theorem rule_efda952372af_21 (e : Evidence) (i : Position) :
    review check_efda952372af_21 e i = .fulfilled ↔
    e.applies check_efda952372af_21 i (words check_efda952372af_21 i) = .yes ∧
    e.fact check_efda952372af_21 i (words check_efda952372af_21 i) = .yes :=
  positive_iff check_efda952372af_21 e i
example : tests check_efda952372af_21 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

/- 《广西壮族自治区预防和查处窃电行为条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161284a8fef0970
原文节选
第七条（节选）　本条例所称窃电行为包括：（一）擅自在供电企业的供用电设施上接线用电；（二）绕越供电企业的用电计量装置用电；
列举前两项归类核对
-/
def check_e38e2c5daf31_7 : Rule :=
  ⟨"本条例所称窃电行为包括", .member, "擅自在供电企业的供用电设施上接线用电", "绕越供电企业的用电计量装置用电"⟩
theorem rule_e38e2c5daf31_7 (e : Evidence) (i : Position) :
    review check_e38e2c5daf31_7 e i = .listed ↔
    e.applies check_e38e2c5daf31_7 i (words check_e38e2c5daf31_7 i) = .yes ∧
    e.fact check_e38e2c5daf31_7 i (words check_e38e2c5daf31_7 i) = .yes :=
  positive_iff check_e38e2c5daf31_7 e i
example : tests check_e38e2c5daf31_7 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《广西壮族自治区预防未成年人犯罪条例》
https://flk.npc.gov.cn/detail?id=ff80818179faa403017a17666aa50f60
原文节选
第五条（节选）　各级人民政府预防未成年人犯罪工作应当履行下列职责：（一）制定预防未成年人犯罪综合治理方案、预防未成年人犯罪工作中长期规划和年度计划；（二）组织协调政府相关部门、人民团体和社会组织开展预防未成年人犯罪工作，建立预防未成年人犯罪工作统筹协调机制，健全未成年人教育引导和权益保障机制；
列举前两项分别核对
-/
def check_7fb4ee274020_5 : Rule :=
  ⟨"各级人民政府预防未成年人犯罪工作应当履行下列职责", .must, "制定预防未成年人犯罪综合治理方案、预防未成年人犯罪工作中长期规划和年度计划", "组织协调政府相关部门、人民团体和社会组织开展预防未成年人犯罪工作，建立预防未成年人犯罪工作统筹协调机制，健全未成年人教育引导和权益保障机制"⟩
theorem rule_7fb4ee274020_5 (e : Evidence) (i : Position) :
    review check_7fb4ee274020_5 e i = .fulfilled ↔
    e.applies check_7fb4ee274020_5 i (words check_7fb4ee274020_5 i) = .yes ∧
    e.fact check_7fb4ee274020_5 i (words check_7fb4ee274020_5 i) = .yes :=
  positive_iff check_7fb4ee274020_5 e i
example : tests check_7fb4ee274020_5 =
    [.fulfilled, .missing, .missing, .fulfilled, .pending, .fulfilled, .fulfilled, .pending,
     .outside, .missing, .missing, .outside, .pending, .missing, .missing, .pending] := by rfl

end LocalLaw.Supplement
