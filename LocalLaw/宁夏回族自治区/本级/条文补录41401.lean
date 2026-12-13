import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《宁夏回族自治区人才资源开发条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d11ca410c5
原文节选
第四条（节选）　人才资源开发实施公开、平等、竞争、择优的人才培养、选拔、任用、激励等制度。
地方制度与区域适用事项
-/
-- 人才资源开发的制度和原则。第一项取「培养」这类主体或条件，第二项取「公开」这类对应事项。
def listedPair_6375452b8989_4 (scope item : String) : Bool :=
  (["培养", "选拔", "任用", "激励"] : List String).contains scope && (["公开", "平等", "竞争", "择优"] : List String).contains item
theorem rule_6375452b8989_4 (s i : String) :
    listedPair_6375452b8989_4 s i = true ↔ s ∈ (["培养", "选拔", "任用", "激励"] : List String) ∧ i ∈ (["公开", "平等", "竞争", "择优"] : List String) := by
  simp only [listedPair_6375452b8989_4, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6375452b8989_4 "培养" "公开" = true := by decide
example : listedPair_6375452b8989_4 "激励" "择优" = true := by decide
example : listedPair_6375452b8989_4 "培养" "未列事项" = false := by decide
example : listedPair_6375452b8989_4 "未列对象" "择优" = false := by decide

/- 《宁夏回族自治区人民代表大会代表建议、批评和意见办理工作条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec9c3d37c49
原文节选
第三条（节选）　代表提出建议、批评和意见，是法律赋予代表的权利，是反映人民群众的意愿和要求，代表人民参与管理国家事务、监督国家机关工作的重要形式。
地方制度与区域适用事项
-/
-- 法律赋予的提出事项的权利。第一项取「代表」这类主体或条件，第二项取「建议」这类对应事项。
def listedPair_8ced354526ef_3 (scope item : String) : Bool :=
  (["代表"] : List String).contains scope && (["建议", "批评", "意见"] : List String).contains item
theorem rule_8ced354526ef_3 (s i : String) :
    listedPair_8ced354526ef_3 s i = true ↔ s ∈ (["代表"] : List String) ∧ i ∈ (["建议", "批评", "意见"] : List String) := by
  simp only [listedPair_8ced354526ef_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8ced354526ef_3 "代表" "建议" = true := by decide
example : listedPair_8ced354526ef_3 "代表" "意见" = true := by decide
example : listedPair_8ced354526ef_3 "代表" "未列事项" = false := by decide
example : listedPair_8ced354526ef_3 "未列对象" "意见" = false := by decide

/- 《宁夏回族自治区人民代表大会议事规则》
https://flk.npc.gov.cn/detail?id=ff8081819c46fcc5019cb2c40a22550d
原文节选
第六十七条（节选）　自治区人民代表大会通过的法规，以自治区人民代表大会公告予以公布。
地方制度与区域适用事项
-/
-- 公布所用形式。第一项取「自治区人民代表大会通过的法规」这类主体或条件，第二项取「自治区人民代表大会公告」这类对应事项。
def listedPair_86c365e18969_67 (scope item : String) : Bool :=
  (["自治区人民代表大会通过的法规"] : List String).contains scope && (["自治区人民代表大会公告"] : List String).contains item
theorem rule_86c365e18969_67 (s i : String) :
    listedPair_86c365e18969_67 s i = true ↔ s ∈ (["自治区人民代表大会通过的法规"] : List String) ∧ i ∈ (["自治区人民代表大会公告"] : List String) := by
  simp only [listedPair_86c365e18969_67, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_86c365e18969_67 "自治区人民代表大会通过的法规" "自治区人民代表大会公告" = true := by decide
example : listedPair_86c365e18969_67 "自治区人民代表大会通过的法规" "自治区人民代表大会公告" = true := by decide
example : listedPair_86c365e18969_67 "自治区人民代表大会通过的法规" "未列事项" = false := by decide
example : listedPair_86c365e18969_67 "未列对象" "自治区人民代表大会公告" = false := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第十四条（节选）　民兵、预备役政治工作的主要任务是保证中国共产党对民兵、预备役部队的绝对领导，保证民兵、预备役人员政治合格，保证民兵、预备役工作任务的完成。
地方制度与区域适用事项
-/
-- 政治工作首项任务所涉绝对领导关系，后者领导前者。第一项取「民兵」这类主体或条件，第二项取「中国共产党」这类对应事项。
def listedPair_256171ac2db3_14 (scope item : String) : Bool :=
  (["民兵", "预备役部队"] : List String).contains scope && (["中国共产党"] : List String).contains item
theorem rule_256171ac2db3_14 (s i : String) :
    listedPair_256171ac2db3_14 s i = true ↔ s ∈ (["民兵", "预备役部队"] : List String) ∧ i ∈ (["中国共产党"] : List String) := by
  simp only [listedPair_256171ac2db3_14, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_256171ac2db3_14 "民兵" "中国共产党" = true := by decide
example : listedPair_256171ac2db3_14 "预备役部队" "中国共产党" = true := by decide
example : listedPair_256171ac2db3_14 "民兵" "未列事项" = false := by decide
example : listedPair_256171ac2db3_14 "未列对象" "中国共产党" = false := by decide

/- 《宁夏回族自治区人民武装工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161283a2598798c
原文节选
第二十四条（节选）　民兵维护社会治安应根据民兵的性质和职能赋予其力所能及的任务，不得用民兵代替其他群众性治安防范组织。
地方制度与区域适用事项
-/
-- 禁止以前者代替后者。第一项取「民兵」这类主体或条件，第二项取「其他群众性治安防范组织」这类对应事项。
def listedPair_256171ac2db3_24 (scope item : String) : Bool :=
  (["民兵"] : List String).contains scope && (["其他群众性治安防范组织"] : List String).contains item
theorem rule_256171ac2db3_24 (s i : String) :
    listedPair_256171ac2db3_24 s i = true ↔ s ∈ (["民兵"] : List String) ∧ i ∈ (["其他群众性治安防范组织"] : List String) := by
  simp only [listedPair_256171ac2db3_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_256171ac2db3_24 "民兵" "其他群众性治安防范组织" = true := by decide
example : listedPair_256171ac2db3_24 "民兵" "其他群众性治安防范组织" = true := by decide
example : listedPair_256171ac2db3_24 "民兵" "未列事项" = false := by decide
example : listedPair_256171ac2db3_24 "未列对象" "其他群众性治安防范组织" = false := by decide

/- 《宁夏回族自治区公路路政管理条例》
https://flk.npc.gov.cn/detail?id=ff80808172b5fee801730d91e28f2645
原文节选
第三条（节选）　公路按其在公路网中的地位分为国道、省道、县道和乡道，并按技术等级分为高速公路、一级公路、二级公路、三级公路、四级公路。
地方制度与区域适用事项
-/
-- 仅按路网地位分类，不混入技术等级。第一项取「公路网中的地位」这类主体或条件，第二项取「国道」这类对应事项。
def listedPair_1db3dfbe6d54_3 (scope item : String) : Bool :=
  (["公路网中的地位"] : List String).contains scope && (["国道", "省道", "县道", "乡道"] : List String).contains item
theorem rule_1db3dfbe6d54_3 (s i : String) :
    listedPair_1db3dfbe6d54_3 s i = true ↔ s ∈ (["公路网中的地位"] : List String) ∧ i ∈ (["国道", "省道", "县道", "乡道"] : List String) := by
  simp only [listedPair_1db3dfbe6d54_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1db3dfbe6d54_3 "公路网中的地位" "国道" = true := by decide
example : listedPair_1db3dfbe6d54_3 "公路网中的地位" "乡道" = true := by decide
example : listedPair_1db3dfbe6d54_3 "公路网中的地位" "未列事项" = false := by decide
example : listedPair_1db3dfbe6d54_3 "未列对象" "乡道" = false := by decide

/- 《宁夏回族自治区六盘山、贺兰山、罗山国家级自然保护区条例》
https://flk.npc.gov.cn/detail?id=ff808181a1440bbc01a15d72597470ba
原文节选
第七条（节选）　自然保护区主要保护对象是有代表性的自然生态系统和珍稀、濒危野生动植物物种等。
地方制度与区域适用事项
-/
-- 部分主要保护对象。第一项取「自然保护区」这类主体或条件，第二项取「有代表性的自然生态系统」这类对应事项。
def listedPair_e8e069265bd5_7 (scope item : String) : Bool :=
  (["自然保护区"] : List String).contains scope && (["有代表性的自然生态系统", "濒危野生动植物物种"] : List String).contains item
theorem rule_e8e069265bd5_7 (s i : String) :
    listedPair_e8e069265bd5_7 s i = true ↔ s ∈ (["自然保护区"] : List String) ∧ i ∈ (["有代表性的自然生态系统", "濒危野生动植物物种"] : List String) := by
  simp only [listedPair_e8e069265bd5_7, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e8e069265bd5_7 "自然保护区" "有代表性的自然生态系统" = true := by decide
example : listedPair_e8e069265bd5_7 "自然保护区" "濒危野生动植物物种" = true := by decide
example : listedPair_e8e069265bd5_7 "自然保护区" "未列事项" = false := by decide
example : listedPair_e8e069265bd5_7 "未列对象" "濒危野生动植物物种" = false := by decide

/- 《宁夏回族自治区动物防疫条例》
https://flk.npc.gov.cn/detail?id=ff8081817dc68a44017dd6e6b67b1c6c
原文节选
第六条（节选）　自治区对动物疫病实行区域化管理，建立无规定动物疫病区。
地方制度与区域适用事项
-/
-- 自治区采用的管理方式。第一项取「动物疫病」这类主体或条件，第二项取「区域化管理」这类对应事项。
def listedPair_4a2c796ccf81_6 (scope item : String) : Bool :=
  (["动物疫病"] : List String).contains scope && (["区域化管理"] : List String).contains item
theorem rule_4a2c796ccf81_6 (s i : String) :
    listedPair_4a2c796ccf81_6 s i = true ↔ s ∈ (["动物疫病"] : List String) ∧ i ∈ (["区域化管理"] : List String) := by
  simp only [listedPair_4a2c796ccf81_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4a2c796ccf81_6 "动物疫病" "区域化管理" = true := by decide
example : listedPair_4a2c796ccf81_6 "动物疫病" "区域化管理" = true := by decide
example : listedPair_4a2c796ccf81_6 "动物疫病" "未列事项" = false := by decide
example : listedPair_4a2c796ccf81_6 "未列对象" "区域化管理" = false := by decide

/- 《宁夏回族自治区城镇地下管线管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612828fc766bce
原文节选
第三条（节选）　本条例所称城镇地下管线（以下简称"地下管线"），是指敷设于城镇地面以下的供水、排水、燃气、热力、电力、通信、广播电视、工业等管线及其附属设施，以及用于集中敷设上述管线及其附属设施的综合管廊。
地方制度与区域适用事项
-/
-- 限敷设于城镇地面以下的管线用途。第一项取「城镇地下管线」这类主体或条件，第二项取「供水」这类对应事项。
def listedPair_fbf0b50c0bdb_3 (scope item : String) : Bool :=
  (["城镇地下管线"] : List String).contains scope && (["供水", "排水", "燃气", "热力", "电力"] : List String).contains item
theorem rule_fbf0b50c0bdb_3 (s i : String) :
    listedPair_fbf0b50c0bdb_3 s i = true ↔ s ∈ (["城镇地下管线"] : List String) ∧ i ∈ (["供水", "排水", "燃气", "热力", "电力"] : List String) := by
  simp only [listedPair_fbf0b50c0bdb_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_fbf0b50c0bdb_3 "城镇地下管线" "供水" = true := by decide
example : listedPair_fbf0b50c0bdb_3 "城镇地下管线" "电力" = true := by decide
example : listedPair_fbf0b50c0bdb_3 "城镇地下管线" "未列事项" = false := by decide
example : listedPair_fbf0b50c0bdb_3 "未列对象" "电力" = false := by decide

/- 《宁夏回族自治区基本农田保护条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d50973140e
原文节选
第十一条（节选）　市、县（区）、乡（镇）基本农田数量指标，根据自治区土地利用总体规划逐级分解下达。
地方制度与区域适用事项
-/
-- 基本农田指标逐级分解下达的依据。第一项取「市」这类主体或条件，第二项取「自治区土地利用总体规划」这类对应事项。
def listedPair_8cc958491582_11 (scope item : String) : Bool :=
  (["市", "县（区）", "乡（镇）"] : List String).contains scope && (["自治区土地利用总体规划"] : List String).contains item
theorem rule_8cc958491582_11 (s i : String) :
    listedPair_8cc958491582_11 s i = true ↔ s ∈ (["市", "县（区）", "乡（镇）"] : List String) ∧ i ∈ (["自治区土地利用总体规划"] : List String) := by
  simp only [listedPair_8cc958491582_11, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_8cc958491582_11 "市" "自治区土地利用总体规划" = true := by decide
example : listedPair_8cc958491582_11 "乡（镇）" "自治区土地利用总体规划" = true := by decide
example : listedPair_8cc958491582_11 "市" "未列事项" = false := by decide
example : listedPair_8cc958491582_11 "未列对象" "自治区土地利用总体规划" = false := by decide

/- 《宁夏回族自治区妇女权益保障条例》
https://flk.npc.gov.cn/detail?id=ff808081736ba7420173f02f5d5c3e50
原文节选
第四十六条（节选）　妇女享有与男性平等的婚姻家庭权益，享有婚姻自主权。
地方制度与区域适用事项
-/
-- 前者与男性平等，后者为自主决定权。第一项取「妇女」这类主体或条件，第二项取「婚姻家庭权益」这类对应事项。
def listedPair_16696bd43dac_46 (scope item : String) : Bool :=
  (["妇女"] : List String).contains scope && (["婚姻家庭权益", "婚姻自主权"] : List String).contains item
theorem rule_16696bd43dac_46 (s i : String) :
    listedPair_16696bd43dac_46 s i = true ↔ s ∈ (["妇女"] : List String) ∧ i ∈ (["婚姻家庭权益", "婚姻自主权"] : List String) := by
  simp only [listedPair_16696bd43dac_46, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_16696bd43dac_46 "妇女" "婚姻家庭权益" = true := by decide
example : listedPair_16696bd43dac_46 "妇女" "婚姻自主权" = true := by decide
example : listedPair_16696bd43dac_46 "妇女" "未列事项" = false := by decide
example : listedPair_16696bd43dac_46 "未列对象" "婚姻自主权" = false := by decide

/- 《宁夏回族自治区宗教事务条例》
https://flk.npc.gov.cn/detail?id=ff80818189e35e49018a023686433fcb
原文节选
第三十八条（节选）　信教公民在宗教活动场所内举行的礼拜、聚礼、会礼、诵经、圣纪、经忏、斋醮、弥撒、祷告等常规宗教活动，由宗教活动场所组织，按照教义教规进行。
地方制度与区域适用事项
-/
-- 限信教公民在场所内依法举行的常规宗教活动。第一项取「礼拜」这类主体或条件，第二项取「宗教活动场所组织」这类对应事项。
def listedPair_cb084507879e_38 (scope item : String) : Bool :=
  (["礼拜", "聚礼", "会礼", "诵经", "圣纪", "经忏", "斋醮", "弥撒", "祷告"] : List String).contains scope && (["宗教活动场所组织"] : List String).contains item
theorem rule_cb084507879e_38 (s i : String) :
    listedPair_cb084507879e_38 s i = true ↔ s ∈ (["礼拜", "聚礼", "会礼", "诵经", "圣纪", "经忏", "斋醮", "弥撒", "祷告"] : List String) ∧ i ∈ (["宗教活动场所组织"] : List String) := by
  simp only [listedPair_cb084507879e_38, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cb084507879e_38 "礼拜" "宗教活动场所组织" = true := by decide
example : listedPair_cb084507879e_38 "祷告" "宗教活动场所组织" = true := by decide
example : listedPair_cb084507879e_38 "礼拜" "未列事项" = false := by decide
example : listedPair_cb084507879e_38 "未列对象" "宗教活动场所组织" = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国人民防空法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5ba6200715a01638ffca04151d8
原文节选
第三十八条（节选）　城市居民及村民的人民防空教育，由城乡基层人民政府组织实施。
地方制度与区域适用事项
-/
-- 相应宣传教育的组织实施者。第一项取「城市居民」这类主体或条件，第二项取「城乡基层人民政府」这类对应事项。
def listedPair_9d7d8f4f1e0e_38 (scope item : String) : Bool :=
  (["城市居民", "村民"] : List String).contains scope && (["城乡基层人民政府"] : List String).contains item
theorem rule_9d7d8f4f1e0e_38 (s i : String) :
    listedPair_9d7d8f4f1e0e_38 s i = true ↔ s ∈ (["城市居民", "村民"] : List String) ∧ i ∈ (["城乡基层人民政府"] : List String) := by
  simp only [listedPair_9d7d8f4f1e0e_38, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_9d7d8f4f1e0e_38 "城市居民" "城乡基层人民政府" = true := by decide
example : listedPair_9d7d8f4f1e0e_38 "村民" "城乡基层人民政府" = true := by decide
example : listedPair_9d7d8f4f1e0e_38 "城市居民" "未列事项" = false := by decide
example : listedPair_9d7d8f4f1e0e_38 "未列对象" "城乡基层人民政府" = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第六条（节选）　矿山建设工程新建、改建、扩建和技术改造工程的安全设施必须和主体工程同时设计，同时施工，同时投入生产和使用。
地方制度与区域适用事项
-/
-- 矿山建设安全设施与主体工程同步的阶段。第一项取「新建」这类主体或条件，第二项取「同时设计」这类对应事项。
def listedPair_0e915245e41b_6 (scope item : String) : Bool :=
  (["新建", "改建", "扩建", "技术改造工程"] : List String).contains scope && (["同时设计", "同时施工", "同时投入生产"] : List String).contains item
theorem rule_0e915245e41b_6 (s i : String) :
    listedPair_0e915245e41b_6 s i = true ↔ s ∈ (["新建", "改建", "扩建", "技术改造工程"] : List String) ∧ i ∈ (["同时设计", "同时施工", "同时投入生产"] : List String) := by
  simp only [listedPair_0e915245e41b_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0e915245e41b_6 "新建" "同时设计" = true := by decide
example : listedPair_0e915245e41b_6 "技术改造工程" "同时投入生产" = true := by decide
example : listedPair_0e915245e41b_6 "新建" "未列事项" = false := by decide
example : listedPair_0e915245e41b_6 "未列对象" "同时投入生产" = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第十二条（节选）　矿山开采只限在《采矿许可证》规定的范围内，不准超层、越界开采，相邻矿井不准相互贯通。
地方制度与区域适用事项
-/
-- 采矿许可证范围外禁止的开采情形。第一项取「超层」这类主体或条件，第二项取「开采」这类对应事项。
def listedPair_0e915245e41b_12 (scope item : String) : Bool :=
  (["超层", "越界"] : List String).contains scope && (["开采"] : List String).contains item
theorem rule_0e915245e41b_12 (s i : String) :
    listedPair_0e915245e41b_12 s i = true ↔ s ∈ (["超层", "越界"] : List String) ∧ i ∈ (["开采"] : List String) := by
  simp only [listedPair_0e915245e41b_12, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0e915245e41b_12 "超层" "开采" = true := by decide
example : listedPair_0e915245e41b_12 "越界" "开采" = true := by decide
example : listedPair_0e915245e41b_12 "超层" "未列事项" = false := by decide
example : listedPair_0e915245e41b_12 "未列对象" "开采" = false := by decide

/- 《宁夏回族自治区实施《中华人民共和国矿山安全法》办法》
https://flk.npc.gov.cn/detail?id=2c90e5bb6200722a016371379db84588
原文节选
第三十四条（节选）　矿山安全监督员必须掌握矿山安全的法律、法规，熟悉矿山安全技术知识，具有矿山安全工作经验，能胜任矿山安全检查工作。
地方制度与区域适用事项
-/
-- 须掌握的矿山安全规范。第一项取「矿山安全监督员」这类主体或条件，第二项取「法律」这类对应事项。
def listedPair_0e915245e41b_34 (scope item : String) : Bool :=
  (["矿山安全监督员"] : List String).contains scope && (["法律", "法规"] : List String).contains item
theorem rule_0e915245e41b_34 (s i : String) :
    listedPair_0e915245e41b_34 s i = true ↔ s ∈ (["矿山安全监督员"] : List String) ∧ i ∈ (["法律", "法规"] : List String) := by
  simp only [listedPair_0e915245e41b_34, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_0e915245e41b_34 "矿山安全监督员" "法律" = true := by decide
example : listedPair_0e915245e41b_34 "矿山安全监督员" "法规" = true := by decide
example : listedPair_0e915245e41b_34 "矿山安全监督员" "未列事项" = false := by decide
example : listedPair_0e915245e41b_34 "未列对象" "法规" = false := by decide

/- 《宁夏回族自治区民营经济促进条例》
https://flk.npc.gov.cn/detail?id=ff8081819ff54a6401a036a0f3ec373e
原文节选
第三十二条（节选）　自治区支持民营经济组织加强新技术应用，为民营经济组织在重大工程、重大活动、重大项目中开展新技术、新产品、新服务、新模式应用试验提供便利，推动创新成果的产业孵化和推广应用。
地方制度与区域适用事项
-/
-- 支持新技术应用的主要场景。第一项取「民营经济组织」这类主体或条件，第二项取「重大工程」这类对应事项。
def listedPair_dd13725a4479_32 (scope item : String) : Bool :=
  (["民营经济组织"] : List String).contains scope && (["重大工程", "重大活动", "重大项目"] : List String).contains item
theorem rule_dd13725a4479_32 (s i : String) :
    listedPair_dd13725a4479_32 s i = true ↔ s ∈ (["民营经济组织"] : List String) ∧ i ∈ (["重大工程", "重大活动", "重大项目"] : List String) := by
  simp only [listedPair_dd13725a4479_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_dd13725a4479_32 "民营经济组织" "重大工程" = true := by decide
example : listedPair_dd13725a4479_32 "民营经济组织" "重大项目" = true := by decide
example : listedPair_dd13725a4479_32 "民营经济组织" "未列事项" = false := by decide
example : listedPair_dd13725a4479_32 "未列对象" "重大项目" = false := by decide

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第十七条（节选）　禁止携带烟花爆竹乘坐汽车、火车、飞机、轮船等公共交通工具；
地方制度与区域适用事项
-/
-- 禁止乘坐时携带的物品。第一项取「汽车」这类主体或条件，第二项取「烟花爆竹」这类对应事项。
def listedPair_26f009961dfc_17 (scope item : String) : Bool :=
  (["汽车", "火车", "飞机", "轮船"] : List String).contains scope && (["烟花爆竹"] : List String).contains item
theorem rule_26f009961dfc_17 (s i : String) :
    listedPair_26f009961dfc_17 s i = true ↔ s ∈ (["汽车", "火车", "飞机", "轮船"] : List String) ∧ i ∈ (["烟花爆竹"] : List String) := by
  simp only [listedPair_26f009961dfc_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_26f009961dfc_17 "汽车" "烟花爆竹" = true := by decide
example : listedPair_26f009961dfc_17 "轮船" "烟花爆竹" = true := by decide
example : listedPair_26f009961dfc_17 "汽车" "未列事项" = false := by decide
example : listedPair_26f009961dfc_17 "未列对象" "烟花爆竹" = false := by decide

/- 《宁夏回族自治区烟花爆竹安全管理条例》
https://flk.npc.gov.cn/detail?id=ff808181844232f70184a91515403db8
原文节选
第二十条（节选）　禁止在行驶的车辆中燃放烟花爆竹。
地方制度与区域适用事项
-/
-- 禁令适用的场所及行为。第一项取「行驶的车辆」这类主体或条件，第二项取「燃放烟花爆竹」这类对应事项。
def listedPair_26f009961dfc_20 (scope item : String) : Bool :=
  (["行驶的车辆"] : List String).contains scope && (["燃放烟花爆竹"] : List String).contains item
theorem rule_26f009961dfc_20 (s i : String) :
    listedPair_26f009961dfc_20 s i = true ↔ s ∈ (["行驶的车辆"] : List String) ∧ i ∈ (["燃放烟花爆竹"] : List String) := by
  simp only [listedPair_26f009961dfc_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_26f009961dfc_20 "行驶的车辆" "燃放烟花爆竹" = true := by decide
example : listedPair_26f009961dfc_20 "行驶的车辆" "燃放烟花爆竹" = true := by decide
example : listedPair_26f009961dfc_20 "行驶的车辆" "未列事项" = false := by decide
example : listedPair_26f009961dfc_20 "未列对象" "燃放烟花爆竹" = false := by decide

/- 《宁夏回族自治区生活饮用水卫生监督管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5ba6a291d8f016dcec106bc7c25
原文节选
第十三条（节选）　二次供水设施建设应当符合建设技术规程和卫生规范，配置水质净化消毒设施和电子监控设备，无负压设备安装使用符合国家相关标准、规范。
地方制度与区域适用事项
-/
-- 建设须符合的规范类别。第一项取「二次供水设施建设」这类主体或条件，第二项取「建设技术规程」这类对应事项。
def listedPair_ab2880f1a728_13 (scope item : String) : Bool :=
  (["二次供水设施建设"] : List String).contains scope && (["建设技术规程", "卫生规范"] : List String).contains item
theorem rule_ab2880f1a728_13 (s i : String) :
    listedPair_ab2880f1a728_13 s i = true ↔ s ∈ (["二次供水设施建设"] : List String) ∧ i ∈ (["建设技术规程", "卫生规范"] : List String) := by
  simp only [listedPair_ab2880f1a728_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_ab2880f1a728_13 "二次供水设施建设" "建设技术规程" = true := by decide
example : listedPair_ab2880f1a728_13 "二次供水设施建设" "卫生规范" = true := by decide
example : listedPair_ab2880f1a728_13 "二次供水设施建设" "未列事项" = false := by decide
example : listedPair_ab2880f1a728_13 "未列对象" "卫生规范" = false := by decide

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第二十一条（节选）　电力调度设施的保护范围：电力调度场所、电力调度通信、电网调度自动化、电网运行控制等设施及其有关辅助设施。
地方制度与区域适用事项
-/
-- 列入保护范围的设施类型。第一项取「电力调度设施」这类主体或条件，第二项取「电力调度场所」这类对应事项。
def listedPair_cde6c0e0527e_21 (scope item : String) : Bool :=
  (["电力调度设施"] : List String).contains scope && (["电力调度场所", "电力调度通信", "电网调度自动化", "电网运行控制"] : List String).contains item
theorem rule_cde6c0e0527e_21 (s i : String) :
    listedPair_cde6c0e0527e_21 s i = true ↔ s ∈ (["电力调度设施"] : List String) ∧ i ∈ (["电力调度场所", "电力调度通信", "电网调度自动化", "电网运行控制"] : List String) := by
  simp only [listedPair_cde6c0e0527e_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cde6c0e0527e_21 "电力调度设施" "电力调度场所" = true := by decide
example : listedPair_cde6c0e0527e_21 "电力调度设施" "电网运行控制" = true := by decide
example : listedPair_cde6c0e0527e_21 "电力调度设施" "未列事项" = false := by decide
example : listedPair_cde6c0e0527e_21 "未列对象" "电网运行控制" = false := by decide

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第二十二条（节选）　电力交易场所设施的保护范围：计量、报价、交易、结算、监视、复核、预警、信息发布等设施及其有关辅助设施。
地方制度与区域适用事项
-/
-- 保护范围中的设施用途。第一项取「电力交易场所设施」这类主体或条件，第二项取「计量」这类对应事项。
def listedPair_cde6c0e0527e_22 (scope item : String) : Bool :=
  (["电力交易场所设施"] : List String).contains scope && (["计量", "报价", "交易", "结算", "监视", "复核", "预警", "信息发布"] : List String).contains item
theorem rule_cde6c0e0527e_22 (s i : String) :
    listedPair_cde6c0e0527e_22 s i = true ↔ s ∈ (["电力交易场所设施"] : List String) ∧ i ∈ (["计量", "报价", "交易", "结算", "监视", "复核", "预警", "信息发布"] : List String) := by
  simp only [listedPair_cde6c0e0527e_22, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cde6c0e0527e_22 "电力交易场所设施" "计量" = true := by decide
example : listedPair_cde6c0e0527e_22 "电力交易场所设施" "信息发布" = true := by decide
example : listedPair_cde6c0e0527e_22 "电力交易场所设施" "未列事项" = false := by decide
example : listedPair_cde6c0e0527e_22 "未列对象" "信息发布" = false := by decide

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第二十三条（节选）　电力专用通讯设施的保护范围：电力专用通信线路（电缆）、通信光纤、微波塔、微波站、载波站、通讯卫星地面站设施及其有关辅助设施。
地方制度与区域适用事项
-/
-- 法定保护范围内的部分种类。第一项取「电力专用通讯设施」这类主体或条件，第二项取「电力专用通信线路（电缆）」这类对应事项。
def listedPair_cde6c0e0527e_23 (scope item : String) : Bool :=
  (["电力专用通讯设施"] : List String).contains scope && (["电力专用通信线路（电缆）", "通信光纤", "微波塔", "微波站", "载波站"] : List String).contains item
theorem rule_cde6c0e0527e_23 (s i : String) :
    listedPair_cde6c0e0527e_23 s i = true ↔ s ∈ (["电力专用通讯设施"] : List String) ∧ i ∈ (["电力专用通信线路（电缆）", "通信光纤", "微波塔", "微波站", "载波站"] : List String) := by
  simp only [listedPair_cde6c0e0527e_23, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cde6c0e0527e_23 "电力专用通讯设施" "电力专用通信线路（电缆）" = true := by decide
example : listedPair_cde6c0e0527e_23 "电力专用通讯设施" "载波站" = true := by decide
example : listedPair_cde6c0e0527e_23 "电力专用通讯设施" "未列事项" = false := by decide
example : listedPair_cde6c0e0527e_23 "未列对象" "载波站" = false := by decide

/- 《宁夏回族自治区电力设施保护条例》
https://flk.npc.gov.cn/detail?id=ff8080816eea6bee016ef3c832e0258f
原文节选
第三十三条（节选）　禁止在架空电力线路保护区内实施下列行为：（一）堆放谷物、草料、垃圾、矿渣和易燃、易爆物品以及其它危及电力设施安全的物品；
地方制度与区域适用事项
-/
-- 第一项明列禁止堆放的物品。第一项取「架空电力线路保护区」这类主体或条件，第二项取「谷物」这类对应事项。
def listedPair_cde6c0e0527e_33 (scope item : String) : Bool :=
  (["架空电力线路保护区"] : List String).contains scope && (["谷物", "草料", "垃圾", "矿渣"] : List String).contains item
theorem rule_cde6c0e0527e_33 (s i : String) :
    listedPair_cde6c0e0527e_33 s i = true ↔ s ∈ (["架空电力线路保护区"] : List String) ∧ i ∈ (["谷物", "草料", "垃圾", "矿渣"] : List String) := by
  simp only [listedPair_cde6c0e0527e_33, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_cde6c0e0527e_33 "架空电力线路保护区" "谷物" = true := by decide
example : listedPair_cde6c0e0527e_33 "架空电力线路保护区" "矿渣" = true := by decide
example : listedPair_cde6c0e0527e_33 "架空电力线路保护区" "未列事项" = false := by decide
example : listedPair_cde6c0e0527e_33 "未列对象" "矿渣" = false := by decide

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第二条（节选）　社会治安综合治理工作坚持打击和防范并举，治标和治本兼顾，重在治本的方针，实行条块结合，以块为主的领导体制，贯彻谁主管、谁负责、专门工作与群众路线相结合的原则。
地方制度与区域适用事项
-/
-- 所列工作方针。第一项取「社会治安综合治理工作」这类主体或条件，第二项取「打击和防范并举」这类对应事项。
def listedPair_1563c21dc89d_2 (scope item : String) : Bool :=
  (["社会治安综合治理工作"] : List String).contains scope && (["打击和防范并举", "治标和治本兼顾", "重在治本"] : List String).contains item
theorem rule_1563c21dc89d_2 (s i : String) :
    listedPair_1563c21dc89d_2 s i = true ↔ s ∈ (["社会治安综合治理工作"] : List String) ∧ i ∈ (["打击和防范并举", "治标和治本兼顾", "重在治本"] : List String) := by
  simp only [listedPair_1563c21dc89d_2, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1563c21dc89d_2 "社会治安综合治理工作" "打击和防范并举" = true := by decide
example : listedPair_1563c21dc89d_2 "社会治安综合治理工作" "重在治本" = true := by decide
example : listedPair_1563c21dc89d_2 "社会治安综合治理工作" "未列事项" = false := by decide
example : listedPair_1563c21dc89d_2 "未列对象" "重在治本" = false := by decide

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第三条（节选）　社会治安综合治理的基本任务是：动员和组织全社会的力量，运用政治的、法律的、行政的、经济的、教育的、文化的等多种手段，预防和减少犯罪，维护社会治安秩序，保障社会稳定，为改革开放和社会主义经济建设创造良好的社会环境。
地方制度与区域适用事项
-/
-- 动员社会力量运用的手段类别。第一项取「社会治安综合治理」这类主体或条件，第二项取「政治的」这类对应事项。
def listedPair_1563c21dc89d_3 (scope item : String) : Bool :=
  (["社会治安综合治理"] : List String).contains scope && (["政治的", "法律的", "行政的", "经济的", "教育的"] : List String).contains item
theorem rule_1563c21dc89d_3 (s i : String) :
    listedPair_1563c21dc89d_3 s i = true ↔ s ∈ (["社会治安综合治理"] : List String) ∧ i ∈ (["政治的", "法律的", "行政的", "经济的", "教育的"] : List String) := by
  simp only [listedPair_1563c21dc89d_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1563c21dc89d_3 "社会治安综合治理" "政治的" = true := by decide
example : listedPair_1563c21dc89d_3 "社会治安综合治理" "教育的" = true := by decide
example : listedPair_1563c21dc89d_3 "社会治安综合治理" "未列事项" = false := by decide
example : listedPair_1563c21dc89d_3 "未列对象" "教育的" = false := by decide

/- 《宁夏回族自治区社会治安综合治理条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612835cded75b8
原文节选
第十六条（节选）　公民都负有参与社会治安综合治理的责任，发现违法犯罪行为应及时检举、揭发、制止。
地方制度与区域适用事项
-/
-- 公民发现时应及时履行的原文事项。第一项取「违法犯罪行为」这类主体或条件，第二项取「检举」这类对应事项。
def listedPair_1563c21dc89d_16 (scope item : String) : Bool :=
  (["违法犯罪行为"] : List String).contains scope && (["检举", "揭发", "制止"] : List String).contains item
theorem rule_1563c21dc89d_16 (s i : String) :
    listedPair_1563c21dc89d_16 s i = true ↔ s ∈ (["违法犯罪行为"] : List String) ∧ i ∈ (["检举", "揭发", "制止"] : List String) := by
  simp only [listedPair_1563c21dc89d_16, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_1563c21dc89d_16 "违法犯罪行为" "检举" = true := by decide
example : listedPair_1563c21dc89d_16 "违法犯罪行为" "制止" = true := by decide
example : listedPair_1563c21dc89d_16 "违法犯罪行为" "未列事项" = false := by decide
example : listedPair_1563c21dc89d_16 "未列对象" "制止" = false := by decide

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第二十一条（节选）　自治区建立吸毒人员排查登记、查处执行、入所帮教、出所接管、技能培训和就业扶持等相互衔接的服务管理机制，采取自愿戒毒、社区戒毒、强制隔离戒毒、社区康复等措施，并对戒毒人员实行分类评估、分级管理、综合干预，帮助戒除毒瘾。
地方制度与区域适用事项
-/
-- 相互衔接的社会服务内容。第一项取「服务管理机制」这类主体或条件，第二项取「技能培训」这类对应事项。
def listedPair_031f7a523a6c_21 (scope item : String) : Bool :=
  (["服务管理机制"] : List String).contains scope && (["技能培训", "就业扶持"] : List String).contains item
theorem rule_031f7a523a6c_21 (s i : String) :
    listedPair_031f7a523a6c_21 s i = true ↔ s ∈ (["服务管理机制"] : List String) ∧ i ∈ (["技能培训", "就业扶持"] : List String) := by
  simp only [listedPair_031f7a523a6c_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_031f7a523a6c_21 "服务管理机制" "技能培训" = true := by decide
example : listedPair_031f7a523a6c_21 "服务管理机制" "就业扶持" = true := by decide
example : listedPair_031f7a523a6c_21 "服务管理机制" "未列事项" = false := by decide
example : listedPair_031f7a523a6c_21 "未列对象" "就业扶持" = false := by decide

/- 《宁夏回族自治区禁毒条例》
https://flk.npc.gov.cn/detail?id=ff80808177e75f880178c548884c78c0
原文节选
第三十一条（节选）　强制隔离戒毒场所应当与强制隔离戒毒人员户籍所在地或者现居住地有关主管部门和组织开展信息对接、所内帮教、回访评估等活动。
地方制度与区域适用事项
-/
-- 协作部门和组织的所在地区。第一项取「强制隔离戒毒场所」这类主体或条件，第二项取「户籍所在地」这类对应事项。
def listedPair_031f7a523a6c_31 (scope item : String) : Bool :=
  (["强制隔离戒毒场所"] : List String).contains scope && (["户籍所在地", "现居住地"] : List String).contains item
theorem rule_031f7a523a6c_31 (s i : String) :
    listedPair_031f7a523a6c_31 s i = true ↔ s ∈ (["强制隔离戒毒场所"] : List String) ∧ i ∈ (["户籍所在地", "现居住地"] : List String) := by
  simp only [listedPair_031f7a523a6c_31, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_031f7a523a6c_31 "强制隔离戒毒场所" "户籍所在地" = true := by decide
example : listedPair_031f7a523a6c_31 "强制隔离戒毒场所" "现居住地" = true := by decide
example : listedPair_031f7a523a6c_31 "强制隔离戒毒场所" "未列事项" = false := by decide
example : listedPair_031f7a523a6c_31 "未列对象" "现居住地" = false := by decide

/- 《宁夏回族自治区禁牧封育条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016127d8a9ff1797
原文节选
第三条（节选）　本条例所称禁牧封育，是指为保护生态植被，在一定时期内对划定的草原（包括草山、草坡、人工草地、河滩草地）和林地等区域围封培育并禁止放养牛、羊等草食动物的管护措施。
地方制度与区域适用事项
-/
-- 一定期间内依法划定草原的部分类型。第一项取「禁牧封育」这类主体或条件，第二项取「草山」这类对应事项。
def listedPair_bc0cb4762cbd_3 (scope item : String) : Bool :=
  (["禁牧封育"] : List String).contains scope && (["草山", "草坡", "人工草地", "河滩草地"] : List String).contains item
theorem rule_bc0cb4762cbd_3 (s i : String) :
    listedPair_bc0cb4762cbd_3 s i = true ↔ s ∈ (["禁牧封育"] : List String) ∧ i ∈ (["草山", "草坡", "人工草地", "河滩草地"] : List String) := by
  simp only [listedPair_bc0cb4762cbd_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_bc0cb4762cbd_3 "禁牧封育" "草山" = true := by decide
example : listedPair_bc0cb4762cbd_3 "禁牧封育" "河滩草地" = true := by decide
example : listedPair_bc0cb4762cbd_3 "禁牧封育" "未列事项" = false := by decide
example : listedPair_bc0cb4762cbd_3 "未列对象" "河滩草地" = false := by decide

/- 《宁夏回族自治区食品生产加工小作坊小经营店和食品小摊点管理条例》
https://flk.npc.gov.cn/detail?id=ff8080816eb1afb8016ebb5f0f910912
原文节选
第十三条（节选）　食品小作坊从事生产经营活动，应当具备下列条件：（一）具有与生产经营的食品品种、数量相适应的生产加工场所和生产经营设备、设施。
地方制度与区域适用事项
-/
-- 第一项须与生产品种数量匹配的对象。第一项取「食品小作坊」这类主体或条件，第二项取「生产加工场所」这类对应事项。
def listedPair_a1ca83c44c25_13 (scope item : String) : Bool :=
  (["食品小作坊"] : List String).contains scope && (["生产加工场所", "生产经营设备"] : List String).contains item
theorem rule_a1ca83c44c25_13 (s i : String) :
    listedPair_a1ca83c44c25_13 s i = true ↔ s ∈ (["食品小作坊"] : List String) ∧ i ∈ (["生产加工场所", "生产经营设备"] : List String) := by
  simp only [listedPair_a1ca83c44c25_13, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a1ca83c44c25_13 "食品小作坊" "生产加工场所" = true := by decide
example : listedPair_a1ca83c44c25_13 "食品小作坊" "生产经营设备" = true := by decide
example : listedPair_a1ca83c44c25_13 "食品小作坊" "未列事项" = false := by decide
example : listedPair_a1ca83c44c25_13 "未列对象" "生产经营设备" = false := by decide

end LocalLaw.Supplement
