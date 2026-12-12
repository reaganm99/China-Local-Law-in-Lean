import LocalLaw.Reach

/- 对所引分句核对一组有限的主体记录。Rule 四项为主体范围、原文主体、行为和是否禁止。
publicActors 逐一核对单位与个人。localLevels 只对本条涉及的乡、县、地、省级政府或其有关部门核对。
countyUp 从县级起，prefectureUp 从设区的市级起。townAndStreet 和 committees 分别核对两类基层主体。
每次按原文选择主体身份。同一机关作为单位时应按单位输入，按层级核对时输入所属层级。
适用地域、机关职能、明确主体资格、行为细节和例外均须结合全文核实。层级本身不代表机关有权管辖。
结果仅涉及提交的记录。缺失证据保留为待核，空清单不视为履行。自动节选，尚未逐条人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.Reach

/- 《《湖南省实施<中华人民共和国种子法>办法》》
https://flk.npc.gov.cn/detail?id=2c90e5b96c128b4c016df6bde4114de1
原文节选
第十七条（节选）　县级以上人民政府农业农村、林业主管部门应当建立投诉举报制度，公开投诉举报联系方式，依法查处种子违法行为。
县级以上职责
-/
def check_9e61bd5e16bb_17 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业主管部门", "建立投诉举报制度，公开投诉举报联系方式，依法查处种子违法行为", false⟩
theorem rule_9e61bd5e16bb_17 (xs : List Entry) :
    review check_9e61bd5e16bb_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9e61bd5e16bb_17 x :=
  witness _ _
example : tests check_9e61bd5e16bb_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第十条（节选）　任何单位和个人不得聘用无适任证书或者其他适任证件的人员担任船员职务。
普遍禁止
-/
def check_2916068213cd_10 : Rule := ⟨.publicActors, "任何单位和个人", "聘用无适任证书或者其他适任证件的人员担任船员职务", true⟩
theorem rule_2916068213cd_10 (xs : List Entry) :
    review check_2916068213cd_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2916068213cd_10 x :=
  witness _ _
example : tests check_2916068213cd_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第十二条（节选）　任何单位和个人不得在渡口水域保护范围内从事游泳、采砂、装卸、锚泊、养殖、捕捞、垂钓以及其他影响渡运安全的活动。
普遍禁止
-/
def check_2916068213cd_12 : Rule := ⟨.publicActors, "任何单位和个人", "在渡口水域保护范围内从事游泳、采砂、装卸、锚泊、养殖、捕捞、垂钓以及其他影响渡运安全的活动", true⟩
theorem rule_2916068213cd_12 (xs : List Entry) :
    review check_2916068213cd_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2916068213cd_12 x :=
  witness _ _
example : tests check_2916068213cd_12 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第二十五条（节选）　乡镇人民政府、街道办事处应当加强对农用船舶的监督管理。
乡镇和街道职责
-/
def check_2916068213cd_25 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对农用船舶的监督管理", false⟩
theorem rule_2916068213cd_25 (xs : List Entry) :
    review check_2916068213cd_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2916068213cd_25 x :=
  witness _ _
example : tests check_2916068213cd_25 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《《湖南省水上交通安全条例（通过稿）》》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828b67c6b83
原文节选
第三十八条（节选）　乡镇人民政府、街道办事处应当确定水上交通安全管理的专门人员，定期对渡口渡船签单发航制度的实施情况进行检查，落实水上交通安全隐患的防范和整改措施。
乡镇和街道职责
-/
def check_2916068213cd_38 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "确定水上交通安全管理的专门人员，定期对渡口渡船签单发航制度的实施情况进行检查，落实水上交通安全隐患的防范和整改措施", false⟩
theorem rule_2916068213cd_38 (xs : List Entry) :
    review check_2916068213cd_38 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2916068213cd_38 x :=
  witness _ _
example : tests check_2916068213cd_38 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省中小学校幼儿园规划建设条例》
https://flk.npc.gov.cn/detail?id=ff8081817f3b9178017f909e0d906182
原文节选
第十三条（节选）　任何单位和个人不得侵占、截留或者挪用中小学校、幼儿园建设资金。
普遍禁止
-/
def check_a8312104dc2c_13 : Rule := ⟨.publicActors, "任何单位和个人", "侵占、截留或者挪用中小学校、幼儿园建设资金", true⟩
theorem rule_a8312104dc2c_13 (xs : List Entry) :
    review check_a8312104dc2c_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a8312104dc2c_13 x :=
  witness _ _
example : tests check_a8312104dc2c_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省乡村公路条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281f923e610b
原文节选
第十五条（节选）　任何单位和个人不得截留、侵占和挪用。
普遍禁止
-/
def check_d40ee9839b61_15 : Rule := ⟨.publicActors, "任何单位和个人", "截留、侵占和挪用", true⟩
theorem rule_d40ee9839b61_15 (xs : List Entry) :
    review check_d40ee9839b61_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d40ee9839b61_15 x :=
  witness _ _
example : tests check_d40ee9839b61_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26412794c91
原文节选
第十三条（节选）　县级以上人民政府应当按照重心下移、权责一致原则，坚持赋能与减负相结合，依法赋予乡镇人民政府相应审批服务执法等权限，建立乡镇人民政府权力清单、责任清单和服务清单，扩大乡镇人民政府在农业发展、农村经营管理、规划建设管理、安全生产、生态环境、公共安全、防灾减灾、帮扶济困等方面的服务管理权限。
县级以上职责
-/
def check_6454d1955f5a_13 : Rule := ⟨.countyUp, "县级以上人民政府", "按照重心下移、权责一致原则，坚持赋能与减负相结合，依法赋予乡镇人民政府相应审批服务执法等权限，建立乡镇人民政府权力清单、责任清单和服务清单，扩大乡镇人民政府在农业发展、农村经营管理、规划建设管理、安全生产、生态环境、公共安全、防灾减灾、帮扶济困等方面的服务管理权限", false⟩
theorem rule_6454d1955f5a_13 (xs : List Entry) :
    review check_6454d1955f5a_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6454d1955f5a_13 x :=
  witness _ _
example : tests check_6454d1955f5a_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26412794c91
原文节选
第十九条（节选）　县级以上人民政府应当建立乡村振兴人才绿色通道，为乡村振兴人才的落户、生活居留、子女入学、社会保障等方面提供便利。
县级以上职责
-/
def check_6454d1955f5a_19 : Rule := ⟨.countyUp, "县级以上人民政府", "建立乡村振兴人才绿色通道，为乡村振兴人才的落户、生活居留、子女入学、社会保障等方面提供便利", false⟩
theorem rule_6454d1955f5a_19 (xs : List Entry) :
    review check_6454d1955f5a_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6454d1955f5a_19 x :=
  witness _ _
example : tests check_6454d1955f5a_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26412794c91
原文节选
第二十条（节选）　县级以上人民政府及其农业农村、林业、科技等部门应当加强农业科技创新中心、创新基地和创新联盟建设，完善现代农业科技创新体系和产业技术体系，提升科技基础能力、自主创新能力，支持建设智慧农业云平台和农业大数据平台，促进种业、农机装备、农业污染防治、乡村环境治理等重点领域的关键核心技术创新。
县级以上职责
-/
def check_6454d1955f5a_20 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、林业、科技等部门", "加强农业科技创新中心、创新基地和创新联盟建设，完善现代农业科技创新体系和产业技术体系，提升科技基础能力、自主创新能力，支持建设智慧农业云平台和农业大数据平台，促进种业、农机装备、农业污染防治、乡村环境治理等重点领域的关键核心技术创新", false⟩
theorem rule_6454d1955f5a_20 (xs : List Entry) :
    review check_6454d1955f5a_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6454d1955f5a_20 x :=
  witness _ _
example : tests check_6454d1955f5a_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省乡村振兴促进条例》
https://flk.npc.gov.cn/detail?id=ff808181927f12760193f26412794c91
原文节选
第二十一条（节选）　各级人民政府应当推进文化惠民工程，开展农村群众性文化体育、节日民俗等活动，支持创作反映农民生产生活和乡村振兴实践的优秀文艺作品，鼓励和引导社会力量参与乡村公共文化产品供给，满足村民基本文化需求。
各级职责
-/
def check_6454d1955f5a_21 : Rule := ⟨.localLevels, "各级人民政府", "推进文化惠民工程，开展农村群众性文化体育、节日民俗等活动，支持创作反映农民生产生活和乡村振兴实践的优秀文艺作品，鼓励和引导社会力量参与乡村公共文化产品供给，满足村民基本文化需求", false⟩
theorem rule_6454d1955f5a_21 (xs : List Entry) :
    review check_6454d1955f5a_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6454d1955f5a_21 x :=
  witness _ _
example : tests check_6454d1955f5a_21 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第五条（节选）　各级人民政府以及有关部门应当畅通常态化政企沟通联系渠道，建立定期与市场主体代表面对面协商沟通机制，并依法帮助其解决困难和问题。
各级职责
-/
def check_383ee5cc2574_5 : Rule := ⟨.localLevels, "各级人民政府以及有关部门", "畅通常态化政企沟通联系渠道，建立定期与市场主体代表面对面协商沟通机制，并依法帮助其解决困难和问题", false⟩
theorem rule_383ee5cc2574_5 (xs : List Entry) :
    review check_383ee5cc2574_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_383ee5cc2574_5 x :=
  witness _ _
example : tests check_383ee5cc2574_5 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第四十七条（节选）　县级以上人民政府、人民法院应当建立健全企业破产处置府院联动机制，统筹协调解决企业破产过程中涉及的职工安置、资产处置、信用修复、风险防范、注销登记、涉税事项处理等问题。
县级以上职责
-/
def check_383ee5cc2574_47 : Rule := ⟨.countyUp, "县级以上人民政府、人民法院", "建立健全企业破产处置府院联动机制，统筹协调解决企业破产过程中涉及的职工安置、资产处置、信用修复、风险防范、注销登记、涉税事项处理等问题", false⟩
theorem rule_383ee5cc2574_47 (xs : List Entry) :
    review check_383ee5cc2574_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_383ee5cc2574_47 x :=
  witness _ _
example : tests check_383ee5cc2574_47 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省优化营商环境条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019401d102b70af3
原文节选
第五十六条（节选）　县级以上人民政府应当根据营商环境评价结果，及时调整和完善相应政策措施。
县级以上职责
-/
def check_383ee5cc2574_56 : Rule := ⟨.countyUp, "县级以上人民政府", "根据营商环境评价结果，及时调整和完善相应政策措施", false⟩
theorem rule_383ee5cc2574_56 (xs : List Entry) :
    review check_383ee5cc2574_56 xs = .conflict ↔ ∃ x ∈ xs, contrary check_383ee5cc2574_56 x :=
  witness _ _
example : tests check_383ee5cc2574_56 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省体育经营活动管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612877065f34f3
原文节选
第三条（节选）　县级以上人民政府工商、公安、物价、税务、卫生等部门应当按照各自的职责，共同做好体育经营活动的管理工作。
县级以上职责
-/
def check_673dbdadd69f_3 : Rule := ⟨.countyUp, "县级以上人民政府工商、公安、物价、税务、卫生等部门", "按照各自的职责，共同做好体育经营活动的管理工作", false⟩
theorem rule_673dbdadd69f_3 (xs : List Entry) :
    review check_673dbdadd69f_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_673dbdadd69f_3 x :=
  witness _ _
example : tests check_673dbdadd69f_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省促进农机装备高质量发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819cf9f588019d4d52877b5b63
原文节选
第十一条（节选）　县级以上人民政府应当加强高标准农田建设和宜机化改造，统筹推进经济作物机耕道路、小型农田水利、农村能源和电网等农业基础设施的建设和维护。
县级以上职责
-/
def check_3e930aa49a6e_11 : Rule := ⟨.countyUp, "县级以上人民政府", "加强高标准农田建设和宜机化改造，统筹推进经济作物机耕道路、小型农田水利、农村能源和电网等农业基础设施的建设和维护", false⟩
theorem rule_3e930aa49a6e_11 (xs : List Entry) :
    review check_3e930aa49a6e_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3e930aa49a6e_11 x :=
  witness _ _
example : tests check_3e930aa49a6e_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省促进学生心理健康条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301976232010f0610
原文节选
第十五条（节选）　乡镇人民政府、街道办事处应当将学生心理健康服务纳入城乡社区服务内容，开展学生心理健康宣传教育，并协助有关部门做好学生心理健康促进工作。
乡镇和街道职责
-/
def check_f33475c3527e_15 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "将学生心理健康服务纳入城乡社区服务内容，开展学生心理健康宣传教育，并协助有关部门做好学生心理健康促进工作", false⟩
theorem rule_f33475c3527e_15 (xs : List Entry) :
    review check_f33475c3527e_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f33475c3527e_15 x :=
  witness _ _
example : tests check_f33475c3527e_15 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省促进学生心理健康条例》
https://flk.npc.gov.cn/detail?id=ff808181971b897301976232010f0610
原文节选
第十七条（节选）　县级以上人民政府网信部门应当加强网络监管，净化网络空间，加强涉及学生心理健康事件的网络舆情应急工作指导，协助教育部门开展涉及学生心理健康事件重大网络舆情应对。
县级以上职责
-/
def check_f33475c3527e_17 : Rule := ⟨.countyUp, "县级以上人民政府网信部门", "加强网络监管，净化网络空间，加强涉及学生心理健康事件的网络舆情应急工作指导，协助教育部门开展涉及学生心理健康事件重大网络舆情应对", false⟩
theorem rule_f33475c3527e_17 (xs : List Entry) :
    review check_f33475c3527e_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f33475c3527e_17 x :=
  witness _ _
example : tests check_f33475c3527e_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省促进油茶产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c7ad429016ab8
原文节选
第八条（节选）　县级以上人民政府林业、教育、自然资源、农业农村、文化和旅游等主管部门应当支持油茶文化资源保护与传承、油茶文化宣传与推广，促进油茶产业与文化、旅游、康养等产业融合发展。
县级以上职责
-/
def check_0fc39a930393_8 : Rule := ⟨.countyUp, "县级以上人民政府林业、教育、自然资源、农业农村、文化和旅游等主管部门", "支持油茶文化资源保护与传承、油茶文化宣传与推广，促进油茶产业与文化、旅游、康养等产业融合发展", false⟩
theorem rule_0fc39a930393_8 (xs : List Entry) :
    review check_0fc39a930393_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0fc39a930393_8 x :=
  witness _ _
example : tests check_0fc39a930393_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省促进油茶产业发展若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c7ad429016ab8
原文节选
第十二条（节选）　村（居）民委员会应当建立联防机制，通过村规民约维护生产经营秩序。
村居委员会职责
-/
def check_0fc39a930393_12 : Rule := ⟨.committees, "村（居）民委员会", "建立联防机制，通过村规民约维护生产经营秩序", false⟩
theorem rule_0fc39a930393_12 (xs : List Entry) :
    review check_0fc39a930393_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0fc39a930393_12 x :=
  witness _ _
example : tests check_0fc39a930393_12 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d018638d213442f2b
原文节选
第九条（节选）　县级以上人民政府应当加强企业家的培养工作,制定先进制造业领域企业家培训计划，培养具有战略思维、资本运作、风险管控、自主创新能力和国际视野的企业家队伍,提高企业的经营管理水平和国际竞争力。
县级以上职责
-/
def check_c4e9f33397ec_9 : Rule := ⟨.countyUp, "县级以上人民政府", "加强企业家的培养工作,制定先进制造业领域企业家培训计划，培养具有战略思维、资本运作、风险管控、自主创新能力和国际视野的企业家队伍,提高企业的经营管理水平和国际竞争力", false⟩
theorem rule_c4e9f33397ec_9 (xs : List Entry) :
    review check_c4e9f33397ec_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c4e9f33397ec_9 x :=
  witness _ _
example : tests check_c4e9f33397ec_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d018638d213442f2b
原文节选
第十六条（节选）　县级以上人民政府自然资源主管部门应当对制造业项目用地强度、利用结构、投入产出、亩均税收等指标进行监测评价，完善闲置用地盘活机制和低效用地退出机制。
县级以上职责
-/
def check_c4e9f33397ec_16 : Rule := ⟨.countyUp, "县级以上人民政府自然资源主管部门", "对制造业项目用地强度、利用结构、投入产出、亩均税收等指标进行监测评价，完善闲置用地盘活机制和低效用地退出机制", false⟩
theorem rule_c4e9f33397ec_16 (xs : List Entry) :
    review check_c4e9f33397ec_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c4e9f33397ec_16 x :=
  witness _ _
example : tests check_c4e9f33397ec_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省先进制造业促进条例》
https://flk.npc.gov.cn/detail?id=ff808181862ee02d018638d213442f2b
原文节选
第十七条（节选）　县级以上人民政府应当建立融资风险补偿机制,为金融机构开展针对先进制造业企业的融资业务提供风险补偿。
县级以上职责
-/
def check_c4e9f33397ec_17 : Rule := ⟨.countyUp, "县级以上人民政府", "建立融资风险补偿机制,为金融机构开展针对先进制造业企业的融资业务提供风险补偿", false⟩
theorem rule_c4e9f33397ec_17 (xs : List Entry) :
    review check_c4e9f33397ec_17 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c4e9f33397ec_17 x :=
  witness _ _
example : tests check_c4e9f33397ec_17 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第四条（节选）　居民委员会、村民委员会应当协助政府和有关部门做好全民健身工作，为辖区内的居民参与全民健身活动提供服务。
村居委员会职责
-/
def check_b53a8b4113ec_4 : Rule := ⟨.committees, "居民委员会、村民委员会", "协助政府和有关部门做好全民健身工作，为辖区内的居民参与全民健身活动提供服务", false⟩
theorem rule_b53a8b4113ec_4 (xs : List Entry) :
    review check_b53a8b4113ec_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b53a8b4113ec_4 x :=
  witness _ _
example : tests check_b53a8b4113ec_4 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第十一条（节选）　县级以上人民政府体育主管部门应当在全民健身日组织开展与全民健身相关的主题活动，提供免费健身指导服务。
县级以上职责
-/
def check_b53a8b4113ec_11 : Rule := ⟨.countyUp, "县级以上人民政府体育主管部门", "在全民健身日组织开展与全民健身相关的主题活动，提供免费健身指导服务", false⟩
theorem rule_b53a8b4113ec_11 (xs : List Entry) :
    review check_b53a8b4113ec_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b53a8b4113ec_11 x :=
  witness _ _
example : tests check_b53a8b4113ec_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第十三条（节选）　任何组织和个人不得利用全民健身活动从事封建迷信、赌博、色情等违法活动。
普遍禁止
-/
def check_b53a8b4113ec_13 : Rule := ⟨.publicActors, "任何组织和个人", "利用全民健身活动从事封建迷信、赌博、色情等违法活动", true⟩
theorem rule_b53a8b4113ec_13 (xs : List Entry) :
    review check_b53a8b4113ec_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b53a8b4113ec_13 x :=
  witness _ _
example : tests check_b53a8b4113ec_13 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第二十八条（节选）　县级以上人民政府体育、财政、审计等主管部门应当加强对公共体育设施管理单位收支的监督管理。
县级以上职责
-/
def check_b53a8b4113ec_28 : Rule := ⟨.countyUp, "县级以上人民政府体育、财政、审计等主管部门", "加强对公共体育设施管理单位收支的监督管理", false⟩
theorem rule_b53a8b4113ec_28 (xs : List Entry) :
    review check_b53a8b4113ec_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b53a8b4113ec_28 x :=
  witness _ _
example : tests check_b53a8b4113ec_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省全民健身条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612819219859f0
原文节选
第三十条（节选）　县级以上人民政府应当为向公众开放体育设施的学校办理有关责任保险。
县级以上职责
-/
def check_b53a8b4113ec_30 : Rule := ⟨.countyUp, "县级以上人民政府", "为向公众开放体育设施的学校办理有关责任保险", false⟩
theorem rule_b53a8b4113ec_30 (xs : List Entry) :
    review check_b53a8b4113ec_30 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b53a8b4113ec_30 x :=
  witness _ _
example : tests check_b53a8b4113ec_30 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省农业机械管理条例》
https://flk.npc.gov.cn/detail?id=ff808181927f09310193f26411343ad9
原文节选
第三十三条（节选）　县级以上人民政府财政、农业机械管理部门应当密切配合，按照国家规定做好燃油补贴的发放工作。
县级以上职责
-/
def check_45a90e957fdf_33 : Rule := ⟨.countyUp, "县级以上人民政府财政、农业机械管理部门", "密切配合，按照国家规定做好燃油补贴的发放工作", false⟩
theorem rule_45a90e957fdf_33 (xs : List Entry) :
    review check_45a90e957fdf_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_45a90e957fdf_33 x :=
  witness _ _
example : tests check_45a90e957fdf_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省县级以上人民代表大会常务委员会监督条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b0c5813d95798
原文节选
第五条（节选）　县级以上人民政府、监察委员会、人民法院和人民检察院应当严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督。
县级以上职责
-/
def check_937e2cef25da_5 : Rule := ⟨.countyUp, "县级以上人民政府、监察委员会、人民法院和人民检察院", "严格依法行使职权、履行职责、开展工作，自觉接受本级人民代表大会常务委员会的监督", false⟩
theorem rule_937e2cef25da_5 (xs : List Entry) :
    review check_937e2cef25da_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_937e2cef25da_5 x :=
  witness _ _
example : tests check_937e2cef25da_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省县级以下人民代表大会代表直接选举细则》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc30fc8fa00a2
原文节选
第三十三条（节选）　任何组织或者个人不得以任何方式干预选民自由行使选举权。
普遍禁止
-/
def check_27397d0c188a_33 : Rule := ⟨.publicActors, "任何组织或者个人", "以任何方式干预选民自由行使选举权", true⟩
theorem rule_27397d0c188a_33 (xs : List Entry) :
    review check_27397d0c188a_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_27397d0c188a_33 x :=
  witness _ _
example : tests check_27397d0c188a_33 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第一条（节选）　县级以上人民政府应当建立噪声污染防治工作协调联动机制，加强部门协同配合、信息共享，推进本行政区域噪声污染防治工作。
县级以上职责
-/
def check_6363cb16537e_1 : Rule := ⟨.countyUp, "县级以上人民政府", "建立噪声污染防治工作协调联动机制，加强部门协同配合、信息共享，推进本行政区域噪声污染防治工作", false⟩
theorem rule_6363cb16537e_1 (xs : List Entry) :
    review check_6363cb16537e_1 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6363cb16537e_1 x :=
  witness _ _
example : tests check_6363cb16537e_1 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省噪声污染防治若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bef426d67c3
原文节选
第四条（节选）　县级以上人民政府工业和信息化主管部门应当组织开展绿色制造体系建设，推广应用工业领域减振降噪设备设施。
县级以上职责
-/
def check_6363cb16537e_4 : Rule := ⟨.countyUp, "县级以上人民政府工业和信息化主管部门", "组织开展绿色制造体系建设，推广应用工业领域减振降噪设备设施", false⟩
theorem rule_6363cb16537e_4 (xs : List Entry) :
    review check_6363cb16537e_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6363cb16537e_4 x :=
  witness _ _
example : tests check_6363cb16537e_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省土地利用总体规划条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e1383a53
原文节选
第二十四条（节选）　县级以上人民政府土地行政主管部门应当建立土地利用总体规划实施动态监测系统，开展土地利用总体规划实施情况的检查，查处违反土地利用总体规划的案件，并及时将检查结果和重大案件查处情况向同级人民政府和上级土地行政主管部门报告。
县级以上职责
-/
def check_7d17c1adf523_24 : Rule := ⟨.countyUp, "县级以上人民政府土地行政主管部门", "建立土地利用总体规划实施动态监测系统，开展土地利用总体规划实施情况的检查，查处违反土地利用总体规划的案件，并及时将检查结果和重大案件查处情况向同级人民政府和上级土地行政主管部门报告", false⟩
theorem rule_7d17c1adf523_24 (xs : List Entry) :
    review check_7d17c1adf523_24 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7d17c1adf523_24 x :=
  witness _ _
example : tests check_7d17c1adf523_24 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省土地开发整理条例》
https://flk.npc.gov.cn/detail?id=ff808081752b7d4301769363e08a234f
原文节选
第二十七条（节选）　县级以上人民政府财政、自然资源行政部门应当对土地开发整理项目资金的使用情况进行监督检查。
县级以上职责
-/
def check_1cfac0445d67_27 : Rule := ⟨.countyUp, "县级以上人民政府财政、自然资源行政部门", "对土地开发整理项目资金的使用情况进行监督检查", false⟩
theorem rule_1cfac0445d67_27 (xs : List Entry) :
    review check_1cfac0445d67_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1cfac0445d67_27 x :=
  witness _ _
example : tests check_1cfac0445d67_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省土地监察条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880f67a3a61
原文节选
第五条（节选）　县级以上人民政府监察、公安、发展和改革、规划、建设、农业、林业、财政、物价等有关部门应当按照各自的职责，协同做好土地监察工作。
县级以上职责
-/
def check_5139f0d95453_5 : Rule := ⟨.countyUp, "县级以上人民政府监察、公安、发展和改革、规划、建设、农业、林业、财政、物价等有关部门", "按照各自的职责，协同做好土地监察工作", false⟩
theorem rule_5139f0d95453_5 (xs : List Entry) :
    review check_5139f0d95453_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5139f0d95453_5 x :=
  witness _ _
example : tests check_5139f0d95453_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第十五条（节选）　任何单位和个人不得在道路、广场等户外公共场所悬挂、张贴、涂写、刻画、散发广告品影响市容环境卫生。
普遍禁止
-/
def check_c80f74b9c063_15 : Rule := ⟨.publicActors, "任何单位和个人", "在道路、广场等户外公共场所悬挂、张贴、涂写、刻画、散发广告品影响市容环境卫生", true⟩
theorem rule_c80f74b9c063_15 (xs : List Entry) :
    review check_c80f74b9c063_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c80f74b9c063_15 x :=
  witness _ _
example : tests check_c80f74b9c063_15 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省城市综合管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c84eecb3930cd
原文节选
第二十三条（节选）　任何单位和个人不得擅自改变无障碍设施的用途或者非法占用、损坏无障碍设施。
普遍禁止
-/
def check_c80f74b9c063_23 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变无障碍设施的用途或者非法占用、损坏无障碍设施", true⟩
theorem rule_c80f74b9c063_23 (xs : List Entry) :
    review check_c80f74b9c063_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c80f74b9c063_23 x :=
  witness _ _
example : tests check_c80f74b9c063_23 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省城镇划拨土地使用权管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401768909ba9008b0
原文节选
第四条（节选）　县级以上人民政府房产、自然资源、发展和改革、财政等部门应当按照各自的职责，共同做好划拨土地使用权的管理工作。
县级以上职责
-/
def check_76d5e200440f_4 : Rule := ⟨.countyUp, "县级以上人民政府房产、自然资源、发展和改革、财政等部门", "按照各自的职责，共同做好划拨土地使用权的管理工作", false⟩
theorem rule_76d5e200440f_4 (xs : List Entry) :
    review check_76d5e200440f_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_76d5e200440f_4 x :=
  witness _ _
example : tests check_76d5e200440f_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省城镇居民住宅区消防安全管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818e750883018ea2cb3c8a7a40
原文节选
第二条（节选）　居（村）民委员会应当落实相关管理措施，开展经常性宣传教育，协助做好相关工作。
村居委员会职责
-/
def check_7d0b331d56b6_2 : Rule := ⟨.committees, "居（村）民委员会", "落实相关管理措施，开展经常性宣传教育，协助做好相关工作", false⟩
theorem rule_7d0b331d56b6_2 (xs : List Entry) :
    review check_7d0b331d56b6_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7d0b331d56b6_2 x :=
  witness _ _
example : tests check_7d0b331d56b6_2 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省城镇污水管网建设运行管理若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818c24df58018c46fd33116c80
原文节选
第一条（节选）　县级以上人民政府应当加强对城镇污水管网以及污水收集、输送、处理相关设施的规划、建设、运行、维护和管理工作的领导，将设施建设纳入国土空间规划，通过财政预算和其他渠道筹集资金统筹安排市政污水管网、污水处理厂等设施的建设运行。
县级以上职责
-/
def check_461b81911116_1 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对城镇污水管网以及污水收集、输送、处理相关设施的规划、建设、运行、维护和管理工作的领导，将设施建设纳入国土空间规划，通过财政预算和其他渠道筹集资金统筹安排市政污水管网、污水处理厂等设施的建设运行", false⟩
theorem rule_461b81911116_1 (xs : List Entry) :
    review check_461b81911116_1 xs = .conflict ↔ ∃ x ∈ xs, contrary check_461b81911116_1 x :=
  witness _ _
example : tests check_461b81911116_1 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第三条（节选）　各级人民政府应当在全体公民中进行十分珍惜、合理利用土地和切实保护耕地的基本国策教育。
各级职责
-/
def check_4dcc74973216_3 : Rule := ⟨.localLevels, "各级人民政府", "在全体公民中进行十分珍惜、合理利用土地和切实保护耕地的基本国策教育", false⟩
theorem rule_4dcc74973216_3 (xs : List Entry) :
    review check_4dcc74973216_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4dcc74973216_3 x :=
  witness _ _
example : tests check_4dcc74973216_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612880e74f3a58
原文节选
第七条（节选）　县级以上人民政府水利、林业、环境保护、建设、交通、计划等部门应当按照各自职责，加强协作，相互配合，共同做好基本农田保护工作。
县级以上职责
-/
def check_4dcc74973216_7 : Rule := ⟨.countyUp, "县级以上人民政府水利、林业、环境保护、建设、交通、计划等部门", "按照各自职责，加强协作，相互配合，共同做好基本农田保护工作", false⟩
theorem rule_4dcc74973216_7 (xs : List Entry) :
    review check_4dcc74973216_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_4dcc74973216_7 x :=
  witness _ _
example : tests check_4dcc74973216_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第十五条（节选）　县级以上人民政府农业农村、林业、卫生健康行政主管部门应当加强对外来物种的日常监测，定期对外来物种的状况及发展趋势作出评价，为外来物种管理提供准确、可靠的监测数据和评价资料。
县级以上职责
-/
def check_a23e6517915b_15 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业、卫生健康行政主管部门", "加强对外来物种的日常监测，定期对外来物种的状况及发展趋势作出评价，为外来物种管理提供准确、可靠的监测数据和评价资料", false⟩
theorem rule_a23e6517915b_15 (xs : List Entry) :
    review check_a23e6517915b_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a23e6517915b_15 x :=
  witness _ _
example : tests check_a23e6517915b_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第十六条（节选）　县级以上人民政府农业农村、林业等行政主管部门应当加强对基本农田保护区、自然保护区、生态功能保护区、风景名胜区、生态环境特殊或者脆弱的区域、内陆水域及交通干线沿线等重点区域的外来物种的监测。
县级以上职责
-/
def check_a23e6517915b_16 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业等行政主管部门", "加强对基本农田保护区、自然保护区、生态功能保护区、风景名胜区、生态环境特殊或者脆弱的区域、内陆水域及交通干线沿线等重点区域的外来物种的监测", false⟩
theorem rule_a23e6517915b_16 (xs : List Entry) :
    review check_a23e6517915b_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a23e6517915b_16 x :=
  witness _ _
example : tests check_a23e6517915b_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第十九条（节选）　任何单位和个人不得擅自向社会发布外来物种信息和监测数据。
普遍禁止
-/
def check_a23e6517915b_19 : Rule := ⟨.publicActors, "任何单位和个人", "擅自向社会发布外来物种信息和监测数据", true⟩
theorem rule_a23e6517915b_19 (xs : List Entry) :
    review check_a23e6517915b_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a23e6517915b_19 x :=
  witness _ _
example : tests check_a23e6517915b_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第二十六条（节选）　县级以上人民政府农业农村、林业行政主管部门应当组织有关专家对发生外来物种危害的生态系统进行评估，并根据评估结果制定生态系统恢复和重建方案，报本级人民政府批准后组织实施。
县级以上职责
-/
def check_a23e6517915b_26 : Rule := ⟨.countyUp, "县级以上人民政府农业农村、林业行政主管部门", "组织有关专家对发生外来物种危害的生态系统进行评估，并根据评估结果制定生态系统恢复和重建方案，报本级人民政府批准后组织实施", false⟩
theorem rule_a23e6517915b_26 (xs : List Entry) :
    review check_a23e6517915b_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a23e6517915b_26 x :=
  witness _ _
example : tests check_a23e6517915b_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省外来物种管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017693950f2817d4
原文节选
第二十八条（节选）　县级以上人民政府及其农业农村、林业、卫生健康等行政主管部门应当加强对外来物种的监督管理，督促有关单位和个人按照规定做好外来物种的引入、监测和防治工作。
县级以上职责
-/
def check_a23e6517915b_28 : Rule := ⟨.countyUp, "县级以上人民政府及其农业农村、林业、卫生健康等行政主管部门", "加强对外来物种的监督管理，督促有关单位和个人按照规定做好外来物种的引入、监测和防治工作", false⟩
theorem rule_a23e6517915b_28 (xs : List Entry) :
    review check_a23e6517915b_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a23e6517915b_28 x :=
  witness _ _
example : tests check_a23e6517915b_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第七条（节选）　县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的主管部门应当公布举报电话、电子邮箱、网络平台，接受并及时处理公民、法人和其他组织对污染大气的行为和不依法履行大气环境保护监督管理职责的行为的举报。
县级以上职责
-/
def check_f247cf0f2efd_7 : Rule := ⟨.countyUp, "县级以上人民政府生态环境主管部门和其他负有大气环境保护监督管理职责的主管部门", "公布举报电话、电子邮箱、网络平台，接受并及时处理公民、法人和其他组织对污染大气的行为和不依法履行大气环境保护监督管理职责的行为的举报", false⟩
theorem rule_f247cf0f2efd_7 (xs : List Entry) :
    review check_f247cf0f2efd_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f247cf0f2efd_7 x :=
  witness _ _
example : tests check_f247cf0f2efd_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bf559e459cb
原文节选
第十八条（节选）　县级以上人民政府工业和信息化、商务、市场监督管理主管部门应当按照各自职责，加强监督管理，定期对机动车船、非道路移动机械用燃料和氮氧化物还原剂质量进行监督抽查，并向社会公布抽查结果。
县级以上职责
-/
def check_f247cf0f2efd_18 : Rule := ⟨.countyUp, "县级以上人民政府工业和信息化、商务、市场监督管理主管部门", "按照各自职责，加强监督管理，定期对机动车船、非道路移动机械用燃料和氮氧化物还原剂质量进行监督抽查，并向社会公布抽查结果", false⟩
theorem rule_f247cf0f2efd_18 (xs : List Entry) :
    review check_f247cf0f2efd_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_f247cf0f2efd_18 x :=
  witness _ _
example : tests check_f247cf0f2efd_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第四条（节选）　县级以上人民政府安全生产委员会应当建立健全工作协调机制，及时协调解决安全生产工作中的重大问题。
县级以上职责
-/
def check_a33ab50857a3_4 : Rule := ⟨.countyUp, "县级以上人民政府安全生产委员会", "建立健全工作协调机制，及时协调解决安全生产工作中的重大问题", false⟩
theorem rule_a33ab50857a3_4 (xs : List Entry) :
    review check_a33ab50857a3_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a33ab50857a3_4 x :=
  witness _ _
example : tests check_a33ab50857a3_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省安全生产条例》
https://flk.npc.gov.cn/detail?id=ff8081818225750b01827c8deb1b0bfd
原文节选
第五十条（节选）　县级以上人民政府应急管理部门应当定期向社会公布本行政区域内发生的生产安全事故及其处理情况。
县级以上职责
-/
def check_a33ab50857a3_50 : Rule := ⟨.countyUp, "县级以上人民政府应急管理部门", "定期向社会公布本行政区域内发生的生产安全事故及其处理情况", false⟩
theorem rule_a33ab50857a3_50 (xs : List Entry) :
    review check_a33ab50857a3_50 xs = .conflict ↔ ∃ x ∈ xs, contrary check_a33ab50857a3_50 x :=
  witness _ _
example : tests check_a33ab50857a3_50 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第十六条（节选）　县级以上人民政府民政部门应当为符合法人条件的宗教活动场所办理法人登记提供指导、服务。
县级以上职责
-/
def check_39a4b2aab65b_16 : Rule := ⟨.countyUp, "县级以上人民政府民政部门", "为符合法人条件的宗教活动场所办理法人登记提供指导、服务", false⟩
theorem rule_39a4b2aab65b_16 (xs : List Entry) :
    review check_39a4b2aab65b_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39a4b2aab65b_16 x :=
  witness _ _
example : tests check_39a4b2aab65b_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017669f867927148
原文节选
第三十九条（节选）　县级以上人民政府宗教事务和自然资源等部门应当依法处理宗教团体、宗教活动场所的房产、土地使用等历史遗留问题。
县级以上职责
-/
def check_39a4b2aab65b_39 : Rule := ⟨.countyUp, "县级以上人民政府宗教事务和自然资源等部门", "依法处理宗教团体、宗教活动场所的房产、土地使用等历史遗留问题", false⟩
theorem rule_39a4b2aab65b_39 (xs : List Entry) :
    review check_39a4b2aab65b_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_39a4b2aab65b_39 x :=
  witness _ _
example : tests check_39a4b2aab65b_39 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文节选
第四条（节选）　县级以上人民政府应当引导中小企业诚信经营，营造信用优质企业在经济和社会活动中获取更多的商业机会和实际利益的信用环境。
县级以上职责
-/
def check_9df1f1e7481e_4 : Rule := ⟨.countyUp, "县级以上人民政府", "引导中小企业诚信经营，营造信用优质企业在经济和社会活动中获取更多的商业机会和实际利益的信用环境", false⟩
theorem rule_9df1f1e7481e_4 (xs : List Entry) :
    review check_9df1f1e7481e_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9df1f1e7481e_4 x :=
  witness _ _
example : tests check_9df1f1e7481e_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文节选
第七条（节选）　县级以上人民政府工业和信息化、发展和改革、财政、税务等部门应当按照各自职责，通过跨部门的政策信息互联网发布平台向社会公布促进中小企业发展的税费优惠政策，并就适用范围、对象、程序等事项予以阐释，指导和帮助中小企业减轻税费负担。
县级以上职责
-/
def check_9df1f1e7481e_7 : Rule := ⟨.countyUp, "县级以上人民政府工业和信息化、发展和改革、财政、税务等部门", "按照各自职责，通过跨部门的政策信息互联网发布平台向社会公布促进中小企业发展的税费优惠政策，并就适用范围、对象、程序等事项予以阐释，指导和帮助中小企业减轻税费负担", false⟩
theorem rule_9df1f1e7481e_7 (xs : List Entry) :
    review check_9df1f1e7481e_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9df1f1e7481e_7 x :=
  witness _ _
example : tests check_9df1f1e7481e_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文节选
第二十二条（节选）　县级以上人民政府人力资源和社会保障、教育等部门应当拓宽渠道，采取补贴、培训、实习、推送就业政策和岗位信息、举办校企招聘活动等措施，引导高等学校毕业生到中小企业就业。
县级以上职责
-/
def check_9df1f1e7481e_22 : Rule := ⟨.countyUp, "县级以上人民政府人力资源和社会保障、教育等部门", "拓宽渠道，采取补贴、培训、实习、推送就业政策和岗位信息、举办校企招聘活动等措施，引导高等学校毕业生到中小企业就业", false⟩
theorem rule_9df1f1e7481e_22 (xs : List Entry) :
    review check_9df1f1e7481e_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9df1f1e7481e_22 x :=
  witness _ _
example : tests check_9df1f1e7481e_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国中小企业促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b16bcea13d49
原文节选
第三十二条（节选）　县级以上人民政府及其有关部门应当公布联系方式，受理中小企业的投诉、举报，并在法律法规规定的时间内予以调查、处理和答复。
县级以上职责
-/
def check_9df1f1e7481e_32 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "公布联系方式，受理中小企业的投诉、举报，并在法律法规规定的时间内予以调查、处理和答复", false⟩
theorem rule_9df1f1e7481e_32 (xs : List Entry) :
    review check_9df1f1e7481e_32 xs = .conflict ↔ ∃ x ∈ xs, contrary check_9df1f1e7481e_32 x :=
  witness _ _
example : tests check_9df1f1e7481e_32 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第五条（节选）　乡镇人民政府、街道办事处应当按照本办法的规定，做好义务教育实施的有关工作。
乡镇和街道职责
-/
def check_86fa7b368847_5 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照本办法的规定，做好义务教育实施的有关工作", false⟩
theorem rule_86fa7b368847_5 (xs : List Entry) :
    review check_86fa7b368847_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_86fa7b368847_5 x :=
  witness _ _
example : tests check_86fa7b368847_5 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第八条（节选）　县级以上人民政府应当采取措施，依法保障进城务工人员的子女和其他随监护人在非户籍所在地居住的适龄儿童、少年，在居住地就近接受义务教育。
县级以上职责
-/
def check_86fa7b368847_8 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施，依法保障进城务工人员的子女和其他随监护人在非户籍所在地居住的适龄儿童、少年，在居住地就近接受义务教育", false⟩
theorem rule_86fa7b368847_8 (xs : List Entry) :
    review check_86fa7b368847_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_86fa7b368847_8 x :=
  witness _ _
example : tests check_86fa7b368847_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第十九条（节选）　任何组织或者个人不得以任何名义改变或者变相改变公办学校的性质。
普遍禁止
-/
def check_86fa7b368847_19 : Rule := ⟨.publicActors, "任何组织或者个人", "以任何名义改变或者变相改变公办学校的性质", true⟩
theorem rule_86fa7b368847_19 (xs : List Entry) :
    review check_86fa7b368847_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_86fa7b368847_19 x :=
  witness _ _
example : tests check_86fa7b368847_19 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第四十七条（节选）　任何单位和个人不得强制学校、教师购买教学辅导资料或者报刊杂志。
普遍禁止
-/
def check_86fa7b368847_47 : Rule := ⟨.publicActors, "任何单位和个人", "强制学校、教师购买教学辅导资料或者报刊杂志", true⟩
theorem rule_86fa7b368847_47 (xs : List Entry) :
    review check_86fa7b368847_47 xs = .conflict ↔ ∃ x ∈ xs, contrary check_86fa7b368847_47 x :=
  witness _ _
example : tests check_86fa7b368847_47 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国义务教育法》办法》
https://flk.npc.gov.cn/detail?id=ff80818181d821ec0181f6ab24f95e57
原文节选
第四十八条（节选）　县级以上人民政府应当按照教职工编制标准、工资标准和学校建设标准、学生人均公用经费标准等将义务教育经费全额纳入财政预算，予以单列，并及时足额拨付。
县级以上职责
-/
def check_86fa7b368847_48 : Rule := ⟨.countyUp, "县级以上人民政府", "按照教职工编制标准、工资标准和学校建设标准、学生人均公用经费标准等将义务教育经费全额纳入财政预算，予以单列，并及时足额拨付", false⟩
theorem rule_86fa7b368847_48 (xs : List Entry) :
    review check_86fa7b368847_48 xs = .conflict ↔ ∃ x ∈ xs, contrary check_86fa7b368847_48 x :=
  witness _ _
example : tests check_86fa7b368847_48 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第五条（节选）　县级以上人民政府应当逐年加大对科技成果转化的投入，确保满足科技成果转化工作的实际需要。
县级以上职责
-/
def check_47414119b925_5 : Rule := ⟨.countyUp, "县级以上人民政府", "逐年加大对科技成果转化的投入，确保满足科技成果转化工作的实际需要", false⟩
theorem rule_47414119b925_5 (xs : List Entry) :
    review check_47414119b925_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_47414119b925_5 x :=
  witness _ _
example : tests check_47414119b925_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国促进科技成果转化法》办法》
https://flk.npc.gov.cn/detail?id=ff8080816f135f46016f1c12547a0d90
原文节选
第二十九条（节选）　县级以上人民政府应当按照国家和省有关规定对在促进科技成果转化工作中作出重要贡献的单位和个人给予表彰和奖励。
县级以上职责
-/
def check_47414119b925_29 : Rule := ⟨.countyUp, "县级以上人民政府", "按照国家和省有关规定对在促进科技成果转化工作中作出重要贡献的单位和个人给予表彰和奖励", false⟩
theorem rule_47414119b925_29 (xs : List Entry) :
    review check_47414119b925_29 xs = .conflict ↔ ∃ x ∈ xs, contrary check_47414119b925_29 x :=
  witness _ _
example : tests check_47414119b925_29 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文节选
第十四条（节选）　各级人民政府及文化旅游、体育、新闻出版等主管部门应当推进全民阅读，完善全民阅读设施，提供全民阅读服务，引导公民养成良好的阅读习惯。
各级职责
-/
def check_09ac27ab7732_14 : Rule := ⟨.localLevels, "各级人民政府及文化旅游、体育、新闻出版等主管部门", "推进全民阅读，完善全民阅读设施，提供全民阅读服务，引导公民养成良好的阅读习惯", false⟩
theorem rule_09ac27ab7732_14 (xs : List Entry) :
    review check_09ac27ab7732_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_09ac27ab7732_14 x :=
  witness _ _
example : tests check_09ac27ab7732_14 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文节选
第十五条（节选）　县级以上人民政府文化旅游、体育、新闻出版、广播电视、电影等主管部门应当推进全民艺术普及，支持文化艺术进社区、进乡村、进校园等活动，提高公民艺术素养。
县级以上职责
-/
def check_09ac27ab7732_15 : Rule := ⟨.countyUp, "县级以上人民政府文化旅游、体育、新闻出版、广播电视、电影等主管部门", "推进全民艺术普及，支持文化艺术进社区、进乡村、进校园等活动，提高公民艺术素养", false⟩
theorem rule_09ac27ab7732_15 (xs : List Entry) :
    review check_09ac27ab7732_15 xs = .conflict ↔ ∃ x ∈ xs, contrary check_09ac27ab7732_15 x :=
  witness _ _
example : tests check_09ac27ab7732_15 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文节选
第十八条（节选）　县级以上人民政府文化旅游、财政等主管部门应当支持公共文化设施管理单位挖掘、整理、利用湖湘文化、红色文化、民族文化和非物质文化遗产资源，开发文化创意产品。
县级以上职责
-/
def check_09ac27ab7732_18 : Rule := ⟨.countyUp, "县级以上人民政府文化旅游、财政等主管部门", "支持公共文化设施管理单位挖掘、整理、利用湖湘文化、红色文化、民族文化和非物质文化遗产资源，开发文化创意产品", false⟩
theorem rule_09ac27ab7732_18 (xs : List Entry) :
    review check_09ac27ab7732_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_09ac27ab7732_18 x :=
  witness _ _
example : tests check_09ac27ab7732_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国公共文化服务保障法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd4017688d923850828
原文节选
第二十三条（节选）　县级以上人民政府文化旅游、体育、新闻出版、广播电视、电影等主管部门应当组织公共文化设施管理单位从业人员和乡镇（街道）、村（社区）文化专兼职人员按照国家规定的标准进行培训。
县级以上职责
-/
def check_09ac27ab7732_23 : Rule := ⟨.countyUp, "县级以上人民政府文化旅游、体育、新闻出版、广播电视、电影等主管部门", "组织公共文化设施管理单位从业人员和乡镇（街道）、村（社区）文化专兼职人员按照国家规定的标准进行培训", false⟩
theorem rule_09ac27ab7732_23 (xs : List Entry) :
    review check_09ac27ab7732_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_09ac27ab7732_23 x :=
  witness _ _
example : tests check_09ac27ab7732_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国公路法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b19ff0513ec8
原文节选
第八条（节选）　县级以上人民政府交通运输主管部门应当依法加强公路建设项目质量的监督管理。
县级以上职责
-/
def check_34628f8b2e6d_8 : Rule := ⟨.countyUp, "县级以上人民政府交通运输主管部门", "依法加强公路建设项目质量的监督管理", false⟩
theorem rule_34628f8b2e6d_8 (xs : List Entry) :
    review check_34628f8b2e6d_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_34628f8b2e6d_8 x :=
  witness _ _
example : tests check_34628f8b2e6d_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2f7ea78012e
原文节选
第五条（节选）　县级以上人民政府科学技术行政部门应当对农业技术推广工作进行指导。
县级以上职责
-/
def check_0850954ee4bd_5 : Rule := ⟨.countyUp, "县级以上人民政府科学技术行政部门", "对农业技术推广工作进行指导", false⟩
theorem rule_0850954ee4bd_5 (xs : List Entry) :
    review check_0850954ee4bd_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_0850954ee4bd_5 x :=
  witness _ _
example : tests check_0850954ee4bd_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国农村土地承包法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2f50bcc010f
原文节选
第十四条（节选）　任何组织和个人不得妨碍或者强迫承包方进行农村土地承包经营权流转。
普遍禁止
-/
def check_48c22238d545_14 : Rule := ⟨.publicActors, "任何组织和个人", "妨碍或者强迫承包方进行农村土地承包经营权流转", true⟩
theorem rule_48c22238d545_14 (xs : List Entry) :
    review check_48c22238d545_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_48c22238d545_14 x :=
  witness _ _
example : tests check_48c22238d545_14 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172c096d89605d2
原文节选
第十条（节选）　村（居）民委员会应当引导村（居）民在村规民约、居民公约中规定反家庭暴力内容。
村居委员会职责
-/
def check_953d6b5ac9f7_10 : Rule := ⟨.committees, "村（居）民委员会", "引导村（居）民在村规民约、居民公约中规定反家庭暴力内容", false⟩
theorem rule_953d6b5ac9f7_10 (xs : List Entry) :
    review check_953d6b5ac9f7_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_953d6b5ac9f7_10 x :=
  witness _ _
example : tests check_953d6b5ac9f7_10 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国反家庭暴力法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee80172c096d89605d2
原文节选
第十四条（节选）　村（居）民委员会应当为受害人提供应急庇护救助服务。
村居委员会职责
-/
def check_953d6b5ac9f7_14 : Rule := ⟨.committees, "村（居）民委员会", "为受害人提供应急庇护救助服务", false⟩
theorem rule_953d6b5ac9f7_14 (xs : List Entry) :
    review check_953d6b5ac9f7_14 xs = .conflict ↔ ∃ x ∈ xs, contrary check_953d6b5ac9f7_14 x :=
  witness _ _
example : tests check_953d6b5ac9f7_14 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第三条（节选）　县级以上人民政府应当将有关部门保护台湾同胞投资合法权益情况纳入绩效评估范围。
县级以上职责
-/
def check_48b801e6f720_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将有关部门保护台湾同胞投资合法权益情况纳入绩效评估范围", false⟩
theorem rule_48b801e6f720_3 (xs : List Entry) :
    review check_48b801e6f720_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_48b801e6f720_3 x :=
  witness _ _
example : tests check_48b801e6f720_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国台湾同胞投资保护法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176936c33702390
原文节选
第四条（节选）　任何单位或者个人不得侵占台湾同胞的投资和投资收益，损害其合法权益。
普遍禁止
-/
def check_48b801e6f720_4 : Rule := ⟨.publicActors, "任何单位或者个人", "侵占台湾同胞的投资和投资收益，损害其合法权益", true⟩
theorem rule_48b801e6f720_4 (xs : List Entry) :
    review check_48b801e6f720_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_48b801e6f720_4 x :=
  witness _ _
example : tests check_48b801e6f720_4 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国固体废物污染环境防治法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176891db9d61740
原文节选
第二条（节选）　乡（镇）人民政府、街道办事处应当组织、督促辖区内单位和个人做好固体废物的污染环境防治工作，加强隐患排查，发现违法问题及时向上级人民政府和有关部门报告，并配合查处固体废物污染环境防治违法行为。
乡镇和街道职责
-/
def check_fc4674586c53_2 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "组织、督促辖区内单位和个人做好固体废物的污染环境防治工作，加强隐患排查，发现违法问题及时向上级人民政府和有关部门报告，并配合查处固体废物污染环境防治违法行为", false⟩
theorem rule_fc4674586c53_2 (xs : List Entry) :
    review check_fc4674586c53_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fc4674586c53_2 x :=
  witness _ _
example : tests check_fc4674586c53_2 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国国家通用语言文字法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05bfd06de2265
原文节选
第六条（节选）　县级以上人民政府及其语言文字工作部门或者其他有关部门应当对在国家通用语言文字使用和管理工作中做出显著成绩的组织和个人给予表彰。
县级以上职责
-/
def check_113011d98c25_6 : Rule := ⟨.countyUp, "县级以上人民政府及其语言文字工作部门或者其他有关部门", "对在国家通用语言文字使用和管理工作中做出显著成绩的组织和个人给予表彰", false⟩
theorem rule_113011d98c25_6 (xs : List Entry) :
    review check_113011d98c25_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_113011d98c25_6 x :=
  witness _ _
example : tests check_113011d98c25_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文节选
第十六条（节选）　县级以上人民政府司法行政、文化主管部门应当采取普法宣传和文化下乡等方式加强村(居)民的国防教育。
县级以上职责
-/
def check_6a3d19fac669_16 : Rule := ⟨.countyUp, "县级以上人民政府司法行政、文化主管部门", "采取普法宣传和文化下乡等方式加强村(居)民的国防教育", false⟩
theorem rule_6a3d19fac669_16 (xs : List Entry) :
    review check_6a3d19fac669_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a3d19fac669_16 x :=
  witness _ _
example : tests check_6a3d19fac669_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国国防教育法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161281967135a3e
原文节选
第二十条（节选）　县级以上人民政府文化、广播电影电视和新闻出版等主管部门应当指导有关单位做好国防题材的文学、艺术、影视作品的创作、演出、出版和播映工作。
县级以上职责
-/
def check_6a3d19fac669_20 : Rule := ⟨.countyUp, "县级以上人民政府文化、广播电影电视和新闻出版等主管部门", "指导有关单位做好国防题材的文学、艺术、影视作品的创作、演出、出版和播映工作", false⟩
theorem rule_6a3d19fac669_20 (xs : List Entry) :
    review check_6a3d19fac669_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6a3d19fac669_20 x :=
  witness _ _
example : tests check_6a3d19fac669_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第八条（节选）　各级人民政府应当明确部门职责、保障工作经费，加强乡村规划人才队伍建设，建立村庄规划综合服务机制，统一部署和推进村庄规划编制和实施监督工作。
各级职责
-/
def check_291b9d3cfd4d_8 : Rule := ⟨.localLevels, "各级人民政府", "明确部门职责、保障工作经费，加强乡村规划人才队伍建设，建立村庄规划综合服务机制，统一部署和推进村庄规划编制和实施监督工作", false⟩
theorem rule_291b9d3cfd4d_8 (xs : List Entry) :
    review check_291b9d3cfd4d_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_291b9d3cfd4d_8 x :=
  witness _ _
example : tests check_291b9d3cfd4d_8 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第十二条（节选）　县级以上人民政府应当严格执行耕地保护专项规划，全面落实耕地占补平衡，加强耕地保护执法监督检查，确保本行政区域内耕地数量不减少、质量不降低。
县级以上职责
-/
def check_291b9d3cfd4d_12 : Rule := ⟨.countyUp, "县级以上人民政府", "严格执行耕地保护专项规划，全面落实耕地占补平衡，加强耕地保护执法监督检查，确保本行政区域内耕地数量不减少、质量不降低", false⟩
theorem rule_291b9d3cfd4d_12 (xs : List Entry) :
    review check_291b9d3cfd4d_12 xs = .conflict ↔ ∃ x ∈ xs, contrary check_291b9d3cfd4d_12 x :=
  witness _ _
example : tests check_291b9d3cfd4d_12 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第十八条（节选）　县级以上人民政府应当建立耕地保护补偿制度，将耕地保护补偿资金列入本级财政预算，根据当地经济社会发展状况及耕地面积、质量、利用状况制定耕地保护补偿标准并适时调整。
县级以上职责
-/
def check_291b9d3cfd4d_18 : Rule := ⟨.countyUp, "县级以上人民政府", "建立耕地保护补偿制度，将耕地保护补偿资金列入本级财政预算，根据当地经济社会发展状况及耕地面积、质量、利用状况制定耕地保护补偿标准并适时调整", false⟩
theorem rule_291b9d3cfd4d_18 (xs : List Entry) :
    review check_291b9d3cfd4d_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_291b9d3cfd4d_18 x :=
  witness _ _
example : tests check_291b9d3cfd4d_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第二十条（节选）　县级以上人民政府农业农村主管部门应当采取措施引导农村集体经济组织及其成员，通过全程托管、联耕联种、代耕代种等模式，恢复闲置、荒芜耕地耕种。
县级以上职责
-/
def check_291b9d3cfd4d_20 : Rule := ⟨.countyUp, "县级以上人民政府农业农村主管部门", "采取措施引导农村集体经济组织及其成员，通过全程托管、联耕联种、代耕代种等模式，恢复闲置、荒芜耕地耕种", false⟩
theorem rule_291b9d3cfd4d_20 (xs : List Entry) :
    review check_291b9d3cfd4d_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_291b9d3cfd4d_20 x :=
  witness _ _
example : tests check_291b9d3cfd4d_20 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国土地管理法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f26b5f7017f29a5b8ea241e
原文节选
第二十一条（节选）　县级以上人民政府自然资源主管部门应当会同农业农村主管部门按照国家和本省有关规定，支持设施农业发展，加强设施农业用地管理。
县级以上职责
-/
def check_291b9d3cfd4d_21 : Rule := ⟨.countyUp, "县级以上人民政府自然资源主管部门", "会同农业农村主管部门按照国家和本省有关规定，支持设施农业发展，加强设施农业用地管理", false⟩
theorem rule_291b9d3cfd4d_21 (xs : List Entry) :
    review check_291b9d3cfd4d_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_291b9d3cfd4d_21 x :=
  witness _ _
example : tests check_291b9d3cfd4d_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国土壤污染防治法》办法》
https://flk.npc.gov.cn/detail?id=ff80808172b5f6e30172bb0d47bb035e
原文节选
第十六条（节选）　县级以上人民政府自然资源、生态环境、水行政主管部门应当加强对矿产资源开发过程的监督管理，督促矿山企业在矿产资源开发、利用、退出过程中制定并实施水土保持方案。
县级以上职责
-/
def check_08778ddacb4f_16 : Rule := ⟨.countyUp, "县级以上人民政府自然资源、生态环境、水行政主管部门", "加强对矿产资源开发过程的监督管理，督促矿山企业在矿产资源开发、利用、退出过程中制定并实施水土保持方案", false⟩
theorem rule_08778ddacb4f_16 (xs : List Entry) :
    review check_08778ddacb4f_16 xs = .conflict ↔ ∃ x ∈ xs, contrary check_08778ddacb4f_16 x :=
  witness _ _
example : tests check_08778ddacb4f_16 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国城乡规划法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612815a75f566a
原文节选
第六条（节选）　县级以上人民政府其他有关部门应当按照各自职责，做好城乡规划管理的相关工作。
县级以上职责
-/
def check_b1c5fb2e22f5_6 : Rule := ⟨.countyUp, "县级以上人民政府其他有关部门", "按照各自职责，做好城乡规划管理的相关工作", false⟩
theorem rule_b1c5fb2e22f5_6 (xs : List Entry) :
    review check_b1c5fb2e22f5_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b1c5fb2e22f5_6 x :=
  witness _ _
example : tests check_b1c5fb2e22f5_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文节选
第一条（节选）　各级人民政府应当重视和加强妇女权益保障工作。
各级职责
-/
def check_e1ec24e0b964_1 : Rule := ⟨.localLevels, "各级人民政府", "重视和加强妇女权益保障工作", false⟩
theorem rule_e1ec24e0b964_1 (xs : List Entry) :
    review check_e1ec24e0b964_1 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e1ec24e0b964_1 x :=
  witness _ _
example : tests check_e1ec24e0b964_1 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国妇女权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff808181987f0d790198823f768a0c3f
原文节选
第八条（节选）　县级以上人民政府和网信、公安等有关部门应当加强对网络信息内容和服务的监督管理，保障妇女在网络空间中的合法权益。
县级以上职责
-/
def check_e1ec24e0b964_8 : Rule := ⟨.countyUp, "县级以上人民政府和网信、公安等有关部门", "加强对网络信息内容和服务的监督管理，保障妇女在网络空间中的合法权益", false⟩
theorem rule_e1ec24e0b964_8 (xs : List Entry) :
    review check_e1ec24e0b964_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_e1ec24e0b964_8 x :=
  witness _ _
example : tests check_e1ec24e0b964_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第二条（节选）　任何组织和个人不得阻挠、限制。
普遍禁止
-/
def check_5b42be4ab311_2 : Rule := ⟨.publicActors, "任何组织和个人", "阻挠、限制", true⟩
theorem rule_5b42be4ab311_2 (xs : List Entry) :
    review check_5b42be4ab311_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5b42be4ab311_2 x :=
  witness _ _
example : tests check_5b42be4ab311_2 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国工会法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08894017bc2dcf21e0082
原文节选
第五条（节选）　任何组织和个人不得擅自将依法建立的工会组织撤销、合并或者归属其他工作部门。
普遍禁止
-/
def check_5b42be4ab311_5 : Rule := ⟨.publicActors, "任何组织和个人", "擅自将依法建立的工会组织撤销、合并或者归属其他工作部门", true⟩
theorem rule_5b42be4ab311_5 (xs : List Entry) :
    review check_5b42be4ab311_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_5b42be4ab311_5 x :=
  witness _ _
example : tests check_5b42be4ab311_5 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国教师法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e098ad00b7
原文节选
第九条（节选）　任何组织和个人不得聘用或者批准服务期内的教师从事非教育教学工作。
普遍禁止
-/
def check_971b2ff5f8e6_9 : Rule := ⟨.publicActors, "任何组织和个人", "聘用或者批准服务期内的教师从事非教育教学工作", true⟩
theorem rule_971b2ff5f8e6_9 (xs : List Entry) :
    review check_971b2ff5f8e6_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_971b2ff5f8e6_9 x :=
  witness _ _
example : tests check_971b2ff5f8e6_9 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第六条（节选）　县级以上人民政府卫生健康、教育、体育等部门应当协同开展未成年人心理健康教育和促进工作，畅通未成年人心理咨询和心理治疗的渠道，提升心理健康服务能力，及时疏解未成年人心理健康问题，推动未成年人心理健康问题早预防、早识别、早干预、早治疗。
县级以上职责
-/
def check_b35fcc6b4aaa_6 : Rule := ⟨.countyUp, "县级以上人民政府卫生健康、教育、体育等部门", "协同开展未成年人心理健康教育和促进工作，畅通未成年人心理咨询和心理治疗的渠道，提升心理健康服务能力，及时疏解未成年人心理健康问题，推动未成年人心理健康问题早预防、早识别、早干预、早治疗", false⟩
theorem rule_b35fcc6b4aaa_6 (xs : List Entry) :
    review check_b35fcc6b4aaa_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b35fcc6b4aaa_6 x :=
  witness _ _
example : tests check_b35fcc6b4aaa_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国未成年人保护法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081818fe2c50201900b2f6192165d
原文节选
第二十七条（节选）　乡（镇）人民政府、街道办事处应当开展留守未成年人、困境未成年人信息采集、调查评估、监护指导、关爱帮扶等工作，建立信息台账，实行动态管理。
乡镇和街道职责
-/
def check_b35fcc6b4aaa_27 : Rule := ⟨.townAndStreet, "乡（镇）人民政府、街道办事处", "开展留守未成年人、困境未成年人信息采集、调查评估、监护指导、关爱帮扶等工作，建立信息台账，实行动态管理", false⟩
theorem rule_b35fcc6b4aaa_27 (xs : List Entry) :
    review check_b35fcc6b4aaa_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_b35fcc6b4aaa_27 x :=
  witness _ _
example : tests check_b35fcc6b4aaa_27 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当按照国家规定建立残疾人组织，配备人员，做好残疾人服务工作。
乡镇和街道职责
-/
def check_8ff6bb81b949_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照国家规定建立残疾人组织，配备人员，做好残疾人服务工作", false⟩
theorem rule_8ff6bb81b949_3 (xs : List Entry) :
    review check_8ff6bb81b949_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ff6bb81b949_3 x :=
  witness _ _
example : tests check_8ff6bb81b949_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第五条（节选）　县级以上人民政府应当建立健全残疾统计和分析报告制度，完善残疾人状况监测网络，定期开展残疾人的动态监测和统计调查，并及时向社会公布有关信息。
县级以上职责
-/
def check_8ff6bb81b949_5 : Rule := ⟨.countyUp, "县级以上人民政府", "建立健全残疾统计和分析报告制度，完善残疾人状况监测网络，定期开展残疾人的动态监测和统计调查，并及时向社会公布有关信息", false⟩
theorem rule_8ff6bb81b949_5 (xs : List Entry) :
    review check_8ff6bb81b949_5 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ff6bb81b949_5 x :=
  witness _ _
example : tests check_8ff6bb81b949_5 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第十条（节选）　县级以上人民政府卫生和计生部门应当指导三级以上综合医疗机构设立康复医学科室，指导专科医院、城乡基层医疗卫生机构开展残疾人康复医疗业务，支持乡镇卫生院和社区卫生服务中心设立康复室。
县级以上职责
-/
def check_8ff6bb81b949_10 : Rule := ⟨.countyUp, "县级以上人民政府卫生和计生部门", "指导三级以上综合医疗机构设立康复医学科室，指导专科医院、城乡基层医疗卫生机构开展残疾人康复医疗业务，支持乡镇卫生院和社区卫生服务中心设立康复室", false⟩
theorem rule_8ff6bb81b949_10 (xs : List Entry) :
    review check_8ff6bb81b949_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ff6bb81b949_10 x :=
  witness _ _
example : tests check_8ff6bb81b949_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第十三条（节选）　县级以上人民政府应当改善特殊教育学校办学条件，满足不同残疾类别儿童、少年就读的需求。
县级以上职责
-/
def check_8ff6bb81b949_13 : Rule := ⟨.countyUp, "县级以上人民政府", "改善特殊教育学校办学条件，满足不同残疾类别儿童、少年就读的需求", false⟩
theorem rule_8ff6bb81b949_13 (xs : List Entry) :
    review check_8ff6bb81b949_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ff6bb81b949_13 x :=
  witness _ _
example : tests check_8ff6bb81b949_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第二十七条（节选）　县级以上人民政府及其有关部门应当建设残疾人文化、体育活动场所，帮助残疾人参加各种文化、体育活动。
县级以上职责
-/
def check_8ff6bb81b949_27 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "建设残疾人文化、体育活动场所，帮助残疾人参加各种文化、体育活动", false⟩
theorem rule_8ff6bb81b949_27 (xs : List Entry) :
    review check_8ff6bb81b949_27 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ff6bb81b949_27 x :=
  witness _ _
example : tests check_8ff6bb81b949_27 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国残疾人保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081818c24e05b018c84e78f6d66b9
原文节选
第三十六条（节选）　任何单位和个人不得擅自改变无障碍设施的用途或者非法占用、损坏无障碍设施。
普遍禁止
-/
def check_8ff6bb81b949_36 : Rule := ⟨.publicActors, "任何单位和个人", "擅自改变无障碍设施的用途或者非法占用、损坏无障碍设施", true⟩
theorem rule_8ff6bb81b949_36 (xs : List Entry) :
    review check_8ff6bb81b949_36 xs = .conflict ↔ ∃ x ∈ xs, contrary check_8ff6bb81b949_36 x :=
  witness _ _
example : tests check_8ff6bb81b949_36 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第六条（节选）　县级以上人民政府教育、劳动和社会保障行政部门应当根据本地实际，制定民办教育发展的具体规划，明确民办教育发展的重点领域，报同级人民政府批准后实施。
县级以上职责
-/
def check_72f84cd5052d_6 : Rule := ⟨.countyUp, "县级以上人民政府教育、劳动和社会保障行政部门", "根据本地实际，制定民办教育发展的具体规划，明确民办教育发展的重点领域，报同级人民政府批准后实施", false⟩
theorem rule_72f84cd5052d_6 (xs : List Entry) :
    review check_72f84cd5052d_6 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72f84cd5052d_6 x :=
  witness _ _
example : tests check_72f84cd5052d_6 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国民办教育促进法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161280dc6854e35
原文节选
第七条（节选）　县级以上人民政府教育、劳动和社会保障行政部门应当定期组织或者委托社会中介组织对民办学校的管理和办学水平、教育质量进行评估，并将评估结果向社会公布。
县级以上职责
-/
def check_72f84cd5052d_7 : Rule := ⟨.countyUp, "县级以上人民政府教育、劳动和社会保障行政部门", "定期组织或者委托社会中介组织对民办学校的管理和办学水平、教育质量进行评估，并将评估结果向社会公布", false⟩
theorem rule_72f84cd5052d_7 (xs : List Entry) :
    review check_72f84cd5052d_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_72f84cd5052d_7 x :=
  witness _ _
example : tests check_72f84cd5052d_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国民族区域自治法》若干规定》
https://flk.npc.gov.cn/detail?id=ff8081819ff541ea01a05bf7f78a6816
原文节选
第四条（节选）　县级以上人民政府应当对为民族团结进步事业做出突出贡献的单位和个人给予表彰、奖励。
县级以上职责
-/
def check_643b93908dd5_4 : Rule := ⟨.countyUp, "县级以上人民政府", "对为民族团结进步事业做出突出贡献的单位和个人给予表彰、奖励", false⟩
theorem rule_643b93908dd5_4 (xs : List Entry) :
    review check_643b93908dd5_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_643b93908dd5_4 x :=
  witness _ _
example : tests check_643b93908dd5_4 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国气象法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817b63b895017b778b4d147f43
原文节选
第十条（节选）　任何组织和个人不得侵占、损毁或者擅自移动气象设施。
普遍禁止
-/
def check_33a8cb61dc35_10 : Rule := ⟨.publicActors, "任何组织和个人", "侵占、损毁或者擅自移动气象设施", true⟩
theorem rule_33a8cb61dc35_10 (xs : List Entry) :
    review check_33a8cb61dc35_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_33a8cb61dc35_10 x :=
  witness _ _
example : tests check_33a8cb61dc35_10 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国水法》办法》
https://flk.npc.gov.cn/detail?id=ff80818188c8adb8018906a2f75b4585
原文节选
第十八条（节选）　县级以上人民政府水行政主管部门应当加强对水工程安全的技术指导和监督管理。
县级以上职责
-/
def check_85db4955626b_18 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "加强对水工程安全的技术指导和监督管理", false⟩
theorem rule_85db4955626b_18 (xs : List Entry) :
    review check_85db4955626b_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_85db4955626b_18 x :=
  witness _ _
example : tests check_85db4955626b_18 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国法治宣传教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eb0a2cee11cc3
原文节选
第四条（节选）　乡镇人民政府、街道办事处应当在法定职责范围内做好法治宣传教育工作。
乡镇和街道职责
-/
def check_2eaf0377d442_4 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "在法定职责范围内做好法治宣传教育工作", false⟩
theorem rule_2eaf0377d442_4 (xs : List Entry) :
    review check_2eaf0377d442_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2eaf0377d442_4 x :=
  witness _ _
example : tests check_2eaf0377d442_4 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国法治宣传教育法》办法》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019eb0a2cee11cc3
原文节选
第八条（节选）　县级以上人民政府司法行政部门应当会同有关部门建立健全国家工作人员分级分类学法考法制度。
县级以上职责
-/
def check_2eaf0377d442_8 : Rule := ⟨.countyUp, "县级以上人民政府司法行政部门", "会同有关部门建立健全国家工作人员分级分类学法考法制度", false⟩
theorem rule_2eaf0377d442_8 (xs : List Entry) :
    review check_2eaf0377d442_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_2eaf0377d442_8 x :=
  witness _ _
example : tests check_2eaf0377d442_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第九条（节选）　县级以上人民政府应当组织有关部门、单位定期研究解决本行政区域内消防工作的重大问题，督促落实消防工作职责。
县级以上职责
-/
def check_043552042f00_9 : Rule := ⟨.countyUp, "县级以上人民政府", "组织有关部门、单位定期研究解决本行政区域内消防工作的重大问题，督促落实消防工作职责", false⟩
theorem rule_043552042f00_9 (xs : List Entry) :
    review check_043552042f00_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_043552042f00_9 x :=
  witness _ _
example : tests check_043552042f00_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国消防法》办法》
https://flk.npc.gov.cn/detail?id=ff808181927f0e7b0193f2640fad4a86
原文节选
第十条（节选）　乡镇人民政府、街道办事处应当建立健全消防工作领导机构，确定消防安全管理人，保证必要的消防安全工作经费，指导、支持、帮助村（居）民委员会和驻地单位开展群众性消防工作，组织或者协助做好火灾事故和其他灾害事故善后处理工作。
乡镇和街道职责
-/
def check_043552042f00_10 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "建立健全消防工作领导机构，确定消防安全管理人，保证必要的消防安全工作经费，指导、支持、帮助村（居）民委员会和驻地单位开展群众性消防工作，组织或者协助做好火灾事故和其他灾害事故善后处理工作", false⟩
theorem rule_043552042f00_10 (xs : List Entry) :
    review check_043552042f00_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_043552042f00_10 x :=
  witness _ _
example : tests check_043552042f00_10 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第十条（节选）　县级以上人民政府财政、税务等行政主管部门应当按照国家规定，落实有利于清洁生产的财政税收政策。
县级以上职责
-/
def check_60933b87521f_10 : Rule := ⟨.countyUp, "县级以上人民政府财政、税务等行政主管部门", "按照国家规定，落实有利于清洁生产的财政税收政策", false⟩
theorem rule_60933b87521f_10 (xs : List Entry) :
    review check_60933b87521f_10 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60933b87521f_10 x :=
  witness _ _
example : tests check_60933b87521f_10 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国清洁生产促进法》办法》
https://flk.npc.gov.cn/detail?id=ff808081752b7d430176b1a842ea3f28
原文节选
第二十八条（节选）　县级以上人民政府组织、协调清洁生产促进工作的部门和生态环境等行政主管部门应当加强对相关咨询服务机构的指导和监督。
县级以上职责
-/
def check_60933b87521f_28 : Rule := ⟨.countyUp, "县级以上人民政府组织、协调清洁生产促进工作的部门和生态环境等行政主管部门", "加强对相关咨询服务机构的指导和监督", false⟩
theorem rule_60933b87521f_28 (xs : List Entry) :
    review check_60933b87521f_28 xs = .conflict ↔ ∃ x ∈ xs, contrary check_60933b87521f_28 x :=
  witness _ _
example : tests check_60933b87521f_28 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08d43017bc2e92c2f00e3
原文节选
第三条（节选）　县级以上人民政府必须加强对矿山安全工作的领导，贯彻执行矿山安全法律、法规，督促有关部门和矿山企业在保障安全的前提下发展生产。
县级以上职责
-/
def check_fd41d37ee818_3 : Rule := ⟨.countyUp, "县级以上人民政府", "加强对矿山安全工作的领导，贯彻执行矿山安全法律、法规，督促有关部门和矿山企业在保障安全的前提下发展生产", false⟩
theorem rule_fd41d37ee818_3 (xs : List Entry) :
    review check_fd41d37ee818_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_fd41d37ee818_3 x :=
  witness _ _
example : tests check_fd41d37ee818_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国突发事件应对法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176938f6b721774
原文节选
第十三条（节选）　乡镇人民政府、街道办事处应当根据实际情况制定突发事件应急预案。
乡镇和街道职责
-/
def check_29affa43c86a_13 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "根据实际情况制定突发事件应急预案", false⟩
theorem rule_29affa43c86a_13 (xs : List Entry) :
    review check_29affa43c86a_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_29affa43c86a_13 x :=
  witness _ _
example : tests check_29affa43c86a_13 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国红十字会法》办法》
https://flk.npc.gov.cn/detail?id=ff80818189e35e490189fbe203782b4d
原文节选
第三条（节选）　县级以上人民政府应当将红十字应急救援工作纳入政府应急响应体系，将红十字救援队伍、仓储设施、物资储备、信息保障等列入当地应急体系规划建设。
县级以上职责
-/
def check_d16895b023b7_3 : Rule := ⟨.countyUp, "县级以上人民政府", "将红十字应急救援工作纳入政府应急响应体系，将红十字救援队伍、仓储设施、物资储备、信息保障等列入当地应急体系规划建设", false⟩
theorem rule_d16895b023b7_3 (xs : List Entry) :
    review check_d16895b023b7_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_d16895b023b7_3 x :=
  witness _ _
example : tests check_d16895b023b7_3 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第十八条（节选）　乡镇人民政府、街道办事处应当加强对配套建设的社区居家养老服务设施和网点的运营管理。
乡镇和街道职责
-/
def check_7771e2965c12_18 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "加强对配套建设的社区居家养老服务设施和网点的运营管理", false⟩
theorem rule_7771e2965c12_18 (xs : List Entry) :
    review check_7771e2965c12_18 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7771e2965c12_18 x :=
  witness _ _
example : tests check_7771e2965c12_18 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国老年人权益保障法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc08c03017bc2edaf4a00eb
原文节选
第十九条（节选）　村民委员会、居民委员会应当建立老年人信息档案和日常联络制度，了解老年人特别是困难家庭和单独居住老年人的生活状况。
村居委员会职责
-/
def check_7771e2965c12_19 : Rule := ⟨.committees, "村民委员会、居民委员会", "建立老年人信息档案和日常联络制度，了解老年人特别是困难家庭和单独居住老年人的生活状况", false⟩
theorem rule_7771e2965c12_19 (xs : List Entry) :
    review check_7771e2965c12_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_7771e2965c12_19 x :=
  witness _ _
example : tests check_7771e2965c12_19 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国道路交通安全法》办法》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b17278082f91
原文节选
第三条（节选）　乡镇人民政府、街道办事处应当按照职责做好本辖区内的道路交通安全管理工作，加强道路交通安全宣传教育，发挥当地公安派出所、农机管理单位、村（居）民委员会以及驾驶人协会的管理、劝导作用，督促有关单位落实道路交通安全责任制，及时消除安全隐患。
乡镇和街道职责
-/
def check_bd2f37a387fe_3 : Rule := ⟨.townAndStreet, "乡镇人民政府、街道办事处", "按照职责做好本辖区内的道路交通安全管理工作，加强道路交通安全宣传教育，发挥当地公安派出所、农机管理单位、村（居）民委员会以及驾驶人协会的管理、劝导作用，督促有关单位落实道路交通安全责任制，及时消除安全隐患", false⟩
theorem rule_bd2f37a387fe_3 (xs : List Entry) :
    review check_bd2f37a387fe_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_bd2f37a387fe_3 x :=
  witness _ _
example : tests check_bd2f37a387fe_3 .township .street .county =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省实施《中华人民共和国预防未成年人犯罪法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817bc2fb63017bc301f412003e
原文节选
第二条（节选）　县级以上人民政府应当采取措施，完善制度，组织、协调有关部门和其他社会组织，做好本行政区域预防未成年人犯罪工作。
县级以上职责
-/
def check_edab4d55ca21_2 : Rule := ⟨.countyUp, "县级以上人民政府", "采取措施，完善制度，组织、协调有关部门和其他社会组织，做好本行政区域预防未成年人犯罪工作", false⟩
theorem rule_edab4d55ca21_2 (xs : List Entry) :
    review check_edab4d55ca21_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_edab4d55ca21_2 x :=
  witness _ _
example : tests check_edab4d55ca21_2 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第二十条（节选）　村民委员会、居民委员会应当设立社区家长学校，面向村民、居民开展家庭教育知识宣传和指导服务，每年至少组织两次家庭教育指导和两次家庭教育实践活动。
村居委员会职责
-/
def check_1a7c0d9fe3ff_20 : Rule := ⟨.committees, "村民委员会、居民委员会", "设立社区家长学校，面向村民、居民开展家庭教育知识宣传和指导服务，每年至少组织两次家庭教育指导和两次家庭教育实践活动", false⟩
theorem rule_1a7c0d9fe3ff_20 (xs : List Entry) :
    review check_1a7c0d9fe3ff_20 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1a7c0d9fe3ff_20 x :=
  witness _ _
example : tests check_1a7c0d9fe3ff_20 .village .residents .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省家庭教育促进条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178246ce1723d1e
原文节选
第二十二条（节选）　县级以上人民政府有关部门应当加强对从事家庭教育服务的机构的规范和管理，将从事家庭教育服务机构的注册信息和行政处罚信息向社会公开。
县级以上职责
-/
def check_1a7c0d9fe3ff_22 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "加强对从事家庭教育服务的机构的规范和管理，将从事家庭教育服务机构的注册信息和行政处罚信息向社会公开", false⟩
theorem rule_1a7c0d9fe3ff_22 (xs : List Entry) :
    review check_1a7c0d9fe3ff_22 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1a7c0d9fe3ff_22 x :=
  witness _ _
example : tests check_1a7c0d9fe3ff_22 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省小型农田水利条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161288167403aa3
原文节选
第七条（节选）　县级以上人民政府水行政主管部门应当会同发展和改革、财政、国土资源、农业等有关部门根据国民经济和社会发展规划、农业发展规划、土地利用总体规划，编制小型农田水利规划，报本级人民政府批准后组织实施，并报上一级人民政府水行政主管部门备案。
县级以上职责
-/
def check_1dfa1eef3b32_7 : Rule := ⟨.countyUp, "县级以上人民政府水行政主管部门", "会同发展和改革、财政、国土资源、农业等有关部门根据国民经济和社会发展规划、农业发展规划、土地利用总体规划，编制小型农田水利规划，报本级人民政府批准后组织实施，并报上一级人民政府水行政主管部门备案", false⟩
theorem rule_1dfa1eef3b32_7 (xs : List Entry) :
    review check_1dfa1eef3b32_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1dfa1eef3b32_7 x :=
  witness _ _
example : tests check_1dfa1eef3b32_7 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省建设工程勘察设计管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128816b993aa7
原文节选
第四十二条（节选）　任何单位和个人不得以任何理由要求勘察设计单位在勘察设计中违反法律、法规和建设工程质量、安全标准，降低工程质量。
普遍禁止
-/
def check_3a45e4edce13_42 : Rule := ⟨.publicActors, "任何单位和个人", "以任何理由要求勘察设计单位在勘察设计中违反法律、法规和建设工程质量、安全标准，降低工程质量", true⟩
theorem rule_3a45e4edce13_42 (xs : List Entry) :
    review check_3a45e4edce13_42 xs = .conflict ↔ ∃ x ∈ xs, contrary check_3a45e4edce13_42 x :=
  witness _ _
example : tests check_3a45e4edce13_42 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省开发区条例》
https://flk.npc.gov.cn/detail?id=ff808181927f0931019490a55f4c41ab
原文节选
第九条（节选）　县级以上人民政府应当制定完善开发区权责清单，依照法定程序将开发区确实需要且能够有效承接的经济管理权限下放给开发区。
县级以上职责
-/
def check_119c4f63454a_9 : Rule := ⟨.countyUp, "县级以上人民政府", "制定完善开发区权责清单，依照法定程序将开发区确实需要且能够有效承接的经济管理权限下放给开发区", false⟩
theorem rule_119c4f63454a_9 (xs : List Entry) :
    review check_119c4f63454a_9 xs = .conflict ↔ ∃ x ∈ xs, contrary check_119c4f63454a_9 x :=
  witness _ _
example : tests check_119c4f63454a_9 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第四条（节选）　各级人民政府以及有关部门应当树立开放理念，增强开放意识，加强开放型经济相关法律法规、政策和工作举措、成效等的宣传、解读，充分发挥新闻媒体作用，在全社会营造促进开放型经济发展的良好氛围。
各级职责
-/
def check_30369ea3c088_4 : Rule := ⟨.localLevels, "各级人民政府以及有关部门", "树立开放理念，增强开放意识，加强开放型经济相关法律法规、政策和工作举措、成效等的宣传、解读，充分发挥新闻媒体作用，在全社会营造促进开放型经济发展的良好氛围", false⟩
theorem rule_30369ea3c088_4 (xs : List Entry) :
    review check_30369ea3c088_4 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30369ea3c088_4 x :=
  witness _ _
example : tests check_30369ea3c088_4 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第七条（节选）　各级人民政府以及有关部门应当对涉及新技术、新产业、新业态、新模式的外来投资区分不同情况制定相应的监管规则和标准，实行包容审慎监管。
各级职责
-/
def check_30369ea3c088_7 : Rule := ⟨.localLevels, "各级人民政府以及有关部门", "对涉及新技术、新产业、新业态、新模式的外来投资区分不同情况制定相应的监管规则和标准，实行包容审慎监管", false⟩
theorem rule_30369ea3c088_7 (xs : List Entry) :
    review check_30369ea3c088_7 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30369ea3c088_7 x :=
  witness _ _
example : tests check_30369ea3c088_7 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第十九条（节选）　县级以上人民政府应当强化开发区主阵地作用，创新产业承接方式，优化产业承接布局和转移合作模式，推动建立完善跨区域产业转移利益共享机制。
县级以上职责
-/
def check_30369ea3c088_19 : Rule := ⟨.countyUp, "县级以上人民政府", "强化开发区主阵地作用，创新产业承接方式，优化产业承接布局和转移合作模式，推动建立完善跨区域产业转移利益共享机制", false⟩
theorem rule_30369ea3c088_19 (xs : List Entry) :
    review check_30369ea3c088_19 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30369ea3c088_19 x :=
  witness _ _
example : tests check_30369ea3c088_19 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第二十六条（节选）　县级以上人民政府商务、发展和改革、市场监督管理等有关部门应当编制和公布外来投资、对外投资、对外贸易等政务服务事项目录以及办事指南，明确服务事项办理条件、工作流程和办理时限等内容。
县级以上职责
-/
def check_30369ea3c088_26 : Rule := ⟨.countyUp, "县级以上人民政府商务、发展和改革、市场监督管理等有关部门", "编制和公布外来投资、对外投资、对外贸易等政务服务事项目录以及办事指南，明确服务事项办理条件、工作流程和办理时限等内容", false⟩
theorem rule_30369ea3c088_26 (xs : List Entry) :
    review check_30369ea3c088_26 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30369ea3c088_26 x :=
  witness _ _
example : tests check_30369ea3c088_26 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第三十五条（节选）　县级以上人民政府及其有关部门应当建立涉外法律风险数据库，编制企业境外经营合规指引，建立健全多部门联动的对外投资安全风险分级预警和应急处置机制，指导企业防范风险，及时妥善处置境外突发事件。
县级以上职责
-/
def check_30369ea3c088_35 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "建立涉外法律风险数据库，编制企业境外经营合规指引，建立健全多部门联动的对外投资安全风险分级预警和应急处置机制，指导企业防范风险，及时妥善处置境外突发事件", false⟩
theorem rule_30369ea3c088_35 (xs : List Entry) :
    review check_30369ea3c088_35 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30369ea3c088_35 x :=
  witness _ _
example : tests check_30369ea3c088_35 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省开放型经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819aedd63e019b24a5c8d46d65
原文节选
第三十九条（节选）　各级人民政府以及有关部门、监察机关、人民法院、人民检察院应当建立健全开放型经济保障和促进投诉、举报工作机制。
各级职责
-/
def check_30369ea3c088_39 : Rule := ⟨.localLevels, "各级人民政府以及有关部门、监察机关、人民法院、人民检察院", "建立健全开放型经济保障和促进投诉、举报工作机制", false⟩
theorem rule_30369ea3c088_39 (xs : List Entry) :
    review check_30369ea3c088_39 xs = .conflict ↔ ∃ x ∈ xs, contrary check_30369ea3c088_39 x :=
  witness _ _
example : tests check_30369ea3c088_39 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第三条（节选）　各级人民政府应当采取有效措施，落实各项优抚政策，鼓励应征公民服现役。
各级职责
-/
def check_aee67845f267_3 : Rule := ⟨.localLevels, "各级人民政府", "采取有效措施，落实各项优抚政策，鼓励应征公民服现役", false⟩
theorem rule_aee67845f267_3 (xs : List Entry) :
    review check_aee67845f267_3 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aee67845f267_3 x :=
  witness _ _
example : tests check_aee67845f267_3 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第二十五条（节选）　任何单位和个人不得阻挠公民履行兵役义务。
普遍禁止
-/
def check_aee67845f267_25 : Rule := ⟨.publicActors, "任何单位和个人", "阻挠公民履行兵役义务", true⟩
theorem rule_aee67845f267_25 (xs : List Entry) :
    review check_aee67845f267_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aee67845f267_25 x :=
  witness _ _
example : tests check_aee67845f267_25 .unit .person .other =
    [.conflict, .clear, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省征兵工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161287629c63413
原文节选
第三十三条（节选）　县级以上人民政府应当将优待金的支出纳入财政预算。
县级以上职责
-/
def check_aee67845f267_33 : Rule := ⟨.countyUp, "县级以上人民政府", "将优待金的支出纳入财政预算", false⟩
theorem rule_aee67845f267_33 (xs : List Entry) :
    review check_aee67845f267_33 xs = .conflict ↔ ∃ x ∈ xs, contrary check_aee67845f267_33 x :=
  witness _ _
example : tests check_aee67845f267_33 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省扶持革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826770f6902
原文节选
第二条（节选）　各级人民政府应当重点扶持革命老区贫困县（市、区）、乡（镇）、村的发展。
各级职责
-/
def check_6e03cfe2ca23_2 : Rule := ⟨.localLevels, "各级人民政府", "重点扶持革命老区贫困县（市、区）、乡（镇）、村的发展", false⟩
theorem rule_6e03cfe2ca23_2 (xs : List Entry) :
    review check_6e03cfe2ca23_2 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6e03cfe2ca23_2 x :=
  witness _ _
example : tests check_6e03cfe2ca23_2 .township .province .street =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省扶持革命老区发展条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612826770f6902
原文节选
第十三条（节选）　县级以上人民政府应当科学规划，合理实施，并按照国家和省的规定给予搬迁人口补助和有关优惠。
县级以上职责
-/
def check_6e03cfe2ca23_13 : Rule := ⟨.countyUp, "县级以上人民政府", "科学规划，合理实施，并按照国家和省的规定给予搬迁人口补助和有关优惠", false⟩
theorem rule_6e03cfe2ca23_13 (xs : List Entry) :
    review check_6e03cfe2ca23_13 xs = .conflict ↔ ∃ x ∈ xs, contrary check_6e03cfe2ca23_13 x :=
  witness _ _
example : tests check_6e03cfe2ca23_13 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第十一条（节选）　县级以上人民政府有关部门应当在资金、物资、技术、信息等方面提供优惠条件，帮助民族乡和少数民族人口较多的乡、镇合理开发资源，发展特色产业。
县级以上职责
-/
def check_1f3a8252a692_11 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "在资金、物资、技术、信息等方面提供优惠条件，帮助民族乡和少数民族人口较多的乡、镇合理开发资源，发展特色产业", false⟩
theorem rule_1f3a8252a692_11 (xs : List Entry) :
    review check_1f3a8252a692_11 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f3a8252a692_11 x :=
  witness _ _
example : tests check_1f3a8252a692_11 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省散居少数民族工作条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05bfaba8e59fb
原文节选
第二十五条（节选）　县级以上人民政府有关部门应当加强清真食品监督管理，依法维护清真食品市场生产经营秩序。
县级以上职责
-/
def check_1f3a8252a692_25 : Rule := ⟨.countyUp, "县级以上人民政府有关部门", "加强清真食品监督管理，依法维护清真食品市场生产经营秩序", false⟩
theorem rule_1f3a8252a692_25 (xs : List Entry) :
    review check_1f3a8252a692_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_1f3a8252a692_25 x :=
  witness _ _
example : tests check_1f3a8252a692_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905dca64ee31ff
原文节选
第八条（节选）　县级以上人民政府及其有关部门应当通过产业政策引导、社会资本引入、应用模式创新、强化合作交流等方式，引导企业和其他组织依法有序开放自有数据资源。
县级以上职责
-/
def check_c2d46740049a_8 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "通过产业政策引导、社会资本引入、应用模式创新、强化合作交流等方式，引导企业和其他组织依法有序开放自有数据资源", false⟩
theorem rule_c2d46740049a_8 (xs : List Entry) :
    review check_c2d46740049a_8 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2d46740049a_8 x :=
  witness _ _
example : tests check_c2d46740049a_8 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905dca64ee31ff
原文节选
第二十一条（节选）　县级以上人民政府及其有关部门应当建立多元化资金投入和保障机制，统筹相关财政性资金，加大对数字经济关键核心技术攻关、重大创新平台和产业载体建设、典型示范应用和重大项目建设等方面的资金支持力度。
县级以上职责
-/
def check_c2d46740049a_21 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "建立多元化资金投入和保障机制，统筹相关财政性资金，加大对数字经济关键核心技术攻关、重大创新平台和产业载体建设、典型示范应用和重大项目建设等方面的资金支持力度", false⟩
theorem rule_c2d46740049a_21 (xs : List Entry) :
    review check_c2d46740049a_21 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2d46740049a_21 x :=
  witness _ _
example : tests check_c2d46740049a_21 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省数字经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a01905dca64ee31ff
原文节选
第二十五条（节选）　县级以上人民政府及其有关部门应当建立数字经济统计监测机制，开展数字经济统计、分析，依法向社会公布。
县级以上职责
-/
def check_c2d46740049a_25 : Rule := ⟨.countyUp, "县级以上人民政府及其有关部门", "建立数字经济统计监测机制，开展数字经济统计、分析，依法向社会公布", false⟩
theorem rule_c2d46740049a_25 (xs : List Entry) :
    review check_c2d46740049a_25 xs = .conflict ↔ ∃ x ∈ xs, contrary check_c2d46740049a_25 x :=
  witness _ _
example : tests check_c2d46740049a_25 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

/- 《湖南省数据条例》
https://flk.npc.gov.cn/detail?id=ff80818199e72c4f019a1a9190d74e0f
原文节选
第二十三条（节选）　县级以上人民政府应当推动公共数据依法有序向社会开放，优先开放与民生紧密相关、社会需求迫切的公共数据。
县级以上职责
-/
def check_466adab482f1_23 : Rule := ⟨.countyUp, "县级以上人民政府", "推动公共数据依法有序向社会开放，优先开放与民生紧密相关、社会需求迫切的公共数据", false⟩
theorem rule_466adab482f1_23 (xs : List Entry) :
    review check_466adab482f1_23 xs = .conflict ↔ ∃ x ∈ xs, contrary check_466adab482f1_23 x :=
  witness _ _
example : tests check_466adab482f1_23 .county .province .township =
    [.clear, .conflict, .outside, .pending, .pending, .outside, .outside, .conflict] := by rfl

end LocalLaw.Supplement
