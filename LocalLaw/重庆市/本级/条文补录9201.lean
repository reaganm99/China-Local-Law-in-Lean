import LocalLaw.TermCases

/- 按本法规中的词义核对同一对象。属类、前文全部限定及“包括”后的列举分别核实。
“包括”未列出的情形须另核，不把示例直接作为充要条件。
仅核对本处释义。内部要件、效力和其他条文的适用另核。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.TermCases

/- 《重庆市专业技术人员继续教育条例》
https://flk.npc.gov.cn/detail?id=ff8081819998eb470199cd25238152ea
原文节选
第二条（节选）　本条例所称专业技术人员继续教育，是指对在职专业技术人员进行知识和技能更新、补充、拓展和提高，完善其知识结构，提高专业技术水平和创新能力的教育。
术语与末尾属类同一对象核对
-/
def check_a0da3fb73045_2 : Rule :=
  ⟨"专业技术人员继续教育", "对在职专业技术人员进行知识和技能更新、补充、拓展和提高，完善其知识结构，提高专业技术水平和创新能力", "教育", none⟩
theorem rule_a0da3fb73045_2 (e : Evidence) :
    positive (review check_a0da3fb73045_2 e) ↔ confirmed check_a0da3fb73045_2 e :=
  positive_iff check_a0da3fb73045_2 e
example : tests check_a0da3fb73045_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市人力资源市场条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173d6459a5d2e8c
原文节选
第三条（节选）　经营性人力资源服务机构，是指依法设立的从事人力资源服务经营活动的机构。
术语与末尾属类同一对象核对
-/
def check_36aa6ed1d30c_3 : Rule :=
  ⟨"经营性人力资源服务机构", "依法设立的从事人力资源服务经营活动", "机构", none⟩
theorem rule_36aa6ed1d30c_3 (e : Evidence) :
    positive (review check_36aa6ed1d30c_3 e) ↔ confirmed check_36aa6ed1d30c_3 e :=
  positive_iff check_36aa6ed1d30c_3 e
example : tests check_36aa6ed1d30c_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市人民代表大会代表议案工作条例》
https://flk.npc.gov.cn/detail?id=ff80818181800c690181805ee30c0720
原文节选
第二条（节选）　本条例所称代表议案，是指市人民代表大会一个代表团或者代表十人以上联名，向市人民代表大会提出的、属于市人民代表大会职权范围内的、要求列入市人民代表大会及其常务委员会会议议程进行审议的议事原案。
术语与末尾属类同一对象核对
-/
def check_60e5784da9e6_2 : Rule :=
  ⟨"代表议案", "市人民代表大会一个代表团或者代表十人以上联名，向市人民代表大会提出的、属于市人民代表大会职权范围内的、要求列入市人民代表大会及其常务委员会会议议程进行审议", "议事原案", none⟩
theorem rule_60e5784da9e6_2 (e : Evidence) :
    positive (review check_60e5784da9e6_2 e) ↔ confirmed check_60e5784da9e6_2 e :=
  positive_iff check_60e5784da9e6_2 e
example : tests check_60e5784da9e6_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市公共汽车客运条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05abcf0cc4d46
原文节选
第六十五条（节选）　（一）公共汽车客运，是指在规定的运行区域内，运用符合国家有关标准和规定的公共汽电车和公共汽车客运服务设施，按照核准的线路、路号、站点、班次、时间和票价运营，为社会公众提供基本出行服务的活动。
分项释义同一对象核对
-/
def check_e8bbcef12b25_65 : Rule :=
  ⟨"公共汽车客运", "在规定的运行区域内，运用符合国家有关标准和规定的公共汽电车和公共汽车客运服务设施，按照核准的线路、路号、站点、班次、时间和票价运营，为社会公众提供基本出行服务", "活动", none⟩
theorem rule_e8bbcef12b25_65 (e : Evidence) :
    positive (review check_e8bbcef12b25_65 e) ↔ confirmed check_e8bbcef12b25_65 e :=
  positive_iff check_e8bbcef12b25_65 e
example : tests check_e8bbcef12b25_65 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市养老服务条例》
https://flk.npc.gov.cn/detail?id=ff8081819e48b3aa019ed9a5f99d504d
原文节选
第七十条（节选）　（一）提供养老服务的机构，是指养老机构、提供居家和社区养老服务的机构，以及其他为老年人提供养老服务的机构。
分项释义同一对象核对
-/
def check_d1e863f783fb_70 : Rule :=
  ⟨"提供养老服务的机构", "养老机构、提供居家和社区养老服务的机构，以及其他为老年人提供养老服务", "机构", none⟩
theorem rule_d1e863f783fb_70 (e : Evidence) :
    positive (review check_d1e863f783fb_70 e) ↔ confirmed check_d1e863f783fb_70 e :=
  positive_iff check_d1e863f783fb_70 e
example : tests check_d1e863f783fb_70 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff8081817ddb1774017de131d0170b50
原文节选
第五十二条（节选）　（一）被征收房屋类似房地产，是指与被征收房屋的区位、用途、权利性质、品质、新旧程度、规模、建筑结构等相同或者相似的房地产。
分项释义同一对象核对
-/
def check_5ece454ddfa6_52 : Rule :=
  ⟨"被征收房屋类似房地产", "与被征收房屋的区位、用途、权利性质、品质、新旧程度、规模、建筑结构等相同或者相似", "房地产", none⟩
theorem rule_5ece454ddfa6_52 (e : Evidence) :
    positive (review check_5ece454ddfa6_52 e) ↔ confirmed check_5ece454ddfa6_52 e :=
  positive_iff check_5ece454ddfa6_52 e
example : tests check_5ece454ddfa6_52 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第三十一条（节选）　本条例所称初始登记，是指对新建房屋所有权，新确认取得的集体土地所有权、土地使用权、地役权、土地房屋抵押权等进行的登记。
术语与末尾属类同一对象核对
-/
def check_093e81c0475a_31 : Rule :=
  ⟨"初始登记", "对新建房屋所有权，新确认取得的集体土地所有权、土地使用权、地役权、土地房屋抵押权等进行", "登记", none⟩
theorem rule_093e81c0475a_31 (e : Evidence) :
    positive (review check_093e81c0475a_31 e) ↔ confirmed check_093e81c0475a_31 e :=
  positive_iff check_093e81c0475a_31 e
example : tests check_093e81c0475a_31 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第四十七条（节选）　本条例所称转移登记，是指因土地房屋登记权利主体或者份额发生改变而进行的登记。
术语与末尾属类同一对象核对
-/
def check_093e81c0475a_47 : Rule :=
  ⟨"转移登记", "因土地房屋登记权利主体或者份额发生改变而进行", "登记", none⟩
theorem rule_093e81c0475a_47 (e : Evidence) :
    positive (review check_093e81c0475a_47 e) ↔ confirmed check_093e81c0475a_47 e :=
  positive_iff check_093e81c0475a_47 e
example : tests check_093e81c0475a_47 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第五十五条（节选）　本条例所称变更登记，是指土地房屋坐落、用途、权利人姓名、名称等内容发生变更，土地房屋实际权利归属未发生变动而进行的登记。
术语与末尾属类同一对象核对
-/
def check_093e81c0475a_55 : Rule :=
  ⟨"变更登记", "土地房屋坐落、用途、权利人姓名、名称等内容发生变更，土地房屋实际权利归属未发生变动而进行", "登记", none⟩
theorem rule_093e81c0475a_55 (e : Evidence) :
    positive (review check_093e81c0475a_55 e) ↔ confirmed check_093e81c0475a_55 e :=
  positive_iff check_093e81c0475a_55 e
example : tests check_093e81c0475a_55 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市土地房屋权属登记条例》
https://flk.npc.gov.cn/detail?id=ff80818179c0e42e0179efd7561d7786
原文节选
第七十七条（节选）　本条例所称更正登记，是指对不动产登记簿记载事项错误进行更正的登记。
术语与末尾属类同一对象核对
-/
def check_093e81c0475a_77 : Rule :=
  ⟨"更正登记", "对不动产登记簿记载事项错误进行更正", "登记", none⟩
theorem rule_093e81c0475a_77 (e : Evidence) :
    positive (review check_093e81c0475a_77 e) ↔ confirmed check_093e81c0475a_77 e :=
  positive_iff check_093e81c0475a_77 e
example : tests check_093e81c0475a_77 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市城镇房地产交易管理条例》
https://flk.npc.gov.cn/detail?id=ff8081817e9b2546017f0166a7927287
原文节选
第七十二条（节选）　（一）房地产转让，是指房地产权利人通过合法方式将其房屋所有权连同该房屋占用范围内的国有土地使用权转移给他人的行为。
分项释义同一对象核对
-/
def check_5ac1555f3637_72 : Rule :=
  ⟨"房地产转让", "房地产权利人通过合法方式将其房屋所有权连同该房屋占用范围内的国有土地使用权转移给他人", "行为", none⟩
theorem rule_5ac1555f3637_72 (e : Evidence) :
    positive (review check_5ac1555f3637_72 e) ↔ confirmed check_5ac1555f3637_72 e :=
  positive_iff check_5ac1555f3637_72 e
example : tests check_5ac1555f3637_72 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市大气污染防治条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54ab801a05aba6caa4d0a
原文节选
第八十六条（节选）　本条例所称专用烟道，是指供餐饮服务、加工服务、服装干洗和机动车维修等项目排放油烟、废气、异味的专用通道。
术语与末尾属类同一对象核对
-/
def check_01c5111672d9_86 : Rule :=
  ⟨"专用烟道", "供餐饮服务、加工服务、服装干洗和机动车维修等项目排放油烟、废气、异味", "专用通道", none⟩
theorem rule_01c5111672d9_86 (e : Evidence) :
    positive (review check_01c5111672d9_86 e) ↔ confirmed check_01c5111672d9_86 e :=
  positive_iff check_01c5111672d9_86 e
example : tests check_01c5111672d9_86 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市天然气管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb6a291f86016b730ba8d7235e
原文节选
第六十四条（节选）　（三）天然气供应企业，是指拥有稳定且可供的天然气资源，通过天然气基础设施销售天然气的企业。
分项释义同一对象核对
-/
def check_bb459f0b56b4_64 : Rule :=
  ⟨"天然气供应企业", "拥有稳定且可供的天然气资源，通过天然气基础设施销售天然气", "企业", none⟩
theorem rule_bb459f0b56b4_64 (e : Evidence) :
    positive (review check_bb459f0b56b4_64 e) ↔ confirmed check_bb459f0b56b4_64 e :=
  positive_iff check_bb459f0b56b4_64 e
example : tests check_bb459f0b56b4_64 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市户外广告管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c261c01842d622cc5067f
原文节选
第三十五条（节选）　（一）商业广告，是指以营利为目的，直接或者间接介绍商品或者服务的广告。
分项释义同一对象核对
-/
def check_48c03fe9e630_35 : Rule :=
  ⟨"商业广告", "以营利为目的，直接或者间接介绍商品或者服务", "广告", none⟩
theorem rule_48c03fe9e630_35 (e : Evidence) :
    positive (review check_48c03fe9e630_35 e) ↔ confirmed check_48c03fe9e630_35 e :=
  positive_iff check_48c03fe9e630_35 e
example : tests check_48c03fe9e630_35 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市数据安全管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a64019fff226fd740f4
原文节选
第三条（节选）　本条例所称数据，是指任何以电子或者其他方式对信息的记录。
术语与末尾属类同一对象核对
-/
def check_6bd4072b5580_3 : Rule :=
  ⟨"数据", "任何以电子或者其他方式对信息", "记录", none⟩
theorem rule_6bd4072b5580_3 (e : Evidence) :
    positive (review check_6bd4072b5580_3 e) ↔ confirmed check_6bd4072b5580_3 e :=
  positive_iff check_6bd4072b5580_3 e
example : tests check_6bd4072b5580_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市旅游条例》
https://flk.npc.gov.cn/detail?id=ff808181842c27da01842d59f6580576
原文节选
第七十五条（节选）　本条例所称旅游业，是指利用旅游资源和设施招徕、接待旅游者，为旅游者提供餐饮、住宿、交通、游览、购物、娱乐和信息等服务的综合性产业。
术语与末尾属类同一对象核对
-/
def check_f9de6045d20c_75 : Rule :=
  ⟨"旅游业", "利用旅游资源和设施招徕、接待旅游者，为旅游者提供餐饮、住宿、交通、游览、购物、娱乐和信息等服务", "综合性产业", none⟩
theorem rule_f9de6045d20c_75 (e : Evidence) :
    positive (review check_f9de6045d20c_75 e) ↔ confirmed check_f9de6045d20c_75 e :=
  positive_iff check_f9de6045d20c_75 e
example : tests check_f9de6045d20c_75 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市智能网联汽车发展促进条例》
https://flk.npc.gov.cn/detail?id=ff808181a0bc9b0a01a14368a6bf5df7
原文节选
第四十六条（节选）　（一）道路测试，是指在指定路段或者区域进行的智能网联汽车自动驾驶功能测试活动；
分项释义同一对象核对
-/
def check_9b47cd5a9146_46 : Rule :=
  ⟨"道路测试", "在指定路段或者区域进行", "智能网联汽车自动驾驶功能测试活动", none⟩
theorem rule_9b47cd5a9146_46 (e : Evidence) :
    positive (review check_9b47cd5a9146_46 e) ↔ confirmed check_9b47cd5a9146_46 e :=
  positive_iff check_9b47cd5a9146_46 e
example : tests check_9b47cd5a9146_46 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市未成年人保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128761d993405
原文节选
第六十五条（节选）　本条例所称的学校，是指各级人民政府设立或者政府相关部门根据职权批准设立的全日制小学、全日制普通中学、中等职业技术学校、专门学校、特殊教育学校、幼儿园、托儿所以及其他承担未成年人教育任务的机构。
术语与末尾属类同一对象核对
-/
def check_3319b6f498f7_65 : Rule :=
  ⟨"学校", "各级人民政府设立或者政府相关部门根据职权批准设立的全日制小学、全日制普通中学、中等职业技术学校、专门学校、特殊教育学校、幼儿园、托儿所以及其他承担未成年人教育任务", "机构", none⟩
theorem rule_3319b6f498f7_65 (e : Evidence) :
    positive (review check_3319b6f498f7_65 e) ↔ confirmed check_3319b6f498f7_65 e :=
  positive_iff check_3319b6f498f7_65 e
example : tests check_3319b6f498f7_65 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市水上交通安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d54bac4053e
原文节选
第四十八条（节选）　（五）乡镇自用船舶是指村（居）民个人或者家庭所有，用于农副业生产和生活服务，航行于本乡镇或者相邻乡镇水域的船舶。
分项释义同一对象核对
-/
def check_9ab1719119f5_48 : Rule :=
  ⟨"乡镇自用船舶", "村（居）民个人或者家庭所有，用于农副业生产和生活服务，航行于本乡镇或者相邻乡镇水域", "船舶", none⟩
theorem rule_9ab1719119f5_48 (e : Evidence) :
    positive (review check_9ab1719119f5_48 e) ↔ confirmed check_9ab1719119f5_48 e :=
  positive_iff check_9ab1719119f5_48 e
example : tests check_9ab1719119f5_48 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市港口条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ce44a2b46
原文节选
第三十四条（节选）　（一）港口，是指具有船舶进出、停泊，旅客上下，货物装卸、驳运、储存等功能，具有相应的码头设施，由一定范围的水域和陆域组成的区域。
分项释义同一对象核对
-/
def check_cc0e1a55e400_34 : Rule :=
  ⟨"港口", "具有船舶进出、停泊，旅客上下，货物装卸、驳运、储存等功能，具有相应的码头设施，由一定范围的水域和陆域组成", "区域", none⟩
theorem rule_cc0e1a55e400_34 (e : Evidence) :
    positive (review check_cc0e1a55e400_34 e) ↔ confirmed check_cc0e1a55e400_34 e :=
  positive_iff check_cc0e1a55e400_34 e
example : tests check_cc0e1a55e400_34 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市社会信用条例》
https://flk.npc.gov.cn/detail?id=ff8081817a389099017a40c76662085b
原文节选
第五十六条（节选）　本条例所称社会信用，是指自然人、法人和非法人组织等信用主体，在社会和经济活动中遵守法定义务、履行约定义务、践行承诺的状态。
术语与末尾属类同一对象核对
-/
def check_380fb232551f_56 : Rule :=
  ⟨"社会信用", "自然人、法人和非法人组织等信用主体，在社会和经济活动中遵守法定义务、履行约定义务、践行承诺", "状态", none⟩
theorem rule_380fb232551f_56 (e : Evidence) :
    positive (review check_380fb232551f_56 e) ↔ confirmed check_380fb232551f_56 e :=
  positive_iff check_380fb232551f_56 e
example : tests check_380fb232551f_56 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第三条（节选）　本条例所称绿化，是指对一切宜林、宜竹、宜草、宜花的地段因地制宜地种植树竹花草，保护和扩大国土的绿色植被。
术语与末尾属类同一对象核对
-/
def check_6a51f6bb66ea_3 : Rule :=
  ⟨"绿化", "对一切宜林、宜竹、宜草、宜花的地段因地制宜地种植树竹花草，保护和扩大国土", "绿色植被", none⟩
theorem rule_6a51f6bb66ea_3 (e : Evidence) :
    positive (review check_6a51f6bb66ea_3 e) ↔ confirmed check_6a51f6bb66ea_3 e :=
  positive_iff check_6a51f6bb66ea_3 e
example : tests check_6a51f6bb66ea_3 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市绿化条例》
https://flk.npc.gov.cn/detail?id=ff8081819014efb40190489e7f5c520a
原文节选
第三十条（节选）　本条例所称的森林覆盖率，是指在一定区域内郁闭度达零点二以上的乔木林地、经济林地、竹林地、国家特别规定的灌木林地与农田林网树和村旁、宅旁、水旁、路旁树覆盖面积之和，占该区域幅员总面积的百分数。
术语与末尾属类同一对象核对
-/
def check_6a51f6bb66ea_30 : Rule :=
  ⟨"森林覆盖率", "在一定区域内郁闭度达零点二以上的乔木林地、经济林地、竹林地、国家特别规定的灌木林地与农田林网树和村旁、宅旁、水旁、路旁树覆盖面积之和，占该区域幅员总面积", "百分数", none⟩
theorem rule_6a51f6bb66ea_30 (e : Evidence) :
    positive (review check_6a51f6bb66ea_30 e) ↔ confirmed check_6a51f6bb66ea_30 e :=
  positive_iff check_6a51f6bb66ea_30 e
example : tests check_6a51f6bb66ea_30 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市航道管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b288414018b69d5e7cf2abb
原文节选
第四十五条（节选）　（四）航道养护，是指为保证航道符合相关技术要求而采取的保持或者恢复通航条件的活动。
分项释义同一对象核对
-/
def check_01b1d183b832_45 : Rule :=
  ⟨"航道养护", "为保证航道符合相关技术要求而采取的保持或者恢复通航条件", "活动", none⟩
theorem rule_01b1d183b832_45 (e : Evidence) :
    positive (review check_01b1d183b832_45 e) ↔ confirmed check_01b1d183b832_45 e :=
  positive_iff check_01b1d183b832_45 e
example : tests check_01b1d183b832_45 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市行政事业性收费管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819014e99a019048a229811302
原文节选
第二条（节选）　本条例所称行政性收费，是指国家行政机关或者法律法规授权的组织在依法行使国家行政管理职能过程中向特定对象实施特定管理收取的费用或提供特定服务收取的补偿性费用。
术语与末尾属类同一对象核对
-/
def check_c7cd60342733_2 : Rule :=
  ⟨"行政性收费", "国家行政机关或者法律法规授权的组织在依法行使国家行政管理职能过程中向特定对象实施特定管理收取的费用或提供特定服务收取", "补偿性费用", none⟩
theorem rule_c7cd60342733_2 (e : Evidence) :
    positive (review check_c7cd60342733_2 e) ↔ confirmed check_c7cd60342733_2 e :=
  positive_iff check_c7cd60342733_2 e
example : tests check_c7cd60342733_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市计算机信息系统安全保护条例》
https://flk.npc.gov.cn/detail?id=ff808181842c283a01842d5fc4f80570
原文节选
第二条（节选）　本条例所称的计算机信息系统，是指由计算机及配套的设备、设施（含网络）构成的，按照一定的应用目标和规则对信息进行采集、加工、存储、传输、检索等处理的人机系统。
术语与末尾属类同一对象核对
-/
def check_8424cf1e4166_2 : Rule :=
  ⟨"计算机信息系统", "由计算机及配套的设备、设施（含网络）构成的，按照一定的应用目标和规则对信息进行采集、加工、存储、传输、检索等处理", "人机系统", none⟩
theorem rule_8424cf1e4166_2 (e : Evidence) :
    positive (review check_8424cf1e4166_2 e) ↔ confirmed check_8424cf1e4166_2 e :=
  positive_iff check_8424cf1e4166_2 e
example : tests check_8424cf1e4166_2 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市计量监督管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb6354020aab
原文节选
第四十七条（节选）　（一）公证数据是指面向社会从事检测工作的技术机构，为他人做决定、进行贸易结算、仲裁、裁决所出具的可引起一定法律后果的具有真实性、科学性和合法性的数据；
分项释义同一对象核对
-/
def check_450c84cac489_47 : Rule :=
  ⟨"公证数据", "面向社会从事检测工作的技术机构，为他人做决定、进行贸易结算、仲裁、裁决所出具的可引起一定法律后果的具有真实性、科学性和合法性", "数据", none⟩
theorem rule_450c84cac489_47 (e : Evidence) :
    positive (review check_450c84cac489_47 e) ↔ confirmed check_450c84cac489_47 e :=
  positive_iff check_450c84cac489_47 e
example : tests check_450c84cac489_47 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

/- 《重庆市轨道交通条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05ac09f1f1192
原文节选
第六十七条（节选）　本条例所称轨道交通，是指采用专用轨道导向运行的城市轨道公共客运交通系统，包括地铁系统、轻轨系统、单轨系统、有轨电车、磁浮系统、自动导向轨道交通系统、市域快速轨道系统等。
释义及其明列示例核对
-/
def check_ffbbccced29c_67 : Rule :=
  ⟨"轨道交通", "采用专用轨道导向运行", "城市轨道公共客运交通系统", some "地铁系统、轻轨系统、单轨系统、有轨电车、磁浮系统、自动导向轨道交通系统、市域快速轨道系统等"⟩
theorem rule_ffbbccced29c_67 (e : Evidence) :
    positive (review check_ffbbccced29c_67 e) ↔ confirmed check_ffbbccced29c_67 e :=
  positive_iff check_ffbbccced29c_67 e
example : tests check_ffbbccced29c_67 =
    [.explicitlyListed, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .reviewList, .reviewList, .missingCondition] := by rfl

/- 《重庆市道路运输管理条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a05abc89b1115b
原文节选
第九十四条（节选）　（一）道路运输经营，是指以营利为目的，利用客运、货运车辆为社会公众提供道路运输服务的行为。
分项释义同一对象核对
-/
def check_054a00526d21_94 : Rule :=
  ⟨"道路运输经营", "以营利为目的，利用客运、货运车辆为社会公众提供道路运输服务", "行为", none⟩
theorem rule_054a00526d21_94 (e : Evidence) :
    positive (review check_054a00526d21_94 e) ↔ confirmed check_054a00526d21_94 e :=
  positive_iff check_054a00526d21_94 e
example : tests check_054a00526d21_94 =
    [.coreMatched, .outside, .pending, .separateObjects, .pending, .otherCategory, .pending,
     .missingCondition, .pending, .coreMatched, .coreMatched, .missingCondition] := by rfl

end LocalLaw.Supplement
