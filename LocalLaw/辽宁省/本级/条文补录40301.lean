import Std

/- 将具体地区、主体或条件与原文给出的事项逐项配对。输入来自同一版本和同一事项。
   未列举的其他情形不作排除，返回 false 仅指未命中所译分支。政策目标不作已实现的事实。 -/
namespace LocalLaw.Supplement

/- 《中国（辽宁）自由贸易试验区条例》
https://flk.npc.gov.cn/detail?id=2c90e5bb681ce1280168829a589f172a
原文节选
第二十条（节选）　在区内的海关特殊监管区域，实行"一线放开、二线安全高效管住"的监管模式。
地方行政主体、公共职责与适用对象
-/
-- 区内采用的监管模式。第一项取「海关特殊监管区域」这类主体或条件，第二项取「一线放开」这类对应事项。
def listedPair_717d784f77f3_20 (scope item : String) : Bool :=
  (["海关特殊监管区域"] : List String).contains scope && (["一线放开", "二线安全高效管住"] : List String).contains item
theorem rule_717d784f77f3_20 (s i : String) :
    listedPair_717d784f77f3_20 s i = true ↔ s ∈ (["海关特殊监管区域"] : List String) ∧ i ∈ (["一线放开", "二线安全高效管住"] : List String) := by
  simp only [listedPair_717d784f77f3_20, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_717d784f77f3_20 "海关特殊监管区域" "一线放开" = true := by decide
example : listedPair_717d784f77f3_20 "海关特殊监管区域" "二线安全高效管住" = true := by decide
example : listedPair_717d784f77f3_20 "海关特殊监管区域" "未列事项" = false := by decide
example : listedPair_717d784f77f3_20 "未列对象" "二线安全高效管住" = false := by decide

/- 《辽宁省人民代表大会代表建议、批评和意见工作条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285f760e1ea5
原文节选
第二十七条（节选）　本条例各市、县（市、区）人大常委会可参照执行。
地方行政主体、公共职责与适用对象
-/
-- 相应地方人大常委会可以参照执行。第一项取「市」这类主体或条件，第二项取「参照执行」这类对应事项。
def listedPair_e9a340d2d2fb_27 (scope item : String) : Bool :=
  (["市", "县（市、区）"] : List String).contains scope && (["参照执行"] : List String).contains item
theorem rule_e9a340d2d2fb_27 (s i : String) :
    listedPair_e9a340d2d2fb_27 s i = true ↔ s ∈ (["市", "县（市、区）"] : List String) ∧ i ∈ (["参照执行"] : List String) := by
  simp only [listedPair_e9a340d2d2fb_27, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_e9a340d2d2fb_27 "市" "参照执行" = true := by decide
example : listedPair_e9a340d2d2fb_27 "县（市、区）" "参照执行" = true := by decide
example : listedPair_e9a340d2d2fb_27 "市" "未列事项" = false := by decide
example : listedPair_e9a340d2d2fb_27 "未列对象" "参照执行" = false := by decide

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第三条（节选）　做好兵役工作是加强国防建设，保卫社会主义祖国的一项重要任务，是全社会的共同责任。
地方行政主体、公共职责与适用对象
-/
-- 首句确定的责任归属。第一项取「兵役工作」这类主体或条件，第二项取「全社会的共同责任」这类对应事项。
def listedPair_766e483c27e4_3 (scope item : String) : Bool :=
  (["兵役工作"] : List String).contains scope && (["全社会的共同责任"] : List String).contains item
theorem rule_766e483c27e4_3 (s i : String) :
    listedPair_766e483c27e4_3 s i = true ↔ s ∈ (["兵役工作"] : List String) ∧ i ∈ (["全社会的共同责任"] : List String) := by
  simp only [listedPair_766e483c27e4_3, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_766e483c27e4_3 "兵役工作" "全社会的共同责任" = true := by decide
example : listedPair_766e483c27e4_3 "兵役工作" "全社会的共同责任" = true := by decide
example : listedPair_766e483c27e4_3 "兵役工作" "未列事项" = false := by decide
example : listedPair_766e483c27e4_3 "未列对象" "全社会的共同责任" = false := by decide

/- 《辽宁省兵役工作条例》
https://flk.npc.gov.cn/detail?id=ff80808171e9e181017206cd986f3b3c
原文节选
第十七条（节选）　预备役部队的预任干部应履行职责，完成预备役部队的各项工作任务。
地方行政主体、公共职责与适用对象
-/
-- 仅列法定义务，不涉及具体任务。第一项取「预任干部」这类主体或条件，第二项取「履行职责」这类对应事项。
def listedPair_766e483c27e4_17 (scope item : String) : Bool :=
  (["预任干部"] : List String).contains scope && (["履行职责", "完成预备役部队的各项工作任务"] : List String).contains item
theorem rule_766e483c27e4_17 (s i : String) :
    listedPair_766e483c27e4_17 s i = true ↔ s ∈ (["预任干部"] : List String) ∧ i ∈ (["履行职责", "完成预备役部队的各项工作任务"] : List String) := by
  simp only [listedPair_766e483c27e4_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_766e483c27e4_17 "预任干部" "履行职责" = true := by decide
example : listedPair_766e483c27e4_17 "预任干部" "完成预备役部队的各项工作任务" = true := by decide
example : listedPair_766e483c27e4_17 "预任干部" "未列事项" = false := by decide
example : listedPair_766e483c27e4_17 "未列对象" "完成预备役部队的各项工作任务" = false := by decide

/- 《辽宁省农作物种子管理条例》
https://flk.npc.gov.cn/detail?id=ff8081818b2884d0018b3783427d1b53
原文节选
第三十二条（节选）　强化种子企业创新主体地位，鼓励种子企业加大研发投入，推动种子企业培育、繁殖、推广一体化发展。
地方行政主体、公共职责与适用对象
-/
-- 推动一体化发展的环节。第一项取「种子企业」这类主体或条件，第二项取「培育」这类对应事项。
def listedPair_84f422e01734_32 (scope item : String) : Bool :=
  (["种子企业"] : List String).contains scope && (["培育", "繁殖", "推广"] : List String).contains item
theorem rule_84f422e01734_32 (s i : String) :
    listedPair_84f422e01734_32 s i = true ↔ s ∈ (["种子企业"] : List String) ∧ i ∈ (["培育", "繁殖", "推广"] : List String) := by
  simp only [listedPair_84f422e01734_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_84f422e01734_32 "种子企业" "培育" = true := by decide
example : listedPair_84f422e01734_32 "种子企业" "推广" = true := by decide
example : listedPair_84f422e01734_32 "种子企业" "未列事项" = false := by decide
example : listedPair_84f422e01734_32 "未列对象" "推广" = false := by decide

/- 《辽宁省地名管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286ed8e12d0b
原文节选
第二十一条（节选）　地名的罗马字母拼字，以国家公布的《中国地名汉语拼音字母拼写规则（汉语地名部分）》为统一规范。
地方行政主体、公共职责与适用对象
-/
-- 首句明列统一规范。第一项取「地名的罗马字母拼字」这类主体或条件，第二项取「中国地名汉语拼音字母拼写规则（汉语地名部分）」这类对应事项。
def listedPair_30a7c90e68c7_21 (scope item : String) : Bool :=
  (["地名的罗马字母拼字"] : List String).contains scope && (["中国地名汉语拼音字母拼写规则（汉语地名部分）"] : List String).contains item
theorem rule_30a7c90e68c7_21 (s i : String) :
    listedPair_30a7c90e68c7_21 s i = true ↔ s ∈ (["地名的罗马字母拼字"] : List String) ∧ i ∈ (["中国地名汉语拼音字母拼写规则（汉语地名部分）"] : List String) := by
  simp only [listedPair_30a7c90e68c7_21, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_30a7c90e68c7_21 "地名的罗马字母拼字" "中国地名汉语拼音字母拼写规则（汉语地名部分）" = true := by decide
example : listedPair_30a7c90e68c7_21 "地名的罗马字母拼字" "中国地名汉语拼音字母拼写规则（汉语地名部分）" = true := by decide
example : listedPair_30a7c90e68c7_21 "地名的罗马字母拼字" "未列事项" = false := by decide
example : listedPair_30a7c90e68c7_21 "未列对象" "中国地名汉语拼音字母拼写规则（汉语地名部分）" = false := by decide

/- 《辽宁省大数据发展条例》
https://flk.npc.gov.cn/detail?id=ff80818181951e170181a44d81153f95
原文节选
第十条（节选）　新型基础设施安全保障能力建设应当增强网络安全态势感知、智能防御、监测预警能力，健全数据安全风险评估、监测预警、应急处置机制，提升稳定可靠运行水平。
地方行政主体、公共职责与适用对象
-/
-- 新型基础设施应健全的管理机制。第一项取「数据安全」这类主体或条件，第二项取「风险评估」这类对应事项。
def listedPair_7cf02a14d973_10 (scope item : String) : Bool :=
  (["数据安全"] : List String).contains scope && (["风险评估", "监测预警", "应急处置"] : List String).contains item
theorem rule_7cf02a14d973_10 (s i : String) :
    listedPair_7cf02a14d973_10 s i = true ↔ s ∈ (["数据安全"] : List String) ∧ i ∈ (["风险评估", "监测预警", "应急处置"] : List String) := by
  simp only [listedPair_7cf02a14d973_10, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_7cf02a14d973_10 "数据安全" "风险评估" = true := by decide
example : listedPair_7cf02a14d973_10 "数据安全" "应急处置" = true := by decide
example : listedPair_7cf02a14d973_10 "数据安全" "未列事项" = false := by decide
example : listedPair_7cf02a14d973_10 "未列对象" "应急处置" = false := by decide

/- 《辽宁省实施《中华人民共和国农业技术推广法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128673f792600
原文节选
第二十六条（节选）　对村专职农民技术员的报酬在不增加农民负担的原则下，可由乡、村办企业以工补农、建农的资金和乡农业技术推广机构的经营服务收入中给予一定补贴，也可由村承包给适量的机动地。
地方行政主体、公共职责与适用对象
-/
-- 不增加农民负担时允许使用的企业资金与乡农业技术推广机构收入。第一项取「村专职农民技术员」这类主体或条件，第二项取「以工补农」这类对应事项。
def listedPair_32defba479e6_26 (scope item : String) : Bool :=
  (["村专职农民技术员"] : List String).contains scope && (["以工补农", "建农的资金", "经营服务收入"] : List String).contains item
theorem rule_32defba479e6_26 (s i : String) :
    listedPair_32defba479e6_26 s i = true ↔ s ∈ (["村专职农民技术员"] : List String) ∧ i ∈ (["以工补农", "建农的资金", "经营服务收入"] : List String) := by
  simp only [listedPair_32defba479e6_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_32defba479e6_26 "村专职农民技术员" "以工补农" = true := by decide
example : listedPair_32defba479e6_26 "村专职农民技术员" "经营服务收入" = true := by decide
example : listedPair_32defba479e6_26 "村专职农民技术员" "未列事项" = false := by decide
example : listedPair_32defba479e6_26 "未列对象" "经营服务收入" = false := by decide

/- 《辽宁省实施《中华人民共和国城市居民委员会组织法》办法》
https://flk.npc.gov.cn/detail?id=ff8081817f9b447e017f9b8762cd0a2c
原文节选
第十五条（节选）　居民委员会对其兴办的生活服务事业和生产企业所取得的收益，主要用于发展便民利民的生活服务事业和生产企业，用于居民委员会成员的生活补助和改善办公条件。
地方行政主体、公共职责与适用对象
-/
-- 自办事业和企业所得收益的部分用途，生活补助仅指成员。第一项取「居民委员会」这类主体或条件，第二项取「生活补助」这类对应事项。
def listedPair_db8fea1af39f_15 (scope item : String) : Bool :=
  (["居民委员会"] : List String).contains scope && (["生活补助", "改善办公条件"] : List String).contains item
theorem rule_db8fea1af39f_15 (s i : String) :
    listedPair_db8fea1af39f_15 s i = true ↔ s ∈ (["居民委员会"] : List String) ∧ i ∈ (["生活补助", "改善办公条件"] : List String) := by
  simp only [listedPair_db8fea1af39f_15, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_db8fea1af39f_15 "居民委员会" "生活补助" = true := by decide
example : listedPair_db8fea1af39f_15 "居民委员会" "改善办公条件" = true := by decide
example : listedPair_db8fea1af39f_15 "居民委员会" "未列事项" = false := by decide
example : listedPair_db8fea1af39f_15 "未列对象" "改善办公条件" = false := by decide

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第五条（节选）　野生动物资源及其生存环境的保护，实行省、市、县、自治县、乡、民族乡人民政府行政领导负责制。
地方行政主体、公共职责与适用对象
-/
-- 适用于所列层级政府的野生动物及环境保护责任制度。第一项取「省」这类主体或条件，第二项取「行政领导负责制」这类对应事项。
def listedPair_031e4642103b_5 (scope item : String) : Bool :=
  (["省", "市", "县", "自治县", "乡", "民族乡"] : List String).contains scope && (["行政领导负责制"] : List String).contains item
theorem rule_031e4642103b_5 (s i : String) :
    listedPair_031e4642103b_5 s i = true ↔ s ∈ (["省", "市", "县", "自治县", "乡", "民族乡"] : List String) ∧ i ∈ (["行政领导负责制"] : List String) := by
  simp only [listedPair_031e4642103b_5, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_031e4642103b_5 "省" "行政领导负责制" = true := by decide
example : listedPair_031e4642103b_5 "民族乡" "行政领导负责制" = true := by decide
example : listedPair_031e4642103b_5 "省" "未列事项" = false := by decide
example : listedPair_031e4642103b_5 "未列对象" "行政领导负责制" = false := by decide

/- 《辽宁省实施《中华人民共和国野生动物保护法》办法》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161286a72572901
原文节选
第二十六条（节选）　禁止转让、倒卖、伪造驯养繁殖许可证、特许猎捕证、狩猎证和允许进出口证明书。
地方行政主体、公共职责与适用对象
-/
-- 禁止实施的行为及对应证书。第一项取「转让」这类主体或条件，第二项取「驯养繁殖许可证」这类对应事项。
def listedPair_031e4642103b_26 (scope item : String) : Bool :=
  (["转让", "倒卖", "伪造"] : List String).contains scope && (["驯养繁殖许可证", "特许猎捕证", "狩猎证", "允许进出口证明书"] : List String).contains item
theorem rule_031e4642103b_26 (s i : String) :
    listedPair_031e4642103b_26 s i = true ↔ s ∈ (["转让", "倒卖", "伪造"] : List String) ∧ i ∈ (["驯养繁殖许可证", "特许猎捕证", "狩猎证", "允许进出口证明书"] : List String) := by
  simp only [listedPair_031e4642103b_26, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_031e4642103b_26 "转让" "驯养繁殖许可证" = true := by decide
example : listedPair_031e4642103b_26 "伪造" "允许进出口证明书" = true := by decide
example : listedPair_031e4642103b_26 "转让" "未列事项" = false := by decide
example : listedPair_031e4642103b_26 "未列对象" "允许进出口证明书" = false := by decide

/- 《辽宁省实施《中华人民共和国防洪法》办法》
https://flk.npc.gov.cn/detail?id=ff80808171e9e18101723a6467775954
原文节选
第三十条（节选）　在紧急防汛期，防汛指挥机构具有《防洪法》第四十五条规定的物资调用权和紧急处置权。
地方行政主体、公共职责与适用对象
-/
-- 限紧急防汛期及所引法条权限。第一项取「防汛指挥机构」这类主体或条件，第二项取「物资调用权」这类对应事项。
def listedPair_74cae7631d21_30 (scope item : String) : Bool :=
  (["防汛指挥机构"] : List String).contains scope && (["物资调用权", "紧急处置权"] : List String).contains item
theorem rule_74cae7631d21_30 (s i : String) :
    listedPair_74cae7631d21_30 s i = true ↔ s ∈ (["防汛指挥机构"] : List String) ∧ i ∈ (["物资调用权", "紧急处置权"] : List String) := by
  simp only [listedPair_74cae7631d21_30, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_74cae7631d21_30 "防汛指挥机构" "物资调用权" = true := by decide
example : listedPair_74cae7631d21_30 "防汛指挥机构" "紧急处置权" = true := by decide
example : listedPair_74cae7631d21_30 "防汛指挥机构" "未列事项" = false := by decide
example : listedPair_74cae7631d21_30 "未列对象" "紧急处置权" = false := by decide

/- 《辽宁省涉案物品估价管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc61277793016128690f0f27b4
原文节选
第十七条（节选）　对无法追缴的涉案物品，根据其实物形态，比照本章的相关规定计算。
地方行政主体、公共职责与适用对象
-/
-- 比照本章相关规定计算的依据。第一项取「无法追缴的涉案物品」这类主体或条件，第二项取「实物形态」这类对应事项。
def listedPair_a171c15d6162_17 (scope item : String) : Bool :=
  (["无法追缴的涉案物品"] : List String).contains scope && (["实物形态"] : List String).contains item
theorem rule_a171c15d6162_17 (s i : String) :
    listedPair_a171c15d6162_17 s i = true ↔ s ∈ (["无法追缴的涉案物品"] : List String) ∧ i ∈ (["实物形态"] : List String) := by
  simp only [listedPair_a171c15d6162_17, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_a171c15d6162_17 "无法追缴的涉案物品" "实物形态" = true := by decide
example : listedPair_a171c15d6162_17 "无法追缴的涉案物品" "实物形态" = true := by decide
example : listedPair_a171c15d6162_17 "无法追缴的涉案物品" "未列事项" = false := by decide
example : listedPair_a171c15d6162_17 "未列对象" "实物形态" = false := by decide

/- 《辽宁省渔业船舶监督检验条例》
https://flk.npc.gov.cn/detail?id=4028abcc6127779301612859368a1898
原文节选
第六条（节选）　渔业船舶检验机构对渔业船舶实施检验的项目、技术标准，按照中华人民共和国渔业船舶检验局（简称国家渔业船舶检验局，下同）颁布的《渔业船舶法定检验规则》的规定执行。
地方行政主体、公共职责与适用对象
-/
-- 渔船检验须依据的规则。第一项取「项目」这类主体或条件，第二项取「渔业船舶法定检验规则」这类对应事项。
def listedPair_31a9e93aeb2b_6 (scope item : String) : Bool :=
  (["项目", "技术标准"] : List String).contains scope && (["渔业船舶法定检验规则"] : List String).contains item
theorem rule_31a9e93aeb2b_6 (s i : String) :
    listedPair_31a9e93aeb2b_6 s i = true ↔ s ∈ (["项目", "技术标准"] : List String) ∧ i ∈ (["渔业船舶法定检验规则"] : List String) := by
  simp only [listedPair_31a9e93aeb2b_6, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_31a9e93aeb2b_6 "项目" "渔业船舶法定检验规则" = true := by decide
example : listedPair_31a9e93aeb2b_6 "技术标准" "渔业船舶法定检验规则" = true := by decide
example : listedPair_31a9e93aeb2b_6 "项目" "未列事项" = false := by decide
example : listedPair_31a9e93aeb2b_6 "未列对象" "渔业船舶法定检验规则" = false := by decide

/- 《辽宁省渔港管理条例》
https://flk.npc.gov.cn/detail?id=4028abcc612777930161285da7551ce1
原文节选
第二十四条（节选）　本条例下列词语的含义是：（一）"渔港"是指主要为渔业生产服务和供渔业船舶停泊、避风、装卸渔获物和补充渔需物资的人工港口或自然港湾的水域及其与岸线相连的渔业后勤用地；
地方行政主体、公共职责与适用对象
-/
-- 定义中供渔业船舶使用的功能。第一项取「渔港」这类主体或条件，第二项取「停泊」这类对应事项。
def listedPair_6749f98a0a72_24 (scope item : String) : Bool :=
  (["渔港"] : List String).contains scope && (["停泊", "避风", "装卸渔获物", "补充渔需物资"] : List String).contains item
theorem rule_6749f98a0a72_24 (s i : String) :
    listedPair_6749f98a0a72_24 s i = true ↔ s ∈ (["渔港"] : List String) ∧ i ∈ (["停泊", "避风", "装卸渔获物", "补充渔需物资"] : List String) := by
  simp only [listedPair_6749f98a0a72_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_6749f98a0a72_24 "渔港" "停泊" = true := by decide
example : listedPair_6749f98a0a72_24 "渔港" "补充渔需物资" = true := by decide
example : listedPair_6749f98a0a72_24 "渔港" "未列事项" = false := by decide
example : listedPair_6749f98a0a72_24 "未列对象" "补充渔需物资" = false := by decide

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第二十四条（节选）　渔船航行和作业，不准超越渔船检验机构核准的航区。
地方行政主体、公共职责与适用对象
-/
-- 渔船在相应活动中不得超越的范围。第一项取「航行」这类主体或条件，第二项取「渔船检验机构核准的航区」这类对应事项。
def listedPair_4b4d8eff6f11_24 (scope item : String) : Bool :=
  (["航行", "作业"] : List String).contains scope && (["渔船检验机构核准的航区"] : List String).contains item
theorem rule_4b4d8eff6f11_24 (s i : String) :
    listedPair_4b4d8eff6f11_24 s i = true ↔ s ∈ (["航行", "作业"] : List String) ∧ i ∈ (["渔船检验机构核准的航区"] : List String) := by
  simp only [listedPair_4b4d8eff6f11_24, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4b4d8eff6f11_24 "航行" "渔船检验机构核准的航区" = true := by decide
example : listedPair_4b4d8eff6f11_24 "作业" "渔船检验机构核准的航区" = true := by decide
example : listedPair_4b4d8eff6f11_24 "航行" "未列事项" = false := by decide
example : listedPair_4b4d8eff6f11_24 "未列对象" "渔船检验机构核准的航区" = false := by decide

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第三十二条（节选）　渔汛期间，渔港监督机构应会同渔政机构对作业区渔船的安全航行、安全作业进行现场监督检查。
地方行政主体、公共职责与适用对象
-/
-- 渔汛期间须会同渔政机构对作业区渔船现场检查的对象。第一项取「渔港监督机构」这类主体或条件，第二项取「安全航行」这类对应事项。
def listedPair_4b4d8eff6f11_32 (scope item : String) : Bool :=
  (["渔港监督机构"] : List String).contains scope && (["安全航行", "安全作业"] : List String).contains item
theorem rule_4b4d8eff6f11_32 (s i : String) :
    listedPair_4b4d8eff6f11_32 s i = true ↔ s ∈ (["渔港监督机构"] : List String) ∧ i ∈ (["安全航行", "安全作业"] : List String) := by
  simp only [listedPair_4b4d8eff6f11_32, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4b4d8eff6f11_32 "渔港监督机构" "安全航行" = true := by decide
example : listedPair_4b4d8eff6f11_32 "渔港监督机构" "安全作业" = true := by decide
example : listedPair_4b4d8eff6f11_32 "渔港监督机构" "未列事项" = false := by decide
example : listedPair_4b4d8eff6f11_32 "未列对象" "安全作业" = false := by decide

/- 《辽宁省渔船管理条例》
https://flk.npc.gov.cn/detail?id=2c90e5b96a292396016a8fd823700921
原文节选
第五十二条（节选）　本条例下列用语的含义是：渔船：是指从事渔业生产的船舶以及为渔业生产服务的船舶，包括捕捞船、养殖船、水产运销船、冷藏加工船、油船、供应船、渔业指导船、科研调查船、教学实习船、渔港工程船、拖船、交通船、驳船、渔政船和渔监船。
地方行政主体、公共职责与适用对象
-/
-- 定义中明列的部分船种。第一项取「渔船」这类主体或条件，第二项取「捕捞船」这类对应事项。
def listedPair_4b4d8eff6f11_52 (scope item : String) : Bool :=
  (["渔船"] : List String).contains scope && (["捕捞船", "养殖船", "水产运销船", "冷藏加工船", "油船", "供应船", "渔业指导船", "科研调查船", "教学实习船", "渔港工程船"] : List String).contains item
theorem rule_4b4d8eff6f11_52 (s i : String) :
    listedPair_4b4d8eff6f11_52 s i = true ↔ s ∈ (["渔船"] : List String) ∧ i ∈ (["捕捞船", "养殖船", "水产运销船", "冷藏加工船", "油船", "供应船", "渔业指导船", "科研调查船", "教学实习船", "渔港工程船"] : List String) := by
  simp only [listedPair_4b4d8eff6f11_52, Bool.and_eq_true, List.contains_iff_mem]
example : listedPair_4b4d8eff6f11_52 "渔船" "捕捞船" = true := by decide
example : listedPair_4b4d8eff6f11_52 "渔船" "渔港工程船" = true := by decide
example : listedPair_4b4d8eff6f11_52 "渔船" "未列事项" = false := by decide
example : listedPair_4b4d8eff6f11_52 "未列对象" "渔港工程船" = false := by decide

end LocalLaw.Supplement
