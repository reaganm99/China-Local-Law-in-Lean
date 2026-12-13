import LocalLaw.FirstTwoItems

/- 限于第（一）、（二）项，列举归类、履行要求、禁止事项分别处理。
各项内部条件、替代方式、例外及实际发生情况由外部按全文核实。
未命中两项不能据以排除其余情形。自动节选，待人工复核。
-/

namespace LocalLaw.Supplement
open LocalLaw.FirstTwoItems

/- 《山东省历史文化名城名镇名村保护条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df901bec92da9
原文节选
第三十九条（节选）　禁止任何单位或者个人进行下列活动：（一）在历史建筑上刻划、涂污；（二）堆放易燃、易爆和腐蚀性的物品，影响历史建筑安全；
按共同前提逐项核对前两项归属
-/
def check_0e7762a63ea7_39 : Rule :=
  ⟨"禁止任何单位或者个人进行下列活动", .member, "在历史建筑上刻划、涂污", "堆放易燃、易爆和腐蚀性的物品，影响历史建筑安全"⟩
theorem rule_0e7762a63ea7_39 (e : Evidence) (i : Position) :
    review check_0e7762a63ea7_39 e i = .listed ↔
    e.applies check_0e7762a63ea7_39 i (words check_0e7762a63ea7_39 i) = .yes ∧
    e.fact check_0e7762a63ea7_39 i (words check_0e7762a63ea7_39 i) = .yes :=
  positive_iff check_0e7762a63ea7_39 e i
example : tests check_0e7762a63ea7_39 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省国有土地上房屋征收与补偿条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d01742493219073bd
原文节选
第九条（节选）　为了保障国家安全、促进国民经济和社会发展等公共利益的需要，有下列情形之一确需征收房屋的，由市、县级人民政府对国有土地上房屋依法进行征收：（一）国防和外交的需要；（二）由政府组织实施的能源、交通、水利等基础设施建设的需要；
按共同前提逐项核对前两项归属
-/
def check_344b89e5164a_9 : Rule :=
  ⟨"为了保障国家安全、促进国民经济和社会发展等公共利益的需要，有下列情形之一确需征收房屋的，由市、县级人民政府对国有土地上房屋依法进行征收", .member, "国防和外交的需要", "由政府组织实施的能源、交通、水利等基础设施建设的需要"⟩
theorem rule_344b89e5164a_9 (e : Evidence) (i : Position) :
    review check_344b89e5164a_9 e i = .listed ↔
    e.applies check_344b89e5164a_9 i (words check_344b89e5164a_9 i) = .yes ∧
    e.fact check_344b89e5164a_9 i (words check_344b89e5164a_9 i) = .yes :=
  positive_iff check_344b89e5164a_9 e i
example : tests check_344b89e5164a_9 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省建设工程抗震设防条例》
https://flk.npc.gov.cn/detail?id=ff8081818def4e1c018df8fe02c22d02
原文节选
第三十六条（节选）　下列既有建设工程所有权人或者管理单位应当按照国家和省有关规定对建设工程进行抗震性能鉴定：（一）《中华人民共和国防震减灾法》规定需要进行抗震性能鉴定的建设工程；（二）达到设计使用年限需要继续使用的建设工程；
按共同前提逐项核对前两项归属
-/
def check_6d8e39b17234_36 : Rule :=
  ⟨"下列既有建设工程所有权人或者管理单位应当按照国家和省有关规定对建设工程进行抗震性能鉴定", .member, "《中华人民共和国防震减灾法》规定需要进行抗震性能鉴定的建设工程", "达到设计使用年限需要继续使用的建设工程"⟩
theorem rule_6d8e39b17234_36 (e : Evidence) (i : Position) :
    review check_6d8e39b17234_36 e i = .listed ↔
    e.applies check_6d8e39b17234_36 i (words check_6d8e39b17234_36 i) = .yes ∧
    e.fact check_6d8e39b17234_36 i (words check_6d8e39b17234_36 i) = .yes :=
  positive_iff check_6d8e39b17234_36 e i
example : tests check_6d8e39b17234_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省石油天然气管道保护条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178206f83c13974
原文节选
第二十九条（节选）　在管道线路中心线两侧和本条例第四十七条第一项所列管道附属设施周边修建下列建筑物、构筑物的，建筑物、构筑物与管道线路和管道附属设施的距离应当符合国家技术规范的强制性要求：（一）居民小区、学校、幼儿园、养老院、医院、娱乐场所、车站、商场等人口密集的建筑物；（二）变电站、加油站、加气站、储油罐、储气罐等易燃易爆物品的生产、经营、存储场所。
按共同前提逐项核对前两项归属
-/
def check_f8adb0b432aa_29 : Rule :=
  ⟨"在管道线路中心线两侧和本条例第四十七条第一项所列管道附属设施周边修建下列建筑物、构筑物的，建筑物、构筑物与管道线路和管道附属设施的距离应当符合国家技术规范的强制性要求", .member, "居民小区、学校、幼儿园、养老院、医院、娱乐场所、车站、商场等人口密集的建筑物", "变电站、加油站、加气站、储油罐、储气罐等易燃易爆物品的生产、经营、存储场所"⟩
theorem rule_f8adb0b432aa_29 (e : Evidence) (i : Position) :
    review check_f8adb0b432aa_29 e i = .listed ↔
    e.applies check_f8adb0b432aa_29 i (words check_f8adb0b432aa_29 i) = .yes ∧
    e.fact check_f8adb0b432aa_29 i (words check_f8adb0b432aa_29 i) = .yes :=
  positive_iff check_f8adb0b432aa_29 e i
example : tests check_f8adb0b432aa_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第三十六条（节选）　对符合下列情形之一的吸毒人员，公安机关不再实行动态管控，并应当及时更新登记信息：（一）吸毒被查获后，未被认定为吸毒成瘾，并且自被查获之日起三年内没有吸毒行为的；（二）被责令社区戒毒、社区康复，并且自执行之日起三年内没有吸毒行为的，但是拒绝接受社区戒毒、社区康复或者严重违反社区戒毒、社区康复协议的除外；
按共同前提逐项核对前两项归属
-/
def check_6858842852fa_36 : Rule :=
  ⟨"对符合下列情形之一的吸毒人员，公安机关不再实行动态管控，并应当及时更新登记信息", .member, "吸毒被查获后，未被认定为吸毒成瘾，并且自被查获之日起三年内没有吸毒行为的", "被责令社区戒毒、社区康复，并且自执行之日起三年内没有吸毒行为的，但是拒绝接受社区戒毒、社区康复或者严重违反社区戒毒、社区康复协议的除外"⟩
theorem rule_6858842852fa_36 (e : Evidence) (i : Position) :
    review check_6858842852fa_36 e i = .listed ↔
    e.applies check_6858842852fa_36 i (words check_6858842852fa_36 i) = .yes ∧
    e.fact check_6858842852fa_36 i (words check_6858842852fa_36 i) = .yes :=
  positive_iff check_6858842852fa_36 e i
example : tests check_6858842852fa_36 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省禁毒条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283037ac73c0
原文节选
第六十四条（节选）　各级人民政府和公安、司法行政等部门的工作人员有下列行为之一的，由上级人民政府或者主管机关依法给予处分；构成犯罪的，依法追究刑事责任：（一）弄虚作假、隐瞒毒情的；（二）挪用、截留、克扣禁毒经费的；
按共同前提逐项核对前两项归属
-/
def check_6858842852fa_64 : Rule :=
  ⟨"各级人民政府和公安、司法行政等部门的工作人员有下列行为之一的，由上级人民政府或者主管机关依法给予处分；构成犯罪的，依法追究刑事责任", .member, "弄虚作假、隐瞒毒情的", "挪用、截留、克扣禁毒经费的"⟩
theorem rule_6858842852fa_64 (e : Evidence) (i : Position) :
    review check_6858842852fa_64 e i = .listed ↔
    e.applies check_6858842852fa_64 i (words check_6858842852fa_64 i) = .yes ∧
    e.fact check_6858842852fa_64 i (words check_6858842852fa_64 i) = .yes :=
  positive_iff check_6858842852fa_64 e i
example : tests check_6858842852fa_64 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省突发事件应急保障条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b8060a913c7e
原文节选
第九十条（节选）　违反本条例规定，各级人民政府和县级以上人民政府有关部门不履行下列法定职责的，由其上级行政机关或者监察机关责令改正；有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处理：（一）未编制本行政区域应急保障体系建设规划的；（二）未统筹规划应急避难场所的选址和建设的；
按共同前提逐项核对前两项归属
-/
def check_b3e14f148fa0_90 : Rule :=
  ⟨"违反本条例规定，各级人民政府和县级以上人民政府有关部门不履行下列法定职责的，由其上级行政机关或者监察机关责令改正；有下列行为之一的，对直接负责的主管人员和其他直接责任人员依法给予处理", .member, "未编制本行政区域应急保障体系建设规划的", "未统筹规划应急避难场所的选址和建设的"⟩
theorem rule_b3e14f148fa0_90 (e : Evidence) (i : Position) :
    review check_b3e14f148fa0_90 e i = .listed ↔
    e.applies check_b3e14f148fa0_90 i (words check_b3e14f148fa0_90 i) = .yes ∧
    e.fact check_b3e14f148fa0_90 i (words check_b3e14f148fa0_90 i) = .yes :=
  positive_iff check_b3e14f148fa0_90 e i
example : tests check_b3e14f148fa0_90 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省计量条例》
https://flk.npc.gov.cn/detail?id=ff808081736bb19d0174247f626a7357
原文节选
第二十八条（节选）　计量监督执法人员实施计量监督检查或者查处计量违法行为时，可以采取下列措施：（一）询问有关当事人和其他相关人员；（二）进入生产经营场所或者被监督物品存放地进行现场检查，按照规定抽取样品；
按共同前提逐项核对前两项归属
-/
def check_aa7b921a7565_28 : Rule :=
  ⟨"计量监督执法人员实施计量监督检查或者查处计量违法行为时，可以采取下列措施", .member, "询问有关当事人和其他相关人员", "进入生产经营场所或者被监督物品存放地进行现场检查，按照规定抽取样品"⟩
theorem rule_aa7b921a7565_28 (e : Evidence) (i : Position) :
    review check_aa7b921a7565_28 e i = .listed ↔
    e.applies check_aa7b921a7565_28 i (words check_aa7b921a7565_28 i) = .yes ∧
    e.fact check_aa7b921a7565_28 i (words check_aa7b921a7565_28 i) = .yes :=
  positive_iff check_aa7b921a7565_28 e i
example : tests check_aa7b921a7565_28 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省通信基础设施建设与保护条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd401758bd2524353f1
原文节选
第二十六条（节选）　通信基础设施安全保护区依照下列规定划定：（一）架空设施保护区：市区内架空光（电）缆线路（含附属拉线）向两侧水平延伸一米、市区外架空光（电）缆线路向两侧水平延伸二米，并垂直于地面所形成的两平行面内的区域；（二）埋设设施保护区：市区内地下通信线路两侧各半米，市区外地下通信线路两侧各三米；内河港区内水底通信线路两侧各一百米，其他水域水底通信线路两侧各五十米；
按共同前提逐项核对前两项归属
-/
def check_4df7a8190f50_26 : Rule :=
  ⟨"通信基础设施安全保护区依照下列规定划定", .member, "架空设施保护区：市区内架空光（电）缆线路（含附属拉线）向两侧水平延伸一米、市区外架空光（电）缆线路向两侧水平延伸二米，并垂直于地面所形成的两平行面内的区域", "埋设设施保护区：市区内地下通信线路两侧各半米，市区外地下通信线路两侧各三米；内河港区内水底通信线路两侧各一百米，其他水域水底通信线路两侧各五十米"⟩
theorem rule_4df7a8190f50_26 (e : Evidence) (i : Position) :
    review check_4df7a8190f50_26 e i = .listed ↔
    e.applies check_4df7a8190f50_26 i (words check_4df7a8190f50_26 i) = .yes ∧
    e.fact check_4df7a8190f50_26 i (words check_4df7a8190f50_26 i) = .yes :=
  positive_iff check_4df7a8190f50_26 e i
example : tests check_4df7a8190f50_26 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《山东省食品小作坊小餐饮和食品摊点管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612873c77f31bb
原文节选
第二十九条（节选）　食品摊点从事食品经营活动，除遵守本条例第二章的规定外，还应当符合下列要求：（一）具有防雨设施以及密闭的废弃物容器；（二）销售散装食品的，使用无毒、清洁的包装材料；
按共同前提逐项核对前两项归属
-/
def check_9ca261700e48_29 : Rule :=
  ⟨"食品摊点从事食品经营活动，除遵守本条例第二章的规定外，还应当符合下列要求", .member, "具有防雨设施以及密闭的废弃物容器", "销售散装食品的，使用无毒、清洁的包装材料"⟩
theorem rule_9ca261700e48_29 (e : Evidence) (i : Position) :
    review check_9ca261700e48_29 e i = .listed ↔
    e.applies check_9ca261700e48_29 i (words check_9ca261700e48_29 i) = .yes ∧
    e.fact check_9ca261700e48_29 i (words check_9ca261700e48_29 i) = .yes :=
  positive_iff check_9ca261700e48_29 e i
example : tests check_9ca261700e48_29 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

/- 《泰山风景名胜区保护管理条例》
https://flk.npc.gov.cn/detail?id=ff80808175265dd40176b84db3e03d3e
原文节选
第十条（节选）　泰山风景名胜区按其景观价值和保护需要，以各游览景区为核心，实行四级保护：（一）一级保护区包括登天景区内从泰安门、通天街、遥参亭、岱庙、岱宗坊直至岱顶玉皇庙封禅祭祀活动的序列空间环境以及蒿里山、佛爷寺和规划开辟的中华文化游览线；（二）二级保护区包括一级保护区以外的登天景区、天烛峰景区、桃花峪景区、樱桃园景区、玉泉寺景区、灵岩寺景区；
按共同前提逐项核对前两项归属
-/
def check_d05e811d8f05_10 : Rule :=
  ⟨"泰山风景名胜区按其景观价值和保护需要，以各游览景区为核心，实行四级保护", .member, "一级保护区包括登天景区内从泰安门、通天街、遥参亭、岱庙、岱宗坊直至岱顶玉皇庙封禅祭祀活动的序列空间环境以及蒿里山、佛爷寺和规划开辟的中华文化游览线", "二级保护区包括一级保护区以外的登天景区、天烛峰景区、桃花峪景区、樱桃园景区、玉泉寺景区、灵岩寺景区"⟩
theorem rule_d05e811d8f05_10 (e : Evidence) (i : Position) :
    review check_d05e811d8f05_10 e i = .listed ↔
    e.applies check_d05e811d8f05_10 i (words check_d05e811d8f05_10 i) = .yes ∧
    e.fact check_d05e811d8f05_10 i (words check_d05e811d8f05_10 i) = .yes :=
  positive_iff check_d05e811d8f05_10 e i
example : tests check_d05e811d8f05_10 =
    [.listed, .noMatch, .noMatch, .listed, .pending, .listed, .listed, .pending,
     .outside, .noMatch, .noMatch, .outside, .pending, .noMatch, .noMatch, .pending] := by rfl

end LocalLaw.Supplement
